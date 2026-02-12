using Maddux.Pitch.LocalClasses;
using Newtonsoft.Json;
using Redbud.BL;
using Redbud.BL.DL;
using Redbud.BL.Utils;
using System;
using System.Collections.Generic;
using System.Data;
using System.Globalization;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
// using Maddux.Pitch.Helpers; (removed - use LocalClasses.PhotoPathHelper)

namespace Maddux.Pitch.forms
{
    public partial class customdetail : System.Web.UI.Page
    {
        private int RackID
        {
            get
            {
                if (ViewState["RackID"] == null)
                {
                    if (Request.QueryString["rackid"] == null || Request.QueryString["rackid"] == "")
                        ViewState["RackID"] = -1;
                    else
                        ViewState["RackID"] = Request.QueryString["rackid"];
                }
                return Convert.ToInt32(ViewState["RackID"].ToString());
            }

            set
            {
                ViewState["RackID"] = value;
            }
        }

        private List<RackProductRackResponse> RackProductRackResponses { get; set; } = new List<RackProductRackResponse>();

        public class SelectedProduct
        {
            [JsonProperty("id", Required = Required.Always)]
            public int ProductId { get; set; }

            [JsonProperty("q", Required = Required.Always)]
            public int Quantity { get; set; }
        }

        private readonly string defaultLanguageCode = "en";


        protected void Page_Load(object sender, EventArgs e)
        {
            try
            {
                if (RackID > 0)
                {
                    using (MadduxEntities db = new MadduxEntities())
                    {
                        ProductCatalogRack productCatalogRack = db.ProductCatalogRacks.FirstOrDefault(r => r.RackID == RackID);
                        ProductCatalog productCatalog = productCatalogRack.ProductCatalog;

                        //If we can't find the rack in the database, then diplay a message
                        if (productCatalogRack != null)
                        {
                            if (!Page.IsPostBack)
                            {
                                var json = Request.QueryString["json"];
                                var selectedProducts = JsonConvert.DeserializeObject<SelectedProduct[]>(json);


                                //Standard Rack
                                if (productCatalogRack.RackType == (int)RackType.Standard)
                                {

                                    var allRackProducts = productCatalogRack.AllProducts(false);

                                    var products = new List<RackProductResponse>();

                                    foreach (var p in selectedProducts)
                                    {
                                        var t = allRackProducts.Where(x => x.ProductID == p.ProductId).FirstOrDefault();
                                        if (t != null)
                                        {
                                            //this is just for display purposes, set the default quantity to the quantity selected
                                            //to display on the customize details.
                                            t.DefaultQuantity = p.Quantity;
                                            // Normalize primary product photo
                                            if (!string.IsNullOrWhiteSpace(t.ItemPhoto))
                                            {
                                                t.ItemPhoto = PhotoPathHelper.NormalizePhotoUrl(t.ItemPhoto);
                                            }

                                            // Normalize additional photos
                                            if (t.Photos != null)
                                            {
                                                foreach (var photo in t.Photos)
                                                {
                                                    photo.PhotoPath = PhotoPathHelper.NormalizePhotoUrl(photo.PhotoPath);
                                                }
                                            }
                                            products.Add(t);
                                        }
                                    }

                                    RackProductRackResponses = new List<RackProductRackResponse>() {
                                        new RackProductRackResponse
                                        {
                                            RackId = productCatalogRack.RackID,
                                            RackName = productCatalogRack.RackName,
                                            DefaultQuantity = 1,
                                            MinQuantity = productCatalogRack.MinimumItems,
                                            MaxQuantity = productCatalogRack.MaximumItems,
                                            Discount = productCatalogRack.Discount.HasValue ? productCatalogRack.Discount.Value : 0,
                                            RackType = (int)RackType.Standard,
                                            Products = products.OrderBy(x => x.Size).ToList()
                                        }
                                    };
                                }
                                else
                                {
                                    //Bulk Rack
                                    var rackProducts = productCatalogRack.AllProductRacks(false);
                                    var products = new List<RackProductRackResponse>();

                                    foreach (var r in selectedProducts)
                                    {

                                        var t = rackProducts.Where(x => x.RackId == r.ProductId).FirstOrDefault();
                                        if (t != null)
                                        {
                                            t.DefaultQuantity = r.Quantity;
                                            // Normalize rack-level primary photo
                                            if (!string.IsNullOrWhiteSpace(t.RackPhoto))
                                            {
                                                t.RackPhoto = PhotoPathHelper.NormalizePhotoUrl(t.RackPhoto);
                                            }

                                            foreach (var photo in t.Photos)
                                            {
                                                photo.PhotoPath = PhotoPathHelper.NormalizePhotoUrl(photo.PhotoPath);
                                            }

                                            // Also normalize nested product photos inside each bulk rack
                                            if (t.Products != null)
                                            {
                                                foreach (var prod in t.Products)
                                                {
                                                    if (!string.IsNullOrWhiteSpace(prod.ItemPhoto))
                                                    {
                                                        prod.ItemPhoto = PhotoPathHelper.NormalizePhotoUrl(prod.ItemPhoto);
                                                    }

                                                    if (prod.Photos != null)
                                                    {
                                                        foreach (var ph in prod.Photos)
                                                        {
                                                            ph.PhotoPath = PhotoPathHelper.NormalizePhotoUrl(ph.PhotoPath);
                                                        }
                                                    }
                                                }
                                            }
                                            products.Add(t);
                                        }
                                    }

                                    RackProductRackResponses = products;

                                }

                                CatalogRackModel model = new CatalogRackModel
                                {
                                    RackType = productCatalogRack.RackType,
                                    RackID = productCatalogRack.RackID,
                                    CatalogID = productCatalog.CatalogId,
                                    ProgramID = productCatalog.ProgramID,
                                    ProgramName = productCatalog.ProductProgram.ProgramName,
                                    RackDescription = productCatalogRack.RackLocalizations
                                            .Where(l => l.LanguageCode == CultureInfo.CurrentCulture.TwoLetterISOLanguageName)
                                            .Select(l => l.RackName)
                                            .FirstOrDefault()
                                        ?? productCatalogRack.RackLocalizations
                                            .Where(l => l.LanguageCode == defaultLanguageCode)
                                            .Select(l => l.RackName)
                                            .FirstOrDefault()
                                        ?? "",
                                    RackImage = productCatalogRack.Photos.Any() ? PhotoPathHelper.NormalizePhotoUrl(productCatalogRack.Photos.Select(p => p.PhotoPath).First()) : "/img/rack-not-available.jpg",
                                    RackImages = productCatalogRack.Photos.Select(p => new CatalogRackImage
                                    {
                                        PhotoId = p.PhotoID,
                                        PhotoPath = PhotoPathHelper.NormalizePhotoUrl(p.PhotoPath),
                                        RackID = productCatalogRack.RackID,
                                        RackName = productCatalogRack.RackLocalizations
                                            .Where(l => l.LanguageCode == CultureInfo.CurrentCulture.TwoLetterISOLanguageName)
                                            .Select(l => l.RackName)
                                            .FirstOrDefault()
                                        ?? productCatalogRack.RackLocalizations
                                            .Where(l => l.LanguageCode == defaultLanguageCode)
                                            .Select(l => l.RackName)
                                            .FirstOrDefault()
                                        ?? "",
                                    }).Skip(1).ToList(),
                                    TrayCount = productCatalogRack.MaximumItems > 1
                                        ? $"{productCatalogRack.MaximumItems} {Localizer.Res("TrayPlural", "Trays")}"
                                        : $"{productCatalogRack.MaximumItems} {Localizer.Res("TraySingular", "Tray")}",
                                    AllowCustomization = productCatalogRack.AllowCustomization,
                                    ShipDates = new List<RackDate>(),
                                    ProductCatalogDescription = productCatalogRack.RackLocalizations
                                            .Where(l => l.LanguageCode == CultureInfo.CurrentCulture.TwoLetterISOLanguageName)
                                            .Select(l => l.RackDesc)
                                            .FirstOrDefault()
                                        ?? productCatalogRack.RackLocalizations
                                            .Where(l => l.LanguageCode == defaultLanguageCode)
                                            .Select(l => l.RackDesc)
                                            .FirstOrDefault()
                                        ?? "",
                                    MinimumItems = productCatalogRack.MinimumItems,
                                    ItemType = productCatalogRack.MinimumItems > 1
                                        ? (productCatalogRack.RackType == (int)RackType.Standard
                                            ? Localizer.Res("TrayPlural", "trays")
                                            : Localizer.Res("SmartStackPlural", "Smart Stacks"))
                                        : (productCatalogRack.RackType == (int)RackType.Standard
                                            ? Localizer.Res("TraySingular", "tray")
                                            : Localizer.Res("SmartStackSingular", "Smart Stack")),
                                    Discount = productCatalogRack.Discount != null ? ((productCatalogRack.Discount ?? 0) * 100) : 0
                                };

                                lvRacks.DataSource = new List<CatalogRackModel>() { model };
                                lvRacks.DataBind();
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                litError.InnerText = StringTools.GenerateError(ex.Message);
            }
        }

        protected void lvRacks_ItemDataBound(object sender, ListViewItemEventArgs e)
        {
            try
            {
                using (MadduxEntities db = new MadduxEntities())
                {
                    if (e.Item.ItemType == ListViewItemType.DataItem)
                    {
                        Repeater rptProductRacks = e.Item.FindControl("rptProductRacks") as Repeater;

                        rptProductRacks.DataSource = RackProductRackResponses;
                        rptProductRacks.DataBind();
                    }
                }
            }
            catch (Exception ex)
            {
            }
        }

        public string CalculateRackQty(int caseCount, double defaultQuantity)
        {
            return ((int)Math.Round(caseCount * defaultQuantity)).ToString();
        }

    }
}