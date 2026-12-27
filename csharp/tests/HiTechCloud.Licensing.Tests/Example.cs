// Example (not a test): credentials come from HITECHCLOUD_LICENSING_KEY / HITECHCLOUD_LICENSING_SECRET.
using System;
using System.Threading.Tasks;
using HiTechCloud.Licensing;

namespace HiTechCloud.Licensing.Tests
{
    internal static class Example
    {
        public static async Task RunAsync()
        {
            var client = new LicensingClient();
            try
            {
                Console.WriteLine(await client.Products.ListProductsAsync());
            }
            catch (ApiException e)
            {
                Console.Error.WriteLine($"HTTP {e.Status} {e.Code}: {e.Message}");
            }
        }
    }
}
