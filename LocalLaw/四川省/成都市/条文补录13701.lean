import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《成都市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9d137ae2a0e
原文节选
第四十二条（节选）　住房租赁管理相关职能部门及其工作人员滥用职权、玩忽职守、徇私舞弊或者未按照本条例规定履行职责的，依法追究责任。
追责前提及认定核对
-/
def check_5fd4f1b8ea7f_42 : Rule :=
  ⟨"住房租赁管理相关职能部门及其工作人员滥用职权、玩忽职守、徇私舞弊或者未按照本条例规定履行职责的", "依法追究责任", .liability⟩
theorem rule_5fd4f1b8ea7f_42 (e : Evidence) :
    inspectCase check_5fd4f1b8ea7f_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5fd4f1b8ea7f_42.situation = .yes ∧ e.responseScope check_5fd4f1b8ea7f_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5fd4f1b8ea7f_42.branch e = .yes ∧
    e.record check_5fd4f1b8ea7f_42.branch check_5fd4f1b8ea7f_42.response = .yes :=
  documented_iff check_5fd4f1b8ea7f_42 e
example : tests check_5fd4f1b8ea7f_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《成都市公共厕所管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837c94925031e5
原文节选
第三十一条（节选）　违反本条例第十条规定，未经批准擅自占用公厕规划用地的，责令限期改正，并按照城乡规划、土地管理有关法律、法规予以处罚；擅自改变公厕使用性质的，责令限期改正，并按照《四川省城乡环境综合治理条例》予以处罚。
责令事项及前提核对
-/
def check_a88d2e34a41d_31 : Rule :=
  ⟨"违反本条例第十条规定，未经批准擅自占用公厕规划用地的", "责令限期改正，并按照城乡规划、土地管理有关法律、法规予以处罚", .rectify⟩
theorem rule_a88d2e34a41d_31 (e : Evidence) :
    inspectCase check_a88d2e34a41d_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a88d2e34a41d_31.situation = .yes ∧ e.responseScope check_a88d2e34a41d_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a88d2e34a41d_31.branch e = .yes ∧
    e.record check_a88d2e34a41d_31.branch check_a88d2e34a41d_31.response = .yes :=
  documented_iff check_a88d2e34a41d_31 e
example : tests check_a88d2e34a41d_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《成都市公共厕所管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837c94925031e5
原文节选
第三十四条（节选）　市和区（市）县人民政府有关部门及其工作人员违反本条例，在公厕管理中滥用职权、玩忽职守、徇私舞弊的，依法责令改正，通报批评，对直接负责的主管人员和其他直接责任人员给予处理。
责令事项及前提核对
-/
def check_a88d2e34a41d_34 : Rule :=
  ⟨"市和区（市）县人民政府有关部门及其工作人员违反本条例，在公厕管理中滥用职权、玩忽职守、徇私舞弊的", "依法责令改正，通报批评，对直接负责的主管人员和其他直接责任人员给予处理", .rectify⟩
theorem rule_a88d2e34a41d_34 (e : Evidence) :
    inspectCase check_a88d2e34a41d_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a88d2e34a41d_34.situation = .yes ∧ e.responseScope check_a88d2e34a41d_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a88d2e34a41d_34.branch e = .yes ∧
    e.record check_a88d2e34a41d_34.branch check_a88d2e34a41d_34.response = .yes :=
  documented_iff check_a88d2e34a41d_34 e
example : tests check_a88d2e34a41d_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《成都市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282061c861fa
原文节选
第三十二条（节选）　对公园树木、草坪、设施造成损坏的，应赔偿。
赔偿和致损归属核对
-/
def check_150ddaea0c1c_32 : Rule :=
  ⟨"对公园树木、草坪、设施造成损坏的", "应赔偿", .compensate⟩
theorem rule_150ddaea0c1c_32 (e : Evidence) :
    inspectCase check_150ddaea0c1c_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_150ddaea0c1c_32.situation = .yes ∧ e.responseScope check_150ddaea0c1c_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_150ddaea0c1c_32.branch e = .yes ∧
    e.record check_150ddaea0c1c_32.branch check_150ddaea0c1c_32.response = .yes :=
  documented_iff check_150ddaea0c1c_32 e
example : tests check_150ddaea0c1c_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《成都市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282061c861fa
原文节选
第三十七条（节选）　擅自改变公园用地性质的，责令改正。
责令事项及前提核对
-/
def check_150ddaea0c1c_37 : Rule :=
  ⟨"擅自改变公园用地性质的", "责令改正", .rectify⟩
theorem rule_150ddaea0c1c_37 (e : Evidence) :
    inspectCase check_150ddaea0c1c_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_150ddaea0c1c_37.situation = .yes ∧ e.responseScope check_150ddaea0c1c_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_150ddaea0c1c_37.branch e = .yes ∧
    e.record check_150ddaea0c1c_37.branch check_150ddaea0c1c_37.response = .yes :=
  documented_iff check_150ddaea0c1c_37 e
example : tests check_150ddaea0c1c_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《成都市兴隆湖区域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1393140b91bbd
原文节选
第二十九条（节选）　违反本条例第二十三条第一款第一项、第二项、第四项规定的，由生态环境主管部门按照《中华人民共和国生态环境法典》有关规定处罚。
处罚条件及认定核对
-/
def check_4c9598dcd48e_29 : Rule :=
  ⟨"违反本条例第二十三条第一款第一项、第二项、第四项规定的", "由生态环境主管部门按照《中华人民共和国生态环境法典》有关规定处罚", .impose⟩
theorem rule_4c9598dcd48e_29 (e : Evidence) :
    inspectCase check_4c9598dcd48e_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4c9598dcd48e_29.situation = .yes ∧ e.responseScope check_4c9598dcd48e_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4c9598dcd48e_29.branch e = .yes ∧
    e.record check_4c9598dcd48e_29.branch check_4c9598dcd48e_29.response = .yes :=
  documented_iff check_4c9598dcd48e_29 e
example : tests check_4c9598dcd48e_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《成都市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9cb6e4c29bd
原文节选
第四十六条（节选）　养犬管理相关职能部门及其工作人员滥用职权、玩忽职守、徇私舞弊或者未按照本条例规定履行职责的，依法追究责任。
追责前提及认定核对
-/
def check_ee8c05b55d4d_46 : Rule :=
  ⟨"养犬管理相关职能部门及其工作人员滥用职权、玩忽职守、徇私舞弊或者未按照本条例规定履行职责的", "依法追究责任", .liability⟩
theorem rule_ee8c05b55d4d_46 (e : Evidence) :
    inspectCase check_ee8c05b55d4d_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ee8c05b55d4d_46.situation = .yes ∧ e.responseScope check_ee8c05b55d4d_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ee8c05b55d4d_46.branch e = .yes ∧
    e.record check_ee8c05b55d4d_46.branch check_ee8c05b55d4d_46.response = .yes :=
  documented_iff check_ee8c05b55d4d_46 e
example : tests check_ee8c05b55d4d_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《成都市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf2ab9cd40ae
原文节选
第四十七条（节选）　违反本条例规定，未经批准或者未按照批准的要求，在历史建筑、历史文化街区的保护范围内进行施工、建设的，由有关部门按照《中华人民共和国城乡规划法》、国务院《历史文化名城名镇名村保护条例》等规定予以处罚。
处罚条件及认定核对
-/
def check_25e98c4a04dc_47 : Rule :=
  ⟨"违反本条例规定，未经批准或者未按照批准的要求，在历史建筑、历史文化街区的保护范围内进行施工、建设的", "由有关部门按照《中华人民共和国城乡规划法》、国务院《历史文化名城名镇名村保护条例》等规定予以处罚", .impose⟩
theorem rule_25e98c4a04dc_47 (e : Evidence) :
    inspectCase check_25e98c4a04dc_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_25e98c4a04dc_47.situation = .yes ∧ e.responseScope check_25e98c4a04dc_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_25e98c4a04dc_47.branch e = .yes ∧
    e.record check_25e98c4a04dc_47.branch check_25e98c4a04dc_47.response = .yes :=
  documented_iff check_25e98c4a04dc_47 e
example : tests check_25e98c4a04dc_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《成都市古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9851065064
原文节选
第三十三条（节选）　违反本规定第二十三条、第二十四条、第二十六条、第二十七条或者第二十九条规定的，由古树名木主管部门按照《四川省古树名木保护条例》的相关规定处罚。
处罚条件及认定核对
-/
def check_986f4c53a5f9_33 : Rule :=
  ⟨"违反本规定第二十三条、第二十四条、第二十六条、第二十七条或者第二十九条规定的", "由古树名木主管部门按照《四川省古树名木保护条例》的相关规定处罚", .impose⟩
theorem rule_986f4c53a5f9_33 (e : Evidence) :
    inspectCase check_986f4c53a5f9_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_986f4c53a5f9_33.situation = .yes ∧ e.responseScope check_986f4c53a5f9_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_986f4c53a5f9_33.branch e = .yes ∧
    e.record check_986f4c53a5f9_33.branch check_986f4c53a5f9_33.response = .yes :=
  documented_iff check_986f4c53a5f9_33 e
example : tests check_986f4c53a5f9_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《成都市古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9851065064
原文节选
第三十五条（节选）　古树名木主管部门及有关部门工作人员玩忽职守、滥用职权、徇私舞弊的，依法给予政务处分。
处分对象及认定核对
-/
def check_986f4c53a5f9_35 : Rule :=
  ⟨"古树名木主管部门及有关部门工作人员玩忽职守、滥用职权、徇私舞弊的", "依法给予政务处分", .discipline⟩
theorem rule_986f4c53a5f9_35 (e : Evidence) :
    inspectCase check_986f4c53a5f9_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_986f4c53a5f9_35.situation = .yes ∧ e.responseScope check_986f4c53a5f9_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_986f4c53a5f9_35.branch e = .yes ∧
    e.record check_986f4c53a5f9_35.branch check_986f4c53a5f9_35.response = .yes :=
  documented_iff check_986f4c53a5f9_35 e
example : tests check_986f4c53a5f9_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《成都市城市照明管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a267315332e5d
原文节选
第三十条（节选）　市和区（市）县人民政府有关部门及其工作人员违反本条例，在城市照明管理工作中未依法履行职责的，依法责令改正，对直接负责的主管人员和其他直接责任人员依法给予处理。
责令事项及前提核对
-/
def check_3c7f56a488ab_30 : Rule :=
  ⟨"市和区（市）县人民政府有关部门及其工作人员违反本条例，在城市照明管理工作中未依法履行职责的", "依法责令改正，对直接负责的主管人员和其他直接责任人员依法给予处理", .rectify⟩
theorem rule_3c7f56a488ab_30 (e : Evidence) :
    inspectCase check_3c7f56a488ab_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3c7f56a488ab_30.situation = .yes ∧ e.responseScope check_3c7f56a488ab_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3c7f56a488ab_30.branch e = .yes ∧
    e.record check_3c7f56a488ab_30.branch check_3c7f56a488ab_30.response = .yes :=
  documented_iff check_3c7f56a488ab_30 e
example : tests check_3c7f56a488ab_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《成都市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8f1456a9c
原文节选
第七十一条（节选）　行政管理部门的工作人员玩忽职守、滥用职权、徇私舞弊的，由其所在单位或者上级主管部门依法追究行政责任。
追责前提及认定核对
-/
def check_41d7b33bcc53_71 : Rule :=
  ⟨"行政管理部门的工作人员玩忽职守、滥用职权、徇私舞弊的", "由其所在单位或者上级主管部门依法追究行政责任", .liability⟩
theorem rule_41d7b33bcc53_71 (e : Evidence) :
    inspectCase check_41d7b33bcc53_71 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_41d7b33bcc53_71.situation = .yes ∧ e.responseScope check_41d7b33bcc53_71.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_41d7b33bcc53_71.branch e = .yes ∧
    e.record check_41d7b33bcc53_71.branch check_41d7b33bcc53_71.response = .yes :=
  documented_iff check_41d7b33bcc53_71 e
example : tests check_41d7b33bcc53_71 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《成都市大遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b3a4ecc3f3c
原文节选
第二十七条（节选）　有关行政机关及其工作人员在大遗址保护管理工作中未依法履行职责的，依法责令改正，通报批评，对直接负责的主管人员和其他直接责任人员依法给予处理。
责令事项及前提核对
-/
def check_0dc2fec6ae05_27 : Rule :=
  ⟨"有关行政机关及其工作人员在大遗址保护管理工作中未依法履行职责的", "依法责令改正，通报批评，对直接负责的主管人员和其他直接责任人员依法给予处理", .rectify⟩
theorem rule_0dc2fec6ae05_27 (e : Evidence) :
    inspectCase check_0dc2fec6ae05_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0dc2fec6ae05_27.situation = .yes ∧ e.responseScope check_0dc2fec6ae05_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0dc2fec6ae05_27.branch e = .yes ∧
    e.record check_0dc2fec6ae05_27.branch check_0dc2fec6ae05_27.response = .yes :=
  documented_iff check_0dc2fec6ae05_27 e
example : tests check_0dc2fec6ae05_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《成都市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821d39d63a8
原文节选
第四十条（节选）　违反本条例第二十七条第二款、第三款规定的，由人社行政管理部门依照有关法律、法规的规定予以处罚。
处罚条件及认定核对
-/
def check_02a158a1f9fd_40 : Rule :=
  ⟨"违反本条例第二十七条第二款、第三款规定的", "由人社行政管理部门依照有关法律、法规的规定予以处罚", .impose⟩
theorem rule_02a158a1f9fd_40 (e : Evidence) :
    inspectCase check_02a158a1f9fd_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_02a158a1f9fd_40.situation = .yes ∧ e.responseScope check_02a158a1f9fd_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_02a158a1f9fd_40.branch e = .yes ∧
    e.record check_02a158a1f9fd_40.branch check_02a158a1f9fd_40.response = .yes :=
  documented_iff check_02a158a1f9fd_40 e
example : tests check_02a158a1f9fd_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《成都市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf217c693efe
原文节选
第五十八条（节选）　违反本条例第十八条第一款，第二十三条第二款，第二十四条第二款，第二十八条，第二十九条第二款、第三款，第三十条，或者第三十八条第一款、第三款规定的，责令改正或者清理；拒不改正或者清理的，处二百元罚款。
责令事项及前提核对
-/
def check_20990d653258_58 : Rule :=
  ⟨"违反本条例第十八条第一款，第二十三条第二款，第二十四条第二款，第二十八条，第二十九条第二款、第三款，第三十条，或者第三十八条第一款、第三款规定的", "责令改正或者清理", .rectify⟩
theorem rule_20990d653258_58 (e : Evidence) :
    inspectCase check_20990d653258_58 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_20990d653258_58.situation = .yes ∧ e.responseScope check_20990d653258_58.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_20990d653258_58.branch e = .yes ∧
    e.record check_20990d653258_58.branch check_20990d653258_58.response = .yes :=
  documented_iff check_20990d653258_58 e
example : tests check_20990d653258_58 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《成都市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01904330a1007884
原文节选
第四十二条（节选）　数据处理者违反本条例规定处理个人信息数据的，依照个人信息保护有关法律、法规规定予以处罚。
处理依据转引核对
-/
def check_d102e837a934_42 : Rule :=
  ⟨"数据处理者违反本条例规定处理个人信息数据的", "依照个人信息保护有关法律、法规规定予以处罚", .refer⟩
theorem rule_d102e837a934_42 (e : Evidence) :
    inspectCase check_d102e837a934_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d102e837a934_42.situation = .yes ∧ e.responseScope check_d102e837a934_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d102e837a934_42.branch e = .yes ∧
    e.record check_d102e837a934_42.branch check_d102e837a934_42.response = .yes :=
  documented_iff check_d102e837a934_42 e
example : tests check_d102e837a934_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《成都市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf92423e06fc
原文节选
第四十九条（节选）　市和区（市）县人民政府有关部门及其工作人员违反本条例，在机动车停车场管理中未依法履行职责的，依法责令改正，通报批评，对直接负责的主管人员和其他直接责任人员依法给予处理。
责令事项及前提核对
-/
def check_7ec8d810156a_49 : Rule :=
  ⟨"市和区（市）县人民政府有关部门及其工作人员违反本条例，在机动车停车场管理中未依法履行职责的", "依法责令改正，通报批评，对直接负责的主管人员和其他直接责任人员依法给予处理", .rectify⟩
theorem rule_7ec8d810156a_49 (e : Evidence) :
    inspectCase check_7ec8d810156a_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7ec8d810156a_49.situation = .yes ∧ e.responseScope check_7ec8d810156a_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7ec8d810156a_49.branch e = .yes ∧
    e.record check_7ec8d810156a_49.branch check_7ec8d810156a_49.response = .yes :=
  documented_iff check_7ec8d810156a_49 e
example : tests check_7ec8d810156a_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《成都市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042142c2e0a86
原文节选
第三十二条（节选）　违反本条例第十八条第二款规定，各类水利水电工程未按最小下泄流量标准下泄流量的，由市或者区（市）县水行政主管部门责令其限期改正；逾期仍不改正造成轻微危害的，处一万元罚款；造成较大危害的，处三万元罚款；造成严重危害的，处五万元罚款，并承担由此造成的经济损失、恢复河流下泄流量。
责令事项及前提核对
-/
def check_a0564e1806c3_32 : Rule :=
  ⟨"违反本条例第十八条第二款规定，各类水利水电工程未按最小下泄流量标准下泄流量的", "由市或者区（市）县水行政主管部门责令其限期改正", .rectify⟩
theorem rule_a0564e1806c3_32 (e : Evidence) :
    inspectCase check_a0564e1806c3_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a0564e1806c3_32.situation = .yes ∧ e.responseScope check_a0564e1806c3_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a0564e1806c3_32.branch e = .yes ∧
    e.record check_a0564e1806c3_32.branch check_a0564e1806c3_32.response = .yes :=
  documented_iff check_a0564e1806c3_32 e
example : tests check_a0564e1806c3_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《成都市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153091a54334d
原文节选
第四十二条（节选）　国家机关及其工作人员违反本条例规定，滥用职权、玩忽职守、徇私舞弊的，依法追究责任。
追责前提及认定核对
-/
def check_1fe73089caaf_42 : Rule :=
  ⟨"国家机关及其工作人员违反本条例规定，滥用职权、玩忽职守、徇私舞弊的", "依法追究责任", .liability⟩
theorem rule_1fe73089caaf_42 (e : Evidence) :
    inspectCase check_1fe73089caaf_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1fe73089caaf_42.situation = .yes ∧ e.responseScope check_1fe73089caaf_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1fe73089caaf_42.branch e = .yes ∧
    e.record check_1fe73089caaf_42.branch check_1fe73089caaf_42.response = .yes :=
  documented_iff check_1fe73089caaf_42 e
example : tests check_1fe73089caaf_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《成都市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570fd8d04d62
原文节选
第七十三条（节选）　城市管理部门、其他相关部门及其工作人员滥用职权、玩忽职守、徇私舞弊的，依法给予政务处分。
处分对象及认定核对
-/
def check_2a90d6335968_73 : Rule :=
  ⟨"城市管理部门、其他相关部门及其工作人员滥用职权、玩忽职守、徇私舞弊的", "依法给予政务处分", .discipline⟩
theorem rule_2a90d6335968_73 (e : Evidence) :
    inspectCase check_2a90d6335968_73 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2a90d6335968_73.situation = .yes ∧ e.responseScope check_2a90d6335968_73.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2a90d6335968_73.branch e = .yes ∧
    e.record check_2a90d6335968_73.branch check_2a90d6335968_73.response = .yes :=
  documented_iff check_2a90d6335968_73 e
example : tests check_2a90d6335968_73 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《成都市绿色建筑促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b3d4ff73fb7
原文节选
第五十六条（节选）　有关行政机关、监督机构及其工作人员违反本条例，在绿色建筑监督管理工作中未依法履行职责的，依法责令改正，通报批评，对直接负责的主管人员和其他直接责任人员依法给予处理。
责令事项及前提核对
-/
def check_f0914e60044f_56 : Rule :=
  ⟨"有关行政机关、监督机构及其工作人员违反本条例，在绿色建筑监督管理工作中未依法履行职责的", "依法责令改正，通报批评，对直接负责的主管人员和其他直接责任人员依法给予处理", .rectify⟩
theorem rule_f0914e60044f_56 (e : Evidence) :
    inspectCase check_f0914e60044f_56 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f0914e60044f_56.situation = .yes ∧ e.responseScope check_f0914e60044f_56.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f0914e60044f_56.branch e = .yes ∧
    e.record check_f0914e60044f_56.branch check_f0914e60044f_56.response = .yes :=
  documented_iff check_f0914e60044f_56 e
example : tests check_f0914e60044f_56 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《成都市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288457213c7f
原文节选
第三十一条（节选）　行政执法机关违反本条例规定的，由市或者区（市）县人民政府通报批评，责令限期改正，并可对其主要负责人给予行政处分。
责令事项及前提核对
-/
def check_007131cf00a5_31 : Rule :=
  ⟨"行政执法机关违反本条例规定的", "由市或者区（市）县人民政府通报批评，责令限期改正，并可对其主要负责人给予行政处分", .rectify⟩
theorem rule_007131cf00a5_31 (e : Evidence) :
    inspectCase check_007131cf00a5_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_007131cf00a5_31.situation = .yes ∧ e.responseScope check_007131cf00a5_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_007131cf00a5_31.branch e = .yes ∧
    e.record check_007131cf00a5_31.branch check_007131cf00a5_31.response = .yes :=
  documented_iff check_007131cf00a5_31 e
example : tests check_007131cf00a5_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
