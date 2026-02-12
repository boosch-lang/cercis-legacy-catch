<%@ Page Title="<%$ Resources:AppResources, AccountPageTitle %>" Language="C#" MasterPageFile="~/Authorized.Master" AutoEventWireup="true" CodeBehind="account.aspx.cs" Inherits="Maddux.Pitch.account" %>

<asp:Content ID="headerContent" ContentPlaceHolderID="cphHeader" runat="server">
    <style>
        .form-control {
            background-color: #F0F0F0 !important;
        }

            .form-control:disabled,
            .form-control[disabled] {
                background-color: #ffffff !important; /* desired background */
                color: #222222 !important; /* desired text color */
                opacity: 1 !important; /* override browser dimming */
                -webkit-text-fill-color: #222222 !important; /* Safari/iOS */
            }

        .btn-black:hover {
            color: white;
        }

        a, a:hover, a:visited {
            color: inherit;
        }

        /* Section card style to replace bordered divs with a clean title + thin rule + soft inputs */
        .section-card {
            background-color: #ffffff;
            border: none;
            border-radius: 6px;
            margin-bottom: 50px;
        }

            .section-card .section-title {
                margin: 0 0 0.35rem 0;
                font-weight: 500;
                font-size: 1.125rem;
                color: #222222;
            }

            .section-card .section-hr {
                border: none;
                border-top: 1px solid #000;
                margin: 1rem 0 1.5rem 0;
            }

            /* Scope lighter, rounded inputs to section-card only so other pages remain unchanged */
            .section-card .form-control {
                background-color: #F0F0F0;
                border-radius: 6px;
                height: 36px;
                padding: 0.375rem 0.75rem;
                color: #222222;
                box-shadow: inset 0 1px 0 rgba(0,0,0,0.02);
            }

                .section-card .form-control[disabled],
                .section-card .form-control:disabled {
                    background-color: #ffffff !important; /* desired background */
                    color: #222222 !important; /* desired text color */
                    opacity: 1 !important; /* override browser dimming */
                    -webkit-text-fill-color: #222222 !important; /* Safari/iOS */
                }

            /* spacing between stacked rows inside the card */
            .section-card .row + .row {
                margin-top: 0.75rem;
            }

            /* small spacing for columns in the card */
            .section-card .col-12.col-md-6 {
                padding-bottom: 0.75rem;
            }

        /* ensure labels are block and slightly separated from inputs */
        .input-form-label {
            display: block;
            margin-bottom: 0.35rem;
        }
    </style>
</asp:Content>
<asp:Content ID="bodyContent" ContentPlaceHolderID="cphBody" runat="server">
    <div class="row p-5 align-items-center mx-5">
        <div class="col">
            <span class="pop-400 fs-25"><%= GetGlobalResourceObject("AppResources", "AccountProfileHeader") %></span>
        </div>
        <div class="col-auto">
            <asp:Button ID="cmdSave" runat="server" Text='<%$ Resources:AppResources, SaveButton %>' CssClass="btn btn-primary" Style="padding-left: 80px; padding-right: 80px;" OnClick="cmdSave_Click" />
        </div>
    </div>

    <div class="row">

        <div class="col-10">


            <div class="row px-5 mx-5">
                <asp:Panel runat="server" ID="pnlAccountChanged" CssClass="col-lg-12 col-md-12 col-sm-12" Visible="false">
                    <div class="alert alert-success d-flex justify-content-between align-items-center" role="alert">
                        <%= GetGlobalResourceObject("AppResources", "AccountChangesSaved") %>
                        <a class="close" data-bs-dismiss="alert" aria-label="Close">
                            <i class="far fa-times-circle" aria-hidden="true"></i>
                        </a>
                    </div>
                </asp:Panel>


                <asp:Literal runat="server" ID="litMessage"></asp:Literal>
            </div>

            <div class="row fs-25 section-card px-5 mx-5">
                <div class="col-12">
                    <div class="row">
                        <div class="col-12">
                            <h3 class="pop-400 fs-20 section-title"><%= GetGlobalResourceObject("AppResources", "PhoneEmailHeader") %></h3>
                            <hr class="section-hr" />
                        </div>
                    </div>

                    <div class="row">
                        <div class="col-12 col-md-6">
                            <label for="<%#txtPhone.ClientID%>" class="input-form-label pop-400 fs-20"><%= GetGlobalResourceObject("AppResources", "PhoneLabel") %></label>
                            <asp:TextBox class="form-control phone phoneValidator" ID="txtPhone" runat="server" Width="100%" MaxLength="50"></asp:TextBox>
                        </div>
                        <div class="col-12 col-md-6">
                            <label for="<%#txtEmail.ClientID%>" class="input-form-label pop-400 fs-20"><%= GetGlobalResourceObject("AppResources", "EmailLabel") %></label>
                            <asp:TextBox CssClass="form-control" type="email" ID="txtEmail" runat="server" Width="100%" required MaxLength="70"></asp:TextBox>
                            <asp:RequiredFieldValidator
                                ID="rfvEmail"
                                runat="server"
                                ControlToValidate="txtEmail"
                                ErrorMessage="<%$ Resources:AppResources, EmailRequired %>"
                                Display="Dynamic"
                                CssClass="text-danger fs-12 pop-250"
                                EnableClientScript="true" />
                            <asp:RegularExpressionValidator
                                ID="revEmail"
                                runat="server"
                                ControlToValidate="txtEmail"
                                ValidationExpression="\w+@[a-zA-Z_]+?\.[a-zA-Z]{2,3}"
                                ErrorMessage="<%$ Resources:AppResources, EmailInvalid %>"
                                Display="Dynamic"
                                CssClass="text-danger fs-12 pop-250"
                                EnableClientScript="true" />
                        </div>

                    </div>

                    <div class="row">
                        <div class="col-12 col-md-6">
                            <label for="<%#ddlPreferredLanguage.ClientID%>" class="input-form-label pop-400 fs-20"><%= GetGlobalResourceObject("AppResources", "PreferredLanguage") %></label>
                            <asp:DropDownList ID="ddlPreferredLanguage" CssClass="form-control preferredLanguage" runat="server">
                            </asp:DropDownList>
                        </div>
                        <div class="col-12 col-md-6">
                            <label for="<%#txtAltEmail.ClientID%>" class="input-form-label pop-400 fs-20"><%= GetGlobalResourceObject("AppResources", "AlternateEmailLabel") %></label>
                            <asp:TextBox CssClass="form-control" ID="txtAltEmail" type="email" runat="server" Width="100%" MaxLength="70"></asp:TextBox>
                            <asp:RegularExpressionValidator
                                ID="revAltEmail"
                                runat="server"
                                ControlToValidate="txtAltEmail"
                                ValidationExpression="\w+@[a-zA-Z_]+?\.[a-zA-Z]{2,3}"
                                ErrorMessage="<%$ Resources:AppResources, EmailInvalid %>"
                                Display="Dynamic"
                                CssClass="text-danger fs-12 pop-250"
                                EnableClientScript="true" />
                        </div>

                    </div>
                </div>
            </div>

            <div class="row fs-20 section-card px-5 mx-5">
                <div class="col-12">
                    <div class="row">
                        <div class="col-12">
                            <h3 class="pop-400 fs-20 mb-0 section-title"><%= GetGlobalResourceObject("AppResources", "BillingAddressHeader") %></h3>
                            <hr class="section-hr" />
                        </div>
                    </div>

                    <div class="row">
                        <div class="col-12 col-md-6">
                            <label for="<%#txtBillingCompany.ClientID%>" class="input-form-label pop-400 fs-20"><%= GetGlobalResourceObject("AppResources", "CompanyNameLabel") %></label>
                            <asp:TextBox ID="txtBillingCompany" CssClass="form-control billingCompany" runat="server" Enabled="false"></asp:TextBox>
                        </div>
                        <div class="col-12 col-md-6">
                            <label for="<%#ddlBillingSalutation.ClientID%>" class="input-form-label pop-400 fs-20"><%= GetGlobalResourceObject("AppResources", "TitleLabel") %></label>
                            <asp:DropDownList ID="ddlBillingSalutation" CssClass="form-control billingTitle" runat="server"></asp:DropDownList>
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-12 col-md-6">
                            <label for="<%#txtBillingFirstName.ClientID%>" class="input-form-label pop-400 fs-20"><%= GetGlobalResourceObject("AppResources", "FirstNameLabel") %></label>
                            <asp:TextBox ID="txtBillingFirstName" CssClass="form-control billingFirst" runat="server" MaxLength="50"></asp:TextBox>
                        </div>
                        <div class="col-12 col-md-6">
                            <label for="<%#txtBillingLastName.ClientID%>" class="input-form-label pop-400 fs-20"><%= GetGlobalResourceObject("AppResources", "LastNameLabel") %></label>
                            <asp:TextBox ID="txtBillingLastName" CssClass="form-control billingLast" runat="server" MaxLength="50"></asp:TextBox>
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-12 col-md-6">
                            <label for="<%#txtBillingPhone.ClientID%>" class="input-form-label pop-400 fs-20"><%= GetGlobalResourceObject("AppResources", "BillingPhoneLabel") %></label>
                            <asp:TextBox CssClass="form-control billingPhone phoneValidator" ID="txtBillingPhone" runat="server" Width="100%" MaxLength="50"></asp:TextBox>
                        </div>
                        <div class="col-12 col-md-6">
                            <label for="<%#txtBillingAddress.ClientID%>" class="input-form-label pop-400 fs-20"><%= GetGlobalResourceObject("AppResources", "AddressLabel") %></label>
                            <asp:TextBox ID="txtBillingAddress" TextMode="SingleLine" Height="37" CssClass="form-control billingAddress" runat="server" MaxLength="75" Enabled="false"></asp:TextBox>
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-12 col-md-6">
                            <label for="<%#txtBillingCity.ClientID%>" class="input-form-label pop-400 fs-20"><%= GetGlobalResourceObject("AppResources", "CityLabel") %></label>
                            <asp:TextBox ID="txtBillingCity" CssClass="form-control billingCity" runat="server" MaxLength="50" Enabled="false"></asp:TextBox>
                        </div>
                        <div class="col-12 col-md-6">
                            <label for="<%#ddlBillingProvince.ClientID%>" class="input-form-label pop-400 fs-20"><%= GetGlobalResourceObject("AppResources", "ProvinceLabel") %></label>
                            <asp:DropDownList ID="ddlBillingProvince" DataTextField="StateId" DataValueField="StateName" CssClass="form-control billingProvince" runat="server" Enabled="false"></asp:DropDownList>
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-12 col-md-6">
                            <label for="<%#ddlBillingCountry.ClientID%>" class="input-form-label pop-400 fs-20"><%= GetGlobalResourceObject("AppResources", "CountryLabel") %></label>
                            <asp:DropDownList ID="ddlBillingCountry" DataTextField="CountryName" DataValueField="CountryCode" CssClass="form-control billingCountry" runat="server" Enabled="false"></asp:DropDownList>
                        </div>
                        <div class="col-12 col-md-6">
                            <label for="<%#txtBillingPostalCode.ClientID%>" class="input-form-label pop-400 fs-20"><%= GetGlobalResourceObject("AppResources", "PostalCodeLabel") %></label>
                            <asp:TextBox ID="txtBillingPostalCode" CssClass="form-control billingPostal" runat="server" MaxLength="50" Enabled="false"></asp:TextBox>
                        </div>
                    </div>
                </div>
            </div>

            <div class="row fs-25 section-card px-5 mx-5">
                <div class="col-12">
                    <div class="row">
                        <div class="col-12">
                            <h3 class="pop-400 fs-20 section-title"><%= GetGlobalResourceObject("AppResources", "BusinessShippingHeader") %></h3>
                            <hr class="section-hr" />
                        </div>
                    </div>

                    <div class="row">
                        <div class="col-12 col-md-6">
                            <label for="<%#txtShippingCompany.ClientID%>" class="input-form-label pop-400 fs-20"><%= GetGlobalResourceObject("AppResources", "CompanyNameLabel") %></label>
                            <asp:TextBox ID="txtShippingCompany" CssClass="form-control" runat="server" Enabled="false"></asp:TextBox>
                        </div>
                        <div class="col-12 col-md-6">
                            <label for="<%#ddlShippingSalutation.ClientID%>" class="input-form-label pop-400 fs-20"><%= GetGlobalResourceObject("AppResources", "TitleLabel") %></label>
                            <asp:DropDownList ID="ddlShippingSalutation" CssClass="form-control shippingTitle" runat="server"></asp:DropDownList>
                        </div>
                    </div>

                    <div class="row">
                        <div class="col-12 col-md-6">
                            <label for="<%#txtShippingFirstName.ClientID%>" class="input-form-label pop-400 fs-20"><%= GetGlobalResourceObject("AppResources", "FirstNameLabel") %></label>
                            <asp:TextBox ID="txtShippingFirstName" CssClass="form-control shippingFirst" runat="server" MaxLength="50"></asp:TextBox>
                        </div>
                        <div class="col-12 col-md-6">
                            <label for="<%#txtShippingLastName.ClientID%>" class="input-form-label pop-400 fs-20"><%= GetGlobalResourceObject("AppResources", "LastNameLabel") %></label>
                            <asp:TextBox ID="txtShippingLastName" CssClass="form-control shippingLast" runat="server" MaxLength="50"></asp:TextBox>
                        </div>
                    </div>

                    <div class="row">
                        <div class="col-12">
                            <label for="<%#txtShippingAddress.ClientID%>" class="input-form-label pop-400 fs-20"><%= GetGlobalResourceObject("AppResources", "AddressLabel") %></label>
                            <asp:TextBox ID="txtShippingAddress" TextMode="SingleLine" Height="37" CssClass="form-control shippingAddress" runat="server" MaxLength="75" Enabled="false"></asp:TextBox>
                        </div>
                    </div>

                    <div class="row">
                        <div class="col-12 col-md-6">
                            <label for="<%#txtShippingCity.ClientID%>" class="input-form-label pop-400 fs-20"><%= GetGlobalResourceObject("AppResources", "CityLabel") %></label>
                            <asp:TextBox ID="txtShippingCity" CssClass="form-control shippingCity" runat="server" MaxLength="50" Enabled="false"></asp:TextBox>
                        </div>
                        <div class="col-12 col-md-6">
                            <label for="<%#ddlShippingProvince.ClientID%>" class="input-form-label pop-400 fs-20"><%= GetGlobalResourceObject("AppResources", "ProvinceLabel") %></label>
                            <asp:DropDownList ID="ddlShippingProvince" DataTextField="StateId" DataValueField="StateName" CssClass="form-control shippingProvince" runat="server" Enabled="false"></asp:DropDownList>
                        </div>
                    </div>

                    <div class="row">
                        <div class="col-12 col-md-6">
                            <label for="<%#ddlShippingCountry.ClientID%>" class="input-form-label pop-400 fs-20"><%= GetGlobalResourceObject("AppResources", "CountryLabel") %></label>
                            <asp:DropDownList ID="ddlShippingCountry" CssClass="form-control shippingCountry" DataTextField="CountryCode" DataValueField="CountryName" runat="server" Enabled="false">
                                <asp:ListItem Text="---Select Country---" Value=""></asp:ListItem>
                            </asp:DropDownList>
                        </div>
                        <div class="col-12 col-md-6">
                            <label for="<%#txtShippingPostalCode.ClientID%>" class="input-form-label pop-400 fs-20"><%= GetGlobalResourceObject("AppResources", "PostalCodeLabel") %></label>
                            <asp:TextBox ID="txtShippingPostalCode" CssClass="form-control shippingPostal" runat="server" MaxLength="50" Enabled="false"></asp:TextBox>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>


</asp:Content>
<asp:Content ID="scriptContent" ContentPlaceHolderID="cphScript" runat="server">
    <script type="text/javascript">
        var flgDirty = false;
        $(document).ready(function () {
            $pnl = $("#<%= pnlAccountChanged.ClientID %>");
            $pnl.delay(10000).fadeOut(500);
        });

        window.onbeforeunload = function () {
            if (flgDirty) {
                return '<%= GetGlobalResourceObject("AppResources", "PhoneEmailHeader") %>';
            }
        };

        window.onload = function () {
            $('input,checkbox,textarea,radio,select').bind('change', function (event) { flgDirty = true })
            $('#<%= cmdSave.ClientID %>').bind('click', function (event) { flgDirty = false })
        }
    </script>
</asp:Content>
