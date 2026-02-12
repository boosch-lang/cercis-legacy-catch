using System.Collections.Generic;
using System.Globalization;
using System.Linq;

namespace Maddux.Catch.LocalClasses
{
    public class Language
    {
        public string Label { get; set; }
        public string LanguageCode { get; set; }
    }

    /// <summary>
    /// Helper methods for working with language codes and display names.
    /// </summary>
    public static class LanguageHelper
    {
        // If you only support a fixed set of languages, list them here.
        // You can expand this list as needed.
        private static readonly IReadOnlyList<Language> _supportedLanguages = new List<Language>
        {
            new Language { LanguageCode = "en", Label = "English" },
            new Language { LanguageCode = "fr", Label = "French" },
            // Add more supported languages here, e.g.:
            // new Language { LanguageCode = "es", Label = "Spanish" },
        };

        /// <summary>
        /// Returns all supported languages for UI elements (dropdowns, repeaters, etc.).
        /// </summary>
        public static IReadOnlyList<Language> GetSupportedLanguages()
        {
            return _supportedLanguages;
        }

        /// <summary>
        /// Gets a display label for the specified language code.
        /// Falls back to the culture display name if the code is not in the fixed list,
        /// and finally falls back to the code itself if nothing else is available.
        /// </summary>
        /// <param name="languageCode">Two-letter (or culture) code, for example "en" or "fr-CA".</param>
        public static string GetLabel(string languageCode)
        {
            if (string.IsNullOrWhiteSpace(languageCode))
            {
                return string.Empty;
            }

            // Try to match from our fixed list first
            Language match = _supportedLanguages
                .FirstOrDefault(l => l.LanguageCode.ToLowerInvariant() == languageCode.ToLowerInvariant());

            if (match != null)
            {
                return match.Label;
            }

            // Try to resolve via .NET culture info if possible
            try
            {
                // If code is a neutral culture ("en") or specific culture ("en-CA"),
                // CultureInfo will give us a human readable name.
                CultureInfo culture = CultureInfo.GetCultureInfo(languageCode);
                return culture.DisplayName;
            }
            catch (CultureNotFoundException)
            {
                // Unknown code – just return the code itself
                return languageCode;
            }
        }

        /// <summary>
        /// Returns the supported language codes
        /// </summary>
        /// <returns></returns>
        public static List<string> GetSupportedLanguageCodes()
        {
            return _supportedLanguages.Select(l => l.LanguageCode).ToList();
        }
    }
}