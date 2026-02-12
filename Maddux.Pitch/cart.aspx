<%@ Page Title="<%$ Resources:AppResources, CartPageTitle %>" Language="C#" MasterPageFile="~/Authorized.Master" AutoEventWireup="true" CodeBehind="cart.aspx.cs" Inherits="Maddux.Pitch.cart" %>

<asp:Content ID="headerContent" ContentPlaceHolderID="cphHeader" runat="server">
    <style>
        .form-control {
            background-color: #F0F0F0 !important;
        }

        .table-borderless td {
            border: none !important;
            padding: 1rem;
        }

        .btn-delete {
            padding: 0;
            text-align: start;
            color: rgba(0, 0, 0, 0.7);
        }

        .table td, .table th {
            vertical-align: middle; /* Center-align text vertically */
        }

        .table .btn-delete {
            margin: 0; /* Remove default margin if needed */
        }

        .d-flex {
            display: flex;
        }

        .align-items-center {
            align-items: center;
        }

        .modal-header {
            background-color: #0B5FA8 !important;
            color: white;
        }

        .modal-footer {
            border: none;
        }


        .modal-close {
            position: absolute;
            top: 25px;
            right: 30px;
        }

        .btn-close.modal-close {
            width: 40px;
            height: 40px;
            padding: 0;
            border: 2px solid white;
            border-radius: 50%;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            background-color: #0B5FA8;
            box-shadow: none;
            background-image: none !important;
            background-repeat: no-repeat !important;
            background-position: center !important;
        }

            .btn-close.modal-close::before,
            .btn-close.modal-close::after {
                content: "";
                position: absolute;
                width: 60%;
                height: 2px;
                background-color: #ffffff;
                left: 20%;
                top: 50%;
                transform-origin: center;
                border-radius: 1px;
            }

            .btn-close.modal-close::before {
                transform: rotate(45deg) translateY(-50%);
            }

            .btn-close.modal-close::after {
                transform: rotate(-45deg) translateY(-50%);
            }

            .btn-close.modal-close:hover {
                background-color: rgba(0, 0, 0, 0.20);
            }

            .btn-close.modal-close:focus {
                outline: 2px solid rgba(255, 255, 255, 0.25);
                outline-offset: 2px;
                box-shadow: 0 0 0 4px rgba(11, 95, 168, 0.15);
            }

        .modal-lg {
            max-width: 95vw;
        }

        .card-cart a, .card-cart a:hover, .card-cart a:visited {
            color: inherit !important;
        }

        .cart-items-table {
            --row-height: 50px;
            --margin-height: 5px;
        }

            .cart-items-table tr:not(.cart-grouped-item):not(.cart-grouped-item-first) {
                height: calc(var(--row-height) + var(--margin-height));
            }

            .cart-items-table tr.cart-grouped-item .cart-delete-button,
            .cart-items-table tr.cart-grouped-item-first .cart-delete-button {
                border-left: black 1px solid;
                border-right: black 1px solid;
                height: var(--row-height);
            }

            .cart-items-table tr.cart-grouped-item-first .cart-delete-button {
                border-top: black 1px solid;
                margin-top: var(--margin-height);
            }

            .cart-items-table tr.cart-grouped-item .cart-delete-button {
                border-bottom: black 1px solid;
                margin-bottom: var(--margin-height);
                padding-bottom: 0;
            }

            .cart-items-table tr.cart-grouped-item:has(+ tr.cart-grouped-item) .cart-delete-button {
                border-bottom: none;
                margin-bottom: 0;
                height: calc(var(--row-height) + var(--margin-height));
            }

        .order-link {
            text-decoration: none;
        }

        .card {
            background-color: white;
            border-color: #000;
        }
    </style>
</asp:Content>
<asp:Content ID="bodyContent" ContentPlaceHolderID="cphBody" runat="server">
    <div class="bg-white mt-5 card-cart" style="border-radius: 10px">
        <div class="row">
            <div class="bg-white px-5 py-5" style="border-radius: 10px">

                <div class="row mb-5 align-items-center">
                    <div class="col-lg-auto fs-25 pop-400">
                        <%= GetGlobalResourceObject("AppResources", "YourShoppingCartHeader") %>
                    </div>
                    <div class="col">
                        <asp:Literal Text="" ID="litMessage" runat="server" />
                    </div>
                </div>
                <div class="row mb-5">
                    <div class="col-12">
                        <div class="row align-items-center">
                            <div class="col-auto">
                                <label for="PONumber" class="col-form-label fs-25 pop-300"><%= GetGlobalResourceObject("AppResources", "PurchaseOrderLabel") %></label>
                            </div>
                            <div class="col-12 col-lg-5 col-md-6 col-sm-10">
                                <asp:TextBox runat="server" CssClass="form-control" ClientIDMode="Static" ID="PONumber" MaxLength="20" />
                            </div>
                            <div class="col-12">
                                <asp:RegularExpressionValidator ErrorMessage='<%$ Resources:AppResources, PurchaseOrderTooLong %>' ValidationExpression="^[a-zA-Z0-9].{0,20}$" CssClass="text-danger fs-12" ControlToValidate="PONumber" runat="server" />
                            </div>
                        </div>
                    </div>
                </div>

                <div class="row">
                    <div class="col-12">
                        <div id="divOtherCartOrders" runat="server">
                            <div class="row">
                                <div class="col-12">
                                    <asp:Repeater ID="rptOtherCart" runat="server" OnItemDataBound="rptOtherCart_ItemDataBound">
                                        <ItemTemplate>
                                            <div class="row mb-4">
                                                <div class="col-12 pop-400 fs-25">
                                                    <%# Eval("Company") %>
                                                </div>
                                            </div>
                                            <div class="row mb-5">
                                                <div class="col-12">
                                                    <div class="table-responsive">
                                                        <asp:GridView
                                                            ID="dgvSubCart"
                                                            runat="server"
                                                            CssClass="table table-hover table-borderless fs-18 pop-300 cart-items-table"
                                                            OnRowDataBound="dgvSubCart_RowDataBound"
                                                            GridLines="None"
                                                            AutoGenerateColumns="False"
                                                            ShowHeader="true"
                                                            ShowFooter="false"
                                                            OnRowCommand="dgvCart_RowCommand"
                                                            OnRowDeleting="dgvCart_RowDeleting"
                                                            HeaderStyle-CssClass="border-bottom border-dark"
                                                            EmptyDataText='<%$ Resources:AppResources, CartEmptyText %>'>
                                                            <Columns>
                                                                <asp:BoundField DataField="OrderID" HeaderStyle-CssClass="d-none" ItemStyle-CssClass="d-none" />
                                                                <asp:TemplateField SortExpression="OrderID" HeaderStyle-CssClass="fs-18 pop-300" ItemStyle-CssClass="fs-18 pop-300 wrap-text">
                                                                    <HeaderTemplate><%= GetGlobalResourceObject("AppResources", "DraftOrderHeader") %></HeaderTemplate>
                                                                    <ItemTemplate>
                                                                        <a href="orderdetail.aspx?id=<%# Eval("OrderID") %>" title="<%= GetGlobalResourceObject("AppResources", "OrderDetailsTitle") %>" data-bs-toggle="modal" data-bs-target="#modalView" data-remote="false" title_text="<%# Eval("OrderID") %>" class="order-link">
                                                                            <%# Eval("OrderID") %>
                                                                        </a>
                                                                    </ItemTemplate>
                                                                </asp:TemplateField>
                                                                <asp:BoundField DataField="RequestedShipDate" DataFormatString="{0:d}" HeaderText='<%$ Resources:AppResources, RequestedShipWeekHeader %>' HtmlEncode="false" HeaderStyle-CssClass="fs-18 pop-300" ItemStyle-CssClass="fs-18 pop-300 wrap-text" />
                                                                <asp:BoundField DataField="ProgramHTML" HeaderText='<%$ Resources:AppResources, DisplayHeader %>' HtmlEncode="false" HeaderStyle-CssClass="fs-18 pop-300" ItemStyle-CssClass="fs-18 pop-300 wrap-text" />
                                                                <asp:BoundField DataField="SubTotal" DataFormatString="{0:C2}" HeaderText='<%$ Resources:AppResources, PriceHeader %>' HtmlEncode="false" HeaderStyle-CssClass="fs-18 pop-300" ItemStyle-CssClass="fs-18 pop-300 wrap-text" />
                                                                <asp:TemplateField ItemStyle-CssClass="p-0" ItemStyle-Width="64px">
                                                                    <ItemTemplate>
                                                                        <div class="cart-delete-button">
                                                                            <div class="d-flex align-items-center justify-content-center" style="height: inherit">
                                                                                <asp:LinkButton ID="deleteButton" CssClass="btn btn-delete fs-24 pop-300" CommandName="Delete" runat="server" Text="" CommandArgument='<%# Eval("OrderID") %>' OnClientClick="return ValidateDelete()">
                                                                                    <i class="far fa-times-circle" aria-hidden="true"></i>
                                                                                </asp:LinkButton>
                                                                            </div>
                                                                        </div>
                                                                    </ItemTemplate>
                                                                </asp:TemplateField>
                                                            </Columns>
                                                        </asp:GridView>
                                                    </div>
                                                </div>
                                            </div>
                                        </ItemTemplate>
                                    </asp:Repeater>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="row">
                    <div class="col-xl-3 col-md-4 col-sm-12 offset-md-4 offset-xl-6 p-2 p-md-3">
                        <asp:Button ID="cmdDelete" runat="server" Text='<%$ Resources:AppResources, DeleteAllButton %>' CssClass="btn btn-outline w-100" OnClick="cmdDelete_Click" OnClientClick="return ValidateDeleteAll();" />
                    </div>
                    <div class="col-xl-3 col-md-4 col-sm-12 p -1 p-2 p-md-3">
                        <asp:Button ID="yesButton" ClientIDMode="Static" runat="server" Text='<%$ Resources:AppResources, SubmitOrdersButton %>' CssClass="btn btn-primary w-100" CausesValidation="true" />
                    </div>
                </div>

                <div id="myModal" class="modal fade" tabindex="-1" role="dialog">
                    <div class="modal-dialog">
                        <div class="modal-content">
                            <div class="modal-header position-relative d-flex justify-content-between align-items-center">
                                <h4 class="modal-title fs-30 pop-400" id="modalViewTitle">
                                    <%= GetGlobalResourceObject("AppResources", "TermsAndConditionsHeader") %>
                                </h4>
                                <button type="button" class="btn-close modal-close" data-bs-dismiss="modal" aria-label="Close"></button>
                            </div>
                            <div class="modal-body">
                                <ol>
                                    <li><%= GetGlobalResourceObject("AppResources", "TermsConfirmationSent") %></li>
                                    <li><%= GetGlobalResourceObject("AppResources", "TermsAdditionalFreight") %></li>
                                    <li><%= GetGlobalResourceObject("AppResources", "TermsAvailabilityWeather") %></li>
                                    <li><%= GetGlobalResourceObject("AppResources", "TermsDeliveryWeather") %></li>
                                    <li><%= GetGlobalResourceObject("AppResources", "TermsQualityConcerns") %></li>
                                </ol>
                            </div>
                            <div class="modal-footer">
                                <asp:Button ID="cmdSubmit" ClientIDMode="Static" runat="server" CssClass="btn btn-primary" Style="padding-left: 30px; padding-right: 30px;"
                                    OnClick="cmdSubmit_Click" OnClientClick="return ValidateCart();" />

                                <button type="button" id="no" class="btn btn-outline pop-300" data-bs-dismiss="modal"><%= GetGlobalResourceObject("AppResources", "CloseButtonText") %></button>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="modal fade" id="modalView" tabindex="-1" role="dialog" aria-labelledby="modalView" aria-hidden="true">
                    <div class="modal-dialog modal-lg">
                        <div class="modal-content">
                            <div class="modal-header position-relative d-flex justify-content-between align-items-center">
                                <h4 class="modal-title" id="modalViewTitle"><%= GetGlobalResourceObject("AppResources", "ModalLoadingTitle") %></h4>
                            </div>
                            <div id="divModalViewBody" class="modal-body">
                                <img src="img/loading.gif" alt="<%= GetGlobalResourceObject("AppResources", "LoadingAltText") %>" id="imgLoadingModalContent" />
                                <button type="button" class="btn-close modal-close" data-bs-dismiss="modal" aria-label="Close"></button>
                            </div>
                            <div class="modal-footer d-flex justify-content-center">
                                <button id="btnModalClose" type="button" class="btn  btn-primary px-4 mx-2" data-bs-dismiss="modal"><%= GetGlobalResourceObject("AppResources", "CloseButtonText") %></button>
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
        var isSubmitting = false;

        $('#<%=yesButton.ClientID%>').click(function () {
            if (Page_IsValid && !isSubmitting) {
                $('#myModal').modal('show');
            }
            return false;
        });

        function ValidateCart() {

            if (isSubmitting) {
                return false;
            }
            isSubmitting = true;
            var submitButton = $('#<%=cmdSubmit.ClientID%>');
            var originalText = submitButton.val();

            // Visually disable button and show processing state
            submitButton.addClass('disabled').css('pointer-events', 'none');
            submitButton.val('<%= GetGlobalResourceObject("AppResources", "ProcessingText") %>');

            return true;
        }

        function ValidateDeleteAll() {
            return confirm(<%= System.Web.HttpUtility.JavaScriptStringEncode(Convert.ToString(GetGlobalResourceObject("AppResources", "DeleteAllConfirm")), true) %>);
        }

        function ValidateDelete() {
            return confirm(<%= System.Web.HttpUtility.JavaScriptStringEncode(Convert.ToString(GetGlobalResourceObject("AppResources", "DeleteConfirm")), true) %>);
        }

        $("#modalView").on("show.bs.modal", function (e) {
            $(this).find(".modal-title").text('<%= GetGlobalResourceObject("AppResources", "ModalLoadingTitle") %>');
            $(this).find(".modal-body").html('<img src="img/loading.gif" alt="<%= GetGlobalResourceObject("AppResources", "LoadingAltText") %>" id="imgLoadingModalContent" />');

            var eventSource = $(e.relatedTarget);
            if (eventSource.text().length > 0) {
                $(this).find(".modal-title").text(eventSource.attr("title_text"));
                $(this).find(".modal-body").load(eventSource.attr("href"));
            }
        });

        $('#modalView').on('hidden.bs.modal', function (e) {
            $(this).removeData('bs.modal');
        });

    </script>
</asp:Content>
