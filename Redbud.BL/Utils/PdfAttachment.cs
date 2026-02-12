namespace Redbud.BL.Utils
{
    public class PdfAttachment
    {
        public string FileName { get; set; }
        public byte[] FileBytes { get; set; }
        public string ContentType { get; set; }

        public PdfAttachment(string fileName, byte[] fileBytes, string contentType)
        {
            FileName = fileName;
            FileBytes = fileBytes;
            ContentType = contentType;
        }
    }
}