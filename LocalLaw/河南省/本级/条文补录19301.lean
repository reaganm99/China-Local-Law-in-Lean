import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《河南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37ebeb9806c5
原文节选
第四十三条（节选）　县级以上人民政府水行政主管部门或者其他有关部门及其工作人员，有下列情形之一的，由有关部门按照管辖权限对直接负责的主管人员和其他直接责任人员依法给予处分；
本项后果与明列前提下的处分对象及认定核对
-/
def check_2b68b592b27e_43 : Rule :=
  ⟨"县级以上人民政府水行政主管部门或者其他有关部门及其工作人员，有下列情形之一的", "由有关部门按照管辖权限对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_2b68b592b27e_43 (e : Evidence) :
    inspectCase check_2b68b592b27e_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2b68b592b27e_43.situation = .yes ∧ e.responseScope check_2b68b592b27e_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2b68b592b27e_43.branch e = .yes ∧
    e.record check_2b68b592b27e_43.branch check_2b68b592b27e_43.response = .yes :=
  documented_iff check_2b68b592b27e_43 e
example : tests check_2b68b592b27e_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河南省植物检疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ddaca31c73
原文节选
第二十七条（节选）　情节比较严重的，给予行政处分。
本项后果与明列前提下的处分对象及认定核对
-/
def check_1dfc8830a085_27 : Rule :=
  ⟨"情节比较严重的", "给予行政处分", .discipline⟩
theorem rule_1dfc8830a085_27 (e : Evidence) :
    inspectCase check_1dfc8830a085_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1dfc8830a085_27.situation = .yes ∧ e.responseScope check_1dfc8830a085_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1dfc8830a085_27.branch e = .yes ∧
    e.record check_1dfc8830a085_27.branch check_1dfc8830a085_27.response = .yes :=
  documented_iff check_1dfc8830a085_27 e
example : tests check_1dfc8830a085_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河南省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a37e4ad6c0753
原文节选
第三十四条（节选）　气象主管机构及其所属气象台站的工作人员有下列行为之一的，依法给予行政处分；
本项后果与明列前提下的处分对象及认定核对
-/
def check_62eec632d8a4_34 : Rule :=
  ⟨"气象主管机构及其所属气象台站的工作人员有下列行为之一的", "依法给予行政处分", .discipline⟩
theorem rule_62eec632d8a4_34 (e : Evidence) :
    inspectCase check_62eec632d8a4_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_62eec632d8a4_34.situation = .yes ∧ e.responseScope check_62eec632d8a4_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_62eec632d8a4_34.branch e = .yes ∧
    e.record check_62eec632d8a4_34.branch check_62eec632d8a4_34.response = .yes :=
  documented_iff check_62eec632d8a4_34 e
example : tests check_62eec632d8a4_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河南省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164d433ad4a066c
原文节选
第三十条（节选）　县级以上人民政府治理货运车辆超限超载的有关部门及其工作人员有下列情形之一的，依法给予处分；
本项后果与明列前提下的处分对象及认定核对
-/
def check_980af972a570_30 : Rule :=
  ⟨"县级以上人民政府治理货运车辆超限超载的有关部门及其工作人员有下列情形之一的", "依法给予处分", .discipline⟩
theorem rule_980af972a570_30 (e : Evidence) :
    inspectCase check_980af972a570_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_980af972a570_30.situation = .yes ∧ e.responseScope check_980af972a570_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_980af972a570_30.branch e = .yes ∧
    e.record check_980af972a570_30.branch check_980af972a570_30.response = .yes :=
  documented_iff check_980af972a570_30 e
example : tests check_980af972a570_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河南省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca70f41140fa2
原文节选
第五十条（节选）　公安机关、司法行政部门或者其他有关部门的工作人员有下列行为之一的，依法给予处分；
本项后果与明列前提下的处分对象及认定核对
-/
def check_cfdbd5f9f651_50 : Rule :=
  ⟨"公安机关、司法行政部门或者其他有关部门的工作人员有下列行为之一的", "依法给予处分", .discipline⟩
theorem rule_cfdbd5f9f651_50 (e : Evidence) :
    inspectCase check_cfdbd5f9f651_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cfdbd5f9f651_50.situation = .yes ∧ e.responseScope check_cfdbd5f9f651_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cfdbd5f9f651_50.branch e = .yes ∧
    e.record check_cfdbd5f9f651_50.branch check_cfdbd5f9f651_50.response = .yes :=
  documented_iff check_cfdbd5f9f651_50 e
example : tests check_cfdbd5f9f651_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河南省进城务工人员权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4e0e529330d2
原文节选
第四十九条（节选）　拒不支付的，责令用人单位按照应付金额的百分之五十以上一倍以下标准计算，向务工人员加付赔偿金。
本项后果与明列前提下的责令事项及前提核对
-/
def check_22cf6d0080c0_49 : Rule :=
  ⟨"拒不支付的", "责令用人单位按照应付金额的百分之五十以上一倍以下标准计算，向务工人员加付赔偿金", .rectify⟩
theorem rule_22cf6d0080c0_49 (e : Evidence) :
    inspectCase check_22cf6d0080c0_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_22cf6d0080c0_49.situation = .yes ∧ e.responseScope check_22cf6d0080c0_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_22cf6d0080c0_49.branch e = .yes ∧
    e.record check_22cf6d0080c0_49.branch check_22cf6d0080c0_49.response = .yes :=
  documented_iff check_22cf6d0080c0_49 e
example : tests check_22cf6d0080c0_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
