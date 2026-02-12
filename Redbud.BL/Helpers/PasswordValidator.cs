using Redbud.BL.Resources;
using System;
using System.Collections.Generic;
using System.Text.RegularExpressions;

namespace Redbud.BL.Helpers
{
    /// <summary>
    /// Centralized password policy validator intended to be built into a shared assembly
    /// and referenced by multiple projects (Maddux.Pitch, Catch, etc.).
    /// Update the constants or regexes here to change the policy globally.
    /// </summary>
    public static class PasswordValidator
    {
        private const int MinLength = 8;

        /// <summary>
        /// Validates the given password against the policy.
        /// Returns true when valid; otherwise returns false and sets <paramref name="errors"/> to all rule failures.
        /// </summary>
        public static bool TryValidate(string password, out List<string> errors)
        {
            errors = new List<string>();

            if (string.IsNullOrEmpty(password) || password.Length < MinLength)
            {
                errors.Add(string.Format(PasswordValidationMessages.MinLengthMessage ?? "Password must be at least {0} characters long.", MinLength));
            }

            if (!Regex.IsMatch(password, "[A-Z]"))
            {
                errors.Add(PasswordValidationMessages.UppercaseMessage ?? "Password must contain at least one uppercase letter.");
            }

            if (!Regex.IsMatch(password, "[a-z]"))
            {
                errors.Add(PasswordValidationMessages.LowercaseMessage ?? "Password must contain at least one lowercase letter.");
            }

            if (!Regex.IsMatch(password, "[0-9]"))
            {
                errors.Add(PasswordValidationMessages.DigitMessage ?? "Password must contain at least one digit.");
            }

            if (!Regex.IsMatch(password, "[^a-zA-Z0-9]"))
            {
                errors.Add(PasswordValidationMessages.SpecialCharMessage ?? "Password must contain at least one special character.");
            }

            return errors.Count == 0;
        }


        /// <summary>
        /// Generates a cryptographically-random password that satisfies the project's PasswordValidator policy.
        /// Paste this method inside the page's code-behind class (the same class that contains Page_Load / event handlers).
        /// </summary>
        public static string GenerateRandomPassword(int length = 14)
        {
            if (length < MinLength) length = MinLength;

            const string upper = "ABCDEFGHIJKLMNOPQRSTUVWXYZ";
            const string lower = "abcdefghijklmnopqrstuvwxyz";
            const string digits = "0123456789";
            const string special = "!@#$%&=?";

            string all = upper + lower + digits + special;
            var password = new char[length];

            using (var rng = System.Security.Cryptography.RandomNumberGenerator.Create())
            {
                int GetRandomInt(int max)
                {
                    if (max <= 0) return 0;
                    var buffer = new byte[4];
                    uint value;
                    // Rejection sampling to avoid modulo bias
                    uint limit = uint.MaxValue - (uint.MaxValue % (uint)max);
                    do
                    {
                        rng.GetBytes(buffer);
                        value = BitConverter.ToUInt32(buffer, 0);
                    } while (value >= limit);
                    return (int)(value % (uint)max);
                }

                // Guarantee required character classes
                var required = new[]
                {
                    upper[GetRandomInt(upper.Length)],
                    lower[GetRandomInt(lower.Length)],
                    digits[GetRandomInt(digits.Length)],
                    special[GetRandomInt(special.Length)]
                };

                // Place required chars at distinct random positions
                var used = new bool[length];
                for (int i = 0; i < required.Length; i++)
                {
                    int pos;
                    do { pos = GetRandomInt(length); } while (used[pos]);
                    used[pos] = true;
                    password[pos] = required[i];
                }

                // Fill remaining positions
                for (int i = 0; i < length; i++)
                {
                    if (used[i]) continue;
                    password[i] = all[GetRandomInt(all.Length)];
                }

                // Final Fisher-Yates shuffle
                for (int i = length - 1; i > 0; i--)
                {
                    int j = GetRandomInt(i + 1);
                    var tmp = password[i];
                    password[i] = password[j];
                    password[j] = tmp;
                }
            }

            return new string(password);
        }
    }
}
