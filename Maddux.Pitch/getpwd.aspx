<%@ Page Language="C#" MasterPageFile="~/Unauthorized.master" AutoEventWireup="true" CodeBehind="getpwd.aspx.cs" Inherits="Maddux.Pitch.forgotpwd" %>

<asp:Content ID="formContent" ContentPlaceHolderID="cphForm" runat="server">
    <form id="frmLogin" runat="server">
        <div class="row justify-content-center">
            <div class="col-12 col-lg-4">
                <div class="card">
                    <div class="text-center mb-4">
                        <asp:Label ID="lblSignIn" runat="server" CssClass="pop-400 fs-30" Text='<%$ Resources:AppResources, GetPasswordTitle %>'></asp:Label>
                    </div>

                    <div class="mb-4">
                        <asp:TextBox ID="txtEmailAddress" CssClass="pop-250 fs-20 form-control login-form-control bg-white" type="email" required pattern=".*[^ ].*" placeholder='<%$ Resources:AppResources, EmailPlaceholder %>' runat="server"></asp:TextBox>
                        <asp:Label ID="lblInvalidUserName" runat="server" CssClass="pop-250 fs-20 text-danger d-block mt-2" Visible="False" Text='<%$ Resources:AppResources, InvalidUserName %>'></asp:Label>
                        <asp:Label ID="lblInactiveUser" runat="server" CssClass="pop-250 fs-20 text-danger d-block mt-2" Visible="False" Text='<%$ Resources:AppResources, InactiveUser %>'></asp:Label>
                        <asp:RequiredFieldValidator
                            ID="rfvEmail"
                            runat="server"
                            ControlToValidate="txtEmailAddress"
                            ErrorMessage="<%$ Resources:AppResources, EmailRequired %>"
                            Display="Dynamic"
                            CssClass="text-danger fs-18 pop-250"
                            EnableClientScript="true" />

                    </div>

                    <div class="text-center">
                        <asp:Button CssClass="btn btn-primary w-100 pop-400 fs-20 text-wrap" ID="cmdLogin" runat="server" Text='<%$ Resources:AppResources, SendPasswordButton %>' />
                    </div>
                </div>
            </div>
        </div>

        <asp:Panel runat="server" ID="pnlPwdSent" CssClass="row justify-content-center mt-4" Visible="false">
            <div class="col-12 col-lg-5">
                <div class="text-white pop-400 fs-20 text-center">
                    <%= GetGlobalResourceObject("AppResources", "PasswordSentSuccess") %>
                </div>
            </div>
        </asp:Panel>

        <asp:Panel runat="server" ID="pnlPwdSentError" CssClass="row justify-content-center mt-4" Visible="false">
            <div class="col-12 col-lg-5">
                <div class="text-danger pop-400 fs-20 text-center">
                    <%= GetGlobalResourceObject("AppResources", "PasswordSentError") %>
                </div>
            </div>
        </asp:Panel>

        <div class="row justify-content-center mt-5">
            <div class="col-12 col-lg-4">
                <div class="row g-5">
                    <div class="col-12 col-md-6">
                        <a href="login.aspx" class="btn btn-primary w-100"><%= GetGlobalResourceObject("AppResources", "BackToHomeLink") %></a>
                    </div>
                    <div class="col-12 col-md-6">
                        <a href="register.aspx" class="btn btn-primary w-100"><%= GetGlobalResourceObject("AppResources", "RequestAccountLink") %></a>
                    </div>
                </div>
            </div>
        </div>
    </form>

</asp:Content>
