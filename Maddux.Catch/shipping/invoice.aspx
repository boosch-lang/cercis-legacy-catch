<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="invoice.aspx.cs" Inherits="Maddux.Catch.shipping.invoice" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <link rel="stylesheet" href="<%= ResolveUrl("https://catch.cercis.com/css/bootstrap.min.css") %>" />
    <link rel="stylesheet" href="<%= ResolveUrl("https://catch.cercis.com/css/rbstyle.css") %>" />
    <link rel="stylesheet" href="<%= ResolveUrl("https://catch.cercis.com/css/print-css.css") %>" />
    <style>
        tr td {
            padding: 2px !important;
        }

        label {
            margin-bottom: 0;
        }
    </style>
</head>
<body>
    <form runat="server">
        <div class="container">
            <div class="row">
                <div class="col-xs-3">
                    <img class="set-logo-width" src="https://catch.cercis.com/img/cercis_logo_black.png" />
                </div>
                <div class="col-xs-4">
                    <asp:Literal runat="server" Text="<%$ Resources:AppResources, CompanyAddressLine1 %>" />
                    <br />
                    <asp:Literal runat="server" Text="<%$ Resources:AppResources, CompanyAddressLine2 %>" />
                    <br />
                    <asp:Literal runat="server" Text="<%$ Resources:AppResources, ContactPhoneLabel %>" />
                    &nbsp;
                    <asp:Literal runat="server" Text="<%$ Resources:AppResources, CompanyPhoneNumber %>" />
                    <br />
                    <asp:Literal runat="server" Text="<%$ Resources:AppResources, FaxLabel %>" />:
                    &nbsp;
                    <asp:Literal runat="server" Text="<%$ Resources:AppResources, CompanyFaxNumber %>" />
                    <br />
                    <asp:Literal runat="server" Text="<%$ Resources:AppResources, ContactEmailLabel %>" />
                    &nbsp;
                    <asp:Literal runat="server" Text="<%$ Resources:AppResources, CompanyEmailAddress %>" />
                </div>
                <div class="col-xs-5">
                    <div class="text-align: right;">
                        <h1 id="lblType" runat="server">
                            <asp:Literal runat="server" Text="<%$ Resources:AppResources, InvoiceHeader %>" />
                        </h1>
                        <div class="row">
                            <label class="col-xs-6">
                                <asp:Literal runat="server" Text="<%$ Resources:AppResources, InvoiceNumberLabel %>" />
                            </label>
                            <div class="col-xs-6">
                                <label runat="server" id="lblInvoiceNumber" />
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <br />
            <hr style="border-top: 1px solid #000; margin: 0;" />
            <br />
            <div class="row">
                <div class="col-xs-4">
                    <p style="font-weight: bold">
                        <asp:Literal runat="server" Text="<%$ Resources:AppResources, BillToHeader %>" />
                    </p>
                    <div>
                        <label runat="server" id="lblBillingName" />
                    </div>
                    <div>
                        <label runat="server" id="lblBillingAddress" />
                    </div>
                    <div>
                        <label runat="server" id="lblBillingCity" />
                        ,
                        <label runat="server" id="lblBillingState" />
                        &nbsp;<label runat="server" id="lblBillingZip" />
                    </div>
                </div>
                <div class="col-xs-4">
                    <p style="font-weight: bold">
                        <asp:Literal runat="server" Text="<%$ Resources:AppResources, ShipToHeader %>" />
                    </p>
                    <div>
                        <label runat="server" id="lblShippingName" />
                    </div>
                    <div>
                        <label runat="server" id="lblShippingAddress" />
                    </div>
                    <div>
                        <label runat="server" id="lblShippingCity" />
                        ,
                        <label runat="server" id="lblShippingState" />
                        &nbsp;<label runat="server" id="lblShippingPostal" />
                    </div>
                </div>
                <div class="col-xs-4">
                    <div class="row">
                        <label class="col-xs-6">
                            <asp:Literal runat="server" Text="<%$ Resources:AppResources, InvoiceDateLabel %>" />
                        </label>
                        <div class="col-xs-6">
                            <label runat="server" id="lblInvoiceDate" />
                        </div>
                    </div>
                    <div class="row">
                        <label class="col-xs-6">
                            <asp:Literal runat="server" Text="<%$ Resources:AppResources, OrderNumberLabel %>" />
                        </label>
                        <div class="col-xs-6">
                            <label runat="server" id="lblID" />
                        </div>
                    </div>
                    <div class="row">
                        <label class="col-xs-6">
                            <asp:Literal runat="server" Text="<%$ Resources:AppResources, PurchaseOrderLabel %>" />
                        </label>
                        <div class="col-xs-6">
                            <label runat="server" id="lblPONumber" />
                        </div>
                    </div>
                    <div class="row">
                        <label class="col-xs-6">
                            <asp:Literal runat="server" Text="<%$ Resources:AppResources, TermsLabel %>" />
                        </label>
                        <div class="col-xs-6">
                            <label runat="server" id="lblTerms" />
                        </div>
                    </div>
                    <div class="row">
                        <label class="col-xs-6">
                            <asp:Literal runat="server" Text="<%$ Resources:AppResources, VendorNumber %>" />
                        </label>
                        <div class="col-xs-6">
                            <label runat="server" id="lblVendorNumber" />
                        </div>
                    </div>
                    <div class="row">
                        <label class="col-xs-6">
                            <asp:Literal runat="server" Text="<%$ Resources:AppResources, SalesRepLabel %>" />
                        </label>
                        <div class="col-xs-6">
                            <label runat="server" id="lblSalesperson" />
                        </div>
                    </div>
                    <div class="row d-none">
                        <label class="col-xs-6">
                            <asp:Literal runat="server" Text="<%$ Resources:AppResources, ShipViaLabel %>" />
                        </label>
                        <div class="col-xs-6">
                            <label runat="server" id="lblShippingMethod" />
                        </div>
                    </div>
                    <div class="row d-none">
                        <label class="col-xs-6">
                            <asp:Literal runat="server" Text="<%$ Resources:AppResources, RequestedShipDateLabel %>" />
                        </label>
                        <div class="col-xs-6">
                            <label runat="server" id="lblRequestedShipDate" />
                        </div>
                    </div>
                    <div id="shipDateArea" runat="server">
                        <div class="row d-none">
                            <label class="col-xs-6">
                                <asp:Literal runat="server" Text="<%$ Resources:AppResources, ShipDateLabel %>" />
                            </label>
                            <div class="col-xs-6">
                                <label runat="server" id="lblShipDate" />
                            </div>
                        </div>
                        <div class="row d-none">
                            <label class="col-xs-6">
                                <asp:Literal runat="server" Text="<%$ Resources:AppResources, OrderConfirmationDateLabel %>" />
                            </label>
                            <div class="col-xs-6">
                                <label runat="server" id="lblConfirmationSent" />
                            </div>
                        </div>
                        <div class="row d-none">
                            <label class="col-xs-6">
                                <asp:Literal runat="server" Text="<%$ Resources:AppResources, POSentDateLabel %>" />
                            </label>
                            <div class="col-xs-6">
                                <label runat="server" id="lblPOSent" />
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <br />
            <br />
            <div class="row">
                <div class="col-xs-12">
                    <div style="lightgray; padding: 2px">
                        <label>
                            <asp:Literal runat="server" Text="<%$ Resources:AppResources, CatalogLabel %>" />
                        </label>

                        <label runat="server" id="lblRackName" />
                    </div>
                </div>
                <div class="col-xs-12">
                    <asp:GridView ID="dgvProducts" runat="server"
                        CssClass="table table-sm"
                        GridLines="None" AutoGenerateColumns="False" ShowHeaderWhenEmpty="true"
                        ShowHeader="true" ShowFooter="false"
                        EmptyDataText="There are no products on this rack.">
                        <Columns>
                            <asp:BoundField
                                DataField="ItemNo"
                                HeaderText='<%$ Resources:AppResources, ItemNumberHeader %>'
                                ItemStyle-CssClass="col-xs-2" />
                            <asp:BoundField
                                DataField="Quantity"
                                HeaderText='<%$ Resources:AppResources, QtyHeader %>'
                                SortExpression="DefaultQuantity"
                                ItemStyle-CssClass="col-xs-1" />
                            <asp:BoundField DataField="ProductName"
                                HeaderText='<%$ Resources:AppResources, DescriptionHeader %>'
                                ItemStyle-CssClass="col-xs-4" />
                            <asp:BoundField
                                DataField="Discount"
                                HeaderText='<%$ Resources:AppResources, DiscountHeader %>'
                                HeaderStyle-CssClass="text-right"
                                ItemStyle-CssClass="text-right col-xs-1" />
                            <asp:BoundField
                                DataField="DiscountedEachPrice"
                                HeaderText='<%$ Resources:AppResources, EachPriceHeader %>'
                                DataFormatString="{0:C}"
                                HeaderStyle-CssClass="text-right"
                                ItemStyle-CssClass="text-right col-xs-2" />
                            <asp:BoundField
                                DataField="Total"
                                HeaderText='<%$ Resources:AppResources, TotalHeader %>'
                                DataFormatString="{0:C}"
                                HeaderStyle-CssClass="text-right"
                                ItemStyle-CssClass="text-right col-xs-2" />
                        </Columns>
                    </asp:GridView>
                </div>
                <br />
                <div class="col-xs-8">
                    <label>
                        <asp:Literal runat="server" Text="<%$ Resources:AppResources, NotesLabel %>" />
                    </label>
                    <label id="lblnotes" runat="server"></label>
                </div>
                <div class="col-xs-4">
                    <div class="row">
                        <p class="col-xs-6">
                            <asp:Literal runat="server" Text="<%$ Resources:AppResources, SubTotalLabel %>" />
                        </p>
                        <p class="col-xs-6 text-right" style="padding-right: 22px" runat="server" id="pSubtotal"></p>
                    </div>
                    <div id="discountTotal" runat="server" class="row">
                        <p class="col-xs-6">
                            <asp:Literal runat="server" Text="<%$ Resources:AppResources, DiscountHeader %>" />
                        </p>
                        <p class="col-xs-6 text-right" id="pDiscountTotal" runat="server"></p>
                    </div>
                    <div id="discount1" runat="server" class="row">
                        <p class="col-xs-6" runat="server" id="lblDiscount1Desc">
                            <asp:Literal runat="server" Text="<%$ Resources:AppResources, Discount1Label %>" />
                        </p>
                        <p class="col-xs-6 text-right" style="padding-right: 22px" runat="server" id="lblDiscount1"></p>
                    </div>
                    <div id="discount2" runat="server" class="row">
                        <p class="col-xs-6" runat="server" id="lblDiscount2Desc">
                            <asp:Literal runat="server" Text="<%$ Resources:AppResources, Discount2Label %>" />
                        </p>
                        <p class="col-xs-6 text-right" style="padding-right: 22px" runat="server" id="lblDiscount2"></p>
                    </div>
                    <div id="discount3" runat="server" class="row">
                        <p class="col-xs-6" runat="server" id="lblDiscount3Desc">
                            <asp:Literal runat="server" Text="<%$ Resources:AppResources, Discount3Label %>" />
                        </p>
                        <p class="col-xs-6 text-right" style="padding-right: 22px" runat="server" id="lblDiscount3"></p>
                    </div>
                    <div id="discount4" runat="server" class="row">
                        <p class="col-xs-6" runat="server" id="lblDiscount4Desc">
                            <asp:Literal runat="server" Text="<%$ Resources:AppResources, Discount4Label %>" />
                        </p>
                        <p class="col-xs-6 text-right" style="padding-right: 22px" runat="server" id="lblDiscount4"></p>
                    </div>
                    <div id="discount5" runat="server" class="row">
                        <p class="col-xs-6" runat="server" id="lblDiscount5Desc">
                            <asp:Literal runat="server" Text="<%$ Resources:AppResources, Discount5Label %>" />
                        </p>
                        <p class="col-xs-6 text-right" style="padding-right: 22px" runat="server" id="lblDiscount5"></p>
                    </div>
                    <div class="row">
                        <p class="col-xs-6">
                            <asp:Literal runat="server" Text="<%$ Resources:AppResources, FreightLabel %>" />
                        </p>
                        <p class="col-xs-6 text-right" style="padding-right: 22px" id="pShipping" runat="server"></p>
                    </div>
                    <div id="gstDiv" class="row">
                        <p id="TaxTypeText" runat="server" class="col-xs-6">
                            <asp:Literal runat="server" Text="<%$ Resources:AppResources, GSTLabel %>" />
                        </p>
                        <p class="col-xs-6 text-right" style="padding-right: 22px" id="GSTText" runat="server"></p>
                    </div>

                    <div class="row">
                        <p class="col-xs-6">
                            <asp:Literal runat="server" Text="<%$ Resources:AppResources, TotalHeader %>" />
                        </p>
                        <p class="col-xs-6 text-right" style="padding-right: 22px" id="pTotal" runat="server"></p>
                    </div>
                </div>
            </div>
        </div>
    </form>
    <div style="page-break-after: always"></div>
</body>
</html>
