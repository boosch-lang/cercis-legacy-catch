using Maddux.Pitch.LocalClasses;
using Redbud.BL.Utils;
using System;

namespace Maddux.Pitch
{
    public partial class download_confirmation : System.Web.UI.Page
    {
        private int OrderID
        {
            get
            {
                if (ViewState["OrderID"] == null)
                {
                    if (Request.QueryString["id"] == null || Request.QueryString["id"] == "")
                        ViewState["OrderID"] = -1;
                    else
                        ViewState["OrderID"] = Request.QueryString["id"];
                }
                return Convert.ToInt32(ViewState["OrderID"].ToString());
            }

            set
            {
                ViewState["OrderID"] = value;
            }
        }
        private int ShipmentID
        {
            get
            {
                if (ViewState["ShipmentID"] == null)
                {
                    if (Request.QueryString["sID"] == null || Request.QueryString["sID"] == "")
                        ViewState["ShipmentID"] = -1;
                    else
                        ViewState["ShipmentID"] = Request.QueryString["sID"];
                }
                return Convert.ToInt32(ViewState["ShipmentID"].ToString());
            }

            set
            {
                ViewState["ShipmentID"] = value;
            }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            try
            {
                byte[] pdfBytes;
                string filename;

                if (ShipmentID == -1)
                {
                    pdfBytes = PdfHelper.GenerateOrderConfirmationPdf(this, OrderID);
                    filename = $"summary-{OrderID}.pdf";
                }
                else
                {
                    pdfBytes = PdfHelper.GenerateInvoicePdf(this, OrderID, ShipmentID);
                    filename = $"invoice-{OrderID}.pdf";
                }

                Response.Clear();
                Response.ContentType = "application/pdf";
                Response.AddHeader("Content-Disposition", $"attachment; filename={filename}");
                Response.OutputStream.Write(pdfBytes, 0, pdfBytes.Length);
                Response.End();
            }
            catch (Exception ex)
            {

                litMessage.Text = StringTools.GenerateError(ex.Message);
            }
        }
    }
}