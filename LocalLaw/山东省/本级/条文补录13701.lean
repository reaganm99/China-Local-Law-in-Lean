import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《山东省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce41c30e39
原文节选
第七十二条（节选）　适龄儿童、少年的父母或者其他法定监护人未按照本条例规定按时送适龄儿童、少年入学接受并完成义务教育的，由乡镇人民政府或者县（市、区）人民政府教育行政部门给予批评教育，责令限期改正。
责令事项及前提核对
-/
def check_98ff8c4e68c3_72 : Rule :=
  ⟨"适龄儿童、少年的父母或者其他法定监护人未按照本条例规定按时送适龄儿童、少年入学接受并完成义务教育的", "由乡镇人民政府或者县（市、区）人民政府教育行政部门给予批评教育，责令限期改正", .rectify⟩
theorem rule_98ff8c4e68c3_72 (e : Evidence) :
    inspectCase check_98ff8c4e68c3_72 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_98ff8c4e68c3_72.situation = .yes ∧ e.responseScope check_98ff8c4e68c3_72.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_98ff8c4e68c3_72.branch e = .yes ∧
    e.record check_98ff8c4e68c3_72.branch check_98ff8c4e68c3_72.response = .yes :=
  documented_iff check_98ff8c4e68c3_72 e
example : tests check_98ff8c4e68c3_72 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《山东省信息化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdfe2e42d15
原文节选
第三十九条（节选）　违反本条例规定，未取得资质证书或者超出资质等级许可范围承揽信息工程的，由县级以上人民政府有关部门依法给予处罚。
处罚条件及认定核对
-/
def check_e32593167a61_39 : Rule :=
  ⟨"违反本条例规定，未取得资质证书或者超出资质等级许可范围承揽信息工程的", "由县级以上人民政府有关部门依法给予处罚", .impose⟩
theorem rule_e32593167a61_39 (e : Evidence) :
    inspectCase check_e32593167a61_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e32593167a61_39.situation = .yes ∧ e.responseScope check_e32593167a61_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e32593167a61_39.branch e = .yes ∧
    e.record check_e32593167a61_39.branch check_e32593167a61_39.response = .yes :=
  documented_iff check_e32593167a61_39 e
example : tests check_e32593167a61_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山东省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017423e232ce6fac
原文节选
第三十二条（节选）　违反本条例规定的行为，依照《中华人民共和国道路交通安全法》《农业机械安全监督管理条例》等法律、行政法规的规定追究法律责任。
处理依据转引核对
-/
def check_cac238dd912a_32 : Rule :=
  ⟨"违反本条例规定的行为", "依照《中华人民共和国道路交通安全法》《农业机械安全监督管理条例》等法律、行政法规的规定追究法律责任", .refer⟩
theorem rule_cac238dd912a_32 (e : Evidence) :
    inspectCase check_cac238dd912a_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cac238dd912a_32.situation = .yes ∧ e.responseScope check_cac238dd912a_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cac238dd912a_32.branch e = .yes ∧
    e.record check_cac238dd912a_32.branch check_cac238dd912a_32.response = .yes :=
  documented_iff check_cac238dd912a_32 e
example : tests check_cac238dd912a_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《山东省农村可再生能源条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017423def9b76f91
原文节选
第三十二条（节选）　违反本条例规定，生产、销售国家明令淘汰或者质量不合格的农村可再生能源产品的，由市场监督管理部门依照国家有关法律、法规的规定处罚。
处罚条件及认定核对
-/
def check_32692cda7987_32 : Rule :=
  ⟨"违反本条例规定，生产、销售国家明令淘汰或者质量不合格的农村可再生能源产品的", "由市场监督管理部门依照国家有关法律、法规的规定处罚", .impose⟩
theorem rule_32692cda7987_32 (e : Evidence) :
    inspectCase check_32692cda7987_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_32692cda7987_32.situation = .yes ∧ e.responseScope check_32692cda7987_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_32692cda7987_32.branch e = .yes ∧
    e.record check_32692cda7987_32.branch check_32692cda7987_32.response = .yes :=
  documented_iff check_32692cda7987_32 e
example : tests check_32692cda7987_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山东省刘公岛甲午战争纪念地保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825f65f6868
原文节选
第二十条（节选）　故意损毁纪念地的纪念建筑物、遗址，或者过失损毁纪念地的纪念建筑物、遗址，造成严重后果以及违反本规定的其他行为构成犯罪的，由司法机关依法追究刑事责任。
追责前提及认定核对
-/
def check_7effc0f8ff6e_20 : Rule :=
  ⟨"故意损毁纪念地的纪念建筑物、遗址，或者过失损毁纪念地的纪念建筑物、遗址，造成严重后果以及违反本规定的其他行为构成犯罪的", "由司法机关依法追究刑事责任", .liability⟩
theorem rule_7effc0f8ff6e_20 (e : Evidence) :
    inspectCase check_7effc0f8ff6e_20 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7effc0f8ff6e_20.situation = .yes ∧ e.responseScope check_7effc0f8ff6e_20.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7effc0f8ff6e_20.branch e = .yes ∧
    e.record check_7effc0f8ff6e_20.branch check_7effc0f8ff6e_20.response = .yes :=
  documented_iff check_7effc0f8ff6e_20 e
example : tests check_7effc0f8ff6e_20 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山东省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9f13c0ab3
原文节选
第五十七条（节选）　司法鉴定机构和司法鉴定人违法执业或者因过错给当事人造成损失，由司法鉴定机构依法承担赔偿责任；司法鉴定机构不是法人的，设立司法鉴定机构的法人或者其他组织应当承担连带责任。
赔偿和致损归属核对
-/
def check_980f8451f170_57 : Rule :=
  ⟨"司法鉴定机构和司法鉴定人违法执业或者因过错给当事人造成损失", "由司法鉴定机构依法承担赔偿责任", .compensate⟩
theorem rule_980f8451f170_57 (e : Evidence) :
    inspectCase check_980f8451f170_57 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_980f8451f170_57.situation = .yes ∧ e.responseScope check_980f8451f170_57.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_980f8451f170_57.branch e = .yes ∧
    e.record check_980f8451f170_57.branch check_980f8451f170_57.response = .yes :=
  documented_iff check_980f8451f170_57 e
example : tests check_980f8451f170_57 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《山东省商品房销售条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3cc9682fd0
原文节选
第四十八条（节选）　违反本条例规定，发布、经营商品房销售广告的，由市场监督管理部门依照《中华人民共和国广告法》的有关规定处罚。
处罚条件及认定核对
-/
def check_7ee3cbba4920_48 : Rule :=
  ⟨"违反本条例规定，发布、经营商品房销售广告的", "由市场监督管理部门依照《中华人民共和国广告法》的有关规定处罚", .impose⟩
theorem rule_7ee3cbba4920_48 (e : Evidence) :
    inspectCase check_7ee3cbba4920_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7ee3cbba4920_48.situation = .yes ∧ e.responseScope check_7ee3cbba4920_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7ee3cbba4920_48.branch e = .yes ∧
    e.record check_7ee3cbba4920_48.branch check_7ee3cbba4920_48.response = .yes :=
  documented_iff check_7ee3cbba4920_48 e
example : tests check_7ee3cbba4920_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山东省国有林场条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163ecac47ca6da1
原文节选
第三十条（节选）　违反本条例第十一条规定，未经原审批机关审核、批准，擅自变更国有林场的区界或者改变其隶属关系的，由原审核、审批机关责令其限期改正，恢复原状，并可处以１万元以上10万元以下罚款；对有关责任人员由有关机关给予行政处分。
责令事项及前提核对
-/
def check_da28f18c756f_30 : Rule :=
  ⟨"违反本条例第十一条规定，未经原审批机关审核、批准，擅自变更国有林场的区界或者改变其隶属关系的", "由原审核、审批机关责令其限期改正，恢复原状，并可处以１万元以上10万元以下罚款", .rectify⟩
theorem rule_da28f18c756f_30 (e : Evidence) :
    inspectCase check_da28f18c756f_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_da28f18c756f_30.situation = .yes ∧ e.responseScope check_da28f18c756f_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_da28f18c756f_30.branch e = .yes ∧
    e.record check_da28f18c756f_30.branch check_da28f18c756f_30.response = .yes :=
  documented_iff check_da28f18c756f_30 e
example : tests check_da28f18c756f_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《山东省城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e28e7cf315e9a
原文节选
第二十六条（节选）　对违反本条例的行为，法律、行政法规有明确规定的，依照法律、行政法规的规定处罚；法律、行政法规未作规定的，依照本条例的规定处罚。
处理依据转引核对
-/
def check_3bf4cc48da8f_26 : Rule :=
  ⟨"对违反本条例的行为，法律、行政法规有明确规定的", "依照法律、行政法规的规定处罚", .refer⟩
theorem rule_3bf4cc48da8f_26 (e : Evidence) :
    inspectCase check_3bf4cc48da8f_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3bf4cc48da8f_26.situation = .yes ∧ e.responseScope check_3bf4cc48da8f_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3bf4cc48da8f_26.branch e = .yes ∧
    e.record check_3bf4cc48da8f_26.branch check_3bf4cc48da8f_26.response = .yes :=
  documented_iff check_3bf4cc48da8f_26 e
example : tests check_3bf4cc48da8f_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《山东省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612886e6533e67
原文节选
第三十二条（节选）　违反本办法第二十七条第二款第（三）项规定的，责令改正，没收违法标识、包装物及专门用于制作违法标识、包装物的生产工具、原辅材料及半成品，处以违法标识、包装物货值金额百分之五十以上三倍以下的罚款；有违法所得的，并处没收违法所得。
责令事项及前提核对
-/
def check_cc2341f87d88_32 : Rule :=
  ⟨"违反本办法第二十七条第二款第（三）项规定的", "责令改正，没收违法标识、包装物及专门用于制作违法标识、包装物的生产工具、原辅材料及半成品，处以违法标识、包装物货值金额百分之五十以上三倍以下的罚款", .rectify⟩
theorem rule_cc2341f87d88_32 (e : Evidence) :
    inspectCase check_cc2341f87d88_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cc2341f87d88_32.situation = .yes ∧ e.responseScope check_cc2341f87d88_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cc2341f87d88_32.branch e = .yes ∧
    e.record check_cc2341f87d88_32.branch check_cc2341f87d88_32.response = .yes :=
  documented_iff check_cc2341f87d88_32 e
example : tests check_cc2341f87d88_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《山东省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612886e6533e67
原文节选
第三十五条（节选）　产品质量技术监督部门或者工商行政管理部门的工作人员滥用职权、玩忽职守、徇私舞弊，构成犯罪的，依法追究刑事责任；尚不构成犯罪的，依法给予行政处分。
追责前提及认定核对
-/
def check_cc2341f87d88_35 : Rule :=
  ⟨"产品质量技术监督部门或者工商行政管理部门的工作人员滥用职权、玩忽职守、徇私舞弊，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_cc2341f87d88_35 (e : Evidence) :
    inspectCase check_cc2341f87d88_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cc2341f87d88_35.situation = .yes ∧ e.responseScope check_cc2341f87d88_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cc2341f87d88_35.branch e = .yes ∧
    e.record check_cc2341f87d88_35.branch check_cc2341f87d88_35.response = .yes :=
  documented_iff check_cc2341f87d88_35 e
example : tests check_cc2341f87d88_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山东省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0ff52c202a5d
原文节选
第五十六条（节选）　有义务协助代表执行代表职务而拒绝履行义务的，有关单位应当予以批评教育，直至给予处分。
处分对象及认定核对
-/
def check_23bea56af515_56 : Rule :=
  ⟨"有义务协助代表执行代表职务而拒绝履行义务的", "有关单位应当予以批评教育，直至给予处分", .discipline⟩
theorem rule_23bea56af515_56 (e : Evidence) :
    inspectCase check_23bea56af515_56 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_23bea56af515_56.situation = .yes ∧ e.responseScope check_23bea56af515_56.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_23bea56af515_56.branch e = .yes ∧
    e.record check_23bea56af515_56.branch check_23bea56af515_56.response = .yes :=
  documented_iff check_23bea56af515_56 e
example : tests check_23bea56af515_56 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山东省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284aed4709c5
原文节选
第三十三条（节选）　集体矿山企业和个体采矿者未领取《安全生产合格证》擅自开采的，由劳动行政主管部门令其停止开采，可并处１万元以下罚款。
处罚条件及认定核对
-/
def check_79f283f17670_33 : Rule :=
  ⟨"集体矿山企业和个体采矿者未领取《安全生产合格证》擅自开采的", "由劳动行政主管部门令其停止开采，可并处１万元以下罚款", .impose⟩
theorem rule_79f283f17670_33 (e : Evidence) :
    inspectCase check_79f283f17670_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_79f283f17670_33.situation = .yes ∧ e.responseScope check_79f283f17670_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_79f283f17670_33.branch e = .yes ∧
    e.record check_79f283f17670_33.branch check_79f283f17670_33.response = .yes :=
  documented_iff check_79f283f17670_33 e
example : tests check_79f283f17670_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山东省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284aed4709c5
原文节选
第三十四条（节选）　对在矿山安全生产工作中滥用职权、玩忽职守、徇私舞弊的矿山安全监督人员和企业法定代表人、企业主管人员及直接责任人员，构成犯罪的，依法追究刑事责任；不构成犯罪的，给予行政处分。
追责前提及认定核对
-/
def check_79f283f17670_34 : Rule :=
  ⟨"对在矿山安全生产工作中滥用职权、玩忽职守、徇私舞弊的矿山安全监督人员和企业法定代表人、企业主管人员及直接责任人员，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_79f283f17670_34 (e : Evidence) :
    inspectCase check_79f283f17670_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_79f283f17670_34.situation = .yes ∧ e.responseScope check_79f283f17670_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_79f283f17670_34.branch e = .yes ∧
    e.record check_79f283f17670_34.branch check_79f283f17670_34.response = .yes :=
  documented_iff check_79f283f17670_34 e
example : tests check_79f283f17670_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山东省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4cc7d57798b
原文节选
第七十条（节选）　有违反本办法第十一条、第二十四条第二款、第四十三条、第四十六条、第四十七条、第四十九条、第五十条、第五十一条、第五十二条规定行为之一的，处一百元罚款。
处罚条件及认定核对
-/
def check_f8d99323e4e3_70 : Rule :=
  ⟨"有违反本办法第十一条、第二十四条第二款、第四十三条、第四十六条、第四十七条、第四十九条、第五十条、第五十一条、第五十二条规定行为之一的", "处一百元罚款", .impose⟩
theorem rule_f8d99323e4e3_70 (e : Evidence) :
    inspectCase check_f8d99323e4e3_70 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f8d99323e4e3_70.situation = .yes ∧ e.responseScope check_f8d99323e4e3_70.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f8d99323e4e3_70.branch e = .yes ∧
    e.record check_f8d99323e4e3_70.branch check_f8d99323e4e3_70.response = .yes :=
  documented_iff check_f8d99323e4e3_70 e
example : tests check_f8d99323e4e3_70 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山东省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4cc7d57798b
原文节选
第七十一条（节选）　有违反本办法第十条、第十二条、第十三条第三款、第十四条第二款、第四十二条第一款、第五十三条第一款规定行为之一的，处二百元罚款。
处罚条件及认定核对
-/
def check_f8d99323e4e3_71 : Rule :=
  ⟨"有违反本办法第十条、第十二条、第十三条第三款、第十四条第二款、第四十二条第一款、第五十三条第一款规定行为之一的", "处二百元罚款", .impose⟩
theorem rule_f8d99323e4e3_71 (e : Evidence) :
    inspectCase check_f8d99323e4e3_71 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f8d99323e4e3_71.situation = .yes ∧ e.responseScope check_f8d99323e4e3_71.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f8d99323e4e3_71.branch e = .yes ∧
    e.record check_f8d99323e4e3_71.branch check_f8d99323e4e3_71.response = .yes :=
  documented_iff check_f8d99323e4e3_71 e
example : tests check_f8d99323e4e3_71 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山东省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4cc7d57798b
原文节选
第七十三条（节选）　在城区未依照本办法第三十四条第二款规定配建停车场（库）的，由规划或者其他具有相应行政处罚权限的部门依法予以处罚，责令其补建。
责令事项及前提核对
-/
def check_f8d99323e4e3_73 : Rule :=
  ⟨"在城区未依照本办法第三十四条第二款规定配建停车场（库）的", "由规划或者其他具有相应行政处罚权限的部门依法予以处罚，责令其补建", .rectify⟩
theorem rule_f8d99323e4e3_73 (e : Evidence) :
    inspectCase check_f8d99323e4e3_73 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f8d99323e4e3_73.situation = .yes ∧ e.responseScope check_f8d99323e4e3_73.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f8d99323e4e3_73.branch e = .yes ∧
    e.record check_f8d99323e4e3_73.branch check_f8d99323e4e3_73.response = .yes :=
  documented_iff check_f8d99323e4e3_73 e
example : tests check_f8d99323e4e3_73 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《山东省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed55b133c9e
原文节选
第四十一条（节选）　违反本办法规定，擅自填堵、篷盖原有河道汊、贮水湖塘洼淀和废除原有防洪围堤的，城市人民政府应当责令停止违法行为，限期恢复原状或者采取其他补救措施。
责令事项及前提核对
-/
def check_765f52c60101_41 : Rule :=
  ⟨"违反本办法规定，擅自填堵、篷盖原有河道汊、贮水湖塘洼淀和废除原有防洪围堤的", "城市人民政府应当责令停止违法行为，限期恢复原状或者采取其他补救措施", .rectify⟩
theorem rule_765f52c60101_41 (e : Evidence) :
    inspectCase check_765f52c60101_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_765f52c60101_41.situation = .yes ∧ e.responseScope check_765f52c60101_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_765f52c60101_41.branch e = .yes ∧
    e.record check_765f52c60101_41.branch check_765f52c60101_41.response = .yes :=
  documented_iff check_765f52c60101_41 e
example : tests check_765f52c60101_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《山东省快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192bc397db35266
原文节选
第五十条（节选）　违反本条例规定，快递经营企业及其从业人员出售、泄露或者非法提供在服务过程中获得的用户个人信息，违反《中华人民共和国个人信息保护法》的，由履行个人信息保护职责的部门依法予以处罚。
处罚条件及认定核对
-/
def check_95a1acd2776b_50 : Rule :=
  ⟨"违反本条例规定，快递经营企业及其从业人员出售、泄露或者非法提供在服务过程中获得的用户个人信息，违反《中华人民共和国个人信息保护法》的", "由履行个人信息保护职责的部门依法予以处罚", .impose⟩
theorem rule_95a1acd2776b_50 (e : Evidence) :
    inspectCase check_95a1acd2776b_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_95a1acd2776b_50.situation = .yes ∧ e.responseScope check_95a1acd2776b_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_95a1acd2776b_50.branch e = .yes ∧
    e.record check_95a1acd2776b_50.branch check_95a1acd2776b_50.response = .yes :=
  documented_iff check_95a1acd2776b_50 e
example : tests check_95a1acd2776b_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山东省机动车非法改装治理和噪声污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ecc566340c8
原文节选
第四条（节选）　生产、销售擅自改装的机动车的，依照《中华人民共和国道路交通安全法》的规定处罚；构成犯罪的，依法追究刑事责任。
处理依据转引核对
-/
def check_41acd6323a87_4 : Rule :=
  ⟨"生产、销售擅自改装的机动车的", "依照《中华人民共和国道路交通安全法》的规定处罚", .refer⟩
theorem rule_41acd6323a87_4 (e : Evidence) :
    inspectCase check_41acd6323a87_4 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_41acd6323a87_4.situation = .yes ∧ e.responseScope check_41acd6323a87_4.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_41acd6323a87_4.branch e = .yes ∧
    e.record check_41acd6323a87_4.branch check_41acd6323a87_4.response = .yes :=
  documented_iff check_41acd6323a87_4 e
example : tests check_41acd6323a87_4 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《山东省机动车非法改装治理和噪声污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ecc566340c8
原文节选
第五条（节选）　驾驶机动车在道路上追逐竞驶构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_41acd6323a87_5 : Rule :=
  ⟨"驾驶机动车在道路上追逐竞驶构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_41acd6323a87_5 (e : Evidence) :
    inspectCase check_41acd6323a87_5 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_41acd6323a87_5.situation = .yes ∧ e.responseScope check_41acd6323a87_5.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_41acd6323a87_5.branch e = .yes ∧
    e.record check_41acd6323a87_5.branch check_41acd6323a87_5.response = .yes :=
  documented_iff check_41acd6323a87_5 e
example : tests check_41acd6323a87_5 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山东省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354909d707ce
原文节选
第五十九条（节选）　大型企业违反法律、行政法规规定或者合同约定，拒绝或者拖延支付中小民营经济组织账款的，依法承担法律责任。
追责前提及认定核对
-/
def check_84990a8038d7_59 : Rule :=
  ⟨"大型企业违反法律、行政法规规定或者合同约定，拒绝或者拖延支付中小民营经济组织账款的", "依法承担法律责任", .liability⟩
theorem rule_84990a8038d7_59 (e : Evidence) :
    inspectCase check_84990a8038d7_59 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_84990a8038d7_59.situation = .yes ∧ e.responseScope check_84990a8038d7_59.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_84990a8038d7_59.branch e = .yes ∧
    e.record check_84990a8038d7_59.branch check_84990a8038d7_59.response = .yes :=
  documented_iff check_84990a8038d7_59 e
example : tests check_84990a8038d7_59 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山东省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354909d707ce
原文节选
第六十二条（节选）　民营经济组织及其经营者生产经营活动违反法律、法规规定，由有权机关责令改正，依法予以行政处罚；造成人身损害或者财产损失的，依法承担民事责任；构成犯罪的，依法追究刑事责任。
责令事项及前提核对
-/
def check_84990a8038d7_62 : Rule :=
  ⟨"民营经济组织及其经营者生产经营活动违反法律、法规规定", "由有权机关责令改正，依法予以行政处罚", .rectify⟩
theorem rule_84990a8038d7_62 (e : Evidence) :
    inspectCase check_84990a8038d7_62 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_84990a8038d7_62.situation = .yes ∧ e.responseScope check_84990a8038d7_62.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_84990a8038d7_62.branch e = .yes ∧
    e.record check_84990a8038d7_62.branch check_84990a8038d7_62.response = .yes :=
  documented_iff check_84990a8038d7_62 e
example : tests check_84990a8038d7_62 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《山东省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea102ab90f99
原文节选
第四十一条（节选）　违反本条例规定，高速公路经营管理单位放行违法超限超载货物运输车辆驶入高速公路的，由高速公路入口所在地设区的市人民政府交通运输主管部门按照每辆次二千元的标准处以罚款。
处罚条件及认定核对
-/
def check_766ff4c17d8e_41 : Rule :=
  ⟨"违反本条例规定，高速公路经营管理单位放行违法超限超载货物运输车辆驶入高速公路的", "由高速公路入口所在地设区的市人民政府交通运输主管部门按照每辆次二千元的标准处以罚款", .impose⟩
theorem rule_766ff4c17d8e_41 (e : Evidence) :
    inspectCase check_766ff4c17d8e_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_766ff4c17d8e_41.situation = .yes ∧ e.responseScope check_766ff4c17d8e_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_766ff4c17d8e_41.branch e = .yes ∧
    e.record check_766ff4c17d8e_41.branch check_766ff4c17d8e_41.response = .yes :=
  documented_iff check_766ff4c17d8e_41 e
example : tests check_766ff4c17d8e_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山东省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128350d227513
原文节选
第二十六条（节选）　法律援助机构、法律服务机构及法律援助人员违反法律援助规定的，由司法行政部门依法追究责任。
追责前提及认定核对
-/
def check_5df19917c446_26 : Rule :=
  ⟨"法律援助机构、法律服务机构及法律援助人员违反法律援助规定的", "由司法行政部门依法追究责任", .liability⟩
theorem rule_5df19917c446_26 (e : Evidence) :
    inspectCase check_5df19917c446_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5df19917c446_26.situation = .yes ∧ e.responseScope check_5df19917c446_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5df19917c446_26.branch e = .yes ∧
    e.record check_5df19917c446_26.branch check_5df19917c446_26.response = .yes :=
  documented_iff check_5df19917c446_26 e
example : tests check_5df19917c446_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山东省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888c2c43fd8
原文节选
第十二条（节选）　消费者在购买、使用商品或者接受服务时，人身权或者财产权受到损害的，有权要求经营者依法赔偿或者承担其他民事责任。
赔偿和致损归属核对
-/
def check_4ff885f9e29d_12 : Rule :=
  ⟨"消费者在购买、使用商品或者接受服务时，人身权或者财产权受到损害的", "有权要求经营者依法赔偿或者承担其他民事责任", .compensate⟩
theorem rule_4ff885f9e29d_12 (e : Evidence) :
    inspectCase check_4ff885f9e29d_12 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4ff885f9e29d_12.situation = .yes ∧ e.responseScope check_4ff885f9e29d_12.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4ff885f9e29d_12.branch e = .yes ∧
    e.record check_4ff885f9e29d_12.branch check_4ff885f9e29d_12.response = .yes :=
  documented_iff check_4ff885f9e29d_12 e
example : tests check_4ff885f9e29d_12 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《山东省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854747813f1
原文节选
第二十六条（节选）　违反本条例第十七条规定的，由有关行政部门处以一千元至一万元罚款；情节严重构成犯罪的，由司法机关依法追究刑事责任。
处罚条件及认定核对
-/
def check_ed99be269c28_26 : Rule :=
  ⟨"违反本条例第十七条规定的", "由有关行政部门处以一千元至一万元罚款", .impose⟩
theorem rule_ed99be269c28_26 (e : Evidence) :
    inspectCase check_ed99be269c28_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ed99be269c28_26.situation = .yes ∧ e.responseScope check_ed99be269c28_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ed99be269c28_26.branch e = .yes ∧
    e.record check_ed99be269c28_26.branch check_ed99be269c28_26.response = .yes :=
  documented_iff check_ed99be269c28_26 e
example : tests check_ed99be269c28_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山东省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3d8ceff7acb
原文节选
第五十三条（节选）　违反本条例第三十三条第一款规定，实施窃电行为的，由电力管理部门责令停止违法行为，没收窃电装置，限期补交电费，并处应交电费五倍以下的罚款；因窃电造成电力设施损坏或者他人人身财产损害的，窃电者应当依法承担赔偿责任。
责令事项及前提核对
-/
def check_eb386d22c9e8_53 : Rule :=
  ⟨"违反本条例第三十三条第一款规定，实施窃电行为的", "由电力管理部门责令停止违法行为，没收窃电装置，限期补交电费，并处应交电费五倍以下的罚款", .rectify⟩
theorem rule_eb386d22c9e8_53 (e : Evidence) :
    inspectCase check_eb386d22c9e8_53 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_eb386d22c9e8_53.situation = .yes ∧ e.responseScope check_eb386d22c9e8_53.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_eb386d22c9e8_53.branch e = .yes ∧
    e.record check_eb386d22c9e8_53.branch check_eb386d22c9e8_53.response = .yes :=
  documented_iff check_eb386d22c9e8_53 e
example : tests check_eb386d22c9e8_53 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《山东省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf592ff24d07
原文节选
第十四条（节选）　对违反统计法律、法规的部门和单位的有关领导人或直接责任人员，依法给予行政处分。
处分对象及认定核对
-/
def check_4a8782d81a4a_14 : Rule :=
  ⟨"对违反统计法律、法规的部门和单位的有关领导人或直接责任人员", "依法给予行政处分", .discipline⟩
theorem rule_4a8782d81a4a_14 (e : Evidence) :
    inspectCase check_4a8782d81a4a_14 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4a8782d81a4a_14.situation = .yes ∧ e.responseScope check_4a8782d81a4a_14.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4a8782d81a4a_14.branch e = .yes ∧
    e.record check_4a8782d81a4a_14.branch check_4a8782d81a4a_14.response = .yes :=
  documented_iff check_4a8782d81a4a_14 e
example : tests check_4a8782d81a4a_14 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山东省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf592ff24d07
原文节选
第十六条（节选）　对违反统计法律、法规构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_4a8782d81a4a_16 : Rule :=
  ⟨"对违反统计法律、法规构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_4a8782d81a4a_16 (e : Evidence) :
    inspectCase check_4a8782d81a4a_16 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4a8782d81a4a_16.situation = .yes ∧ e.responseScope check_4a8782d81a4a_16.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4a8782d81a4a_16.branch e = .yes ∧
    e.record check_4a8782d81a4a_16.branch check_4a8782d81a4a_16.response = .yes :=
  documented_iff check_4a8782d81a4a_16 e
example : tests check_4a8782d81a4a_16 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山东省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf592ff24d07
原文节选
第十七条（节选）　拒绝、阻碍统计检查人员依法执行公务，对依法行使职权的统计人员打击报复的，依照国家有关法律、法规的规定处理。
处理依据转引核对
-/
def check_4a8782d81a4a_17 : Rule :=
  ⟨"拒绝、阻碍统计检查人员依法执行公务，对依法行使职权的统计人员打击报复的", "依照国家有关法律、法规的规定处理", .refer⟩
theorem rule_4a8782d81a4a_17 (e : Evidence) :
    inspectCase check_4a8782d81a4a_17 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4a8782d81a4a_17.situation = .yes ∧ e.responseScope check_4a8782d81a4a_17.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4a8782d81a4a_17.branch e = .yes ∧
    e.record check_4a8782d81a4a_17.branch check_4a8782d81a4a_17.response = .yes :=
  documented_iff check_4a8782d81a4a_17 e
example : tests check_4a8782d81a4a_17 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《山东省胶东调水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01eceb7283c74
原文节选
第三十九条（节选）　违反本条例规定，在胶东调水工程管理范围内侵占、毁坏护堤护岸林木，或者实施污染调水水质行为的，由林业、生态环境主管部门依照有关法律、法规的规定处罚。
处罚条件及认定核对
-/
def check_9575b7730ced_39 : Rule :=
  ⟨"违反本条例规定，在胶东调水工程管理范围内侵占、毁坏护堤护岸林木，或者实施污染调水水质行为的", "由林业、生态环境主管部门依照有关法律、法规的规定处罚", .impose⟩
theorem rule_9575b7730ced_39 (e : Evidence) :
    inspectCase check_9575b7730ced_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9575b7730ced_39.situation = .yes ∧ e.responseScope check_9575b7730ced_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9575b7730ced_39.branch e = .yes ∧
    e.record check_9575b7730ced_39.branch check_9575b7730ced_39.response = .yes :=
  documented_iff check_9575b7730ced_39 e
example : tests check_9575b7730ced_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山东省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df91634095415
原文节选
第十三条（节选）　违反行政事业性收费财务管理制度的，按照有关财政、审计的法律、法规、规章予以处罚。
处理依据转引核对
-/
def check_31db93e940da_13 : Rule :=
  ⟨"违反行政事业性收费财务管理制度的", "按照有关财政、审计的法律、法规、规章予以处罚", .refer⟩
theorem rule_31db93e940da_13 (e : Evidence) :
    inspectCase check_31db93e940da_13 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_31db93e940da_13.situation = .yes ∧ e.responseScope check_31db93e940da_13.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_31db93e940da_13.branch e = .yes ∧
    e.record check_31db93e940da_13.branch check_31db93e940da_13.response = .yes :=
  documented_iff check_31db93e940da_13 e
example : tests check_31db93e940da_13 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《山东省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a812ef46695b
原文节选
第三十条（节选）　行政执法机关无正当理由不履行或者拖延履行法定职责的，由行政执法监督机关责令其限期履行。
责令事项及前提核对
-/
def check_127d0f78f220_30 : Rule :=
  ⟨"行政执法机关无正当理由不履行或者拖延履行法定职责的", "由行政执法监督机关责令其限期履行", .rectify⟩
theorem rule_127d0f78f220_30 (e : Evidence) :
    inspectCase check_127d0f78f220_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_127d0f78f220_30.situation = .yes ∧ e.responseScope check_127d0f78f220_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_127d0f78f220_30.branch e = .yes ∧
    e.record check_127d0f78f220_30.branch check_127d0f78f220_30.response = .yes :=
  documented_iff check_127d0f78f220_30 e
example : tests check_127d0f78f220_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《山东省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c765f80840
原文节选
第二十三条（节选）　见义勇为人员遭受财产损失的，由加害人或者责任人依法赔偿，受益人应当给予适当补偿。
赔偿和致损归属核对
-/
def check_0e08a8f891a9_23 : Rule :=
  ⟨"见义勇为人员遭受财产损失的", "由加害人或者责任人依法赔偿，受益人应当给予适当补偿", .compensate⟩
theorem rule_0e08a8f891a9_23 (e : Evidence) :
    inspectCase check_0e08a8f891a9_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0e08a8f891a9_23.situation = .yes ∧ e.responseScope check_0e08a8f891a9_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0e08a8f891a9_23.branch e = .yes ∧
    e.record check_0e08a8f891a9_23.branch check_0e08a8f891a9_23.response = .yes :=
  documented_iff check_0e08a8f891a9_23 e
example : tests check_0e08a8f891a9_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《山东省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7c9ee08a1
原文节选
第二十七条（节选）　对财政违法行为的处理、处罚和处分，按国家有关法律、法规的规定执行。
处理依据转引核对
-/
def check_cd437c1825a7_27 : Rule :=
  ⟨"对财政违法行为的处理、处罚和处分", "按国家有关法律、法规的规定执行", .refer⟩
theorem rule_cd437c1825a7_27 (e : Evidence) :
    inspectCase check_cd437c1825a7_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cd437c1825a7_27.situation = .yes ∧ e.responseScope check_cd437c1825a7_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cd437c1825a7_27.branch e = .yes ∧
    e.record check_cd437c1825a7_27.branch check_cd437c1825a7_27.response = .yes :=
  documented_iff check_cd437c1825a7_27 e
example : tests check_cd437c1825a7_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《山东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b3492f2637f67
原文节选
第六十一条（节选）　学校及其教职员工违反本条例规定，不履行预防未成年人犯罪工作职责，或者虐待、歧视相关未成年人的，由教育行政等部门责令改正，通报批评；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
责令事项及前提核对
-/
def check_0384efc776c0_61 : Rule :=
  ⟨"学校及其教职员工违反本条例规定，不履行预防未成年人犯罪工作职责，或者虐待、歧视相关未成年人的", "由教育行政等部门责令改正，通报批评", .rectify⟩
theorem rule_0384efc776c0_61 (e : Evidence) :
    inspectCase check_0384efc776c0_61 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0384efc776c0_61.situation = .yes ∧ e.responseScope check_0384efc776c0_61.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0384efc776c0_61.branch e = .yes ∧
    e.record check_0384efc776c0_61.branch check_0384efc776c0_61.response = .yes :=
  documented_iff check_0384efc776c0_61 e
example : tests check_0384efc776c0_61 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《山东省黄河防汛条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c3dc64a33d2a
原文节选
第四十一条（节选）　截留、挪用黄河防汛、救灾资金或者物资，构成犯罪的，依法追究刑事责任；尚不构成犯罪的，依法给予处分。
追责前提及认定核对
-/
def check_cf0311615987_41 : Rule :=
  ⟨"截留、挪用黄河防汛、救灾资金或者物资，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_cf0311615987_41 (e : Evidence) :
    inspectCase check_cf0311615987_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cf0311615987_41.situation = .yes ∧ e.responseScope check_cf0311615987_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cf0311615987_41.branch e = .yes ∧
    e.record check_cf0311615987_41.branch check_cf0311615987_41.response = .yes :=
  documented_iff check_cf0311615987_41 e
example : tests check_cf0311615987_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《泰山风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b84db3e03d3e
原文节选
第三十二条（节选）　违反本条例规定，法律、法规已有规定的，依照相关法律、法规处罚；法律、法规没有规定的，依照本条例的规定予以处罚。
处理依据转引核对
-/
def check_d05e811d8f05_32 : Rule :=
  ⟨"违反本条例规定，法律、法规已有规定的", "依照相关法律、法规处罚", .refer⟩
theorem rule_d05e811d8f05_32 (e : Evidence) :
    inspectCase check_d05e811d8f05_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d05e811d8f05_32.situation = .yes ∧ e.responseScope check_d05e811d8f05_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d05e811d8f05_32.branch e = .yes ∧
    e.record check_d05e811d8f05_32.branch check_d05e811d8f05_32.response = .yes :=
  documented_iff check_d05e811d8f05_32 e
example : tests check_d05e811d8f05_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《泰山风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b84db3e03d3e
原文节选
第三十五条（节选）　泰山风景名胜区所在地人民政府、负有风景名胜区管理职责的部门和风景名胜区管理机构的工作人员玩忽职守、滥用职权、徇私舞弊，构成犯罪的，依法追究刑事责任；尚不构成犯罪的，依法给予处分。
追责前提及认定核对
-/
def check_d05e811d8f05_35 : Rule :=
  ⟨"泰山风景名胜区所在地人民政府、负有风景名胜区管理职责的部门和风景名胜区管理机构的工作人员玩忽职守、滥用职权、徇私舞弊，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_d05e811d8f05_35 (e : Evidence) :
    inspectCase check_d05e811d8f05_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d05e811d8f05_35.situation = .yes ∧ e.responseScope check_d05e811d8f05_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d05e811d8f05_35.branch e = .yes ∧
    e.record check_d05e811d8f05_35.branch check_d05e811d8f05_35.response = .yes :=
  documented_iff check_d05e811d8f05_35 e
example : tests check_d05e811d8f05_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
