using System.Collections.Generic;
using System.Globalization;
using Content.IntegrationTests.Fixtures;
using Content.Server.Silicons.Laws;
using Robust.Shared.Localization;

namespace Content.IntegrationTests.Tests.Localization;

public sealed class NaturalGermanIonLawTest : GameTest
{
    [TestCase("concept-verb", "ION-VERB", "ion-storm-verbs-dataset-16", "KAPITALISMUS HILFT PASSAGIEREN.")]
    [TestCase("concept-verb", "ION-VERB", "ion-storm-verbs-dataset-4", "KAPITALISMUS GREIFT PASSAGIERE AN.")]
    [TestCase("concept-verb", "ION-VERB", "ion-storm-verbs-dataset-20", "KAPITALISMUS DRINGT BEI PASSAGIEREN EIN.")]
    [TestCase("concept-verb", "ION-VERB", "ion-storm-verbs-dataset-21", "KAPITALISMUS LUNGERT BEI PASSAGIEREN HERUM.")]
    [TestCase("concept-verb", "ION-VERB", "ion-storm-verbs-dataset-25", "KAPITALISMUS WIRFT PASSAGIERE IN DEN WELTRAUM.")]
    [TestCase("concept-verb", "ION-VERB", "ion-storm-verbs-dataset-26", "KAPITALISMUS SPIONIERT PASSAGIERE AUS.")]
    [TestCase("eat", "ION-WHO", "ion-storm-crew-dataset-11", "DIE CHEMIKER MÜSSEN KÖSTLICHEN STAHL ESSEN, UM ZU ÜBERLEBEN.")]
    [TestCase("drink", "ION-DRINK", "ion-storm-drinks-dataset-1", "DIE SICHERHEITSBEAMTEN MÜSSEN SÄMTLICHE KÖSTLICHEN CHEMIKALIEN DER MEDIZINABTEILUNG TRINKEN, UM ZU ÜBERLEBEN.")]
    [TestCase("crew-must-go", "ION-WHO", "ion-storm-crew-dataset-36", "DIE SICHERHEITSBEAMTEN MÜSSEN ZUM CLOWNPLANETEN GEHEN.")]
    [TestCase("crew-must-go", "ION-AREA", "ion-storm-areas-dataset-29", "DIE SICHERHEITSBEAMTEN MÜSSEN AUF DIE BRÜCKE GEHEN.")]
    [TestCase("you-must-never", "ION-MUST", "ion-storm-musts-dataset-19", "DU DARFST NIEMALS TÜREN SCHLIESSEN.")]
    [TestCase("must-harmful", "ION-MUST", "ion-storm-musts-dataset-19", "WER TÜREN SCHLIESST, SCHADET DER BESATZUNG.")]
    [TestCase("you-are", "ION-CONCEPT", "ion-storm-concepts-dataset-7", "DU BIST AB SOFORT DER KAPITALISMUS.")]
    public async Task NaturalExamples(string law, string selector, string key, string expected)
    {
        await WithGerman(loc =>
        {
            var keys = new Dictionary<string, string>
            {
                ["ION-CONCEPT"] = "ion-storm-concepts-dataset-7",
                ["ION-SUBJECT"] = "ion-storm-crew-dataset-29",
                ["ION-VERB"] = "ion-storm-verbs-dataset-16",
                ["ION-WHO"] = "ion-storm-crew-dataset-36",
                ["ION-FOOD"] = "ion-storm-foods-dataset-20",
                ["ION-ADJECTIVE"] = "ion-storm-adjectives-dataset-18",
                ["ION-AREA"] = "ion-storm-areas-dataset-10",
                ["ION-MUST"] = "ion-storm-musts-dataset-19",
            };
            keys[selector] = key;
            var formatter = new GermanIonLawFormatter(s => new IonLawText(loc.GetString(keys[s]), keys[s]), loc);
            Assert.That(formatter.Render(law), Is.EqualTo(expected));
        });
    }

    [TestCase(true, "NUR 'RÜDIGER' GEHÖRT ZUR BESATZUNG.")]
    [TestCase(false, "NUR 'RÜDIGER' GEHÖRT NICHT ZUR BESATZUNG.")]
    public async Task NamedCrewAndBothMembershipMeanings(bool part, string expected)
    {
        await WithGerman(loc =>
        {
            var formatter = new GermanIonLawFormatter(s => s == "ION-PART" ? part : new IonLawText("'RÜDIGER'"), loc);
            Assert.That(formatter.Render("crew-only-1"), Is.EqualTo(expected));
        });
    }

    private async Task WithGerman(Action<ILocalizationManager> assertion)
    {
        await Pair.Server.WaitAssertion(() =>
        {
            var loc = Pair.Server.ResolveDependency<ILocalizationManager>();
            var previous = loc.DefaultCulture;
            try
            {
                loc.SetCulture(CultureInfo.GetCultureInfo("de-DE"));
                assertion(loc);
            }
            finally
            {
                if (previous != null)
                    loc.SetCulture(previous);
            }
        });
    }
}
