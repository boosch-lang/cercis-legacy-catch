<%@ Page Title="<%$ Resources:AppResources, OrderDetailsTitle %>" Language="C#" AutoEventWireup="true" CodeBehind="orderdetail.aspx.cs" Inherits="Maddux.Pitch.orderdetail" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
</head>
<body>
    <form id="frmRack" runat="server">
        <div id="litError" style="padding-top: 10px" runat="server"></div>
        <div class="row">
            <div class="col-12">
                <asp:ListView ID="lvRacks"
                    runat="server"
                    Visible="true"
                    DataKeyNames="RackID"
                    ClientIDMode="Predictable">
                    <ItemTemplate>
                        <div class="row">
                            <div class="row">
                                <div class="col-auto bg-accent rounded-25">
                                    <img src="<%# Eval("RackImage") %>" class="card-img-top rounded-25 img-fluid" style="max-height: 200px; max-width: 200px; min-height: 200px; min-width: 200px;" data-toggle="modal" data-target=".modal-profile-lg" />
                                </div>
                                <div class="col">
                                    <div class="row py-3">
                                        <div class="col-12">
                                            <div class="rack-discount-container">
                                                <h3 style="margin-top: 0px;"><%# Eval("RackName") %></h3>
                                                <asp:PlaceHolder runat="server" Visible='<%# (Double)Eval("Discount") > 0 %>'>
                                                    <div class="rack-discount-overlay pop-400"><%# ((Double)Eval("Discount")) %>% <%= GetGlobalResourceObject("AppResources", "VolumeDiscountLabel") %></div>
                                                </asp:PlaceHolder>
                                            </div>
                                        </div>
                                        <div class="col-12 col-md-4">
                                            <h4 class="font-weight-bold"><%= GetGlobalResourceObject("AppResources", "PurchaseOrderLabel") %></h4>
                                            <p><%# Eval("PurchaseOrderNumber") %></p>
                                        </div>
                                        <asp:PlaceHolder runat="server" Visible='<%# (bool)Eval("IsShipped") %>'>
                                            <div class="col-12 col-md-4">
                                                <h4 class="font-weight-bold"><%= GetGlobalResourceObject("AppResources", "ShipToHeader") %></h4>
                                                <p><%# Eval("ShipTo") %></p>
                                            </div>
                                        </asp:PlaceHolder>
                                        <div class="col-12 col-md-4">
                                            <h4 class="font-weight-bold"><%= GetGlobalResourceObject("AppResources", "ShipWeekLabel") %></h4>
                                            <p><%# Eval("ShipWeek") %></p>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <div class="col">
                            <div class="card-content-scroll-shadow-wrapper mt-4">
                                <div class="card-content-scroll-wrapper">
                                    <div class="card-content-scroll-section overflow-hidden">
                                        <div class="row mb-2">
                                            <div class="col-12">
                                                <div class="bg-accent rounded-25  py-3">
                                                    <div class="row">
                                                        <div class="col text-center pop-400 fs-22">
                                                            <%= GetGlobalResourceObject("AppResources", "ItemImageHeader") %>
                                                        </div>
                                                        <div class="col text-center pop-400 fs-22">
                                                            <%= GetGlobalResourceObject("AppResources", "DescriptionHeader") %>
                                                        </div>
                                                        <div class="col text-center pop-400 fs-22">
                                                            <%= GetGlobalResourceObject("AppResources", "ItemNumberHeader") %>
                                                        </div>
                                                        <div class="col text-center pop-400 fs-22">
                                                            <%= GetGlobalResourceObject("AppResources", "CaseQtyHeader") %>
                                                        </div>
                                                        <div class="col text-center pop-400 fs-22">
                                                            <%= GetGlobalResourceObject("AppResources", "DiscountedPriceHeader") %>
                                                        </div>
                                                        <div class="col text-center pop-400 fs-22">
                                                            <%= GetGlobalResourceObject("AppResources", "SuggestedRetailHeader") %>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>

                                        <div class="row">
                                            <div class="col-xs-12">
                                                <div class="card mt-3" style="width: 100%;">
                                                    <div class="card-body">
                                                        <asp:Repeater ID="rptProducts" runat="server" DataSource='<%# Eval("OrderItems") %>'>
                                                            <ItemTemplate>
                                                                <div class="row align-items-center py-1">
                                                                    <div class="col-2">
                                                                        <asp:PlaceHolder runat="server" Visible='<%# (int)Eval("PhotoCount") > 0 %>'>
                                                                            <a href="<%#Eval("ItemPhoto")%>" data-lightbox="<%# Eval("ProductID") %>-product" data-title='<%# Eval("ProductName") %>'>
                                                                                <img class="thumbnail img-fluid" style="max-height: 70px" src="<%#Eval("ItemPhoto")%>" alt="<%#Eval("ItemPhoto") %>">
                                                                            </a>
                                                                            <asp:Repeater ID="repPhotos" runat="server" DataSource='<%#Eval("Photos")%>'>
                                                                                <ItemTemplate>
                                                                                    <a href="<%#Eval("PhotoPath")%>" data-lightbox="<%# Eval("ProductID") %>-product" data-title='<%# Eval("ProductName") %>'></a>
                                                                                </ItemTemplate>
                                                                            </asp:Repeater>
                                                                        </asp:PlaceHolder>
                                                                        <asp:PlaceHolder runat="server" Visible='<%# (int)Eval("PhotoCount") == 0 %>'>
                                                                            <a href="/img/program-not-available.jpg" data-lightbox="<%# Eval("ProductName") %>" data-title='<%# Eval("ProductName") %>'>
                                                                                <img class="thumbnail img-fluid" style="max-height: 70px" src="/img/program-not-available.jpg" alt="rack-not-available"></a>
                                                                        </asp:PlaceHolder>
                                                                    </div>
                                                                    <div class="col">
                                                                        <div class="row align-items-center py-1">
                                                                            <div class="col text-center pop-300 fs-20"><%# Eval("ProductName") %></div>
                                                                            <div class="col text-center pop-300 fs-20"><%# Eval("ItemNumber") %></div>
                                                                            <div class="col text-center pop-300 fs-20"><%# Eval("QuantityTotal") %></div>
                                                                            <div class="col text-center pop-300 fs-20"><%# String.Format("{0:c}", Eval("EachPrice"))  %></div>
                                                                            <div class="col text-center pop-300 fs-20"><%# Eval("SuggestedRetail") %></div>
                                                                        </div>
                                                                    </div>
                                                                </div>
                                                            </ItemTemplate>
                                                        </asp:Repeater>
                                                    </div>
                                                </div>

                                            </div>
                                        </div>
                                        <div class="row">
                                            <div class="col-xs-12">
                                                <div class="row  align-items-end py-1">
                                                    <div class="col text-end pop-300 fs-20"><%= GetGlobalResourceObject("AppResources", "SubTotalLabel") %>: <%# Eval("SubTotal") %></div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:ListView>
            </div>
        </div>
    </form>
</body>
</html>
