import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《安徽省实施《中华人民共和国民营经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8bd0c4260c8
原文节选
第五十七条（节选）　造成损失的，依法予以赔偿；
损害赔偿的分支记录
-/
def check_3156a40e9e32_57 : Rule :=
  ⟨"造成损失的", "依法予以赔偿", .compensate⟩
theorem rule_3156a40e9e32_57 (e : Evidence) :
    inspectCase check_3156a40e9e32_57 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3156a40e9e32_57.situation = .yes ∧ e.responseScope check_3156a40e9e32_57.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3156a40e9e32_57.branch e = .yes ∧
    e.record check_3156a40e9e32_57.branch check_3156a40e9e32_57.response = .yes :=
  documented_iff check_3156a40e9e32_57 e
example : tests check_3156a40e9e32_57 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《安徽省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd5e981c26
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_8719fa7cbd7e_39 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_8719fa7cbd7e_39 (e : Evidence) :
    inspectCase check_8719fa7cbd7e_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8719fa7cbd7e_39.situation = .yes ∧ e.responseScope check_8719fa7cbd7e_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8719fa7cbd7e_39.branch e = .yes ∧
    e.record check_8719fa7cbd7e_39.branch check_8719fa7cbd7e_39.response = .yes :=
  documented_iff check_8719fa7cbd7e_39 e
example : tests check_8719fa7cbd7e_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
