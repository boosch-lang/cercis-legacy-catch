<%@ Page Title="<%$ Resources:AppResources, RegisterPageTitle %>" Async="true" Language="C#" MasterPageFile="~/Unauthorized.master" AutoEventWireup="true" CodeBehind="register.aspx.cs" Inherits="Maddux.Pitch.register" %>

<asp:Content ID="formContent" ContentPlaceHolderID="cphForm" runat="server">
    <style>
        .form-control {
            background-color: rgba(220, 228, 235, 1) !important;
            text-align: left;
            font-size: 20px;
            font-weight: 400;
            border-radius: 8px;
        }

            .form-control:focus,
            .form-select:focus {
                background-color: rgba(220, 228, 235, 1);
                color: #000;
                border-color: rgba(220, 228, 235, 1);
                box-shadow: none; /* optional – removes blue glow */
            }

            .form-control::placeholder {
                color: rgba(0, 0, 0, .5);
                opacity: 1;
                text-align: left;
            }

        /* Constrain the Request Account button so it is centered but not full width */
        .request-account-btn {
            display: inline-block;
            min-width: 220px;
            max-width: 320px;
            width: auto;
        }
    </style>
    <form id="frmRegister" runat="server" novalidate>
        <div class="row justify-content-center mb-5">
            <div class="col-12 col-lg-6">
                <div style="width: 100%">
                    <div class="row justify-content-center mb-5">
                        <div class="col-auto" style="text-align: center">
                            <h1 class="pop-600 fs-40 text-white" style="max-width: 400px; margin: 0 auto;"><%= GetGlobalResourceObject("AppResources", "LoginHeaderText") %>
                            </h1>
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-12 text-center">
                            <asp:Label ID="lblSignIn" runat="server" CssClass="pop-500 fs-71 text-white" Text='<%$ Resources:AppResources, RegisterHeader %>'></asp:Label>
                        </div>
                    </div>
                    <div class="row py-3">
                        <div class="col-12 text-center">
                            <asp:Literal runat="server" ID="litMessage"></asp:Literal>
                        </div>
                    </div>
                    <asp:Panel runat="server" ID="pnlSuccess" CssClass="col-xl-12 col-lg-12 col-md-12 col-sm-12 top-buffer" Visible="false">
                        <div class="alert alert-success" role="alert">
                            <%= GetGlobalResourceObject("AppResources", "RegisterRequestSubmitted") %>
                        </div>
                    </asp:Panel>
                    <asp:Panel runat="server" ID="pnlFailure" CssClass="col-lg-12 col-md-12 col-sm-12 top-buffer" Visible="false">
                        <div class="alert alert-danger" role="alert">
                            <%= GetGlobalResourceObject("AppResources", "RegisterRequestError") %>
                        </div>
                    </asp:Panel>
                    <div class="row py-3">
                        <div class="col-12">
                            <asp:TextBox ID="txtCompanyName" CssClass="form-control login-form-control bg-white " required placeholder='<%$ Resources:AppResources, CompanyNamePlaceholder %>' runat="server"></asp:TextBox>
                            <asp:RequiredFieldValidator
                                ID="rfvCompanyName"
                                runat="server"
                                ControlToValidate="txtCompanyName"
                                ErrorMessage="<%$ Resources:AppResources, CompanyNameRequired %>"
                                Display="Dynamic"
                                CssClass="text-danger fs-18 pop-250"
                                EnableClientScript="true" />
                        </div>
                    </div>
                    <div class="row py-3">
                        <div class="col-12">
                            <asp:TextBox ID="txtContact" CssClass="form-control login-form-control bg-white" required placeholder='<%$ Resources:AppResources, ContactNamePlaceholder %>' runat="server"></asp:TextBox>
                            <asp:RequiredFieldValidator
                                ID="rfvContact"
                                runat="server"
                                ControlToValidate="txtContact"
                                ErrorMessage="<%$ Resources:AppResources, ContactRequired %>"
                                Display="Dynamic"
                                CssClass="text-danger fs-18 pop-250"
                                EnableClientScript="true" />
                        </div>
                    </div>
                    <div class="row py-3">
                        <div class="col-12">
                            <asp:TextBox ID="txtEmailAddress" CssClass="form-control login-form-control bg-white" required placeholder='<%$ Resources:AppResources, EmailAddressPlaceholder %>' runat="server"></asp:TextBox>
                            <asp:RequiredFieldValidator
                                ID="rfvEmail"
                                runat="server"
                                ControlToValidate="txtEmailAddress"
                                ErrorMessage="<%$ Resources:AppResources, EmailRequired %>"
                                Display="Dynamic"
                                CssClass="text-danger fs-18 pop-250"
                                EnableClientScript="true" />
                        </div>
                    </div>
                    <div class="row py-3">
                        <div class="col-12">
                            <asp:TextBox ID="txtAddress" CssClass="form-control login-form-control bg-white" required placeholder='<%$ Resources:AppResources, AddressPlaceholder %>' runat="server"></asp:TextBox>
                            <asp:RequiredFieldValidator
                                ID="rfvAddress"
                                runat="server"
                                ControlToValidate="txtAddress"
                                ErrorMessage="<%$ Resources:AppResources, AddressRequired %>"
                                Display="Dynamic"
                                CssClass="text-danger fs-18 pop-250"
                                EnableClientScript="true" />
                        </div>
                    </div>
                    <div class="row py-3">
                        <div class="col-12">
                            <asp:TextBox ID="txtCity" CssClass="form-control login-form-control bg-white" required placeholder='<%$ Resources:AppResources, CityPlaceholder %>' runat="server"></asp:TextBox>
                            <asp:RequiredFieldValidator
                                ID="rfvCity"
                                runat="server"
                                ControlToValidate="txtCity"
                                ErrorMessage="<%$ Resources:AppResources, CityRequired %>"
                                Display="Dynamic"
                                CssClass="text-danger fs-18 pop-250"
                                EnableClientScript="true" />
                        </div>
                    </div>
                    <div class="row py-3">
                        <div class="col-12">
                            <asp:DropDownList ID="cboProvince" CssClass="form-control login-form-control bg-white" required runat="server"></asp:DropDownList>
                        </div>
                    </div>
                    <div class="row py-3">
                        <div class="col-12">
                            <asp:TextBox ID="txtPostalCode" CssClass="form-control login-form-control bg-white" required placeholder='<%$ Resources:AppResources, PostalCodePlaceholder %>' runat="server"></asp:TextBox>
                            <asp:RequiredFieldValidator
                                ID="rfvPostalCode"
                                runat="server"
                                ControlToValidate="txtPostalCode"
                                ErrorMessage="<%$ Resources:AppResources, PostalCodeRequired %>"
                                Display="Dynamic"
                                CssClass="text-danger fs-18 pop-250"
                                EnableClientScript="true" />
                        </div>
                    </div>
                    <div class="row py-3">
                        <div class="col-12">
                            <asp:TextBox ID="txtPhone" CssClass="form-control login-form-control bg-white" required placeholder='<%$ Resources:AppResources, PhonePlaceholder %>' runat="server"></asp:TextBox>
                            <asp:RequiredFieldValidator
                                ID="rfvPhone"
                                runat="server"
                                ControlToValidate="txtPhone"
                                ErrorMessage="<%$ Resources:AppResources, PhoneRequired %>"
                                Display="Dynamic"
                                CssClass="text-danger fs-18 pop-250"
                                EnableClientScript="true" />
                        </div>
                    </div>
                    <div class="row py-3">
                        <div class="col-12">
                            <asp:DropDownList ID="cboPreferredLanguage" CssClass="form-control login-form-control bg-white" runat="server"></asp:DropDownList>
                        </div>
                    </div>
                    <div class="row py-3">
                        <div class="col-12">
                            <asp:TextBox ID="txtComments" CssClass="form-control login-form-control bg-white" placeholder='<%$ Resources:AppResources, CommentsPlaceholder %>' runat="server" TextMode="MultiLine" Width="100%" Height="200px"></asp:TextBox>
                        </div>
                    </div>
                    <div class="row py-3">
                        <div class="col-12 text-center">
                            <asp:Button CssClass="btn btn-primary request-account-btn w-100  pop-400 fs-20" ID="cmdSubmit" runat="server" Text='<%$ Resources:AppResources, RequestAccountButton %>' />
                        </div>
                    </div>
                    <asp:HiddenField ClientIDMode="Static" ID="hidRecaptchaToken" runat="server" />
                </div>
            </div>
        </div>
    </form>
</asp:Content>
<asp:Content ID="scriptContent" ContentPlaceHolderID="cphScript" runat="server">
    <script type="text/javascript" src="https://www.google.com/recaptcha/api.js?render=6Lfaf2QpAAAAAMt980bBF1QzQltCfugXtVX_R-5A"></script>
    <script>
        (() => {

            const form = document.getElementById("frmRegister");
            const tokenInput = document.getElementById("hidRecaptchaToken");
            const action = 'register';
            let fetching = false;

            form.addEventListener("submit", async (evt) => {
                // prevent default so we can run validation and fetch token async
                evt.preventDefault();

                // Run ASP.NET client-side validation first (if available).
                if (typeof (Page_ClientValidate) === "function") {
                    if (!Page_ClientValidate()) {
                        // validation failed — do not fetch reCAPTCHA or submit
                        return;
                    }
                }

                // avoid parallel token requests
                if (fetching) {
                    return;
                }
                fetching = true;

                try {
                    const recaptchaToken = await new Promise((resolve, reject) => {
                        grecaptcha.ready(() =>
                            grecaptcha.execute('6Lfaf2QpAAAAAMt980bBF1QzQltCfugXtVX_R-5A', { action }).then(resolve).catch(reject)
                        );
                    });

                    tokenInput.value = recaptchaToken;

                    // All good — submit programmatically
                    form.submit();
                } catch (ex) {
                    // reCAPTCHA failed — abort submit. Optionally show an error to user.
                    console.error('reCAPTCHA error', ex);
                } finally {
                    fetching = false;
                }
            });

        })();
    </script>

</asp:Content>
