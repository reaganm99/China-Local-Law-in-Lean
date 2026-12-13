import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《南通市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c5b69e5d05d0
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_dc288d5eb02b_41 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_dc288d5eb02b_41 (e : Evidence) :
    inspectCase check_dc288d5eb02b_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_dc288d5eb02b_41.situation = .yes ∧ e.responseScope check_dc288d5eb02b_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_dc288d5eb02b_41.branch e = .yes ∧
    e.record check_dc288d5eb02b_41.branch check_dc288d5eb02b_41.response = .yes :=
  documented_iff check_dc288d5eb02b_41 e
example : tests check_dc288d5eb02b_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
