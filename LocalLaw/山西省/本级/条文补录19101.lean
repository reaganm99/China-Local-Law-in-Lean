import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《山西省万家寨引黄工程保护条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b3017766d99eee11b7
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_8e94426cd2ad_23 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_8e94426cd2ad_23 (e : Evidence) :
    inspectCase check_8e94426cd2ad_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8e94426cd2ad_23.situation = .yes ∧ e.responseScope check_8e94426cd2ad_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8e94426cd2ad_23.branch e = .yes ∧
    e.record check_8e94426cd2ad_23.branch check_8e94426cd2ad_23.response = .yes :=
  documented_iff check_8e94426cd2ad_23 e
example : tests check_8e94426cd2ad_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山西省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806416547f2
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_375bd5577111_21 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_375bd5577111_21 (e : Evidence) :
    inspectCase check_375bd5577111_21 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_375bd5577111_21.situation = .yes ∧ e.responseScope check_375bd5577111_21.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_375bd5577111_21.branch e = .yes ∧
    e.record check_375bd5577111_21.branch check_375bd5577111_21.response = .yes :=
  documented_iff check_375bd5577111_21 e
example : tests check_375bd5577111_21 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山西省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f396423395
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_eae9ad3893a9_42 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_eae9ad3893a9_42 (e : Evidence) :
    inspectCase check_eae9ad3893a9_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_eae9ad3893a9_42.situation = .yes ∧ e.responseScope check_eae9ad3893a9_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_eae9ad3893a9_42.branch e = .yes ∧
    e.record check_eae9ad3893a9_42.branch check_eae9ad3893a9_42.response = .yes :=
  documented_iff check_eae9ad3893a9_42 e
example : tests check_eae9ad3893a9_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山西省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f396423395
原文节选
第四十三条（节选）　造成损失的，依法承担赔偿责任。
损害赔偿的分支记录
-/
def check_eae9ad3893a9_43 : Rule :=
  ⟨"造成损失的", "依法承担赔偿责任", .compensate⟩
theorem rule_eae9ad3893a9_43 (e : Evidence) :
    inspectCase check_eae9ad3893a9_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_eae9ad3893a9_43.situation = .yes ∧ e.responseScope check_eae9ad3893a9_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_eae9ad3893a9_43.branch e = .yes ∧
    e.record check_eae9ad3893a9_43.branch check_eae9ad3893a9_43.response = .yes :=
  documented_iff check_eae9ad3893a9_43 e
example : tests check_eae9ad3893a9_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《山西省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f396423395
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_eae9ad3893a9_45 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_eae9ad3893a9_45 (e : Evidence) :
    inspectCase check_eae9ad3893a9_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_eae9ad3893a9_45.situation = .yes ∧ e.responseScope check_eae9ad3893a9_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_eae9ad3893a9_45.branch e = .yes ∧
    e.record check_eae9ad3893a9_45.branch check_eae9ad3893a9_45.response = .yes :=
  documented_iff check_eae9ad3893a9_45 e
example : tests check_eae9ad3893a9_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山西省体育设施条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd016a3e02
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_abbdf6758f1d_26 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_abbdf6758f1d_26 (e : Evidence) :
    inspectCase check_abbdf6758f1d_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_abbdf6758f1d_26.situation = .yes ∧ e.responseScope check_abbdf6758f1d_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_abbdf6758f1d_26.branch e = .yes ∧
    e.record check_abbdf6758f1d_26.branch check_abbdf6758f1d_26.response = .yes :=
  documented_iff check_abbdf6758f1d_26 e
example : tests check_abbdf6758f1d_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山西省体育设施条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd016a3e02
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_abbdf6758f1d_27 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_abbdf6758f1d_27 (e : Evidence) :
    inspectCase check_abbdf6758f1d_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_abbdf6758f1d_27.situation = .yes ∧ e.responseScope check_abbdf6758f1d_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_abbdf6758f1d_27.branch e = .yes ∧
    e.record check_abbdf6758f1d_27.branch check_abbdf6758f1d_27.response = .yes :=
  documented_iff check_abbdf6758f1d_27 e
example : tests check_abbdf6758f1d_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山西省体育设施条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd016a3e02
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_abbdf6758f1d_28 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_abbdf6758f1d_28 (e : Evidence) :
    inspectCase check_abbdf6758f1d_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_abbdf6758f1d_28.situation = .yes ∧ e.responseScope check_abbdf6758f1d_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_abbdf6758f1d_28.branch e = .yes ∧
    e.record check_abbdf6758f1d_28.branch check_abbdf6758f1d_28.response = .yes :=
  documented_iff check_abbdf6758f1d_28 e
example : tests check_abbdf6758f1d_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山西省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe404c3f61
原文节选
第五十七条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_42190a381f1e_57 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_42190a381f1e_57 (e : Evidence) :
    inspectCase check_42190a381f1e_57 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_42190a381f1e_57.situation = .yes ∧ e.responseScope check_42190a381f1e_57.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_42190a381f1e_57.branch e = .yes ∧
    e.record check_42190a381f1e_57.branch check_42190a381f1e_57.response = .yes :=
  documented_iff check_42190a381f1e_57 e
example : tests check_42190a381f1e_57 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山西省农民工权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e9b3a1dd0
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_18d161dd8ce5_42 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_18d161dd8ce5_42 (e : Evidence) :
    inspectCase check_18d161dd8ce5_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_18d161dd8ce5_42.situation = .yes ∧ e.responseScope check_18d161dd8ce5_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_18d161dd8ce5_42.branch e = .yes ∧
    e.record check_18d161dd8ce5_42.branch check_18d161dd8ce5_42.response = .yes :=
  documented_iff check_18d161dd8ce5_42 e
example : tests check_18d161dd8ce5_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山西省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd1c383e21
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_7eb5d47f2ead_43 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_7eb5d47f2ead_43 (e : Evidence) :
    inspectCase check_7eb5d47f2ead_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7eb5d47f2ead_43.situation = .yes ∧ e.responseScope check_7eb5d47f2ead_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7eb5d47f2ead_43.branch e = .yes ∧
    e.record check_7eb5d47f2ead_43.branch check_7eb5d47f2ead_43.response = .yes :=
  documented_iff check_7eb5d47f2ead_43 e
example : tests check_7eb5d47f2ead_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山西省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9b0543a6e
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_f9c337ff9d6b_50 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_f9c337ff9d6b_50 (e : Evidence) :
    inspectCase check_f9c337ff9d6b_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f9c337ff9d6b_50.situation = .yes ∧ e.responseScope check_f9c337ff9d6b_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f9c337ff9d6b_50.branch e = .yes ∧
    e.record check_f9c337ff9d6b_50.branch check_f9c337ff9d6b_50.response = .yes :=
  documented_iff check_f9c337ff9d6b_50 e
example : tests check_f9c337ff9d6b_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山西省外商投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818bb01597a
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_0fb94d727ff2_38 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_0fb94d727ff2_38 (e : Evidence) :
    inspectCase check_0fb94d727ff2_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0fb94d727ff2_38.situation = .yes ∧ e.responseScope check_0fb94d727ff2_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0fb94d727ff2_38.branch e = .yes ∧
    e.record check_0fb94d727ff2_38.branch check_0fb94d727ff2_38.response = .yes :=
  documented_iff check_0fb94d727ff2_38 e
example : tests check_0fb94d727ff2_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山西省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5889c35bf
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_5f6d882f3b18_29 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_5f6d882f3b18_29 (e : Evidence) :
    inspectCase check_5f6d882f3b18_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5f6d882f3b18_29.situation = .yes ∧ e.responseScope check_5f6d882f3b18_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5f6d882f3b18_29.branch e = .yes ∧
    e.record check_5f6d882f3b18_29.branch check_5f6d882f3b18_29.response = .yes :=
  documented_iff check_5f6d882f3b18_29 e
example : tests check_5f6d882f3b18_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山西省实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128077bfb4950
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_047247a013ef_33 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_047247a013ef_33 (e : Evidence) :
    inspectCase check_047247a013ef_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_047247a013ef_33.situation = .yes ∧ e.responseScope check_047247a013ef_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_047247a013ef_33.branch e = .yes ∧
    e.record check_047247a013ef_33.branch check_047247a013ef_33.response = .yes :=
  documented_iff check_047247a013ef_33 e
example : tests check_047247a013ef_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山西省实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128077bfb4950
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_047247a013ef_35 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_047247a013ef_35 (e : Evidence) :
    inspectCase check_047247a013ef_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_047247a013ef_35.situation = .yes ∧ e.responseScope check_047247a013ef_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_047247a013ef_35.branch e = .yes ∧
    e.record check_047247a013ef_35.branch check_047247a013ef_35.response = .yes :=
  documented_iff check_047247a013ef_35 e
example : tests check_047247a013ef_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山西省实施《中华人民共和国科学技术普及法》办法》
https://flk.npc.gov.cn/detail?id=ff808081774c72b3017766d6e9851188
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_af2c12cd3728_27 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_af2c12cd3728_27 (e : Evidence) :
    inspectCase check_af2c12cd3728_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_af2c12cd3728_27.situation = .yes ∧ e.responseScope check_af2c12cd3728_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_af2c12cd3728_27.branch e = .yes ∧
    e.record check_af2c12cd3728_27.branch check_af2c12cd3728_27.response = .yes :=
  documented_iff check_af2c12cd3728_27 e
example : tests check_af2c12cd3728_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b643237a1
原文节选
第九十三条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_4729a5747ba5_93 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_4729a5747ba5_93 (e : Evidence) :
    inspectCase check_4729a5747ba5_93 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4729a5747ba5_93.situation = .yes ∧ e.responseScope check_4729a5747ba5_93.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4729a5747ba5_93.branch e = .yes ∧
    e.record check_4729a5747ba5_93.branch check_4729a5747ba5_93.response = .yes :=
  documented_iff check_4729a5747ba5_93 e
example : tests check_4729a5747ba5_93 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山西省抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faab923b7f
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_8f1c61244536_33 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_8f1c61244536_33 (e : Evidence) :
    inspectCase check_8f1c61244536_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8f1c61244536_33.situation = .yes ∧ e.responseScope check_8f1c61244536_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8f1c61244536_33.branch e = .yes ∧
    e.record check_8f1c61244536_33.branch check_8f1c61244536_33.response = .yes :=
  documented_iff check_8f1c61244536_33 e
example : tests check_8f1c61244536_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山西省抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faab923b7f
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_8f1c61244536_37 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_8f1c61244536_37 (e : Evidence) :
    inspectCase check_8f1c61244536_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8f1c61244536_37.situation = .yes ∧ e.responseScope check_8f1c61244536_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8f1c61244536_37.branch e = .yes ∧
    e.record check_8f1c61244536_37.branch check_8f1c61244536_37.response = .yes :=
  documented_iff check_8f1c61244536_37 e
example : tests check_8f1c61244536_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山西省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810ca175132
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_1f7b732711b3_46 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_1f7b732711b3_46 (e : Evidence) :
    inspectCase check_1f7b732711b3_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1f7b732711b3_46.situation = .yes ∧ e.responseScope check_1f7b732711b3_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1f7b732711b3_46.branch e = .yes ∧
    e.record check_1f7b732711b3_46.branch check_1f7b732711b3_46.response = .yes :=
  documented_iff check_1f7b732711b3_46 e
example : tests check_1f7b732711b3_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山西省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814fd0c55a5
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_07071f8c04c6_25 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_07071f8c04c6_25 (e : Evidence) :
    inspectCase check_07071f8c04c6_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_07071f8c04c6_25.situation = .yes ∧ e.responseScope check_07071f8c04c6_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_07071f8c04c6_25.branch e = .yes ∧
    e.record check_07071f8c04c6_25.branch check_07071f8c04c6_25.response = .yes :=
  documented_iff check_07071f8c04c6_25 e
example : tests check_07071f8c04c6_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山西省见义勇为人员保护和奖励条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128077786494b
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_bc1593e02c5e_31 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_bc1593e02c5e_31 (e : Evidence) :
    inspectCase check_bc1593e02c5e_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bc1593e02c5e_31.situation = .yes ∧ e.responseScope check_bc1593e02c5e_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bc1593e02c5e_31.branch e = .yes ∧
    e.record check_bc1593e02c5e_31.branch check_bc1593e02c5e_31.response = .yes :=
  documented_iff check_bc1593e02c5e_31 e
example : tests check_bc1593e02c5e_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山西省见义勇为人员保护和奖励条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128077786494b
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_bc1593e02c5e_32 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_bc1593e02c5e_32 (e : Evidence) :
    inspectCase check_bc1593e02c5e_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bc1593e02c5e_32.situation = .yes ∧ e.responseScope check_bc1593e02c5e_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bc1593e02c5e_32.branch e = .yes ∧
    e.record check_bc1593e02c5e_32.branch check_bc1593e02c5e_32.response = .yes :=
  documented_iff check_bc1593e02c5e_32 e
example : tests check_bc1593e02c5e_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a1be45b11
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_e2127be64680_30 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_e2127be64680_30 (e : Evidence) :
    inspectCase check_e2127be64680_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e2127be64680_30.situation = .yes ∧ e.responseScope check_e2127be64680_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e2127be64680_30.branch e = .yes ∧
    e.record check_e2127be64680_30.branch check_e2127be64680_30.response = .yes :=
  documented_iff check_e2127be64680_30 e
example : tests check_e2127be64680_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山西省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d2e9569a
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_0a109722ec7b_38 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_0a109722ec7b_38 (e : Evidence) :
    inspectCase check_0a109722ec7b_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0a109722ec7b_38.situation = .yes ∧ e.responseScope check_0a109722ec7b_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0a109722ec7b_38.branch e = .yes ∧
    e.record check_0a109722ec7b_38.branch check_0a109722ec7b_38.response = .yes :=
  documented_iff check_0a109722ec7b_38 e
example : tests check_0a109722ec7b_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山西省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d2e9569a
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_0a109722ec7b_43 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_0a109722ec7b_43 (e : Evidence) :
    inspectCase check_0a109722ec7b_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0a109722ec7b_43.situation = .yes ∧ e.responseScope check_0a109722ec7b_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0a109722ec7b_43.branch e = .yes ∧
    e.record check_0a109722ec7b_43.branch check_0a109722ec7b_43.response = .yes :=
  documented_iff check_0a109722ec7b_43 e
example : tests check_0a109722ec7b_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山西省预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815c4da5688
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_cbf45a24c78a_32 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_cbf45a24c78a_32 (e : Evidence) :
    inspectCase check_cbf45a24c78a_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cbf45a24c78a_32.situation = .yes ∧ e.responseScope check_cbf45a24c78a_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cbf45a24c78a_32.branch e = .yes ∧
    e.record check_cbf45a24c78a_32.branch check_cbf45a24c78a_32.response = .yes :=
  documented_iff check_cbf45a24c78a_32 e
example : tests check_cbf45a24c78a_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山西省预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815c4da5688
原文节选
第三十三条（节选）　尚不构成犯罪的，依法给予处分。
处分条件和处分记录
-/
def check_cbf45a24c78a_33 : Rule :=
  ⟨"尚不构成犯罪的", "依法给予处分", .discipline⟩
theorem rule_cbf45a24c78a_33 (e : Evidence) :
    inspectCase check_cbf45a24c78a_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cbf45a24c78a_33.situation = .yes ∧ e.responseScope check_cbf45a24c78a_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cbf45a24c78a_33.branch e = .yes ∧
    e.record check_cbf45a24c78a_33.branch check_cbf45a24c78a_33.response = .yes :=
  documented_iff check_cbf45a24c78a_33 e
example : tests check_cbf45a24c78a_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
