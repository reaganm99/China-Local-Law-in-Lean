import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《福建省房屋消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eef8352eca
原文节选
第二十条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_63ac0f9702a5_20 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_63ac0f9702a5_20 (e : Evidence) :
    inspectCase check_63ac0f9702a5_20 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_63ac0f9702a5_20.situation = .yes ∧ e.responseScope check_63ac0f9702a5_20.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_63ac0f9702a5_20.branch e = .yes ∧
    e.record check_63ac0f9702a5_20.branch check_63ac0f9702a5_20.response = .yes :=
  documented_iff check_63ac0f9702a5_20 e
example : tests check_63ac0f9702a5_20 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《福建省治理公路货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a214e42310d94
原文节选
第四十三条（节选）　情节严重的，依法给予处分。
处分条件和处分记录
-/
def check_a068e8f87dec_43 : Rule :=
  ⟨"情节严重的", "依法给予处分", .discipline⟩
theorem rule_a068e8f87dec_43 (e : Evidence) :
    inspectCase check_a068e8f87dec_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a068e8f87dec_43.situation = .yes ∧ e.responseScope check_a068e8f87dec_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a068e8f87dec_43.branch e = .yes ∧
    e.record check_a068e8f87dec_43.branch check_a068e8f87dec_43.response = .yes :=
  documented_iff check_a068e8f87dec_43 e
example : tests check_a068e8f87dec_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
