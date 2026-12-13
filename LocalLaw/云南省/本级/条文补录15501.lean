import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《云南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd403c1c06
原文节选
第四十二条（节选）　企业违反本条例规定，非因法定理由降低职工方协商代表工资、福利待遇的，由人力资源和社会保障行政部门责令企业补发其应得的工资、福利待遇。
明示条件分句·责令事项及前提核对
-/
def check_0cffaca70271_42 : Rule :=
  ⟨"企业违反本条例规定，非因法定理由降低职工方协商代表工资、福利待遇的", "由人力资源和社会保障行政部门责令企业补发其应得的工资、福利待遇", .rectify⟩
theorem rule_0cffaca70271_42 (e : Evidence) :
    inspectCase check_0cffaca70271_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0cffaca70271_42.situation = .yes ∧ e.responseScope check_0cffaca70271_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0cffaca70271_42.branch e = .yes ∧
    e.record check_0cffaca70271_42.branch check_0cffaca70271_42.response = .yes :=
  documented_iff check_0cffaca70271_42 e
example : tests check_0cffaca70271_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《云南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd403c1c06
原文节选
第四十三条（节选）　协商代表违反本条例规定，泄露企业商业秘密、造成损失的，依法承担相应的法律责任。
明示条件分句·追责前提及认定核对
-/
def check_0cffaca70271_43 : Rule :=
  ⟨"协商代表违反本条例规定，泄露企业商业秘密、造成损失的", "依法承担相应的法律责任", .liability⟩
theorem rule_0cffaca70271_43 (e : Evidence) :
    inspectCase check_0cffaca70271_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0cffaca70271_43.situation = .yes ∧ e.responseScope check_0cffaca70271_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0cffaca70271_43.branch e = .yes ∧
    e.record check_0cffaca70271_43.branch check_0cffaca70271_43.response = .yes :=
  documented_iff check_0cffaca70271_43 e
example : tests check_0cffaca70271_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《云南省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017162d442a33155
原文节选
第二十七条（节选）　研发机构、高等院校、国有企业负责人已履行勤勉尽责义务、未谋取非法利益的，不因科技成果转化后续价值变化而承担决策责任。
明示条件分句·追责前提及认定核对
-/
def check_063ba18f75c9_27 : Rule :=
  ⟨"研发机构、高等院校、国有企业负责人已履行勤勉尽责义务、未谋取非法利益的", "不因科技成果转化后续价值变化而承担决策责任", .liability⟩
theorem rule_063ba18f75c9_27 (e : Evidence) :
    inspectCase check_063ba18f75c9_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_063ba18f75c9_27.situation = .yes ∧ e.responseScope check_063ba18f75c9_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_063ba18f75c9_27.branch e = .yes ∧
    e.record check_063ba18f75c9_27.branch check_063ba18f75c9_27.response = .yes :=
  documented_iff check_063ba18f75c9_27 e
example : tests check_063ba18f75c9_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《云南省信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128406fbd7ff0
原文节选
第四十二条（节选）　违反本条例其他规定，依照有关法律、法规应当给予处罚的，由相关部门依法给予处罚。
明示条件分句·处罚条件及认定核对
-/
def check_e153af2ce67c_42 : Rule :=
  ⟨"违反本条例其他规定，依照有关法律、法规应当给予处罚的", "由相关部门依法给予处罚", .impose⟩
theorem rule_e153af2ce67c_42 (e : Evidence) :
    inspectCase check_e153af2ce67c_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e153af2ce67c_42.situation = .yes ∧ e.responseScope check_e153af2ce67c_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e153af2ce67c_42.branch e = .yes ∧
    e.record check_e153af2ce67c_42.branch check_e153af2ce67c_42.response = .yes :=
  documented_iff check_e153af2ce67c_42 e
example : tests check_e153af2ce67c_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《云南省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fb5e57cb32bcf
原文节选
第四十二条（节选）　损坏公共图书馆的文献信息、设施设备或者未按照规定时限归还所借文献信息，造成财产损失或者其他损害的，依法承担民事责任。
明示条件分句·追责前提及认定核对
-/
def check_3da02191aee0_42 : Rule :=
  ⟨"损坏公共图书馆的文献信息、设施设备或者未按照规定时限归还所借文献信息，造成财产损失或者其他损害的", "依法承担民事责任", .liability⟩
theorem rule_3da02191aee0_42 (e : Evidence) :
    inspectCase check_3da02191aee0_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3da02191aee0_42.situation = .yes ∧ e.responseScope check_3da02191aee0_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3da02191aee0_42.branch e = .yes ∧
    e.record check_3da02191aee0_42.branch check_3da02191aee0_42.response = .yes :=
  documented_iff check_3da02191aee0_42 e
example : tests check_3da02191aee0_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《云南省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190389da1c64849
原文节选
第四十一条（节选）　阻碍警务辅助人员依法履行职责或者对警务辅助人员本人及其近亲属实施不法侵害的，依法追究行为人的法律责任。
明示条件分句·追责前提及认定核对
-/
def check_78a7762085a8_41 : Rule :=
  ⟨"阻碍警务辅助人员依法履行职责或者对警务辅助人员本人及其近亲属实施不法侵害的", "依法追究行为人的法律责任", .liability⟩
theorem rule_78a7762085a8_41 (e : Evidence) :
    inspectCase check_78a7762085a8_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_78a7762085a8_41.situation = .yes ∧ e.responseScope check_78a7762085a8_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_78a7762085a8_41.branch e = .yes ∧
    e.record check_78a7762085a8_41.branch check_78a7762085a8_41.response = .yes :=
  documented_iff check_78a7762085a8_41 e
example : tests check_78a7762085a8_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《云南省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190389da1c64849
原文节选
第四十二条（节选）　伪造、变造、买卖或者使用伪造、变造的警务辅助人员工作证件的，依法予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_78a7762085a8_42 : Rule :=
  ⟨"伪造、变造、买卖或者使用伪造、变造的警务辅助人员工作证件的", "依法予以处罚", .impose⟩
theorem rule_78a7762085a8_42 (e : Evidence) :
    inspectCase check_78a7762085a8_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_78a7762085a8_42.situation = .yes ∧ e.responseScope check_78a7762085a8_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_78a7762085a8_42.branch e = .yes ∧
    e.record check_78a7762085a8_42.branch check_78a7762085a8_42.response = .yes :=
  documented_iff check_78a7762085a8_42 e
example : tests check_78a7762085a8_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《云南省农村医疗卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842d15e024d
原文节选
第四十条（节选）　违反本条例规定，没有定期向社会公开新型农村合作医疗基金具体收支、使用情况的，由县级人民政府责令限期改正；
明示条件分句·责令事项及前提核对
-/
def check_60583ffdd8c4_40 : Rule :=
  ⟨"违反本条例规定，没有定期向社会公开新型农村合作医疗基金具体收支、使用情况的", "由县级人民政府责令限期改正", .rectify⟩
theorem rule_60583ffdd8c4_40 (e : Evidence) :
    inspectCase check_60583ffdd8c4_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_60583ffdd8c4_40.situation = .yes ∧ e.responseScope check_60583ffdd8c4_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_60583ffdd8c4_40.branch e = .yes ∧
    e.record check_60583ffdd8c4_40.branch check_60583ffdd8c4_40.response = .yes :=
  documented_iff check_60583ffdd8c4_40 e
example : tests check_60583ffdd8c4_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《云南省劳动监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b881a1556ffc
原文节选
第二十五条（节选）　用人单位解除劳动合同后，未按规定给予劳动者经济补偿和医疗补助费的，责令限期改正；
明示条件分句·责令事项及前提核对
-/
def check_3721f41a2614_25 : Rule :=
  ⟨"用人单位解除劳动合同后，未按规定给予劳动者经济补偿和医疗补助费的", "责令限期改正", .rectify⟩
theorem rule_3721f41a2614_25 (e : Evidence) :
    inspectCase check_3721f41a2614_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3721f41a2614_25.situation = .yes ∧ e.responseScope check_3721f41a2614_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3721f41a2614_25.branch e = .yes ∧
    e.record check_3721f41a2614_25.branch check_3721f41a2614_25.response = .yes :=
  documented_iff check_3721f41a2614_25 e
example : tests check_3721f41a2614_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《云南省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da645d194b
原文节选
第五十一条（节选）　医疗保险定点医疗机构违反本条例第三十一条规定，未严格执行医疗保险制度，致使医保资金流失的，由县级以上人力资源社会保障或者卫生行政部门责令限期改正，并处以发生金额2倍的罚款；
明示条件分句·处罚条件及认定核对
-/
def check_eb51bd8a8dac_51 : Rule :=
  ⟨"医疗保险定点医疗机构违反本条例第三十一条规定，未严格执行医疗保险制度，致使医保资金流失的", "由县级以上人力资源社会保障或者卫生行政部门责令限期改正，并处以发生金额2倍的罚款", .impose⟩
theorem rule_eb51bd8a8dac_51 (e : Evidence) :
    inspectCase check_eb51bd8a8dac_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_eb51bd8a8dac_51.situation = .yes ∧ e.responseScope check_eb51bd8a8dac_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_eb51bd8a8dac_51.branch e = .yes ∧
    e.record check_eb51bd8a8dac_51.branch check_eb51bd8a8dac_51.response = .yes :=
  documented_iff check_eb51bd8a8dac_51 e
example : tests check_eb51bd8a8dac_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《云南省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017682e09ecf0ed9
原文节选
第四十六条（节选）　学校、幼儿园、婴幼儿照护服务机构、医疗机构、居民委员会、村民委员会、社会工作服务机构、救助管理机构、福利机构及其工作人员未依照本条例第二十五条规定向公安机关报案，造成严重后果的，由上级主管部门或者本单位对直接负责的主管人员和其他直接责任人员依法给予处分。
明示条件分句·处分对象及认定核对
-/
def check_169c35ea7c19_46 : Rule :=
  ⟨"学校、幼儿园、婴幼儿照护服务机构、医疗机构、居民委员会、村民委员会、社会工作服务机构、救助管理机构、福利机构及其工作人员未依照本条例第二十五条规定向公安机关报案，造成严重后果的", "由上级主管部门或者本单位对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_169c35ea7c19_46 (e : Evidence) :
    inspectCase check_169c35ea7c19_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_169c35ea7c19_46.situation = .yes ∧ e.responseScope check_169c35ea7c19_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_169c35ea7c19_46.branch e = .yes ∧
    e.record check_169c35ea7c19_46.branch check_169c35ea7c19_46.response = .yes :=
  documented_iff check_169c35ea7c19_46 e
example : tests check_169c35ea7c19_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《云南省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284761a00676
原文节选
第十二条（节选）　经批准占用和临时占用基本农田损坏农田水利等生产基础设施的，由县级人民政府农业或者水利行政主管部门责令其限期修复和赔偿损失。
明示条件分句·赔偿和致损归属核对
-/
def check_9db4b5cfef9b_12 : Rule :=
  ⟨"经批准占用和临时占用基本农田损坏农田水利等生产基础设施的", "由县级人民政府农业或者水利行政主管部门责令其限期修复和赔偿损失", .compensate⟩
theorem rule_9db4b5cfef9b_12 (e : Evidence) :
    inspectCase check_9db4b5cfef9b_12 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9db4b5cfef9b_12.situation = .yes ∧ e.responseScope check_9db4b5cfef9b_12.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9db4b5cfef9b_12.branch e = .yes ∧
    e.record check_9db4b5cfef9b_12.branch check_9db4b5cfef9b_12.response = .yes :=
  documented_iff check_9db4b5cfef9b_12 e
example : tests check_9db4b5cfef9b_12 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《云南省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262cd31143366
原文节选
第四十三条（节选）　学校、幼儿园等机构及其教职员工违反本办法第十二条、第十四条、第十六条、第十七条、第十八条、第十九条规定的，由公安、教育、卫生健康、市场监管等部门按照职责分工责令改正；
明示条件分句·责令事项及前提核对
-/
def check_56303d26da9f_43 : Rule :=
  ⟨"学校、幼儿园等机构及其教职员工违反本办法第十二条、第十四条、第十六条、第十七条、第十八条、第十九条规定的", "由公安、教育、卫生健康、市场监管等部门按照职责分工责令改正", .rectify⟩
theorem rule_56303d26da9f_43 (e : Evidence) :
    inspectCase check_56303d26da9f_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_56303d26da9f_43.situation = .yes ∧ e.responseScope check_56303d26da9f_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_56303d26da9f_43.branch e = .yes ∧
    e.record check_56303d26da9f_43.branch check_56303d26da9f_43.response = .yes :=
  documented_iff check_56303d26da9f_43 e
example : tests check_56303d26da9f_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《云南省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192940b6a7d3a87
原文节选
第三十五条（节选）　检验机构违反本条例第二十二条第二款规定的或者伪造检验报告的，按市场监督管理的法律、法规，承担相应的法律责任。
明示条件分句·追责前提及认定核对
-/
def check_401aef5601ea_35 : Rule :=
  ⟨"检验机构违反本条例第二十二条第二款规定的或者伪造检验报告的", "按市场监督管理的法律、法规，承担相应的法律责任", .liability⟩
theorem rule_401aef5601ea_35 (e : Evidence) :
    inspectCase check_401aef5601ea_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_401aef5601ea_35.situation = .yes ∧ e.responseScope check_401aef5601ea_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_401aef5601ea_35.branch e = .yes ∧
    e.record check_401aef5601ea_35.branch check_401aef5601ea_35.response = .yes :=
  documented_iff check_401aef5601ea_35 e
example : tests check_401aef5601ea_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《云南省建设工程招标投标管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b884453973bd
原文节选
第二十条（节选）　招标单位违反本条例规定，隐瞒工程真实情况，欺骗投标单位的，招标无效，由县以上住房城乡建设行政主管部门处中标项目金额千分之五以上千分之十以下的罚款，对单位直接负责的主管人员和其他直接责任人员依法给予处分。
明示条件分句·处罚条件及认定核对
-/
def check_573adf6dec53_20 : Rule :=
  ⟨"招标单位违反本条例规定，隐瞒工程真实情况，欺骗投标单位的", "招标无效，由县以上住房城乡建设行政主管部门处中标项目金额千分之五以上千分之十以下的罚款，对单位直接负责的主管人员和其他直接责任人员依法给予处分", .impose⟩
theorem rule_573adf6dec53_20 (e : Evidence) :
    inspectCase check_573adf6dec53_20 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_573adf6dec53_20.situation = .yes ∧ e.responseScope check_573adf6dec53_20.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_573adf6dec53_20.branch e = .yes ∧
    e.record check_573adf6dec53_20.branch check_573adf6dec53_20.response = .yes :=
  documented_iff check_573adf6dec53_20 e
example : tests check_573adf6dec53_20 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《云南省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cadc3f0b44
原文节选
第四十九条（节选）　违反本条例规定，因无民事行为能力人和限制民事行为能力人用火、玩火引起森林火灾造成损失的，由其监护人依法承担民事赔偿责任。
明示条件分句·赔偿和致损归属核对
-/
def check_329dec0875f5_49 : Rule :=
  ⟨"违反本条例规定，因无民事行为能力人和限制民事行为能力人用火、玩火引起森林火灾造成损失的", "由其监护人依法承担民事赔偿责任", .compensate⟩
theorem rule_329dec0875f5_49 (e : Evidence) :
    inspectCase check_329dec0875f5_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_329dec0875f5_49.situation = .yes ∧ e.responseScope check_329dec0875f5_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_329dec0875f5_49.branch e = .yes ∧
    e.record check_329dec0875f5_49.branch check_329dec0875f5_49.response = .yes :=
  documented_iff check_329dec0875f5_49 e
example : tests check_329dec0875f5_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《云南省流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836ee857672
原文节选
第二十七条（节选）　违反本条例第九条规定，流动人口不申报居住登记的，由公安机关责令限期改正。
明示条件分句·责令事项及前提核对
-/
def check_9b5ad3b45515_27 : Rule :=
  ⟨"违反本条例第九条规定，流动人口不申报居住登记的", "由公安机关责令限期改正", .rectify⟩
theorem rule_9b5ad3b45515_27 (e : Evidence) :
    inspectCase check_9b5ad3b45515_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9b5ad3b45515_27.situation = .yes ∧ e.responseScope check_9b5ad3b45515_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9b5ad3b45515_27.branch e = .yes ∧
    e.record check_9b5ad3b45515_27.branch check_9b5ad3b45515_27.response = .yes :=
  documented_iff check_9b5ad3b45515_27 e
example : tests check_9b5ad3b45515_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《云南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db06b319e7
原文节选
第三十七条（节选）　违反本条例第十九条、第二十条规定，造成矿产资源损失、破坏的，责令限期改正，予以警告，并处相当于矿产资源损失、破坏价值百分之五十以下的罚款；
明示条件分句·处罚条件及认定核对
-/
def check_6f9021159113_37 : Rule :=
  ⟨"违反本条例第十九条、第二十条规定，造成矿产资源损失、破坏的", "责令限期改正，予以警告，并处相当于矿产资源损失、破坏价值百分之五十以下的罚款", .impose⟩
theorem rule_6f9021159113_37 (e : Evidence) :
    inspectCase check_6f9021159113_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6f9021159113_37.situation = .yes ∧ e.responseScope check_6f9021159113_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6f9021159113_37.branch e = .yes ∧
    e.record check_6f9021159113_37.branch check_6f9021159113_37.response = .yes :=
  documented_iff check_6f9021159113_37 e
example : tests check_6f9021159113_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《云南省绿化造林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192d6f799e9148e
原文节选
第二十五条（节选）　情节严重的，吊销采伐许可证，并处其更新造林费用一倍以上三倍以下的罚款；
明示条件分句·处罚条件及认定核对
-/
def check_7b28f62dd237_25 : Rule :=
  ⟨"情节严重的", "吊销采伐许可证，并处其更新造林费用一倍以上三倍以下的罚款", .impose⟩
theorem rule_7b28f62dd237_25 (e : Evidence) :
    inspectCase check_7b28f62dd237_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7b28f62dd237_25.situation = .yes ∧ e.responseScope check_7b28f62dd237_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7b28f62dd237_25.branch e = .yes ∧
    e.record check_7b28f62dd237_25.branch check_7b28f62dd237_25.response = .yes :=
  documented_iff check_7b28f62dd237_25 e
example : tests check_7b28f62dd237_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《云南省职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83423276d
原文节选
第四十五条（节选）　用人单位及其管理人员违反本条例第三十条规定侵害职工人身权利的，由公安部门依照治安管理的有关规定处理。
明示条件分句·处理依据转引核对
-/
def check_64f566872831_45 : Rule :=
  ⟨"用人单位及其管理人员违反本条例第三十条规定侵害职工人身权利的", "由公安部门依照治安管理的有关规定处理", .refer⟩
theorem rule_64f566872831_45 (e : Evidence) :
    inspectCase check_64f566872831_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_64f566872831_45.situation = .yes ∧ e.responseScope check_64f566872831_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_64f566872831_45.branch e = .yes ∧
    e.record check_64f566872831_45.branch check_64f566872831_45.response = .yes :=
  documented_iff check_64f566872831_45 e
example : tests check_64f566872831_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文节选
第六十四条（节选）　车辆发生事故造成人员失踪，各方当事人及亲属共同提请公安机关交通管理部门主持民事赔偿调解的，参照民事法律的有关规定处理。
明示条件分句·处理依据转引核对
-/
def check_3448b42a8954_64 : Rule :=
  ⟨"车辆发生事故造成人员失踪，各方当事人及亲属共同提请公安机关交通管理部门主持民事赔偿调解的", "参照民事法律的有关规定处理", .refer⟩
theorem rule_3448b42a8954_64 (e : Evidence) :
    inspectCase check_3448b42a8954_64 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3448b42a8954_64.situation = .yes ∧ e.responseScope check_3448b42a8954_64.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3448b42a8954_64.branch e = .yes ∧
    e.record check_3448b42a8954_64.branch check_3448b42a8954_64.response = .yes :=
  documented_iff check_3448b42a8954_64 e
example : tests check_3448b42a8954_64 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文节选
第九十六条（节选）　道路出现坍塌、坑漕、水毁、隆起等严重影响道路交通安全，或者已经投入使用的道路存在交通事故频发情形，当地人民政府已经责令限期整改，养护部门或者管理部门逾期未整改或者整改不力，致使发生重大道路交通事故的，依法追究相关人员责任。
明示条件分句·追责前提及认定核对
-/
def check_3448b42a8954_96 : Rule :=
  ⟨"道路出现坍塌、坑漕、水毁、隆起等严重影响道路交通安全，或者已经投入使用的道路存在交通事故频发情形，当地人民政府已经责令限期整改，养护部门或者管理部门逾期未整改或者整改不力，致使发生重大道路交通事故的", "依法追究相关人员责任", .liability⟩
theorem rule_3448b42a8954_96 (e : Evidence) :
    inspectCase check_3448b42a8954_96 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3448b42a8954_96.situation = .yes ∧ e.responseScope check_3448b42a8954_96.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3448b42a8954_96.branch e = .yes ∧
    e.record check_3448b42a8954_96.branch check_3448b42a8954_96.response = .yes :=
  documented_iff check_3448b42a8954_96 e
example : tests check_3448b42a8954_96 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《云南省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601929407d9783a5d
原文节选
第五十六条（节选）　违反本条例规定，制造、传播地震谣言，扰乱社会正常秩序，违反治安管理相关规定的，依法给予治安管理处罚。
明示条件分句·处罚条件及认定核对
-/
def check_d4cbab675a47_56 : Rule :=
  ⟨"违反本条例规定，制造、传播地震谣言，扰乱社会正常秩序，违反治安管理相关规定的", "依法给予治安管理处罚", .impose⟩
theorem rule_d4cbab675a47_56 (e : Evidence) :
    inspectCase check_d4cbab675a47_56 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d4cbab675a47_56.situation = .yes ∧ e.responseScope check_d4cbab675a47_56.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d4cbab675a47_56.branch e = .yes ∧
    e.record check_d4cbab675a47_56.branch check_d4cbab675a47_56.response = .yes :=
  documented_iff check_d4cbab675a47_56 e
example : tests check_d4cbab675a47_56 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
