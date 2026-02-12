<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="confirmation.aspx.cs" Inherits="Maddux.Catch.order.confirmation" %>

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
    </style>
</head>
<body>
    <form runat="server">
        <div class="container">
            <div class="row">
                <div class="col-xs-3">
                    <img class="set-logo-width" src="https://catch.cercis.com/img/cercis_logo_black.png" />
                    <p style="margin-top: 18px;">
                        <asp:Literal runat="server" Text="<%$ Resources:AppResources, ContactEmailLabel %>" />
                        <asp:Literal runat="server" Text="<%$ Resources:AppResources, CompanyEmailAddress %>" />
                    </p>
                </div>
                <div class="col-xs-4"></div>
                <div class="col-xs-5">
                    <h1 id="lblType" runat="server">
                        <asp:Literal runat="server" Text="<%$ Resources:AppResources, OrderConfirmationHeader %>" />
                    </h1>
                    <div class="row">
                        <label class="col-xs-6">
                            <asp:Literal runat="server" Text="<%$ Resources:AppResources, DateLabel %>" /></label>
                        <div class="col-xs-6">
                            <label runat="server" id="lblDate" />
                        </div>
                    </div>
                    <div class="row">
                        <label class="col-xs-6">
                            <asp:Literal runat="server" Text="<%$ Resources:AppResources, OrderDateLabel %>" /></label>
                        <div class="col-xs-6">
                            <label runat="server" id="lblOrderDate" />
                        </div>
                    </div>
                    <div class="row">
                        <label class="col-xs-6">
                            <asp:Literal runat="server" Text="<%$ Resources:AppResources, OrderNumberLabel %>" /></label>
                        <div class="col-xs-6">
                            <label runat="server" id="lblID" />
                        </div>
                    </div>
                    <div class="row">
                        <label class="col-xs-6">
                            <asp:Literal runat="server" Text="<%$ Resources:AppResources, PurchaseOrderLabel %>" />:</label>
                        <div class="col-xs-6">
                            <label runat="server" id="lblPONumber" />
                        </div>
                    </div>

                    <div class="row">
                        <label class="col-xs-6">
                            <asp:Literal runat="server" Text="<%$ Resources:AppResources, RequestedShipDateLabel %>" /></label>
                        <div class="col-xs-6">
                            <label runat="server" id="lblRequestedShipDate" />
                        </div>
                    </div>
                    <div id="shipDateArea" runat="server">
                        <div class="row d-none">
                            <label class="col-xs-6">
                                <asp:Literal runat="server" Text="<%$ Resources:AppResources, ShipDateLabel %>" /></label>
                            <div class="col-xs-6">
                                <label runat="server" id="lblShipDate" />
                            </div>
                        </div>
                        <div class="row d-none">
                            <label class="col-xs-6">
                                <asp:Literal runat="server" Text="<%$ Resources:AppResources, OrderSummaryDateLabel %>" /></label>
                            <div class="col-xs-6">
                                <label runat="server" id="lblConfirmationSent" />
                            </div>
                        </div>
                        <div class="row d-none">
                            <label class="col-xs-6">
                                <asp:Literal runat="server" Text="<%$ Resources:AppResources, POSentDateLabel %>" /></label>
                            <div class="col-xs-6">
                                <label runat="server" id="lblPOSent" />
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
            </div>
            <br />
            <div class="row">
                <div class="col-xs-12">
                    <div style="background-color: lightgray; padding: 2px">
                        <label>
                            <asp:Literal runat="server" Text="<%$ Resources:AppResources, CatalogLabel %>" /></label>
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
                            <asp:BoundField DataField="ItemNo" HeaderText='<%$ Resources:AppResources, ItemNumberHeader %>' HeaderStyle-CssClass="visible-xs visible-sm visible-md visible-lg col-1" ItemStyle-CssClass="visible-xs visible-sm visible-md visible-lg col-1" FooterStyle-CssClass="visible-xs visible-sm visible-md visible-lg col-xs-2 col-md-1 col-lg-1" />
                            <asp:BoundField DataField="Quantity" HeaderText='<%$ Resources:AppResources, QtyHeader %>' SortExpression="DefaultQuantity" HeaderStyle-CssClass="visible-xs visible-sm visible-md visible-lg col-2" ItemStyle-CssClass="visible-xs visible-sm visible-md visible-lg col-2" FooterStyle-CssClass="visible-xs visible-sm visible-md visible-lg col-xs-2 col-md-1 col-lg-1" />
                            <asp:BoundField DataField="ProductName" HeaderText='<%$ Resources:AppResources, DescriptionHeader %>' SortExpression="ProductName" HeaderStyle-CssClass="visible-xs visible-sm visible-md visible-lg col-5" ItemStyle-CssClass="visible-xs visible-sm visible-md visible-lg col-5" FooterStyle-CssClass="visible-xs visible-sm visible-md visible-lg col-xs-6 col-md-4 col-lg-4" />
                            <asp:BoundField DataField="UPCCode" HeaderText='<%$ Resources:AppResources, UPCHeader %>' HeaderStyle-CssClass="visible-xs visible-sm visible-md visible-lg col-2" ItemStyle-CssClass="visible-xs visible-sm visible-md visible-lg col-2" FooterStyle-CssClass="visible-xs visible-sm visible-md visible-lg col-xs-2 col-md-2 col-lg-2" />
                            <asp:BoundField DataField="Discount" HeaderText='<%$ Resources:AppResources, DiscountHeader %>' HeaderStyle-CssClass="visible-xs visible-sm visible-md visible-lg col-1" ItemStyle-CssClass="visible-xs visible-sm visible-md visible-lg col-1" FooterStyle-CssClass="visible-xs visible-sm visible-md visible-lg col-xs-2 col-md-1 col-lg-1" />
                            <asp:BoundField DataField="EachPrice" HeaderText='<%$ Resources:AppResources, EachPriceHeader %>' DataFormatString="{0:C}" HeaderStyle-CssClass="visible-xs visible-sm visible-md visible-lg col-1" ItemStyle-CssClass="visible-xs visible-sm visible-md visible-lg col-1" FooterStyle-CssClass="visible-xs visible-sm visible-md visible-lg col-xs-2 col-md-1 col-lg-1" />
                            <asp:BoundField DataField="Total" HeaderText='<%$ Resources:AppResources, TotalHeader %>' DataFormatString="{0:C}" HeaderStyle-CssClass="text-right visible-xs visible-sm visible-md visible-lg col-1" ItemStyle-CssClass="text-right visible-xs visible-sm visible-md visible-lg col-1" FooterStyle-CssClass="text-right visible-xs visible-sm visible-md visible-lg col-xs-2 col-md-2 col-lg-2" />
                        </Columns>
                    </asp:GridView>
                    <hr />
                    <table style="width: 100%">
                        <tr>
                            <td style="width: 65%; padding: 10px">
                                <label>
                                    <asp:Literal runat="server" Text="<%$ Resources:AppResources, NotesLabel %>" /></label>
                                <label id="lblnotes" runat="server"></label>
                            </td>
                            <td style="width: 35%">
                                <div class="row">
                                    <p class="col-xs-6">
                                        <asp:Literal runat="server" Text="<%$ Resources:AppResources, SubTotalLabel %>" />
                                    </p>
                                    <p class="col-xs-6 text-right" style="padding-right: 22px" id="pSubtotal" runat="server"></p>
                                </div>
                                <div id="discount1" runat="server" class="row">
                                    <label class="col-xs-6" runat="server" id="lblDiscount1Desc">
                                        <asp:Literal runat="server" Text="<%$ Resources:AppResources, Discount1Label %>" /></label>
                                    <div class="col-xs-6 text-right">
                                        <label runat="server" id="lblDiscount1" />
                                    </div>
                                </div>
                                <div id="discount2" runat="server" class="row">
                                    <label class="col-xs-6" runat="server" id="lblDiscount2Desc">
                                        <asp:Literal runat="server" Text="<%$ Resources:AppResources, Discount2Label %>" /></label>
                                    <div class="col-xs-6 text-right">
                                        <label runat="server" id="lblDiscount2" />
                                    </div>
                                </div>

                                <div id="discount3" runat="server" class="row">
                                    <label class="col-xs-6" runat="server" id="lblDiscount3Desc">
                                        <asp:Literal runat="server" Text="<%$ Resources:AppResources, Discount3Label %>" /></label>
                                    <div class="col-xs-6 text-right">
                                        <label runat="server" id="lblDiscount3" />
                                    </div>
                                </div>
                                <div id="discount4" runat="server" class="row">
                                    <label class="col-xs-6" runat="server" id="lblDiscount4Desc">
                                        <asp:Literal runat="server" Text="<%$ Resources:AppResources, Discount4Label %>" /></label>
                                    <div class="col-xs-6 text-right">
                                        <label runat="server" id="lblDiscount4" />
                                    </div>
                                </div>
                                <div id="discount5" runat="server" class="row">
                                    <label class="col-xs-6" runat="server" id="lblDiscount5Desc">
                                        <asp:Literal runat="server" Text="<%$ Resources:AppResources, Discount5Label %>" /></label>
                                    <div class="col-xs-6 text-right">
                                        <label runat="server" id="lblDiscount5" />
                                    </div>
                                </div>

                            </td>
                        </tr>
                    </table>
                </div>
                <br />
            </div>
        </div>
    </form>
    <div style="page-break-after: always"></div>

</body>
</html>
