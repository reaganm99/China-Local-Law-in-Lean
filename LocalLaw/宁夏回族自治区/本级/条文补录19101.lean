import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《宁夏回族自治区保护消费者合法权益条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c55be09979d5
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_3bcca7453f14_37 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_3bcca7453f14_37 (e : Evidence) :
    inspectCase check_3bcca7453f14_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3bcca7453f14_37.situation = .yes ∧ e.responseScope check_3bcca7453f14_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3bcca7453f14_37.branch e = .yes ∧
    e.record check_3bcca7453f14_37.branch check_3bcca7453f14_37.response = .yes :=
  documented_iff check_3bcca7453f14_37 e
example : tests check_3bcca7453f14_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175405d3dd9136e
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_d35b3c504bec_26 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_d35b3c504bec_26 (e : Evidence) :
    inspectCase check_d35b3c504bec_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d35b3c504bec_26.situation = .yes ∧ e.responseScope check_d35b3c504bec_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d35b3c504bec_26.branch e = .yes ∧
    e.record check_d35b3c504bec_26.branch check_d35b3c504bec_26.response = .yes :=
  documented_iff check_d35b3c504bec_26 e
example : tests check_d35b3c504bec_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd6e6b67b1c6c
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_4a2c796ccf81_47 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_4a2c796ccf81_47 (e : Evidence) :
    inspectCase check_4a2c796ccf81_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4a2c796ccf81_47.situation = .yes ∧ e.responseScope check_4a2c796ccf81_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4a2c796ccf81_47.branch e = .yes ∧
    e.record check_4a2c796ccf81_47.branch check_4a2c796ccf81_47.response = .yes :=
  documented_iff check_4a2c796ccf81_47 e
example : tests check_4a2c796ccf81_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区劳动合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163910cb5113c93
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_99e644f36e45_52 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_99e644f36e45_52 (e : Evidence) :
    inspectCase check_99e644f36e45_52 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_99e644f36e45_52.situation = .yes ∧ e.responseScope check_99e644f36e45_52.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_99e644f36e45_52.branch e = .yes ∧
    e.record check_99e644f36e45_52.branch check_99e644f36e45_52.response = .yes :=
  documented_iff check_99e644f36e45_52 e
example : tests check_99e644f36e45_52 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区发展中医条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c60d2006da
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_b10012f1c9bd_36 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_b10012f1c9bd_36 (e : Evidence) :
    inspectCase check_b10012f1c9bd_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b10012f1c9bd_36.situation = .yes ∧ e.responseScope check_b10012f1c9bd_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b10012f1c9bd_36.branch e = .yes ∧
    e.record check_b10012f1c9bd_36.branch check_b10012f1c9bd_36.response = .yes :=
  documented_iff check_b10012f1c9bd_36 e
example : tests check_b10012f1c9bd_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e4c29919e6
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_70da0b228b39_33 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_70da0b228b39_33 (e : Evidence) :
    inspectCase check_70da0b228b39_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_70da0b228b39_33.situation = .yes ∧ e.responseScope check_70da0b228b39_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_70da0b228b39_33.branch e = .yes ∧
    e.record check_70da0b228b39_33.branch check_70da0b228b39_33.response = .yes :=
  documented_iff check_70da0b228b39_33 e
example : tests check_70da0b228b39_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01730d84d2ac26a3
原文节选
第三十五条（节选）　给他人造成损失的，依法承担赔偿责任。
损害赔偿的分支记录
-/
def check_6ee58cbdb214_35 : Rule :=
  ⟨"给他人造成损失的", "依法承担赔偿责任", .compensate⟩
theorem rule_6ee58cbdb214_35 (e : Evidence) :
    inspectCase check_6ee58cbdb214_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6ee58cbdb214_35.situation = .yes ∧ e.responseScope check_6ee58cbdb214_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6ee58cbdb214_35.branch e = .yes ∧
    e.record check_6ee58cbdb214_35.branch check_6ee58cbdb214_35.response = .yes :=
  documented_iff check_6ee58cbdb214_35 e
example : tests check_6ee58cbdb214_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《宁夏回族自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ffca357231a6
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_4f0ce48c8e81_31 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_4f0ce48c8e81_31 (e : Evidence) :
    inspectCase check_4f0ce48c8e81_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4f0ce48c8e81_31.situation = .yes ∧ e.responseScope check_4f0ce48c8e81_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4f0ce48c8e81_31.branch e = .yes ∧
    e.record check_4f0ce48c8e81_31.branch check_4f0ce48c8e81_31.response = .yes :=
  documented_iff check_4f0ce48c8e81_31 e
example : tests check_4f0ce48c8e81_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e2d1b019c6
原文节选
第三十八条（节选）　造成损失的，依法承担赔偿责任；
损害赔偿的分支记录
-/
def check_2ddb56b6a1aa_38 : Rule :=
  ⟨"造成损失的", "依法承担赔偿责任", .compensate⟩
theorem rule_2ddb56b6a1aa_38 (e : Evidence) :
    inspectCase check_2ddb56b6a1aa_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2ddb56b6a1aa_38.situation = .yes ∧ e.responseScope check_2ddb56b6a1aa_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2ddb56b6a1aa_38.branch e = .yes ∧
    e.record check_2ddb56b6a1aa_38.branch check_2ddb56b6a1aa_38.response = .yes :=
  documented_iff check_2ddb56b6a1aa_38 e
example : tests check_2ddb56b6a1aa_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《宁夏回族自治区烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91515403db8
原文节选
第二十七条（节选）　构成违反治安管理行为的，依法给予治安管理处罚。
治安管理处罚转引记录
-/
def check_26f009961dfc_27 : Rule :=
  ⟨"构成违反治安管理行为的", "依法给予治安管理处罚", .impose⟩
theorem rule_26f009961dfc_27 (e : Evidence) :
    inspectCase check_26f009961dfc_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_26f009961dfc_27.situation = .yes ∧ e.responseScope check_26f009961dfc_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_26f009961dfc_27.branch e = .yes ∧
    e.record check_26f009961dfc_27.branch check_26f009961dfc_27.response = .yes :=
  documented_iff check_26f009961dfc_27 e
example : tests check_26f009961dfc_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91515403db8
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_26f009961dfc_28 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_26f009961dfc_28 (e : Evidence) :
    inspectCase check_26f009961dfc_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_26f009961dfc_28.situation = .yes ∧ e.responseScope check_26f009961dfc_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_26f009961dfc_28.branch e = .yes ∧
    e.record check_26f009961dfc_28.branch check_26f009961dfc_28.response = .yes :=
  documented_iff check_26f009961dfc_28 e
example : tests check_26f009961dfc_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a90782803c2b
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_7927c0488fde_51 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_7927c0488fde_51 (e : Evidence) :
    inspectCase check_7927c0488fde_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7927c0488fde_51.situation = .yes ∧ e.responseScope check_7927c0488fde_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7927c0488fde_51.branch e = .yes ∧
    e.record check_7927c0488fde_51.branch check_7927c0488fde_51.response = .yes :=
  documented_iff check_7927c0488fde_51 e
example : tests check_7927c0488fde_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820d548627c
原文节选
第四十七条（节选）　尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分；
处分条件和处分记录
-/
def check_1c587638c036_47 : Rule :=
  ⟨"尚不构成犯罪的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_1c587638c036_47 (e : Evidence) :
    inspectCase check_1c587638c036_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1c587638c036_47.situation = .yes ∧ e.responseScope check_1c587638c036_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1c587638c036_47.branch e = .yes ∧
    e.record check_1c587638c036_47.branch check_1c587638c036_47.response = .yes :=
  documented_iff check_1c587638c036_47 e
example : tests check_1c587638c036_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c548884c78c0
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_031f7a523a6c_45 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_031f7a523a6c_45 (e : Evidence) :
    inspectCase check_031f7a523a6c_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_031f7a523a6c_45.situation = .yes ∧ e.responseScope check_031f7a523a6c_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_031f7a523a6c_45.branch e = .yes ∧
    e.record check_031f7a523a6c_45.branch check_031f7a523a6c_45.response = .yes :=
  documented_iff check_031f7a523a6c_45 e
example : tests check_031f7a523a6c_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区预防接种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5db1406a9
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_e7c441122edf_44 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_e7c441122edf_44 (e : Evidence) :
    inspectCase check_e7c441122edf_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e7c441122edf_44.situation = .yes ∧ e.responseScope check_e7c441122edf_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e7c441122edf_44.branch e = .yes ∧
    e.record check_e7c441122edf_44.branch check_e7c441122edf_44.response = .yes :=
  documented_iff check_e7c441122edf_44 e
example : tests check_e7c441122edf_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
