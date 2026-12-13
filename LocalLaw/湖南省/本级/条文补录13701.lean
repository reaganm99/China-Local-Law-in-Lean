import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《湖南省东江湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c3021b0b27de
原文节选
第二十九条（节选）　违反本条例第十二条第（五）项规定的，依照《中华人民共和国水污染防治法》第九十条的规定处罚。
处理依据转引核对
-/
def check_1194d1dd4b28_29 : Rule :=
  ⟨"违反本条例第十二条第（五）项规定的", "依照《中华人民共和国水污染防治法》第九十条的规定处罚", .refer⟩
theorem rule_1194d1dd4b28_29 (e : Evidence) :
    inspectCase check_1194d1dd4b28_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1194d1dd4b28_29.situation = .yes ∧ e.responseScope check_1194d1dd4b28_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1194d1dd4b28_29.branch e = .yes ∧
    e.record check_1194d1dd4b28_29.branch check_1194d1dd4b28_29.response = .yes :=
  documented_iff check_1194d1dd4b28_29 e
example : tests check_1194d1dd4b28_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《湖南省交通建设工程质量与安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b19500293062
原文节选
第二十三条（节选）　在交通建设工程施工过程中违反交通建设工程质量与安全生产法律、法规的行为，并属于交通运输主管部门查处范围的，由质安监管机构按照本条例规定的监督检查职责依法进行处罚。
处罚条件及认定核对
-/
def check_402b560b7c07_23 : Rule :=
  ⟨"在交通建设工程施工过程中违反交通建设工程质量与安全生产法律、法规的行为，并属于交通运输主管部门查处范围的", "由质安监管机构按照本条例规定的监督检查职责依法进行处罚", .impose⟩
theorem rule_402b560b7c07_23 (e : Evidence) :
    inspectCase check_402b560b7c07_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_402b560b7c07_23.situation = .yes ∧ e.responseScope check_402b560b7c07_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_402b560b7c07_23.branch e = .yes ∧
    e.record check_402b560b7c07_23.branch check_402b560b7c07_23.response = .yes :=
  documented_iff check_402b560b7c07_23 e
example : tests check_402b560b7c07_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖南省农业环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888b8ad3fce
原文节选
第三十一条（节选）　违反本条例第十五条第一款规定，直接向农田或者渔业水域排放不符合农田灌溉水质标准、渔业水质标准的工业废水的，由县级以上人民政府环境保护行政主管部门会同同级农业行政主管部门责令停止排放、限期治理、依法承担赔偿责任；逾期不治理的，提请县级以上人民政府决定予以关闭。
责令事项及前提核对
-/
def check_0da9261f43f9_31 : Rule :=
  ⟨"违反本条例第十五条第一款规定，直接向农田或者渔业水域排放不符合农田灌溉水质标准、渔业水质标准的工业废水的", "由县级以上人民政府环境保护行政主管部门会同同级农业行政主管部门责令停止排放、限期治理、依法承担赔偿责任", .rectify⟩
theorem rule_0da9261f43f9_31 (e : Evidence) :
    inspectCase check_0da9261f43f9_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0da9261f43f9_31.situation = .yes ∧ e.responseScope check_0da9261f43f9_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0da9261f43f9_31.branch e = .yes ∧
    e.record check_0da9261f43f9_31.branch check_0da9261f43f9_31.response = .yes :=
  documented_iff check_0da9261f43f9_31 e
example : tests check_0da9261f43f9_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《湖南省农业环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888b8ad3fce
原文节选
第三十五条（节选）　农业行政主管部门和其他有关行政主管部门的工作人员在农业环境保护工作中玩忽职守、滥用职权、徇私舞弊，尚不构成犯罪的，依法给予行政处分。
处分对象及认定核对
-/
def check_0da9261f43f9_35 : Rule :=
  ⟨"农业行政主管部门和其他有关行政主管部门的工作人员在农业环境保护工作中玩忽职守、滥用职权、徇私舞弊，尚不构成犯罪的", "依法给予行政处分", .discipline⟩
theorem rule_0da9261f43f9_35 (e : Evidence) :
    inspectCase check_0da9261f43f9_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0da9261f43f9_35.situation = .yes ∧ e.responseScope check_0da9261f43f9_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0da9261f43f9_35.branch e = .yes ∧
    e.record check_0da9261f43f9_35.branch check_0da9261f43f9_35.response = .yes :=
  documented_iff check_0da9261f43f9_35 e
example : tests check_0da9261f43f9_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖南省募捐条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2640fa73acf
原文节选
第三十八条（节选）　滞留、私分、挪用、贪污或者侵占募捐财产的，由县级以上人民政府有关行政部门按照权限责令改正，追缴募捐财产；对直接负责的主管人员和其他直接责任人员，依法给予处分；构成犯罪的，依法追究刑事责任。
责令事项及前提核对
-/
def check_34028403cd11_38 : Rule :=
  ⟨"滞留、私分、挪用、贪污或者侵占募捐财产的", "由县级以上人民政府有关行政部门按照权限责令改正，追缴募捐财产", .rectify⟩
theorem rule_34028403cd11_38 (e : Evidence) :
    inspectCase check_34028403cd11_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_34028403cd11_38.situation = .yes ∧ e.responseScope check_34028403cd11_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_34028403cd11_38.branch e = .yes ∧
    e.record check_34028403cd11_38.branch check_34028403cd11_38.response = .yes :=
  documented_iff check_34028403cd11_38 e
example : tests check_34028403cd11_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《湖南省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016836dcd7220982
原文节选
第四十一条（节选）　从事与地质环境有关的活动，违反本条例其他规定，法律、法规规定处罚的，从其规定。
处理依据转引核对
-/
def check_d18d4c4b1a83_41 : Rule :=
  ⟨"从事与地质环境有关的活动，违反本条例其他规定，法律、法规规定处罚的", "从其规定", .refer⟩
theorem rule_d18d4c4b1a83_41 (e : Evidence) :
    inspectCase check_d18d4c4b1a83_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d18d4c4b1a83_41.situation = .yes ∧ e.responseScope check_d18d4c4b1a83_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d18d4c4b1a83_41.branch e = .yes ∧
    e.record check_d18d4c4b1a83_41.branch check_d18d4c4b1a83_41.response = .yes :=
  documented_iff check_d18d4c4b1a83_41 e
example : tests check_d18d4c4b1a83_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《湖南省城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84eecb3930cd
原文节选
第五十九条（节选）　公民、法人或者其他组织违反本条例规定，本条例没有规定行政处罚，其他法律法规规章规定了行政处罚的，从其规定。
处理依据转引核对
-/
def check_c80f74b9c063_59 : Rule :=
  ⟨"公民、法人或者其他组织违反本条例规定，本条例没有规定行政处罚，其他法律法规规章规定了行政处罚的", "从其规定", .refer⟩
theorem rule_c80f74b9c063_59 (e : Evidence) :
    inspectCase check_c80f74b9c063_59 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c80f74b9c063_59.situation = .yes ∧ e.responseScope check_c80f74b9c063_59.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c80f74b9c063_59.branch e = .yes ∧
    e.record check_c80f74b9c063_59.branch check_c80f74b9c063_59.response = .yes :=
  documented_iff check_c80f74b9c063_59 e
example : tests check_c80f74b9c063_59 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《湖南省城镇划拨土地使用权管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768909ba9008b0
原文节选
第十七条（节选）　违反本条例第五条、第六条、第七条、第八条规定，未经批准转让划拨土地使用权或者未办理划拨土地使用权出让手续、缴纳土地使用权出让金的，由县级以上人民政府自然资源部门责令补办出让手续，缴纳土地使用权出让金，没收违法所得，可并处违法所得百分之五十以下的罚款。
责令事项及前提核对
-/
def check_76d5e200440f_17 : Rule :=
  ⟨"违反本条例第五条、第六条、第七条、第八条规定，未经批准转让划拨土地使用权或者未办理划拨土地使用权出让手续、缴纳土地使用权出让金的", "由县级以上人民政府自然资源部门责令补办出让手续，缴纳土地使用权出让金，没收违法所得，可并处违法所得百分之五十以下的罚款", .rectify⟩
theorem rule_76d5e200440f_17 (e : Evidence) :
    inspectCase check_76d5e200440f_17 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_76d5e200440f_17.situation = .yes ∧ e.responseScope check_76d5e200440f_17.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_76d5e200440f_17.branch e = .yes ∧
    e.record check_76d5e200440f_17.branch check_76d5e200440f_17.response = .yes :=
  documented_iff check_76d5e200440f_17 e
example : tests check_76d5e200440f_17 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《湖南省大中型水库移民条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baaea56020eeb
原文节选
第五十二条（节选）　移民管理部门和其他有关部门的工作人员在移民工作中玩忽职守、滥用职权、徇私舞弊，尚未构成犯罪的，依法给予行政处分。
处分对象及认定核对
-/
def check_154248f7cd84_52 : Rule :=
  ⟨"移民管理部门和其他有关部门的工作人员在移民工作中玩忽职守、滥用职权、徇私舞弊，尚未构成犯罪的", "依法给予行政处分", .discipline⟩
theorem rule_154248f7cd84_52 (e : Evidence) :
    inspectCase check_154248f7cd84_52 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_154248f7cd84_52.situation = .yes ∧ e.responseScope check_154248f7cd84_52.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_154248f7cd84_52.branch e = .yes ∧
    e.record check_154248f7cd84_52.branch check_154248f7cd84_52.response = .yes :=
  documented_iff check_154248f7cd84_52 e
example : tests check_154248f7cd84_52 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖南省实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b19ff0513ec8
原文节选
第三十七条（节选）　交通运输主管部门、公路管理机构的工作人员玩忽职守、徇私舞弊、滥用职权或者挪用、侵占公路建设和养护资金、车辆通行费，尚不构成犯罪的，依法给予行政处分。
处分对象及认定核对
-/
def check_34628f8b2e6d_37 : Rule :=
  ⟨"交通运输主管部门、公路管理机构的工作人员玩忽职守、徇私舞弊、滥用职权或者挪用、侵占公路建设和养护资金、车辆通行费，尚不构成犯罪的", "依法给予行政处分", .discipline⟩
theorem rule_34628f8b2e6d_37 (e : Evidence) :
    inspectCase check_34628f8b2e6d_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_34628f8b2e6d_37.situation = .yes ∧ e.responseScope check_34628f8b2e6d_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_34628f8b2e6d_37.branch e = .yes ∧
    e.record check_34628f8b2e6d_37.branch check_34628f8b2e6d_37.response = .yes :=
  documented_iff check_34628f8b2e6d_37 e
example : tests check_34628f8b2e6d_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖南省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80189069e0b574545
原文节选
第二十七条（节选）　农民专业合作社理事长、理事、管理人员弄虚作假骗取国家财政补助资金，侵占、挪用、私分农民专业合作社财产，或者侵犯本社其他成员合法权益的，依法追究法律责任。
追责前提及认定核对
-/
def check_f303f6afd141_27 : Rule :=
  ⟨"农民专业合作社理事长、理事、管理人员弄虚作假骗取国家财政补助资金，侵占、挪用、私分农民专业合作社财产，或者侵犯本社其他成员合法权益的", "依法追究法律责任", .liability⟩
theorem rule_f303f6afd141_27 (e : Evidence) :
    inspectCase check_f303f6afd141_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f303f6afd141_27.situation = .yes ∧ e.responseScope check_f303f6afd141_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f303f6afd141_27.branch e = .yes ∧
    e.record check_f303f6afd141_27.branch check_f303f6afd141_27.response = .yes :=
  documented_iff check_f303f6afd141_27 e
example : tests check_f303f6afd141_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖南省实施《中华人民共和国固体废物污染环境防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176891db9d61740
原文节选
第二十八条（节选）　已建成的固体废物污染环境防治设施不符合要求的，由审批建设项目环境影响评价文件的生态环境主管部门责令限期治理。
责令事项及前提核对
-/
def check_fc4674586c53_28 : Rule :=
  ⟨"已建成的固体废物污染环境防治设施不符合要求的", "由审批建设项目环境影响评价文件的生态环境主管部门责令限期治理", .rectify⟩
theorem rule_fc4674586c53_28 (e : Evidence) :
    inspectCase check_fc4674586c53_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fc4674586c53_28.situation = .yes ∧ e.responseScope check_fc4674586c53_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fc4674586c53_28.branch e = .yes ∧
    e.record check_fc4674586c53_28.branch check_fc4674586c53_28.response = .yes :=
  documented_iff check_fc4674586c53_28 e
example : tests check_fc4674586c53_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《湖南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f26b5f7017f29a5b8ea241e
原文节选
第五十七条（节选）　对土地违法行为作出的行政处罚决定涉及没收新建的建筑物和其他设施的，由作出行政处罚决定的机关移交不动产所在地的县级人民政府或者其指定的部门依法管理和处置。
处罚条件及认定核对
-/
def check_291b9d3cfd4d_57 : Rule :=
  ⟨"对土地违法行为作出的行政处罚决定涉及没收新建的建筑物和其他设施的", "由作出行政处罚决定的机关移交不动产所在地的县级人民政府或者其指定的部门依法管理和处置", .impose⟩
theorem rule_291b9d3cfd4d_57 (e : Evidence) :
    inspectCase check_291b9d3cfd4d_57 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_291b9d3cfd4d_57.situation = .yes ∧ e.responseScope check_291b9d3cfd4d_57.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_291b9d3cfd4d_57.branch e = .yes ∧
    e.record check_291b9d3cfd4d_57.branch check_291b9d3cfd4d_57.response = .yes :=
  documented_iff check_291b9d3cfd4d_57 e
example : tests check_291b9d3cfd4d_57 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815a75f566a
原文节选
第五十二条（节选）　违反本办法其他规定，有关法律法规规定处罚的，从其规定。
处理依据转引核对
-/
def check_b1c5fb2e22f5_52 : Rule :=
  ⟨"违反本办法其他规定，有关法律法规规定处罚的", "从其规定", .refer⟩
theorem rule_b1c5fb2e22f5_52 (e : Evidence) :
    inspectCase check_b1c5fb2e22f5_52 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b1c5fb2e22f5_52.situation = .yes ∧ e.responseScope check_b1c5fb2e22f5_52.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b1c5fb2e22f5_52.branch e = .yes ∧
    e.record check_b1c5fb2e22f5_52.branch check_b1c5fb2e22f5_52.response = .yes :=
  documented_iff check_b1c5fb2e22f5_52 e
example : tests check_b1c5fb2e22f5_52 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《湖南省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176935a1c8a231f
原文节选
第二十四条（节选）　国家机关及其工作人员滥用职权、玩忽职守、徇私舞弊，致使归侨、侨眷合法权益受到损害的，由其所在单位或者上级主管机关责令改正或者给予行政处分。
责令事项及前提核对
-/
def check_b1fc0502039e_24 : Rule :=
  ⟨"国家机关及其工作人员滥用职权、玩忽职守、徇私舞弊，致使归侨、侨眷合法权益受到损害的", "由其所在单位或者上级主管机关责令改正或者给予行政处分", .rectify⟩
theorem rule_b1fc0502039e_24 (e : Evidence) :
    inspectCase check_b1fc0502039e_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b1fc0502039e_24.situation = .yes ∧ e.responseScope check_b1fc0502039e_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b1fc0502039e_24.branch e = .yes ∧
    e.record check_b1fc0502039e_24.branch check_b1fc0502039e_24.response = .yes :=
  documented_iff check_b1fc0502039e_24 e
example : tests check_b1fc0502039e_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《湖南省实施《中华人民共和国旅游法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b682ae4a4471
原文节选
第三十七条（节选）　违反本办法规定的其他行为，法律、行政法规规定了处罚的，从其规定。
处理依据转引核对
-/
def check_bfc04408d493_37 : Rule :=
  ⟨"违反本办法规定的其他行为，法律、行政法规规定了处罚的", "从其规定", .refer⟩
theorem rule_bfc04408d493_37 (e : Evidence) :
    inspectCase check_bfc04408d493_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bfc04408d493_37.situation = .yes ∧ e.responseScope check_bfc04408d493_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bfc04408d493_37.branch e = .yes ∧
    e.record check_bfc04408d493_37.branch check_bfc04408d493_37.response = .yes :=
  documented_iff check_bfc04408d493_37 e
example : tests check_bfc04408d493_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《湖南省实施《中华人民共和国未成年人保护法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900b2f6192165d
原文节选
第三十六条（节选）　违反本规定的违法行为，法律、法规规定了行政处罚的，从其规定。
处理依据转引核对
-/
def check_b35fcc6b4aaa_36 : Rule :=
  ⟨"违反本规定的违法行为，法律、法规规定了行政处罚的", "从其规定", .refer⟩
theorem rule_b35fcc6b4aaa_36 (e : Evidence) :
    inspectCase check_b35fcc6b4aaa_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b35fcc6b4aaa_36.situation = .yes ∧ e.responseScope check_b35fcc6b4aaa_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b35fcc6b4aaa_36.branch e = .yes ∧
    e.record check_b35fcc6b4aaa_36.branch check_b35fcc6b4aaa_36.response = .yes :=
  documented_iff check_b35fcc6b4aaa_36 e
example : tests check_b35fcc6b4aaa_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《湖南省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961dbba8df62ba
原文节选
第三十七条（节选）　在母婴保健工作中违反其他法律、法规的，按照有关法律、法规的规定处罚；触犯刑律的，依法追究刑事责任。
处理依据转引核对
-/
def check_d836c11ece02_37 : Rule :=
  ⟨"在母婴保健工作中违反其他法律、法规的", "按照有关法律、法规的规定处罚", .refer⟩
theorem rule_d836c11ece02_37 (e : Evidence) :
    inspectCase check_d836c11ece02_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d836c11ece02_37.situation = .yes ∧ e.responseScope check_d836c11ece02_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d836c11ece02_37.branch e = .yes ∧
    e.record check_d836c11ece02_37.branch check_d836c11ece02_37.response = .yes :=
  documented_iff check_d836c11ece02_37 e
example : tests check_d836c11ece02_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《湖南省实施《中华人民共和国港口法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f264125d3ae4
原文节选
第三十八条（节选）　违反本办法规定的其他行为，有关法律法规规定处罚的，从其规定。
处理依据转引核对
-/
def check_45418695b22d_38 : Rule :=
  ⟨"违反本办法规定的其他行为，有关法律法规规定处罚的", "从其规定", .refer⟩
theorem rule_45418695b22d_38 (e : Evidence) :
    inspectCase check_45418695b22d_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_45418695b22d_38.situation = .yes ∧ e.responseScope check_45418695b22d_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_45418695b22d_38.branch e = .yes ∧
    e.record check_45418695b22d_38.branch check_45418695b22d_38.response = .yes :=
  documented_iff check_45418695b22d_38 e
example : tests check_45418695b22d_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《湖南省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819cf545ab7
原文节选
第三十五条（节选）　违反本办法规定，《中华人民共和国献血法》规定了处罚的，依照规定给予处罚。
处理依据转引核对
-/
def check_47a5c4ea0190_35 : Rule :=
  ⟨"违反本办法规定，《中华人民共和国献血法》规定了处罚的", "依照规定给予处罚", .refer⟩
theorem rule_47a5c4ea0190_35 (e : Evidence) :
    inspectCase check_47a5c4ea0190_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_47a5c4ea0190_35.situation = .yes ∧ e.responseScope check_47a5c4ea0190_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_47a5c4ea0190_35.branch e = .yes ∧
    e.record check_47a5c4ea0190_35.branch check_47a5c4ea0190_35.response = .yes :=
  documented_iff check_47a5c4ea0190_35 e
example : tests check_47a5c4ea0190_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《湖南省实施《中华人民共和国高等教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b67a7e1d43ce
原文节选
第二十九条（节选）　对在高等教育活动中违反教育法律、法规规定的，依照有关法律、法规的规定给予处罚。
处理依据转引核对
-/
def check_d743c0f69e36_29 : Rule :=
  ⟨"对在高等教育活动中违反教育法律、法规规定的", "依照有关法律、法规的规定给予处罚", .refer⟩
theorem rule_d743c0f69e36_29 (e : Evidence) :
    inspectCase check_d743c0f69e36_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d743c0f69e36_29.situation = .yes ∧ e.responseScope check_d743c0f69e36_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d743c0f69e36_29.branch e = .yes ∧
    e.record check_d743c0f69e36_29.branch check_d743c0f69e36_29.response = .yes :=
  documented_iff check_d743c0f69e36_29 e
example : tests check_d743c0f69e36_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《湖南省实施《中华人民共和国高等教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b67a7e1d43ce
原文节选
第三十条（节选）　教育行政部门和其他行政部门的工作人员在高等教育活动中，玩忽职守、滥用职权、徇私舞弊尚不构成犯罪的，依法给予行政处分。
处分对象及认定核对
-/
def check_d743c0f69e36_30 : Rule :=
  ⟨"教育行政部门和其他行政部门的工作人员在高等教育活动中，玩忽职守、滥用职权、徇私舞弊尚不构成犯罪的", "依法给予行政处分", .discipline⟩
theorem rule_d743c0f69e36_30 (e : Evidence) :
    inspectCase check_d743c0f69e36_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d743c0f69e36_30.situation = .yes ∧ e.responseScope check_d743c0f69e36_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d743c0f69e36_30.branch e = .yes ∧
    e.record check_d743c0f69e36_30.branch check_d743c0f69e36_30.response = .yes :=
  documented_iff check_d743c0f69e36_30 e
example : tests check_d743c0f69e36_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖南省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890693bbc64491
原文节选
第三十六条（节选）　审计机关违反本条例第二十四条第二款规定，将其职责范围内的审计事项委托社会会计中介机构办理的，对负有直接责任的主管人员和其他直接责任人员依法给予行政处分。
处分对象及认定核对
-/
def check_eea4adf1c38c_36 : Rule :=
  ⟨"审计机关违反本条例第二十四条第二款规定，将其职责范围内的审计事项委托社会会计中介机构办理的", "对负有直接责任的主管人员和其他直接责任人员依法给予行政处分", .discipline⟩
theorem rule_eea4adf1c38c_36 (e : Evidence) :
    inspectCase check_eea4adf1c38c_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_eea4adf1c38c_36.situation = .yes ∧ e.responseScope check_eea4adf1c38c_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_eea4adf1c38c_36.branch e = .yes ∧
    e.record check_eea4adf1c38c_36.branch check_eea4adf1c38c_36.response = .yes :=
  documented_iff check_eea4adf1c38c_36 e
example : tests check_eea4adf1c38c_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069b23b644c8
原文节选
第二十九条（节选）　违反本条例规定需要给予行政处罚的，依法给予处罚。
处罚条件及认定核对
-/
def check_67368b9b6757_29 : Rule :=
  ⟨"违反本条例规定需要给予行政处罚的", "依法给予处罚", .impose⟩
theorem rule_67368b9b6757_29 (e : Evidence) :
    inspectCase check_67368b9b6757_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_67368b9b6757_29.situation = .yes ∧ e.responseScope check_67368b9b6757_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_67368b9b6757_29.branch e = .yes ∧
    e.record check_67368b9b6757_29.branch check_67368b9b6757_29.response = .yes :=
  documented_iff check_67368b9b6757_29 e
example : tests check_67368b9b6757_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069b23b644c8
原文节选
第三十二条（节选）　在建筑市场管理和建筑经营活动中，违反法律、法规，情节严重、构成犯罪的，由司法机关追究刑事责任。
追责前提及认定核对
-/
def check_67368b9b6757_32 : Rule :=
  ⟨"在建筑市场管理和建筑经营活动中，违反法律、法规，情节严重、构成犯罪的", "由司法机关追究刑事责任", .liability⟩
theorem rule_67368b9b6757_32 (e : Evidence) :
    inspectCase check_67368b9b6757_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_67368b9b6757_32.situation = .yes ∧ e.responseScope check_67368b9b6757_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_67368b9b6757_32.branch e = .yes ∧
    e.record check_67368b9b6757_32.branch check_67368b9b6757_32.response = .yes :=
  documented_iff check_67368b9b6757_32 e
example : tests check_67368b9b6757_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖南省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128816b993aa7
原文节选
第四十四条（节选）　违反本条例规定需要给予行政处罚的，依法给予处罚。
处罚条件及认定核对
-/
def check_3a45e4edce13_44 : Rule :=
  ⟨"违反本条例规定需要给予行政处罚的", "依法给予处罚", .impose⟩
theorem rule_3a45e4edce13_44 (e : Evidence) :
    inspectCase check_3a45e4edce13_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3a45e4edce13_44.situation = .yes ∧ e.responseScope check_3a45e4edce13_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3a45e4edce13_44.branch e = .yes ∧
    e.record check_3a45e4edce13_44.branch check_3a45e4edce13_44.response = .yes :=
  documented_iff check_3a45e4edce13_44 e
example : tests check_3a45e4edce13_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖南省建设工程监理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189069c100353b1
原文节选
第三十五条（节选）　违反本条例规定需要给予行政处罚的，依法给予处罚。
处罚条件及认定核对
-/
def check_abcd02e455d4_35 : Rule :=
  ⟨"违反本条例规定需要给予行政处罚的", "依法给予处罚", .impose⟩
theorem rule_abcd02e455d4_35 (e : Evidence) :
    inspectCase check_abcd02e455d4_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_abcd02e455d4_35.situation = .yes ∧ e.responseScope check_abcd02e455d4_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_abcd02e455d4_35.branch e = .yes ∧
    e.record check_abcd02e455d4_35.branch check_abcd02e455d4_35.response = .yes :=
  documented_iff check_abcd02e455d4_35 e
example : tests check_abcd02e455d4_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖南省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307b3f7403
原文节选
第三十五条（节选）　县级以上人民政府建设行政主管部门或者交通、水利等行政主管部门，发现建设单位在竣工验收和交付使用中违反建设工程质量和安全生产管理规定的，责令纠正、停止使用，并责令重新组织竣工验收。
责令事项及前提核对
-/
def check_c7d028f60503_35 : Rule :=
  ⟨"县级以上人民政府建设行政主管部门或者交通、水利等行政主管部门，发现建设单位在竣工验收和交付使用中违反建设工程质量和安全生产管理规定的", "责令纠正、停止使用，并责令重新组织竣工验收", .rectify⟩
theorem rule_c7d028f60503_35 (e : Evidence) :
    inspectCase check_c7d028f60503_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c7d028f60503_35.situation = .yes ∧ e.responseScope check_c7d028f60503_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c7d028f60503_35.branch e = .yes ∧
    e.record check_c7d028f60503_35.branch check_c7d028f60503_35.response = .yes :=
  documented_iff check_c7d028f60503_35 e
example : tests check_c7d028f60503_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《湖南省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307b3f7403
原文节选
第四十六条（节选）　违反本条例其他规定，法律和其他法规规定处罚的，从其规定。
处理依据转引核对
-/
def check_c7d028f60503_46 : Rule :=
  ⟨"违反本条例其他规定，法律和其他法规规定处罚的", "从其规定", .refer⟩
theorem rule_c7d028f60503_46 (e : Evidence) :
    inspectCase check_c7d028f60503_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c7d028f60503_46.situation = .yes ∧ e.responseScope check_c7d028f60503_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c7d028f60503_46.branch e = .yes ∧
    e.record check_c7d028f60503_46.branch check_c7d028f60503_46.response = .yes :=
  documented_iff check_c7d028f60503_46 e
example : tests check_c7d028f60503_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《湖南省散装水泥条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26410044c6e
原文节选
第二十四条（节选）　违反本条例其他规定，法律、行政法规规定了处罚的，由有关行政主管部门依法处罚。
处罚条件及认定核对
-/
def check_b23c350477b5_24 : Rule :=
  ⟨"违反本条例其他规定，法律、行政法规规定了处罚的", "由有关行政主管部门依法处罚", .impose⟩
theorem rule_b23c350477b5_24 (e : Evidence) :
    inspectCase check_b23c350477b5_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b23c350477b5_24.situation = .yes ∧ e.responseScope check_b23c350477b5_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b23c350477b5_24.branch e = .yes ∧
    e.record check_b23c350477b5_24.branch check_b23c350477b5_24.response = .yes :=
  documented_iff check_b23c350477b5_24 e
example : tests check_b23c350477b5_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖南省文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128055b2446f9
原文节选
第四十四条（节选）　违反本条例其他规定，《中华人民共和国文物保护法》和其他有关法律法规规定了法律责任的，依照有关法律法规给予处罚。
处理依据转引核对
-/
def check_62f449e0197c_44 : Rule :=
  ⟨"违反本条例其他规定，《中华人民共和国文物保护法》和其他有关法律法规规定了法律责任的", "依照有关法律法规给予处罚", .refer⟩
theorem rule_62f449e0197c_44 (e : Evidence) :
    inspectCase check_62f449e0197c_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_62f449e0197c_44.situation = .yes ∧ e.responseScope check_62f449e0197c_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_62f449e0197c_44.branch e = .yes ∧
    e.record check_62f449e0197c_44.branch check_62f449e0197c_44.response = .yes :=
  documented_iff check_62f449e0197c_44 e
example : tests check_62f449e0197c_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《湖南省新型墙体材料推广应用条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1b41adc31ca
原文节选
第二十九条（节选）　违反本条例其他规定，法律、法规规定了处罚的，由有关行政主管部门依法处罚。
处罚条件及认定核对
-/
def check_3c67da2c6372_29 : Rule :=
  ⟨"违反本条例其他规定，法律、法规规定了处罚的", "由有关行政主管部门依法处罚", .impose⟩
theorem rule_3c67da2c6372_29 (e : Evidence) :
    inspectCase check_3c67da2c6372_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3c67da2c6372_29.situation = .yes ∧ e.responseScope check_3c67da2c6372_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3c67da2c6372_29.branch e = .yes ∧
    e.record check_3c67da2c6372_29.branch check_3c67da2c6372_29.response = .yes :=
  documented_iff check_3c67da2c6372_29 e
example : tests check_3c67da2c6372_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖南省服务价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e11322c56
原文节选
第十七条（节选）　价格工作人员在服务价格管理工作中滥用职权、徇私舞弊、玩忽职守，构成犯罪的，依法追究刑事责任；尚不构成犯罪的，依法给予行政处分。
追责前提及认定核对
-/
def check_5b96e9738f0e_17 : Rule :=
  ⟨"价格工作人员在服务价格管理工作中滥用职权、徇私舞弊、玩忽职守，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_5b96e9738f0e_17 (e : Evidence) :
    inspectCase check_5b96e9738f0e_17 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5b96e9738f0e_17.situation = .yes ∧ e.responseScope check_5b96e9738f0e_17.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5b96e9738f0e_17.branch e = .yes ∧
    e.record check_5b96e9738f0e_17.branch check_5b96e9738f0e_17.response = .yes :=
  documented_iff check_5b96e9738f0e_17 e
example : tests check_5b96e9738f0e_17 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖南省林业条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478de8c5076a
原文节选
第二十二条（节选）　违反本条例第七条、第八条、第十一条、第十七条、第十八条、第十九条规定的，依照《中华人民共和国森林法》和《中华人民共和国森林法实施条例》《古树名木保护条例》的规定处罚。
处理依据转引核对
-/
def check_fd04f3864540_22 : Rule :=
  ⟨"违反本条例第七条、第八条、第十一条、第十七条、第十八条、第十九条规定的", "依照《中华人民共和国森林法》和《中华人民共和国森林法实施条例》《古树名木保护条例》的规定处罚", .refer⟩
theorem rule_fd04f3864540_22 (e : Evidence) :
    inspectCase check_fd04f3864540_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fd04f3864540_22.situation = .yes ∧ e.responseScope check_fd04f3864540_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fd04f3864540_22.branch e = .yes ∧
    e.record check_fd04f3864540_22.branch check_fd04f3864540_22.response = .yes :=
  documented_iff check_fd04f3864540_22 e
example : tests check_fd04f3864540_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《湖南省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176937d14391691
原文节选
第三十九条（节选）　违反本条例其他规定，有关法律、法规规定处罚的，从其规定。
处理依据转引核对
-/
def check_38973eedc423_39 : Rule :=
  ⟨"违反本条例其他规定，有关法律、法规规定处罚的", "从其规定", .refer⟩
theorem rule_38973eedc423_39 (e : Evidence) :
    inspectCase check_38973eedc423_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_38973eedc423_39.situation = .yes ∧ e.responseScope check_38973eedc423_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_38973eedc423_39.branch e = .yes ∧
    e.record check_38973eedc423_39.branch check_38973eedc423_39.response = .yes :=
  documented_iff check_38973eedc423_39 e
example : tests check_38973eedc423_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《湖南省植物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176939d11351844
原文节选
第三十三条（节选）　违反本条例其他规定，有关法律、法规规定处罚的，从其规定。
处理依据转引核对
-/
def check_3b05063f65c1_33 : Rule :=
  ⟨"违反本条例其他规定，有关法律、法规规定处罚的", "从其规定", .refer⟩
theorem rule_3b05063f65c1_33 (e : Evidence) :
    inspectCase check_3b05063f65c1_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3b05063f65c1_33.situation = .yes ∧ e.responseScope check_3b05063f65c1_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3b05063f65c1_33.branch e = .yes ∧
    e.record check_3b05063f65c1_33.branch check_3b05063f65c1_33.response = .yes :=
  documented_iff check_3b05063f65c1_33 e
example : tests check_3b05063f65c1_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《湖南省武陵源世界自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176939a094e2582
原文节选
第四十五条（节选）　国家工作人员在武陵源世界自然遗产保护工作中玩忽职守、滥用职权、徇私舞弊，构成犯罪的，依法追究刑事责任；尚不构成犯罪的，依法给予行政处分。
追责前提及认定核对
-/
def check_74947b0dd3d5_45 : Rule :=
  ⟨"国家工作人员在武陵源世界自然遗产保护工作中玩忽职守、滥用职权、徇私舞弊，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_74947b0dd3d5_45 (e : Evidence) :
    inspectCase check_74947b0dd3d5_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_74947b0dd3d5_45.situation = .yes ∧ e.responseScope check_74947b0dd3d5_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_74947b0dd3d5_45.branch e = .yes ∧
    e.record check_74947b0dd3d5_45.branch check_74947b0dd3d5_45.response = .yes :=
  documented_iff check_74947b0dd3d5_45 e
example : tests check_74947b0dd3d5_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖南省水能资源开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26411174c84
原文节选
第二十条（节选）　违反本条例规定的其他行为，法律、行政法规规定了处罚的，依照有关法律、行政法规的规定处罚。
处理依据转引核对
-/
def check_f565fc4ebdf5_20 : Rule :=
  ⟨"违反本条例规定的其他行为，法律、行政法规规定了处罚的", "依照有关法律、行政法规的规定处罚", .refer⟩
theorem rule_f565fc4ebdf5_20 (e : Evidence) :
    inspectCase check_f565fc4ebdf5_20 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f565fc4ebdf5_20.situation = .yes ∧ e.responseScope check_f565fc4ebdf5_20.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f565fc4ebdf5_20.branch e = .yes ∧
    e.record check_f565fc4ebdf5_20.branch check_f565fc4ebdf5_20.response = .yes :=
  documented_iff check_f565fc4ebdf5_20 e
example : tests check_f565fc4ebdf5_20 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《湖南省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477feb0b3711
原文节选
第三十四条（节选）　违反渔业法律、法规构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_120c656d809b_34 : Rule :=
  ⟨"违反渔业法律、法规构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_120c656d809b_34 (e : Evidence) :
    inspectCase check_120c656d809b_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_120c656d809b_34.situation = .yes ∧ e.responseScope check_120c656d809b_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_120c656d809b_34.branch e = .yes ∧
    e.record check_120c656d809b_34.branch check_120c656d809b_34.response = .yes :=
  documented_iff check_120c656d809b_34 e
example : tests check_120c656d809b_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖南省湘江保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812f8dc537f
原文节选
第七十五条（节选）　违反本条例其他规定，有关法律法规规定处罚的，从其规定。
处理依据转引核对
-/
def check_e44140fc931c_75 : Rule :=
  ⟨"违反本条例其他规定，有关法律法规规定处罚的", "从其规定", .refer⟩
theorem rule_e44140fc931c_75 (e : Evidence) :
    inspectCase check_e44140fc931c_75 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e44140fc931c_75.situation = .yes ∧ e.responseScope check_e44140fc931c_75.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e44140fc931c_75.branch e = .yes ∧
    e.record check_e44140fc931c_75.branch check_e44140fc931c_75.response = .yes :=
  documented_iff check_e44140fc931c_75 e
example : tests check_e44140fc931c_75 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《湖南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c525be6071
原文节选
第七十一条（节选）　违反本条例规定的其他行为，法律、法规规定处罚的，从其规定。
处理依据转引核对
-/
def check_f6cb45b649f8_71 : Rule :=
  ⟨"违反本条例规定的其他行为，法律、法规规定处罚的", "从其规定", .refer⟩
theorem rule_f6cb45b649f8_71 (e : Evidence) :
    inspectCase check_f6cb45b649f8_71 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f6cb45b649f8_71.situation = .yes ∧ e.responseScope check_f6cb45b649f8_71.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f6cb45b649f8_71.branch e = .yes ∧
    e.record check_f6cb45b649f8_71.branch check_f6cb45b649f8_71.response = .yes :=
  documented_iff check_f6cb45b649f8_71 e
example : tests check_f6cb45b649f8_71 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《湖南省环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cbe1dc275e38
原文节选
第四十一条（节选）　违反本条例第三十五条第三款规定，有关单位或者个人指使或者变相指使环境监测服务机构弄虚作假的，由生态环境主管部门责令停止违法行为，处五万元以上二十万元以下罚款；对直接负责的主管人员和其他直接责任人员处一万元以上五万元以下罚款。
责令事项及前提核对
-/
def check_42e9a6b7bb1e_41 : Rule :=
  ⟨"违反本条例第三十五条第三款规定，有关单位或者个人指使或者变相指使环境监测服务机构弄虚作假的", "由生态环境主管部门责令停止违法行为，处五万元以上二十万元以下罚款", .rectify⟩
theorem rule_42e9a6b7bb1e_41 (e : Evidence) :
    inspectCase check_42e9a6b7bb1e_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_42e9a6b7bb1e_41.situation = .yes ∧ e.responseScope check_42e9a6b7bb1e_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_42e9a6b7bb1e_41.branch e = .yes ∧
    e.record check_42e9a6b7bb1e_41.branch check_42e9a6b7bb1e_41.response = .yes :=
  documented_iff check_42e9a6b7bb1e_41 e
example : tests check_42e9a6b7bb1e_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《湖南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b197d5ea308b
原文节选
第三十九条（节选）　违反本条例规定，采取破坏性的开采方法开采矿产资源的，处相当于矿产资源损失价值百分之五十以下的罚款，可以吊销采矿许可证。
处罚条件及认定核对
-/
def check_f909db27834b_39 : Rule :=
  ⟨"违反本条例规定，采取破坏性的开采方法开采矿产资源的", "处相当于矿产资源损失价值百分之五十以下的罚款，可以吊销采矿许可证", .impose⟩
theorem rule_f909db27834b_39 (e : Evidence) :
    inspectCase check_f909db27834b_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f909db27834b_39.situation = .yes ∧ e.responseScope check_f909db27834b_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f909db27834b_39.branch e = .yes ∧
    e.record check_f909db27834b_39.branch check_f909db27834b_39.response = .yes :=
  documented_iff check_f909db27834b_39 e
example : tests check_f909db27834b_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b197d5ea308b
原文节选
第四十一条（节选）　违反本条例规定，不办理勘查许可证、采矿许可证变更登记或者注销登记手续的，责令限期改正；逾期不改正的，吊销勘查许可证、采矿许可证。
责令事项及前提核对
-/
def check_f909db27834b_41 : Rule :=
  ⟨"违反本条例规定，不办理勘查许可证、采矿许可证变更登记或者注销登记手续的", "责令限期改正", .rectify⟩
theorem rule_f909db27834b_41 (e : Evidence) :
    inspectCase check_f909db27834b_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f909db27834b_41.situation = .yes ∧ e.responseScope check_f909db27834b_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f909db27834b_41.branch e = .yes ∧
    e.record check_f909db27834b_41.branch check_f909db27834b_41.response = .yes :=
  documented_iff check_f909db27834b_41 e
example : tests check_f909db27834b_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《湖南省细胞和基因产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05bffcde32295
原文节选
第四十七条（节选）　违反本条例的其他行为，法律、行政法规已经规定法律责任的，从其规定。
处理依据转引核对
-/
def check_872ae7fb70a9_47 : Rule :=
  ⟨"违反本条例的其他行为，法律、行政法规已经规定法律责任的", "从其规定", .refer⟩
theorem rule_872ae7fb70a9_47 (e : Evidence) :
    inspectCase check_872ae7fb70a9_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_872ae7fb70a9_47.situation = .yes ∧ e.responseScope check_872ae7fb70a9_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_872ae7fb70a9_47.branch e = .yes ∧
    e.record check_872ae7fb70a9_47.branch check_872ae7fb70a9_47.response = .yes :=
  documented_iff check_872ae7fb70a9_47 e
example : tests check_872ae7fb70a9_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《湖南省统计条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93ff5019adcd4fef018e9
原文节选
第二十二条（节选）　省人民政府统计机构发现下级人民政府及其统计机构、有关部门未履行防范和惩治统计造假弄虚作假职责，或者履行职责不到位、存在严重统计违法行为的，可以约谈相关负责人，并责令限期改正；其中约谈设区的市、自治州人民政府负责人的，应当经省人民政府负责人同意。
责令事项及前提核对
-/
def check_e7735d7e2f8d_22 : Rule :=
  ⟨"省人民政府统计机构发现下级人民政府及其统计机构、有关部门未履行防范和惩治统计造假弄虚作假职责，或者履行职责不到位、存在严重统计违法行为的", "可以约谈相关负责人，并责令限期改正", .rectify⟩
theorem rule_e7735d7e2f8d_22 (e : Evidence) :
    inspectCase check_e7735d7e2f8d_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e7735d7e2f8d_22.situation = .yes ∧ e.responseScope check_e7735d7e2f8d_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e7735d7e2f8d_22.branch e = .yes ∧
    e.record check_e7735d7e2f8d_22.branch check_e7735d7e2f8d_22.response = .yes :=
  documented_iff check_e7735d7e2f8d_22 e
example : tests check_e7735d7e2f8d_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《湖南省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817192657b0
原文节选
第三十二条（节选）　县级以上人民政府有关部门及其工作人员不履行本条例规定职责的，由本级人民政府对部门直接负责的主管人员和其他直接责任人员给予批评教育，或者按人事管理权限依法给予行政处分。
处分对象及认定核对
-/
def check_ea90f1dccf19_32 : Rule :=
  ⟨"县级以上人民政府有关部门及其工作人员不履行本条例规定职责的", "由本级人民政府对部门直接负责的主管人员和其他直接责任人员给予批评教育，或者按人事管理权限依法给予行政处分", .discipline⟩
theorem rule_ea90f1dccf19_32 (e : Evidence) :
    inspectCase check_ea90f1dccf19_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ea90f1dccf19_32.situation = .yes ∧ e.responseScope check_ea90f1dccf19_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ea90f1dccf19_32.branch e = .yes ∧
    e.record check_ea90f1dccf19_32.branch check_ea90f1dccf19_32.response = .yes :=
  documented_iff check_ea90f1dccf19_32 e
example : tests check_ea90f1dccf19_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖南省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817192657b0
原文节选
第三十三条（节选）　违反本条例其他规定，法律和其他法规规定处罚的，从其规定。
处理依据转引核对
-/
def check_ea90f1dccf19_33 : Rule :=
  ⟨"违反本条例其他规定，法律和其他法规规定处罚的", "从其规定", .refer⟩
theorem rule_ea90f1dccf19_33 (e : Evidence) :
    inspectCase check_ea90f1dccf19_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ea90f1dccf19_33.situation = .yes ∧ e.responseScope check_ea90f1dccf19_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ea90f1dccf19_33.branch e = .yes ∧
    e.record check_ea90f1dccf19_33.branch check_ea90f1dccf19_33.response = .yes :=
  documented_iff check_ea90f1dccf19_33 e
example : tests check_ea90f1dccf19_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《湖南省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b295d5c43
原文节选
第二十七条（节选）　国家工作人员在血防工作中玩忽职守、滥用职权、徇私舞弊，尚未构成犯罪的，依法给予行政处分。
处分对象及认定核对
-/
def check_1d70a33be870_27 : Rule :=
  ⟨"国家工作人员在血防工作中玩忽职守、滥用职权、徇私舞弊，尚未构成犯罪的", "依法给予行政处分", .discipline⟩
theorem rule_1d70a33be870_27 (e : Evidence) :
    inspectCase check_1d70a33be870_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1d70a33be870_27.situation = .yes ∧ e.responseScope check_1d70a33be870_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1d70a33be870_27.branch e = .yes ∧
    e.record check_1d70a33be870_27.branch check_1d70a33be870_27.response = .yes :=
  documented_iff check_1d70a33be870_27 e
example : tests check_1d70a33be870_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖南省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05732d8527ee9
原文节选
第三十八条（节选）　违反本条例规定的其他行为，有关法律法规规定处罚的，从其规定。
处理依据转引核对
-/
def check_f37370784f9c_38 : Rule :=
  ⟨"违反本条例规定的其他行为，有关法律法规规定处罚的", "从其规定", .refer⟩
theorem rule_f37370784f9c_38 (e : Evidence) :
    inspectCase check_f37370784f9c_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f37370784f9c_38.situation = .yes ∧ e.responseScope check_f37370784f9c_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f37370784f9c_38.branch e = .yes ∧
    e.record check_f37370784f9c_38.branch check_f37370784f9c_38.response = .yes :=
  documented_iff check_f37370784f9c_38 e
example : tests check_f37370784f9c_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
