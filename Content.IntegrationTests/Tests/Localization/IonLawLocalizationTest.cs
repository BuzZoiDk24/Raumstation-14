using System.Globalization;
using System.Linq;
using Content.IntegrationTests.Fixtures;
using Content.Server.Silicons.Laws;
using Content.Shared.Dataset;
using Content.Shared.Silicons.Laws;
using Robust.Shared.Localization;

namespace Content.IntegrationTests.Tests.Localization;

public sealed class IonLawLocalizationTest : GameTest
{
    // These tests register culture-specific Fluent functions and must not reuse the pair.
    public override PoolSettings PoolSettings => new() { Dirty = true };

    [TestCase("de-DE", "LIEBENSWERT", "LUFTSCHLEUSEN", "TIERE")]
    [TestCase("en-US", "ADORABLE", "AIRLOCKS", "ANIMALS")]
    public async Task DatasetsAndAllLawTemplatesRender(
        string culture, string adjective, string item, string crew)
    {
        await Pair.Server.WaitAssertion(() =>
        {
            var loc = Pair.Server.ResolveDependency<ILocalizationManager>();
            loc.SetCulture(CultureInfo.GetCultureInfo(culture));
            // Production registers these functions for the configured server culture at startup.
            Pair.Server.System<IonLawLocalizationSystem>().Initialize();

            var datasets = SProtoMan.EnumeratePrototypes<LocalizedDatasetPrototype>()
                .Where(p => p.ID.StartsWith("IonStorm"))
                .ToArray();
            Assert.That(datasets, Has.Length.EqualTo(18));
            Assert.That(datasets.Sum(p => p.Values.Count), Is.EqualTo(1017));

            foreach (var dataset in datasets)
            {
                foreach (var key in dataset.Values)
                {
                    Assert.That(loc.TryGetString(key, out var value), Is.True, key);
                    Assert.That(value, Is.Not.Null.And.Not.Empty, key);
                }
            }

            Assert.That(loc.GetString(datasets.Single(p => p.ID == "IonStormAdjectives").Values[0]), Is.EqualTo(adjective));
            Assert.That(loc.GetString(datasets.Single(p => p.ID == "IonStormObjects").Values[0]), Is.EqualTo(item));
            Assert.That(loc.GetString(datasets.Single(p => p.ID == "IonStormCrew").Values[0]), Is.EqualTo(crew));

            foreach (var law in SProtoMan.EnumeratePrototypes<IonLawPrototype>())
            {
                Assert.That(loc.TryGetString(law.LawString, out var rendered, ("ion", 0)), Is.True, law.ID);
                Assert.That(rendered, Is.Not.Null.And.Not.Empty, law.ID);
                Assert.That(rendered, Does.Not.Contain("ion-storm-").And.Not.Contain("ion-law-error-"), law.ID);
            }

            // Exercise the production generator too, including random crew-list fallbacks.
            var system = Pair.Server.System<IonLawSystem>();
            for (var i = 0; i < 50; i++)
            {
                var rendered = system.GetIonLaw();
                Assert.That(rendered, Is.Not.Empty.And.Not.Contain("ion-storm-").And.Not.Contain("ion-law-error-"));
                if (culture == "de-DE")
                    Assert.That(rendered, Does.Not.Contain("YOU MUST").And.Not.Contain("HARMFUL TO THE CREW"));
            }
        });
    }
}
