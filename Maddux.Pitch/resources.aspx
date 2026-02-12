<%@ Page Title="<%$ Resources:AppResources, ResourcesPageTitle %>" Language="C#" AutoEventWireup="true" MasterPageFile="~/Authorized.Master" CodeBehind="resources.aspx.cs" Inherits="Maddux.Pitch.resources" %>

<asp:Content ID="headerContent" ContentPlaceHolderID="cphHeader" runat="server">
    <link rel="stylesheet" href="css/swipebox.css" />
    <style>
        a {
            color: black;
        }
    </style>
</asp:Content>


<asp:Content ID="bodyContent" ContentPlaceHolderID="cphBody" runat="server">

    <div class="bg-white mt-5 px-5" style="border-radius: 10px">
        <div class="row">
            <div class="bg-white px-5" style="border-radius: 10px">
                <div class="row pt-5 pb-5">
                    <div class="col">
                        <h1 class="pop-400 fs-25"><%= GetGlobalResourceObject("AppResources", "StaffResourcesHeader") %></h1>
                    </div>
                </div>

                <div class="py-5">
                    <p>
                        <a href="uploads/Business%20in%20Bloom%20EN.pdf" target="_blank" class="pop-300 fs-25">Business in Bloom</a>
                    </p>
                    <br />
                    <p>
                        <a href="uploads/Business%20in%20Bloom%20FR.pdf" target="_blank" class="pop-300 fs-25">Pour des affaires florissantes</a>
                    </p>
                </div>

                <div style="height: 150px"></div>
            </div>
        </div>
    </div>

</asp:Content>

<asp:Content ID="scriptContent" ContentPlaceHolderID="cphScript" runat="server">
    <script type="text/javascript" src="js/jquery.swipebox.js"></script>
</asp:Content>
