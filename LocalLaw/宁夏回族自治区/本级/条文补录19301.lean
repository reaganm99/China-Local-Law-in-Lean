import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《宁夏回族自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128445a1e03c9
原文节选
第三十三条（节选）　拒不改正的，处以一百元以上三百元以下罚款。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_d56eaefacec4_33 : Rule :=
  ⟨"拒不改正的", "处以一百元以上三百元以下罚款", .impose⟩
theorem rule_d56eaefacec4_33 (e : Evidence) :
    inspectCase check_d56eaefacec4_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d56eaefacec4_33.situation = .yes ∧ e.responseScope check_d56eaefacec4_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d56eaefacec4_33.branch e = .yes ∧
    e.record check_d56eaefacec4_33.branch check_d56eaefacec4_33.response = .yes :=
  documented_iff check_d56eaefacec4_33 e
example : tests check_d56eaefacec4_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128445a1e03c9
原文节选
第三十四条（节选）　拒不改正的，处以一百元以上五百元以下罚款；
本项后果与明列前提下的处罚条件及认定核对
-/
def check_d56eaefacec4_34 : Rule :=
  ⟨"拒不改正的", "处以一百元以上五百元以下罚款", .impose⟩
theorem rule_d56eaefacec4_34 (e : Evidence) :
    inspectCase check_d56eaefacec4_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d56eaefacec4_34.situation = .yes ∧ e.responseScope check_d56eaefacec4_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d56eaefacec4_34.branch e = .yes ∧
    e.record check_d56eaefacec4_34.branch check_d56eaefacec4_34.response = .yes :=
  documented_iff check_d56eaefacec4_34 e
example : tests check_d56eaefacec4_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633575fa07674
原文节选
第五十五条（节选）　违反本条例规定，未取得施工许可证或者开工报告未经批准擅自施工的，责令改正，对不符合开工条件的责令停止施工，可以处以工程合同价款百分之一以上百分之二以下的罚款。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_270a545e5fe5_55 : Rule :=
  ⟨"违反本条例规定，未取得施工许可证或者开工报告未经批准擅自施工的", "责令改正，对不符合开工条件的责令停止施工，可以处以工程合同价款百分之一以上百分之二以下的罚款", .impose⟩
theorem rule_270a545e5fe5_55 (e : Evidence) :
    inspectCase check_270a545e5fe5_55 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_270a545e5fe5_55.situation = .yes ∧ e.responseScope check_270a545e5fe5_55.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_270a545e5fe5_55.branch e = .yes ∧
    e.record check_270a545e5fe5_55.branch check_270a545e5fe5_55.response = .yes :=
  documented_iff check_270a545e5fe5_55 e
example : tests check_270a545e5fe5_55 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01730d84d2ac26a3
原文节选
第三十二条（节选）　情节严重的，吊销资质证书。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_6ee58cbdb214_32 : Rule :=
  ⟨"情节严重的", "吊销资质证书", .impose⟩
theorem rule_6ee58cbdb214_32 (e : Evidence) :
    inspectCase check_6ee58cbdb214_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6ee58cbdb214_32.situation = .yes ∧ e.responseScope check_6ee58cbdb214_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6ee58cbdb214_32.branch e = .yes ∧
    e.record check_6ee58cbdb214_32.branch check_6ee58cbdb214_32.response = .yes :=
  documented_iff check_6ee58cbdb214_32 e
example : tests check_6ee58cbdb214_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbf39a306c9
原文节选
第三十八条（节选）　机关、团体、企业事业组织拒绝完成征兵工作任务的，阻挠公民履行兵役义务的，或者有其他妨害征兵工作行为的，由县级以上人民政府责令改正，并可以处以五千元以上五万元以下罚款；
本项后果与明列前提下的处罚条件及认定核对
-/
def check_2e6d9f9fe35d_38 : Rule :=
  ⟨"机关、团体、企业事业组织拒绝完成征兵工作任务的，阻挠公民履行兵役义务的，或者有其他妨害征兵工作行为的", "由县级以上人民政府责令改正，并可以处以五千元以上五万元以下罚款", .impose⟩
theorem rule_2e6d9f9fe35d_38 (e : Evidence) :
    inspectCase check_2e6d9f9fe35d_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2e6d9f9fe35d_38.situation = .yes ∧ e.responseScope check_2e6d9f9fe35d_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2e6d9f9fe35d_38.branch e = .yes ∧
    e.record check_2e6d9f9fe35d_38.branch check_2e6d9f9fe35d_38.response = .yes :=
  documented_iff check_2e6d9f9fe35d_38 e
example : tests check_2e6d9f9fe35d_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036a0f3ec373e
原文节选
第五十二条（节选）　国家机关、事业单位、国有企业及其工作人员有下列行为之一的，由有权机关责令改正；
本项后果与明列前提下的责令事项及前提核对
-/
def check_dd13725a4479_52 : Rule :=
  ⟨"国家机关、事业单位、国有企业及其工作人员有下列行为之一的", "由有权机关责令改正", .rectify⟩
theorem rule_dd13725a4479_52 (e : Evidence) :
    inspectCase check_dd13725a4479_52 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_dd13725a4479_52.situation = .yes ∧ e.responseScope check_dd13725a4479_52.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_dd13725a4479_52.branch e = .yes ∧
    e.record check_dd13725a4479_52.branch check_dd13725a4479_52.response = .yes :=
  documented_iff check_dd13725a4479_52 e
example : tests check_dd13725a4479_52 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e2d1b019c6
原文节选
第三十七条（节选）　情节严重的，责令停业整顿，降低资质等级直至吊销测绘资质证书；
本项后果与明列前提下的处罚条件及认定核对
-/
def check_2ddb56b6a1aa_37 : Rule :=
  ⟨"情节严重的", "责令停业整顿，降低资质等级直至吊销测绘资质证书", .impose⟩
theorem rule_2ddb56b6a1aa_37 (e : Evidence) :
    inspectCase check_2ddb56b6a1aa_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2ddb56b6a1aa_37.situation = .yes ∧ e.responseScope check_2ddb56b6a1aa_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2ddb56b6a1aa_37.branch e = .yes ∧
    e.record check_2ddb56b6a1aa_37.branch check_2ddb56b6a1aa_37.response = .yes :=
  documented_iff check_2ddb56b6a1aa_37 e
example : tests check_2ddb56b6a1aa_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区清真食品管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c901403e7cb0
原文节选
第三十九条（节选）　违反本条例规定，将回族等有清真饮食习惯的少数民族禁忌的食品、原料带入清真食品生产、经营场所的，由生产、经营管理者进行劝阻，对不听劝阻的，由市、县（市、区）民族事务工作部门、市场监督管理部门或者综合执法部门给予警告，可以处以一百元至一千元的罚款。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_90ce0cc03161_39 : Rule :=
  ⟨"违反本条例规定，将回族等有清真饮食习惯的少数民族禁忌的食品、原料带入清真食品生产、经营场所的，由生产、经营管理者进行劝阻，对不听劝阻的", "由市、县（市、区）民族事务工作部门、市场监督管理部门或者综合执法部门给予警告，可以处以一百元至一千元的罚款", .impose⟩
theorem rule_90ce0cc03161_39 (e : Evidence) :
    inspectCase check_90ce0cc03161_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_90ce0cc03161_39.situation = .yes ∧ e.responseScope check_90ce0cc03161_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_90ce0cc03161_39.branch e = .yes ∧
    e.record check_90ce0cc03161_39.branch check_90ce0cc03161_39.response = .yes :=
  documented_iff check_90ce0cc03161_39 e
example : tests check_90ce0cc03161_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a90782803c2b
原文节选
第四十九条（节选）　拒不改正的，处五十元罚款。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_7927c0488fde_49 : Rule :=
  ⟨"拒不改正的", "处五十元罚款", .impose⟩
theorem rule_7927c0488fde_49 (e : Evidence) :
    inspectCase check_7927c0488fde_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7927c0488fde_49.situation = .yes ∧ e.responseScope check_7927c0488fde_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7927c0488fde_49.branch e = .yes ∧
    e.record check_7927c0488fde_49.branch check_7927c0488fde_49.response = .yes :=
  documented_iff check_7927c0488fde_49 e
example : tests check_7927c0488fde_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a90782803c2b
原文节选
第五十条（节选）　对逾期不改正的，处一千元以上五千元以下罚款。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_7927c0488fde_50 : Rule :=
  ⟨"对逾期不改正的", "处一千元以上五千元以下罚款", .impose⟩
theorem rule_7927c0488fde_50 (e : Evidence) :
    inspectCase check_7927c0488fde_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7927c0488fde_50.situation = .yes ∧ e.responseScope check_7927c0488fde_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7927c0488fde_50.branch e = .yes ∧
    e.record check_7927c0488fde_50.branch check_7927c0488fde_50.response = .yes :=
  documented_iff check_7927c0488fde_50 e
example : tests check_7927c0488fde_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820d548627c
原文节选
第四十六条（节选）　拒不改正的，处一万元以上三万元以下罚款。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_1c587638c036_46 : Rule :=
  ⟨"拒不改正的", "处一万元以上三万元以下罚款", .impose⟩
theorem rule_1c587638c036_46 (e : Evidence) :
    inspectCase check_1c587638c036_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1c587638c036_46.situation = .yes ∧ e.responseScope check_1c587638c036_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1c587638c036_46.branch e = .yes ∧
    e.record check_1c587638c036_46.branch check_1c587638c036_46.response = .yes :=
  documented_iff check_1c587638c036_46 e
example : tests check_1c587638c036_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da16a118fd
原文节选
第二十九条（节选）　违反本条例规定有下列行为之一的，依法承担行政责任或者民事责任；
本项后果与明列前提下的追责前提及认定核对
-/
def check_ae48ca3e0447_29 : Rule :=
  ⟨"违反本条例规定有下列行为之一的", "依法承担行政责任或者民事责任", .liability⟩
theorem rule_ae48ca3e0447_29 (e : Evidence) :
    inspectCase check_ae48ca3e0447_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ae48ca3e0447_29.situation = .yes ∧ e.responseScope check_ae48ca3e0447_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ae48ca3e0447_29.branch e = .yes ∧
    e.record check_ae48ca3e0447_29.branch check_ae48ca3e0447_29.response = .yes :=
  documented_iff check_ae48ca3e0447_29 e
example : tests check_ae48ca3e0447_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区结核病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c364ba0442
原文节选
第三十三条（节选）　逾期不改正的，处以一百元至五百元的罚款；
本项后果与明列前提下的处罚条件及认定核对
-/
def check_2e395d601de4_33 : Rule :=
  ⟨"逾期不改正的", "处以一百元至五百元的罚款", .impose⟩
theorem rule_2e395d601de4_33 (e : Evidence) :
    inspectCase check_2e395d601de4_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2e395d601de4_33.situation = .yes ∧ e.responseScope check_2e395d601de4_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2e395d601de4_33.branch e = .yes ∧
    e.record check_2e395d601de4_33.branch check_2e395d601de4_33.response = .yes :=
  documented_iff check_2e395d601de4_33 e
example : tests check_2e395d601de4_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区行政复议条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbb5131069f
原文节选
第六十条（节选）　经有权监督的机关督促仍不改正或者造成严重后果的，依法给予降级、撤职、开除的处分。
本项后果与明列前提下的处分对象及认定核对
-/
def check_df8f935d28cb_60 : Rule :=
  ⟨"经有权监督的机关督促仍不改正或者造成严重后果的", "依法给予降级、撤职、开除的处分", .discipline⟩
theorem rule_df8f935d28cb_60 (e : Evidence) :
    inspectCase check_df8f935d28cb_60 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_df8f935d28cb_60.situation = .yes ∧ e.responseScope check_df8f935d28cb_60.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_df8f935d28cb_60.branch e = .yes ∧
    e.record check_df8f935d28cb_60.branch check_df8f935d28cb_60.response = .yes :=
  documented_iff check_df8f935d28cb_60 e
example : tests check_df8f935d28cb_60 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
