using Newtonsoft.Json;
using RestSharp;
using System;
using System.IO;
using System.Net;
using System.Text;
using System.Web.UI;

namespace Maddux.Pitch.LocalClasses
{


    public static class PdfHelper
    {
        /// <summary>
        /// Generates PDF using Server.Execute (requires Page context - use in synchronous page requests only)
        /// </summary>
        public static byte[] GenerateOrderConfirmationPdf(Page page, int orderId)
        {
            using (var writer = new StringWriter())
            {
                page.Server.Execute($"/OrderConfirmation.aspx?id={orderId}&view=print", writer);
                string html = writer.GetStringBuilder().ToString();
                return ConvertHtmlToPdf(html);
            }
        }


        /// <summary>
        /// Generates PDF without Page context (safe for background threads/fire-and-forget scenarios)
        /// </summary>
        public static byte[] GenerateOrderConfirmationPdfAsync(int orderId, string baseUrl, string authCookieName, string authCookieValue)
        {
            string html = GetOrderConfirmationHtml(orderId, baseUrl, authCookieName, authCookieValue);
            return ConvertHtmlToPdf(html);
        }

        /// <summary>
        /// Fetches order confirmation HTML using an internal HTTP request (no Page context needed)
        /// </summary>
        private static string GetOrderConfirmationHtml(int orderId, string baseUrl, string authCookieName, string authCookieValue)
        {
            try
            {
                // Use the passed-in baseUrl instead of HttpContext.Current
                string url = $"{baseUrl}/OrderConfirmation.aspx?id={orderId}&view=print";

                // Create a web request to fetch the HTML
                HttpWebRequest request = (HttpWebRequest)WebRequest.Create(url);
                request.Method = "GET";
                request.Timeout = 30000; // 30 seconds

                // Add authentication cookie if available
                if (!string.IsNullOrEmpty(authCookieName) && !string.IsNullOrEmpty(authCookieValue))
                {
                    request.CookieContainer = new CookieContainer();
                    Uri uri = new Uri(baseUrl);
                    request.CookieContainer.Add(new Cookie(authCookieName, authCookieValue, "/", uri.Host));
                }

                using (HttpWebResponse response = (HttpWebResponse)request.GetResponse())
                using (Stream responseStream = response.GetResponseStream())
                using (StreamReader reader = new StreamReader(responseStream, Encoding.UTF8))
                {
                    return reader.ReadToEnd();
                }
            }
            catch (Exception ex)
            {
                throw new Exception($"Error fetching order confirmation HTML for order {orderId}", ex);
            }
        }

        /// <summary>
        /// Converts HTML to PDF using the external PDF service
        /// </summary>
        private static byte[] ConvertHtmlToPdf(string html)
        {
            HtmlToPdf htmlToPdf = new HtmlToPdf()
            {
                Html = html,
                Orientation = PdfOrientation.Portrait
            };

            RestSharp.RestClient client = new RestClient("https://html2pdf.webilitynetwork.ca/api/Page/GetByHtml")
            {
                Timeout = -1
            };
            RestRequest request = new RestRequest(Method.POST);
            request.AddHeader("Content-Type", "application/json");

            request.AddParameter(
                "application/json",
                JsonConvert.SerializeObject(htmlToPdf),
                ParameterType.RequestBody);

            IRestResponse pdfResponse = client.Execute(request);

            if (!pdfResponse.IsSuccessful)
            {
                throw new Exception($"PDF conversion failed: {pdfResponse.ErrorMessage}");
            }

            return pdfResponse.RawBytes;
        }

        public static byte[] GenerateInvoicePdf(Page page, int orderId, int shipmentId)
        {
            using (var writer = new StringWriter())
            {
                page.Server.Execute($"/invoice.aspx?id={orderId}&sID={shipmentId}&view=print", writer);
                string html = writer.GetStringBuilder().ToString();
                return ConvertHtmlToPdf(html);
            }
        }

        /// <summary>
        /// Generates invoice PDF without Page context (safe for background threads)
        /// </summary>
        public static byte[] GenerateInvoicePdfAsync(int orderId, int shipmentId, string baseUrl, string authCookieName, string authCookieValue)
        {
            try
            {
                string url = $"{baseUrl}/invoice.aspx?id={orderId}&sID={shipmentId}&view=print";

                HttpWebRequest request = (HttpWebRequest)WebRequest.Create(url);
                request.Method = "GET";
                request.Timeout = 30000;

                if (!string.IsNullOrEmpty(authCookieName) && !string.IsNullOrEmpty(authCookieValue))
                {
                    request.CookieContainer = new CookieContainer();
                    Uri uri = new Uri(baseUrl);
                    request.CookieContainer.Add(new Cookie(authCookieName, authCookieValue, "/", uri.Host));
                }

                using (HttpWebResponse response = (HttpWebResponse)request.GetResponse())
                using (Stream responseStream = response.GetResponseStream())
                using (StreamReader reader = new StreamReader(responseStream, Encoding.UTF8))
                {
                    string html = reader.ReadToEnd();
                    return ConvertHtmlToPdf(html);
                }
            }
            catch (Exception ex)
            {
                throw new Exception($"Error generating invoice PDF for order {orderId}, shipment {shipmentId}", ex);
            }
        }
    }

    //public static byte[] GenerateOrderConfirmationPdf(Page page, int orderId)
    //{
    //    using (var writer = new StringWriter())
    //    {
    //        page.Server.Execute($"/OrderConfirmation.aspx?id={orderId}&view=print", writer);
    //        string html = writer.GetStringBuilder().ToString();

    //        HtmlToPdf htmlToPdf = new HtmlToPdf()
    //        {
    //            Html = html,
    //            Orientation = PdfOrientation.Portrait
    //        };

    //        RestSharp.RestClient client = new RestClient("https://html2pdf.webilitynetwork.ca/api/Page/GetByHtml")
    //        {
    //            Timeout = -1
    //        };
    //        RestRequest request = new RestRequest(Method.POST);
    //        request.AddHeader("Content-Type", "application/json");

    //        request.AddParameter(
    //            "application/json",
    //            JsonConvert.SerializeObject(htmlToPdf),
    //            ParameterType.RequestBody);

    //        IRestResponse pdfResponse = client.Execute(request);

    //        return pdfResponse.RawBytes;
    //    }
    //}

    //public static byte[] GenerateInvoicePdf(Page page, int orderId, int shipmentId)
    //{
    //    using (var writer = new StringWriter())
    //    {
    //        page.Server.Execute($"/invoice.aspx?id={orderId}&sID={shipmentId}&view=print", writer);
    //        string html = writer.GetStringBuilder().ToString();

    //        HtmlToPdf htmlToPdf = new HtmlToPdf()
    //        {
    //            Html = html,
    //            Orientation = PdfOrientation.Portrait
    //        };

    //        RestSharp.RestClient client = new RestClient("https://html2pdf.webilitynetwork.ca/api/Page/GetByHtml")
    //        {
    //            Timeout = -1
    //        };
    //        RestRequest request = new RestRequest(Method.POST);
    //        request.AddHeader("Content-Type", "application/json");

    //        request.AddParameter(
    //            "application/json",
    //            JsonConvert.SerializeObject(htmlToPdf),
    //            ParameterType.RequestBody);

    //        IRestResponse pdfResponse = client.Execute(request);

    //        return pdfResponse.RawBytes;
    //    }
    //}

}