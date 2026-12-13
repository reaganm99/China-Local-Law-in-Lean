import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《贵州省专利条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300efff5468db
原文节选
第四十八条（节选）　违反本条例第三十七条、第三十八条和第四十二条规定，给国家造成经济损失的，由有关部门依法追究责任人员责任。
追责前提及认定核对
-/
def check_51601a62dbff_48 : Rule :=
  ⟨"违反本条例第三十七条、第三十八条和第四十二条规定，给国家造成经济损失的", "由有关部门依法追究责任人员责任", .liability⟩
theorem rule_51601a62dbff_48 (e : Evidence) :
    inspectCase check_51601a62dbff_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_51601a62dbff_48.situation = .yes ∧ e.responseScope check_51601a62dbff_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_51601a62dbff_48.branch e = .yes ∧
    e.record check_51601a62dbff_48.branch check_51601a62dbff_48.response = .yes :=
  documented_iff check_51601a62dbff_48 e
example : tests check_51601a62dbff_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省专利条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300efff5468db
原文节选
第四十九条（节选）　国家机关工作人员在专利工作中玩忽职守、滥用职权、徇私舞弊，尚不构成犯罪的，依法给予行政处分。
处分对象及认定核对
-/
def check_51601a62dbff_49 : Rule :=
  ⟨"国家机关工作人员在专利工作中玩忽职守、滥用职权、徇私舞弊，尚不构成犯罪的", "依法给予行政处分", .discipline⟩
theorem rule_51601a62dbff_49 (e : Evidence) :
    inspectCase check_51601a62dbff_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_51601a62dbff_49.situation = .yes ∧ e.responseScope check_51601a62dbff_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_51601a62dbff_49.branch e = .yes ∧
    e.record check_51601a62dbff_49.branch check_51601a62dbff_49.response = .yes :=
  documented_iff check_51601a62dbff_49 e
example : tests check_51601a62dbff_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5573c062d
原文节选
第二十三条（节选）　县级以上人民政府绿化委员会办公室工作人员或者其他有关部门工作人员，在义务植树的组织、管理和检查验收中滥用职权、玩忽职守、徇私舞弊，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予行政处分。
处分对象及认定核对
-/
def check_2893ef6bba5b_23 : Rule :=
  ⟨"县级以上人民政府绿化委员会办公室工作人员或者其他有关部门工作人员，在义务植树的组织、管理和检查验收中滥用职权、玩忽职守、徇私舞弊，尚不构成犯罪的", "对直接负责的主管人员和其他直接责任人员依法给予行政处分", .discipline⟩
theorem rule_2893ef6bba5b_23 (e : Evidence) :
    inspectCase check_2893ef6bba5b_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2893ef6bba5b_23.situation = .yes ∧ e.responseScope check_2893ef6bba5b_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2893ef6bba5b_23.branch e = .yes ∧
    e.record check_2893ef6bba5b_23.branch check_2893ef6bba5b_23.response = .yes :=
  documented_iff check_2893ef6bba5b_23 e
example : tests check_2893ef6bba5b_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省交通建设工程质量安全监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1166455e116b
原文节选
第六十条（节选）　建设单位违反本条例规定，对未经验收或者验收不合格的工程开放交通试运营的，责令限期改正；逾期不改正的，处以工程合同价款百分之二以上百分之四以下罚款。
责令事项及前提核对
-/
def check_847767d81c15_60 : Rule :=
  ⟨"建设单位违反本条例规定，对未经验收或者验收不合格的工程开放交通试运营的", "责令限期改正", .rectify⟩
theorem rule_847767d81c15_60 (e : Evidence) :
    inspectCase check_847767d81c15_60 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_847767d81c15_60.situation = .yes ∧ e.responseScope check_847767d81c15_60.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_847767d81c15_60.branch e = .yes ∧
    e.record check_847767d81c15_60.branch check_847767d81c15_60.response = .yes :=
  documented_iff check_847767d81c15_60 e
example : tests check_847767d81c15_60 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《贵州省交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bf036a27144c
原文节选
第二十六条（节选）　交通运输主管部门及其综合行政执法机构和执法人员未按照本条例规定履行工作职责，或者有其他滥用职权、玩忽职守、徇私舞弊行为，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象及认定核对
-/
def check_b9bc408a4d77_26 : Rule :=
  ⟨"交通运输主管部门及其综合行政执法机构和执法人员未按照本条例规定履行工作职责，或者有其他滥用职权、玩忽职守、徇私舞弊行为，尚不构成犯罪的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_b9bc408a4d77_26 (e : Evidence) :
    inspectCase check_b9bc408a4d77_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b9bc408a4d77_26.situation = .yes ∧ e.responseScope check_b9bc408a4d77_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b9bc408a4d77_26.branch e = .yes ∧
    e.record check_b9bc408a4d77_26.branch check_b9bc408a4d77_26.response = .yes :=
  documented_iff check_b9bc408a4d77_26 e
example : tests check_b9bc408a4d77_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d316f1cce
原文节选
第二十三条（节选）　生产者、销售者违反本条例第三条第三项规定的，责令改正，没收违法所得，没收违法生产、销售的产品，并处违法生产、销售产品货值金额等值以下的罚款。
责令事项及前提核对
-/
def check_aa7ebbb6ff91_23 : Rule :=
  ⟨"生产者、销售者违反本条例第三条第三项规定的", "责令改正，没收违法所得，没收违法生产、销售的产品，并处违法生产、销售产品货值金额等值以下的罚款", .rectify⟩
theorem rule_aa7ebbb6ff91_23 (e : Evidence) :
    inspectCase check_aa7ebbb6ff91_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_aa7ebbb6ff91_23.situation = .yes ∧ e.responseScope check_aa7ebbb6ff91_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_aa7ebbb6ff91_23.branch e = .yes ∧
    e.record check_aa7ebbb6ff91_23.branch check_aa7ebbb6ff91_23.response = .yes :=
  documented_iff check_aa7ebbb6ff91_23 e
example : tests check_aa7ebbb6ff91_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《贵州省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300d018134719
原文节选
第三十六条（节选）　违反本条例规定，侵害求职者或者用人单位合法权益，造成财产损失或者其他损害的，依法承担法律责任。
追责前提及认定核对
-/
def check_2b19ec6605ac_36 : Rule :=
  ⟨"违反本条例规定，侵害求职者或者用人单位合法权益，造成财产损失或者其他损害的", "依法承担法律责任", .liability⟩
theorem rule_2b19ec6605ac_36 (e : Evidence) :
    inspectCase check_2b19ec6605ac_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2b19ec6605ac_36.situation = .yes ∧ e.responseScope check_2b19ec6605ac_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2b19ec6605ac_36.branch e = .yes ∧
    e.record check_2b19ec6605ac_36.branch check_2b19ec6605ac_36.response = .yes :=
  documented_iff check_2b19ec6605ac_36 e
example : tests check_2b19ec6605ac_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300d018134719
原文节选
第三十七条（节选）　县级以上人民政府人力资源社会保障行政部门和其他国家机关工作人员违反本条例规定，在人力资源市场管理中玩忽职守、滥用职权、徇私舞弊，尚不构成犯罪的，依法给予行政处分。
处分对象及认定核对
-/
def check_2b19ec6605ac_37 : Rule :=
  ⟨"县级以上人民政府人力资源社会保障行政部门和其他国家机关工作人员违反本条例规定，在人力资源市场管理中玩忽职守、滥用职权、徇私舞弊，尚不构成犯罪的", "依法给予行政处分", .discipline⟩
theorem rule_2b19ec6605ac_37 (e : Evidence) :
    inspectCase check_2b19ec6605ac_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2b19ec6605ac_37.situation = .yes ∧ e.responseScope check_2b19ec6605ac_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2b19ec6605ac_37.branch e = .yes ∧
    e.record check_2b19ec6605ac_37.branch check_2b19ec6605ac_37.response = .yes :=
  documented_iff check_2b19ec6605ac_37 e
example : tests check_2b19ec6605ac_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280aa1814be0
原文节选
第四十二条（节选）　县级以上人民政府人力资源和社会保障行政部门及其工作人员在履行职责中，玩忽职守、滥用职权、徇私舞弊、索贿受贿，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象及认定核对
-/
def check_4b1ba96c0783_42 : Rule :=
  ⟨"县级以上人民政府人力资源和社会保障行政部门及其工作人员在履行职责中，玩忽职守、滥用职权、徇私舞弊、索贿受贿，尚不构成犯罪的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_4b1ba96c0783_42 (e : Evidence) :
    inspectCase check_4b1ba96c0783_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4b1ba96c0783_42.situation = .yes ∧ e.responseScope check_4b1ba96c0783_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4b1ba96c0783_42.branch e = .yes ∧
    e.record check_4b1ba96c0783_42.branch check_4b1ba96c0783_42.response = .yes :=
  documented_iff check_4b1ba96c0783_42 e
example : tests check_4b1ba96c0783_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280aa1814be0
原文节选
第四十三条（节选）　工会工作人员不依法履行职责或者损害职工权益，尚不构成犯罪的，由同级工会或者上级工会给予批评教育，责令改正或者给予处分；造成损失的，应当依法承担赔偿责任。
责令事项及前提核对
-/
def check_4b1ba96c0783_43 : Rule :=
  ⟨"工会工作人员不依法履行职责或者损害职工权益，尚不构成犯罪的", "由同级工会或者上级工会给予批评教育，责令改正或者给予处分", .rectify⟩
theorem rule_4b1ba96c0783_43 (e : Evidence) :
    inspectCase check_4b1ba96c0783_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4b1ba96c0783_43.situation = .yes ∧ e.responseScope check_4b1ba96c0783_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4b1ba96c0783_43.branch e = .yes ∧
    e.record check_4b1ba96c0783_43.branch check_4b1ba96c0783_43.response = .yes :=
  documented_iff check_4b1ba96c0783_43 e
example : tests check_4b1ba96c0783_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《贵州省优秀民族文化传承发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b695f6f65a04
原文节选
第四十七条（节选）　国家机关及其工作人员在优秀民族文化传承发展促进工作中有玩忽职守、滥用职权、徇私舞弊等行为，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象及认定核对
-/
def check_e4d9db9a20ae_47 : Rule :=
  ⟨"国家机关及其工作人员在优秀民族文化传承发展促进工作中有玩忽职守、滥用职权、徇私舞弊等行为，尚不构成犯罪的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_e4d9db9a20ae_47 (e : Evidence) :
    inspectCase check_e4d9db9a20ae_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e4d9db9a20ae_47.situation = .yes ∧ e.responseScope check_e4d9db9a20ae_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e4d9db9a20ae_47.branch e = .yes ∧
    e.record check_e4d9db9a20ae_47.branch check_e4d9db9a20ae_47.response = .yes :=
  documented_iff check_e4d9db9a20ae_47 e
example : tests check_e4d9db9a20ae_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省传统村落保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aef128c5fb6
原文节选
第四十九条（节选）　国家机关及其工作人员在传统村落保护和发展工作中玩忽职守、滥用职权、徇私舞弊，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象及认定核对
-/
def check_bc7c48a1e45f_49 : Rule :=
  ⟨"国家机关及其工作人员在传统村落保护和发展工作中玩忽职守、滥用职权、徇私舞弊，尚不构成犯罪的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_bc7c48a1e45f_49 (e : Evidence) :
    inspectCase check_bc7c48a1e45f_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bc7c48a1e45f_49.situation = .yes ∧ e.responseScope check_bc7c48a1e45f_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bc7c48a1e45f_49.branch e = .yes ∧
    e.record check_bc7c48a1e45f_49.branch check_bc7c48a1e45f_49.response = .yes :=
  documented_iff check_bc7c48a1e45f_49 e
example : tests check_bc7c48a1e45f_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省体育条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7bed27a02b2
原文节选
第六十条（节选）　国家机关及其工作人员违反本条例规定，未依法履行相关管理职责或者滥用职权、玩忽职守、徇私舞弊，尚不构成犯罪的，对负有责任的领导人员和直接责任人员依法给予处分。
处分对象及认定核对
-/
def check_c455b91e5b79_60 : Rule :=
  ⟨"国家机关及其工作人员违反本条例规定，未依法履行相关管理职责或者滥用职权、玩忽职守、徇私舞弊，尚不构成犯罪的", "对负有责任的领导人员和直接责任人员依法给予处分", .discipline⟩
theorem rule_c455b91e5b79_60 (e : Evidence) :
    inspectCase check_c455b91e5b79_60 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c455b91e5b79_60.situation = .yes ∧ e.responseScope check_c455b91e5b79_60.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c455b91e5b79_60.branch e = .yes ∧
    e.record check_c455b91e5b79_60.branch check_c455b91e5b79_60.response = .yes :=
  documented_iff check_c455b91e5b79_60 e
example : tests check_c455b91e5b79_60 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4715c054a
原文节选
第三十七条（节选）　国家机关及其工作人员在履行职责中，玩忽职守、滥用职权、徇私舞弊、索贿受贿，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予行政处分。
处分对象及认定核对
-/
def check_35fdb7b54d77_37 : Rule :=
  ⟨"国家机关及其工作人员在履行职责中，玩忽职守、滥用职权、徇私舞弊、索贿受贿，尚不构成犯罪的", "对直接负责的主管人员和其他直接责任人员依法给予行政处分", .discipline⟩
theorem rule_35fdb7b54d77_37 (e : Evidence) :
    inspectCase check_35fdb7b54d77_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_35fdb7b54d77_37.situation = .yes ∧ e.responseScope check_35fdb7b54d77_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_35fdb7b54d77_37.branch e = .yes ∧
    e.record check_35fdb7b54d77_37.branch check_35fdb7b54d77_37.response = .yes :=
  documented_iff check_35fdb7b54d77_37 e
example : tests check_35fdb7b54d77_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b325c25675a6
原文节选
第五十一条（节选）　政府有关部门及其工作人员在科技成果转化中滥用职权、玩忽职守、徇私舞弊或者挪用、截留科技成果转化资金，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象及认定核对
-/
def check_cbe903034ad2_51 : Rule :=
  ⟨"政府有关部门及其工作人员在科技成果转化中滥用职权、玩忽职守、徇私舞弊或者挪用、截留科技成果转化资金，尚不构成犯罪的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_cbe903034ad2_51 (e : Evidence) :
    inspectCase check_cbe903034ad2_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cbe903034ad2_51.situation = .yes ∧ e.responseScope check_cbe903034ad2_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cbe903034ad2_51.branch e = .yes ∧
    e.record check_cbe903034ad2_51.branch check_cbe903034ad2_51.response = .yes :=
  documented_iff check_cbe903034ad2_51 e
example : tests check_cbe903034ad2_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省信息化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf23b98e3f2a
原文节选
第四十一条（节选）　违反本条例第十九条第一款规定，未取得相应资质擅自承揽或者冒用其他取得资质单位名义承揽信息化工程，或者超越本单位资质等级承揽信息化工程的，责令限期改正，处以5000元以上5万元以下罚款。
责令事项及前提核对
-/
def check_ad01ba2e01b0_41 : Rule :=
  ⟨"违反本条例第十九条第一款规定，未取得相应资质擅自承揽或者冒用其他取得资质单位名义承揽信息化工程，或者超越本单位资质等级承揽信息化工程的", "责令限期改正，处以5000元以上5万元以下罚款", .rectify⟩
theorem rule_ad01ba2e01b0_41 (e : Evidence) :
    inspectCase check_ad01ba2e01b0_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ad01ba2e01b0_41.situation = .yes ∧ e.responseScope check_ad01ba2e01b0_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ad01ba2e01b0_41.branch e = .yes ∧
    e.record check_ad01ba2e01b0_41.branch check_ad01ba2e01b0_41.response = .yes :=
  documented_iff check_ad01ba2e01b0_41 e
example : tests check_ad01ba2e01b0_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《贵州省信息化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf23b98e3f2a
原文节选
第四十五条（节选）　县级以上人民政府信息化行政主管部门以及其他有关部门的国家工作人员在信息化工作中徇私舞弊、滥用职权、玩忽职守，尚不构成犯罪的，由有关部门依法给予处分。
处分对象及认定核对
-/
def check_ad01ba2e01b0_45 : Rule :=
  ⟨"县级以上人民政府信息化行政主管部门以及其他有关部门的国家工作人员在信息化工作中徇私舞弊、滥用职权、玩忽职守，尚不构成犯罪的", "由有关部门依法给予处分", .discipline⟩
theorem rule_ad01ba2e01b0_45 (e : Evidence) :
    inspectCase check_ad01ba2e01b0_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ad01ba2e01b0_45.situation = .yes ∧ e.responseScope check_ad01ba2e01b0_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ad01ba2e01b0_45.branch e = .yes ∧
    e.record check_ad01ba2e01b0_45.branch check_ad01ba2e01b0_45.response = .yes :=
  documented_iff check_ad01ba2e01b0_45 e
example : tests check_ad01ba2e01b0_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1168d41d1c8a
原文节选
第六十二条（节选）　违反本条例规定的其他行为，按照有关法律、法规的规定处罚。
处理依据转引核对
-/
def check_fe13ece2359a_62 : Rule :=
  ⟨"违反本条例规定的其他行为", "按照有关法律、法规的规定处罚", .refer⟩
theorem rule_fe13ece2359a_62 (e : Evidence) :
    inspectCase check_fe13ece2359a_62 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fe13ece2359a_62.situation = .yes ∧ e.responseScope check_fe13ece2359a_62.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fe13ece2359a_62.branch e = .yes ∧
    e.record check_fe13ece2359a_62.branch check_fe13ece2359a_62.response = .yes :=
  documented_iff check_fe13ece2359a_62 e
example : tests check_fe13ece2359a_62 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《贵州省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee2c889f2d75
原文节选
第八十三条（节选）　侵占、损害或者擅自拆除养老服务设施的，依法予以处罚。
处罚条件及认定核对
-/
def check_452161a4cf5b_83 : Rule :=
  ⟨"侵占、损害或者擅自拆除养老服务设施的", "依法予以处罚", .impose⟩
theorem rule_452161a4cf5b_83 (e : Evidence) :
    inspectCase check_452161a4cf5b_83 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_452161a4cf5b_83.situation = .yes ∧ e.responseScope check_452161a4cf5b_83.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_452161a4cf5b_83.branch e = .yes ∧
    e.record check_452161a4cf5b_83.branch check_452161a4cf5b_83.response = .yes :=
  documented_iff check_452161a4cf5b_83 e
example : tests check_452161a4cf5b_83 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省华侨捐赠公益事业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c36226043e
原文节选
第二十一条（节选）　挪用、侵占、贪污或者损毁捐赠财产，尚不构成犯罪的，由县级以上人民政府有关部门责令退还或者依法予以赔偿；对直接责任人员，依照有关规定处理。
责令事项及前提核对
-/
def check_003ff34e21d9_21 : Rule :=
  ⟨"挪用、侵占、贪污或者损毁捐赠财产，尚不构成犯罪的", "由县级以上人民政府有关部门责令退还或者依法予以赔偿", .rectify⟩
theorem rule_003ff34e21d9_21 (e : Evidence) :
    inspectCase check_003ff34e21d9_21 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_003ff34e21d9_21.situation = .yes ∧ e.responseScope check_003ff34e21d9_21.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_003ff34e21d9_21.branch e = .yes ∧
    e.record check_003ff34e21d9_21.branch check_003ff34e21d9_21.response = .yes :=
  documented_iff check_003ff34e21d9_21 e
example : tests check_003ff34e21d9_21 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《贵州省华侨捐赠公益事业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c36226043e
原文节选
第二十二条（节选）　违反本条例规定的其他行为，按照有关法律、法规的规定处罚。
处理依据转引核对
-/
def check_003ff34e21d9_22 : Rule :=
  ⟨"违反本条例规定的其他行为", "按照有关法律、法规的规定处罚", .refer⟩
theorem rule_003ff34e21d9_22 (e : Evidence) :
    inspectCase check_003ff34e21d9_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_003ff34e21d9_22.situation = .yes ∧ e.responseScope check_003ff34e21d9_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_003ff34e21d9_22.branch e = .yes ∧
    e.record check_003ff34e21d9_22.branch check_003ff34e21d9_22.response = .yes :=
  documented_iff check_003ff34e21d9_22 e
example : tests check_003ff34e21d9_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《贵州省反窃电条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116ce9be1644
原文节选
第二十四条（节选）　电力行政执法人员在履行反窃电工作职责中玩忽职守、滥用职权、徇私舞弊、索贿受贿，尚未构成犯罪的，依法给予行政处分。
处分对象及认定核对
-/
def check_2774958a63df_24 : Rule :=
  ⟨"电力行政执法人员在履行反窃电工作职责中玩忽职守、滥用职权、徇私舞弊、索贿受贿，尚未构成犯罪的", "依法给予行政处分", .discipline⟩
theorem rule_2774958a63df_24 (e : Evidence) :
    inspectCase check_2774958a63df_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2774958a63df_24.situation = .yes ∧ e.responseScope check_2774958a63df_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2774958a63df_24.branch e = .yes ∧
    e.record check_2774958a63df_24.branch check_2774958a63df_24.response = .yes :=
  documented_iff check_2774958a63df_24 e
example : tests check_2774958a63df_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5d05b5d61
原文节选
第四十三条（节选）　企业事业单位和其他生产经营者违法排放噪声，受到罚款处罚，被责令改正，拒不改正的，作出处罚决定的行政主管部门可以依法实施按日连续处罚。
处罚条件及认定核对
-/
def check_b581e6e7ef0b_43 : Rule :=
  ⟨"企业事业单位和其他生产经营者违法排放噪声，受到罚款处罚，被责令改正，拒不改正的", "作出处罚决定的行政主管部门可以依法实施按日连续处罚", .impose⟩
theorem rule_b581e6e7ef0b_43 (e : Evidence) :
    inspectCase check_b581e6e7ef0b_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b581e6e7ef0b_43.situation = .yes ∧ e.responseScope check_b581e6e7ef0b_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b581e6e7ef0b_43.branch e = .yes ∧
    e.record check_b581e6e7ef0b_43.branch check_b581e6e7ef0b_43.response = .yes :=
  documented_iff check_b581e6e7ef0b_43 e
example : tests check_b581e6e7ef0b_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省土地整治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf6b9a984ffd
原文节选
第三十条（节选）　土地整治从业单位违反有关标准、规定、设计文件和合同要求，造成经济损失的，依法承担赔偿责任。
赔偿和致损归属核对
-/
def check_02ae5f3ccc9d_30 : Rule :=
  ⟨"土地整治从业单位违反有关标准、规定、设计文件和合同要求，造成经济损失的", "依法承担赔偿责任", .compensate⟩
theorem rule_02ae5f3ccc9d_30 (e : Evidence) :
    inspectCase check_02ae5f3ccc9d_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_02ae5f3ccc9d_30.situation = .yes ∧ e.responseScope check_02ae5f3ccc9d_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_02ae5f3ccc9d_30.branch e = .yes ∧
    e.record check_02ae5f3ccc9d_30.branch check_02ae5f3ccc9d_30.response = .yes :=
  documented_iff check_02ae5f3ccc9d_30 e
example : tests check_02ae5f3ccc9d_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《贵州省土地整治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf6b9a984ffd
原文节选
第三十一条（节选）　违反本条例第二十三条规定，截留、滞留、挪用、挤占或者超范围、超标准开支土地整治专项资金，尚不构成犯罪的，依照有关法律、法规的规定进行处罚、处分。
处理依据转引核对
-/
def check_02ae5f3ccc9d_31 : Rule :=
  ⟨"违反本条例第二十三条规定，截留、滞留、挪用、挤占或者超范围、超标准开支土地整治专项资金，尚不构成犯罪的", "依照有关法律、法规的规定进行处罚、处分", .refer⟩
theorem rule_02ae5f3ccc9d_31 (e : Evidence) :
    inspectCase check_02ae5f3ccc9d_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_02ae5f3ccc9d_31.situation = .yes ∧ e.responseScope check_02ae5f3ccc9d_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_02ae5f3ccc9d_31.branch e = .yes ∧
    e.record check_02ae5f3ccc9d_31.branch check_02ae5f3ccc9d_31.response = .yes :=
  documented_iff check_02ae5f3ccc9d_31 e
example : tests check_02ae5f3ccc9d_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《贵州省土地整治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf6b9a984ffd
原文节选
第三十二条（节选）　在土地整治工作中，有关国家工作人员徇私舞弊、滥用职权、玩忽职守，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员，依法给予行政处分。
处分对象及认定核对
-/
def check_02ae5f3ccc9d_32 : Rule :=
  ⟨"在土地整治工作中，有关国家工作人员徇私舞弊、滥用职权、玩忽职守，尚不构成犯罪的", "对直接负责的主管人员和其他直接责任人员，依法给予行政处分", .discipline⟩
theorem rule_02ae5f3ccc9d_32 (e : Evidence) :
    inspectCase check_02ae5f3ccc9d_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_02ae5f3ccc9d_32.situation = .yes ∧ e.responseScope check_02ae5f3ccc9d_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_02ae5f3ccc9d_32.branch e = .yes ∧
    e.record check_02ae5f3ccc9d_32.branch check_02ae5f3ccc9d_32.response = .yes :=
  documented_iff check_02ae5f3ccc9d_32 e
example : tests check_02ae5f3ccc9d_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省土地整治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf6b9a984ffd
原文节选
第三十三条（节选）　违反本条例规定的其他违法行为，按照有关法律、法规的规定处罚。
处理依据转引核对
-/
def check_02ae5f3ccc9d_33 : Rule :=
  ⟨"违反本条例规定的其他违法行为", "按照有关法律、法规的规定处罚", .refer⟩
theorem rule_02ae5f3ccc9d_33 (e : Evidence) :
    inspectCase check_02ae5f3ccc9d_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_02ae5f3ccc9d_33.situation = .yes ∧ e.responseScope check_02ae5f3ccc9d_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_02ae5f3ccc9d_33.branch e = .yes ∧
    e.record check_02ae5f3ccc9d_33.branch check_02ae5f3ccc9d_33.response = .yes :=
  documented_iff check_02ae5f3ccc9d_33 e
example : tests check_02ae5f3ccc9d_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《贵州省地方志工作条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199eff7b7191d47
原文节选
第二十七条（节选）　县级以上负责地方志工作的机构和其他有关部门工作人员在地方志工作中滥用职权、玩忽职守、徇私舞弊，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象及认定核对
-/
def check_351b49f9a7e9_27 : Rule :=
  ⟨"县级以上负责地方志工作的机构和其他有关部门工作人员在地方志工作中滥用职权、玩忽职守、徇私舞弊，尚不构成犯罪的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_351b49f9a7e9_27 (e : Evidence) :
    inspectCase check_351b49f9a7e9_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_351b49f9a7e9_27.situation = .yes ∧ e.responseScope check_351b49f9a7e9_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_351b49f9a7e9_27.branch e = .yes ∧
    e.record check_351b49f9a7e9_27.branch check_351b49f9a7e9_27.response = .yes :=
  documented_iff check_351b49f9a7e9_27 e
example : tests check_351b49f9a7e9_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b86ef9b6f58d1
原文节选
第四十九条（节选）　违反本条例规定的，由客运管理机构或者其他有关部门依法予以处罚。
处罚条件及认定核对
-/
def check_92abd2f60118_49 : Rule :=
  ⟨"违反本条例规定的", "由客运管理机构或者其他有关部门依法予以处罚", .impose⟩
theorem rule_92abd2f60118_49 (e : Evidence) :
    inspectCase check_92abd2f60118_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_92abd2f60118_49.situation = .yes ∧ e.responseScope check_92abd2f60118_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_92abd2f60118_49.branch e = .yes ∧
    e.record check_92abd2f60118_49.branch check_92abd2f60118_49.response = .yes :=
  documented_iff check_92abd2f60118_49 e
example : tests check_92abd2f60118_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b86ef9b6f58d1
原文节选
第五十二条（节选）　违反本条例第二十四条第一款规定，擅自停业的，责令限期改正，处以1000元以上5000元以下罚款；擅自终止经营的，责令限期改正，处以1000元以上5000元以下罚款；逾期未改正的，吊销其经营许可证。
责令事项及前提核对
-/
def check_92abd2f60118_52 : Rule :=
  ⟨"违反本条例第二十四条第一款规定，擅自停业的", "责令限期改正，处以1000元以上5000元以下罚款", .rectify⟩
theorem rule_92abd2f60118_52 (e : Evidence) :
    inspectCase check_92abd2f60118_52 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_92abd2f60118_52.situation = .yes ∧ e.responseScope check_92abd2f60118_52.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_92abd2f60118_52.branch e = .yes ∧
    e.record check_92abd2f60118_52.branch check_92abd2f60118_52.response = .yes :=
  documented_iff check_92abd2f60118_52 e
example : tests check_92abd2f60118_52 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《贵州省城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b86ef9b6f58d1
原文节选
第六十一条（节选）　客运管理机构工作人员违反本条例规定，滥用职权、玩忽职守、徇私舞弊、索贿受贿，尚不构成犯罪的，依法给予行政处分。
处分对象及认定核对
-/
def check_92abd2f60118_61 : Rule :=
  ⟨"客运管理机构工作人员违反本条例规定，滥用职权、玩忽职守、徇私舞弊、索贿受贿，尚不构成犯罪的", "依法给予行政处分", .discipline⟩
theorem rule_92abd2f60118_61 (e : Evidence) :
    inspectCase check_92abd2f60118_61 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_92abd2f60118_61.situation = .yes ∧ e.responseScope check_92abd2f60118_61.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_92abd2f60118_61.branch e = .yes ∧
    e.record check_92abd2f60118_61.branch check_92abd2f60118_61.response = .yes :=
  documented_iff check_92abd2f60118_61 e
example : tests check_92abd2f60118_61 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省城市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ef231704b7134
原文节选
第三十八条（节选）　国家机关及其工作人员未按照本办法履行职责或者有其他滥用职权、玩忽职守、徇私舞弊行为，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象及认定核对
-/
def check_4b702b7d787b_38 : Rule :=
  ⟨"国家机关及其工作人员未按照本办法履行职责或者有其他滥用职权、玩忽职守、徇私舞弊行为，尚不构成犯罪的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_4b702b7d787b_38 (e : Evidence) :
    inspectCase check_4b702b7d787b_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4b702b7d787b_38.situation = .yes ∧ e.responseScope check_4b702b7d787b_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4b702b7d787b_38.branch e = .yes ∧
    e.record check_4b702b7d787b_38.branch check_4b702b7d787b_38.response = .yes :=
  documented_iff check_4b702b7d787b_38 e
example : tests check_4b702b7d787b_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ade24615ebd
原文节选
第三十三条（节选）　违反规定的，按照法律、法规的规定予以处罚。
处理依据转引核对
-/
def check_6e072db017af_33 : Rule :=
  ⟨"违反规定的", "按照法律、法规的规定予以处罚", .refer⟩
theorem rule_6e072db017af_33 (e : Evidence) :
    inspectCase check_6e072db017af_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6e072db017af_33.situation = .yes ∧ e.responseScope check_6e072db017af_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6e072db017af_33.branch e = .yes ∧
    e.record check_6e072db017af_33.branch check_6e072db017af_33.response = .yes :=
  documented_iff check_6e072db017af_33 e
example : tests check_6e072db017af_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《贵州省城镇房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300f1ccf968de
原文节选
第六十三条（节选）　违反本条例规定的其他违法行为，按照有关法律、法规的规定处罚。
处理依据转引核对
-/
def check_ccc6e08697fc_63 : Rule :=
  ⟨"违反本条例规定的其他违法行为", "按照有关法律、法规的规定处罚", .refer⟩
theorem rule_ccc6e08697fc_63 (e : Evidence) :
    inspectCase check_ccc6e08697fc_63 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ccc6e08697fc_63.situation = .yes ∧ e.responseScope check_ccc6e08697fc_63.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ccc6e08697fc_63.branch e = .yes ∧
    e.record check_ccc6e08697fc_63.branch check_ccc6e08697fc_63.response = .yes :=
  documented_iff check_ccc6e08697fc_63 e
example : tests check_ccc6e08697fc_63 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《贵州省城镇房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300f1ccf968de
原文节选
第六十四条（节选）　房地产主管部门和其他有关部门的工作人员在实施房地产开发经营监督管理工作中滥用职权、玩忽职守、徇私舞弊、索贿受贿，尚不构成犯罪的，依法给予行政处分。
处分对象及认定核对
-/
def check_ccc6e08697fc_64 : Rule :=
  ⟨"房地产主管部门和其他有关部门的工作人员在实施房地产开发经营监督管理工作中滥用职权、玩忽职守、徇私舞弊、索贿受贿，尚不构成犯罪的", "依法给予行政处分", .discipline⟩
theorem rule_ccc6e08697fc_64 (e : Evidence) :
    inspectCase check_ccc6e08697fc_64 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ccc6e08697fc_64.situation = .yes ∧ e.responseScope check_ccc6e08697fc_64.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ccc6e08697fc_64.branch e = .yes ∧
    e.record check_ccc6e08697fc_64.branch check_ccc6e08697fc_64.response = .yes :=
  documented_iff check_ccc6e08697fc_64 e
example : tests check_ccc6e08697fc_64 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612868427b26f3
原文节选
第二十七条（节选）　破坏或者擅自改变基本农田保护区保护标志的，由县级以上人民政府国土资源行政部门或者农业行政部门责令恢复原状或者赔偿损失，处以500元至1000元的罚款。
责令事项及前提核对
-/
def check_a5f4787c5811_27 : Rule :=
  ⟨"破坏或者擅自改变基本农田保护区保护标志的", "由县级以上人民政府国土资源行政部门或者农业行政部门责令恢复原状或者赔偿损失，处以500元至1000元的罚款", .rectify⟩
theorem rule_a5f4787c5811_27 (e : Evidence) :
    inspectCase check_a5f4787c5811_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a5f4787c5811_27.situation = .yes ∧ e.responseScope check_a5f4787c5811_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a5f4787c5811_27.branch e = .yes ∧
    e.record check_a5f4787c5811_27.branch check_a5f4787c5811_27.response = .yes :=
  documented_iff check_a5f4787c5811_27 e
example : tests check_a5f4787c5811_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《贵州省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612868427b26f3
原文节选
第三十条（节选）　侵占、挪用基本农田耕地开垦费、闲置费、复垦费，尚不构成犯罪的，依法给予行政处分或者纪律处分。
处分对象及认定核对
-/
def check_a5f4787c5811_30 : Rule :=
  ⟨"侵占、挪用基本农田耕地开垦费、闲置费、复垦费，尚不构成犯罪的", "依法给予行政处分或者纪律处分", .discipline⟩
theorem rule_a5f4787c5811_30 (e : Evidence) :
    inspectCase check_a5f4787c5811_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a5f4787c5811_30.situation = .yes ∧ e.responseScope check_a5f4787c5811_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a5f4787c5811_30.branch e = .yes ∧
    e.record check_a5f4787c5811_30.branch check_a5f4787c5811_30.response = .yes :=
  documented_iff check_a5f4787c5811_30 e
example : tests check_a5f4787c5811_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省大扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f44e04de
原文节选
第八十五条（节选）　违反本条例第五十条第二款规定，虚构或者伪造扶贫项目，尚不构成犯罪的，由扶贫项目管理部门依法取消该项目，并配合财政部门追回已拨付项目资金，对直接负责的主管人员和其他直接责任人员由有关部门依法给予处分；重复申报相同内容的扶贫项目的，由扶贫项目审批单位责令限期改正或者提出处理建议。
处分对象及认定核对
-/
def check_fbfe4831ebdb_85 : Rule :=
  ⟨"违反本条例第五十条第二款规定，虚构或者伪造扶贫项目，尚不构成犯罪的", "由扶贫项目管理部门依法取消该项目，并配合财政部门追回已拨付项目资金，对直接负责的主管人员和其他直接责任人员由有关部门依法给予处分", .discipline⟩
theorem rule_fbfe4831ebdb_85 (e : Evidence) :
    inspectCase check_fbfe4831ebdb_85 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fbfe4831ebdb_85.situation = .yes ∧ e.responseScope check_fbfe4831ebdb_85.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fbfe4831ebdb_85.branch e = .yes ∧
    e.record check_fbfe4831ebdb_85.branch check_fbfe4831ebdb_85.response = .yes :=
  documented_iff check_fbfe4831ebdb_85 e
example : tests check_fbfe4831ebdb_85 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省大扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f44e04de
原文节选
第八十七条（节选）　违反本条例第五十五条第三款规定，损坏、非法占用或者变卖扶贫项目设施、设备和资产，尚不构成犯罪的，由县以上扶贫开发部门或者有关部门责令限期改正，对直接负责的主管人员和其他直接责任人员依法给予处分；造成损失的，依法赔偿损失。
责令事项及前提核对
-/
def check_fbfe4831ebdb_87 : Rule :=
  ⟨"违反本条例第五十五条第三款规定，损坏、非法占用或者变卖扶贫项目设施、设备和资产，尚不构成犯罪的", "由县以上扶贫开发部门或者有关部门责令限期改正，对直接负责的主管人员和其他直接责任人员依法给予处分", .rectify⟩
theorem rule_fbfe4831ebdb_87 (e : Evidence) :
    inspectCase check_fbfe4831ebdb_87 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fbfe4831ebdb_87.situation = .yes ∧ e.responseScope check_fbfe4831ebdb_87.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fbfe4831ebdb_87.branch e = .yes ∧
    e.record check_fbfe4831ebdb_87.branch check_fbfe4831ebdb_87.response = .yes :=
  documented_iff check_fbfe4831ebdb_87 e
example : tests check_fbfe4831ebdb_87 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《贵州省大扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f44e04de
原文节选
第八十八条（节选）　违反本条例第七十七条第三款规定，滞留、截留、挪用、侵占和贪污扶贫资金，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象及认定核对
-/
def check_fbfe4831ebdb_88 : Rule :=
  ⟨"违反本条例第七十七条第三款规定，滞留、截留、挪用、侵占和贪污扶贫资金，尚不构成犯罪的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_fbfe4831ebdb_88 (e : Evidence) :
    inspectCase check_fbfe4831ebdb_88 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fbfe4831ebdb_88.situation = .yes ∧ e.responseScope check_fbfe4831ebdb_88.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fbfe4831ebdb_88.branch e = .yes ∧
    e.record check_fbfe4831ebdb_88.branch check_fbfe4831ebdb_88.response = .yes :=
  documented_iff check_fbfe4831ebdb_88 e
example : tests check_fbfe4831ebdb_88 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省大数据发展应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117001877c4e
原文节选
第四十八条（节选）　国家机关及其工作人员未按照本条例履行职责或者有其他滥用职权、玩忽职守、徇私舞弊行为，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象及认定核对
-/
def check_825fbb2010b8_48 : Rule :=
  ⟨"国家机关及其工作人员未按照本条例履行职责或者有其他滥用职权、玩忽职守、徇私舞弊行为，尚不构成犯罪的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_825fbb2010b8_48 (e : Evidence) :
    inspectCase check_825fbb2010b8_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_825fbb2010b8_48.situation = .yes ∧ e.responseScope check_825fbb2010b8_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_825fbb2010b8_48.branch e = .yes ∧
    e.record check_825fbb2010b8_48.branch check_825fbb2010b8_48.response = .yes :=
  documented_iff check_825fbb2010b8_48 e
example : tests check_825fbb2010b8_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省大数据安全保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d13ff31d657d6
原文节选
第五十九条（节选）　国家机关及其工作人员违反本条例规定，或者玩忽职守、滥用职权、徇私舞弊，妨碍大数据安全保障工作，尚不构成犯罪的，由其上级主管部门或者监察机关对直接负责的主管人员和其他直接责任人员依法予以处分。
处分对象及认定核对
-/
def check_a29264758ec6_59 : Rule :=
  ⟨"国家机关及其工作人员违反本条例规定，或者玩忽职守、滥用职权、徇私舞弊，妨碍大数据安全保障工作，尚不构成犯罪的", "由其上级主管部门或者监察机关对直接负责的主管人员和其他直接责任人员依法予以处分", .discipline⟩
theorem rule_a29264758ec6_59 (e : Evidence) :
    inspectCase check_a29264758ec6_59 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a29264758ec6_59.situation = .yes ∧ e.responseScope check_a29264758ec6_59.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a29264758ec6_59.branch e = .yes ∧
    e.record check_a29264758ec6_59.branch check_a29264758ec6_59.response = .yes :=
  documented_iff check_a29264758ec6_59 e
example : tests check_a29264758ec6_59 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省学前教育条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977797ffb435ab
原文节选
第三十一条（节选）　国家机关及其工作人员未按照本条例履行职责或者有其他滥用职权、玩忽职守、徇私舞弊行为，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象及认定核对
-/
def check_6a8eee119388_31 : Rule :=
  ⟨"国家机关及其工作人员未按照本条例履行职责或者有其他滥用职权、玩忽职守、徇私舞弊行为，尚不构成犯罪的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_6a8eee119388_31 (e : Evidence) :
    inspectCase check_6a8eee119388_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6a8eee119388_31.situation = .yes ∧ e.responseScope check_6a8eee119388_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6a8eee119388_31.branch e = .yes ∧
    e.record check_6a8eee119388_31.branch check_6a8eee119388_31.response = .yes :=
  documented_iff check_6a8eee119388_31 e
example : tests check_6a8eee119388_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b87f3a5b60
原文节选
第七十一条（节选）　生产经营单位未按照国家和本省的规定完成安全生产标准化建设的，责令限期改正；逾期未改正的，责令停产停业整顿。
责令事项及前提核对
-/
def check_440172a91365_71 : Rule :=
  ⟨"生产经营单位未按照国家和本省的规定完成安全生产标准化建设的", "责令限期改正", .rectify⟩
theorem rule_440172a91365_71 (e : Evidence) :
    inspectCase check_440172a91365_71 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_440172a91365_71.situation = .yes ∧ e.responseScope check_440172a91365_71.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_440172a91365_71.branch e = .yes ∧
    e.record check_440172a91365_71.branch check_440172a91365_71.response = .yes :=
  documented_iff check_440172a91365_71 e
example : tests check_440172a91365_71 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《贵州省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c726526054dbb
原文节选
第二十六条（节选）　国家机关工作人员滥用职权，玩忽职守，徇私舞弊，侵犯归侨、侨眷合法权益，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法追究责任。
追责前提及认定核对
-/
def check_a0ab15c35129_26 : Rule :=
  ⟨"国家机关工作人员滥用职权，玩忽职守，徇私舞弊，侵犯归侨、侨眷合法权益，尚不构成犯罪的", "对直接负责的主管人员和其他直接责任人员依法追究责任", .liability⟩
theorem rule_a0ab15c35129_26 (e : Evidence) :
    inspectCase check_a0ab15c35129_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a0ab15c35129_26.situation = .yes ∧ e.responseScope check_a0ab15c35129_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a0ab15c35129_26.branch e = .yes ∧
    e.record check_a0ab15c35129_26.branch check_a0ab15c35129_26.response = .yes :=
  documented_iff check_a0ab15c35129_26 e
example : tests check_a0ab15c35129_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae0dd2614d6
原文节选
第三十三条（节选）　违反本办法第十四条第二款、第二十一条第一款和第二款、第二十二条、第二十七条规定的，按照《中华人民共和国生态环境法典》、《中华人民共和国水法》等有关法律、法规的规定予以处罚。
处理依据转引核对
-/
def check_76fa98a93921_33 : Rule :=
  ⟨"违反本办法第十四条第二款、第二十一条第一款和第二款、第二十二条、第二十七条规定的", "按照《中华人民共和国生态环境法典》、《中华人民共和国水法》等有关法律、法规的规定予以处罚", .refer⟩
theorem rule_76fa98a93921_33 (e : Evidence) :
    inspectCase check_76fa98a93921_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_76fa98a93921_33.situation = .yes ∧ e.responseScope check_76fa98a93921_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_76fa98a93921_33.branch e = .yes ∧
    e.record check_76fa98a93921_33.branch check_76fa98a93921_33.response = .yes :=
  documented_iff check_76fa98a93921_33 e
example : tests check_76fa98a93921_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《贵州省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d65a7b48c6e72
原文节选
第二十六条（节选）　烟草专卖行政主管部门和有关执法机关在查处烟草专卖违法行为过程中，发现违法行为涉嫌犯罪的，应当移送司法机关依法追究刑事责任。
追责前提及认定核对
-/
def check_ed63417f03ac_26 : Rule :=
  ⟨"烟草专卖行政主管部门和有关执法机关在查处烟草专卖违法行为过程中，发现违法行为涉嫌犯罪的", "应当移送司法机关依法追究刑事责任", .liability⟩
theorem rule_ed63417f03ac_26 (e : Evidence) :
    inspectCase check_ed63417f03ac_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ed63417f03ac_26.situation = .yes ∧ e.responseScope check_ed63417f03ac_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ed63417f03ac_26.branch e = .yes ∧
    e.record check_ed63417f03ac_26.branch check_ed63417f03ac_26.response = .yes :=
  documented_iff check_ed63417f03ac_26 e
example : tests check_ed63417f03ac_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d65a7b48c6e72
原文节选
第二十七条（节选）　烟草专卖行政主管部门、有关执法机关和烟草公司的工作人员滥用职权、徇私舞弊或者玩忽职守，尚不构成犯罪的，依法给予处分。
处分对象及认定核对
-/
def check_ed63417f03ac_27 : Rule :=
  ⟨"烟草专卖行政主管部门、有关执法机关和烟草公司的工作人员滥用职权、徇私舞弊或者玩忽职守，尚不构成犯罪的", "依法给予处分", .discipline⟩
theorem rule_ed63417f03ac_27 (e : Evidence) :
    inspectCase check_ed63417f03ac_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ed63417f03ac_27.situation = .yes ∧ e.responseScope check_ed63417f03ac_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ed63417f03ac_27.branch e = .yes ∧
    e.record check_ed63417f03ac_27.branch check_ed63417f03ac_27.response = .yes :=
  documented_iff check_ed63417f03ac_27 e
example : tests check_ed63417f03ac_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc68530cb8
原文节选
第三十条（节选）　违反本条例规定，截留、挪用、侵占就业专项资金，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员，依法给予行政处分。
处分对象及认定核对
-/
def check_4517c8e3a9c4_30 : Rule :=
  ⟨"违反本条例规定，截留、挪用、侵占就业专项资金，尚不构成犯罪的", "对直接负责的主管人员和其他直接责任人员，依法给予行政处分", .discipline⟩
theorem rule_4517c8e3a9c4_30 (e : Evidence) :
    inspectCase check_4517c8e3a9c4_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4517c8e3a9c4_30.situation = .yes ∧ e.responseScope check_4517c8e3a9c4_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4517c8e3a9c4_30.branch e = .yes ∧
    e.record check_4517c8e3a9c4_30.branch check_4517c8e3a9c4_30.response = .yes :=
  documented_iff check_4517c8e3a9c4_30 e
example : tests check_4517c8e3a9c4_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc68530cb8
原文节选
第三十二条（节选）　违反本条例规定，人力资源和社会保障等有关部门的工作人员滥用职权、玩忽职守、徇私舞弊，尚不构成犯罪的，依法给予行政处分。
处分对象及认定核对
-/
def check_4517c8e3a9c4_32 : Rule :=
  ⟨"违反本条例规定，人力资源和社会保障等有关部门的工作人员滥用职权、玩忽职守、徇私舞弊，尚不构成犯罪的", "依法给予行政处分", .discipline⟩
theorem rule_4517c8e3a9c4_32 (e : Evidence) :
    inspectCase check_4517c8e3a9c4_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4517c8e3a9c4_32.situation = .yes ∧ e.responseScope check_4517c8e3a9c4_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4517c8e3a9c4_32.branch e = .yes ∧
    e.record check_4517c8e3a9c4_32.branch check_4517c8e3a9c4_32.response = .yes :=
  documented_iff check_4517c8e3a9c4_32 e
example : tests check_4517c8e3a9c4_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省工伤保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6862b157e
原文节选
第二十九条（节选）　国家机关、经办机构工作人员在工伤保险管理中滥用职权、徇私舞弊、玩忽职守尚不构成犯罪的，依法给予行政处分。
处分对象及认定核对
-/
def check_7494040a8b7c_29 : Rule :=
  ⟨"国家机关、经办机构工作人员在工伤保险管理中滥用职权、徇私舞弊、玩忽职守尚不构成犯罪的", "依法给予行政处分", .discipline⟩
theorem rule_7494040a8b7c_29 (e : Evidence) :
    inspectCase check_7494040a8b7c_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7494040a8b7c_29.situation = .yes ∧ e.responseScope check_7494040a8b7c_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7494040a8b7c_29.branch e = .yes ∧
    e.record check_7494040a8b7c_29.branch check_7494040a8b7c_29.response = .yes :=
  documented_iff check_7494040a8b7c_29 e
example : tests check_7494040a8b7c_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省市政公用事业特许经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7da1208b5
原文节选
第三十四条（节选）　违反本条例规定的，由县级以上市政公用事业主管部门或者其他负有特许经营监督管理职责的部门依法予以处罚。
处罚条件及认定核对
-/
def check_68dfe638cb55_34 : Rule :=
  ⟨"违反本条例规定的", "由县级以上市政公用事业主管部门或者其他负有特许经营监督管理职责的部门依法予以处罚", .impose⟩
theorem rule_68dfe638cb55_34 (e : Evidence) :
    inspectCase check_68dfe638cb55_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_68dfe638cb55_34.situation = .yes ∧ e.responseScope check_68dfe638cb55_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_68dfe638cb55_34.branch e = .yes ∧
    e.record check_68dfe638cb55_34.branch check_68dfe638cb55_34.response = .yes :=
  documented_iff check_68dfe638cb55_34 e
example : tests check_68dfe638cb55_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c64181a76716
原文节选
第三十四条（节选）　违反第二十七条规定的，由有关主管部门责令其停止违法行为，依法追究单位负责人员和直接责任人员的责任，限期整顿；情节严重的，暂扣或者依法吊销许可证件。
责令事项及前提核对
-/
def check_375899f30040_34 : Rule :=
  ⟨"违反第二十七条规定的", "由有关主管部门责令其停止违法行为，依法追究单位负责人员和直接责任人员的责任，限期整顿", .rectify⟩
theorem rule_375899f30040_34 (e : Evidence) :
    inspectCase check_375899f30040_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_375899f30040_34.situation = .yes ∧ e.responseScope check_375899f30040_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_375899f30040_34.branch e = .yes ∧
    e.record check_375899f30040_34.branch check_375899f30040_34.response = .yes :=
  documented_iff check_375899f30040_34 e
example : tests check_375899f30040_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《贵州省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a7452ef1a74
原文节选
第六十四条（节选）　违反本条例第二十一条第二款规定的，责令改正，对施工单位处工程合同价款0.5%以上1%以下的罚款。
责令事项及前提核对
-/
def check_314e16b7b217_64 : Rule :=
  ⟨"违反本条例第二十一条第二款规定的", "责令改正，对施工单位处工程合同价款0.5%以上1%以下的罚款", .rectify⟩
theorem rule_314e16b7b217_64 (e : Evidence) :
    inspectCase check_314e16b7b217_64 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_314e16b7b217_64.situation = .yes ∧ e.responseScope check_314e16b7b217_64.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_314e16b7b217_64.branch e = .yes ∧
    e.record check_314e16b7b217_64.branch check_314e16b7b217_64.response = .yes :=
  documented_iff check_314e16b7b217_64 e
example : tests check_314e16b7b217_64 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《贵州省开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c2b774cc1
原文节选
第三十九条（节选）　国家机关工作人员在开发区工作中玩忽职守、滥用职权、徇私舞弊，尚不构成犯罪的，依法给予行政处分。
处分对象及认定核对
-/
def check_0a3fa4418af9_39 : Rule :=
  ⟨"国家机关工作人员在开发区工作中玩忽职守、滥用职权、徇私舞弊，尚不构成犯罪的", "依法给予行政处分", .discipline⟩
theorem rule_0a3fa4418af9_39 (e : Evidence) :
    inspectCase check_0a3fa4418af9_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0a3fa4418af9_39.situation = .yes ∧ e.responseScope check_0a3fa4418af9_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0a3fa4418af9_39.branch e = .yes ∧
    e.record check_0a3fa4418af9_39.branch check_0a3fa4418af9_39.response = .yes :=
  documented_iff check_0a3fa4418af9_39 e
example : tests check_0a3fa4418af9_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931e4f39c116dd
原文节选
第五十条（节选）　违反本条例第三十八条规定的，责令限期改正，可以处中标项目金额5‰以上10‰以下的罚款；对单位直接负责的主管人员和其他直接责任人员依法给予处分。
责令事项及前提核对
-/
def check_f3c80488bb5b_50 : Rule :=
  ⟨"违反本条例第三十八条规定的", "责令限期改正，可以处中标项目金额5‰以上10‰以下的罚款", .rectify⟩
theorem rule_f3c80488bb5b_50 (e : Evidence) :
    inspectCase check_f3c80488bb5b_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f3c80488bb5b_50.situation = .yes ∧ e.responseScope check_f3c80488bb5b_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f3c80488bb5b_50.branch e = .yes ∧
    e.record check_f3c80488bb5b_50.branch check_f3c80488bb5b_50.response = .yes :=
  documented_iff check_f3c80488bb5b_50 e
example : tests check_f3c80488bb5b_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《贵州省数据流通交易促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019159fd59ef1762
原文节选
第三十八条（节选）　国家机关及其工作人员未按照本条例履行职责或者有其他滥用职权、玩忽职守、徇私舞弊行为，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象及认定核对
-/
def check_10153274ecca_38 : Rule :=
  ⟨"国家机关及其工作人员未按照本条例履行职责或者有其他滥用职权、玩忽职守、徇私舞弊行为，尚不构成犯罪的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_10153274ecca_38 (e : Evidence) :
    inspectCase check_10153274ecca_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_10153274ecca_38.situation = .yes ∧ e.responseScope check_10153274ecca_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_10153274ecca_38.branch e = .yes ∧
    e.record check_10153274ecca_38.branch check_10153274ecca_38.response = .yes :=
  documented_iff check_10153274ecca_38 e
example : tests check_10153274ecca_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977791ebec5241
原文节选
第七十条（节选）　旅游主管部门和有关部门的工作人员在履行监督管理职责中，滥用职权、玩忽职守、徇私舞弊，尚不构成犯罪的，依法给予处分。
处分对象及认定核对
-/
def check_c368abf7ef45_70 : Rule :=
  ⟨"旅游主管部门和有关部门的工作人员在履行监督管理职责中，滥用职权、玩忽职守、徇私舞弊，尚不构成犯罪的", "依法给予处分", .discipline⟩
theorem rule_c368abf7ef45_70 (e : Evidence) :
    inspectCase check_c368abf7ef45_70 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c368abf7ef45_70.situation = .yes ∧ e.responseScope check_c368abf7ef45_70.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c368abf7ef45_70.branch e = .yes ∧
    e.record check_c368abf7ef45_70.branch check_c368abf7ef45_70.response = .yes :=
  documented_iff check_c368abf7ef45_70 e
example : tests check_c368abf7ef45_70 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ef24d8f9c18e7
原文节选
第三十八条（节选）　国家机关及其工作人员未按照本办法履行职责或者有其他滥用职权、玩忽职守、徇私舞弊行为，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象及认定核对
-/
def check_62ffca8ef43f_38 : Rule :=
  ⟨"国家机关及其工作人员未按照本办法履行职责或者有其他滥用职权、玩忽职守、徇私舞弊行为，尚不构成犯罪的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_62ffca8ef43f_38 (e : Evidence) :
    inspectCase check_62ffca8ef43f_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_62ffca8ef43f_38.situation = .yes ∧ e.responseScope check_62ffca8ef43f_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_62ffca8ef43f_38.branch e = .yes ∧
    e.record check_62ffca8ef43f_38.branch check_62ffca8ef43f_38.response = .yes :=
  documented_iff check_62ffca8ef43f_38 e
example : tests check_62ffca8ef43f_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c502018ff0ad7c304470
原文节选
第三十八条（节选）　公职人员和有关人员在乡村清洁工作中玩忽职守、滥用职权、徇私舞弊，尚不构成犯罪的，由其所在单位、上级主管部门或者监察机关依法依规给予处分；给他人造成损失的，依法承担赔偿责任。
处分对象及认定核对
-/
def check_11dd5901e280_38 : Rule :=
  ⟨"公职人员和有关人员在乡村清洁工作中玩忽职守、滥用职权、徇私舞弊，尚不构成犯罪的", "由其所在单位、上级主管部门或者监察机关依法依规给予处分", .discipline⟩
theorem rule_11dd5901e280_38 (e : Evidence) :
    inspectCase check_11dd5901e280_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_11dd5901e280_38.situation = .yes ∧ e.responseScope check_11dd5901e280_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_11dd5901e280_38.branch e = .yes ∧
    e.record check_11dd5901e280_38.branch check_11dd5901e280_38.response = .yes :=
  documented_iff check_11dd5901e280_38 e
example : tests check_11dd5901e280_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b119560081be1
原文节选
第四十八条（节选）　国家机关及其工作人员未按照本条例履行职责或者有其他滥用职权、玩忽职守、徇私舞弊行为，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象及认定核对
-/
def check_97a7792f7b11_48 : Rule :=
  ⟨"国家机关及其工作人员未按照本条例履行职责或者有其他滥用职权、玩忽职守、徇私舞弊行为，尚不构成犯罪的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_97a7792f7b11_48 (e : Evidence) :
    inspectCase check_97a7792f7b11_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_97a7792f7b11_48.situation = .yes ∧ e.responseScope check_97a7792f7b11_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_97a7792f7b11_48.branch e = .yes ∧
    e.record check_97a7792f7b11_48.branch check_97a7792f7b11_48.response = .yes :=
  documented_iff check_97a7792f7b11_48 e
example : tests check_97a7792f7b11_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省森林林木林地流转条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad737734f79
原文节选
第二十八条（节选）　森林资源资产评估机构及其工作人员在评估中弄虚作假、徇私舞弊，造成损失的，依法承担赔偿责任。
赔偿和致损归属核对
-/
def check_99079c04de67_28 : Rule :=
  ⟨"森林资源资产评估机构及其工作人员在评估中弄虚作假、徇私舞弊，造成损失的", "依法承担赔偿责任", .compensate⟩
theorem rule_99079c04de67_28 (e : Evidence) :
    inspectCase check_99079c04de67_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_99079c04de67_28.situation = .yes ∧ e.responseScope check_99079c04de67_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_99079c04de67_28.branch e = .yes ∧
    e.record check_99079c04de67_28.branch check_99079c04de67_28.response = .yes :=
  documented_iff check_99079c04de67_28 e
example : tests check_99079c04de67_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《贵州省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181900f8e940190108d0da606b0
原文节选
第二十八条（节选）　殡葬管理工作人员玩忽职守、滥用职权、徇私舞弊、索贿受贿，尚不构成犯罪的，依法给予处分。
处分对象及认定核对
-/
def check_d2ece5196b79_28 : Rule :=
  ⟨"殡葬管理工作人员玩忽职守、滥用职权、徇私舞弊、索贿受贿，尚不构成犯罪的", "依法给予处分", .discipline⟩
theorem rule_d2ece5196b79_28 (e : Evidence) :
    inspectCase check_d2ece5196b79_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d2ece5196b79_28.situation = .yes ∧ e.responseScope check_d2ece5196b79_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d2ece5196b79_28.branch e = .yes ∧
    e.record check_d2ece5196b79_28.branch check_d2ece5196b79_28.response = .yes :=
  documented_iff check_d2ece5196b79_28 e
example : tests check_d2ece5196b79_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3229e75197d
原文节选
第二十七条（节选）　未取得国家颁发的有关许可证、合格证，施行结扎手术、终止妊娠手术或者采取其他方法终止妊娠，致人死亡、残疾、丧失或者基本丧失劳动能力的，依法追究责任。
追责前提及认定核对
-/
def check_2cdefc8ea881_27 : Rule :=
  ⟨"未取得国家颁发的有关许可证、合格证，施行结扎手术、终止妊娠手术或者采取其他方法终止妊娠，致人死亡、残疾、丧失或者基本丧失劳动能力的", "依法追究责任", .liability⟩
theorem rule_2cdefc8ea881_27 (e : Evidence) :
    inspectCase check_2cdefc8ea881_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2cdefc8ea881_27.situation = .yes ∧ e.responseScope check_2cdefc8ea881_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2cdefc8ea881_27.branch e = .yes ∧
    e.record check_2cdefc8ea881_27.branch check_2cdefc8ea881_27.response = .yes :=
  documented_iff check_2cdefc8ea881_27 e
example : tests check_2cdefc8ea881_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省民族乡保护和发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b75056e72
原文节选
第三十二条（节选）　国家机关及其工作人员在履行民族乡保护和发展职责中玩忽职守、滥用职权、徇私舞弊，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象及认定核对
-/
def check_ed8ac5f24ffd_32 : Rule :=
  ⟨"国家机关及其工作人员在履行民族乡保护和发展职责中玩忽职守、滥用职权、徇私舞弊，尚不构成犯罪的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_ed8ac5f24ffd_32 (e : Evidence) :
    inspectCase check_ed8ac5f24ffd_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ed8ac5f24ffd_32.situation = .yes ∧ e.responseScope check_ed8ac5f24ffd_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ed8ac5f24ffd_32.branch e = .yes ∧
    e.record check_ed8ac5f24ffd_32.branch check_ed8ac5f24ffd_32.response = .yes :=
  documented_iff check_ed8ac5f24ffd_32 e
example : tests check_ed8ac5f24ffd_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe9429f2edf
原文节选
第五十一条（节选）　住房和城乡建设行政主管部门及其他有关部门工作人员在民用建筑节能与绿色建筑发展工作中玩忽职守、徇私舞弊、滥用职权，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人依法给予行政处分。
处分对象及认定核对
-/
def check_0149c14be79d_51 : Rule :=
  ⟨"住房和城乡建设行政主管部门及其他有关部门工作人员在民用建筑节能与绿色建筑发展工作中玩忽职守、徇私舞弊、滥用职权，尚不构成犯罪的", "对直接负责的主管人员和其他直接责任人依法给予行政处分", .discipline⟩
theorem rule_0149c14be79d_51 (e : Evidence) :
    inspectCase check_0149c14be79d_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0149c14be79d_51.situation = .yes ∧ e.responseScope check_0149c14be79d_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0149c14be79d_51.branch e = .yes ∧
    e.record check_0149c14be79d_51.branch check_0149c14be79d_51.response = .yes :=
  documented_iff check_0149c14be79d_51 e
example : tests check_0149c14be79d_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe9429f2edf
原文节选
第五十二条（节选）　违反本条例规定的其他违法行为，按照有关法律、法规的规定予以处罚。
处理依据转引核对
-/
def check_0149c14be79d_52 : Rule :=
  ⟨"违反本条例规定的其他违法行为", "按照有关法律、法规的规定予以处罚", .refer⟩
theorem rule_0149c14be79d_52 (e : Evidence) :
    inspectCase check_0149c14be79d_52 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0149c14be79d_52.situation = .yes ∧ e.responseScope check_0149c14be79d_52.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0149c14be79d_52.branch e = .yes ∧
    e.record check_0149c14be79d_52.branch check_0149c14be79d_52.response = .yes :=
  documented_iff check_0149c14be79d_52 e
example : tests check_0149c14be79d_52 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《贵州省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d116ba047119c
原文节选
第五十四条（节选）　违反本条例规定的其他行为，依照有关法律、法规规定予以处罚。
处理依据转引核对
-/
def check_c16980c9bd82_54 : Rule :=
  ⟨"违反本条例规定的其他行为", "依照有关法律、法规规定予以处罚", .refer⟩
theorem rule_c16980c9bd82_54 (e : Evidence) :
    inspectCase check_c16980c9bd82_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c16980c9bd82_54.situation = .yes ∧ e.responseScope check_c16980c9bd82_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c16980c9bd82_54.branch e = .yes ∧
    e.record check_c16980c9bd82_54.branch check_c16980c9bd82_54.response = .yes :=
  documented_iff check_c16980c9bd82_54 e
example : tests check_c16980c9bd82_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《贵州省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae26c8414fb
原文节选
第四十五条（节选）　违反本条例规定的其他行为，按照相关法律、法规的规定处罚。
处理依据转引核对
-/
def check_3fbbf88a4ed3_45 : Rule :=
  ⟨"违反本条例规定的其他行为", "按照相关法律、法规的规定处罚", .refer⟩
theorem rule_3fbbf88a4ed3_45 (e : Evidence) :
    inspectCase check_3fbbf88a4ed3_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3fbbf88a4ed3_45.situation = .yes ∧ e.responseScope check_3fbbf88a4ed3_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3fbbf88a4ed3_45.branch e = .yes ∧
    e.record check_3fbbf88a4ed3_45.branch check_3fbbf88a4ed3_45.response = .yes :=
  documented_iff check_3fbbf88a4ed3_45 e
example : tests check_3fbbf88a4ed3_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《贵州省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ae027b65ee1
原文节选
第五十一条（节选）　国家机关及其工作人员未按照本条例履行职责或者有其他滥用职权、玩忽职守、徇私舞弊行为，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象及认定核对
-/
def check_0b4121f8d584_51 : Rule :=
  ⟨"国家机关及其工作人员未按照本条例履行职责或者有其他滥用职权、玩忽职守、徇私舞弊行为，尚不构成犯罪的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_0b4121f8d584_51 (e : Evidence) :
    inspectCase check_0b4121f8d584_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0b4121f8d584_51.situation = .yes ∧ e.responseScope check_0b4121f8d584_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0b4121f8d584_51.branch e = .yes ∧
    e.record check_0b4121f8d584_51.branch check_0b4121f8d584_51.response = .yes :=
  documented_iff check_0b4121f8d584_51 e
example : tests check_0b4121f8d584_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省河道条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aec339e5140
原文节选
第四十九条（节选）　国家机关及其工作人员玩忽职守、滥用职权、徇私舞弊，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象及认定核对
-/
def check_e26f067e61cc_49 : Rule :=
  ⟨"国家机关及其工作人员玩忽职守、滥用职权、徇私舞弊，尚不构成犯罪的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_e26f067e61cc_49 (e : Evidence) :
    inspectCase check_e26f067e61cc_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e26f067e61cc_49.situation = .yes ∧ e.responseScope check_e26f067e61cc_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e26f067e61cc_49.branch e = .yes ∧
    e.record check_e26f067e61cc_49.branch check_e26f067e61cc_49.response = .yes :=
  documented_iff check_e26f067e61cc_49 e
example : tests check_e26f067e61cc_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2fa50ff734c
原文节选
第四十九条（节选）　违反本条例第十七条第一款规定，未取得测绘资质证书，擅自从事测绘活动的，责令停止违法行为，没收违法所得和测绘成果，并处测绘约定报酬一倍以上二倍以下的罚款；情节严重的，没收测绘工具。
责令事项及前提核对
-/
def check_67148e06e594_49 : Rule :=
  ⟨"违反本条例第十七条第一款规定，未取得测绘资质证书，擅自从事测绘活动的", "责令停止违法行为，没收违法所得和测绘成果，并处测绘约定报酬一倍以上二倍以下的罚款", .rectify⟩
theorem rule_67148e06e594_49 (e : Evidence) :
    inspectCase check_67148e06e594_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_67148e06e594_49.situation = .yes ∧ e.responseScope check_67148e06e594_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_67148e06e594_49.branch e = .yes ∧
    e.record check_67148e06e594_49.branch check_67148e06e594_49.response = .yes :=
  documented_iff check_67148e06e594_49 e
example : tests check_67148e06e594_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《贵州省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2fa50ff734c
原文节选
第五十一条（节选）　县级以上人民政府自然资源主管部门或者其他有关部门工作人员未按照本条例规定履行职责或者有其他滥用职权、玩忽职守、徇私舞弊行为，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象及认定核对
-/
def check_67148e06e594_51 : Rule :=
  ⟨"县级以上人民政府自然资源主管部门或者其他有关部门工作人员未按照本条例规定履行职责或者有其他滥用职权、玩忽职守、徇私舞弊行为，尚不构成犯罪的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_67148e06e594_51 (e : Evidence) :
    inspectCase check_67148e06e594_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_67148e06e594_51.situation = .yes ∧ e.responseScope check_67148e06e594_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_67148e06e594_51.branch e = .yes ∧
    e.record check_67148e06e594_51.branch check_67148e06e594_51.response = .yes :=
  documented_iff check_67148e06e594_51 e
example : tests check_67148e06e594_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efc8467a24f4d
原文节选
第六十条（节选）　国家机关及其工作人员未按照本条例履行职责或者有其他滥用职权、玩忽职守、徇私舞弊行为，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象及认定核对
-/
def check_e89378e5bdcf_60 : Rule :=
  ⟨"国家机关及其工作人员未按照本条例履行职责或者有其他滥用职权、玩忽职守、徇私舞弊行为，尚不构成犯罪的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_e89378e5bdcf_60 (e : Evidence) :
    inspectCase check_e89378e5bdcf_60 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e89378e5bdcf_60.situation = .yes ∧ e.responseScope check_e89378e5bdcf_60.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e89378e5bdcf_60.branch e = .yes ∧
    e.record check_e89378e5bdcf_60.branch check_e89378e5bdcf_60.response = .yes :=
  documented_iff check_e89378e5bdcf_60 e
example : tests check_e89378e5bdcf_60 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a3da75418da
原文节选
第七十六条（节选）　县级以上人民政府住房和城乡建设主管部门、街道办事处或者乡镇人民政府及其工作人员，未依照本条例规定履行工作职责，或者滥用职权、玩忽职守、徇私舞弊尚不构成犯罪的，由本级人民政府或者上一级人民政府有关部门责令改正，通报批评；对直接负责的主管人员和其他直接责任人员依法给予处分。
责令事项及前提核对
-/
def check_6294190bf7d2_76 : Rule :=
  ⟨"县级以上人民政府住房和城乡建设主管部门、街道办事处或者乡镇人民政府及其工作人员，未依照本条例规定履行工作职责，或者滥用职权、玩忽职守、徇私舞弊尚不构成犯罪的", "由本级人民政府或者上一级人民政府有关部门责令改正，通报批评", .rectify⟩
theorem rule_6294190bf7d2_76 (e : Evidence) :
    inspectCase check_6294190bf7d2_76 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6294190bf7d2_76.situation = .yes ∧ e.responseScope check_6294190bf7d2_76.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6294190bf7d2_76.branch e = .yes ∧
    e.record check_6294190bf7d2_76.branch check_6294190bf7d2_76.response = .yes :=
  documented_iff check_6294190bf7d2_76 e
example : tests check_6294190bf7d2_76 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《贵州省电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d1d111cc6
原文节选
第七十四条（节选）　国家机关及其工作人员在电梯管理工作中不依法履行职责，玩忽职守、滥用职权、徇私舞弊，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象及认定核对
-/
def check_66b9ba44518c_74 : Rule :=
  ⟨"国家机关及其工作人员在电梯管理工作中不依法履行职责，玩忽职守、滥用职权、徇私舞弊，尚不构成犯罪的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_66b9ba44518c_74 (e : Evidence) :
    inspectCase check_66b9ba44518c_74 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_66b9ba44518c_74.situation = .yes ∧ e.responseScope check_66b9ba44518c_74.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_66b9ba44518c_74.branch e = .yes ∧
    e.record check_66b9ba44518c_74.branch check_66b9ba44518c_74.response = .yes :=
  documented_iff check_66b9ba44518c_74 e
example : tests check_66b9ba44518c_74 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省畜禽遗传资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196143e131f20dd
原文节选
第二十六条（节选）　国家机关及其工作人员未按照本条例履行职责或者有其他滥用职权、玩忽职守、徇私舞弊行为，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象及认定核对
-/
def check_41498039b0bb_26 : Rule :=
  ⟨"国家机关及其工作人员未按照本条例履行职责或者有其他滥用职权、玩忽职守、徇私舞弊行为，尚不构成犯罪的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_41498039b0bb_26 (e : Evidence) :
    inspectCase check_41498039b0bb_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_41498039b0bb_26.situation = .yes ∧ e.responseScope check_41498039b0bb_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_41498039b0bb_26.branch e = .yes ∧
    e.record check_41498039b0bb_26.branch check_41498039b0bb_26.response = .yes :=
  documented_iff check_41498039b0bb_26 e
example : tests check_41498039b0bb_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省矿产资源条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196137e9c6e4ba2
原文节选
第五十三条（节选）　县级以上人民政府自然资源主管部门和其他有关部门工作人员在矿产资源勘查、开采、矿区生态修复等活动的监督管理工作中滥用职权、玩忽职守、徇私舞弊，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象及认定核对
-/
def check_7d8b127ab40a_53 : Rule :=
  ⟨"县级以上人民政府自然资源主管部门和其他有关部门工作人员在矿产资源勘查、开采、矿区生态修复等活动的监督管理工作中滥用职权、玩忽职守、徇私舞弊，尚不构成犯罪的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_7d8b127ab40a_53 (e : Evidence) :
    inspectCase check_7d8b127ab40a_53 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7d8b127ab40a_53.situation = .yes ∧ e.responseScope check_7d8b127ab40a_53.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7d8b127ab40a_53.branch e = .yes ∧
    e.record check_7d8b127ab40a_53.branch check_7d8b127ab40a_53.response = .yes :=
  documented_iff check_7d8b127ab40a_53 e
example : tests check_7d8b127ab40a_53 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601838c393764621c
原文节选
第三十一条（节选）　国家工作人员在社会科学普及工作中滥用职权、玩忽职守、徇私舞弊，尚不构成犯罪的，依法给予处分。
处分对象及认定核对
-/
def check_fe6b11dfd193_31 : Rule :=
  ⟨"国家工作人员在社会科学普及工作中滥用职权、玩忽职守、徇私舞弊，尚不构成犯罪的", "依法给予处分", .discipline⟩
theorem rule_fe6b11dfd193_31 (e : Evidence) :
    inspectCase check_fe6b11dfd193_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fe6b11dfd193_31.situation = .yes ∧ e.responseScope check_fe6b11dfd193_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fe6b11dfd193_31.branch e = .yes ∧
    e.record check_fe6b11dfd193_31.branch check_fe6b11dfd193_31.response = .yes :=
  documented_iff check_fe6b11dfd193_31 e
example : tests check_fe6b11dfd193_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601838c393764621c
原文节选
第三十二条（节选）　违反本条例第三十条第一款规定，尚不构成犯罪的，由有关部门责令其归还或者限期改正；对直接负责的主管人员和其他直接责任人员依法给予处分。
责令事项及前提核对
-/
def check_fe6b11dfd193_32 : Rule :=
  ⟨"违反本条例第三十条第一款规定，尚不构成犯罪的", "由有关部门责令其归还或者限期改正", .rectify⟩
theorem rule_fe6b11dfd193_32 (e : Evidence) :
    inspectCase check_fe6b11dfd193_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fe6b11dfd193_32.situation = .yes ∧ e.responseScope check_fe6b11dfd193_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fe6b11dfd193_32.branch e = .yes ∧
    e.record check_fe6b11dfd193_32.branch check_fe6b11dfd193_32.response = .yes :=
  documented_iff check_fe6b11dfd193_32 e
example : tests check_fe6b11dfd193_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《贵州省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d597631493
原文节选
第三十条（节选）　以科普为名进行有损社会公共利益的活动，扰乱社会秩序或者骗取财物，尚不构成犯罪的，依法予以处罚。
处罚条件及认定核对
-/
def check_6256590e2fc5_30 : Rule :=
  ⟨"以科普为名进行有损社会公共利益的活动，扰乱社会秩序或者骗取财物，尚不构成犯罪的", "依法予以处罚", .impose⟩
theorem rule_6256590e2fc5_30 (e : Evidence) :
    inspectCase check_6256590e2fc5_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6256590e2fc5_30.situation = .yes ∧ e.responseScope check_6256590e2fc5_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6256590e2fc5_30.branch e = .yes ∧
    e.record check_6256590e2fc5_30.branch check_6256590e2fc5_30.response = .yes :=
  documented_iff check_6256590e2fc5_30 e
example : tests check_6256590e2fc5_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省红十字会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce352d0e2d
原文节选
第二十一条（节选）　红十字会及其工作人员违反本条例规定，侵占、截留、挪用、私分捐赠款物以及不正确履行职责或者严重不负责任造成较大经济损失，尚未构成犯罪的，依据有关规定给予相应处分。
处理依据转引核对
-/
def check_3f23b75b7416_21 : Rule :=
  ⟨"红十字会及其工作人员违反本条例规定，侵占、截留、挪用、私分捐赠款物以及不正确履行职责或者严重不负责任造成较大经济损失，尚未构成犯罪的", "依据有关规定给予相应处分", .refer⟩
theorem rule_3f23b75b7416_21 (e : Evidence) :
    inspectCase check_3f23b75b7416_21 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3f23b75b7416_21.situation = .yes ∧ e.responseScope check_3f23b75b7416_21.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3f23b75b7416_21.branch e = .yes ∧
    e.record check_3f23b75b7416_21.branch check_3f23b75b7416_21.response = .yes :=
  documented_iff check_3f23b75b7416_21 e
example : tests check_3f23b75b7416_21 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《贵州省红枫湖百花湖水资源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ae337935f0d
原文节选
第三十六条（节选）　违反本条例规定的单位和个人，可以由有关部门对直接负责的主管人员和其他直接责任人员，依法给予处分。
处分对象及认定核对
-/
def check_cc8208665eda_36 : Rule :=
  ⟨"违反本条例规定的单位和个人", "可以由有关部门对直接负责的主管人员和其他直接责任人员，依法给予处分", .discipline⟩
theorem rule_cc8208665eda_36 (e : Evidence) :
    inspectCase check_cc8208665eda_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cc8208665eda_36.situation = .yes ∧ e.responseScope check_cc8208665eda_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cc8208665eda_36.branch e = .yes ∧
    e.record check_cc8208665eda_36.branch check_cc8208665eda_36.response = .yes :=
  documented_iff check_cc8208665eda_36 e
example : tests check_cc8208665eda_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省红枫湖百花湖水资源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ae337935f0d
原文节选
第三十七条（节选）　违反本条例其他规定的，依照有关法律、法规的规定处罚。
处理依据转引核对
-/
def check_cc8208665eda_37 : Rule :=
  ⟨"违反本条例其他规定的", "依照有关法律、法规的规定处罚", .refer⟩
theorem rule_cc8208665eda_37 (e : Evidence) :
    inspectCase check_cc8208665eda_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cc8208665eda_37.situation = .yes ∧ e.responseScope check_cc8208665eda_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cc8208665eda_37.branch e = .yes ∧
    e.record check_cc8208665eda_37.branch check_cc8208665eda_37.response = .yes :=
  documented_iff check_cc8208665eda_37 e
example : tests check_cc8208665eda_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《贵州省绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116c27d91ca9
原文节选
第三十二条（节选）　违反本条例第十六条、第二十四条规定的，由所在地或者上级人民政府责令限期安排绿化资金并限期进行绿化。
责令事项及前提核对
-/
def check_e9f8a6ff89a5_32 : Rule :=
  ⟨"违反本条例第十六条、第二十四条规定的", "由所在地或者上级人民政府责令限期安排绿化资金并限期进行绿化", .rectify⟩
theorem rule_e9f8a6ff89a5_32 (e : Evidence) :
    inspectCase check_e9f8a6ff89a5_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e9f8a6ff89a5_32.situation = .yes ∧ e.responseScope check_e9f8a6ff89a5_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e9f8a6ff89a5_32.branch e = .yes ∧
    e.record check_e9f8a6ff89a5_32.branch check_e9f8a6ff89a5_32.response = .yes :=
  documented_iff check_e9f8a6ff89a5_32 e
example : tests check_e9f8a6ff89a5_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《贵州省绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116c27d91ca9
原文节选
第三十四条（节选）　违反本条例规定，滥用职权、玩忽职守、虚报浮夸、挪用资金、徇私舞弊，尚不构成犯罪的，由其所在的单位或者上级主管部门给予处分。
处分对象及认定核对
-/
def check_e9f8a6ff89a5_34 : Rule :=
  ⟨"违反本条例规定，滥用职权、玩忽职守、虚报浮夸、挪用资金、徇私舞弊，尚不构成犯罪的", "由其所在的单位或者上级主管部门给予处分", .discipline⟩
theorem rule_e9f8a6ff89a5_34 (e : Evidence) :
    inspectCase check_e9f8a6ff89a5_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e9f8a6ff89a5_34.situation = .yes ∧ e.responseScope check_e9f8a6ff89a5_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e9f8a6ff89a5_34.branch e = .yes ∧
    e.record check_e9f8a6ff89a5_34.branch check_e9f8a6ff89a5_34.response = .yes :=
  documented_iff check_e9f8a6ff89a5_34 e
example : tests check_e9f8a6ff89a5_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efca5b93536de
原文节选
第四十七条（节选）　教育行政部门、人力资源社会保障行政部门或者其他有关部门的工作人员违反本条例规定，滥用职权、玩忽职守、徇私舞弊，尚不构成犯罪的，依法给予处分。
处分对象及认定核对
-/
def check_9955a6bf07c3_47 : Rule :=
  ⟨"教育行政部门、人力资源社会保障行政部门或者其他有关部门的工作人员违反本条例规定，滥用职权、玩忽职守、徇私舞弊，尚不构成犯罪的", "依法给予处分", .discipline⟩
theorem rule_9955a6bf07c3_47 (e : Evidence) :
    inspectCase check_9955a6bf07c3_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9955a6bf07c3_47.situation = .yes ∧ e.responseScope check_9955a6bf07c3_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9955a6bf07c3_47.branch e = .yes ∧
    e.record check_9955a6bf07c3_47.branch check_9955a6bf07c3_47.response = .yes :=
  documented_iff check_9955a6bf07c3_47 e
example : tests check_9955a6bf07c3_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32909a719eb
原文节选
第四十条（节选）　县级以上人民政府水行政主管部门或者其他有关部门及其工作人员在节约用水工作中徇私舞弊、滥用职权、玩忽职守，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象及认定核对
-/
def check_ee156d4894e9_40 : Rule :=
  ⟨"县级以上人民政府水行政主管部门或者其他有关部门及其工作人员在节约用水工作中徇私舞弊、滥用职权、玩忽职守，尚不构成犯罪的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_ee156d4894e9_40 (e : Evidence) :
    inspectCase check_ee156d4894e9_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ee156d4894e9_40.situation = .yes ∧ e.responseScope check_ee156d4894e9_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ee156d4894e9_40.branch e = .yes ∧
    e.record check_ee156d4894e9_40.branch check_ee156d4894e9_40.response = .yes :=
  documented_iff check_ee156d4894e9_40 e
example : tests check_ee156d4894e9_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b32ad5230ac3
原文节选
第五十八条（节选）　各级人民政府及其有关部门工作人员在茶产业发展工作中玩忽职守、滥用职权、徇私舞弊的，由上级机关，主管部门，任免机关、单位或者监察机关对直接负责的主管人员和直接责任人员依法给予处分。
处分对象及认定核对
-/
def check_4d625032bfb3_58 : Rule :=
  ⟨"各级人民政府及其有关部门工作人员在茶产业发展工作中玩忽职守、滥用职权、徇私舞弊的", "由上级机关，主管部门，任免机关、单位或者监察机关对直接负责的主管人员和直接责任人员依法给予处分", .discipline⟩
theorem rule_4d625032bfb3_58 (e : Evidence) :
    inspectCase check_4d625032bfb3_58 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4d625032bfb3_58.situation = .yes ∧ e.responseScope check_4d625032bfb3_58.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4d625032bfb3_58.branch e = .yes ∧
    e.record check_4d625032bfb3_58.branch check_4d625032bfb3_58.response = .yes :=
  documented_iff check_4d625032bfb3_58 e
example : tests check_4d625032bfb3_58 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d071a1cbd
原文节选
第三十六条（节选）　损坏、丢失送检计量器具或者给委托方造成其他损失的，依法承担赔偿责任；情节严重的，给予直接责任人员处分。
赔偿和致损归属核对
-/
def check_ecb8dece76b6_36 : Rule :=
  ⟨"损坏、丢失送检计量器具或者给委托方造成其他损失的", "依法承担赔偿责任", .compensate⟩
theorem rule_ecb8dece76b6_36 (e : Evidence) :
    inspectCase check_ecb8dece76b6_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ecb8dece76b6_36.situation = .yes ∧ e.responseScope check_ecb8dece76b6_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ecb8dece76b6_36.branch e = .yes ∧
    e.record check_ecb8dece76b6_36.branch check_ecb8dece76b6_36.response = .yes :=
  documented_iff check_ecb8dece76b6_36 e
example : tests check_ecb8dece76b6_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《贵州省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d071a1cbd
原文节选
第三十七条（节选）　市场监督管理部门工作人员滥用职权、徇私舞弊、玩忽职守、索贿受贿，尚不构成犯罪的，依法给予处分。
处分对象及认定核对
-/
def check_ecb8dece76b6_37 : Rule :=
  ⟨"市场监督管理部门工作人员滥用职权、徇私舞弊、玩忽职守、索贿受贿，尚不构成犯罪的", "依法给予处分", .discipline⟩
theorem rule_ecb8dece76b6_37 (e : Evidence) :
    inspectCase check_ecb8dece76b6_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ecb8dece76b6_37.situation = .yes ∧ e.responseScope check_ecb8dece76b6_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ecb8dece76b6_37.branch e = .yes ∧
    e.record check_ecb8dece76b6_37.branch check_ecb8dece76b6_37.response = .yes :=
  documented_iff check_ecb8dece76b6_37 e
example : tests check_ecb8dece76b6_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d11636d971c55
原文节选
第六十六条（节选）　擅自改变机动车已登记结构、构造、特征或者改变机动车型号、发动机号、车架号、车辆识别代号的，责令恢复原状，可并处以1000元罚款。
责令事项及前提核对
-/
def check_38af5d638033_66 : Rule :=
  ⟨"擅自改变机动车已登记结构、构造、特征或者改变机动车型号、发动机号、车架号、车辆识别代号的", "责令恢复原状，可并处以1000元罚款", .rectify⟩
theorem rule_38af5d638033_66 (e : Evidence) :
    inspectCase check_38af5d638033_66 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_38af5d638033_66.situation = .yes ∧ e.responseScope check_38af5d638033_66.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_38af5d638033_66.branch e = .yes ∧
    e.record check_38af5d638033_66.branch check_38af5d638033_66.response = .yes :=
  documented_iff check_38af5d638033_66 e
example : tests check_38af5d638033_66 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《贵州省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d11636d971c55
原文节选
第六十七条（节选）　单位或者个人销售、使用报废机动车及其零部件，尚不构成犯罪的，由有关部门依法予以处罚。
处罚条件及认定核对
-/
def check_38af5d638033_67 : Rule :=
  ⟨"单位或者个人销售、使用报废机动车及其零部件，尚不构成犯罪的", "由有关部门依法予以处罚", .impose⟩
theorem rule_38af5d638033_67 (e : Evidence) :
    inspectCase check_38af5d638033_67 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_38af5d638033_67.situation = .yes ∧ e.responseScope check_38af5d638033_67.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_38af5d638033_67.branch e = .yes ∧
    e.record check_38af5d638033_67.branch check_38af5d638033_67.response = .yes :=
  documented_iff check_38af5d638033_67 e
example : tests check_38af5d638033_67 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d11636d971c55
原文节选
第六十九条（节选）　违反本条例第十条第二款、第二十七条、第三十条、第三十三条规定的，对机动车驾驶人处以100元罚款。
处罚条件及认定核对
-/
def check_38af5d638033_69 : Rule :=
  ⟨"违反本条例第十条第二款、第二十七条、第三十条、第三十三条规定的", "对机动车驾驶人处以100元罚款", .impose⟩
theorem rule_38af5d638033_69 (e : Evidence) :
    inspectCase check_38af5d638033_69 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_38af5d638033_69.situation = .yes ∧ e.responseScope check_38af5d638033_69.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_38af5d638033_69.branch e = .yes ∧
    e.record check_38af5d638033_69.branch check_38af5d638033_69.response = .yes :=
  documented_iff check_38af5d638033_69 e
example : tests check_38af5d638033_69 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d11636d971c55
原文节选
第七十条（节选）　违反本条例第九条、第二十九条规定的，处以50元罚款。
处罚条件及认定核对
-/
def check_38af5d638033_70 : Rule :=
  ⟨"违反本条例第九条、第二十九条规定的", "处以50元罚款", .impose⟩
theorem rule_38af5d638033_70 (e : Evidence) :
    inspectCase check_38af5d638033_70 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_38af5d638033_70.situation = .yes ∧ e.responseScope check_38af5d638033_70.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_38af5d638033_70.branch e = .yes ∧
    e.record check_38af5d638033_70.branch check_38af5d638033_70.response = .yes :=
  documented_iff check_38af5d638033_70 e
example : tests check_38af5d638033_70 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省道路交通安全违法行为罚款规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ccb1300d00
原文节选
第十三条（节选）　驾驶非机动车违反交通管制的规定强行通行，不听劝阻的，处以200元罚款。
处罚条件及认定核对
-/
def check_7470114e96e0_13 : Rule :=
  ⟨"驾驶非机动车违反交通管制的规定强行通行，不听劝阻的", "处以200元罚款", .impose⟩
theorem rule_7470114e96e0_13 (e : Evidence) :
    inspectCase check_7470114e96e0_13 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7470114e96e0_13.situation = .yes ∧ e.responseScope check_7470114e96e0_13.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7470114e96e0_13.branch e = .yes ∧
    e.record check_7470114e96e0_13.branch check_7470114e96e0_13.response = .yes :=
  documented_iff check_7470114e96e0_13 e
example : tests check_7470114e96e0_13 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省道路交通安全违法行为罚款规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ccb1300d00
原文节选
第二十一条（节选）　公路客运车辆违反规定载货的，处以500元罚款。
处罚条件及认定核对
-/
def check_7470114e96e0_21 : Rule :=
  ⟨"公路客运车辆违反规定载货的", "处以500元罚款", .impose⟩
theorem rule_7470114e96e0_21 (e : Evidence) :
    inspectCase check_7470114e96e0_21 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7470114e96e0_21.situation = .yes ∧ e.responseScope check_7470114e96e0_21.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7470114e96e0_21.branch e = .yes ∧
    e.record check_7470114e96e0_21.branch check_7470114e96e0_21.response = .yes :=
  documented_iff check_7470114e96e0_21 e
example : tests check_7470114e96e0_21 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省道路交通安全违法行为罚款规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ccb1300d00
原文节选
第二十四条（节选）　机动车不按规定投保机动车第三者责任险的，处以依照规定投保最低责任限额应当缴纳的保险费的２倍罚款。
处罚条件及认定核对
-/
def check_7470114e96e0_24 : Rule :=
  ⟨"机动车不按规定投保机动车第三者责任险的", "处以依照规定投保最低责任限额应当缴纳的保险费的２倍罚款", .impose⟩
theorem rule_7470114e96e0_24 (e : Evidence) :
    inspectCase check_7470114e96e0_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7470114e96e0_24.situation = .yes ∧ e.responseScope check_7470114e96e0_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7470114e96e0_24.branch e = .yes ∧
    e.record check_7470114e96e0_24.branch check_7470114e96e0_24.response = .yes :=
  documented_iff check_7470114e96e0_24 e
example : tests check_7470114e96e0_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省道路交通安全违法行为罚款规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ccb1300d00
原文节选
第二十六条（节选）　在高速公路匝道上、加速车道上、减速车道上超车、不按照规定车道行驶或者保持行车间距的，处以150元罚款。
处罚条件及认定核对
-/
def check_7470114e96e0_26 : Rule :=
  ⟨"在高速公路匝道上、加速车道上、减速车道上超车、不按照规定车道行驶或者保持行车间距的", "处以150元罚款", .impose⟩
theorem rule_7470114e96e0_26 (e : Evidence) :
    inspectCase check_7470114e96e0_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7470114e96e0_26.situation = .yes ∧ e.responseScope check_7470114e96e0_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7470114e96e0_26.branch e = .yes ∧
    e.record check_7470114e96e0_26.branch check_7470114e96e0_26.response = .yes :=
  documented_iff check_7470114e96e0_26 e
example : tests check_7470114e96e0_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1164fff41c67
原文节选
第五十五条（节选）　交通运输行政主管部门、道路运输管理机构的工作人员违反本条例规定，滥用职权、玩忽职守、徇私舞弊、索贿受贿，尚不构成犯罪的，依法给予行政处分。
处分对象及认定核对
-/
def check_af7c70afe5e8_55 : Rule :=
  ⟨"交通运输行政主管部门、道路运输管理机构的工作人员违反本条例规定，滥用职权、玩忽职守、徇私舞弊、索贿受贿，尚不构成犯罪的", "依法给予行政处分", .discipline⟩
theorem rule_af7c70afe5e8_55 (e : Evidence) :
    inspectCase check_af7c70afe5e8_55 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_af7c70afe5e8_55.situation = .yes ∧ e.responseScope check_af7c70afe5e8_55.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_af7c70afe5e8_55.branch e = .yes ∧
    e.record check_af7c70afe5e8_55.branch check_af7c70afe5e8_55.response = .yes :=
  documented_iff check_af7c70afe5e8_55 e
example : tests check_af7c70afe5e8_55 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b11d604a61f61
原文节选
第五十四条（节选）　违反本条例规定的其他违法行为，按照有关法律、法规的规定处罚。
处理依据转引核对
-/
def check_9f258ebe6e1e_54 : Rule :=
  ⟨"违反本条例规定的其他违法行为", "按照有关法律、法规的规定处罚", .refer⟩
theorem rule_9f258ebe6e1e_54 (e : Evidence) :
    inspectCase check_9f258ebe6e1e_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9f258ebe6e1e_54.situation = .yes ∧ e.responseScope check_9f258ebe6e1e_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9f258ebe6e1e_54.branch e = .yes ∧
    e.record check_9f258ebe6e1e_54.branch check_9f258ebe6e1e_54.response = .yes :=
  documented_iff check_9f258ebe6e1e_54 e
example : tests check_9f258ebe6e1e_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《贵州省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b11d604a61f61
原文节选
第五十五条（节选）　邮政管理部门工作人员违反本条例规定，在监督管理工作中滥用职权、玩忽职守、徇私舞弊，尚不构成犯罪的，依法给予处分。
处分对象及认定核对
-/
def check_9f258ebe6e1e_55 : Rule :=
  ⟨"邮政管理部门工作人员违反本条例规定，在监督管理工作中滥用职权、玩忽职守、徇私舞弊，尚不构成犯罪的", "依法给予处分", .discipline⟩
theorem rule_9f258ebe6e1e_55 (e : Evidence) :
    inspectCase check_9f258ebe6e1e_55 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9f258ebe6e1e_55.situation = .yes ∧ e.responseScope check_9f258ebe6e1e_55.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9f258ebe6e1e_55.branch e = .yes ∧
    e.record check_9f258ebe6e1e_55.branch check_9f258ebe6e1e_55.response = .yes :=
  documented_iff check_9f258ebe6e1e_55 e
example : tests check_9f258ebe6e1e_55 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117ec9357d72
原文节选
第三十九条（节选）　国家机关及其工作人员未按照本条例履行职责或者有其他滥用职权、玩忽职守、徇私舞弊等不依法履行职责的行为，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象及认定核对
-/
def check_e5c89c2fbe26_39 : Rule :=
  ⟨"国家机关及其工作人员未按照本条例履行职责或者有其他滥用职权、玩忽职守、徇私舞弊等不依法履行职责的行为，尚不构成犯罪的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_e5c89c2fbe26_39 (e : Evidence) :
    inspectCase check_e5c89c2fbe26_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e5c89c2fbe26_39.situation = .yes ∧ e.responseScope check_e5c89c2fbe26_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e5c89c2fbe26_39.branch e = .yes ∧
    e.record check_e5c89c2fbe26_39.branch check_e5c89c2fbe26_39.response = .yes :=
  documented_iff check_e5c89c2fbe26_39 e
example : tests check_e5c89c2fbe26_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省长征国家文化公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017ce913fb633634
原文节选
第四十九条（节选）　国家机关及其工作人员在长征国家文化公园保护、建设、利用和管理中挪用资金、徇私舞弊、滥用职权、玩忽职守，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象及认定核对
-/
def check_19b0f537fac5_49 : Rule :=
  ⟨"国家机关及其工作人员在长征国家文化公园保护、建设、利用和管理中挪用资金、徇私舞弊、滥用职权、玩忽职守，尚不构成犯罪的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_19b0f537fac5_49 (e : Evidence) :
    inspectCase check_19b0f537fac5_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_19b0f537fac5_49.situation = .yes ∧ e.responseScope check_19b0f537fac5_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_19b0f537fac5_49.branch e = .yes ∧
    e.record check_19b0f537fac5_49.branch check_19b0f537fac5_49.response = .yes :=
  documented_iff check_19b0f537fac5_49 e
example : tests check_19b0f537fac5_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf86a960549f
原文节选
第四十条（节选）　违反本条例第十五条规定的，由县级以上人民政府水行政部门责令其停止违法行为，限期恢复原状或者采取其他补救措施；逾期不恢复原状或者未采取其他补救措施的，代为恢复原状或者采取其他补救措施，所需费用由违法者承担，可以处以5000元以上５万元以下罚款。
责令事项及前提核对
-/
def check_a817a50ad380_40 : Rule :=
  ⟨"违反本条例第十五条规定的", "由县级以上人民政府水行政部门责令其停止违法行为，限期恢复原状或者采取其他补救措施", .rectify⟩
theorem rule_a817a50ad380_40 (e : Evidence) :
    inspectCase check_a817a50ad380_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a817a50ad380_40.situation = .yes ∧ e.responseScope check_a817a50ad380_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a817a50ad380_40.branch e = .yes ∧
    e.record check_a817a50ad380_40.branch check_a817a50ad380_40.response = .yes :=
  documented_iff check_a817a50ad380_40 e
example : tests check_a817a50ad380_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《贵州省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c1b766f2b
原文节选
第四十七条（节选）　县级以上人民政府文化主管部门和其他有关部门的工作人员在非物质文化遗产保护工作中玩忽职守、滥用职权、徇私舞弊，以及在进行非物质文化遗产调查时侵犯被调查对象风俗习惯，造成严重后果，尚不构成犯罪的，依法给予行政处分。
处分对象及认定核对
-/
def check_7fb59c48724e_47 : Rule :=
  ⟨"县级以上人民政府文化主管部门和其他有关部门的工作人员在非物质文化遗产保护工作中玩忽职守、滥用职权、徇私舞弊，以及在进行非物质文化遗产调查时侵犯被调查对象风俗习惯，造成严重后果，尚不构成犯罪的", "依法给予行政处分", .discipline⟩
theorem rule_7fb59c48724e_47 (e : Evidence) :
    inspectCase check_7fb59c48724e_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7fb59c48724e_47.situation = .yes ∧ e.responseScope check_7fb59c48724e_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7fb59c48724e_47.branch e = .yes ∧
    e.record check_7fb59c48724e_47.branch check_7fb59c48724e_47.response = .yes :=
  documented_iff check_7fb59c48724e_47 e
example : tests check_7fb59c48724e_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a444a6d2a
原文节选
第四十七条（节选）　违反本条例规定的其他行为，依照《中华人民共和国预算法》和有关法律、法规的规定予以处罚。
处理依据转引核对
-/
def check_143ab9313683_47 : Rule :=
  ⟨"违反本条例规定的其他行为", "依照《中华人民共和国预算法》和有关法律、法规的规定予以处罚", .refer⟩
theorem rule_143ab9313683_47 (e : Evidence) :
    inspectCase check_143ab9313683_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_143ab9313683_47.situation = .yes ∧ e.responseScope check_143ab9313683_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_143ab9313683_47.branch e = .yes ∧
    e.record check_143ab9313683_47.branch check_143ab9313683_47.response = .yes :=
  documented_iff check_143ab9313683_47 e
example : tests check_143ab9313683_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《贵州省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cd0b830da3
原文节选
第二十九条（节选）　负有预防未成年人犯罪工作职责的有关机关、单位、组织或者人员违反本条例规定，由上级机关，主管部门，任免机关、单位或者监察机关责令改正；情节严重的，对直接负责的主管人员和其他责任人员依法给予处分。
责令事项及前提核对
-/
def check_6cdc7d1cd61b_29 : Rule :=
  ⟨"负有预防未成年人犯罪工作职责的有关机关、单位、组织或者人员违反本条例规定", "由上级机关，主管部门，任免机关、单位或者监察机关责令改正", .rectify⟩
theorem rule_6cdc7d1cd61b_29 (e : Evidence) :
    inspectCase check_6cdc7d1cd61b_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6cdc7d1cd61b_29.situation = .yes ∧ e.responseScope check_6cdc7d1cd61b_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6cdc7d1cd61b_29.branch e = .yes ∧
    e.record check_6cdc7d1cd61b_29.branch check_6cdc7d1cd61b_29.response = .yes :=
  documented_iff check_6cdc7d1cd61b_29 e
example : tests check_6cdc7d1cd61b_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《贵州省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300dd4a3d474b
原文节选
第五十八条（节选）　违反本条例规定，行政机关工作人员、风景名胜区管理机构工作人员滥用职权、玩忽职守、徇私舞弊，尚不构成犯罪的，依法给予行政处分。
处分对象及认定核对
-/
def check_5398ec2875e1_58 : Rule :=
  ⟨"违反本条例规定，行政机关工作人员、风景名胜区管理机构工作人员滥用职权、玩忽职守、徇私舞弊，尚不构成犯罪的", "依法给予行政处分", .discipline⟩
theorem rule_5398ec2875e1_58 (e : Evidence) :
    inspectCase check_5398ec2875e1_58 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5398ec2875e1_58.situation = .yes ∧ e.responseScope check_5398ec2875e1_58.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5398ec2875e1_58.branch e = .yes ∧
    e.record check_5398ec2875e1_58.branch check_5398ec2875e1_58.response = .yes :=
  documented_iff check_5398ec2875e1_58 e
example : tests check_5398ec2875e1_58 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1167b31a1173
原文节选
第五十五条（节选）　违反本条例规定的，由高速公路管理机构或者其他有关部门依法予以处罚。
处罚条件及认定核对
-/
def check_286b61528f3a_55 : Rule :=
  ⟨"违反本条例规定的", "由高速公路管理机构或者其他有关部门依法予以处罚", .impose⟩
theorem rule_286b61528f3a_55 (e : Evidence) :
    inspectCase check_286b61528f3a_55 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_286b61528f3a_55.situation = .yes ∧ e.responseScope check_286b61528f3a_55.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_286b61528f3a_55.branch e = .yes ∧
    e.record check_286b61528f3a_55.branch check_286b61528f3a_55.response = .yes :=
  documented_iff check_286b61528f3a_55 e
example : tests check_286b61528f3a_55 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1167b31a1173
原文节选
第五十八条（节选）　高速公路经营者未按照规定统一解缴车辆通行费的，责令其立即解缴，并从应当解缴之日起，按日处以应缴车辆通行费百分之三的罚款。
责令事项及前提核对
-/
def check_286b61528f3a_58 : Rule :=
  ⟨"高速公路经营者未按照规定统一解缴车辆通行费的", "责令其立即解缴，并从应当解缴之日起，按日处以应缴车辆通行费百分之三的罚款", .rectify⟩
theorem rule_286b61528f3a_58 (e : Evidence) :
    inspectCase check_286b61528f3a_58 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_286b61528f3a_58.situation = .yes ∧ e.responseScope check_286b61528f3a_58.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_286b61528f3a_58.branch e = .yes ∧
    e.record check_286b61528f3a_58.branch check_286b61528f3a_58.response = .yes :=
  documented_iff check_286b61528f3a_58 e
example : tests check_286b61528f3a_58 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《贵州省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1167b31a1173
原文节选
第六十二条（节选）　违反本条例规定，在高速公路上行驶的车辆，车货总体的外廓尺寸、轴荷或者总质量超过高速公路及其桥梁、隧道限定标准的，责令改正，可以处以三万元以下罚款。
责令事项及前提核对
-/
def check_286b61528f3a_62 : Rule :=
  ⟨"违反本条例规定，在高速公路上行驶的车辆，车货总体的外廓尺寸、轴荷或者总质量超过高速公路及其桥梁、隧道限定标准的", "责令改正，可以处以三万元以下罚款", .rectify⟩
theorem rule_286b61528f3a_62 (e : Evidence) :
    inspectCase check_286b61528f3a_62 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_286b61528f3a_62.situation = .yes ∧ e.responseScope check_286b61528f3a_62.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_286b61528f3a_62.branch e = .yes ∧
    e.record check_286b61528f3a_62.branch check_286b61528f3a_62.response = .yes :=
  documented_iff check_286b61528f3a_62 e
example : tests check_286b61528f3a_62 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
