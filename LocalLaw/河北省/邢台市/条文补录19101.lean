import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《邢台市禁止燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175d900b391049a
原文节选
第十四条（节选）　构成违反治安管理行为的，依法给予治安管理处罚。
治安管理处罚转引记录
-/
def check_2e91f1077eee_14 : Rule :=
  ⟨"构成违反治安管理行为的", "依法给予治安管理处罚", .impose⟩
theorem rule_2e91f1077eee_14 (e : Evidence) :
    inspectCase check_2e91f1077eee_14 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2e91f1077eee_14.situation = .yes ∧ e.responseScope check_2e91f1077eee_14.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2e91f1077eee_14.branch e = .yes ∧
    e.record check_2e91f1077eee_14.branch check_2e91f1077eee_14.response = .yes :=
  documented_iff check_2e91f1077eee_14 e
example : tests check_2e91f1077eee_14 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
