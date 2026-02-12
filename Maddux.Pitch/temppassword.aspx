<%@ Page Language="C#" MasterPageFile="~/Login.master" AutoEventWireup="true" CodeBehind="temppassword.aspx.cs" Inherits="Maddux.Pitch.temppassword" %>

<asp:Content ID="formContent" ContentPlaceHolderID="cphForm" runat="server">
    <style>
        .continue-btn {
            display: inline-block;
            min-width: 220px;
            max-width: 320px;
            width: auto;
        }
    </style>

    <div class="row justify-content-center">
        <div class="col-12 col-lg-5 mb-5">
            <div style="width: 100%">
                <div class="row justify-content-center mb-5">
                    <div class="col-auto" style="text-align: center">
                        <h1 class="pop-600 fs-40 text-white" style="max-width: 400px; margin: 0 auto;"><%= GetGlobalResourceObject("AppResources", "LoginHeaderText") %>
                        </h1>
                    </div>
                </div>
                <asp:Panel runat="server" ID="pnlForm" CssClass="row justify-content-center mt-4">
                    <div class="col-12">
                        <div class="row py-3 mb-4">
                            <div class="col-12 text-center text-white pop-400 fs-20">
                                <%= GetGlobalResourceObject("AppResources", "TempPasswordIntroText") %>
                            </div>
                        </div>
                        <div class="card">
                            <div class="row">
                                <div class="col-12 text-center pop-400 fs-35">
                                    <%= GetGlobalResourceObject("AppResources", "ResetPasswordHeader") %>
                                </div>
                            </div>
                            <div class="row py-3">
                                <div class="col-12">
                                    <label for="<%=txtPassword.ClientID%>" class="input-form-label"><%= GetGlobalResourceObject("AppResources", "NewPasswordLabel") %></label>
                                    <asp:TextBox ID="txtPassword" CssClass="form-control" runat="server" MaxLength="20" type="Password" autocomplete="off"></asp:TextBox>
                                    <asp:Label ID="lblEnterNewPwd" runat="server" CssClass="text-danger" Text='<%$ Resources:AppResources, EnterNewPasswordMessage %>' Visible="False"></asp:Label>
                                </div>
                            </div>
                            <div class="row py-3">
                                <div class="col-12">
                                    <label for="<%=txtConfirmPassword.ClientID%>" class="input-form-label"><%= GetGlobalResourceObject("AppResources", "ConfirmNewPasswordLabel") %></label>
                                    <asp:TextBox ID="txtConfirmPassword" CssClass="form-control" runat="server" MaxLength="20" type="password" autocomplete="newpassword"></asp:TextBox>
                                </div>
                            </div>
                            <div class="row py-3">
                                <div class="col-12">
                                    <asp:Label ID="lblInvalidPassword" runat="server" CssClass="text-danger" Text='<%$ Resources:AppResources, PasswordsDoNotMatchMessage %>' Visible="False"></asp:Label>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-12">
                                    <asp:Button ID="cmdChangePassword" runat="server" Text='<%$ Resources:AppResources, SetNewPasswordButton %>' CssClass="btn btn-primary w-100 pop-400 fs-20 text-wrap" OnClick="cmdChangePassword_Click" />
                                </div>
                            </div>
                        </div>
                    </div>
                </asp:Panel>

                <asp:Panel runat="server" ID="pnlPasswordChanged" CssClass="row justify-content-center mt-4 top-buffer" Visible="false">
                    <div class="col-12">
                        <div class="row mb-3">
                            <div class="col-12 text-white text-center pop-400 fs-20">
                                <asp:Literal Text="" ID="litSuccessMessage" runat="server" />
                            </div>
                        </div>
                        <div class="row py-3">
                            <div class="col-12 text-center">
                                <asp:Button ID="btnContinue" runat="server" Text='<%$ Resources:AppResources, ContinueButtonText %>' CssClass="btn btn-primary continue-btn pop-400 fs-20 text-wrap" OnClick="btnContinue_Click" />
                            </div>
                        </div>
                    </div>
                </asp:Panel>
            </div>
        </div>
    </div>
    <asp:HiddenField ClientIDMode="Static" ID="hidRecaptchaToken" runat="server" />
</asp:Content>

<asp:Content ID="scriptContent" ContentPlaceHolderID="cphScript" runat="server">
    <script type="text/javascript">
        $(document).ready(function () {
            $pnl = $("#<%=pnlPasswordChanged.ClientID %>");
            $pnl.delay(3000).fadeOut(500);
        });
    </script>

</asp:Content>
