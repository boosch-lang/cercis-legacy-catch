<%@ Page Language="C#" MasterPageFile="~/Unauthorized.master" AutoEventWireup="true" CodeBehind="login.aspx.cs" Inherits="Maddux.Pitch.login" %>

<asp:Content ID="formContent" ContentPlaceHolderID="cphForm" runat="server">
    <style>
        /* Constrain the Request Account button so it is centered but not full width */
        .request-account-btn {
            display: inline-block;
            min-width: 220px;
            max-width: 320px;
            width: auto;
        }
    </style>
    <form id="frmMain" runat="server" novalidate>
        <div class="row justify-content-center">
            <div class="col-12 col-lg-4">
                <div style="width: 100%">
                    <div class="row justify-content-center mb-5">
                        <div class="col-auto" style="text-align: center">
                            <h1 class="pop-600 fs-40 text-white"><%= GetGlobalResourceObject("AppResources", "LoginHeaderText") %>
                            </h1>
                        </div>
                    </div>
                    <div class="card">
                        <div class="row">
                            <div class="col-12 text-center">
                                <asp:Label ID="lblSignIn" runat="server" CssClass="pop-400 fs-35" Text="<%$ Resources:AppResources, SignInLabel %>"></asp:Label>
                            </div>
                        </div>
                        <div class="row py-3">
                            <div class="col-12">
                                <asp:TextBox ID="txtEmailAddress" CssClass="pop-250 fs-20 form-control login-form-control bt-white mb-1" required="true" placeholder="<%$ Resources:AppResources, EmailPlaceholder %>" runat="server"></asp:TextBox>
                                <asp:Label ID="lblInvalidUserName" runat="server" CssClass="pop-250 fs-18 text-danger" Visible="False" Text="<%$ Resources:AppResources, InvalidUserName %>"></asp:Label>
                                <asp:Label ID="lblInactiveUser" runat="server" CssClass="pop-250 fs-18 text-danger" Visible="False" Text="<%$ Resources:AppResources, InactiveUser %>"></asp:Label>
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
                                <asp:TextBox ID="txtPassword" CssClass="pop-250 fs-20 form-control login-form-control bg-white mb-1" required="true" TextMode="Password" placeholder="<%$ Resources:AppResources, PasswordPlaceholder %>" runat="server"></asp:TextBox>
                                <asp:Label ID="lblInvalidPassword" runat="server" CssClass="pop-250 fs-18 text-danger" Text="<%$ Resources:AppResources, InvalidPassword %>" Visible="False"></asp:Label>
                                <asp:RequiredFieldValidator
                                    ID="rfvPassword"
                                    runat="server"
                                    ControlToValidate="txtPassword"
                                    ErrorMessage="<%$ Resources:AppResources, PasswordRequired %>"
                                    Display="Dynamic"
                                    CssClass="text-danger fs-18 pop-250"
                                    EnableClientScript="true" />

                            </div>
                        </div>

                        <div class="row py-1">
                            <div class="col-12">
                                <asp:CheckBox ID="chkRememberMe" runat="server" />
                                <asp:Label ID="lblRememberMe" runat="server" AssociatedControlID="chkRememberMe" CssClass="ps-2 pop-250 fs-20" Text="<%$ Resources:AppResources, RememberMeLabel %>" />
                            </div>
                        </div>

                        <asp:Literal Text="" ID="litMessage" runat="server" />

                        <div class="row justify-content-between">
                            <div class="col-12 col-md-6 order-2 order-md-1 text-center  py-3">
                                <asp:HyperLink ID="lnkForgotPassword" runat="server" NavigateUrl="getpwd.aspx" CssClass="btn btn-primary btn-block w-100 pop-400 fs-20" Text="<%$ Resources:AppResources, ForgotPasswordLink %>" />
                            </div>
                            <div class="col-12 col-md-6 order-1 order-md-2 text-center py-3">
                                <asp:Button CssClass="btn btn-primary btn-block w-100 loginButton pop-400 fs-20" ID="cmdLogin" runat="server" Text="<%$ Resources:AppResources, LoginButton %>" />
                            </div>
                        </div>
                    </div>
                    <div class="card mb-5" style="margin: 50px 0px 0px 0px">
                        <div class="row pb-3">
                            <div class="col-12 text-center">
                                <asp:Label ID="lblSignUp" runat="server" CssClass="pop-400 fs-35" Text="<%$ Resources:AppResources, SignUpLabel %>"></asp:Label>
                            </div>
                        </div>
                        <div class="row py-3">
                            <div class="col-12 text-center">
                                <asp:HyperLink ID="lnkRequestAccount" runat="server" NavigateUrl="register.aspx" CssClass="btn btn-primary pop-400 fs-20 request-account-btn" Text="<%$ Resources:AppResources, RequestAccountLink %>" />
                            </div>
                        </div>
                    </div>

                </div>
            </div>
        </div>
    </form>


    <script type="text/javascript">

        function scrollToLoginForm() {
            var loginForm = document.getElementById('<%= lblSignIn.ClientID %>');
            if (loginForm) {
                loginForm.scrollIntoView({ behavior: 'smooth', block: 'center' });
            }
        }


    </script>


</asp:Content>
<asp:Content ID="scriptContent" ContentPlaceHolderID="cphScript" runat="server">
</asp:Content>
