using System.Web;
using System.Web.UI.WebControls;

namespace Maddux.Pitch.LocalClasses
{
    public static class Localizer
    {
        public static string Res(string key, string fallback)
        {
            var obj = HttpContext.GetGlobalResourceObject("AppResources", key) as string;
            return !string.IsNullOrEmpty(obj) ? obj : fallback;
        }

        public static void LocalizeProvinceDropDown(DropDownList combo)
        {
            if (combo == null) return;

            for (int i = 0; i < combo.Items.Count; i++)
            {
                var item = combo.Items[i];
                string resourceKey;

                switch (item.Value)
                {
                    case "00":
                        resourceKey = "AllProvinces";
                        break;
                    case "--":
                        resourceKey = "SelectProvince";
                        break;
                    default:
                        resourceKey = item.Value;
                        break;
                }

                var localized = HttpContext.GetGlobalResourceObject("LookupResources", resourceKey) as string;
                if (!string.IsNullOrEmpty(localized))
                {
                    item.Text = localized;
                }
            }
        }

        public static void LocalizeCountryDropDown(DropDownList combo)
        {
            if (combo == null) return;

            for (int i = 0; i < combo.Items.Count; i++)
            {
                var item = combo.Items[i];
                string resourceKey;

                switch (item.Value)
                {
                    case "000":
                        resourceKey = "AllCountries";
                        break;
                    default:
                        resourceKey = item.Value;
                        break;
                }

                var localized = HttpContext.GetGlobalResourceObject("LookupResources", resourceKey) as string;
                if (!string.IsNullOrEmpty(localized))
                {
                    item.Text = localized;
                }
            }
        }

        public static void LocalizeLanguageDropDown(DropDownList combo)
        {
            if (combo == null) return;

            for (int i = 0; i < combo.Items.Count; i++)
            {
                var item = combo.Items[i];
                string resourceKey;

                switch (item.Value)
                {
                    case "":
                        resourceKey = "SelectLanguage";
                        break;
                    default:
                        resourceKey = $"Language_{item.Value}";
                        break;
                }

                var localized = HttpContext.GetGlobalResourceObject("LookupResources", resourceKey) as string;
                if (!string.IsNullOrEmpty(localized))
                {
                    item.Text = localized;
                }
            }
        }

    }
}