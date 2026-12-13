import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《山西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a194443f
原文节选
第四十条（节选）　违反本条例规定，协商代表泄漏企业商业秘密，给企业造成损失的，或者以其他行为影响企业正常生产经营的，依法承担法律责任。
本项后果与明列前提下的追责前提及认定核对
-/
def check_fa111cf5f5b2_40 : Rule :=
  ⟨"违反本条例规定，协商代表泄漏企业商业秘密，给企业造成损失的，或者以其他行为影响企业正常生产经营的", "依法承担法律责任", .liability⟩
theorem rule_fa111cf5f5b2_40 (e : Evidence) :
    inspectCase check_fa111cf5f5b2_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fa111cf5f5b2_40.situation = .yes ∧ e.responseScope check_fa111cf5f5b2_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fa111cf5f5b2_40.branch e = .yes ∧
    e.record check_fa111cf5f5b2_40.branch check_fa111cf5f5b2_40.response = .yes :=
  documented_iff check_fa111cf5f5b2_40 e
example : tests check_fa111cf5f5b2_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山西省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128150b7455b8
原文节选
第三十五条（节选）　因当事人一方的过错造成集体合同不能履行或部分不能履行的，有过错的一方除应继续履行集体合同外，还应承担相应的违约责任。
本项后果与明列前提下的追责前提及认定核对
-/
def check_ba35a0ef2261_35 : Rule :=
  ⟨"因当事人一方的过错造成集体合同不能履行或部分不能履行的", "有过错的一方除应继续履行集体合同外，还应承担相应的违约责任", .liability⟩
theorem rule_ba35a0ef2261_35 (e : Evidence) :
    inspectCase check_ba35a0ef2261_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ba35a0ef2261_35.situation = .yes ∧ e.responseScope check_ba35a0ef2261_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ba35a0ef2261_35.branch e = .yes ∧
    e.record check_ba35a0ef2261_35.branch check_ba35a0ef2261_35.response = .yes :=
  documented_iff check_ba35a0ef2261_35 e
example : tests check_ba35a0ef2261_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山西省农民工权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e9b3a1dd0
原文节选
第三十七条（节选）　用人单位违反劳动法律、法规，延长农民工工作时间的，或者延长工作时间超过规定标准的，由县级以上人民政府劳动和社会保障部门给予警告，责令限期改正，并可以按照受侵害的农民工每涉及1人100元以上500元以下的标准处以罚款。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_18d161dd8ce5_37 : Rule :=
  ⟨"用人单位违反劳动法律、法规，延长农民工工作时间的，或者延长工作时间超过规定标准的", "由县级以上人民政府劳动和社会保障部门给予警告，责令限期改正，并可以按照受侵害的农民工每涉及1人100元以上500元以下的标准处以罚款", .impose⟩
theorem rule_18d161dd8ce5_37 (e : Evidence) :
    inspectCase check_18d161dd8ce5_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_18d161dd8ce5_37.situation = .yes ∧ e.responseScope check_18d161dd8ce5_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_18d161dd8ce5_37.branch e = .yes ∧
    e.record check_18d161dd8ce5_37.branch check_18d161dd8ce5_37.response = .yes :=
  documented_iff check_18d161dd8ce5_37 e
example : tests check_18d161dd8ce5_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山西省农民工权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e9b3a1dd0
原文节选
第四十五条（节选）　尚未构成犯罪的，依法给予行政处分。
本项后果与明列前提下的处分对象及认定核对
-/
def check_18d161dd8ce5_45 : Rule :=
  ⟨"尚未构成犯罪的", "依法给予行政处分", .discipline⟩
theorem rule_18d161dd8ce5_45 (e : Evidence) :
    inspectCase check_18d161dd8ce5_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_18d161dd8ce5_45.situation = .yes ∧ e.responseScope check_18d161dd8ce5_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_18d161dd8ce5_45.branch e = .yes ∧
    e.record check_18d161dd8ce5_45.branch check_18d161dd8ce5_45.response = .yes :=
  documented_iff check_18d161dd8ce5_45 e
example : tests check_18d161dd8ce5_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山西省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd1c383e21
原文节选
第四十条（节选）　给劳动者造成损害的，依法承担赔偿责任。
本项后果与明列前提下的赔偿和致损归属核对
-/
def check_7eb5d47f2ead_40 : Rule :=
  ⟨"给劳动者造成损害的", "依法承担赔偿责任", .compensate⟩
theorem rule_7eb5d47f2ead_40 (e : Evidence) :
    inspectCase check_7eb5d47f2ead_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7eb5d47f2ead_40.situation = .yes ∧ e.responseScope check_7eb5d47f2ead_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7eb5d47f2ead_40.branch e = .yes ∧
    e.record check_7eb5d47f2ead_40.branch check_7eb5d47f2ead_40.response = .yes :=
  documented_iff check_7eb5d47f2ead_40 e
example : tests check_7eb5d47f2ead_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《山西省各级人民代表大会常务委员会监督司法工作办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281058bd50b8
原文节选
第二十条（节选）　司法机关及其工作人员故意拖延或者阻挠、妨碍监督工作的，常务委员会视情节轻重，责令改正，依法处理。
本项后果与明列前提下的责令事项及前提核对
-/
def check_2645c4bd67ee_20 : Rule :=
  ⟨"司法机关及其工作人员故意拖延或者阻挠、妨碍监督工作的", "常务委员会视情节轻重，责令改正，依法处理", .rectify⟩
theorem rule_2645c4bd67ee_20 (e : Evidence) :
    inspectCase check_2645c4bd67ee_20 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2645c4bd67ee_20.situation = .yes ∧ e.responseScope check_2645c4bd67ee_20.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2645c4bd67ee_20.branch e = .yes ∧
    e.record check_2645c4bd67ee_20.branch check_2645c4bd67ee_20.response = .yes :=
  documented_iff check_2645c4bd67ee_20 e
example : tests check_2645c4bd67ee_20 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《山西省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5889c35bf
原文节选
第二十八条（节选）　伪造、变造教师资格证书构成犯罪的，依法追究刑事责任。
本项后果与明列前提下的追责前提及认定核对
-/
def check_5f6d882f3b18_28 : Rule :=
  ⟨"伪造、变造教师资格证书构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_5f6d882f3b18_28 (e : Evidence) :
    inspectCase check_5f6d882f3b18_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5f6d882f3b18_28.situation = .yes ∧ e.responseScope check_5f6d882f3b18_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5f6d882f3b18_28.branch e = .yes ∧
    e.record check_5f6d882f3b18_28.branch check_5f6d882f3b18_28.response = .yes :=
  documented_iff check_5f6d882f3b18_28 e
example : tests check_5f6d882f3b18_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b643237a1
原文节选
第七十七条（节选）　逾期不改正的，对负有直接责任的主管人员给予行政处分。
本项后果与明列前提下的处分对象及认定核对
-/
def check_4729a5747ba5_77 : Rule :=
  ⟨"逾期不改正的", "对负有直接责任的主管人员给予行政处分", .discipline⟩
theorem rule_4729a5747ba5_77 (e : Evidence) :
    inspectCase check_4729a5747ba5_77 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4729a5747ba5_77.situation = .yes ∧ e.responseScope check_4729a5747ba5_77.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4729a5747ba5_77.branch e = .yes ∧
    e.record check_4729a5747ba5_77.branch check_4729a5747ba5_77.response = .yes :=
  documented_iff check_4729a5747ba5_77 e
example : tests check_4729a5747ba5_77 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b643237a1
原文节选
第七十九条（节选）　拒不执行的，处五百元罚款，并强制排除妨碍，所需费用由行为人负担。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_4729a5747ba5_79 : Rule :=
  ⟨"拒不执行的", "处五百元罚款，并强制排除妨碍，所需费用由行为人负担", .impose⟩
theorem rule_4729a5747ba5_79 (e : Evidence) :
    inspectCase check_4729a5747ba5_79 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4729a5747ba5_79.situation = .yes ∧ e.responseScope check_4729a5747ba5_79.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4729a5747ba5_79.branch e = .yes ∧
    e.record check_4729a5747ba5_79.branch check_4729a5747ba5_79.response = .yes :=
  documented_iff check_4729a5747ba5_79 e
example : tests check_4729a5747ba5_79 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山西省工程建设项目招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128076f2e4941
原文节选
第三十五条（节选）　给投标人造成损失的，依法承担赔偿责任。
本项后果与明列前提下的赔偿和致损归属核对
-/
def check_18b91f7b3923_35 : Rule :=
  ⟨"给投标人造成损失的", "依法承担赔偿责任", .compensate⟩
theorem rule_18b91f7b3923_35 (e : Evidence) :
    inspectCase check_18b91f7b3923_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_18b91f7b3923_35.situation = .yes ∧ e.responseScope check_18b91f7b3923_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_18b91f7b3923_35.branch e = .yes ∧
    e.record check_18b91f7b3923_35.branch check_18b91f7b3923_35.response = .yes :=
  documented_iff check_18b91f7b3923_35 e
example : tests check_18b91f7b3923_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

end LocalLaw.Supplement
