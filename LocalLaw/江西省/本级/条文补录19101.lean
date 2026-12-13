import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《江西省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920aa554fa0c91
原文节选
第四十五条（节选）　构成违反治安管理行为的，依法给予治安管理处罚。
治安管理处罚转引记录
-/
def check_54b4d3be4eb1_45 : Rule :=
  ⟨"构成违反治安管理行为的", "依法给予治安管理处罚", .impose⟩
theorem rule_54b4d3be4eb1_45 (e : Evidence) :
    inspectCase check_54b4d3be4eb1_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_54b4d3be4eb1_45.situation = .yes ∧ e.responseScope check_54b4d3be4eb1_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_54b4d3be4eb1_45.branch e = .yes ∧
    e.record check_54b4d3be4eb1_45.branch check_54b4d3be4eb1_45.response = .yes :=
  documented_iff check_54b4d3be4eb1_45 e
example : tests check_54b4d3be4eb1_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江西省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21c366b2a44a6
原文节选
第五十八条（节选）　造成损失的，依法予以赔偿；
损害赔偿的分支记录
-/
def check_5d38638ae8f6_58 : Rule :=
  ⟨"造成损失的", "依法予以赔偿", .compensate⟩
theorem rule_5d38638ae8f6_58 (e : Evidence) :
    inspectCase check_5d38638ae8f6_58 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5d38638ae8f6_58.situation = .yes ∧ e.responseScope check_5d38638ae8f6_58.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5d38638ae8f6_58.branch e = .yes ∧
    e.record check_5d38638ae8f6_58.branch check_5d38638ae8f6_58.response = .yes :=
  documented_iff check_5d38638ae8f6_58 e
example : tests check_5d38638ae8f6_58 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《江西省采石取土管理办法》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d99424390835
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_def7f30fb3e0_22 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_def7f30fb3e0_22 (e : Evidence) :
    inspectCase check_def7f30fb3e0_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_def7f30fb3e0_22.situation = .yes ∧ e.responseScope check_def7f30fb3e0_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_def7f30fb3e0_22.branch e = .yes ∧
    e.record check_def7f30fb3e0_22.branch check_def7f30fb3e0_22.response = .yes :=
  documented_iff check_def7f30fb3e0_22 e
example : tests check_def7f30fb3e0_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
