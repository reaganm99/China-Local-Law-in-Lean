import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《辽宁省动物防疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0b0003072
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_5f807ff1a5ba_40 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_5f807ff1a5ba_40 (e : Evidence) :
    inspectCase check_5f807ff1a5ba_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5f807ff1a5ba_40.situation = .yes ∧ e.responseScope check_5f807ff1a5ba_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5f807ff1a5ba_40.branch e = .yes ∧
    e.record check_5f807ff1a5ba_40.branch check_5f807ff1a5ba_40.response = .yes :=
  documented_iff check_5f807ff1a5ba_40 e
example : tests check_5f807ff1a5ba_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《辽宁省动物防疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0b0003072
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_5f807ff1a5ba_46 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_5f807ff1a5ba_46 (e : Evidence) :
    inspectCase check_5f807ff1a5ba_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5f807ff1a5ba_46.situation = .yes ∧ e.responseScope check_5f807ff1a5ba_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5f807ff1a5ba_46.branch e = .yes ∧
    e.record check_5f807ff1a5ba_46.branch check_5f807ff1a5ba_46.response = .yes :=
  documented_iff check_5f807ff1a5ba_46 e
example : tests check_5f807ff1a5ba_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
