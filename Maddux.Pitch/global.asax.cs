using log4net;
using Maddux.Pitch.LocalClasses;
using Redbud.BL.DL;
using System;
using System.Globalization;
using System.Net;
using System.Threading;
using System.Web;

namespace Maddux.Pitch
{
    public class global : System.Web.HttpApplication
    {
        private static readonly ILog log = LogManager.GetLogger(System.Reflection.MethodBase.GetCurrentMethod().DeclaringType);

        private static readonly string[] SupportedCultures = { "en-CA", "fr-CA" };
        private const string DefaultCulture = "en-CA";


        protected void Application_Start(object sender, EventArgs e)
        {
            log4net.Config.XmlConfigurator.Configure();
            ServicePointManager.SecurityProtocol = SecurityProtocolType.Tls12;
        }

        protected void Session_Start(object sender, EventArgs e)
        {

        }

        protected void Application_BeginRequest(object sender, EventArgs e)
        {

        }

        private void SetCulture()
        {
            var name = PickCultureForRequest();
            var culture = CultureInfo.CreateSpecificCulture(name);

            Thread.CurrentThread.CurrentCulture = culture;
            Thread.CurrentThread.CurrentUICulture = culture;

        }

        private string PickCultureForRequest()
        {
            // 1) Authenticated company/user culture from AppSession
            try
            {
                if (Request.IsAuthenticated && AppSession.Current != null)
                {
                    var customer = AppSession.Current.CurrentCustomer;

                    var normalized = NormalizeToSupported(customer?.PreferredLanguage);
                    if (IsSupported(normalized))
                        return normalized;
                }
            }
            catch { /* ignore and fallback */ }

            // 2) Browser languages
            var userLanguages = HttpContext.Current.Request.UserLanguages ?? Array.Empty<string>();
            foreach (var raw in userLanguages)
            {
                var token = (raw ?? string.Empty).Split(';')[0].Trim();
                var normalized = NormalizeToSupported(token);
                if (IsSupported(normalized))
                    return normalized;

                // Try parent (e.g., fr-FR -> fr)
                try
                {
                    var ci = CultureInfo.GetCultureInfo(token);
                    var parent = ci.Parent?.Name;
                    normalized = NormalizeToSupported(parent);
                    if (IsSupported(normalized))
                        return normalized;
                }
                catch { /* ignore invalid */ }
            }

            // 3) Fallback
            return DefaultCulture;
        }
        private static bool IsSupported(string name) =>
            !string.IsNullOrWhiteSpace(name) &&
            Array.Exists(SupportedCultures, c => string.Equals(c, name, StringComparison.OrdinalIgnoreCase));

        private static string NormalizeToSupported(string name)
        {
            if (string.IsNullOrWhiteSpace(name)) return null;
            var n = name.Trim();
            if (n.Equals("fr", StringComparison.OrdinalIgnoreCase)) return "fr-CA";
            if (n.Equals("en", StringComparison.OrdinalIgnoreCase)) return "en-CA";
            return n;
        }

        protected void Application_AuthenticateRequest(object sender, EventArgs e)
        {

        }

        protected void Application_AcquireRequestState(object sender, EventArgs e)
        {
            try
            {
                SetCulture();
                if (Request.IsAuthenticated && AppSession.Current != null)
                {
                    Customer theCustomer = null;
                    try
                    {
                        theCustomer = AppSession.Current.CurrentCustomer;
                    }
                    catch { }

                    if (theCustomer != null)
                    {
                        var request = Request.Path;

                        if (theCustomer.IsTemporaryPassword && request != "/temppassword.aspx")
                        {
                            Response.Redirect("/temppassword.aspx", false);
                        }
                    }
                }
            }
            catch { }
        }

        protected void Application_Error(object sender, EventArgs e)
        {
            // Get the exception object.
            Exception exc = Server.GetLastError();
            log.Error(exc.Message, exc);

            Response.Clear();
            Response.StatusCode = 500;
            Response.ContentType = "text/html; charset=utf-8";
            Response.TrySkipIisCustomErrors = true;

            //Write out the error details
            // Localized header
            var header = Localizer.Res("ApplicationErrorHeader", "An Application Error Occurred");
            Response.Write("<h2>" + Server.HtmlEncode(header) + "</h2>\n");

            string bodyHtml = string.Empty;

            // Submit the error
            if (!Request.IsLocal)
            {
                try { FCS.FCSErrorHandler.SubmitError(exc, "default application error handler"); } catch { /* ignore */ }
                // Localized safe body with encoded HTML and formatted email link
                var contactEmail = Localizer.Res("CompanyEmailAddress", "info@cercis.com");
                var template = Localizer.Res(
                    "ApplicationSafeErrorMessage",
                    "It looks like an error has occurred in the application. An email has been sent to report the problem.<br /><br />\nIn the meantime, please try the operation again. If the issue persists, please contact &lt;a href=\"mailto:{0}\"&gt;Cercis&lt;/a&gt;."
                );
                bodyHtml = string.Format(template, contactEmail);
            }
            else
            {
                var innerLabel = Localizer.Res("InnerErrorMessageLabel", "Inner Error Message:");
                var errorLabel = Localizer.Res("ErrorMessageLabel", "Error Message:");
                var extraDataLabel = Localizer.Res("ExtraDataLabel", "Extra data:");

                if (exc?.InnerException != null)
                {
                    bodyHtml += "<p>" + Server.HtmlEncode(innerLabel) + "<br />" + Server.HtmlEncode(exc.InnerException.Message) + "</p>";
                    bodyHtml += "<pre>" + Server.HtmlEncode(exc.InnerException.StackTrace) + "</pre>";
                }

                bodyHtml += "<p>" + Server.HtmlEncode(errorLabel) + "<br />" + Server.HtmlEncode(exc?.Message) + "</p>";
                bodyHtml += "<pre>" + Server.HtmlEncode(exc?.StackTrace) + "</pre>";

                if (exc?.Data != null && exc.Data.Count > 0)
                {
                    bodyHtml += "<p>" + Server.HtmlEncode(extraDataLabel) + "<br />";
                    foreach (System.Collections.DictionaryEntry de in exc.Data)
                    {
                        bodyHtml += Server.HtmlEncode(Convert.ToString(de.Key)) + ": " +
                                    Server.HtmlEncode(Convert.ToString(de.Value)) + "<br />";
                    }
                    bodyHtml += "</p>";
                }
            }

            var rendered = Server.HtmlDecode(bodyHtml);
            Response.Write("<div>" + rendered + "</div>");

            var returnPrefix = Localizer.Res("ReturnToDefaultPrefix", "Return to your");
            var returnText = Localizer.Res("ReturnToDefaultLinkText", "Default Page");
            Response.Write(Server.HtmlEncode(returnPrefix) + " <a href='Default.aspx'>" + Server.HtmlEncode(returnText) + "</a>.");

            // Clear the error from the server
            Server.ClearError();
        }

        protected void Session_End(object sender, EventArgs e)
        {

        }

        protected void Application_End(object sender, EventArgs e)
        {

        }
    }
}