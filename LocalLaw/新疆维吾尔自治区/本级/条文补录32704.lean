import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《新疆维吾尔自治区义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9ccb2ec3514
原文节选
第二十条（节选）　盗伐、滥伐义务植树栽植的树木，侵占义务植树绿化设施或者义务植树栽植的苗圃、绿地的，按照《中华人民共和国森林法》和国务院《城市绿化条例》等有关法律、法规的规定处罚。
本项后果与明列前提下的处理依据转引核对
-/
def check_0c077ca88687_20 : Rule :=
  ⟨"盗伐、滥伐义务植树栽植的树木，侵占义务植树绿化设施或者义务植树栽植的苗圃、绿地的", "按照《中华人民共和国森林法》和国务院《城市绿化条例》等有关法律、法规的规定处罚", .refer⟩
theorem rule_0c077ca88687_20 (e : Evidence) :
    inspectCase check_0c077ca88687_20 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0c077ca88687_20.situation = .yes ∧ e.responseScope check_0c077ca88687_20.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0c077ca88687_20.branch e = .yes ∧
    e.record check_0c077ca88687_20.branch check_0c077ca88687_20.response = .yes :=
  documented_iff check_0c077ca88687_20 e
example : tests check_0c077ca88687_20 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
