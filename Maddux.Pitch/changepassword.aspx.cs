using Maddux.Pitch.LocalClasses;
using Redbud.BL.DL;
using Redbud.BL.Helpers;
using Redbud.BL.Utils;
using System;
using System.Linq;

namespace Maddux.Pitch
{
    public partial class changepassword : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void cmdChangePassword_Click(object sender, EventArgs e)
        {
            try
            {
                lblInvalidPassword.Visible = false;
                pnlPasswordChanged.Visible = false;

                Customer currentCustomer = AppSession.Current.CurrentCustomer;

                if (txtOriginalPassword.Text == FCSEncryption.Decrypt(currentCustomer.WebPassword_Hash))
                {
                    if (string.Equals(txtPassword.Text, txtConfirmPassword.Text))
                    {
                        if (!PasswordValidator.TryValidate(txtPassword.Text, out var pwErrors))
                        {
                            lblInvalidPassword.Text = string.Join("<br/>", pwErrors);
                            lblInvalidPassword.Visible = true;
                            lblInvalidPassword.Focus();
                            return;
                        }

                        var isMatch = String.Compare(FCSEncryption.Decrypt(currentCustomer.WebPassword_Hash), (txtPassword.Text.Trim()), false) == 0;

                        if (isMatch)
                        {
                            lblInvalidPassword.Text = Localizer.Res("PasswordNoChange", "New password must be different from current password.");
                            lblInvalidPassword.Visible = true;
                            lblInvalidPassword.Focus();
                            return;
                        }

                        using (var db = new MadduxEntities())
                        {
                            var cust = db.Customers.FirstOrDefault(r => r.CustomerId == currentCustomer.CustomerId);
                            cust.WebPassword_Hash = FCSEncryption.Encrypt(txtPassword.Text);
                            db.SaveChanges();
                            pnlPasswordChanged.Visible = true;
                        }
                    }
                    else
                    {
                        lblInvalidPassword.Text = Localizer.Res("InvalidPassword", "Invalid password (passwords are case-sensitive).");
                        lblInvalidPassword.Visible = true;
                        lblInvalidPassword.Focus();
                    }

                }
                else
                {
                    lblInvalidPassword.Text = Localizer.Res("InvalidPassword", "Invalid password (passwords are case-sensitive).");
                    lblInvalidPassword.Visible = true;
                    lblInvalidPassword.Focus();
                }
            }
            catch (Exception ex)
            {
                throw ex;
            }
        }
    }
}