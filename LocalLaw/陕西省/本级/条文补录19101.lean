import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《陕西省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a2a619747bc
原文节选
第五十四条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_ea4629deffd2_54 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_ea4629deffd2_54 (e : Evidence) :
    inspectCase check_ea4629deffd2_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ea4629deffd2_54.situation = .yes ∧ e.responseScope check_ea4629deffd2_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ea4629deffd2_54.branch e = .yes ∧
    e.record check_ea4629deffd2_54.branch check_ea4629deffd2_54.response = .yes :=
  documented_iff check_ea4629deffd2_54 e
example : tests check_ea4629deffd2_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文节选
第一百零五条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_d4eb0b0ee6bd_105 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_d4eb0b0ee6bd_105 (e : Evidence) :
    inspectCase check_d4eb0b0ee6bd_105 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d4eb0b0ee6bd_105.situation = .yes ∧ e.responseScope check_d4eb0b0ee6bd_105.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d4eb0b0ee6bd_105.branch e = .yes ∧
    e.record check_d4eb0b0ee6bd_105.branch check_d4eb0b0ee6bd_105.response = .yes :=
  documented_iff check_d4eb0b0ee6bd_105 e
example : tests check_d4eb0b0ee6bd_105 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《陕西省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017433fd38357ca1
原文节选
第六十六条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_cd25b39cb4e5_66 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_cd25b39cb4e5_66 (e : Evidence) :
    inspectCase check_cd25b39cb4e5_66 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cd25b39cb4e5_66.situation = .yes ∧ e.responseScope check_cd25b39cb4e5_66.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cd25b39cb4e5_66.branch e = .yes ∧
    e.record check_cd25b39cb4e5_66.branch check_cd25b39cb4e5_66.response = .yes :=
  documented_iff check_cd25b39cb4e5_66 e
example : tests check_cd25b39cb4e5_66 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
