using System.Linq;
using Robust.Shared.Localization;

namespace Content.Server.Silicons.Laws;

/// <summary>
/// Combines the original random ion-law choices with German case, agreement and verb frames.
/// Full sentences stay in Fluent; a chosen word is never rerolled to obtain another grammatical form.
/// Optional forms use separate Fluent messages: missing attributes on an existing message would log errors.
/// </summary>
public sealed class GermanIonLawFormatter(Func<string, object> select, ILocalizationManager loc)
{
    public string Render(string law)
    {
        var words = new Dictionary<string, IonLawText>();
        var args = new Dictionary<string, object>();
        IonLawText Pick(string selector)
        {
            if (!words.TryGetValue(selector, out var text))
            {
                var value = select(selector);
                text = value is IonLawText chosen ? chosen : new IonLawText(value.ToString() ?? string.Empty);
                words.Add(selector, text);
            }
            return text;
        }
        Noun N(string selector) => new(Pick(selector), loc);
        string W(string selector) => Pick(selector).Text;
        string A() => W("ION-ADJECTIVE");
        string Phrase(string selector, string grammaticalCase = "nominative", bool adjective = false, bool article = false)
            => N(selector).Form(grammaticalCase, adjective ? A() : null, article);
        void Who(string selector = "ION-WHO")
        {
            var n = N(selector);
            args["subject"] = n.Form(article: true);
            args["plural"] = n.Plural ? "true" : "false";
        }
        string Quantity(string selector, string grammaticalCase = "accusative")
        {
            var n = N(selector);
            var number = W("ION-NUMBER-BASE");
            var mod = W("ION-NUMBER-MOD");
            var quantity = (number, mod) switch
            {
                ("EINS", "MILLIONEN") => "EINE MILLION",
                ("EINS", "MILLIARDEN") => "EINE MILLIARDE",
                ("EINS", "BILLIONEN") => "EINE BILLION",
                ("EINS", "BILLIARDEN") => "EINE BILLIARDE",
                (_, "HUNDERT" or "TAUSEND") => (number == "EINS" ? "EIN" : number) + mod,
                _ => number + " " + mod,
            };
            if (n.Proper)
                return quantity + " " + Noun.Adjective(A(), "plural", grammaticalCase, false) + " PERSONEN NAMENS " + n.Text;
            return quantity + (n.Plural ? " " : "MAL ") + n.Form(grammaticalCase, A());
        }
        string Attribute(IonLawText text, string attribute, string fallback = "")
            => text.Key != null && loc.TryGetString(text.Key + "-" + attribute, out var value) ? value : fallback;
        string RelativeCommand()
        {
            var command = Pick("ION-MUST");
            return loc.GetString(command.Key! + "-relative");
        }
        void Part() => args["part"] = select("ION-PART") is true ? "true" : "false";

        switch (law)
        {
            case "on-station":
                args["target"] = Quantity("ION-SUBJECT");
                break;
            case "call-shuttle":
                args["target"] = Phrase("ION-SUBJECT", adjective: true);
                args["plural"] = N("ION-SUBJECT").Plural ? "true" : "false";
                break;
            case "crew-are":
                Who();
                args["target"] = Quantity("ION-SUBJECT", "nominative");
                break;
            case "subjects-harmful":
            case "job-harmful":
                var selector = law == "job-harmful" ? "ION-JOB" : "ION-SUBJECT";
                Who(selector);
                args["subject"] = Phrase(selector, adjective: true);
                break;
            case "must-harmful":
            case "crew-must-do":
                args["command"] = RelativeCommand();
                if (law == "crew-must-do") Part();
                break;
            case "thing-harmful":
                Who("ION-THING");
                break;
            case "having-harmful":
            case "not-having-harmful":
                args["target"] = Phrase("ION-THING", "accusative", adjective: true);
                break;
            case "requires":
                Who("ION-WHO-GENERAL");
                var requirement = Pick("ION-REQUIRE");
                args["action"] = Attribute(requirement, "action", "false");
                args["target"] = new Noun(requirement, loc).Form("accusative");
                break;
            case "requires-subjects":
                Who("ION-WHO-GENERAL");
                args["target"] = Quantity("ION-SUBJECT");
                break;
            case "allergic":
            case "allergic-subjects":
                Who("ION-WHO-GENERAL");
                args["severity"] = W("ION-SEVERITY");
                args["target"] = law == "allergic" ? Phrase("ION-ALLERGY", "accusative") : Phrase("ION-SUBJECT", "accusative", adjective: true);
                break;
            case "feeling":
            case "feeling-subjects":
                Who("ION-WHO-GENERAL");
                var feeling = Pick("ION-FEELING");
                var feelingCase = Attribute(feeling, "case", "accusative");
                var target = law == "feeling" ? Phrase("ION-CONCEPT", feelingCase) : Quantity("ION-SUBJECT", feelingCase);
                args["predicate"] = loc.GetString(feeling.Key + (N("ION-WHO-GENERAL").Plural ? "-plural" : "-singular"), ("target", target));
                break;
            case "you-are-subjects":
                args["target"] = Quantity("ION-SUBJECT", "nominative");
                break;
            case "you-are":
                args["target"] = Phrase("ION-CONCEPT", article: true);
                break;
            case "you-must-always":
            case "you-must-never":
            case "crew-must":
                args["command"] = W("ION-MUST");
                if (law == "crew-must") Who();
                break;
            case "eat":
            case "drink":
                Who();
                args["target"] = Phrase(law == "eat" ? "ION-FOOD" : "ION-DRINK", "accusative", adjective: true);
                break;
            case "change-job":
                Who();
                args["target"] = Phrase("ION-CHANGE", adjective: true);
                break;
            case "highest-rank":
            case "lowest-rank":
            case "who-dagd":
                Who("ION-WHO-RANDOM");
                break;
            case "crew-must-go":
                Who();
                var area = Pick("ION-AREA");
                args["destination"] = loc.GetString(area.Key! + "-destination");
                break;
            case "crew-only-1":
            case "crew-only-2":
                Who("ION-WHO-RANDOM");
                Part();
                if (law == "crew-only-2")
                {
                    var other = select("ION-WHO-RANDOM");
                    args["other"] = new Noun(other is IonLawText text ? text : new IonLawText(other.ToString() ?? string.Empty), loc).Form(article: true);
                }
                break;
            case "crew-only-subjects":
                Who("ION-SUBJECT");
                args["subject"] = Phrase("ION-SUBJECT", adjective: true);
                Part();
                break;
            case "crew-must-have":
            case "crew-must-eat":
                args["target"] = Phrase(law == "crew-must-eat" ? "ION-FOOD" : "ION-OBJECT", "accusative", adjective: true);
                Part();
                break;
            case "harm":
            case "protect":
                args["target"] = Phrase("ION-HARM-PROTECT", "accusative");
                args["indirect"] = Phrase("ION-HARM-PROTECT", "dative");
                break;
            case "concept-verb":
                args["subject"] = W("ION-CONCEPT");
                var verb = Pick("ION-VERB");
                args["predicate"] = loc.GetString(verb.Key! + "-clause", ("target", Phrase("ION-SUBJECT", Attribute(verb, "case", "accusative"))));
                break;
            default:
                throw new ArgumentOutOfRangeException(nameof(law), law, "Unknown German ion-law template");
        }

        return loc.GetString("ion-storm-de-" + law, args.Select(p => (p.Key, p.Value)).ToArray());
    }

    private sealed class Noun(IonLawText word, ILocalizationManager localization)
    {
        public string Text => word.Text;
        public bool Proper => word.Key == null;
        private string Attribute(string name, string fallback = "")
            => word.Key != null && localization.TryGetString(word.Key + "-" + name, out var value) ? value : fallback;
        public bool Plural => !Proper && Attribute("number", "plural") == "plural";
        private string Gender => Plural ? "plural" : Attribute("gender", "neuter");

        public string Form(string grammaticalCase = "nominative", string? adjective = null, bool article = false)
        {
            if (Proper)
            {
                if (adjective == null) return Text;
                return Article("feminine", grammaticalCase, article) + Adjective(adjective, "feminine", grammaticalCase, article) + " PERSON " + Text;
            }
            var text = Attribute(grammaticalCase, Text);
            var gender = Gender;
            var hasArticle = article && Attribute("article") != "none";
            if (hasArticle)
                text = Attribute("weak-" + grammaticalCase, text);
            if (adjective != null && word.Key != null &&
                localization.TryGetString(word.Key + "-adjective-" + grammaticalCase, out var framed,
                    ("adjective", Adjective(adjective, gender, grammaticalCase,
                        hasArticle || Attribute("adjective-form") == "weak"))))
                return Article(gender, grammaticalCase, hasArticle) + framed;
            return Article(gender, grammaticalCase, hasArticle)
                + (adjective != null ? Adjective(adjective, gender, grammaticalCase, hasArticle) + " " : "") + text;
        }

        private static string Article(string gender, string grammaticalCase, bool enabled)
        {
            if (!enabled) return "";
            var article = (gender, grammaticalCase) switch
            {
                ("plural", "dative") => "DEN",
                ("plural", _) => "DIE",
                ("masculine", "accusative") => "DEN",
                ("masculine", "dative") or ("neuter", "dative") => "DEM",
                ("masculine", _) => "DER",
                ("feminine", "dative") => "DER",
                ("feminine", _) => "DIE",
                _ => "DAS",
            };
            return article + " ";
        }

        public static string Adjective(string word, string gender, string grammaticalCase, bool article)
        {
            var ending = (article, gender, grammaticalCase) switch
            {
                (true, _, "dative") or (true, "plural", _) or (true, "masculine", "accusative") => "EN",
                (true, _, _) => "E",
                (false, "plural", "dative") or (false, "masculine", "accusative") => "EN",
                (false, "masculine" or "neuter", "dative") => "EM",
                (false, "feminine", "dative") or (false, "masculine", _) => "ER",
                (false, "neuter", _) => "ES",
                _ => "E",
            };
            return word.TrimEnd('E') + ending;
        }
    }
}
