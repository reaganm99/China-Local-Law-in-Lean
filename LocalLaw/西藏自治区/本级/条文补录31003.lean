import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《西藏自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eac2e875e24bf
原文节选
第三十四条（节选）　国家工作人员有下列行为之一，尚不构成犯罪的，给予行政处分；
本项后果与明列前提下的处分对象及认定核对
-/
def check_ccf0a55f88fc_34 : Rule :=
  ⟨"国家工作人员有下列行为之一，尚不构成犯罪的", "给予行政处分", .discipline⟩
theorem rule_ccf0a55f88fc_34 (e : Evidence) :
    inspectCase check_ccf0a55f88fc_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ccf0a55f88fc_34.situation = .yes ∧ e.responseScope check_ccf0a55f88fc_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ccf0a55f88fc_34.branch e = .yes ∧
    e.record check_ccf0a55f88fc_34.branch check_ccf0a55f88fc_34.response = .yes :=
  documented_iff check_ccf0a55f88fc_34 e
example : tests check_ccf0a55f88fc_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
