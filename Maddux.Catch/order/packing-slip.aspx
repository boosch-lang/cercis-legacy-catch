<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="packing-slip.aspx.cs" Inherits="Maddux.Catch.order.packing_slip" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>

    <link rel="stylesheet" href="<%= ResolveUrl("https://catch.cercis.com/css/bootstrap.min.css") %>" />
    <link rel="stylesheet" href="<%= ResolveUrl("https://catch.cercis.com/css/font-awesome.css") %>" />
    <link rel="stylesheet" href="<%= ResolveUrl("https://catch.cercis.com/css/rbstyle.css") %>" />
    <link rel="stylesheet" href="<%= ResolveUrl("https://catch.cercis.com/css/print-css.css") %>" />
    <script type="text/javascript" src="<%= ResolveUrl("https://catch.cercis.com/js/jquery-2.2.3.min.js") %>"></script>
    <script type="text/javascript" src="<%= ResolveUrl("https://catch.cercis.com/js/bootstrap.min.js") %>"></script>
    <script type="text/javascript" src="<%= ResolveUrl("https://catch.cercis.com/js/moment.min.js") %>"></script>
    <script type="text/javascript" src="<%= ResolveUrl("https://catch.cercis.com/js/utils.js") %>"></script>
    <style>
        tr td {
            padding: 2px !important;
        }

        .font-weight-normal {
            font-weight: 400 !important;
        }
    </style>
</head>
<body>
    <form runat="server">
        <div class="container">
            <div class="row">
                <div class="col-xs-3">
                    <img class="set-logo-width" src="<%= ResolveUrl("https://catch.cercis.com/img/cercis_logo_black.png") %>" />
                    <p>
                        <asp:Literal runat="server" Text="<%$ Resources:AppResources, CompanyAddressLine1 %>" />
                        <br />
                        <asp:Literal runat="server" Text="<%$ Resources:AppResources, CompanyAddressLine2 %>" />
                    </p>
                    <br />
                    <p>
                        <asp:Literal runat="server" Text="<%$ Resources:AppResources, ContactPhoneLabel %>" />
                        <asp:Literal runat="server" Text="<%$ Resources:AppResources, CompanyPhoneNumber %>" />
                        <br />
                        <asp:Literal runat="server" Text="<%$ Resources:AppResources, FaxLabel %>" />: 
                        <asp:Literal runat="server" Text="<%$ Resources:AppResources, CompanyFaxNumber %>" />
                        <br />
                        <asp:Literal runat="server" Text="<%$ Resources:AppResources, ContactEmailLabel %>" />
                        <asp:Literal runat="server" Text="<%$ Resources:AppResources, CompanyEmailAddress %>" />
                    </p>

                </div>
                <div class="col-xs-4"></div>
                <div class="col-xs-5">
                    <h1 id="lblType" runat="server">
                        <asp:Literal runat="server" Text="<%$ Resources:AppResources, PackingSlip %>" /></h1>
                    <div class="row">
                        <label class="col-xs-6">
                            <asp:Literal runat="server" Text="<%$ Resources:AppResources, ShipmentNumber %>" /></label>
                        <div class="col-xs-6 font-weight-normal">
                            <label class="font-weight-normal" runat="server" id="lblShipmentNumber" />
                        </div>
                    </div>
                    <div style="margin-bottom: 20px" class="row">
                        <label class="col-xs-6">
                            <asp:Literal runat="server" Text="<%$ Resources:AppResources, DatePrinted %>" /></label>
                        <div class="col-xs-6 font-weight-normal">
                            <label class="font-weight-normal" runat="server" id="lblDatePrinted" />
                        </div>
                    </div>

                    <div class="row">
                        <label class="col-xs-6">
                            <asp:Literal runat="server" Text="<%$ Resources:AppResources, OrderDateLabel %>" /></label>
                        <div class="col-xs-6">
                            <label class="font-weight-normal" runat="server" id="lblOrderDate" />
                        </div>
                    </div>
                    <div class="row">
                        <label class="col-xs-6">
                            <asp:Literal runat="server" Text="<%$ Resources:AppResources, OrderNumberLabel %>" /></label>
                        <div class="col-xs-6">
                            <label class="font-weight-normal" runat="server" id="lblID" />
                        </div>
                    </div>
                    <div class="row">
                        <label class="col-xs-6">
                            <asp:Literal runat="server" Text="<%$ Resources:AppResources, PurchaseOrderLabel %>" /></label>
                        <div class="col-xs-6">
                            <label class="font-weight-normal" runat="server" id="lblPONumber" />
                        </div>
                    </div>
                    <div class="row d-none">
                        <label class="col-xs-6">
                            <asp:Literal runat="server" Text="<%$ Resources:AppResources, TermsLabel %>" /></label>
                        <div class="col-xs-6">
                            <label class="font-weight-normal" runat="server" id="lblTerms" />
                        </div>
                    </div>
                    <div class="row">
                        <label class="col-xs-6">
                            <asp:Literal runat="server" Text="<%$ Resources:AppResources, VendorNumber %>" /></label>
                        <div class="col-xs-6">
                            <label runat="server" id="lblVendorNumber" />
                        </div>
                    </div>
                    <div class="row d-none">
                        <label class="col-xs-6">
                            <asp:Literal runat="server" Text="<%$ Resources:AppResources, SalesRepLabel %>" /></label>
                        <div class="col-xs-6">
                            <label class="font-weight-normal" runat="server" id="lblSalesperson" />
                        </div>
                    </div>
                    <div class="row d-none">
                        <label class="col-xs-6">
                            <asp:Literal runat="server" Text="<%$ Resources:AppResources, ShipViaLabel %>" /></label>
                        <div class="col-xs-6">
                            <label class="font-weight-normal" runat="server" id="lblShippingMethod" />
                        </div>
                    </div>
                    <div class="row d-none">
                        <label class="col-xs-6">
                            <asp:Literal runat="server" Text="<%$ Resources:AppResources, RequestedShipDateLabel %>" /></label>
                        <div class="col-xs-6">
                            <label class="font-weight-normal" runat="server" id="lblRequestedShipDate" />
                        </div>
                    </div>
                    <div id="shipDateArea" runat="server">
                        <div class="row d-none">
                            <label class="col-xs-6">
                                <asp:Literal runat="server" Text="<%$ Resources:AppResources, ShipDateLabel %>" /></label>
                            <div class="col-xs-6">
                                <label class="font-weight-normal" runat="server" id="lblShipDate" />
                            </div>
                        </div>
                        <div class="row d-none">
                            <label class="col-xs-6">
                                <asp:Literal runat="server" Text="<%$ Resources:AppResources, OrderConfirmationDateLabel %>" /></label>
                            <div class="col-xs-6">
                                <label class="font-weight-normal" runat="server" id="lblConfirmationSent" />
                            </div>
                        </div>
                        <div class="row d-none">
                            <label class="col-xs-6">
                                <asp:Literal runat="server" Text="<%$ Resources:AppResources, POSentDateLabel %>" /></label>
                            <div class="col-xs-6">
                                <label class="font-weight-normal" runat="server" id="lblPOSent" />
                            </div>
                        </div>
                    </div>

                </div>
            </div>

            <div class="row">
                <div class="col-xs-12" style="border-bottom: 1px solid black">
                    &nbsp;
                </div>
            </div>
            <div class="row" style="padding-top: 5px">
                <div class="col-xs-6">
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
                        <label runat="server" id="lblShippingPostal" />
                    </div>
                </div>
                <div class="col-xs-6 d-none">
                    <<p style="font-weight: bold">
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
                        <label runat="server" id="lblBillingZip" />
                    </div>
                </div>
            </div>
            <br />
            <div class="row">
                <div class="col-xs-12">
                    <div style="background-color: lightgray; padding: 2px">
                        <label>Catalog:</label>

                        <label runat="server" id="lblRackName" />
                    </div>
                </div>
                <div class="col-xs-12">
                    <asp:GridView ID="dgvProducts" runat="server"
                        CssClass="table table-sm"
                        GridLines="None" AutoGenerateColumns="False" ShowHeaderWhenEmpty="true"
                        ShowHeader="true" ShowFooter="false"
                        EmptyDataText='<%$ Resources:AppResources,  InvoiceGridEmpty%>'>
                        <Columns>
                            <asp:BoundField DataField="ItemNo" HeaderText='<%$ Resources:AppResources, ItemNumberHeader %>' HeaderStyle-CssClass="visible-xs visible-sm visible-md visible-lg col-xs-2" ItemStyle-CssClass="visible-xs visible-sm visible-md visible-lg col-xs-2" FooterStyle-CssClass="visible-xs visible-sm visible-md visible-lg col-xs-2" />
                            <asp:BoundField DataField="Quantity" HeaderText='<%$ Resources:AppResources, QtyHeader %>' SortExpression="DefaultQuantity" HeaderStyle-CssClass="visible-xs visible-sm visible-md visible-lg col-xs-2" ItemStyle-CssClass="visible-xs visible-sm visible-md visible-lg col-xs-2" FooterStyle-CssClass="visible-xs visible-sm visible-md visible-lg col-xs-2" />
                            <asp:BoundField DataField="ProductName" HeaderText='<%$ Resources:AppResources, DescriptionHeader %>' HeaderStyle-CssClass="visible-xs visible-sm visible-md visible-lg col-xs-5" ItemStyle-CssClass="visible-xs visible-sm visible-md visible-lg col-xs-5" FooterStyle-CssClass="visible-xs visible-sm visible-md visible-lg col-xs-5" />
                            <asp:BoundField DataField="UPCCode" HeaderText='<%$ Resources:AppResources, UPCHeader %>' HeaderStyle-CssClass="visible-xs visible-sm visible-md visible-lg col-xs-2" ItemStyle-CssClass="visible-xs visible-sm visible-md visible-lg col-xs-2" FooterStyle-CssClass="visible-xs visible-sm visible-md visible-lg col-xs-2" />
                            <asp:BoundField DataField="SuggRetail" HeaderText='<%$ Resources:AppResources, SuggestedRetail %>' HeaderStyle-CssClass="visible-xs visible-sm visible-md visible-lg col-xs-1" ItemStyle-CssClass="visible-xs visible-sm visible-md visible-lg col-xs-1" FooterStyle-CssClass="visible-xs visible-sm visible-md visible-lg col-xs-1" />
                        </Columns>
                    </asp:GridView>
                </div>
                <br />
                <div style="border-top: solid 2px darkgray" class="col-xs-12">
                    <label>
                        <asp:Literal runat="server" Text="<%$ Resources:AppResources, NotesLabel %>" /></label>
                    <br />
                    <label class="font-weight-normal" id="lblnotes" runat="server"></label>
                </div>
                <div class="col-xs-4 d-none">
                    <div class="row">
                        <p class="col-xs-6">
                            <asp:Literal runat="server" Text="<%$ Resources:AppResources, SubTotalLabel %>" />
                        </p>
                        <p class="col-xs-6 text-right" style="padding-right: 22px" id="pSubtotal" runat="server"></p>
                    </div>
                    <div id="discount1" runat="server">
                        <label class="col-xs-6" runat="server" id="lblDiscount1Desc">
                            <asp:Literal runat="server" Text="<%$ Resources:AppResources, Discount1Label %>" /></label>
                        <div class="col-xs-6 text-right">
                            <label class="font-weight-normal" runat="server" id="lblDiscount1" />
                        </div>
                    </div>
                    <div id="discount2" runat="server">
                        <label class="col-xs-6" runat="server" id="lblDiscount2Desc">
                            <asp:Literal runat="server" Text="<%$ Resources:AppResources, Discount2Label %>" /></label>
                        <div class="col-xs-6 text-right">
                            <label class="font-weight-normal" runat="server" id="lblDiscount2" />
                        </div>
                    </div>
                    <div id="discount3" runat="server">
                        <label class="col-xs-6" runat="server" id="lblDiscount3Desc">
                            <asp:Literal runat="server" Text="<%$ Resources:AppResources, Discount3Label %>" /></label>
                        <div class="col-xs-6 text-right">
                            <label class="font-weight-normal" runat="server" id="lblDiscount3" />
                        </div>
                    </div>
                    <div id="discount4" runat="server">
                        <label class="col-xs-6" runat="server" id="lblDiscount4Desc">
                            <asp:Literal runat="server" Text="<%$ Resources:AppResources, Discount4Label %>" /></label>
                        <div class="col-xs-6 text-right">
                            <label class="font-weight-normal" runat="server" id="lblDiscount4" />
                        </div>
                    </div>
                    <div id="discount5" runat="server">
                        <label class="col-xs-6" runat="server" id="lblDiscount5Desc">
                            <asp:Literal runat="server" Text="<%$ Resources:AppResources, Discount5Label %>" /></label>
                        <div class="col-xs-6 text-right">
                            <label class="font-weight-normal" runat="server" id="lblDiscount5" />
                        </div>
                    </div>
                    <div class="row">
                        <p class="col-xs-6">
                            <asp:Literal runat="server" Text="<%$ Resources:AppResources, Taxes %>" />
                        </p>
                        <p class="col-xs-6 text-right" style="padding-right: 22px" id="pTaxes" runat="server"></p>
                    </div>
                    <div class="row">
                        <p class="col-xs-6">
                            <asp:Literal runat="server" Text="<%$ Resources:AppResources, Shipping %>" />
                        </p>
                        <p class="col-xs-6 text-right" style="padding-right: 22px" id="pShipping" runat="server"></p>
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
