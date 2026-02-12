using Maddux.Pitch.LocalClasses;
using Redbud.BL.DL;
using Redbud.BL.Helpers;
using Redbud.BL.Utils;
using System;
using System.Linq;

namespace Maddux.Pitch
{
    public partial class temppassword : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!Page.IsPostBack)
            {
                var title = GetGlobalResourceObject("AppResources", "TempPasswordPageTitle") as string;
                if (!string.IsNullOrEmpty(title))
                {
                    Page.Title = title;
                }
                litSuccessMessage.Text = string.Empty;
                pnlPasswordChanged.Visible = false;
                pnlForm.Visible = true;

                var theCustomer = AppSession.Current.CurrentCustomer;
                if (!theCustomer.IsTemporaryPassword)
                {
                    Response.Redirect("/", false);
                    Context.ApplicationInstance.CompleteRequest();
                }

                if (theCustomer.TempPasswordExpiry == null || theCustomer.TempPasswordExpiry <= DateTime.UtcNow)
                {
                    //expired temp password,  log user out.
                    Response.Redirect("/logout.aspx", false);
                    Context.ApplicationInstance.CompleteRequest();
                }

            }
        }

        protected void cmdChangePassword_Click(object sender, EventArgs e)
        {
            try
            {
                lblInvalidPassword.Visible = false;
                pnlPasswordChanged.Visible = false;
                litSuccessMessage.Text = string.Empty;

                Customer currentCustomer = AppSession.Current.CurrentCustomer;

                if (currentCustomer.TempPasswordExpiry == null || currentCustomer.TempPasswordExpiry <= DateTime.UtcNow)
                {
                    //expired temp password,  log user out.
                    Response.Redirect("/logout.aspx", false);
                    return;
                }


                if (string.Equals(txtPassword.Text, txtConfirmPassword.Text))
                {
                    var isMatch = String.Compare(FCSEncryption.Decrypt(currentCustomer.WebPassword_Hash), (txtPassword.Text.Trim()), false) == 0;

                    if (isMatch)
                    {
                        lblInvalidPassword.Text = Localizer.Res("PasswordNoChange", "New password must be different from current password.");
                        lblInvalidPassword.Visible = true;
                        lblInvalidPassword.Focus();
                        return;
                    }

                    if (!PasswordValidator.TryValidate(txtPassword.Text, out var pwErrors))
                    {
                        lblInvalidPassword.Text = string.Join("<br/>", pwErrors);
                        lblInvalidPassword.Visible = true;
                        lblInvalidPassword.Focus();
                        return;
                    }

                    using (var db = new MadduxEntities())
                    {
                        var cust = db.Customers.FirstOrDefault(r => r.CustomerId == currentCustomer.CustomerId);
                        cust.WebPassword_Hash = FCSEncryption.Encrypt(txtPassword.Text);
                        cust.IsTemporaryPassword = false;
                        cust.TempPasswordExpiry = null;
                        db.SaveChanges();

                        //update session customer
                        AppSession.Current.CurrentCustomer = cust;
                        litSuccessMessage.Text = Localizer.Res("PasswordChangedSuccess", "Your password has been successfully changed.");
                        pnlPasswordChanged.Visible = true;
                        pnlForm.Visible = false;

                    }
                }
                else
                {
                    lblInvalidPassword.Text = Localizer.Res("PasswordsDoNotMatchMessage", "Passwords do not match");
                    lblInvalidPassword.Visible = true;
                    lblInvalidPassword.Focus();
                }

            }
            catch (Exception ex)
            {
                throw ex;
            }
        }

        protected void btnContinue_Click(object sender, EventArgs e)
        {
            Response.Redirect("/", false);
        }
    }
}
