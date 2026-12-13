import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《宁波市水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c120c2a80
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_684860845023_30 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_684860845023_30 (e : Evidence) :
    inspectCase check_684860845023_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_684860845023_30.situation = .yes ∧ e.responseScope check_684860845023_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_684860845023_30.branch e = .yes ∧
    e.record check_684860845023_30.branch check_684860845023_30.response = .yes :=
  documented_iff check_684860845023_30 e
example : tests check_684860845023_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁波市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fff421f25
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_37398e1d1bef_47 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_37398e1d1bef_47 (e : Evidence) :
    inspectCase check_37398e1d1bef_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_37398e1d1bef_47.situation = .yes ∧ e.responseScope check_37398e1d1bef_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_37398e1d1bef_47.branch e = .yes ∧
    e.record check_37398e1d1bef_47.branch check_37398e1d1bef_47.response = .yes :=
  documented_iff check_37398e1d1bef_47 e
example : tests check_37398e1d1bef_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁波市韭山列岛海洋生态自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96164177a0161653ac67c138e
原文节选
第二十一条（节选）　给当事人造成损失的，依法予以赔偿；
损害赔偿的分支记录
-/
def check_a390109c28f6_21 : Rule :=
  ⟨"给当事人造成损失的", "依法予以赔偿", .compensate⟩
theorem rule_a390109c28f6_21 (e : Evidence) :
    inspectCase check_a390109c28f6_21 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a390109c28f6_21.situation = .yes ∧ e.responseScope check_a390109c28f6_21.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a390109c28f6_21.branch e = .yes ∧
    e.record check_a390109c28f6_21.branch check_a390109c28f6_21.response = .yes :=
  documented_iff check_a390109c28f6_21 e
example : tests check_a390109c28f6_21 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

end LocalLaw.Supplement
