using System.Globalization;
using Content.IntegrationTests.Fixtures;
using Robust.Shared.Localization;

namespace Content.IntegrationTests.Tests.Localization;

public sealed class SharedLocalizationFunctionsTest : GameTest
{
    [TestCase("de-DE", "Fasern aus Leder", "Rote Fasern aus Leder")]
    [TestCase("en-US", "leather fibers", "red leather fibers")]
    public async Task NestedForensicLocalizationWorksInBothCultures(string culture, string plain, string colored)
    {
        await Pair.Server.WaitAssertion(() =>
        {
            var loc = Pair.Server.ResolveDependency<ILocalizationManager>();
            var previous = loc.DefaultCulture;
            try
            {
                loc.SetCulture(CultureInfo.GetCultureInfo(culture));
                Assert.That(loc.GetString("forensic-fibers", ("material", "fibers-leather")), Is.EqualTo(plain));
                Assert.That(loc.GetString("forensic-fibers-colored",
                    ("material", "fibers-leather"), ("color", "fibers-red")), Is.EqualTo(colored));
            }
            finally
            {
                if (previous != null)
                    loc.SetCulture(previous);
            }
        });
    }
}
