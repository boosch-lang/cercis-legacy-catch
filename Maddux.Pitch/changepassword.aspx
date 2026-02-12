<%@ Page Title="<%$ Resources:AppResources, ChangePasswordPageTitle %>" Language="C#" MasterPageFile="~/Authorized.Master" AutoEventWireup="true" CodeBehind="changepassword.aspx.cs" Inherits="Maddux.Pitch.changepassword" %>

<asp:Content ID="headerContent" ContentPlaceHolderID="cphHeader" runat="server">
    <style>
       
    </style>
</asp:Content>
<asp:Content ID="bodyContent" ContentPlaceHolderID="cphBody" runat="server">
    <div class="row mt-5 px-5 align-items-center bg-white">
        <div class="col-12">
            <div class="row p-5">
                <div class="col-auto">
                    <span class="pop-400 fs-25"><%= GetGlobalResourceObject("AppResources", "ChangePasswordTitle") %></span>
                </div>
            </div>
            <div class="row pop-300 fs-20 px-5">
                <asp:Panel runat="server" ID="pnlPasswordChanged" CssClass="col-lg-12 col-md-12 col-sm-12 top-buffer" Visible="false">
                    <div class="alert alert-success d-flex justify-content-between align-items-center fade show" role="alert">
                        <%= GetGlobalResourceObject("AppResources", "PasswordChangedSuccess") %>
                        <a class="close" data-bs-dismiss="alert" aria-label="close">
                            <i class="far fa-times-circle" aria-hidden="true"></i>
                        </a>
                    </div>
                </asp:Panel>
            </div>

            <div class="row px-5">
                <div class="col-12 col-md-4">
                    <div class="card p-4">
                        <div class="row">
                            <div class="col-12">
                                <label for="<%#txtOriginalPassword.ClientID%>" class="pop-400 fs-16  mb-2"><%= GetGlobalResourceObject("AppResources", "OriginalPasswordLabel") %></label>
                                <asp:TextBox ID="txtOriginalPassword" CssClass="form-control login-form-control" runat="server" MaxLength="20" TextMode="Password" required></asp:TextBox>
                                <asp:Label ID="lblEnterOriginalPwd" runat="server" CssClass="text-danger fs-16 ms-200" Text='<%# GetGlobalResourceObject("AppResources", "EnterOriginalPassword") %>' Visible="False"></asp:Label>
                                <asp:RequiredFieldValidator
                                    ID="rfvOriginalPassword"
                                    runat="server"
                                    ControlToValidate="txtOriginalPassword"
                                    ErrorMessage="<%$ Resources:AppResources, EnterOriginalPassword %>"
                                    Display="Dynamic"
                                    CssClass="text-danger fs-18 pop-250"
                                    EnableClientScript="true" />
                            </div>
                        </div>
                        <div class="row">
                            <div class="col-12 mt-3">
                                <label for="<%#txtPassword.ClientID%>" class="pop-400 fs-16  mb-2"><%= GetGlobalResourceObject("AppResources", "NewPasswordLabel") %></label>
                                <asp:TextBox ID="txtPassword" CssClass="form-control login-form-control" runat="server" MaxLength="20" TextMode="Password" required></asp:TextBox>
                                <asp:Label ID="lblEnterNewPwd" runat="server" CssClass="text-danger fs-16 ms-200" Text='<%# GetGlobalResourceObject("AppResources", "EnterNewPassword") %>' Visible="False"></asp:Label>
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
                        <div class="row">
                            <div class="col-12 mt-3">
                                <label for="<%#txtConfirmPassword.ClientID%>" class="pop-400 fs-16 mb-2"><%= GetGlobalResourceObject("AppResources", "ConfirmNewPasswordLabel") %></label>
                                <asp:TextBox ID="txtConfirmPassword" CssClass="form-control login-form-control" runat="server" MaxLength="20" TextMode="Password" required></asp:TextBox>
                                <asp:Label ID="lblInvalidPassword" runat="server" CssClass="text-danger fs-14 ms-200" Visible="False"></asp:Label>
                                <asp:RequiredFieldValidator
                                    ID="rfvConfirmPassword"
                                    runat="server"
                                    ControlToValidate="txtConfirmPassword"
                                    ErrorMessage="<%$ Resources:AppResources, ConfirmPasswordRequired %>"
                                    Display="Dynamic"
                                    CssClass="text-danger fs-18 pop-250"
                                    EnableClientScript="true" />

                                <asp:CompareValidator
                                    ID="cvPassword"
                                    runat="server"
                                    ControlToValidate="txtConfirmPassword"
                                    ControlToCompare="txtPassword"
                                    Operator="Equal"
                                    Type="String"
                                    ErrorMessage="<%$ Resources:AppResources, PasswordMismatch %>"
                                    Display="Dynamic"
                                    CssClass="text-danger fs-18 pop-250"
                                    EnableClientScript="true" />

                            </div>
                        </div>
                        <div class="row my-4">
                            <div class="col-12">
                                <asp:Button ID="cmdChangePassword" runat="server" Text='<%$ Resources:AppResources, ChangePasswordButton %>' CssClass="btn btn-primary text-wrap w-100" Style="padding-left: 30px; padding-right: 30px;" OnClick="cmdChangePassword_Click" />
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
<asp:Content ID="scriptContent" ContentPlaceHolderID="cphScript" runat="server">
    <script type="text/javascript">

        $(document).ready(function () {
            $pnl = $("#<%#pnlPasswordChanged.ClientID %>");
            $pnl.delay(3000).fadeOut(500);
        });
    </script>

</asp:Content>
