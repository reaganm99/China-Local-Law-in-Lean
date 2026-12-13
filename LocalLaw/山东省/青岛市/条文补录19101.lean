import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《青岛市森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb15e5af7867
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_2dab0be2905e_31 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_2dab0be2905e_31 (e : Evidence) :
    inspectCase check_2dab0be2905e_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2dab0be2905e_31.situation = .yes ∧ e.responseScope check_2dab0be2905e_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2dab0be2905e_31.branch e = .yes ∧
    e.record check_2dab0be2905e_31.branch check_2dab0be2905e_31.response = .yes :=
  documented_iff check_2dab0be2905e_31 e
example : tests check_2dab0be2905e_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《青岛市畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb28fdf87b5e
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_9e90c60df0fb_29 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_9e90c60df0fb_29 (e : Evidence) :
    inspectCase check_9e90c60df0fb_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9e90c60df0fb_29.situation = .yes ∧ e.responseScope check_9e90c60df0fb_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9e90c60df0fb_29.branch e = .yes ∧
    e.record check_9e90c60df0fb_29.branch check_9e90c60df0fb_29.response = .yes :=
  documented_iff check_9e90c60df0fb_29 e
example : tests check_9e90c60df0fb_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
