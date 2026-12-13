import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《西藏自治区公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e8a524be
原文节选
第七十一条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_e82a8b2dd0b1_71 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_e82a8b2dd0b1_71 (e : Evidence) :
    inspectCase check_e82a8b2dd0b1_71 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e82a8b2dd0b1_71.situation = .yes ∧ e.responseScope check_e82a8b2dd0b1_71.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e82a8b2dd0b1_71.branch e = .yes ∧
    e.record check_e82a8b2dd0b1_71.branch check_e82a8b2dd0b1_71.response = .yes :=
  documented_iff check_e82a8b2dd0b1_71 e
example : tests check_e82a8b2dd0b1_71 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
