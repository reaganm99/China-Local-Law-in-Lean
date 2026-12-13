import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《福建省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804621985335d5
原文节选
第六十七条（节选）　公用企事业单位、中介机构和行业协会、商会违反本条例规定损害营商环境的，除依照有关法律、法规承担法律责任外，有关部门应当按照国家和本省有关规定将违法情况纳入信用信息公示系统和信用信息共享平台。
明示条件分句·追责前提及认定核对
-/
def check_4cd3ec951b68_67 : Rule :=
  ⟨"公用企事业单位、中介机构和行业协会、商会违反本条例规定损害营商环境的", "除依照有关法律、法规承担法律责任外，有关部门应当按照国家和本省有关规定将违法情况纳入信用信息公示系统和信用信息共享平台", .liability⟩
theorem rule_4cd3ec951b68_67 (e : Evidence) :
    inspectCase check_4cd3ec951b68_67 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4cd3ec951b68_67.situation = .yes ∧ e.responseScope check_4cd3ec951b68_67.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4cd3ec951b68_67.branch e = .yes ∧
    e.record check_4cd3ec951b68_67.branch check_4cd3ec951b68_67.response = .yes :=
  documented_iff check_4cd3ec951b68_67 e
example : tests check_4cd3ec951b68_67 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《福建省体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017187223ff96413
原文节选
第二十一条（节选）　未经批准，擅自经营高危险性体育项目的，由县级以上地方人民政府体育主管部门按照管理权限责令改正；
明示条件分句·责令事项及前提核对
-/
def check_a3a2749317dd_21 : Rule :=
  ⟨"未经批准，擅自经营高危险性体育项目的", "由县级以上地方人民政府体育主管部门按照管理权限责令改正", .rectify⟩
theorem rule_a3a2749317dd_21 (e : Evidence) :
    inspectCase check_a3a2749317dd_21 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a3a2749317dd_21.situation = .yes ∧ e.responseScope check_a3a2749317dd_21.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a3a2749317dd_21.branch e = .yes ∧
    e.record check_a3a2749317dd_21.branch check_a3a2749317dd_21.response = .yes :=
  documented_iff check_a3a2749317dd_21 e
example : tests check_a3a2749317dd_21 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《福建省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828aac46b77
原文节选
第六十二条（节选）　地方各级人民政府及有关部门、社会治安综合治理部门、人民法院、人民检察院、人民团体、基层群众性自治组织和其他社会组织在开展多元化解纠纷工作中违反本条例规定的，由有关主管机关责令改正；
明示条件分句·责令事项及前提核对
-/
def check_9f21feb486e4_62 : Rule :=
  ⟨"地方各级人民政府及有关部门、社会治安综合治理部门、人民法院、人民检察院、人民团体、基层群众性自治组织和其他社会组织在开展多元化解纠纷工作中违反本条例规定的", "由有关主管机关责令改正", .rectify⟩
theorem rule_9f21feb486e4_62 (e : Evidence) :
    inspectCase check_9f21feb486e4_62 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9f21feb486e4_62.situation = .yes ∧ e.responseScope check_9f21feb486e4_62.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9f21feb486e4_62.branch e = .yes ∧
    e.record check_9f21feb486e4_62.branch check_9f21feb486e4_62.response = .yes :=
  documented_iff check_9f21feb486e4_62 e
example : tests check_9f21feb486e4_62 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《福建省女职工劳动保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718711c594629a
原文节选
第二十三条（节选）　基本医疗保险经办机构不依法支付生育津贴、生育医疗费用的，由县级以上地方人民政府医疗保障行政主管部门责令限期支付，对直接负责的主管人员和其他直接责任人员依法给予处分。
明示条件分句·处分对象及认定核对
-/
def check_6c1afcf18f76_23 : Rule :=
  ⟨"基本医疗保险经办机构不依法支付生育津贴、生育医疗费用的", "由县级以上地方人民政府医疗保障行政主管部门责令限期支付，对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_6c1afcf18f76_23 (e : Evidence) :
    inspectCase check_6c1afcf18f76_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6c1afcf18f76_23.situation = .yes ∧ e.responseScope check_6c1afcf18f76_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6c1afcf18f76_23.branch e = .yes ∧
    e.record check_6c1afcf18f76_23.branch check_6c1afcf18f76_23.response = .yes :=
  documented_iff check_6c1afcf18f76_23 e
example : tests check_6c1afcf18f76_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《福建省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9f4a13ab9
原文节选
第四十五条（节选）　违反本办法第二十五条规定，用人单位未缴纳残疾人就业保障金的，由税务部门给予警告，责令限期缴纳；
明示条件分句·处罚条件及认定核对
-/
def check_1b7ae0a399a8_45 : Rule :=
  ⟨"违反本办法第二十五条规定，用人单位未缴纳残疾人就业保障金的", "由税务部门给予警告，责令限期缴纳", .impose⟩
theorem rule_1b7ae0a399a8_45 (e : Evidence) :
    inspectCase check_1b7ae0a399a8_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1b7ae0a399a8_45.situation = .yes ∧ e.responseScope check_1b7ae0a399a8_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1b7ae0a399a8_45.branch e = .yes ∧
    e.record check_1b7ae0a399a8_45.branch check_1b7ae0a399a8_45.response = .yes :=
  documented_iff check_1b7ae0a399a8_45 e
example : tests check_1b7ae0a399a8_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《福建省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e510abc6610
原文节选
第五十二条（节选）　构成违反治安管理行为的，由公安机关依法给予处罚；
明示条件分句·处罚条件及认定核对
-/
def check_8324ad2d5752_52 : Rule :=
  ⟨"构成违反治安管理行为的", "由公安机关依法给予处罚", .impose⟩
theorem rule_8324ad2d5752_52 (e : Evidence) :
    inspectCase check_8324ad2d5752_52 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8324ad2d5752_52.situation = .yes ∧ e.responseScope check_8324ad2d5752_52.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8324ad2d5752_52.branch e = .yes ∧
    e.record check_8324ad2d5752_52.branch check_8324ad2d5752_52.response = .yes :=
  documented_iff check_8324ad2d5752_52 e
example : tests check_8324ad2d5752_52 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《福建省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966587a3aa6ad4
原文节选
第二条（节选）　文物保护单位、历史建筑、风景名胜区、自然保护区、宗教活动场所、传统风貌建筑、人防工程等范围内的房屋使用安全管理，房屋的消防、电梯、供水、供电、供热、燃气、通讯、防雷、抗震等专业设施设备的使用安全管理，以及违法建设的调查处置，法律、法规对其另有规定的，从其规定。
明示条件分句·处理依据转引核对
-/
def check_acc8978a5a84_2 : Rule :=
  ⟨"文物保护单位、历史建筑、风景名胜区、自然保护区、宗教活动场所、传统风貌建筑、人防工程等范围内的房屋使用安全管理，房屋的消防、电梯、供水、供电、供热、燃气、通讯、防雷、抗震等专业设施设备的使用安全管理，以及违法建设的调查处置，法律、法规对其另有规定的", "从其规定", .refer⟩
theorem rule_acc8978a5a84_2 (e : Evidence) :
    inspectCase check_acc8978a5a84_2 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_acc8978a5a84_2.situation = .yes ∧ e.responseScope check_acc8978a5a84_2.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_acc8978a5a84_2.branch e = .yes ∧
    e.record check_acc8978a5a84_2.branch check_acc8978a5a84_2.response = .yes :=
  documented_iff check_acc8978a5a84_2 e
example : tests check_acc8978a5a84_2 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《福建省房屋消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eef8352eca
原文节选
第十三条（节选）　在保修期内，因房屋出现渗漏、开裂等质量缺陷（除因消费者装修或使用不当造成外），或者房屋设施不符合法律法规规定、合同约定的，消费者可以要求经营者承担修理、重作、更换或者赔偿损失的责任；
明示条件分句·赔偿和致损归属核对
-/
def check_63ac0f9702a5_13 : Rule :=
  ⟨"在保修期内，因房屋出现渗漏、开裂等质量缺陷（除因消费者装修或使用不当造成外），或者房屋设施不符合法律法规规定、合同约定的", "消费者可以要求经营者承担修理、重作、更换或者赔偿损失的责任", .compensate⟩
theorem rule_63ac0f9702a5_13 (e : Evidence) :
    inspectCase check_63ac0f9702a5_13 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_63ac0f9702a5_13.situation = .yes ∧ e.responseScope check_63ac0f9702a5_13.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_63ac0f9702a5_13.branch e = .yes ∧
    e.record check_63ac0f9702a5_13.branch check_63ac0f9702a5_13.response = .yes :=
  documented_iff check_63ac0f9702a5_13 e
example : tests check_63ac0f9702a5_13 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《福建省拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0428620e46154
原文节选
第五十条（节选）　单位不履行本条例规定的拥军优属义务的，由县级以上地方人民政府给予通报，责令限期改正，并对直接负责的主管人员和其他直接责任人员依法给予处分。
明示条件分句·处分对象及认定核对
-/
def check_e28281b09d7b_50 : Rule :=
  ⟨"单位不履行本条例规定的拥军优属义务的", "由县级以上地方人民政府给予通报，责令限期改正，并对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_e28281b09d7b_50 (e : Evidence) :
    inspectCase check_e28281b09d7b_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e28281b09d7b_50.situation = .yes ∧ e.responseScope check_e28281b09d7b_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e28281b09d7b_50.branch e = .yes ∧
    e.record check_e28281b09d7b_50.branch check_e28281b09d7b_50.response = .yes :=
  documented_iff check_e28281b09d7b_50 e
example : tests check_e28281b09d7b_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《福建省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718717117e6347
原文节选
第五十条（节选）　违反本条例第十七条第一款规定的，由所在地公安机关依照《中华人民共和国治安管理处罚法》的规定予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_a0463a945a8f_50 : Rule :=
  ⟨"违反本条例第十七条第一款规定的", "由所在地公安机关依照《中华人民共和国治安管理处罚法》的规定予以处罚", .impose⟩
theorem rule_a0463a945a8f_50 (e : Evidence) :
    inspectCase check_a0463a945a8f_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a0463a945a8f_50.situation = .yes ∧ e.responseScope check_a0463a945a8f_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a0463a945a8f_50.branch e = .yes ∧
    e.record check_a0463a945a8f_50.branch check_a0463a945a8f_50.response = .yes :=
  documented_iff check_a0463a945a8f_50 e
example : tests check_a0463a945a8f_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《福建省森林条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf0b0e403be8
原文节选
第四十四条（节选）　伐区调查设计、木材检验人员调查设计、木材检验精度未达到国家和省定标准，造成森林资源损失的，由其所在单位予以赔偿；
明示条件分句·赔偿和致损归属核对
-/
def check_16e65e9f344c_44 : Rule :=
  ⟨"伐区调查设计、木材检验人员调查设计、木材检验精度未达到国家和省定标准，造成森林资源损失的", "由其所在单位予以赔偿", .compensate⟩
theorem rule_16e65e9f344c_44 (e : Evidence) :
    inspectCase check_16e65e9f344c_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_16e65e9f344c_44.situation = .yes ∧ e.responseScope check_16e65e9f344c_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_16e65e9f344c_44.branch e = .yes ∧
    e.record check_16e65e9f344c_44.branch check_16e65e9f344c_44.response = .yes :=
  documented_iff check_16e65e9f344c_44 e
example : tests check_16e65e9f344c_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《福建省武夷山世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f328955ed1834
原文节选
第三十七条（节选）　违反本条例第八条第三款、第十一条第一款、第二十条、第二十一条第二款、第二十五条第一款、第二十六条、第二十七条、第三十一条规定的，由武夷山世界遗产所在地的县级以上地方人民政府有关行政管理部门，依照有关法律、法规规定进行处罚。
明示条件分句·处罚条件及认定核对
-/
def check_0bc4ca759e9e_37 : Rule :=
  ⟨"违反本条例第八条第三款、第十一条第一款、第二十条、第二十一条第二款、第二十五条第一款、第二十六条、第二十七条、第三十一条规定的", "由武夷山世界遗产所在地的县级以上地方人民政府有关行政管理部门，依照有关法律、法规规定进行处罚", .impose⟩
theorem rule_0bc4ca759e9e_37 (e : Evidence) :
    inspectCase check_0bc4ca759e9e_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0bc4ca759e9e_37.situation = .yes ∧ e.responseScope check_0bc4ca759e9e_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0bc4ca759e9e_37.branch e = .yes ∧
    e.record check_0bc4ca759e9e_37.branch check_0bc4ca759e9e_37.response = .yes :=
  documented_iff check_0bc4ca759e9e_37 e
example : tests check_0bc4ca759e9e_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《福建省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd0b283c4b9b
原文节选
第六十八条（节选）　违反本条例第四十四条规定，单位未依法建立专职消防队的，由消防救援机构责令限期改正；
明示条件分句·责令事项及前提核对
-/
def check_ef8e53219b83_68 : Rule :=
  ⟨"违反本条例第四十四条规定，单位未依法建立专职消防队的", "由消防救援机构责令限期改正", .rectify⟩
theorem rule_ef8e53219b83_68 (e : Evidence) :
    inspectCase check_ef8e53219b83_68 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ef8e53219b83_68.situation = .yes ∧ e.responseScope check_ef8e53219b83_68.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ef8e53219b83_68.branch e = .yes ∧
    e.record check_ef8e53219b83_68.branch check_ef8e53219b83_68.response = .yes :=
  documented_iff check_ef8e53219b83_68 e
example : tests check_ef8e53219b83_68 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《福建省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803a8c64552
原文节选
第二十一条（节选）　对违反本条例的行为，国家法律、法规、规章已有规定的，由其规定的执法机关进行处罚；
明示条件分句·处罚条件及认定核对
-/
def check_25d68d00f837_21 : Rule :=
  ⟨"对违反本条例的行为，国家法律、法规、规章已有规定的", "由其规定的执法机关进行处罚", .impose⟩
theorem rule_25d68d00f837_21 (e : Evidence) :
    inspectCase check_25d68d00f837_21 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_25d68d00f837_21.situation = .yes ∧ e.responseScope check_25d68d00f837_21.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_25d68d00f837_21.branch e = .yes ∧
    e.record check_25d68d00f837_21.branch check_25d68d00f837_21.response = .yes :=
  documented_iff check_25d68d00f837_21 e
example : tests check_25d68d00f837_21 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《福建省特种行业和公共场所治安管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1c3fa0410ed6
原文节选
第二十五条（节选）　违反本办法第六条第一项、第二项、第四项，第七条第二项、第三项、第四项规定的，由县级以上公安机关责令改正，给予警告，可以并处一千元以上三千元以下的罚款。
明示条件分句·处罚条件及认定核对
-/
def check_c4cdc9040c4a_25 : Rule :=
  ⟨"违反本办法第六条第一项、第二项、第四项，第七条第二项、第三项、第四项规定的", "由县级以上公安机关责令改正，给予警告，可以并处一千元以上三千元以下的罚款", .impose⟩
theorem rule_c4cdc9040c4a_25 (e : Evidence) :
    inspectCase check_c4cdc9040c4a_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c4cdc9040c4a_25.situation = .yes ∧ e.responseScope check_c4cdc9040c4a_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c4cdc9040c4a_25.branch e = .yes ∧
    e.record check_c4cdc9040c4a_25.branch check_c4cdc9040c4a_25.response = .yes :=
  documented_iff check_c4cdc9040c4a_25 e
example : tests check_c4cdc9040c4a_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《福建省特种行业和公共场所治安管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1c3fa0410ed6
原文节选
第二十七条（节选）　违反本办法第八条第一项、第三项、第四项规定的，由县级以上公安机关责令改正，给予警告，可以并处一千元以上三千元以下的罚款。
明示条件分句·处罚条件及认定核对
-/
def check_c4cdc9040c4a_27 : Rule :=
  ⟨"违反本办法第八条第一项、第三项、第四项规定的", "由县级以上公安机关责令改正，给予警告，可以并处一千元以上三千元以下的罚款", .impose⟩
theorem rule_c4cdc9040c4a_27 (e : Evidence) :
    inspectCase check_c4cdc9040c4a_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c4cdc9040c4a_27.situation = .yes ∧ e.responseScope check_c4cdc9040c4a_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c4cdc9040c4a_27.branch e = .yes ∧
    e.record check_c4cdc9040c4a_27.branch check_c4cdc9040c4a_27.response = .yes :=
  documented_iff check_c4cdc9040c4a_27 e
example : tests check_c4cdc9040c4a_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《福建省特种行业和公共场所治安管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1c3fa0410ed6
原文节选
第二十八条（节选）　违反本办法第九条规定的，由县级以上公安机关没收非法财物和非法所得，并处五千元以上三万元以下的罚款；
明示条件分句·处罚条件及认定核对
-/
def check_c4cdc9040c4a_28 : Rule :=
  ⟨"违反本办法第九条规定的", "由县级以上公安机关没收非法财物和非法所得，并处五千元以上三万元以下的罚款", .impose⟩
theorem rule_c4cdc9040c4a_28 (e : Evidence) :
    inspectCase check_c4cdc9040c4a_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c4cdc9040c4a_28.situation = .yes ∧ e.responseScope check_c4cdc9040c4a_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c4cdc9040c4a_28.branch e = .yes ∧
    e.record check_c4cdc9040c4a_28.branch check_c4cdc9040c4a_28.response = .yes :=
  documented_iff check_c4cdc9040c4a_28 e
example : tests check_c4cdc9040c4a_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《福建省特种行业和公共场所治安管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1c3fa0410ed6
原文节选
第二十九条（节选）　违反本办法第十一条第一项、第二项、第三项规定的，由县级以上公安机关责令改正，给予警告；
明示条件分句·处罚条件及认定核对
-/
def check_c4cdc9040c4a_29 : Rule :=
  ⟨"违反本办法第十一条第一项、第二项、第三项规定的", "由县级以上公安机关责令改正，给予警告", .impose⟩
theorem rule_c4cdc9040c4a_29 (e : Evidence) :
    inspectCase check_c4cdc9040c4a_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c4cdc9040c4a_29.situation = .yes ∧ e.responseScope check_c4cdc9040c4a_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c4cdc9040c4a_29.branch e = .yes ∧
    e.record check_c4cdc9040c4a_29.branch check_c4cdc9040c4a_29.response = .yes :=
  documented_iff check_c4cdc9040c4a_29 e
example : tests check_c4cdc9040c4a_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《福建省特种行业和公共场所治安管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1c3fa0410ed6
原文节选
第三十条（节选）　违反本办法第十二条第一项规定的，由县级以上公安机关吊销许可证。
明示条件分句·处罚条件及认定核对
-/
def check_c4cdc9040c4a_30 : Rule :=
  ⟨"违反本办法第十二条第一项规定的", "由县级以上公安机关吊销许可证", .impose⟩
theorem rule_c4cdc9040c4a_30 (e : Evidence) :
    inspectCase check_c4cdc9040c4a_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c4cdc9040c4a_30.situation = .yes ∧ e.responseScope check_c4cdc9040c4a_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c4cdc9040c4a_30.branch e = .yes ∧
    e.record check_c4cdc9040c4a_30.branch check_c4cdc9040c4a_30.response = .yes :=
  documented_iff check_c4cdc9040c4a_30 e
example : tests check_c4cdc9040c4a_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《福建省特种行业和公共场所治安管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1c3fa0410ed6
原文节选
第三十一条（节选）　违反本办法第十三条第二款规定，不符合要求仍举办活动的，由县级以上公安机关责令主办或者承办单位停止活动，并处二千元以上一万元以下的罚款。
明示条件分句·处罚条件及认定核对
-/
def check_c4cdc9040c4a_31 : Rule :=
  ⟨"违反本办法第十三条第二款规定，不符合要求仍举办活动的", "由县级以上公安机关责令主办或者承办单位停止活动，并处二千元以上一万元以下的罚款", .impose⟩
theorem rule_c4cdc9040c4a_31 (e : Evidence) :
    inspectCase check_c4cdc9040c4a_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c4cdc9040c4a_31.situation = .yes ∧ e.responseScope check_c4cdc9040c4a_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c4cdc9040c4a_31.branch e = .yes ∧
    e.record check_c4cdc9040c4a_31.branch check_c4cdc9040c4a_31.response = .yes :=
  documented_iff check_c4cdc9040c4a_31 e
example : tests check_c4cdc9040c4a_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《福建省特种行业和公共场所治安管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1c3fa0410ed6
原文节选
第三十二条（节选）　违反本办法第十四条第一款规定的，由县级以上公安机关责令立即停止违法行为，没收违法所得，并处五千元以上二万元以下的罚款。
明示条件分句·处罚条件及认定核对
-/
def check_c4cdc9040c4a_32 : Rule :=
  ⟨"违反本办法第十四条第一款规定的", "由县级以上公安机关责令立即停止违法行为，没收违法所得，并处五千元以上二万元以下的罚款", .impose⟩
theorem rule_c4cdc9040c4a_32 (e : Evidence) :
    inspectCase check_c4cdc9040c4a_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c4cdc9040c4a_32.situation = .yes ∧ e.responseScope check_c4cdc9040c4a_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c4cdc9040c4a_32.branch e = .yes ∧
    e.record check_c4cdc9040c4a_32.branch check_c4cdc9040c4a_32.response = .yes :=
  documented_iff check_c4cdc9040c4a_32 e
example : tests check_c4cdc9040c4a_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《福建省特种行业和公共场所治安管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1c3fa0410ed6
原文节选
第三十三条（节选）　违反本办法第十五条第一款、第十六条第二款规定的，由县级以上公安机关责令改正，给予警告；
明示条件分句·处罚条件及认定核对
-/
def check_c4cdc9040c4a_33 : Rule :=
  ⟨"违反本办法第十五条第一款、第十六条第二款规定的", "由县级以上公安机关责令改正，给予警告", .impose⟩
theorem rule_c4cdc9040c4a_33 (e : Evidence) :
    inspectCase check_c4cdc9040c4a_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c4cdc9040c4a_33.situation = .yes ∧ e.responseScope check_c4cdc9040c4a_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c4cdc9040c4a_33.branch e = .yes ∧
    e.record check_c4cdc9040c4a_33.branch check_c4cdc9040c4a_33.response = .yes :=
  documented_iff check_c4cdc9040c4a_33 e
example : tests check_c4cdc9040c4a_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《福建省特种行业和公共场所治安管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1c3fa0410ed6
原文节选
第三十四条（节选）　违反本办法第二十三条规定的，由县级以上公安机关责令改正，给予警告。
明示条件分句·处罚条件及认定核对
-/
def check_c4cdc9040c4a_34 : Rule :=
  ⟨"违反本办法第二十三条规定的", "由县级以上公安机关责令改正，给予警告", .impose⟩
theorem rule_c4cdc9040c4a_34 (e : Evidence) :
    inspectCase check_c4cdc9040c4a_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c4cdc9040c4a_34.situation = .yes ∧ e.responseScope check_c4cdc9040c4a_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c4cdc9040c4a_34.branch e = .yes ∧
    e.record check_c4cdc9040c4a_34.branch check_c4cdc9040c4a_34.response = .yes :=
  documented_iff check_c4cdc9040c4a_34 e
example : tests check_c4cdc9040c4a_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《福建省特种行业和公共场所治安管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1c3fa0410ed6
原文节选
第三十五条（节选）　违反本办法第二十四条第一款规定，未向公安机关报告的，由县级以上公安机关对特种行业、公共场所治安责任人处以一千元以上三千元以下的罚款；
明示条件分句·处罚条件及认定核对
-/
def check_c4cdc9040c4a_35 : Rule :=
  ⟨"违反本办法第二十四条第一款规定，未向公安机关报告的", "由县级以上公安机关对特种行业、公共场所治安责任人处以一千元以上三千元以下的罚款", .impose⟩
theorem rule_c4cdc9040c4a_35 (e : Evidence) :
    inspectCase check_c4cdc9040c4a_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c4cdc9040c4a_35.situation = .yes ∧ e.responseScope check_c4cdc9040c4a_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c4cdc9040c4a_35.branch e = .yes ∧
    e.record check_c4cdc9040c4a_35.branch check_c4cdc9040c4a_35.response = .yes :=
  documented_iff check_c4cdc9040c4a_35 e
example : tests check_c4cdc9040c4a_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《福建省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801315442a3
原文节选
第三十八条（节选）　违反本条例第三十一条规定，非法出售、运输、收购无来源证明的废旧电信设施的，由公安机关依法追究其法律责任。
明示条件分句·追责前提及认定核对
-/
def check_fdf5f53d1ffe_38 : Rule :=
  ⟨"违反本条例第三十一条规定，非法出售、运输、收购无来源证明的废旧电信设施的", "由公安机关依法追究其法律责任", .liability⟩
theorem rule_fdf5f53d1ffe_38 (e : Evidence) :
    inspectCase check_fdf5f53d1ffe_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fdf5f53d1ffe_38.situation = .yes ∧ e.responseScope check_fdf5f53d1ffe_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fdf5f53d1ffe_38.branch e = .yes ∧
    e.record check_fdf5f53d1ffe_38.branch check_fdf5f53d1ffe_38.response = .yes :=
  documented_iff check_fdf5f53d1ffe_38 e
example : tests check_fdf5f53d1ffe_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《福建省矿产资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460e1fb01f7b
原文节选
第四十三条（节选）　拒绝、阻碍地质矿产执法人员依法执行职务的，由公安机关依法给予治安处罚；
明示条件分句·处罚条件及认定核对
-/
def check_db10386e0afb_43 : Rule :=
  ⟨"拒绝、阻碍地质矿产执法人员依法执行职务的", "由公安机关依法给予治安处罚", .impose⟩
theorem rule_db10386e0afb_43 (e : Evidence) :
    inspectCase check_db10386e0afb_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_db10386e0afb_43.situation = .yes ∧ e.responseScope check_db10386e0afb_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_db10386e0afb_43.branch e = .yes ∧
    e.record check_db10386e0afb_43.branch check_db10386e0afb_43.response = .yes :=
  documented_iff check_db10386e0afb_43 e
example : tests check_db10386e0afb_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《福建省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f386743382
原文节选
第四十四条（节选）　违反本条例第十七条规定的，由公安机关对经营服务场所予以警告并责令改正。
明示条件分句·处罚条件及认定核对
-/
def check_573f0acfc483_44 : Rule :=
  ⟨"违反本条例第十七条规定的", "由公安机关对经营服务场所予以警告并责令改正", .impose⟩
theorem rule_573f0acfc483_44 (e : Evidence) :
    inspectCase check_573f0acfc483_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_573f0acfc483_44.situation = .yes ∧ e.responseScope check_573f0acfc483_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_573f0acfc483_44.branch e = .yes ∧
    e.record check_573f0acfc483_44.branch check_573f0acfc483_44.response = .yes :=
  documented_iff check_573f0acfc483_44 e
example : tests check_573f0acfc483_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《福建省种子条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ebdf05a1094
原文节选
第二十四条（节选）　发布虚假种子广告，欺骗和误导购种者，致使其合法权益受到损害的，广告主、广告经营者、广告发布者依法承担相关责任。
明示条件分句·追责前提及认定核对
-/
def check_8bdf4ba8a836_24 : Rule :=
  ⟨"发布虚假种子广告，欺骗和误导购种者，致使其合法权益受到损害的", "广告主、广告经营者、广告发布者依法承担相关责任", .liability⟩
theorem rule_8bdf4ba8a836_24 (e : Evidence) :
    inspectCase check_8bdf4ba8a836_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8bdf4ba8a836_24.situation = .yes ∧ e.responseScope check_8bdf4ba8a836_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8bdf4ba8a836_24.branch e = .yes ∧
    e.record check_8bdf4ba8a836_24.branch check_8bdf4ba8a836_24.response = .yes :=
  documented_iff check_8bdf4ba8a836_24 e
example : tests check_8bdf4ba8a836_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《福建省种子条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ebdf05a1094
原文节选
第二十七条（节选）　种子使用者因种子质量问题或者种子的标签和使用说明标注的内容不真实，遭受损失的，种子使用者可以向出售种子的经营者要求赔偿，也可以向种子生产者或者其他经营者要求赔偿。
明示条件分句·赔偿和致损归属核对
-/
def check_8bdf4ba8a836_27 : Rule :=
  ⟨"种子使用者因种子质量问题或者种子的标签和使用说明标注的内容不真实，遭受损失的", "种子使用者可以向出售种子的经营者要求赔偿，也可以向种子生产者或者其他经营者要求赔偿", .compensate⟩
theorem rule_8bdf4ba8a836_27 (e : Evidence) :
    inspectCase check_8bdf4ba8a836_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8bdf4ba8a836_27.situation = .yes ∧ e.responseScope check_8bdf4ba8a836_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8bdf4ba8a836_27.branch e = .yes ∧
    e.record check_8bdf4ba8a836_27.branch check_8bdf4ba8a836_27.response = .yes :=
  documented_iff check_8bdf4ba8a836_27 e
example : tests check_8bdf4ba8a836_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《福建省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b3a5f9c30ebb
原文节选
第六十四条（节选）　违反本条例第三十七条规定，编造、散布粮食市场虚假信息，扰乱粮食市场秩序，构成违反治安管理行为的，由公安机关依法给予治安管理处罚。
明示条件分句·处罚条件及认定核对
-/
def check_3eec6a90b5bc_64 : Rule :=
  ⟨"违反本条例第三十七条规定，编造、散布粮食市场虚假信息，扰乱粮食市场秩序，构成违反治安管理行为的", "由公安机关依法给予治安管理处罚", .impose⟩
theorem rule_3eec6a90b5bc_64 (e : Evidence) :
    inspectCase check_3eec6a90b5bc_64 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3eec6a90b5bc_64.situation = .yes ∧ e.responseScope check_3eec6a90b5bc_64.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3eec6a90b5bc_64.branch e = .yes ∧
    e.record check_3eec6a90b5bc_64.branch check_3eec6a90b5bc_64.response = .yes :=
  documented_iff check_3eec6a90b5bc_64 e
example : tests check_3eec6a90b5bc_64 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文节选
第一百一十五条（节选）　违反本条例规定，编造、散布、传播虚假食品安全信息，构成违反治安管理行为的，由公安机关依法给予治安管理处罚。
明示条件分句·处罚条件及认定核对
-/
def check_13c31f72871c_115 : Rule :=
  ⟨"违反本条例规定，编造、散布、传播虚假食品安全信息，构成违反治安管理行为的", "由公安机关依法给予治安管理处罚", .impose⟩
theorem rule_13c31f72871c_115 (e : Evidence) :
    inspectCase check_13c31f72871c_115 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_13c31f72871c_115.situation = .yes ∧ e.responseScope check_13c31f72871c_115.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_13c31f72871c_115.branch e = .yes ∧
    e.record check_13c31f72871c_115.branch check_13c31f72871c_115.response = .yes :=
  documented_iff check_13c31f72871c_115 e
example : tests check_13c31f72871c_115 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
