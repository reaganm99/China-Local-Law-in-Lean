import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《新疆维吾尔自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b666160e41cf7
原文节选
第三十七条（节选）　违反本办法规定，应当给予行政处罚的其他行为，依照《中华人民共和国水法》《中华人民共和国水污染防治法》和有关法律、法规的规定予以处罚。
处罚条件及认定核对
-/
def check_c4b4ccb13a8e_37 : Rule :=
  ⟨"违反本办法规定", "应当给予行政处罚的其他行为，依照《中华人民共和国水法》《中华人民共和国水污染防治法》和有关法律、法规的规定予以处罚", .impose⟩
theorem rule_c4b4ccb13a8e_37 (e : Evidence) :
    inspectCase check_c4b4ccb13a8e_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c4b4ccb13a8e_37.situation = .yes ∧ e.responseScope check_c4b4ccb13a8e_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c4b4ccb13a8e_37.branch e = .yes ∧
    e.record check_c4b4ccb13a8e_37.branch check_c4b4ccb13a8e_37.response = .yes :=
  documented_iff check_c4b4ccb13a8e_37 e
example : tests check_c4b4ccb13a8e_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国测绘法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b4d11c0cc0ffb
原文节选
第四十二条（节选）　违法本办法第五条规定，外国的组织或者个人未经批准，擅自进行测绘活动的，依照《中华人民共和国测绘法》予以处罚。
处理依据转引核对
-/
def check_4b95d4548d2d_42 : Rule :=
  ⟨"违法本办法第五条规定，外国的组织或者个人未经批准，擅自进行测绘活动的", "依照《中华人民共和国测绘法》予以处罚", .refer⟩
theorem rule_4b95d4548d2d_42 (e : Evidence) :
    inspectCase check_4b95d4548d2d_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4b95d4548d2d_42.situation = .yes ∧ e.responseScope check_4b95d4548d2d_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4b95d4548d2d_42.branch e = .yes ∧
    e.record check_4b95d4548d2d_42.branch check_4b95d4548d2d_42.response = .yes :=
  documented_iff check_4b95d4548d2d_42 e
example : tests check_4b95d4548d2d_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国测绘法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b4d11c0cc0ffb
原文节选
第四十五条（节选）　违反本办法规定，应当承担法律责任的其他行为，依照有关法律、法规予以处罚。
处罚条件及认定核对
-/
def check_4b95d4548d2d_45 : Rule :=
  ⟨"违反本办法规定", "应当承担法律责任的其他行为，依照有关法律、法规予以处罚", .impose⟩
theorem rule_4b95d4548d2d_45 (e : Evidence) :
    inspectCase check_4b95d4548d2d_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4b95d4548d2d_45.situation = .yes ∧ e.responseScope check_4b95d4548d2d_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4b95d4548d2d_45.branch e = .yes ∧
    e.record check_4b95d4548d2d_45.branch check_4b95d4548d2d_45.response = .yes :=
  documented_iff check_4b95d4548d2d_45 e
example : tests check_4b95d4548d2d_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31b05624162d
原文节选
第四十一条（节选）　违反本办法第十六条第一款规定，生产、进口、销售国家明令淘汰的用能产品、设备的，依照《中华人民共和国产品质量法》的规定处罚；生产、进口、销售不符合强制性能源效率标准的用能产品、设备的，由产品质量监督部门责令停止生产、进口、销售，没收违法生产、进口、销售的用能产品、设备和违法所得，并处违法所得一倍以上五倍以下罚款；情节严重的，由工商行政管理部门吊销营业执照。
处理依据转引核对
-/
def check_9c5d8ecfc70d_41 : Rule :=
  ⟨"违反本办法第十六条第一款规定，生产、进口、销售国家明令淘汰的用能产品、设备的", "依照《中华人民共和国产品质量法》的规定处罚", .refer⟩
theorem rule_9c5d8ecfc70d_41 (e : Evidence) :
    inspectCase check_9c5d8ecfc70d_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9c5d8ecfc70d_41.situation = .yes ∧ e.responseScope check_9c5d8ecfc70d_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9c5d8ecfc70d_41.branch e = .yes ∧
    e.record check_9c5d8ecfc70d_41.branch check_9c5d8ecfc70d_41.response = .yes :=
  documented_iff check_9c5d8ecfc70d_41 e
example : tests check_9c5d8ecfc70d_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248
原文节选
第六十三条（节选）　对违反道路交通安全法律、行政法规和本办法规定的行为，依照《中华人民共和国道路交通安全法》、《中华人民共和国道路交通安全法实施条例》和本办法的规定予以处罚。
处理依据转引核对
-/
def check_bed1f4886268_63 : Rule :=
  ⟨"对违反道路交通安全法律、行政法规和本办法规定的行为", "依照《中华人民共和国道路交通安全法》、《中华人民共和国道路交通安全法实施条例》和本办法的规定予以处罚", .refer⟩
theorem rule_bed1f4886268_63 (e : Evidence) :
    inspectCase check_bed1f4886268_63 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bed1f4886268_63.situation = .yes ∧ e.responseScope check_bed1f4886268_63.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bed1f4886268_63.branch e = .yes ∧
    e.record check_bed1f4886268_63.branch check_bed1f4886268_63.response = .yes :=
  documented_iff check_bed1f4886268_63 e
example : tests check_bed1f4886268_63 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39e77b16e1
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_3ed6fe051900_41 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_3ed6fe051900_41 (e : Evidence) :
    inspectCase check_3ed6fe051900_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3ed6fe051900_41.situation = .yes ∧ e.responseScope check_3ed6fe051900_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3ed6fe051900_41.branch e = .yes ∧
    e.record check_3ed6fe051900_41.branch check_3ed6fe051900_41.response = .yes :=
  documented_iff check_3ed6fe051900_41 e
example : tests check_3ed6fe051900_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2c927ee43b10
原文节选
第六十二条（节选）　违反本条例规定，应当给予处罚的行为，依照《中华人民共和国旅游法》及相关法律、法规的规定执行。
处罚条件及认定核对
-/
def check_75d03c0d81c4_62 : Rule :=
  ⟨"违反本条例规定", "应当给予处罚的行为，依照《中华人民共和国旅游法》及相关法律、法规的规定执行", .impose⟩
theorem rule_75d03c0d81c4_62 (e : Evidence) :
    inspectCase check_75d03c0d81c4_62 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_75d03c0d81c4_62.situation = .yes ∧ e.responseScope check_75d03c0d81c4_62.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_75d03c0d81c4_62.branch e = .yes ∧
    e.record check_75d03c0d81c4_62.branch check_75d03c0d81c4_62.response = .yes :=
  documented_iff check_75d03c0d81c4_62 e
example : tests check_75d03c0d81c4_62 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511473d1929f0
原文节选
第四十八条（节选）　村民选举委员会不主持工作移交或者上一届村民委员会不按照本办法规定办理移交手续的，由乡级人民政府责令改正；造成村集体财产损失的，依法承担赔偿责任。
责令事项及前提核对
-/
def check_dbf913d3f972_48 : Rule :=
  ⟨"村民选举委员会不主持工作移交或者上一届村民委员会不按照本办法规定办理移交手续的", "由乡级人民政府责令改正", .rectify⟩
theorem rule_dbf913d3f972_48 (e : Evidence) :
    inspectCase check_dbf913d3f972_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_dbf913d3f972_48.situation = .yes ∧ e.responseScope check_dbf913d3f972_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_dbf913d3f972_48.branch e = .yes ∧
    e.record check_dbf913d3f972_48.branch check_dbf913d3f972_48.response = .yes :=
  documented_iff check_dbf913d3f972_48 e
example : tests check_dbf913d3f972_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d29b8e87b6dab
原文节选
第五十条（节选）　行政机关或者其他有关单位及其工作人员在标准化工作中，滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员，依法给予处分。
处分对象及认定核对
-/
def check_6faa9a96f8e2_50 : Rule :=
  ⟨"行政机关或者其他有关单位及其工作人员在标准化工作中，滥用职权、玩忽职守、徇私舞弊的", "对直接负责的主管人员和其他直接责任人员，依法给予处分", .discipline⟩
theorem rule_6faa9a96f8e2_50 (e : Evidence) :
    inspectCase check_6faa9a96f8e2_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6faa9a96f8e2_50.situation = .yes ∧ e.responseScope check_6faa9a96f8e2_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6faa9a96f8e2_50.branch e = .yes ∧
    e.record check_6faa9a96f8e2_50.branch check_6faa9a96f8e2_50.response = .yes :=
  documented_iff check_6faa9a96f8e2_50 e
example : tests check_6faa9a96f8e2_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区棉花质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e91d199f23927
原文节选
第三十三条（节选）　棉花生产经营者违反质量追溯规定的，由县级以上人民政府市场监督管理部门责令改正；拒不改正的，处三万元以下罚款。
责令事项及前提核对
-/
def check_f236b964ad48_33 : Rule :=
  ⟨"棉花生产经营者违反质量追溯规定的", "由县级以上人民政府市场监督管理部门责令改正", .rectify⟩
theorem rule_f236b964ad48_33 (e : Evidence) :
    inspectCase check_f236b964ad48_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f236b964ad48_33.situation = .yes ∧ e.responseScope check_f236b964ad48_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f236b964ad48_33.branch e = .yes ∧
    e.record check_f236b964ad48_33.branch check_f236b964ad48_33.response = .yes :=
  documented_iff check_f236b964ad48_33 e
example : tests check_f236b964ad48_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区棉花质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e91d199f23927
原文节选
第三十四条（节选）　棉花生产经营者伪造、变造、冒用棉花抽样样品、质量追溯载体的，由县级以上人民政府市场监督管理部门责令改正，处五万元以上十万元以下罚款。
责令事项及前提核对
-/
def check_f236b964ad48_34 : Rule :=
  ⟨"棉花生产经营者伪造、变造、冒用棉花抽样样品、质量追溯载体的", "由县级以上人民政府市场监督管理部门责令改正，处五万元以上十万元以下罚款", .rectify⟩
theorem rule_f236b964ad48_34 (e : Evidence) :
    inspectCase check_f236b964ad48_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f236b964ad48_34.situation = .yes ∧ e.responseScope check_f236b964ad48_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f236b964ad48_34.branch e = .yes ∧
    e.record check_f236b964ad48_34.branch check_f236b964ad48_34.response = .yes :=
  documented_iff check_f236b964ad48_34 e
example : tests check_f236b964ad48_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区民族团结进步工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128258c9067f3
原文节选
第五十八条（节选）　国家机关及其工作人员在民族团结进步工作中玩忽职守、弄虚作假、滥用职权的，由其所在单位或者上级主管部门给予批评教育，责令改正；情节严重的，对单位主要负责人、直接负责的主管人员和其他直接责任人员依法给予行政处分;构成犯罪的，由司法机关依法追究刑事责任。
责令事项及前提核对
-/
def check_8a20a2d4bd7c_58 : Rule :=
  ⟨"国家机关及其工作人员在民族团结进步工作中玩忽职守、弄虚作假、滥用职权的", "由其所在单位或者上级主管部门给予批评教育，责令改正", .rectify⟩
theorem rule_8a20a2d4bd7c_58 (e : Evidence) :
    inspectCase check_8a20a2d4bd7c_58 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8a20a2d4bd7c_58.situation = .yes ∧ e.responseScope check_8a20a2d4bd7c_58.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8a20a2d4bd7c_58.branch e = .yes ∧
    e.record check_8a20a2d4bd7c_58.branch check_8a20a2d4bd7c_58.response = .yes :=
  documented_iff check_8a20a2d4bd7c_58 e
example : tests check_8a20a2d4bd7c_58 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10175113b20dd29a3
原文节选
第三十七条（节选）　违反本条例规定，未按照规定汇交所获得的气候资源探测资料的，由县级以上气象主管机构责令限期改正；逾期不改正的，处一万元以上三万元以下罚款。
责令事项及前提核对
-/
def check_23e9330b4222_37 : Rule :=
  ⟨"违反本条例规定，未按照规定汇交所获得的气候资源探测资料的", "由县级以上气象主管机构责令限期改正", .rectify⟩
theorem rule_23e9330b4222_37 (e : Evidence) :
    inspectCase check_23e9330b4222_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_23e9330b4222_37.situation = .yes ∧ e.responseScope check_23e9330b4222_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_23e9330b4222_37.branch e = .yes ∧
    e.record check_23e9330b4222_37.branch check_23e9330b4222_37.response = .yes :=
  documented_iff check_23e9330b4222_37 e
example : tests check_23e9330b4222_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10175113b20dd29a3
原文节选
第四十条（节选）　违反本条例规定，伪造气象资料或者其他原始资料、出具虚假论证报告的，由县级以上气象主管机构责令改正，处一万元以上五万元以下罚款；构成犯罪的，依法追究刑事责任。
责令事项及前提核对
-/
def check_23e9330b4222_40 : Rule :=
  ⟨"违反本条例规定，伪造气象资料或者其他原始资料、出具虚假论证报告的", "由县级以上气象主管机构责令改正，处一万元以上五万元以下罚款", .rectify⟩
theorem rule_23e9330b4222_40 (e : Evidence) :
    inspectCase check_23e9330b4222_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_23e9330b4222_40.situation = .yes ∧ e.responseScope check_23e9330b4222_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_23e9330b4222_40.branch e = .yes ∧
    e.record check_23e9330b4222_40.branch check_23e9330b4222_40.response = .yes :=
  documented_iff check_23e9330b4222_40 e
example : tests check_23e9330b4222_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f33319ac5356
原文节选
第三十五条（节选）　河道主管机关工作人员玩忽职守、滥用职权、徇私舞弊的，由其所在单位或者上级主管部门给予行政处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_4345d7e6c99b_35 : Rule :=
  ⟨"河道主管机关工作人员玩忽职守、滥用职权、徇私舞弊的", "由其所在单位或者上级主管部门给予行政处分", .discipline⟩
theorem rule_4345d7e6c99b_35 (e : Evidence) :
    inspectCase check_4345d7e6c99b_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4345d7e6c99b_35.situation = .yes ∧ e.responseScope check_4345d7e6c99b_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4345d7e6c99b_35.branch e = .yes ∧
    e.record check_4345d7e6c99b_35.branch check_4345d7e6c99b_35.response = .yes :=
  documented_iff check_4345d7e6c99b_35 e
example : tests check_4345d7e6c99b_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b06a1a3e929d9
原文节选
第二十五条（节选）　提出机关及其工作人员违反本条例规定，提供虚假情况或者资料的，由其上级机关或者有关部门对负有责任的领导人员和直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_597bb242d9a8_25 : Rule :=
  ⟨"提出机关及其工作人员违反本条例规定，提供虚假情况或者资料的", "由其上级机关或者有关部门对负有责任的领导人员和直接责任人员依法给予处分", .discipline⟩
theorem rule_597bb242d9a8_25 (e : Evidence) :
    inspectCase check_597bb242d9a8_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_597bb242d9a8_25.situation = .yes ∧ e.responseScope check_597bb242d9a8_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_597bb242d9a8_25.branch e = .yes ∧
    e.record check_597bb242d9a8_25.branch check_597bb242d9a8_25.response = .yes :=
  documented_iff check_597bb242d9a8_25 e
example : tests check_597bb242d9a8_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区清真食品管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d713380182d63
原文节选
第二十条（节选）　违反本条例规定，转让、租借、买卖或者冒用清真标志牌的，由县级以上人民政府民族事务主管部门吊销清真标志牌，没收违法所得，并处以５００元以上５０００元以下罚款。
处罚条件及认定核对
-/
def check_570a15be391c_20 : Rule :=
  ⟨"违反本条例规定，转让、租借、买卖或者冒用清真标志牌的", "由县级以上人民政府民族事务主管部门吊销清真标志牌，没收违法所得，并处以５００元以上５０００元以下罚款", .impose⟩
theorem rule_570a15be391c_20 (e : Evidence) :
    inspectCase check_570a15be391c_20 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_570a15be391c_20.situation = .yes ∧ e.responseScope check_570a15be391c_20.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_570a15be391c_20.branch e = .yes ∧
    e.record check_570a15be391c_20.branch check_570a15be391c_20.response = .yes :=
  documented_iff check_570a15be391c_20 e
example : tests check_570a15be391c_20 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区清真食品管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d713380182d63
原文节选
第二十二条（节选）　违反本条例规定，应当给予行政处罚的其他行为，依照有关法律、法规的规定予以处罚；危害后果严重，构成犯罪的，依法追究刑事责任。
处罚条件及认定核对
-/
def check_570a15be391c_22 : Rule :=
  ⟨"违反本条例规定", "应当给予行政处罚的其他行为，依照有关法律、法规的规定予以处罚", .impose⟩
theorem rule_570a15be391c_22 (e : Evidence) :
    inspectCase check_570a15be391c_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_570a15be391c_22.situation = .yes ∧ e.responseScope check_570a15be391c_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_570a15be391c_22.branch e = .yes ∧
    e.record check_570a15be391c_22.branch check_570a15be391c_22.response = .yes :=
  documented_iff check_570a15be391c_22 e
example : tests check_570a15be391c_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区清真食品管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d713380182d63
原文节选
第二十三条（节选）　民族事务主管部门工作人员滥用职权、玩忽职守、徇私舞弊的，由其所在单位或者上级主管部门给予行政处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_570a15be391c_23 : Rule :=
  ⟨"民族事务主管部门工作人员滥用职权、玩忽职守、徇私舞弊的", "由其所在单位或者上级主管部门给予行政处分", .discipline⟩
theorem rule_570a15be391c_23 (e : Evidence) :
    inspectCase check_570a15be391c_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_570a15be391c_23.situation = .yes ∧ e.responseScope check_570a15be391c_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_570a15be391c_23.branch e = .yes ∧
    e.record check_570a15be391c_23.branch check_570a15be391c_23.response = .yes :=
  documented_iff check_570a15be391c_23 e
example : tests check_570a15be391c_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d8627a4012411
原文节选
第三十二条（节选）　建设项目擅自占用一般湿地的，由县级人民政府林业草原等有关主管部门按照职责分工责令停止违法行为，限期修复湿地或者采取其他补救措施，按照违法占用湿地的面积，处每平方米二百元以上一千元以下罚款。
责令事项及前提核对
-/
def check_a8a0ffc29d56_32 : Rule :=
  ⟨"建设项目擅自占用一般湿地的", "由县级人民政府林业草原等有关主管部门按照职责分工责令停止违法行为，限期修复湿地或者采取其他补救措施，按照违法占用湿地的面积，处每平方米二百元以上一千元以下罚款", .rectify⟩
theorem rule_a8a0ffc29d56_32 (e : Evidence) :
    inspectCase check_a8a0ffc29d56_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a8a0ffc29d56_32.situation = .yes ∧ e.responseScope check_a8a0ffc29d56_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a8a0ffc29d56_32.branch e = .yes ∧
    e.record check_a8a0ffc29d56_32.branch check_a8a0ffc29d56_32.response = .yes :=
  documented_iff check_a8a0ffc29d56_32 e
example : tests check_a8a0ffc29d56_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d8627a4012411
原文节选
第三十三条（节选）　负有湿地保护监督管理职责的有关部门及其工作人员在湿地保护工作中玩忽职守、徇私舞弊、滥用职权的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_a8a0ffc29d56_33 : Rule :=
  ⟨"负有湿地保护监督管理职责的有关部门及其工作人员在湿地保护工作中玩忽职守、徇私舞弊、滥用职权的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_a8a0ffc29d56_33 (e : Evidence) :
    inspectCase check_a8a0ffc29d56_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a8a0ffc29d56_33.situation = .yes ∧ e.responseScope check_a8a0ffc29d56_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a8a0ffc29d56_33.branch e = .yes ∧
    e.record check_a8a0ffc29d56_33.branch check_a8a0ffc29d56_33.response = .yes :=
  documented_iff check_a8a0ffc29d56_33 e
example : tests check_a8a0ffc29d56_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d8638b2fd001e
原文节选
第四十二条（节选）　有关国家机关及其工作人员在爱国卫生工作中滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员，依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_a50b22545b23_42 : Rule :=
  ⟨"有关国家机关及其工作人员在爱国卫生工作中滥用职权、玩忽职守、徇私舞弊的", "对直接负责的主管人员和其他直接责任人员，依法给予处分", .discipline⟩
theorem rule_a50b22545b23_42 (e : Evidence) :
    inspectCase check_a50b22545b23_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a50b22545b23_42.situation = .yes ∧ e.responseScope check_a50b22545b23_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a50b22545b23_42.branch e = .yes ∧
    e.record check_a50b22545b23_42.branch check_a50b22545b23_42.response = .yes :=
  documented_iff check_a50b22545b23_42 e
example : tests check_a50b22545b23_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5
原文节选
第四十九条（节选）　受委托的专业单位对业主权益造成损害的，物业服务人承担赔偿责任。
赔偿和致损归属核对
-/
def check_4ff48313a194_49 : Rule :=
  ⟨"受委托的专业单位对业主权益造成损害的", "物业服务人承担赔偿责任", .compensate⟩
theorem rule_4ff48313a194_49 (e : Evidence) :
    inspectCase check_4ff48313a194_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4ff48313a194_49.situation = .yes ∧ e.responseScope check_4ff48313a194_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4ff48313a194_49.branch e = .yes ∧
    e.record check_4ff48313a194_49.branch check_4ff48313a194_49.response = .yes :=
  documented_iff check_4ff48313a194_49 e
example : tests check_4ff48313a194_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《新疆维吾尔自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5
原文节选
第八十三条（节选）　建设单位违反本条例规定，未向房屋买受人明示物业管理区域、前期物业服务合同、临时管理规约的，由县级以上人民政府住房城乡建设主管部门责令限期改正；逾期未改的，处一万元以上五万元以下罚款。
责令事项及前提核对
-/
def check_4ff48313a194_83 : Rule :=
  ⟨"建设单位违反本条例规定，未向房屋买受人明示物业管理区域、前期物业服务合同、临时管理规约的", "由县级以上人民政府住房城乡建设主管部门责令限期改正", .rectify⟩
theorem rule_4ff48313a194_83 (e : Evidence) :
    inspectCase check_4ff48313a194_83 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4ff48313a194_83.situation = .yes ∧ e.responseScope check_4ff48313a194_83.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4ff48313a194_83.branch e = .yes ∧
    e.record check_4ff48313a194_83.branch check_4ff48313a194_83.response = .yes :=
  documented_iff check_4ff48313a194_83 e
example : tests check_4ff48313a194_83 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5
原文节选
第八十四条（节选）　违反本条例规定，不进行物业承接查验或者不移交有关资料的，由县级以上人民政府住房城乡建设主管部门责令限期改正；逾期未改的，对建设单位、物业服务人予以通报批评，分别处一万元以上十万元以下罚款。
责令事项及前提核对
-/
def check_4ff48313a194_84 : Rule :=
  ⟨"违反本条例规定，不进行物业承接查验或者不移交有关资料的", "由县级以上人民政府住房城乡建设主管部门责令限期改正", .rectify⟩
theorem rule_4ff48313a194_84 (e : Evidence) :
    inspectCase check_4ff48313a194_84 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4ff48313a194_84.situation = .yes ∧ e.responseScope check_4ff48313a194_84.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4ff48313a194_84.branch e = .yes ∧
    e.record check_4ff48313a194_84.branch check_4ff48313a194_84.response = .yes :=
  documented_iff check_4ff48313a194_84 e
example : tests check_4ff48313a194_84 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5
原文节选
第八十六条（节选）　物业服务人违反本条例规定，擅自扩大收费范围、提高收费标准、重复收费的、强迫购买指定商品或者服务的，由县级以上人民政府市场监管部门责令改正，限期退还，并依照有关法律、法规的规定予以处罚。
责令事项及前提核对
-/
def check_4ff48313a194_86 : Rule :=
  ⟨"物业服务人违反本条例规定，擅自扩大收费范围、提高收费标准、重复收费的、强迫购买指定商品或者服务的", "由县级以上人民政府市场监管部门责令改正，限期退还，并依照有关法律、法规的规定予以处罚", .rectify⟩
theorem rule_4ff48313a194_86 (e : Evidence) :
    inspectCase check_4ff48313a194_86 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4ff48313a194_86.situation = .yes ∧ e.responseScope check_4ff48313a194_86.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4ff48313a194_86.branch e = .yes ∧
    e.record check_4ff48313a194_86.branch check_4ff48313a194_86.response = .yes :=
  documented_iff check_4ff48313a194_86 e
example : tests check_4ff48313a194_86 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5
原文节选
第八十七条（节选）　物业服务人违反本条例规定，代收水、电、燃气、热力等费用向业主收取手续费的，由县级以上人民政府市场监管部门责令改正，限期退还，并依照有关法律法规的规定予以处罚。
责令事项及前提核对
-/
def check_4ff48313a194_87 : Rule :=
  ⟨"物业服务人违反本条例规定，代收水、电、燃气、热力等费用向业主收取手续费的", "由县级以上人民政府市场监管部门责令改正，限期退还，并依照有关法律法规的规定予以处罚", .rectify⟩
theorem rule_4ff48313a194_87 (e : Evidence) :
    inspectCase check_4ff48313a194_87 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4ff48313a194_87.situation = .yes ∧ e.responseScope check_4ff48313a194_87.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4ff48313a194_87.branch e = .yes ∧
    e.record check_4ff48313a194_87.branch check_4ff48313a194_87.response = .yes :=
  documented_iff check_4ff48313a194_87 e
example : tests check_4ff48313a194_87 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5
原文节选
第八十九条（节选）　建设单位、物业服务人、专业经营单位违反本条例规定，不履行或者拖延履行保修、维修和养护责任的，由县级以上人民政府住房城乡建设主管部门责令限期改正；逾期未改的，处十万元以上二十万元以下罚款，造成业主损失的，依法承担赔偿责任。
责令事项及前提核对
-/
def check_4ff48313a194_89 : Rule :=
  ⟨"建设单位、物业服务人、专业经营单位违反本条例规定，不履行或者拖延履行保修、维修和养护责任的", "由县级以上人民政府住房城乡建设主管部门责令限期改正", .rectify⟩
theorem rule_4ff48313a194_89 (e : Evidence) :
    inspectCase check_4ff48313a194_89 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4ff48313a194_89.situation = .yes ∧ e.responseScope check_4ff48313a194_89.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4ff48313a194_89.branch e = .yes ∧
    e.record check_4ff48313a194_89.branch check_4ff48313a194_89.response = .yes :=
  documented_iff check_4ff48313a194_89 e
example : tests check_4ff48313a194_89 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5
原文节选
第九十一条（节选）　构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_4ff48313a194_91 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_4ff48313a194_91 (e : Evidence) :
    inspectCase check_4ff48313a194_91 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4ff48313a194_91.situation = .yes ∧ e.responseScope check_4ff48313a194_91.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4ff48313a194_91.branch e = .yes ∧
    e.record check_4ff48313a194_91.branch check_4ff48313a194_91.response = .yes :=
  documented_iff check_4ff48313a194_91 e
example : tests check_4ff48313a194_91 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区玛纳斯非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963e4cd92e4872
原文节选
第二十四条（节选）　文化和旅游主管部门及其他有关部门工作人员，在玛纳斯非物质文化遗产保护工作中滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_f1681b35eb3d_24 : Rule :=
  ⟨"文化和旅游主管部门及其他有关部门工作人员，在玛纳斯非物质文化遗产保护工作中滥用职权、玩忽职守、徇私舞弊的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_f1681b35eb3d_24 (e : Evidence) :
    inspectCase check_f1681b35eb3d_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f1681b35eb3d_24.situation = .yes ∧ e.responseScope check_f1681b35eb3d_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f1681b35eb3d_24.branch e = .yes ∧
    e.record check_f1681b35eb3d_24.branch check_f1681b35eb3d_24.response = .yes :=
  documented_iff check_f1681b35eb3d_24 e
example : tests check_f1681b35eb3d_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9b9c84232eb
原文节选
第五十六条（节选）　违反本条例第三十条规定，在水源涵养区、饮用水水源保护区内和河流、湖泊、水库周围建设工业污染项目的，由县级以上人民政府环境保护主管部门责令停止违法行为，处十万元以上五十万元以下罚款，并报经有批准权的人民政府批准，责令拆除或者关闭。
责令事项及前提核对
-/
def check_b58c4cce1097_56 : Rule :=
  ⟨"违反本条例第三十条规定，在水源涵养区、饮用水水源保护区内和河流、湖泊、水库周围建设工业污染项目的", "由县级以上人民政府环境保护主管部门责令停止违法行为，处十万元以上五十万元以下罚款，并报经有批准权的人民政府批准，责令拆除或者关闭", .rectify⟩
theorem rule_b58c4cce1097_56 (e : Evidence) :
    inspectCase check_b58c4cce1097_56 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b58c4cce1097_56.situation = .yes ∧ e.responseScope check_b58c4cce1097_56.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b58c4cce1097_56.branch e = .yes ∧
    e.record check_b58c4cce1097_56.branch check_b58c4cce1097_56.response = .yes :=
  documented_iff check_b58c4cce1097_56 e
example : tests check_b58c4cce1097_56 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9b9c84232eb
原文节选
第六十一条（节选）　违反本条例第四十六条第一款规定，重点排污单位不公开或者不如实公开环境信息的，由县级以上人民政府环境保护主管部门责令公开，处一万元以上十万元以下罚款，并予以公告。
处罚条件及认定核对
-/
def check_b58c4cce1097_61 : Rule :=
  ⟨"违反本条例第四十六条第一款规定，重点排污单位不公开或者不如实公开环境信息的", "由县级以上人民政府环境保护主管部门责令公开，处一万元以上十万元以下罚款，并予以公告", .impose⟩
theorem rule_b58c4cce1097_61 (e : Evidence) :
    inspectCase check_b58c4cce1097_61 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b58c4cce1097_61.situation = .yes ∧ e.responseScope check_b58c4cce1097_61.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b58c4cce1097_61.branch e = .yes ∧
    e.record check_b58c4cce1097_61.branch check_b58c4cce1097_61.response = .yes :=
  documented_iff check_b58c4cce1097_61 e
example : tests check_b58c4cce1097_61 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9b9c84232eb
原文节选
第六十四条（节选）　违反本条例规定的其他行为，造成大气、水、土壤、噪声等环境污染的，依照有关法律法规的规定，由县级以上人民政府环境保护主管部门或者相关主管部门按照管理职权予以处罚。
处理依据转引核对
-/
def check_b58c4cce1097_64 : Rule :=
  ⟨"违反本条例规定的其他行为，造成大气、水、土壤、噪声等环境污染的", "依照有关法律法规的规定，由县级以上人民政府环境保护主管部门或者相关主管部门按照管理职权予以处罚", .refer⟩
theorem rule_b58c4cce1097_64 (e : Evidence) :
    inspectCase check_b58c4cce1097_64 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b58c4cce1097_64.situation = .yes ∧ e.responseScope check_b58c4cce1097_64.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b58c4cce1097_64.branch e = .yes ∧
    e.record check_b58c4cce1097_64.branch check_b58c4cce1097_64.response = .yes :=
  documented_iff check_b58c4cce1097_64 e
example : tests check_b58c4cce1097_64 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b069760922983
原文节选
第三十八条（节选）　屠宰场所名称、法定代表人（负责人）发生变更，未办理变更手续的，由县级以上人民政府农业农村主管部门责令限期改正；逾期不改正的，处一千元以上五千元以下的罚款。
责令事项及前提核对
-/
def check_fa1568400a61_38 : Rule :=
  ⟨"屠宰场所名称、法定代表人（负责人）发生变更，未办理变更手续的", "由县级以上人民政府农业农村主管部门责令限期改正", .rectify⟩
theorem rule_fa1568400a61_38 (e : Evidence) :
    inspectCase check_fa1568400a61_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fa1568400a61_38.situation = .yes ∧ e.responseScope check_fa1568400a61_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fa1568400a61_38.branch e = .yes ∧
    e.record check_fa1568400a61_38.branch check_fa1568400a61_38.response = .yes :=
  documented_iff check_fa1568400a61_38 e
example : tests check_fa1568400a61_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区矿产资源勘查投入监督管理规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190b4a7cb472999
原文节选
第十条（节选）　县级以上人民政府自然资源主管部门和其他有关部门工作人员在勘查投入监督管理工作中滥用职权、玩忽职守、徇私舞弊的，依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_55eebc574f1b_10 : Rule :=
  ⟨"县级以上人民政府自然资源主管部门和其他有关部门工作人员在勘查投入监督管理工作中滥用职权、玩忽职守、徇私舞弊的", "依法给予处分", .discipline⟩
theorem rule_55eebc574f1b_10 (e : Evidence) :
    inspectCase check_55eebc574f1b_10 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_55eebc574f1b_10.situation = .yes ∧ e.responseScope check_55eebc574f1b_10.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_55eebc574f1b_10.branch e = .yes ∧
    e.record check_55eebc574f1b_10.branch check_55eebc574f1b_10.response = .yes :=
  documented_iff check_55eebc574f1b_10 e
example : tests check_55eebc574f1b_10 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333208941d4
原文节选
第二十八条（节选）　逾期不实施建设的，按自动放弃采矿权处理，由原颁发采矿许可证的地质矿产主管部门注销采矿许可证。
处理依据转引核对
-/
def check_262cd64c1084_28 : Rule :=
  ⟨"逾期不实施建设的", "按自动放弃采矿权处理，由原颁发采矿许可证的地质矿产主管部门注销采矿许可证", .refer⟩
theorem rule_262cd64c1084_28 (e : Evidence) :
    inspectCase check_262cd64c1084_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_262cd64c1084_28.situation = .yes ∧ e.responseScope check_262cd64c1084_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_262cd64c1084_28.branch e = .yes ∧
    e.record check_262cd64c1084_28.branch check_262cd64c1084_28.response = .yes :=
  documented_iff check_262cd64c1084_28 e
example : tests check_262cd64c1084_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333208941d4
原文节选
第四十二条（节选）　未取得采矿许可证擅自采矿的，责令停止开采，赔偿损失，没收采出的矿产品和违法所得，可以并处采出的矿产品价值50%以下罚款；拒不停止开采，造成矿产资源破坏的，对直接责任人员依法追究刑事责任。
责令事项及前提核对
-/
def check_262cd64c1084_42 : Rule :=
  ⟨"未取得采矿许可证擅自采矿的", "责令停止开采，赔偿损失，没收采出的矿产品和违法所得，可以并处采出的矿产品价值50%以下罚款", .rectify⟩
theorem rule_262cd64c1084_42 (e : Evidence) :
    inspectCase check_262cd64c1084_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_262cd64c1084_42.situation = .yes ∧ e.responseScope check_262cd64c1084_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_262cd64c1084_42.branch e = .yes ∧
    e.record check_262cd64c1084_42.branch check_262cd64c1084_42.response = .yes :=
  documented_iff check_262cd64c1084_42 e
example : tests check_262cd64c1084_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333208941d4
原文节选
第四十四条（节选）　采取采富弃贫、采厚弃薄或者其他破坏性开采方法开采矿产资源，造成资源损失浪费的，处以相当于资源损失价值50%以下罚款，可以吊销采矿许可证。
处罚条件及认定核对
-/
def check_262cd64c1084_44 : Rule :=
  ⟨"采取采富弃贫、采厚弃薄或者其他破坏性开采方法开采矿产资源，造成资源损失浪费的", "处以相当于资源损失价值50%以下罚款，可以吊销采矿许可证", .impose⟩
theorem rule_262cd64c1084_44 (e : Evidence) :
    inspectCase check_262cd64c1084_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_262cd64c1084_44.situation = .yes ∧ e.responseScope check_262cd64c1084_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_262cd64c1084_44.branch e = .yes ∧
    e.record check_262cd64c1084_44.branch check_262cd64c1084_44.response = .yes :=
  documented_iff check_262cd64c1084_44 e
example : tests check_262cd64c1084_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f40eb851770f
原文节选
第四十二条（节选）　违反本条例第二十九条第二款规定，擅自拆除社会科学普及公共场馆、设施或者改变其用途的，由有关部门责令改正，给予行政处罚；造成损失的，依法承担民事责任；对负有责任的主管人员和其他直接责任人员，依法给予处分；构成犯罪的，依法追究刑事责任。
责令事项及前提核对
-/
def check_2908167ed3f8_42 : Rule :=
  ⟨"违反本条例第二十九条第二款规定，擅自拆除社会科学普及公共场馆、设施或者改变其用途的", "由有关部门责令改正，给予行政处罚", .rectify⟩
theorem rule_2908167ed3f8_42 (e : Evidence) :
    inspectCase check_2908167ed3f8_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2908167ed3f8_42.situation = .yes ∧ e.responseScope check_2908167ed3f8_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2908167ed3f8_42.branch e = .yes ∧
    e.record check_2908167ed3f8_42.branch check_2908167ed3f8_42.response = .yes :=
  documented_iff check_2908167ed3f8_42 e
example : tests check_2908167ed3f8_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f40eb851770f
原文节选
第四十三条（节选）　违反本条例第三十七条第二款规定，由有关部门责令其归还或者限期改正；对负有责任的主管人员和其他直接责任人员，依法给予处分；构成犯罪的，依法追究刑事责任。
责令事项及前提核对
-/
def check_2908167ed3f8_43 : Rule :=
  ⟨"违反本条例第三十七条第二款规定", "由有关部门责令其归还或者限期改正", .rectify⟩
theorem rule_2908167ed3f8_43 (e : Evidence) :
    inspectCase check_2908167ed3f8_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2908167ed3f8_43.situation = .yes ∧ e.responseScope check_2908167ed3f8_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2908167ed3f8_43.branch e = .yes ∧
    e.record check_2908167ed3f8_43.branch check_2908167ed3f8_43.response = .yes :=
  documented_iff check_2908167ed3f8_43 e
example : tests check_2908167ed3f8_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f40eb851770f
原文节选
第四十四条（节选）　国家工作人员在社会科学普及工作中玩忽职守、滥用职权、徇私舞弊的，由有关部门或者所在单位依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_2908167ed3f8_44 : Rule :=
  ⟨"国家工作人员在社会科学普及工作中玩忽职守、滥用职权、徇私舞弊的", "由有关部门或者所在单位依法给予处分", .discipline⟩
theorem rule_2908167ed3f8_44 (e : Evidence) :
    inspectCase check_2908167ed3f8_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2908167ed3f8_44.situation = .yes ∧ e.responseScope check_2908167ed3f8_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2908167ed3f8_44.branch e = .yes ∧
    e.record check_2908167ed3f8_44.branch check_2908167ed3f8_44.response = .yes :=
  documented_iff check_2908167ed3f8_44 e
example : tests check_2908167ed3f8_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f32160e5f1778
原文节选
第三十一条（节选）　违反本条例第十九条第三款规定的，由有关主管部门责令限期改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予行政处分。
责令事项及前提核对
-/
def check_48693efb5448_31 : Rule :=
  ⟨"违反本条例第十九条第三款规定的", "由有关主管部门责令限期改正", .rectify⟩
theorem rule_48693efb5448_31 (e : Evidence) :
    inspectCase check_48693efb5448_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_48693efb5448_31.situation = .yes ∧ e.responseScope check_48693efb5448_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_48693efb5448_31.branch e = .yes ∧
    e.record check_48693efb5448_31.branch check_48693efb5448_31.response = .yes :=
  documented_iff check_48693efb5448_31 e
example : tests check_48693efb5448_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f32160e5f1778
原文节选
第三十二条（节选）　违反本条例第二十五条第四款规定的，由有关主管部门责令限期归还；对直接负责的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任。
责令事项及前提核对
-/
def check_48693efb5448_32 : Rule :=
  ⟨"违反本条例第二十五条第四款规定的", "由有关主管部门责令限期归还", .rectify⟩
theorem rule_48693efb5448_32 (e : Evidence) :
    inspectCase check_48693efb5448_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_48693efb5448_32.situation = .yes ∧ e.responseScope check_48693efb5448_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_48693efb5448_32.branch e = .yes ∧
    e.record check_48693efb5448_32.branch check_48693efb5448_32.response = .yes :=
  documented_iff check_48693efb5448_32 e
example : tests check_48693efb5448_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f32160e5f1778
原文节选
第三十三条（节选）　国家工作人员在科普工作中滥用职权、玩忽职守、徇私舞弊的，由有关主管部门依法给予行政处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_48693efb5448_33 : Rule :=
  ⟨"国家工作人员在科普工作中滥用职权、玩忽职守、徇私舞弊的", "由有关主管部门依法给予行政处分", .discipline⟩
theorem rule_48693efb5448_33 (e : Evidence) :
    inspectCase check_48693efb5448_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_48693efb5448_33.situation = .yes ∧ e.responseScope check_48693efb5448_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_48693efb5448_33.branch e = .yes ∧
    e.record check_48693efb5448_33.branch check_48693efb5448_33.response = .yes :=
  documented_iff check_48693efb5448_33 e
example : tests check_48693efb5448_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f32160e5f1778
原文节选
第三十四条（节选）　违反本条例规定，应当给予处罚的其他行为，依照有关法律、法规的规定予以处罚。
处罚条件及认定核对
-/
def check_48693efb5448_34 : Rule :=
  ⟨"违反本条例规定", "应当给予处罚的其他行为，依照有关法律、法规的规定予以处罚", .impose⟩
theorem rule_48693efb5448_34 (e : Evidence) :
    inspectCase check_48693efb5448_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_48693efb5448_34.situation = .yes ∧ e.responseScope check_48693efb5448_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_48693efb5448_34.branch e = .yes ∧
    e.record check_48693efb5448_34.branch check_48693efb5448_34.response = .yes :=
  documented_iff check_48693efb5448_34 e
example : tests check_48693efb5448_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e96018611415a234dda
原文节选
第五十四条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_66cf3fe83bc4_54 : Rule :=
  ⟨"违反本条例规定的行为，法律法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_66cf3fe83bc4_54 (e : Evidence) :
    inspectCase check_66cf3fe83bc4_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_66cf3fe83bc4_54.situation = .yes ∧ e.responseScope check_66cf3fe83bc4_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_66cf3fe83bc4_54.branch e = .yes ∧
    e.record check_66cf3fe83bc4_54.branch check_66cf3fe83bc4_54.response = .yes :=
  documented_iff check_66cf3fe83bc4_54 e
example : tests check_66cf3fe83bc4_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3167c2691529
原文节选
第二十五条（节选）　违反本条例第五条第一款规定的，县级以上人民政府统计机构应当责令其所在单位安排其参加统计业务培训或者调整其工作。
责令事项及前提核对
-/
def check_411e0661be46_25 : Rule :=
  ⟨"违反本条例第五条第一款规定的", "县级以上人民政府统计机构应当责令其所在单位安排其参加统计业务培训或者调整其工作", .rectify⟩
theorem rule_411e0661be46_25 (e : Evidence) :
    inspectCase check_411e0661be46_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_411e0661be46_25.situation = .yes ∧ e.responseScope check_411e0661be46_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_411e0661be46_25.branch e = .yes ∧
    e.record check_411e0661be46_25.branch check_411e0661be46_25.response = .yes :=
  documented_iff check_411e0661be46_25 e
example : tests check_411e0661be46_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3167c2691529
原文节选
第二十六条（节选）　未按规定报经审批或者备案，擅自制发统计报表的，由县级以上人民政府统计机构责令其限期改正，并予以通报批评。
责令事项及前提核对
-/
def check_411e0661be46_26 : Rule :=
  ⟨"未按规定报经审批或者备案，擅自制发统计报表的", "由县级以上人民政府统计机构责令其限期改正，并予以通报批评", .rectify⟩
theorem rule_411e0661be46_26 (e : Evidence) :
    inspectCase check_411e0661be46_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_411e0661be46_26.situation = .yes ∧ e.responseScope check_411e0661be46_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_411e0661be46_26.branch e = .yes ∧
    e.record check_411e0661be46_26.branch check_411e0661be46_26.response = .yes :=
  documented_iff check_411e0661be46_26 e
example : tests check_411e0661be46_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018353df5ec2122b
原文节选
第四十四条（节选）　违反本条例规定，未设置养老服务设施的，由上一级人民政府通报批评，并责令改正。
责令事项及前提核对
-/
def check_5483536fd485_44 : Rule :=
  ⟨"违反本条例规定，未设置养老服务设施的", "由上一级人民政府通报批评，并责令改正", .rectify⟩
theorem rule_5483536fd485_44 (e : Evidence) :
    inspectCase check_5483536fd485_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5483536fd485_44.situation = .yes ∧ e.responseScope check_5483536fd485_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5483536fd485_44.branch e = .yes ∧
    e.record check_5483536fd485_44.branch check_5483536fd485_44.response = .yes :=
  documented_iff check_5483536fd485_44 e
example : tests check_5483536fd485_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018353df5ec2122b
原文节选
第四十五条（节选）　国家机关及其工作人员滥用职权、玩忽职守、徇私舞弊，损害老年人合法权益的，依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_5483536fd485_45 : Rule :=
  ⟨"国家机关及其工作人员滥用职权、玩忽职守、徇私舞弊，损害老年人合法权益的", "依法给予处分", .discipline⟩
theorem rule_5483536fd485_45 (e : Evidence) :
    inspectCase check_5483536fd485_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5483536fd485_45.situation = .yes ∧ e.responseScope check_5483536fd485_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5483536fd485_45.branch e = .yes ∧
    e.record check_5483536fd485_45.branch check_5483536fd485_45.response = .yes :=
  documented_iff check_5483536fd485_45 e
example : tests check_5483536fd485_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2e4a8d84ae6
原文节选
第五十四条（节选）　违反本条例规定的其他行为，由相关主管部门依法处罚，构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_ff72401dd178_54 : Rule :=
  ⟨"违反本条例规定的其他行为，由相关主管部门依法处罚，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_ff72401dd178_54 (e : Evidence) :
    inspectCase check_ff72401dd178_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ff72401dd178_54.situation = .yes ∧ e.responseScope check_ff72401dd178_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ff72401dd178_54.branch e = .yes ∧
    e.record check_ff72401dd178_54.branch check_ff72401dd178_54.response = .yes :=
  documented_iff check_ff72401dd178_54 e
example : tests check_ff72401dd178_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区边境管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018611493f346a6f
原文节选
第三十五条（节选）　违反本条例规定，非法出入跨境经贸合作区，或者进入跨境经贸合作区的人员超出限定时间的，处五百元以上一千元以下罚款；情节严重的，处一千元以上五千元以下罚款。
处罚条件及认定核对
-/
def check_a83d2f297a4a_35 : Rule :=
  ⟨"违反本条例规定，非法出入跨境经贸合作区，或者进入跨境经贸合作区的人员超出限定时间的", "处五百元以上一千元以下罚款", .impose⟩
theorem rule_a83d2f297a4a_35 (e : Evidence) :
    inspectCase check_a83d2f297a4a_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a83d2f297a4a_35.situation = .yes ∧ e.responseScope check_a83d2f297a4a_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a83d2f297a4a_35.branch e = .yes ∧
    e.record check_a83d2f297a4a_35.branch check_a83d2f297a4a_35.response = .yes :=
  documented_iff check_a83d2f297a4a_35 e
example : tests check_a83d2f297a4a_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区边境管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018611493f346a6f
原文节选
第三十八条（节选）　边境管理工作人员玩忽职守、滥用职权、徇私舞弊的，由其所在单位或者上级主管部门依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_a83d2f297a4a_38 : Rule :=
  ⟨"边境管理工作人员玩忽职守、滥用职权、徇私舞弊的", "由其所在单位或者上级主管部门依法给予处分", .discipline⟩
theorem rule_a83d2f297a4a_38 (e : Evidence) :
    inspectCase check_a83d2f297a4a_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a83d2f297a4a_38.situation = .yes ∧ e.responseScope check_a83d2f297a4a_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a83d2f297a4a_38.branch e = .yes ∧
    e.record check_a83d2f297a4a_38.branch check_a83d2f297a4a_38.response = .yes :=
  documented_iff check_a83d2f297a4a_38 e
example : tests check_a83d2f297a4a_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f0b12ba4
原文节选
第四十三条（节选）　违反本条例第三十三条第一款规定未参加年度审验的，由县级以上交通运输主管部门责令改正，处五百元以上一千元以下罚款；未进行年度审验超过六个月的，由原发证部门依法办理车辆道路运输证的注销手续。
责令事项及前提核对
-/
def check_cf90d061170f_43 : Rule :=
  ⟨"违反本条例第三十三条第一款规定未参加年度审验的", "由县级以上交通运输主管部门责令改正，处五百元以上一千元以下罚款", .rectify⟩
theorem rule_cf90d061170f_43 (e : Evidence) :
    inspectCase check_cf90d061170f_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cf90d061170f_43.situation = .yes ∧ e.responseScope check_cf90d061170f_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cf90d061170f_43.branch e = .yes ∧
    e.record check_cf90d061170f_43.branch check_cf90d061170f_43.response = .yes :=
  documented_iff check_cf90d061170f_43 e
example : tests check_cf90d061170f_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区邮政条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681228a0f30110
原文节选
第五十三条（节选）　违反本条例第二十七条第一、三、四、六项规定的，由邮政管理机构责令改正，处一万元以上五万元以下罚款；有违法所得的，没收违法所得。
责令事项及前提核对
-/
def check_2a37d639f7de_53 : Rule :=
  ⟨"违反本条例第二十七条第一、三、四、六项规定的", "由邮政管理机构责令改正，处一万元以上五万元以下罚款", .rectify⟩
theorem rule_2a37d639f7de_53 (e : Evidence) :
    inspectCase check_2a37d639f7de_53 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2a37d639f7de_53.situation = .yes ∧ e.responseScope check_2a37d639f7de_53.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2a37d639f7de_53.branch e = .yes ∧
    e.record check_2a37d639f7de_53.branch check_2a37d639f7de_53.response = .yes :=
  documented_iff check_2a37d639f7de_53 e
example : tests check_2a37d639f7de_53 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区邮政条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681228a0f30110
原文节选
第五十四条（节选）　违反本条例第三十条规定的，由邮政管理机构责令改正，可以处一万元以上三万元以下罚款；未办理企业变更登记的，由企业登记主管部门依法予以处罚。
责令事项及前提核对
-/
def check_2a37d639f7de_54 : Rule :=
  ⟨"违反本条例第三十条规定的", "由邮政管理机构责令改正，可以处一万元以上三万元以下罚款", .rectify⟩
theorem rule_2a37d639f7de_54 (e : Evidence) :
    inspectCase check_2a37d639f7de_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2a37d639f7de_54.situation = .yes ∧ e.responseScope check_2a37d639f7de_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2a37d639f7de_54.branch e = .yes ∧
    e.record check_2a37d639f7de_54.branch check_2a37d639f7de_54.response = .yes :=
  documented_iff check_2a37d639f7de_54 e
example : tests check_2a37d639f7de_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区邮政条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681228a0f30110
原文节选
第五十五条（节选）　违反本条例第三十二条、第三十三条第一款、第三十四条第一款、第三十九条第三款规定的，由邮政管理机构责令改正，可以处二千元以上一万元以下罚款。
责令事项及前提核对
-/
def check_2a37d639f7de_55 : Rule :=
  ⟨"违反本条例第三十二条、第三十三条第一款、第三十四条第一款、第三十九条第三款规定的", "由邮政管理机构责令改正，可以处二千元以上一万元以下罚款", .rectify⟩
theorem rule_2a37d639f7de_55 (e : Evidence) :
    inspectCase check_2a37d639f7de_55 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2a37d639f7de_55.situation = .yes ∧ e.responseScope check_2a37d639f7de_55.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2a37d639f7de_55.branch e = .yes ∧
    e.record check_2a37d639f7de_55.branch check_2a37d639f7de_55.response = .yes :=
  documented_iff check_2a37d639f7de_55 e
example : tests check_2a37d639f7de_55 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区邮政条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681228a0f30110
原文节选
第五十九条（节选）　邮政管理机构和其他有关行政机关工作人员滥用职权、玩忽职守、徇私舞弊的，由其所在单位或者有关主管部门对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_2a37d639f7de_59 : Rule :=
  ⟨"邮政管理机构和其他有关行政机关工作人员滥用职权、玩忽职守、徇私舞弊的", "由其所在单位或者有关主管部门对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_2a37d639f7de_59 (e : Evidence) :
    inspectCase check_2a37d639f7de_59 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2a37d639f7de_59.situation = .yes ∧ e.responseScope check_2a37d639f7de_59.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2a37d639f7de_59.branch e = .yes ∧
    e.record check_2a37d639f7de_59.branch check_2a37d639f7de_59.response = .yes :=
  documented_iff check_2a37d639f7de_59 e
example : tests check_2a37d639f7de_59 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9c9765534b4
原文节选
第二十七条（节选）　违反本条例规定，采集野生植物造成植被破坏的，由野生植物行政主管部门责令其限期恢复植被。
责令事项及前提核对
-/
def check_e2f21b789202_27 : Rule :=
  ⟨"违反本条例规定，采集野生植物造成植被破坏的", "由野生植物行政主管部门责令其限期恢复植被", .rectify⟩
theorem rule_e2f21b789202_27 (e : Evidence) :
    inspectCase check_e2f21b789202_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e2f21b789202_27.situation = .yes ∧ e.responseScope check_e2f21b789202_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e2f21b789202_27.branch e = .yes ∧
    e.record check_e2f21b789202_27.branch check_e2f21b789202_27.response = .yes :=
  documented_iff check_e2f21b789202_27 e
example : tests check_e2f21b789202_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9c9765534b4
原文节选
第二十八条（节选）　违反本条例规定，伪造、转让、倒卖采集证或者有关批准文件的，由野生植物行政主管部门予以收缴，没收违法所得，可以并处5万元以下罚款。
处罚条件及认定核对
-/
def check_e2f21b789202_28 : Rule :=
  ⟨"违反本条例规定，伪造、转让、倒卖采集证或者有关批准文件的", "由野生植物行政主管部门予以收缴，没收违法所得，可以并处5万元以下罚款", .impose⟩
theorem rule_e2f21b789202_28 (e : Evidence) :
    inspectCase check_e2f21b789202_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e2f21b789202_28.situation = .yes ∧ e.responseScope check_e2f21b789202_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e2f21b789202_28.branch e = .yes ∧
    e.record check_e2f21b789202_28.branch check_e2f21b789202_28.response = .yes :=
  documented_iff check_e2f21b789202_28 e
example : tests check_e2f21b789202_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9c9765534b4
原文节选
第三十条（节选）　野生植物行政主管部门及其工作人员越权发放采集证、滥发采集证或者出具虚假产地证明的，由其所在单位或者有关主管部门对直接负责的主管人员和其他直接责任人员给予行政处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_e2f21b789202_30 : Rule :=
  ⟨"野生植物行政主管部门及其工作人员越权发放采集证、滥发采集证或者出具虚假产地证明的", "由其所在单位或者有关主管部门对直接负责的主管人员和其他直接责任人员给予行政处分", .discipline⟩
theorem rule_e2f21b789202_30 (e : Evidence) :
    inspectCase check_e2f21b789202_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e2f21b789202_30.situation = .yes ∧ e.responseScope check_e2f21b789202_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e2f21b789202_30.branch e = .yes ∧
    e.record check_e2f21b789202_30.branch check_e2f21b789202_30.response = .yes :=
  documented_iff check_e2f21b789202_30 e
example : tests check_e2f21b789202_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9c9765534b4
原文节选
第三十一条（节选）　违反本条例规定，应当给予处罚的其他行为，依照有关法律、法规的规定予以处罚。
处罚条件及认定核对
-/
def check_e2f21b789202_31 : Rule :=
  ⟨"违反本条例规定", "应当给予处罚的其他行为，依照有关法律、法规的规定予以处罚", .impose⟩
theorem rule_e2f21b789202_31 (e : Evidence) :
    inspectCase check_e2f21b789202_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e2f21b789202_31.situation = .yes ∧ e.responseScope check_e2f21b789202_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e2f21b789202_31.branch e = .yes ∧
    e.record check_e2f21b789202_31.branch check_e2f21b789202_31.response = .yes :=
  documented_iff check_e2f21b789202_31 e
example : tests check_e2f21b789202_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区铁路安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6dec569861a4
原文节选
第四十二条（节选）　铁路沿线各级人民政府、有关部门在铁路安全管理工作中滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_4dbc59060259_42 : Rule :=
  ⟨"铁路沿线各级人民政府、有关部门在铁路安全管理工作中滥用职权、玩忽职守、徇私舞弊的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_4dbc59060259_42 (e : Evidence) :
    inspectCase check_4dbc59060259_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4dbc59060259_42.situation = .yes ∧ e.responseScope check_4dbc59060259_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4dbc59060259_42.branch e = .yes ∧
    e.record check_4dbc59060259_42.branch check_4dbc59060259_42.response = .yes :=
  documented_iff check_4dbc59060259_42 e
example : tests check_4dbc59060259_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区铁路安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6dec569861a4
原文节选
第四十三条（节选）　铁路运输企业未依法履行安全管理职责和企业安全生产主体责任的，由铁路监管部门责令改正；对直接负责的主管人员和其他直接责任人员依法给予处分。
责令事项及前提核对
-/
def check_4dbc59060259_43 : Rule :=
  ⟨"铁路运输企业未依法履行安全管理职责和企业安全生产主体责任的", "由铁路监管部门责令改正", .rectify⟩
theorem rule_4dbc59060259_43 (e : Evidence) :
    inspectCase check_4dbc59060259_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4dbc59060259_43.situation = .yes ∧ e.responseScope check_4dbc59060259_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4dbc59060259_43.branch e = .yes ∧
    e.record check_4dbc59060259_43.branch check_4dbc59060259_43.response = .yes :=
  documented_iff check_4dbc59060259_43 e
example : tests check_4dbc59060259_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区防范和惩治网络传播虚假信息条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282664f268ed
原文节选
第二十条（节选）　违反本条例规定，应当给予处罚的其他行为，依照有关法律法规的规定给予处罚。
处罚条件及认定核对
-/
def check_9f36dea8153e_20 : Rule :=
  ⟨"违反本条例规定", "应当给予处罚的其他行为，依照有关法律法规的规定给予处罚", .impose⟩
theorem rule_9f36dea8153e_20 (e : Evidence) :
    inspectCase check_9f36dea8153e_20 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9f36dea8153e_20.situation = .yes ∧ e.responseScope check_9f36dea8153e_20.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9f36dea8153e_20.branch e = .yes ∧
    e.record check_9f36dea8153e_20.branch check_9f36dea8153e_20.response = .yes :=
  documented_iff check_9f36dea8153e_20 e
example : tests check_9f36dea8153e_20 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区集体协商条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d305e52df6726
原文节选
第四十九条（节选）　人力资源和社会保障等行政部门及其工作人员在集体协商工作中，滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员，依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_505ecf508649_49 : Rule :=
  ⟨"人力资源和社会保障等行政部门及其工作人员在集体协商工作中，滥用职权、玩忽职守、徇私舞弊的", "对直接负责的主管人员和其他直接责任人员，依法给予处分", .discipline⟩
theorem rule_505ecf508649_49 (e : Evidence) :
    inspectCase check_505ecf508649_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_505ecf508649_49.situation = .yes ∧ e.responseScope check_505ecf508649_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_505ecf508649_49.branch e = .yes ∧
    e.record check_505ecf508649_49.branch check_505ecf508649_49.response = .yes :=
  documented_iff check_505ecf508649_49 e
example : tests check_505ecf508649_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区非公有制企业工会条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d70d7a80a2d3f
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_f13fb516ab1d_33 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_f13fb516ab1d_33 (e : Evidence) :
    inspectCase check_f13fb516ab1d_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f13fb516ab1d_33.situation = .yes ∧ e.responseScope check_f13fb516ab1d_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f13fb516ab1d_33.branch e = .yes ∧
    e.record check_f13fb516ab1d_33.branch check_f13fb516ab1d_33.response = .yes :=
  documented_iff check_f13fb516ab1d_33 e
example : tests check_f13fb516ab1d_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637ed56a102b5
原文节选
第四十六条（节选）　学校及其教职员工违反本条例规定，不履行预防未成年人犯罪工作职责，或者虐待、歧视相关未成年人的，由教育行政等部门责令改正，通报批评；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
责令事项及前提核对
-/
def check_6ebf0ceac28a_46 : Rule :=
  ⟨"学校及其教职员工违反本条例规定，不履行预防未成年人犯罪工作职责，或者虐待、歧视相关未成年人的", "由教育行政等部门责令改正，通报批评", .rectify⟩
theorem rule_6ebf0ceac28a_46 (e : Evidence) :
    inspectCase check_6ebf0ceac28a_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6ebf0ceac28a_46.situation = .yes ∧ e.responseScope check_6ebf0ceac28a_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6ebf0ceac28a_46.branch e = .yes ∧
    e.record check_6ebf0ceac28a_46.branch check_6ebf0ceac28a_46.response = .yes :=
  documented_iff check_6ebf0ceac28a_46 e
example : tests check_6ebf0ceac28a_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637ed56a102b5
原文节选
第四十八条（节选）　国家机关及其工作人员在预防未成年人犯罪工作中滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员，依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_6ebf0ceac28a_48 : Rule :=
  ⟨"国家机关及其工作人员在预防未成年人犯罪工作中滥用职权、玩忽职守、徇私舞弊的", "对直接负责的主管人员和其他直接责任人员，依法给予处分", .discipline⟩
theorem rule_6ebf0ceac28a_48 (e : Evidence) :
    inspectCase check_6ebf0ceac28a_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6ebf0ceac28a_48.situation = .yes ∧ e.responseScope check_6ebf0ceac28a_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6ebf0ceac28a_48.branch e = .yes ∧
    e.record check_6ebf0ceac28a_48.branch check_6ebf0ceac28a_48.response = .yes :=
  documented_iff check_6ebf0ceac28a_48 e
example : tests check_6ebf0ceac28a_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区食品小作坊、小餐饮店、小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d3016811ec9ad2015d
原文节选
第四十一条（节选）　违反本条例第十一条规定所列行为之一的，由县级以上人民政府市场监督管理部门处二千元以上一万元以下罚款；情节严重的，处一万元以上三万元以下罚款，并没收违法所得和违法生产经营的食品、食品原料等物品。
处罚条件及认定核对
-/
def check_60dd0b435128_41 : Rule :=
  ⟨"违反本条例第十一条规定所列行为之一的", "由县级以上人民政府市场监督管理部门处二千元以上一万元以下罚款", .impose⟩
theorem rule_60dd0b435128_41 (e : Evidence) :
    inspectCase check_60dd0b435128_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_60dd0b435128_41.situation = .yes ∧ e.responseScope check_60dd0b435128_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_60dd0b435128_41.branch e = .yes ∧
    e.record check_60dd0b435128_41.branch check_60dd0b435128_41.response = .yes :=
  documented_iff check_60dd0b435128_41 e
example : tests check_60dd0b435128_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区食品小作坊、小餐饮店、小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d3016811ec9ad2015d
原文节选
第四十五条（节选）　食品摊贩违反本条例第二十九条第二款、第三十一条第一项规定的，由城市管理行政执法部门依照有关法律、法规予以处罚。
处罚条件及认定核对
-/
def check_60dd0b435128_45 : Rule :=
  ⟨"食品摊贩违反本条例第二十九条第二款、第三十一条第一项规定的", "由城市管理行政执法部门依照有关法律、法规予以处罚", .impose⟩
theorem rule_60dd0b435128_45 (e : Evidence) :
    inspectCase check_60dd0b435128_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_60dd0b435128_45.situation = .yes ∧ e.responseScope check_60dd0b435128_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_60dd0b435128_45.branch e = .yes ∧
    e.record check_60dd0b435128_45.branch check_60dd0b435128_45.response = .yes :=
  documented_iff check_60dd0b435128_45 e
example : tests check_60dd0b435128_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd1375c0d1e5e
原文节选
第五十八条（节选）　违反本条例第十三条规定，勘察、设计单位未按照工程建设强制性标准进行勘察、设计的，由自治区交通运输综合行政执法机构责令改正，处十万元以上三十万元以下罚款。
责令事项及前提核对
-/
def check_da3c012ad40b_58 : Rule :=
  ⟨"违反本条例第十三条规定，勘察、设计单位未按照工程建设强制性标准进行勘察、设计的", "由自治区交通运输综合行政执法机构责令改正，处十万元以上三十万元以下罚款", .rectify⟩
theorem rule_da3c012ad40b_58 (e : Evidence) :
    inspectCase check_da3c012ad40b_58 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_da3c012ad40b_58.situation = .yes ∧ e.responseScope check_da3c012ad40b_58.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_da3c012ad40b_58.branch e = .yes ∧
    e.record check_da3c012ad40b_58.branch check_da3c012ad40b_58.response = .yes :=
  documented_iff check_da3c012ad40b_58 e
example : tests check_da3c012ad40b_58 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
