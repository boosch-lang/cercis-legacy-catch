using Maddux.Pitch.LocalClasses;
using Redbud.BL.DL;
using Redbud.BL.Utils;
using System;
using System.Globalization;
using System.Linq;
using System.Web;
using System.Web.UI;
using static Redbud.BL.Utils.Recaptcha;

namespace Maddux.Pitch
{
    public partial class register : System.Web.UI.Page
    {
        protected async void Page_Load(object sender, EventArgs e)
        {
            try
            {
                using (var db = new MadduxEntities())
                {
                    var recaptchaService = new RecaptchaService();

                    if (!Page.IsPostBack)
                    {
                        Lookup.LoadProvinceDropDown(ref cboProvince, false, false, false, -1);
                        Localizer.LocalizeProvinceDropDown(cboProvince);

                        cboProvince.SelectedValue = "ON";

                        Lookup.LoadLanguageDropDown(ref cboPreferredLanguage, false);
                        Localizer.LocalizeLanguageDropDown(cboPreferredLanguage);

                        cboPreferredLanguage.SelectedValue = CultureInfo.CurrentUICulture.TwoLetterISOLanguageName;
                    }

                    if (Request.Form.Count > 0)
                    {
                        Page.Validate();
                        var recaptchaValid = false;
                        if (Page.IsValid)
                        {
                            try
                            {
                                var recaptchaToken = hidRecaptchaToken.Value;
                                recaptchaValid = await recaptchaService.ValidateRecaptcha(recaptchaToken, "register", Request.UserHostAddress);
                                if (!recaptchaValid)
                                    throw new Exception(Localizer.Res("RecaptchaFailedMessage", "Recaptcha verification failed."));
                            }
                            catch
                            {
                                throw new Exception(Localizer.Res("RecaptchaFailedMessage", "Recaptcha verification failed."));
                            }
                        }

                        if (Page.IsValid && recaptchaValid)
                        {
                            ClientScriptManager cs = Page.ClientScript;
                            Customer testCustomer = db.Customers.FirstOrDefault(r => r.Email == txtEmailAddress.Text.Trim());
                            if (testCustomer != null)
                            {

                                // Encode the prompt and email for safe insertion into a JavaScript string literal.
                                string confirmPrompt = Localizer.Res("DuplicateEmailConfirmPrompt", "It appears that we already have your email address on file.\n\nWould you like to be taken to the password request form to have your password emailed to you?");
                                string safePrompt = HttpUtility.JavaScriptStringEncode(confirmPrompt);
                                string safeEmail = HttpUtility.JavaScriptStringEncode(txtEmailAddress.Text.Trim());

                                string confirmScript =
                                    "var retval = confirm(\"" + safePrompt + "\");\n" +
                                    "if (retval == true) {" +
                                    "window.location = \"getpwd.aspx?e=" + safeEmail + "\";" +
                                    "}";

                                cs.RegisterStartupScript(this.GetType(), "ConfirmGetPwdScript", confirmScript, true);
                            }
                            else
                            {
                                Emailer emailTool = new Emailer();
                                if (emailTool.SendRegistrationEmail(txtCompanyName.Text.Trim(), txtContact.Text.Trim(), txtEmailAddress.Text.Trim(), txtAddress.Text.Trim(), txtCity.Text.Trim(), cboProvince.SelectedValue, txtPostalCode.Text.Trim(), txtPhone.Text.Trim(), cboPreferredLanguage.SelectedValue, txtComments.Text.Trim()))
                                {
                                    pnlSuccess.Visible = true;
                                    pnlFailure.Visible = false;
                                    string registrationAlert = Localizer.Res("RegistrationEmailSentAlert", "Your request has been sent to the Cercis Admin Team. It will be reviewed as soon as possible, and your login details will be emailed to you once processing is complete. Thank you for your patience.");
                                    string registrationSentScript = $"alert('{registrationAlert}'); window.location = \"default.aspx\";";
                                    cs.RegisterStartupScript(this.GetType(), "ConfirmRegistrationScript", registrationSentScript, true);
                                }
                                else
                                {
                                    pnlSuccess.Visible = false;
                                    pnlFailure.Visible = true;
                                }
                            }
                        }
                    }
                    else
                    {
                        pnlSuccess.Visible = false;
                        pnlFailure.Visible = false;
                    }
                }
            }
            catch (Exception ex)
            {
                litMessage.Text = StringTools.GenerateError(ex.Message);
            }
        }
    }
}
