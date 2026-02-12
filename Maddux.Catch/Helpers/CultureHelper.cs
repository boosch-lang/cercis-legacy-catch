using System;

namespace Maddux.Catch.Helpers
{
    public static class CultureHelper
    {
        public static string NormalizeToSupported(string name)
        {
            if (string.IsNullOrWhiteSpace(name)) return "en-CA";
            var n = name.Trim();
            if (n.Equals("fr", StringComparison.OrdinalIgnoreCase)) return "fr-CA";
            if (n.Equals("en", StringComparison.OrdinalIgnoreCase)) return "en-CA";
            return "en-CA";
        }

    }
}