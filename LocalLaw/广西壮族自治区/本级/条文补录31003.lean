import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《广西壮族自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5c713e12fab
原文节选
第二十八条（节选）　国家工作人员对险情不及时组织排除或者不迅速上报，尚未构成犯罪的，给予行政处分。
本项后果与明列前提下的处分对象及认定核对
-/
def check_a284f41ce930_28 : Rule :=
  ⟨"国家工作人员对险情不及时组织排除或者不迅速上报，尚未构成犯罪的", "给予行政处分", .discipline⟩
theorem rule_a284f41ce930_28 (e : Evidence) :
    inspectCase check_a284f41ce930_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a284f41ce930_28.situation = .yes ∧ e.responseScope check_a284f41ce930_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a284f41ce930_28.branch e = .yes ∧
    e.record check_a284f41ce930_28.branch check_a284f41ce930_28.response = .yes :=
  documented_iff check_a284f41ce930_28 e
example : tests check_a284f41ce930_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
