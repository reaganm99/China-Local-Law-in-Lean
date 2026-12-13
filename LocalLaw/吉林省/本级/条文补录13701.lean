import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《吉林伊通火山群国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016850625e340c86
原文节选
第二十一条（节选）　违反本条例规定，给保护区造成损失的，由生态环境主管部门依据有关法律、法规规定责令其赔偿损失。
责令事项及前提核对
-/
def check_812a4f9f750c_21 : Rule :=
  ⟨"违反本条例规定，给保护区造成损失的", "由生态环境主管部门依据有关法律、法规规定责令其赔偿损失", .rectify⟩
theorem rule_812a4f9f750c_21 (e : Evidence) :
    inspectCase check_812a4f9f750c_21 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_812a4f9f750c_21.situation = .yes ∧ e.responseScope check_812a4f9f750c_21.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_812a4f9f750c_21.branch e = .yes ∧
    e.record check_812a4f9f750c_21.branch check_812a4f9f750c_21.response = .yes :=
  documented_iff check_812a4f9f750c_21 e
example : tests check_812a4f9f750c_21 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《吉林省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821a64f6370
原文节选
第五十条（节选）　县级以上人民政府专利行政主管部门的工作人员及其他国家机关相关工作人员在专利工作中玩忽职守、滥用职权、徇私舞弊，尚不构成犯罪的，依法给予处分。
处分对象及认定核对
-/
def check_8ba98cc32898_50 : Rule :=
  ⟨"县级以上人民政府专利行政主管部门的工作人员及其他国家机关相关工作人员在专利工作中玩忽职守、滥用职权、徇私舞弊，尚不构成犯罪的", "依法给予处分", .discipline⟩
theorem rule_8ba98cc32898_50 (e : Evidence) :
    inspectCase check_8ba98cc32898_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8ba98cc32898_50.situation = .yes ∧ e.responseScope check_8ba98cc32898_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8ba98cc32898_50.branch e = .yes ∧
    e.record check_8ba98cc32898_50.branch check_8ba98cc32898_50.response = .yes :=
  documented_iff check_8ba98cc32898_50 e
example : tests check_8ba98cc32898_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《吉林省人参产业条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e0378b01fe5
原文节选
第四十六条（节选）　违反本条例第十三条规定，未遵守相关法律法规以及人参标准化种植规程造成森林、林木、林地破坏的，依照《中华人民共和国森林法》、《中华人民共和国森林法实施条例》等有关规定进行处罚。
处理依据转引核对
-/
def check_2e4d9cf7473b_46 : Rule :=
  ⟨"违反本条例第十三条规定，未遵守相关法律法规以及人参标准化种植规程造成森林、林木、林地破坏的", "依照《中华人民共和国森林法》、《中华人民共和国森林法实施条例》等有关规定进行处罚", .refer⟩
theorem rule_2e4d9cf7473b_46 (e : Evidence) :
    inspectCase check_2e4d9cf7473b_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2e4d9cf7473b_46.situation = .yes ∧ e.responseScope check_2e4d9cf7473b_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2e4d9cf7473b_46.branch e = .yes ∧
    e.record check_2e4d9cf7473b_46.branch check_2e4d9cf7473b_46.response = .yes :=
  documented_iff check_2e4d9cf7473b_46 e
example : tests check_2e4d9cf7473b_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《吉林省人参产业条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e0378b01fe5
原文节选
第四十九条（节选）　网络交易平台经营者违反本条例第二十五条规定，不履行法定核验、登记义务，有关信息报送义务，商品和服务信息、交易信息保存义务的，依照《中华人民共和国电子商务法》、《中华人民共和国食品安全法》等有关规定进行处罚。
处理依据转引核对
-/
def check_2e4d9cf7473b_49 : Rule :=
  ⟨"网络交易平台经营者违反本条例第二十五条规定，不履行法定核验、登记义务，有关信息报送义务，商品和服务信息、交易信息保存义务的", "依照《中华人民共和国电子商务法》、《中华人民共和国食品安全法》等有关规定进行处罚", .refer⟩
theorem rule_2e4d9cf7473b_49 (e : Evidence) :
    inspectCase check_2e4d9cf7473b_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2e4d9cf7473b_49.situation = .yes ∧ e.responseScope check_2e4d9cf7473b_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2e4d9cf7473b_49.branch e = .yes ∧
    e.record check_2e4d9cf7473b_49.branch check_2e4d9cf7473b_49.response = .yes :=
  documented_iff check_2e4d9cf7473b_49 e
example : tests check_2e4d9cf7473b_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《吉林省人才发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a27048e0663
原文节选
第五十四条（节选）　受县级以上人民政府相关部门委托为人才提供便利服务的企业事业单位，未按照政府购买服务协议履行服务义务的，由县级以上人民政府相关部门依法追究法律责任。
追责前提及认定核对
-/
def check_50c38a60dc92_54 : Rule :=
  ⟨"受县级以上人民政府相关部门委托为人才提供便利服务的企业事业单位，未按照政府购买服务协议履行服务义务的", "由县级以上人民政府相关部门依法追究法律责任", .liability⟩
theorem rule_50c38a60dc92_54 (e : Evidence) :
    inspectCase check_50c38a60dc92_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_50c38a60dc92_54.situation = .yes ∧ e.responseScope check_50c38a60dc92_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_50c38a60dc92_54.branch e = .yes ∧
    e.record check_50c38a60dc92_54.branch check_50c38a60dc92_54.response = .yes :=
  documented_iff check_50c38a60dc92_54 e
example : tests check_50c38a60dc92_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《吉林省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c148ac9e0569
原文节选
第五十三条（节选）　工会工作人员不依法履行职责或者损害职工权益，尚不构成犯罪的，由同级工会或者上一级工会责令改正或者依法给予处分。
责令事项及前提核对
-/
def check_044effc70ce4_53 : Rule :=
  ⟨"工会工作人员不依法履行职责或者损害职工权益，尚不构成犯罪的", "由同级工会或者上一级工会责令改正或者依法给予处分", .rectify⟩
theorem rule_044effc70ce4_53 (e : Evidence) :
    inspectCase check_044effc70ce4_53 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_044effc70ce4_53.situation = .yes ∧ e.responseScope check_044effc70ce4_53.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_044effc70ce4_53.branch e = .yes ∧
    e.record check_044effc70ce4_53.branch check_044effc70ce4_53.response = .yes :=
  documented_iff check_044effc70ce4_53 e
example : tests check_044effc70ce4_53 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《吉林省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c148ac9e0569
原文节选
第五十四条（节选）　县级以上人民政府人力资源和社会保障行政部门工作人员在履行职责中，滥用职权尚不构成犯罪的，责令改正或者依法给予处分。
责令事项及前提核对
-/
def check_044effc70ce4_54 : Rule :=
  ⟨"县级以上人民政府人力资源和社会保障行政部门工作人员在履行职责中，滥用职权尚不构成犯罪的", "责令改正或者依法给予处分", .rectify⟩
theorem rule_044effc70ce4_54 (e : Evidence) :
    inspectCase check_044effc70ce4_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_044effc70ce4_54.situation = .yes ∧ e.responseScope check_044effc70ce4_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_044effc70ce4_54.branch e = .yes ∧
    e.record check_044effc70ce4_54.branch check_044effc70ce4_54.response = .yes :=
  documented_iff check_044effc70ce4_54 e
example : tests check_044effc70ce4_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《吉林省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821a1d7636c
原文节选
第三十九条（节选）　县级以上人民政府新闻出版广电部门或者其他有关部门及其工作人员侵占、挪用全民阅读经费、物资，尚不构成犯罪的，由主管部门给予处分。
处分对象及认定核对
-/
def check_e2c4a707c4fe_39 : Rule :=
  ⟨"县级以上人民政府新闻出版广电部门或者其他有关部门及其工作人员侵占、挪用全民阅读经费、物资，尚不构成犯罪的", "由主管部门给予处分", .discipline⟩
theorem rule_e2c4a707c4fe_39 (e : Evidence) :
    inspectCase check_e2c4a707c4fe_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e2c4a707c4fe_39.situation = .yes ∧ e.responseScope check_e2c4a707c4fe_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e2c4a707c4fe_39.branch e = .yes ∧
    e.record check_e2c4a707c4fe_39.branch check_e2c4a707c4fe_39.response = .yes :=
  documented_iff check_e2c4a707c4fe_39 e
example : tests check_e2c4a707c4fe_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《吉林省公证条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c14d116d0584
原文节选
第四十八条（节选）　司法行政部门及其工作人员在履行职务过程中，滥用职权、玩忽职守、徇私舞弊、干预公证机构依法独立行使公证职能，干预公证员依法执业行为，尚不构成犯罪的，依法给予行政处分。
处分对象及认定核对
-/
def check_250f28f7f8c9_48 : Rule :=
  ⟨"司法行政部门及其工作人员在履行职务过程中，滥用职权、玩忽职守、徇私舞弊、干预公证机构依法独立行使公证职能，干预公证员依法执业行为，尚不构成犯罪的", "依法给予行政处分", .discipline⟩
theorem rule_250f28f7f8c9_48 (e : Evidence) :
    inspectCase check_250f28f7f8c9_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_250f28f7f8c9_48.situation = .yes ∧ e.responseScope check_250f28f7f8c9_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_250f28f7f8c9_48.branch e = .yes ∧
    e.record check_250f28f7f8c9_48.branch check_250f28f7f8c9_48.response = .yes :=
  documented_iff check_250f28f7f8c9_48 e
example : tests check_250f28f7f8c9_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《吉林省农村土地承包经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea4c0029c5
原文节选
第四十二条（节选）　各级人民政府农业行政主管部门工作人员玩忽职守、滥用职权、徇私舞弊，给集体经济组织或者承包经营者造成经济损失尚不构成犯罪的，由其所在单位给予行政处分。
处分对象及认定核对
-/
def check_a225ee1f527c_42 : Rule :=
  ⟨"各级人民政府农业行政主管部门工作人员玩忽职守、滥用职权、徇私舞弊，给集体经济组织或者承包经营者造成经济损失尚不构成犯罪的", "由其所在单位给予行政处分", .discipline⟩
theorem rule_a225ee1f527c_42 (e : Evidence) :
    inspectCase check_a225ee1f527c_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a225ee1f527c_42.situation = .yes ∧ e.responseScope check_a225ee1f527c_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a225ee1f527c_42.branch e = .yes ∧
    e.record check_a225ee1f527c_42.branch check_a225ee1f527c_42.response = .yes :=
  documented_iff check_a225ee1f527c_42 e
example : tests check_a225ee1f527c_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《吉林省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285859fc17af
原文节选
第三十五条（节选）　构成犯罪的，追究刑事责任；（六）平调集体资产的，责令退回平调资产，赔偿损失，处以有关责任人员相当于一个月至三个月基本工资（或相当于一个月至三个月的劳动报酬）的罚款；（七）对动用集体积累资金、乡统筹费进行抵押、担保的，非法干预对集体积累资金和乡统筹费管理和使用的，处以有关责任人违法违纪金额１０％－２０％的罚款；（八）对无偿占用集体资产的，要全部追回，造成损失的，要赔偿损失，对单位主要领导和直接责任者，处以占用额２０％的罚款。
追责前提及认定核对
-/
def check_4837add5bd72_35 : Rule :=
  ⟨"构成犯罪的", "追究刑事责任", .liability⟩
theorem rule_4837add5bd72_35 (e : Evidence) :
    inspectCase check_4837add5bd72_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4837add5bd72_35.situation = .yes ∧ e.responseScope check_4837add5bd72_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4837add5bd72_35.branch e = .yes ∧
    e.record check_4837add5bd72_35.branch check_4837add5bd72_35.response = .yes :=
  documented_iff check_4837add5bd72_35 e
example : tests check_4837add5bd72_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《吉林省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6de416dc1d3b
原文节选
第四十六条（节选）　违反本条例规定，农民专业合作社及其管理人员弄虚作假套取财政扶持项目资金的，由有关部门追缴其套取的财政扶持项目资金，并依法追究相关人员的法律责任。
追责前提及认定核对
-/
def check_9b3e29d2d188_46 : Rule :=
  ⟨"违反本条例规定，农民专业合作社及其管理人员弄虚作假套取财政扶持项目资金的", "由有关部门追缴其套取的财政扶持项目资金，并依法追究相关人员的法律责任", .liability⟩
theorem rule_9b3e29d2d188_46 (e : Evidence) :
    inspectCase check_9b3e29d2d188_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9b3e29d2d188_46.situation = .yes ∧ e.responseScope check_9b3e29d2d188_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9b3e29d2d188_46.branch e = .yes ∧
    e.record check_9b3e29d2d188_46.branch check_9b3e29d2d188_46.response = .yes :=
  documented_iff check_9b3e29d2d188_46 e
example : tests check_9b3e29d2d188_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《吉林省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f61ffdc6fde
原文节选
第三十一条（节选）　劳动保障主管部门和劳动保障监察人员违法行使职权，侵犯用人单位或者劳动者的合法权益的，依法承担赔偿责任。
追责前提及认定核对
-/
def check_83574a9fca6b_31 : Rule :=
  ⟨"劳动保障主管部门和劳动保障监察人员违法行使职权，侵犯用人单位或者劳动者的合法权益的", "依法承担赔偿责任", .liability⟩
theorem rule_83574a9fca6b_31 (e : Evidence) :
    inspectCase check_83574a9fca6b_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_83574a9fca6b_31.situation = .yes ∧ e.responseScope check_83574a9fca6b_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_83574a9fca6b_31.branch e = .yes ∧
    e.record check_83574a9fca6b_31.branch check_83574a9fca6b_31.response = .yes :=
  documented_iff check_83574a9fca6b_31 e
example : tests check_83574a9fca6b_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《吉林省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b74610a48
原文节选
第二十四条（节选）　土地行政主管部门在案件查处过程中，发现违法行为仍在进行的，应当对违法行为人发出《停止违法行为通知书》，责令其停止违法行为。
责令事项及前提核对
-/
def check_f912aa76fab2_24 : Rule :=
  ⟨"土地行政主管部门在案件查处过程中，发现违法行为仍在进行的", "应当对违法行为人发出《停止违法行为通知书》，责令其停止违法行为", .rectify⟩
theorem rule_f912aa76fab2_24 (e : Evidence) :
    inspectCase check_f912aa76fab2_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f912aa76fab2_24.situation = .yes ∧ e.responseScope check_f912aa76fab2_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f912aa76fab2_24.branch e = .yes ∧
    e.record check_f912aa76fab2_24.branch check_f912aa76fab2_24.response = .yes :=
  documented_iff check_f912aa76fab2_24 e
example : tests check_f912aa76fab2_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《吉林省地方铁路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848210e0733
原文节选
第四十一条（节选）　地方铁路企业给托运人、收货人或者旅客造成损失的，依法承担赔偿责任。
赔偿和致损归属核对
-/
def check_3e23d8a78fae_41 : Rule :=
  ⟨"地方铁路企业给托运人、收货人或者旅客造成损失的", "依法承担赔偿责任", .compensate⟩
theorem rule_3e23d8a78fae_41 (e : Evidence) :
    inspectCase check_3e23d8a78fae_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3e23d8a78fae_41.situation = .yes ∧ e.responseScope check_3e23d8a78fae_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3e23d8a78fae_41.branch e = .yes ∧
    e.record check_3e23d8a78fae_41.branch check_3e23d8a78fae_41.response = .yes :=
  documented_iff check_3e23d8a78fae_41 e
example : tests check_3e23d8a78fae_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《吉林省大数据条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a31c6946943
原文节选
第九十三条（节选）　行政机关、公共企事业单位以及其他数据处理者未按照本条例规定履行数据安全保障义务的，依照《中华人民共和国数据安全法》《中华人民共和国个人信息保护法》等法律法规予以处罚。
处理依据转引核对
-/
def check_d64efb7df639_93 : Rule :=
  ⟨"行政机关、公共企事业单位以及其他数据处理者未按照本条例规定履行数据安全保障义务的", "依照《中华人民共和国数据安全法》《中华人民共和国个人信息保护法》等法律法规予以处罚", .refer⟩
theorem rule_d64efb7df639_93 (e : Evidence) :
    inspectCase check_d64efb7df639_93 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d64efb7df639_93.situation = .yes ∧ e.responseScope check_d64efb7df639_93.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d64efb7df639_93.branch e = .yes ∧
    e.record check_d64efb7df639_93.branch check_d64efb7df639_93.response = .yes :=
  documented_iff check_d64efb7df639_93 e
example : tests check_d64efb7df639_93 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《吉林省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f271883245
原文节选
第二十一条（节选）　对交办的代表建议、批评和意见不按规定要求办理，情节严重的，由本级人民代表大会常务委员会或者乡、镇人民代表大会主席、副主席建议有关部门追究承办机关、组织直接责任人直至负责人的责任。
追责前提及认定核对
-/
def check_1ff4c66268bc_21 : Rule :=
  ⟨"对交办的代表建议、批评和意见不按规定要求办理，情节严重的", "由本级人民代表大会常务委员会或者乡、镇人民代表大会主席、副主席建议有关部门追究承办机关、组织直接责任人直至负责人的责任", .liability⟩
theorem rule_1ff4c66268bc_21 (e : Evidence) :
    inspectCase check_1ff4c66268bc_21 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1ff4c66268bc_21.situation = .yes ∧ e.responseScope check_1ff4c66268bc_21.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1ff4c66268bc_21.branch e = .yes ∧
    e.record check_1ff4c66268bc_21.branch check_1ff4c66268bc_21.response = .yes :=
  documented_iff check_1ff4c66268bc_21 e
example : tests check_1ff4c66268bc_21 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《吉林省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840b8f1003c
原文节选
第三十八条（节选）　违反本办法第十五条，由当地乡（镇）人民政府或者县级人民政府教育行政部门对适龄女性儿童少年的父母或者其他监护人给予批评教育，责令其限期送适龄女性儿童少年入学、复学。
责令事项及前提核对
-/
def check_f642563e0525_38 : Rule :=
  ⟨"违反本办法第十五条", "由当地乡（镇）人民政府或者县级人民政府教育行政部门对适龄女性儿童少年的父母或者其他监护人给予批评教育，责令其限期送适龄女性儿童少年入学、复学", .rectify⟩
theorem rule_f642563e0525_38 (e : Evidence) :
    inspectCase check_f642563e0525_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f642563e0525_38.situation = .yes ∧ e.responseScope check_f642563e0525_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f642563e0525_38.branch e = .yes ∧
    e.record check_f642563e0525_38.branch check_f642563e0525_38.response = .yes :=
  documented_iff check_f642563e0525_38 e
example : tests check_f642563e0525_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《吉林省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e23c4c212c
原文节选
第五十一条（节选）　违反本办法，构成犯罪的，由司法机关依法追究刑事责任。
追责前提及认定核对
-/
def check_6661b50fcd3a_51 : Rule :=
  ⟨"违反本办法，构成犯罪的", "由司法机关依法追究刑事责任", .liability⟩
theorem rule_6661b50fcd3a_51 (e : Evidence) :
    inspectCase check_6661b50fcd3a_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6661b50fcd3a_51.situation = .yes ∧ e.responseScope check_6661b50fcd3a_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6661b50fcd3a_51.branch e = .yes ∧
    e.record check_6661b50fcd3a_51.branch check_6661b50fcd3a_51.response = .yes :=
  documented_iff check_6661b50fcd3a_51 e
example : tests check_6661b50fcd3a_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《吉林省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284817ce0729
原文节选
第七十三条（节选）　对道路交通安全违法行为，依照道路交通安全法、道路交通安全法实施条例和本办法的规定处罚。
处理依据转引核对
-/
def check_cf489207f45e_73 : Rule :=
  ⟨"对道路交通安全违法行为", "依照道路交通安全法、道路交通安全法实施条例和本办法的规定处罚", .refer⟩
theorem rule_cf489207f45e_73 (e : Evidence) :
    inspectCase check_cf489207f45e_73 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cf489207f45e_73.situation = .yes ∧ e.responseScope check_cf489207f45e_73.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cf489207f45e_73.branch e = .yes ∧
    e.record check_cf489207f45e_73.branch check_cf489207f45e_73.response = .yes :=
  documented_iff check_cf489207f45e_73 e
example : tests check_cf489207f45e_73 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《吉林省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284817ce0729
原文节选
第九十一条（节选）　交通运输、建设、农业、教育等行政主管部门及其工作人员，在道路交通安全工作中，不依法履行职责，滥用职权、徇私舞弊、玩忽职守的，对负有直接责任的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_cf489207f45e_91 : Rule :=
  ⟨"交通运输、建设、农业、教育等行政主管部门及其工作人员，在道路交通安全工作中，不依法履行职责，滥用职权、徇私舞弊、玩忽职守的", "对负有直接责任的主管人员和其他直接责任人员依法给予行政处分", .discipline⟩
theorem rule_cf489207f45e_91 (e : Evidence) :
    inspectCase check_cf489207f45e_91 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cf489207f45e_91.situation = .yes ∧ e.responseScope check_cf489207f45e_91.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cf489207f45e_91.branch e = .yes ∧
    e.record check_cf489207f45e_91.branch check_cf489207f45e_91.response = .yes :=
  documented_iff check_cf489207f45e_91 e
example : tests check_cf489207f45e_91 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《吉林省就业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c13deb920534
原文节选
第五十九条（节选）　用人单位和职业中介服务机构违反就业促进法律、法规，情节严重，构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_e90f7417c287_59 : Rule :=
  ⟨"用人单位和职业中介服务机构违反就业促进法律、法规，情节严重，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_e90f7417c287_59 (e : Evidence) :
    inspectCase check_e90f7417c287_59 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e90f7417c287_59.situation = .yes ∧ e.responseScope check_e90f7417c287_59.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e90f7417c287_59.branch e = .yes ∧
    e.record check_e90f7417c287_59.branch check_e90f7417c287_59.response = .yes :=
  documented_iff check_e90f7417c287_59 e
example : tests check_e90f7417c287_59 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《吉林省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4963b13a2
原文节选
第三十八条（节选）　以志愿服务的名义开展营利性活动或者非法活动，或者为他人提供虚假志愿服务记录证明的，由县级以上人民政府有关部门予以制止，责令改正；情节严重的，对违法的志愿服务组织予以取缔；构成犯罪的，依法追究法律责任。
责令事项及前提核对
-/
def check_00447b73b3b8_38 : Rule :=
  ⟨"以志愿服务的名义开展营利性活动或者非法活动，或者为他人提供虚假志愿服务记录证明的", "由县级以上人民政府有关部门予以制止，责令改正", .rectify⟩
theorem rule_00447b73b3b8_38 (e : Evidence) :
    inspectCase check_00447b73b3b8_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_00447b73b3b8_38.situation = .yes ∧ e.responseScope check_00447b73b3b8_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_00447b73b3b8_38.branch e = .yes ∧
    e.record check_00447b73b3b8_38.branch check_00447b73b3b8_38.response = .yes :=
  documented_iff check_00447b73b3b8_38 e
example : tests check_00447b73b3b8_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《吉林省技术市场条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166bec2895a09be
原文节选
第四十一条（节选）　违反本条例规定，各级人民政府科学技术行政部门的工作人员滥用职权、玩忽职守、徇私舞弊，尚不构成犯罪的，依法给予处分。
处分对象及认定核对
-/
def check_aa89eb196cb2_41 : Rule :=
  ⟨"违反本条例规定，各级人民政府科学技术行政部门的工作人员滥用职权、玩忽职守、徇私舞弊，尚不构成犯罪的", "依法给予处分", .discipline⟩
theorem rule_aa89eb196cb2_41 (e : Evidence) :
    inspectCase check_aa89eb196cb2_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_aa89eb196cb2_41.situation = .yes ∧ e.responseScope check_aa89eb196cb2_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_aa89eb196cb2_41.branch e = .yes ∧
    e.record check_aa89eb196cb2_41.branch check_aa89eb196cb2_41.response = .yes :=
  documented_iff check_aa89eb196cb2_41 e
example : tests check_aa89eb196cb2_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《吉林省技术市场条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166bec2895a09be
原文节选
第四十二条（节选）　违反本条例规定的其他行为，依照有关法律、法规予以处罚。
处理依据转引核对
-/
def check_aa89eb196cb2_42 : Rule :=
  ⟨"违反本条例规定的其他行为", "依照有关法律、法规予以处罚", .refer⟩
theorem rule_aa89eb196cb2_42 (e : Evidence) :
    inspectCase check_aa89eb196cb2_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_aa89eb196cb2_42.situation = .yes ∧ e.responseScope check_aa89eb196cb2_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_aa89eb196cb2_42.branch e = .yes ∧
    e.record check_aa89eb196cb2_42.branch check_aa89eb196cb2_42.response = .yes :=
  documented_iff check_aa89eb196cb2_42 e
example : tests check_aa89eb196cb2_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《吉林省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285660bc15b6
原文节选
第四十条（节选）　违反本条例规定，有关建设单位和个人未按规划审批程序批准或者违反规划的规定进行建设，严重影响村镇规划的，由县级人民政府建设行政主管部门责令停止建设，限期拆除违法建筑物、构筑物和其他设施；影响村镇规划，尚可采取改正措施的，由县级人民政府建设行政主管部门责令限期改正，处以违法建设工程造价总额5％至10％的罚款。
责令事项及前提核对
-/
def check_19385eb33238_40 : Rule :=
  ⟨"违反本条例规定，有关建设单位和个人未按规划审批程序批准或者违反规划的规定进行建设，严重影响村镇规划的", "由县级人民政府建设行政主管部门责令停止建设，限期拆除违法建筑物、构筑物和其他设施", .rectify⟩
theorem rule_19385eb33238_40 (e : Evidence) :
    inspectCase check_19385eb33238_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_19385eb33238_40.situation = .yes ∧ e.responseScope check_19385eb33238_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_19385eb33238_40.branch e = .yes ∧
    e.record check_19385eb33238_40.branch check_19385eb33238_40.response = .yes :=
  documented_iff check_19385eb33238_40 e
example : tests check_19385eb33238_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《吉林省松花江流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199033b33a63fd7
原文节选
第六十二条（节选）　违反国家规定造成生态环境损害的，依法承担生态环境损害赔偿责任。
赔偿和致损归属核对
-/
def check_d30df981da4e_62 : Rule :=
  ⟨"违反国家规定造成生态环境损害的", "依法承担生态环境损害赔偿责任", .compensate⟩
theorem rule_d30df981da4e_62 (e : Evidence) :
    inspectCase check_d30df981da4e_62 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d30df981da4e_62.situation = .yes ∧ e.responseScope check_d30df981da4e_62.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d30df981da4e_62.branch e = .yes ∧
    e.record check_d30df981da4e_62.branch check_d30df981da4e_62.response = .yes :=
  documented_iff check_d30df981da4e_62 e
example : tests check_d30df981da4e_62 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《吉林省林地保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69dcf4ab38b8
原文节选
第三十七条（节选）　违反本条例第二十一条、第二十二条、第二十七条规定，未经县级以上人民政府林业和草原主管部门审核审批，非法占用林地、擅自改变林地用途的，由县级以上人民政府林业主管部门责令限期恢复原状，并处非法改变用途林地每平方米十元至三十元的罚款。
责令事项及前提核对
-/
def check_ab302f4a14e9_37 : Rule :=
  ⟨"违反本条例第二十一条、第二十二条、第二十七条规定，未经县级以上人民政府林业和草原主管部门审核审批，非法占用林地、擅自改变林地用途的", "由县级以上人民政府林业主管部门责令限期恢复原状，并处非法改变用途林地每平方米十元至三十元的罚款", .rectify⟩
theorem rule_ab302f4a14e9_37 (e : Evidence) :
    inspectCase check_ab302f4a14e9_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ab302f4a14e9_37.situation = .yes ∧ e.responseScope check_ab302f4a14e9_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ab302f4a14e9_37.branch e = .yes ∧
    e.record check_ab302f4a14e9_37.branch check_ab302f4a14e9_37.response = .yes :=
  documented_iff check_ab302f4a14e9_37 e
example : tests check_ab302f4a14e9_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《吉林省民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01365a891150f
原文节选
第五十四条（节选）　任何组织和个人违反本条例规定，破坏民族团结进步的，由县级以上人民政府有关部门按照职责及时予以制止、责令改正，并依法给予处罚。
责令事项及前提核对
-/
def check_a981f432ac65_54 : Rule :=
  ⟨"任何组织和个人违反本条例规定，破坏民族团结进步的", "由县级以上人民政府有关部门按照职责及时予以制止、责令改正，并依法给予处罚", .rectify⟩
theorem rule_a981f432ac65_54 (e : Evidence) :
    inspectCase check_a981f432ac65_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a981f432ac65_54.situation = .yes ∧ e.responseScope check_a981f432ac65_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a981f432ac65_54.branch e = .yes ∧
    e.record check_a981f432ac65_54.branch check_a981f432ac65_54.response = .yes :=
  documented_iff check_a981f432ac65_54 e
example : tests check_a981f432ac65_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《吉林省水能资源开发利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea50bc29ca
原文节选
第三十一条（节选）　未依法取得水能资源开发利用权擅自开发水能资源的，责令停止违法行为，限期拆除违法建筑。
责令事项及前提核对
-/
def check_a85a2dc4d327_31 : Rule :=
  ⟨"未依法取得水能资源开发利用权擅自开发水能资源的", "责令停止违法行为，限期拆除违法建筑", .rectify⟩
theorem rule_a85a2dc4d327_31 (e : Evidence) :
    inspectCase check_a85a2dc4d327_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a85a2dc4d327_31.situation = .yes ∧ e.responseScope check_a85a2dc4d327_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a85a2dc4d327_31.branch e = .yes ∧
    e.record check_a85a2dc4d327_31.branch check_a85a2dc4d327_31.response = .yes :=
  documented_iff check_a85a2dc4d327_31 e
example : tests check_a85a2dc4d327_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《吉林省水能资源开发利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea50bc29ca
原文节选
第三十二条（节选）　开工报告未经批准，擅自进行水能资源开发利用施工建设的，责令停止施工，限期补办手续，处工程合同价款百分之一以上百分之二以下的罚款。
责令事项及前提核对
-/
def check_a85a2dc4d327_32 : Rule :=
  ⟨"开工报告未经批准，擅自进行水能资源开发利用施工建设的", "责令停止施工，限期补办手续，处工程合同价款百分之一以上百分之二以下的罚款", .rectify⟩
theorem rule_a85a2dc4d327_32 (e : Evidence) :
    inspectCase check_a85a2dc4d327_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a85a2dc4d327_32.situation = .yes ∧ e.responseScope check_a85a2dc4d327_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a85a2dc4d327_32.branch e = .yes ∧
    e.record check_a85a2dc4d327_32.branch check_a85a2dc4d327_32.response = .yes :=
  documented_iff check_a85a2dc4d327_32 e
example : tests check_a85a2dc4d327_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《吉林省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f06ec50c05
原文节选
第三十条（节选）　经营者在保险公司投保的商品或者服务，给消费者造成损失，消费者向经营者提出赔偿要求的，经营者应当先行予以赔偿。
赔偿和致损归属核对
-/
def check_e9cd50e8c94a_30 : Rule :=
  ⟨"经营者在保险公司投保的商品或者服务，给消费者造成损失，消费者向经营者提出赔偿要求的", "经营者应当先行予以赔偿", .compensate⟩
theorem rule_e9cd50e8c94a_30 (e : Evidence) :
    inspectCase check_e9cd50e8c94a_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e9cd50e8c94a_30.situation = .yes ∧ e.responseScope check_e9cd50e8c94a_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e9cd50e8c94a_30.branch e = .yes ∧
    e.record check_e9cd50e8c94a_30.branch check_e9cd50e8c94a_30.response = .yes :=
  documented_iff check_e9cd50e8c94a_30 e
example : tests check_e9cd50e8c94a_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《吉林省清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288de91e4446
原文节选
第十九条（节选）　违反本条例第七条及第十四条第二款、第三款规定的，由民族事务管理部门会同有关部门按照有关法律、法规的规定予以处罚。
处罚条件及认定核对
-/
def check_218f4dce1bfa_19 : Rule :=
  ⟨"违反本条例第七条及第十四条第二款、第三款规定的", "由民族事务管理部门会同有关部门按照有关法律、法规的规定予以处罚", .impose⟩
theorem rule_218f4dce1bfa_19 (e : Evidence) :
    inspectCase check_218f4dce1bfa_19 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_218f4dce1bfa_19.situation = .yes ∧ e.responseScope check_218f4dce1bfa_19.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_218f4dce1bfa_19.branch e = .yes ∧
    e.record check_218f4dce1bfa_19.branch check_218f4dce1bfa_19.response = .yes :=
  documented_iff check_218f4dce1bfa_19 e
example : tests check_218f4dce1bfa_19 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《吉林省渔业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69d2fd4e3852
原文节选
第四十四条（节选）　违反本条例第七条规定，未依法取得养殖证擅自利用国有水域、滩涂从事养殖生产的，责令改正，补办养殖证或者限期拆除养殖设施；对拒不补办养殖证或者不拆除养殖设施的,由渔政渔港监督管理机构拆除养殖设施。
责令事项及前提核对
-/
def check_cd30c5ab4628_44 : Rule :=
  ⟨"违反本条例第七条规定，未依法取得养殖证擅自利用国有水域、滩涂从事养殖生产的", "责令改正，补办养殖证或者限期拆除养殖设施", .rectify⟩
theorem rule_cd30c5ab4628_44 (e : Evidence) :
    inspectCase check_cd30c5ab4628_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cd30c5ab4628_44.situation = .yes ∧ e.responseScope check_cd30c5ab4628_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cd30c5ab4628_44.branch e = .yes ∧
    e.record check_cd30c5ab4628_44.branch check_cd30c5ab4628_44.response = .yes :=
  documented_iff check_cd30c5ab4628_44 e
example : tests check_cd30c5ab4628_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《吉林省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738ca97bf58d3
原文节选
第八十二条（节选）　企业事业单位和其他生产经营者违法排放污染物，受到罚款处罚，被责令改正，拒不改正的，依法作出处罚决定的行政机关依照法律法规和国家有关规定，可以自责令改正之日的次日起，按照原处罚数额按日连续处罚。
责令事项及前提核对
-/
def check_e8d0998cc9fc_82 : Rule :=
  ⟨"企业事业单位和其他生产经营者违法排放污染物，受到罚款处罚，被责令改正，拒不改正的", "依法作出处罚决定的行政机关依照法律法规和国家有关规定，可以自责令改正之日的次日起，按照原处罚数额按日连续处罚", .rectify⟩
theorem rule_e8d0998cc9fc_82 (e : Evidence) :
    inspectCase check_e8d0998cc9fc_82 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e8d0998cc9fc_82.situation = .yes ∧ e.responseScope check_e8d0998cc9fc_82.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e8d0998cc9fc_82.branch e = .yes ∧
    e.record check_e8d0998cc9fc_82.branch check_e8d0998cc9fc_82.response = .yes :=
  documented_iff check_e8d0998cc9fc_82 e
example : tests check_e8d0998cc9fc_82 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《吉林省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738ca97bf58d3
原文节选
第八十五条（节选）　违反国家规定造成生态环境损害的，依法承担生态环境损害赔偿责任。
赔偿和致损归属核对
-/
def check_e8d0998cc9fc_85 : Rule :=
  ⟨"违反国家规定造成生态环境损害的", "依法承担生态环境损害赔偿责任", .compensate⟩
theorem rule_e8d0998cc9fc_85 (e : Evidence) :
    inspectCase check_e8d0998cc9fc_85 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e8d0998cc9fc_85.situation = .yes ∧ e.responseScope check_e8d0998cc9fc_85.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e8d0998cc9fc_85.branch e = .yes ∧
    e.record check_e8d0998cc9fc_85.branch check_e8d0998cc9fc_85.response = .yes :=
  documented_iff check_e8d0998cc9fc_85 e
example : tests check_e8d0998cc9fc_85 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《吉林省绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69d9ae8c388f
原文节选
第三十四条（节选）　违反本条例规定在城市内擅自修剪、砍伐、损坏树木，侵占绿地或砍伐、擅自迁移古树名木的，由城市绿化主管部门按有关法规规定给予处罚。
处罚条件及认定核对
-/
def check_7d0bac280339_34 : Rule :=
  ⟨"违反本条例规定在城市内擅自修剪、砍伐、损坏树木，侵占绿地或砍伐、擅自迁移古树名木的", "由城市绿化主管部门按有关法规规定给予处罚", .impose⟩
theorem rule_7d0bac280339_34 (e : Evidence) :
    inspectCase check_7d0bac280339_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7d0bac280339_34.situation = .yes ∧ e.responseScope check_7d0bac280339_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7d0bac280339_34.branch e = .yes ∧
    e.record check_7d0bac280339_34.branch check_7d0bac280339_34.response = .yes :=
  documented_iff check_7d0bac280339_34 e
example : tests check_7d0bac280339_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《吉林省罚没和扣押财物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ed6e21e8
原文节选
第二十六条（节选）　违反本条例规定，执法机关及其执法人员截留、挪用、借用、调换、私分或者变相私分没收物品或者扣押物品的，由财政部门或者有关部门责令改正；对物品造成损害的，应当依法承担赔偿责任，并将案件移送监察机关，对负有责任的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，移送司法机关依法追究刑事责任。
责令事项及前提核对
-/
def check_f01f6b2c7517_26 : Rule :=
  ⟨"违反本条例规定，执法机关及其执法人员截留、挪用、借用、调换、私分或者变相私分没收物品或者扣押物品的", "由财政部门或者有关部门责令改正", .rectify⟩
theorem rule_f01f6b2c7517_26 (e : Evidence) :
    inspectCase check_f01f6b2c7517_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f01f6b2c7517_26.situation = .yes ∧ e.responseScope check_f01f6b2c7517_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f01f6b2c7517_26.branch e = .yes ∧
    e.record check_f01f6b2c7517_26.branch check_f01f6b2c7517_26.response = .yes :=
  documented_iff check_f01f6b2c7517_26 e
example : tests check_f01f6b2c7517_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《吉林省罚没和扣押财物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ed6e21e8
原文节选
第二十九条（节选）　财政、审计部门罚没、扣押财物监督管理工作人员利用职权徇私舞弊、玩忽职守、索贿受贿，构成犯罪的，依法追究刑事责任；尚不构成犯罪的，依法给予行政处分。
追责前提及认定核对
-/
def check_f01f6b2c7517_29 : Rule :=
  ⟨"财政、审计部门罚没、扣押财物监督管理工作人员利用职权徇私舞弊、玩忽职守、索贿受贿，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_f01f6b2c7517_29 (e : Evidence) :
    inspectCase check_f01f6b2c7517_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f01f6b2c7517_29.situation = .yes ∧ e.responseScope check_f01f6b2c7517_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f01f6b2c7517_29.branch e = .yes ∧
    e.record check_f01f6b2c7517_29.branch check_f01f6b2c7517_29.response = .yes :=
  documented_iff check_f01f6b2c7517_29 e
example : tests check_f01f6b2c7517_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《吉林省草原条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f2a84d70b06
原文节选
第四十八条（节选）　违反国家规定造成草原生态环境损害的，依法承担生态环境损害赔偿责任。
赔偿和致损归属核对
-/
def check_85509be71e2d_48 : Rule :=
  ⟨"违反国家规定造成草原生态环境损害的", "依法承担生态环境损害赔偿责任", .compensate⟩
theorem rule_85509be71e2d_48 (e : Evidence) :
    inspectCase check_85509be71e2d_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_85509be71e2d_48.situation = .yes ∧ e.responseScope check_85509be71e2d_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_85509be71e2d_48.branch e = .yes ∧
    e.record check_85509be71e2d_48.branch check_85509be71e2d_48.response = .yes :=
  documented_iff check_85509be71e2d_48 e
example : tests check_85509be71e2d_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《吉林省行政复议条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f5d147ed8
原文节选
第四十一条（节选）　《行政复议决定书》送达后，被申请人拒不履行或者无正当理由拖延履行行政复议决定的，行政复议机关或者被申请人的上级行政机关应当制发《责令履行通知书》，责令被申请人限期履行行政复议决定。
责令事项及前提核对
-/
def check_f7e7571aa064_41 : Rule :=
  ⟨"《行政复议决定书》送达后，被申请人拒不履行或者无正当理由拖延履行行政复议决定的", "行政复议机关或者被申请人的上级行政机关应当制发《责令履行通知书》，责令被申请人限期履行行政复议决定", .rectify⟩
theorem rule_f7e7571aa064_41 (e : Evidence) :
    inspectCase check_f7e7571aa064_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f7e7571aa064_41.situation = .yes ∧ e.responseScope check_f7e7571aa064_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f7e7571aa064_41.branch e = .yes ∧
    e.record check_f7e7571aa064_41.branch check_f7e7571aa064_41.response = .yes :=
  documented_iff check_f7e7571aa064_41 e
example : tests check_f7e7571aa064_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《吉林省行政复议条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f5d147ed8
原文节选
第四十六条（节选）　被申请人接到行政复议机关送达的《停止执行通知书》后，拒不停止执行具体行政行为的，依法对直接负责的主管人员和其他直接责任人员给予行政处分。
处分对象及认定核对
-/
def check_f7e7571aa064_46 : Rule :=
  ⟨"被申请人接到行政复议机关送达的《停止执行通知书》后，拒不停止执行具体行政行为的", "依法对直接负责的主管人员和其他直接责任人员给予行政处分", .discipline⟩
theorem rule_f7e7571aa064_46 (e : Evidence) :
    inspectCase check_f7e7571aa064_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f7e7571aa064_46.situation = .yes ∧ e.responseScope check_f7e7571aa064_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f7e7571aa064_46.branch e = .yes ∧
    e.record check_f7e7571aa064_46.branch check_f7e7571aa064_46.response = .yes :=
  documented_iff check_f7e7571aa064_46 e
example : tests check_f7e7571aa064_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《吉林省边境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6dfb7fde1ef8
原文节选
第三十二条（节选）　违反本条例第二十七条规定，未经批准在陆地国界管制空域范围内操控无人驾驶航空器、航空运动器材，或者升放无人驾驶自由气球、系留气球等升空物体的，依照《无人驾驶航空器飞行管理暂行条例》、《通用航空飞行管制条例》等有关规定进行处罚。
处理依据转引核对
-/
def check_002ece5ef011_32 : Rule :=
  ⟨"违反本条例第二十七条规定，未经批准在陆地国界管制空域范围内操控无人驾驶航空器、航空运动器材，或者升放无人驾驶自由气球、系留气球等升空物体的", "依照《无人驾驶航空器飞行管理暂行条例》、《通用航空飞行管制条例》等有关规定进行处罚", .refer⟩
theorem rule_002ece5ef011_32 (e : Evidence) :
    inspectCase check_002ece5ef011_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_002ece5ef011_32.situation = .yes ∧ e.responseScope check_002ece5ef011_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_002ece5ef011_32.branch e = .yes ∧
    e.record check_002ece5ef011_32.branch check_002ece5ef011_32.response = .yes :=
  documented_iff check_002ece5ef011_32 e
example : tests check_002ece5ef011_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《吉林省通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2be114a53dd6
原文节选
第四十五条（节选）　通信主管部门工作人员玩忽职守、滥用职权、徇私舞弊，尚不构成犯罪的，对负有责任的主管人员和其他直接责任人员依法给予处分。
处分对象及认定核对
-/
def check_f9868d94c22d_45 : Rule :=
  ⟨"通信主管部门工作人员玩忽职守、滥用职权、徇私舞弊，尚不构成犯罪的", "对负有责任的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_f9868d94c22d_45 (e : Evidence) :
    inspectCase check_f9868d94c22d_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f9868d94c22d_45.situation = .yes ∧ e.responseScope check_f9868d94c22d_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f9868d94c22d_45.branch e = .yes ∧
    e.record check_f9868d94c22d_45.branch check_f9868d94c22d_45.response = .yes :=
  documented_iff check_f9868d94c22d_45 e
example : tests check_f9868d94c22d_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《吉林省高句丽王城、王陵及贵族墓葬保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3757312a7
原文节选
第三十三条（节选）　单位和个人贪污、侵占、挪用高句丽王城、王陵及贵族墓葬的保护、管理经费和维修、建设等项资金，情节轻微,尚未构成犯罪的，由其同级或者上一级人民政府有关部门责令限期改正，并依法对责任人给予行政处分。
责令事项及前提核对
-/
def check_37f9f0266aea_33 : Rule :=
  ⟨"单位和个人贪污、侵占、挪用高句丽王城、王陵及贵族墓葬的保护、管理经费和维修、建设等项资金，情节轻微,尚未构成犯罪的", "由其同级或者上一级人民政府有关部门责令限期改正，并依法对责任人给予行政处分", .rectify⟩
theorem rule_37f9f0266aea_33 (e : Evidence) :
    inspectCase check_37f9f0266aea_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_37f9f0266aea_33.situation = .yes ∧ e.responseScope check_37f9f0266aea_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_37f9f0266aea_33.branch e = .yes ∧
    e.record check_37f9f0266aea_33.branch check_37f9f0266aea_33.response = .yes :=
  documented_iff check_37f9f0266aea_33 e
example : tests check_37f9f0266aea_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《吉林省高速公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186018e2ea93e8f
原文节选
第四十六条（节选）　省人民政府交通运输主管部门、高速公路管理机构违法行使职权，造成公民、法人或者其他组织人身、财产损害的，依法承担行政赔偿责任。
赔偿和致损归属核对
-/
def check_b7611b55c640_46 : Rule :=
  ⟨"省人民政府交通运输主管部门、高速公路管理机构违法行使职权，造成公民、法人或者其他组织人身、财产损害的", "依法承担行政赔偿责任", .compensate⟩
theorem rule_b7611b55c640_46 (e : Evidence) :
    inspectCase check_b7611b55c640_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b7611b55c640_46.situation = .yes ∧ e.responseScope check_b7611b55c640_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b7611b55c640_46.branch e = .yes ∧
    e.record check_b7611b55c640_46.branch check_b7611b55c640_46.response = .yes :=
  documented_iff check_b7611b55c640_46 e
example : tests check_b7611b55c640_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

end LocalLaw.Supplement
