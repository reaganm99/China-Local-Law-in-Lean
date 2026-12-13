import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《海南省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc60ad8354ea1
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_3f7d5215997a_27 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_3f7d5215997a_27 (e : Evidence) :
    inspectCase check_3f7d5215997a_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3f7d5215997a_27.situation = .yes ∧ e.responseScope check_3f7d5215997a_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3f7d5215997a_27.branch e = .yes ∧
    e.record check_3f7d5215997a_27.branch check_3f7d5215997a_27.response = .yes :=
  documented_iff check_3f7d5215997a_27 e
example : tests check_3f7d5215997a_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《海南省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601733305bd130fd9
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_e7f397a13336_31 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_e7f397a13336_31 (e : Evidence) :
    inspectCase check_e7f397a13336_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e7f397a13336_31.situation = .yes ∧ e.responseScope check_e7f397a13336_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e7f397a13336_31.branch e = .yes ∧
    e.record check_e7f397a13336_31.branch check_e7f397a13336_31.response = .yes :=
  documented_iff check_e7f397a13336_31 e
example : tests check_e7f397a13336_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《海南省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01730d50347f2655
原文节选
第二十五条（节选）　造成损失的，依法承担赔偿责任；
损害赔偿的分支记录
-/
def check_39ea35ecfdcb_25 : Rule :=
  ⟨"造成损失的", "依法承担赔偿责任", .compensate⟩
theorem rule_39ea35ecfdcb_25 (e : Evidence) :
    inspectCase check_39ea35ecfdcb_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_39ea35ecfdcb_25.situation = .yes ∧ e.responseScope check_39ea35ecfdcb_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_39ea35ecfdcb_25.branch e = .yes ∧
    e.record check_39ea35ecfdcb_25.branch check_39ea35ecfdcb_25.response = .yes :=
  documented_iff check_39ea35ecfdcb_25 e
example : tests check_39ea35ecfdcb_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《海南省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01730d50347f2655
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_39ea35ecfdcb_29 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_39ea35ecfdcb_29 (e : Evidence) :
    inspectCase check_39ea35ecfdcb_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_39ea35ecfdcb_29.situation = .yes ∧ e.responseScope check_39ea35ecfdcb_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_39ea35ecfdcb_29.branch e = .yes ∧
    e.record check_39ea35ecfdcb_29.branch check_39ea35ecfdcb_29.response = .yes :=
  documented_iff check_39ea35ecfdcb_29 e
example : tests check_39ea35ecfdcb_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《海南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128009c7641fb
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_87004d71769d_43 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_87004d71769d_43 (e : Evidence) :
    inspectCase check_87004d71769d_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_87004d71769d_43.situation = .yes ∧ e.responseScope check_87004d71769d_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_87004d71769d_43.branch e = .yes ∧
    e.record check_87004d71769d_43.branch check_87004d71769d_43.response = .yes :=
  documented_iff check_87004d71769d_43 e
example : tests check_87004d71769d_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
