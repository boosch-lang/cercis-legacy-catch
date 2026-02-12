using System;

namespace Maddux.Pitch.LocalClasses
{
    public static class PhotoPathHelper
    {
        /// <summary>
        /// Normalize photo URL:
        /// - If absolute with http/https, returns as-is.
        /// - If protocol-relative (//host/...), prefixes with https: (preferHttps = true).
        /// - If root-relative (/path), returns as-is.
        /// - If relative (path), returns "/" + path.
        /// - If null/empty returns placeholder path.
        /// </summary>
        public static string NormalizePhotoUrl(string path, bool preferHttps = true)
        {
            if (string.IsNullOrWhiteSpace(path))
            {
                return "/img/rack-not-available.jpg";
            }

            // Already absolute (has scheme)
            if (Uri.IsWellFormedUriString(path, UriKind.Absolute))
            {
                return path;
            }

            // Protocol-relative (//host/...)
            if (path.StartsWith("//"))
            {
                return (preferHttps ? "https:" : "http:") + path;
            }

            // Root-relative (/...)
            if (path.StartsWith("/"))
            {
                return path;
            }

            // Treat as site-relative
            return "/" + path.TrimStart('.');
        }
    }
}