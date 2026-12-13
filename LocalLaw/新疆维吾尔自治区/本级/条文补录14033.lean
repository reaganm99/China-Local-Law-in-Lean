import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《新疆维吾尔自治区专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39f4b13302
原文节选
第二十一条（节选）　专业技术人员所在单位不履行继续教育职责，或者代理人事档案的人才服务机构不登记、不如实登记专业技术人员继续教育学习情况的，由县级以上人民政府人力资源和社会保障主管部门或者有关行业主管部门责令改正。
责令事项及前提核对
-/
def check_57e0f1838940_21 : Rule :=
  ⟨"专业技术人员所在单位不履行继续教育职责，或者代理人事档案的人才服务机构不登记、不如实登记专业技术人员继续教育学习情况的", "由县级以上人民政府人力资源和社会保障主管部门或者有关行业主管部门责令改正", .rectify⟩
theorem rule_57e0f1838940_21 (e : Evidence) :
    inspectCase check_57e0f1838940_21 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_57e0f1838940_21.situation = .yes ∧ e.responseScope check_57e0f1838940_21.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_57e0f1838940_21.branch e = .yes ∧
    e.record check_57e0f1838940_21.branch check_57e0f1838940_21.response = .yes :=
  documented_iff check_57e0f1838940_21 e
example : tests check_57e0f1838940_21 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39f4b13302
原文节选
第二十四条（节选）　县级以上人民政府人力资源和社会保障主管部门及其他有关行业主管部门和社会组织的工作人员不履行职责或者弄虚作假、徇私舞弊的，由其所在单位或者上级主管部门责令改正；情节严重的，依法给予行政处分。
责令事项及前提核对
-/
def check_57e0f1838940_24 : Rule :=
  ⟨"县级以上人民政府人力资源和社会保障主管部门及其他有关行业主管部门和社会组织的工作人员不履行职责或者弄虚作假、徇私舞弊的", "由其所在单位或者上级主管部门责令改正", .rectify⟩
theorem rule_57e0f1838940_24 (e : Evidence) :
    inspectCase check_57e0f1838940_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_57e0f1838940_24.situation = .yes ∧ e.responseScope check_57e0f1838940_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_57e0f1838940_24.branch e = .yes ∧
    e.record check_57e0f1838940_24.branch check_57e0f1838940_24.response = .yes :=
  documented_iff check_57e0f1838940_24 e
example : tests check_57e0f1838940_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f1fd2ba5
原文节选
第三十九条（节选）　违反本条例第二十三条规定，非法实施他人专利的，依照《中华人民共和国专利法》第六十五条的规定进行处理；为非法实施他人专利提供便利条件的，由专利工作部门责令停止该行为。
处理依据转引核对
-/
def check_eed0a35e25bf_39 : Rule :=
  ⟨"违反本条例第二十三条规定，非法实施他人专利的", "依照《中华人民共和国专利法》第六十五条的规定进行处理", .refer⟩
theorem rule_eed0a35e25bf_39 (e : Evidence) :
    inspectCase check_eed0a35e25bf_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_eed0a35e25bf_39.situation = .yes ∧ e.responseScope check_eed0a35e25bf_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_eed0a35e25bf_39.branch e = .yes ∧
    e.record check_eed0a35e25bf_39.branch check_eed0a35e25bf_39.response = .yes :=
  documented_iff check_eed0a35e25bf_39 e
example : tests check_eed0a35e25bf_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f1fd2ba5
原文节选
第四十一条（节选）　违反本条例第二十七条第二款规定，会展主办方未履行查验职责，致使假冒专利产品、专利技术参展的，由专利工作部门责令改正；拒不改正的，处两千元以上一万元以下罚款。
责令事项及前提核对
-/
def check_eed0a35e25bf_41 : Rule :=
  ⟨"违反本条例第二十七条第二款规定，会展主办方未履行查验职责，致使假冒专利产品、专利技术参展的", "由专利工作部门责令改正", .rectify⟩
theorem rule_eed0a35e25bf_41 (e : Evidence) :
    inspectCase check_eed0a35e25bf_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_eed0a35e25bf_41.situation = .yes ∧ e.responseScope check_eed0a35e25bf_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_eed0a35e25bf_41.branch e = .yes ∧
    e.record check_eed0a35e25bf_41.branch check_eed0a35e25bf_41.response = .yes :=
  documented_iff check_eed0a35e25bf_41 e
example : tests check_eed0a35e25bf_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f1fd2ba5
原文节选
第四十三条（节选）　违反本条例第三十条规定，国有资产占有单位对其拥有的专利资产未进行资产评估的，由履行出资人职责的机构或者有关部门责令限期改正。
责令事项及前提核对
-/
def check_eed0a35e25bf_43 : Rule :=
  ⟨"违反本条例第三十条规定，国有资产占有单位对其拥有的专利资产未进行资产评估的", "由履行出资人职责的机构或者有关部门责令限期改正", .rectify⟩
theorem rule_eed0a35e25bf_43 (e : Evidence) :
    inspectCase check_eed0a35e25bf_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_eed0a35e25bf_43.situation = .yes ∧ e.responseScope check_eed0a35e25bf_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_eed0a35e25bf_43.branch e = .yes ∧
    e.record check_eed0a35e25bf_43.branch check_eed0a35e25bf_43.response = .yes :=
  documented_iff check_eed0a35e25bf_43 e
example : tests check_eed0a35e25bf_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f1fd2ba5
原文节选
第四十四条（节选）　县级以上人民政府及其有关部门工作人员在专利工作中滥用职权、玩忽职守、徇私舞弊的，依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_eed0a35e25bf_44 : Rule :=
  ⟨"县级以上人民政府及其有关部门工作人员在专利工作中滥用职权、玩忽职守、徇私舞弊的", "依法给予处分", .discipline⟩
theorem rule_eed0a35e25bf_44 (e : Evidence) :
    inspectCase check_eed0a35e25bf_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_eed0a35e25bf_44.situation = .yes ∧ e.responseScope check_eed0a35e25bf_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_eed0a35e25bf_44.branch e = .yes ∧
    e.record check_eed0a35e25bf_44.branch check_eed0a35e25bf_44.response = .yes :=
  documented_iff check_eed0a35e25bf_44 e
example : tests check_eed0a35e25bf_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175c1258fff75cb
原文节选
第四十六条（节选）　有义务协助代表执行代表职务而拒绝履行义务的，有关单位应当予以批评教育，直至给予处分。
处分对象及认定核对
-/
def check_6407868738d0_46 : Rule :=
  ⟨"有义务协助代表执行代表职务而拒绝履行义务的", "有关单位应当予以批评教育，直至给予处分", .discipline⟩
theorem rule_6407868738d0_46 (e : Evidence) :
    inspectCase check_6407868738d0_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6407868738d0_46.situation = .yes ∧ e.responseScope check_6407868738d0_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6407868738d0_46.branch e = .yes ∧
    e.record check_6407868738d0_46.branch check_6407868738d0_46.response = .yes :=
  documented_iff check_6407868738d0_46 e
example : tests check_6407868738d0_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区产品质量监督条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017297f1597c115b
原文节选
第二十七条（节选）　违反本条例第十六条的规定，依照《中华人民共和国产品质量法》第四十九条、第五十条、第五十一条、第五十二条、第五十三条的规定处罚。
处理依据转引核对
-/
def check_8cdc854803cc_27 : Rule :=
  ⟨"违反本条例第十六条的规定", "依照《中华人民共和国产品质量法》第四十九条、第五十条、第五十一条、第五十二条、第五十三条的规定处罚", .refer⟩
theorem rule_8cdc854803cc_27 (e : Evidence) :
    inspectCase check_8cdc854803cc_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8cdc854803cc_27.situation = .yes ∧ e.responseScope check_8cdc854803cc_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8cdc854803cc_27.branch e = .yes ∧
    e.record check_8cdc854803cc_27.branch check_8cdc854803cc_27.response = .yes :=
  documented_iff check_8cdc854803cc_27 e
example : tests check_8cdc854803cc_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区产品质量监督条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017297f1597c115b
原文节选
第二十八条（节选）　产品或者其包装上的标识不符合本条例第十七条规定的，依照《中华人民共和国产品质量法》第五十四条规定处罚。
处理依据转引核对
-/
def check_8cdc854803cc_28 : Rule :=
  ⟨"产品或者其包装上的标识不符合本条例第十七条规定的", "依照《中华人民共和国产品质量法》第五十四条规定处罚", .refer⟩
theorem rule_8cdc854803cc_28 (e : Evidence) :
    inspectCase check_8cdc854803cc_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8cdc854803cc_28.situation = .yes ∧ e.responseScope check_8cdc854803cc_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8cdc854803cc_28.branch e = .yes ∧
    e.record check_8cdc854803cc_28.branch check_8cdc854803cc_28.response = .yes :=
  documented_iff check_8cdc854803cc_28 e
example : tests check_8cdc854803cc_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区产品质量监督条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017297f1597c115b
原文节选
第二十九条（节选）　生产者、销售者拒绝接受依法进行的产品质量监督检查的，依照《中华人民共和国产品质量法》第五十六条的规定处罚。
处理依据转引核对
-/
def check_8cdc854803cc_29 : Rule :=
  ⟨"生产者、销售者拒绝接受依法进行的产品质量监督检查的", "依照《中华人民共和国产品质量法》第五十六条的规定处罚", .refer⟩
theorem rule_8cdc854803cc_29 (e : Evidence) :
    inspectCase check_8cdc854803cc_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8cdc854803cc_29.situation = .yes ∧ e.responseScope check_8cdc854803cc_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8cdc854803cc_29.branch e = .yes ∧
    e.record check_8cdc854803cc_29.branch check_8cdc854803cc_29.response = .yes :=
  documented_iff check_8cdc854803cc_29 e
example : tests check_8cdc854803cc_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区产品质量监督条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017297f1597c115b
原文节选
第三十条（节选）　行政执法人员违反本条例第二十四条第二款规定，由其所在单位责令改正，给予行政处分；情节严重的，由发证机构暂扣或者收回并注销其行政执法证件。
责令事项及前提核对
-/
def check_8cdc854803cc_30 : Rule :=
  ⟨"行政执法人员违反本条例第二十四条第二款规定", "由其所在单位责令改正，给予行政处分", .rectify⟩
theorem rule_8cdc854803cc_30 (e : Evidence) :
    inspectCase check_8cdc854803cc_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8cdc854803cc_30.situation = .yes ∧ e.responseScope check_8cdc854803cc_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8cdc854803cc_30.branch e = .yes ∧
    e.record check_8cdc854803cc_30.branch check_8cdc854803cc_30.response = .yes :=
  documented_iff check_8cdc854803cc_30 e
example : tests check_8cdc854803cc_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区产品质量监督条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017297f1597c115b
原文节选
第三十一条（节选）　从事产品质量监督管理的国家工作人员，滥用职权、玩忽职守、徇私舞弊的，由其主管部门给予行政处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_8cdc854803cc_31 : Rule :=
  ⟨"从事产品质量监督管理的国家工作人员，滥用职权、玩忽职守、徇私舞弊的", "由其主管部门给予行政处分", .discipline⟩
theorem rule_8cdc854803cc_31 (e : Evidence) :
    inspectCase check_8cdc854803cc_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8cdc854803cc_31.situation = .yes ∧ e.responseScope check_8cdc854803cc_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8cdc854803cc_31.branch e = .yes ∧
    e.record check_8cdc854803cc_31.branch check_8cdc854803cc_31.response = .yes :=
  documented_iff check_8cdc854803cc_31 e
example : tests check_8cdc854803cc_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区产品质量监督条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017297f1597c115b
原文节选
第三十二条（节选）　法律、法规对行使行政处罚权的机关另有规定的，依照有关法律、法规的规定执行。
处理依据转引核对
-/
def check_8cdc854803cc_32 : Rule :=
  ⟨"法律、法规对行使行政处罚权的机关另有规定的", "依照有关法律、法规的规定执行", .refer⟩
theorem rule_8cdc854803cc_32 (e : Evidence) :
    inspectCase check_8cdc854803cc_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8cdc854803cc_32.situation = .yes ∧ e.responseScope check_8cdc854803cc_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8cdc854803cc_32.branch e = .yes ∧
    e.record check_8cdc854803cc_32.branch check_8cdc854803cc_32.response = .yes :=
  documented_iff check_8cdc854803cc_32 e
example : tests check_8cdc854803cc_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861131299668b2
原文节选
第四十五条（节选）　人民调解员违反人民调解工作规定，由其所在的人民调解委员会给予批评教育、责令改正；情节严重的,由推选或者聘任单位予以罢免或者解聘；构成犯罪的，依法追究刑事责任。
责令事项及前提核对
-/
def check_9d83558788e6_45 : Rule :=
  ⟨"人民调解员违反人民调解工作规定", "由其所在的人民调解委员会给予批评教育、责令改正", .rectify⟩
theorem rule_9d83558788e6_45 (e : Evidence) :
    inspectCase check_9d83558788e6_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9d83558788e6_45.situation = .yes ∧ e.responseScope check_9d83558788e6_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9d83558788e6_45.branch e = .yes ∧
    e.record check_9d83558788e6_45.branch check_9d83558788e6_45.response = .yes :=
  documented_iff check_9d83558788e6_45 e
example : tests check_9d83558788e6_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a689433e6488
原文节选
第六十三条（节选）　国家机关违反本条例规定，未履行优化营商环境职责或者损害营商环境的，对负有责任的领导人员和直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_a23cba3fdac8_63 : Rule :=
  ⟨"国家机关违反本条例规定，未履行优化营商环境职责或者损害营商环境的", "对负有责任的领导人员和直接责任人员依法给予处分", .discipline⟩
theorem rule_a23cba3fdac8_63 (e : Evidence) :
    inspectCase check_a23cba3fdac8_63 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a23cba3fdac8_63.situation = .yes ∧ e.responseScope check_a23cba3fdac8_63.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a23cba3fdac8_63.branch e = .yes ∧
    e.record check_a23cba3fdac8_63.branch check_a23cba3fdac8_63.response = .yes :=
  documented_iff check_a23cba3fdac8_63 e
example : tests check_a23cba3fdac8_63 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a689433e6488
原文节选
第六十四条（节选）　公用企业事业单位、行业协会商会、中介服务机构等违法违规损害营商环境的，由有权机关责令改正，依法给予处理；造成财产损失或者人身损害的，依法承担民事责任；构成犯罪的，依法追究刑事责任。
责令事项及前提核对
-/
def check_a23cba3fdac8_64 : Rule :=
  ⟨"公用企业事业单位、行业协会商会、中介服务机构等违法违规损害营商环境的", "由有权机关责令改正，依法给予处理", .rectify⟩
theorem rule_a23cba3fdac8_64 (e : Evidence) :
    inspectCase check_a23cba3fdac8_64 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a23cba3fdac8_64.situation = .yes ∧ e.responseScope check_a23cba3fdac8_64.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a23cba3fdac8_64.branch e = .yes ∧
    e.record check_a23cba3fdac8_64.branch check_a23cba3fdac8_64.response = .yes :=
  documented_iff check_a23cba3fdac8_64 e
example : tests check_a23cba3fdac8_64 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d716a504b2d9d
原文节选
第四十一条（节选）　违反本条例规定，未经批准擅自从事涉及人身安全和社会公共安全的特殊体育项目经营活动的，由县级以上人民政府体育行政部门责令停止违法经营活动，并处5000元以上20000元以下的罚款；有违法所得的，没收违法所得。
责令事项及前提核对
-/
def check_bd907d978046_41 : Rule :=
  ⟨"违反本条例规定，未经批准擅自从事涉及人身安全和社会公共安全的特殊体育项目经营活动的", "由县级以上人民政府体育行政部门责令停止违法经营活动，并处5000元以上20000元以下的罚款", .rectify⟩
theorem rule_bd907d978046_41 (e : Evidence) :
    inspectCase check_bd907d978046_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bd907d978046_41.situation = .yes ∧ e.responseScope check_bd907d978046_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bd907d978046_41.branch e = .yes ∧
    e.record check_bd907d978046_41.branch check_bd907d978046_41.response = .yes :=
  documented_iff check_bd907d978046_41 e
example : tests check_bd907d978046_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d716a504b2d9d
原文节选
第四十三条（节选）　县级以上人民政府体育行政部门工作人员玩忽职守、滥用职权、徇私舞弊的，由其所在单位或者有关主管部门给予行政处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_bd907d978046_43 : Rule :=
  ⟨"县级以上人民政府体育行政部门工作人员玩忽职守、滥用职权、徇私舞弊的", "由其所在单位或者有关主管部门给予行政处分", .discipline⟩
theorem rule_bd907d978046_43 (e : Evidence) :
    inspectCase check_bd907d978046_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bd907d978046_43.situation = .yes ∧ e.responseScope check_bd907d978046_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bd907d978046_43.branch e = .yes ∧
    e.record check_bd907d978046_43.branch check_bd907d978046_43.response = .yes :=
  documented_iff check_bd907d978046_43 e
example : tests check_bd907d978046_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区促进政务服务便利化条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c74675ff82281
原文节选
第四十七条（节选）　违反本条例规定，行政机关及其工作人员未依法履行政务服务职责的，由有权机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
责令事项及前提核对
-/
def check_cd4ddf46377b_47 : Rule :=
  ⟨"违反本条例规定，行政机关及其工作人员未依法履行政务服务职责的", "由有权机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分", .rectify⟩
theorem rule_cd4ddf46377b_47 (e : Evidence) :
    inspectCase check_cd4ddf46377b_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cd4ddf46377b_47.situation = .yes ∧ e.responseScope check_cd4ddf46377b_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cd4ddf46377b_47.branch e = .yes ∧
    e.record check_cd4ddf46377b_47.branch check_cd4ddf46377b_47.response = .yes :=
  documented_iff check_cd4ddf46377b_47 e
example : tests check_cd4ddf46377b_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区信息化促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7ad411eb62ab
原文节选
第四十三条（节选）　网络运营和使用单位违反本条例规定，信息安全责任不落实，信息安全管理制度不健全，对网上传播的信息未进行严格审查，导致违法、有害信息传播的，由县级以上人民政府信息化主管部门责令改正，消除影响，可处以三千元以上三万元以下罚款；情节严重的，由有关部门依法吊销经营许可证或者停止其使用网络系统；构成犯罪的，依法追究刑事责任。
责令事项及前提核对
-/
def check_1ac8ba9c4060_43 : Rule :=
  ⟨"网络运营和使用单位违反本条例规定，信息安全责任不落实，信息安全管理制度不健全，对网上传播的信息未进行严格审查，导致违法、有害信息传播的", "由县级以上人民政府信息化主管部门责令改正，消除影响，可处以三千元以上三万元以下罚款", .rectify⟩
theorem rule_1ac8ba9c4060_43 (e : Evidence) :
    inspectCase check_1ac8ba9c4060_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1ac8ba9c4060_43.situation = .yes ∧ e.responseScope check_1ac8ba9c4060_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1ac8ba9c4060_43.branch e = .yes ∧
    e.record check_1ac8ba9c4060_43.branch check_1ac8ba9c4060_43.response = .yes :=
  documented_iff check_1ac8ba9c4060_43 e
example : tests check_1ac8ba9c4060_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区信息化促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7ad411eb62ab
原文节选
第四十四条（节选）　县级以上人民政府信息化主管部门和其他有关部门的工作人员在信息化工作中徇私舞弊、滥用职权、玩忽职守的，依法给予行政处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_1ac8ba9c4060_44 : Rule :=
  ⟨"县级以上人民政府信息化主管部门和其他有关部门的工作人员在信息化工作中徇私舞弊、滥用职权、玩忽职守的", "依法给予行政处分", .discipline⟩
theorem rule_1ac8ba9c4060_44 (e : Evidence) :
    inspectCase check_1ac8ba9c4060_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1ac8ba9c4060_44.situation = .yes ∧ e.responseScope check_1ac8ba9c4060_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1ac8ba9c4060_44.branch e = .yes ∧
    e.record check_1ac8ba9c4060_44.branch check_1ac8ba9c4060_44.response = .yes :=
  documented_iff check_1ac8ba9c4060_44 e
example : tests check_1ac8ba9c4060_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区信访条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018353e482af1251
原文节选
第十五条（节选）　有关机关、单位违反法律法规或者其他规定作出决策，侵害公民、法人或者其他组织合法权益，导致信访事项发生，造成严重后果的，对直接负责的主管人员和其他直接责任人员依法依规给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_8e0f9d24a332_15 : Rule :=
  ⟨"有关机关、单位违反法律法规或者其他规定作出决策，侵害公民、法人或者其他组织合法权益，导致信访事项发生，造成严重后果的", "对直接负责的主管人员和其他直接责任人员依法依规给予处分", .discipline⟩
theorem rule_8e0f9d24a332_15 (e : Evidence) :
    inspectCase check_8e0f9d24a332_15 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8e0f9d24a332_15.situation = .yes ∧ e.responseScope check_8e0f9d24a332_15.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8e0f9d24a332_15.branch e = .yes ∧
    e.record check_8e0f9d24a332_15.branch check_8e0f9d24a332_15.response = .yes :=
  documented_iff check_8e0f9d24a332_15 e
example : tests check_8e0f9d24a332_15 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区信访条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018353e482af1251
原文节选
第十七条（节选）　有关机关、单位违反本条例第十一条规定的，由其主管机关责令改正；造成严重后果的，对直接负责的主管人员和其他直接责任人员依法依规给予处分；构成犯罪的，依法追究刑事责任。
责令事项及前提核对
-/
def check_8e0f9d24a332_17 : Rule :=
  ⟨"有关机关、单位违反本条例第十一条规定的", "由其主管机关责令改正", .rectify⟩
theorem rule_8e0f9d24a332_17 (e : Evidence) :
    inspectCase check_8e0f9d24a332_17 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8e0f9d24a332_17.situation = .yes ∧ e.responseScope check_8e0f9d24a332_17.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8e0f9d24a332_17.branch e = .yes ∧
    e.record check_8e0f9d24a332_17.branch check_8e0f9d24a332_17.response = .yes :=
  documented_iff check_8e0f9d24a332_17 e
example : tests check_8e0f9d24a332_17 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39d7d516d9
原文节选
第二十八条（节选）　违反本条例第十五条第一项、第三项规定的，由县级以上农业机械化主管部门责令改正，可以处50元以上200元以下罚款；违反第二项规定的，暂扣6个月驾驶证，并处1000元以上2000元以下罚款。
责令事项及前提核对
-/
def check_b1ab13f06661_28 : Rule :=
  ⟨"违反本条例第十五条第一项、第三项规定的", "由县级以上农业机械化主管部门责令改正，可以处50元以上200元以下罚款", .rectify⟩
theorem rule_b1ab13f06661_28 (e : Evidence) :
    inspectCase check_b1ab13f06661_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b1ab13f06661_28.situation = .yes ∧ e.responseScope check_b1ab13f06661_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b1ab13f06661_28.branch e = .yes ∧
    e.record check_b1ab13f06661_28.branch check_b1ab13f06661_28.response = .yes :=
  documented_iff check_b1ab13f06661_28 e
example : tests check_b1ab13f06661_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b4a1cdb870be
原文节选
第四十五条（节选）　县（市、区）人民政府、乡（镇）人民政府以及交通运输等部门的工作人员在农村公路工作中玩忽职守、徇私舞弊、滥用职权的，依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_2cee74f49287_45 : Rule :=
  ⟨"县（市、区）人民政府、乡（镇）人民政府以及交通运输等部门的工作人员在农村公路工作中玩忽职守、徇私舞弊、滥用职权的", "依法给予处分", .discipline⟩
theorem rule_2cee74f49287_45 (e : Evidence) :
    inspectCase check_2cee74f49287_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2cee74f49287_45.situation = .yes ∧ e.responseScope check_2cee74f49287_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2cee74f49287_45.branch e = .yes ∧
    e.record check_2cee74f49287_45.branch check_2cee74f49287_45.response = .yes :=
  documented_iff check_2cee74f49287_45 e
example : tests check_2cee74f49287_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b4a1cdb870be
原文节选
第四十六条（节选）　违反本条例第三十一条第一款规定，擅自进行涉及村道有关施工活动，对农村公路及其附属设施造成破坏、损坏的，按照本条例第三十四条规定予以处理。
处理依据转引核对
-/
def check_2cee74f49287_46 : Rule :=
  ⟨"违反本条例第三十一条第一款规定，擅自进行涉及村道有关施工活动，对农村公路及其附属设施造成破坏、损坏的", "按照本条例第三十四条规定予以处理", .refer⟩
theorem rule_2cee74f49287_46 (e : Evidence) :
    inspectCase check_2cee74f49287_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2cee74f49287_46.situation = .yes ∧ e.responseScope check_2cee74f49287_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2cee74f49287_46.branch e = .yes ∧
    e.record check_2cee74f49287_46.branch check_2cee74f49287_46.response = .yes :=
  documented_iff check_2cee74f49287_46 e
example : tests check_2cee74f49287_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b4a1cdb870be
原文节选
第四十八条（节选）　违反本条例第三十五条第一款规定的，由县（市、区）人民政府交通运输主管部门责令停止违法行为，可以处三万元以下罚款。
责令事项及前提核对
-/
def check_2cee74f49287_48 : Rule :=
  ⟨"违反本条例第三十五条第一款规定的", "由县（市、区）人民政府交通运输主管部门责令停止违法行为，可以处三万元以下罚款", .rectify⟩
theorem rule_2cee74f49287_48 (e : Evidence) :
    inspectCase check_2cee74f49287_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2cee74f49287_48.situation = .yes ∧ e.responseScope check_2cee74f49287_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2cee74f49287_48.branch e = .yes ∧
    e.record check_2cee74f49287_48.branch check_2cee74f49287_48.response = .yes :=
  documented_iff check_2cee74f49287_48 e
example : tests check_2cee74f49287_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区农村集体经济组织资产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333246141eb
原文节选
第二十三条（节选）　（三）侵占、哄抢、私分、挪用、挥霍浪费农村集体经济组织资产的，责令退回，赔偿损失，没收非法所得，并对有关责任者处以违法金额20%以下罚款；构成犯罪的，由司法机关依法追究刑事责任。
责令事项及前提核对
-/
def check_381786643e01_23 : Rule :=
  ⟨"（三）侵占、哄抢、私分、挪用、挥霍浪费农村集体经济组织资产的", "责令退回，赔偿损失，没收非法所得，并对有关责任者处以违法金额20%以下罚款", .rectify⟩
theorem rule_381786643e01_23 (e : Evidence) :
    inspectCase check_381786643e01_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_381786643e01_23.situation = .yes ∧ e.responseScope check_381786643e01_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_381786643e01_23.branch e = .yes ∧
    e.record check_381786643e01_23.branch check_381786643e01_23.response = .yes :=
  documented_iff check_381786643e01_23 e
example : tests check_381786643e01_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区农田地膜管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd14d546b3036
原文节选
第二十条（节选）　农业农村主管部门和其他负有监督管理职责部门的工作人员，在农田地膜管理工作中滥用职权、玩忽职守、徇私舞弊的，依法给予处分；给当事人造成损害的，依法给予赔偿；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_dc94de050e7d_20 : Rule :=
  ⟨"农业农村主管部门和其他负有监督管理职责部门的工作人员，在农田地膜管理工作中滥用职权、玩忽职守、徇私舞弊的", "依法给予处分", .discipline⟩
theorem rule_dc94de050e7d_20 (e : Evidence) :
    inspectCase check_dc94de050e7d_20 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_dc94de050e7d_20.situation = .yes ∧ e.responseScope check_dc94de050e7d_20.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_dc94de050e7d_20.branch e = .yes ∧
    e.record check_dc94de050e7d_20.branch check_dc94de050e7d_20.response = .yes :=
  documented_iff check_dc94de050e7d_20 e
example : tests check_dc94de050e7d_20 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区农田地膜管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd14d546b3036
原文节选
第二十一条（节选）　农田地膜使用者违反本条例规定使用低于强制性国家标准的农田地膜的，由县级以上人民政府农业农村主管部门责令限期改正。
责令事项及前提核对
-/
def check_dc94de050e7d_21 : Rule :=
  ⟨"农田地膜使用者违反本条例规定使用低于强制性国家标准的农田地膜的", "由县级以上人民政府农业农村主管部门责令限期改正", .rectify⟩
theorem rule_dc94de050e7d_21 (e : Evidence) :
    inspectCase check_dc94de050e7d_21 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_dc94de050e7d_21.situation = .yes ∧ e.responseScope check_dc94de050e7d_21.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_dc94de050e7d_21.branch e = .yes ∧
    e.record check_dc94de050e7d_21.branch check_dc94de050e7d_21.response = .yes :=
  documented_iff check_dc94de050e7d_21 e
example : tests check_dc94de050e7d_21 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区农田地膜管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd14d546b3036
原文节选
第二十二条（节选）　违反本条例规定，农田地膜生产者、销售者未建立出厂销售记录、销售台账，农业生产企业、农民专业合作社等使用者未建立农田地膜使用记录，回收再利用企业和回收网点未建立废旧农田地膜回收台账的，由县级以上人民政府农业农村主管部门责令限期改正。
责令事项及前提核对
-/
def check_dc94de050e7d_22 : Rule :=
  ⟨"违反本条例规定，农田地膜生产者、销售者未建立出厂销售记录、销售台账，农业生产企业、农民专业合作社等使用者未建立农田地膜使用记录，回收再利用企业和回收网点未建立废旧农田地膜回收台账的", "由县级以上人民政府农业农村主管部门责令限期改正", .rectify⟩
theorem rule_dc94de050e7d_22 (e : Evidence) :
    inspectCase check_dc94de050e7d_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_dc94de050e7d_22.situation = .yes ∧ e.responseScope check_dc94de050e7d_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_dc94de050e7d_22.branch e = .yes ∧
    e.record check_dc94de050e7d_22.branch check_dc94de050e7d_22.response = .yes :=
  documented_iff check_dc94de050e7d_22 e
example : tests check_dc94de050e7d_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区农田地膜管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd14d546b3036
原文节选
第二十三条（节选）　违反本条例规定，农田地膜使用者、回收再利用企业随意弃置、掩埋或者焚烧废旧农田地膜的，由县级以上人民政府农业农村主管部门责令改正，处一万元以上十万元以下的罚款；农田地膜使用者为个人的，随意弃置、掩埋农田地膜的，可以处二百元以上二千元以下的罚款，焚烧废旧农田地膜的，可以处五百元以上二千元以下的罚款。
责令事项及前提核对
-/
def check_dc94de050e7d_23 : Rule :=
  ⟨"违反本条例规定，农田地膜使用者、回收再利用企业随意弃置、掩埋或者焚烧废旧农田地膜的", "由县级以上人民政府农业农村主管部门责令改正，处一万元以上十万元以下的罚款", .rectify⟩
theorem rule_dc94de050e7d_23 (e : Evidence) :
    inspectCase check_dc94de050e7d_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_dc94de050e7d_23.situation = .yes ∧ e.responseScope check_dc94de050e7d_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_dc94de050e7d_23.branch e = .yes ∧
    e.record check_dc94de050e7d_23.branch check_dc94de050e7d_23.response = .yes :=
  documented_iff check_dc94de050e7d_23 e
example : tests check_dc94de050e7d_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区农田水利条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019637e81e0d139e
原文节选
第二十七条（节选）　各级人民政府和负有农田水利管理职责的部门在农田水利管理工作中，滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_9c89897a85b7_27 : Rule :=
  ⟨"各级人民政府和负有农田水利管理职责的部门在农田水利管理工作中，滥用职权、玩忽职守、徇私舞弊的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_9c89897a85b7_27 (e : Evidence) :
    inspectCase check_9c89897a85b7_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9c89897a85b7_27.situation = .yes ∧ e.responseScope check_9c89897a85b7_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9c89897a85b7_27.branch e = .yes ∧
    e.record check_9c89897a85b7_27.branch check_9c89897a85b7_27.response = .yes :=
  documented_iff check_9c89897a85b7_27 e
example : tests check_9c89897a85b7_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区南疆地区普及高中阶段教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d8045d2ea633d
原文节选
第二十九条（节选）　违反本条例第十八条规定的，由乡（镇）人民政府或者县（市）人民政府教育行政部门进行批评教育，责令限期改正。
责令事项及前提核对
-/
def check_b0c8c12349de_29 : Rule :=
  ⟨"违反本条例第十八条规定的", "由乡（镇）人民政府或者县（市）人民政府教育行政部门进行批评教育，责令限期改正", .rectify⟩
theorem rule_b0c8c12349de_29 (e : Evidence) :
    inspectCase check_b0c8c12349de_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b0c8c12349de_29.situation = .yes ∧ e.responseScope check_b0c8c12349de_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b0c8c12349de_29.branch e = .yes ∧
    e.record check_b0c8c12349de_29.branch check_b0c8c12349de_29.response = .yes :=
  documented_iff check_b0c8c12349de_29 e
example : tests check_b0c8c12349de_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区南疆地区普及高中阶段教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d8045d2ea633d
原文节选
第三十条（节选）　违反本条例第二十四条规定的，由县级以上人民政府教育行政部门责令限期改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予行政处分。
责令事项及前提核对
-/
def check_b0c8c12349de_30 : Rule :=
  ⟨"违反本条例第二十四条规定的", "由县级以上人民政府教育行政部门责令限期改正", .rectify⟩
theorem rule_b0c8c12349de_30 (e : Evidence) :
    inspectCase check_b0c8c12349de_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b0c8c12349de_30.situation = .yes ∧ e.responseScope check_b0c8c12349de_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b0c8c12349de_30.branch e = .yes ∧
    e.record check_b0c8c12349de_30.branch check_b0c8c12349de_30.response = .yes :=
  documented_iff check_b0c8c12349de_30 e
example : tests check_b0c8c12349de_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区历史文化名城街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39f32f3300
原文节选
第二十七条（节选）　违反本条例规定，城市、县人民政府不履行组织编制历史文化名城或者街区保护规划职责，未将批准的保护规划予以公布，不执行保护规划，擅自调整保护规划，或者建设方案未经论证擅自进行新区建设和城市更新的，由其上一级人民政府责令限期改正，对直接负责的主管人员和其他责任人员依法给予处分。
责令事项及前提核对
-/
def check_db524b3a98be_27 : Rule :=
  ⟨"违反本条例规定，城市、县人民政府不履行组织编制历史文化名城或者街区保护规划职责，未将批准的保护规划予以公布，不执行保护规划，擅自调整保护规划，或者建设方案未经论证擅自进行新区建设和城市更新的", "由其上一级人民政府责令限期改正，对直接负责的主管人员和其他责任人员依法给予处分", .rectify⟩
theorem rule_db524b3a98be_27 (e : Evidence) :
    inspectCase check_db524b3a98be_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_db524b3a98be_27.situation = .yes ∧ e.responseScope check_db524b3a98be_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_db524b3a98be_27.branch e = .yes ∧
    e.record check_db524b3a98be_27.branch check_db524b3a98be_27.response = .yes :=
  documented_iff check_db524b3a98be_27 e
example : tests check_db524b3a98be_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区去极端化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c59fd61e3171
原文节选
第五十条（节选）　去极端化工作领导小组、部门、单位及其工作人员在去极端化工作中未履行职责的，由其所在单位或者上级主管部门给予批评教育，责令改正；情节严重的，对单位主要负责人、直接负责的主管人员和直接责任人员依法给予行政处分。
责令事项及前提核对
-/
def check_5d58f533b518_50 : Rule :=
  ⟨"去极端化工作领导小组、部门、单位及其工作人员在去极端化工作中未履行职责的", "由其所在单位或者上级主管部门给予批评教育，责令改正", .rectify⟩
theorem rule_5d58f533b518_50 (e : Evidence) :
    inspectCase check_5d58f533b518_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5d58f533b518_50.situation = .yes ∧ e.responseScope check_5d58f533b518_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5d58f533b518_50.branch e = .yes ∧
    e.record check_5d58f533b518_50.branch check_5d58f533b518_50.response = .yes :=
  documented_iff check_5d58f533b518_50 e
example : tests check_5d58f533b518_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281476ed550e
原文节选
第四十二条（节选）　违反本条例规定，超越法定权限和程序编制发展规划，擅自调整、修订发展规划的，由发展规划批准机关责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予行政处分。
责令事项及前提核对
-/
def check_5d7268523e8a_42 : Rule :=
  ⟨"违反本条例规定，超越法定权限和程序编制发展规划，擅自调整、修订发展规划的", "由发展规划批准机关责令改正", .rectify⟩
theorem rule_5d7268523e8a_42 (e : Evidence) :
    inspectCase check_5d7268523e8a_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5d7268523e8a_42.situation = .yes ∧ e.responseScope check_5d7268523e8a_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5d7268523e8a_42.branch e = .yes ∧
    e.record check_5d7268523e8a_42.branch check_5d7268523e8a_42.response = .yes :=
  documented_iff check_5d7268523e8a_42 e
example : tests check_5d7268523e8a_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区口岸经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978220370302fe
原文节选
第四十一条（节选）　负有口岸管理职责的行政机关在促进口岸经济发展工作中滥用职权、玩忽职守、徇私舞弊的，由有关部门对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_a60e4d438bfa_41 : Rule :=
  ⟨"负有口岸管理职责的行政机关在促进口岸经济发展工作中滥用职权、玩忽职守、徇私舞弊的", "由有关部门对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_a60e4d438bfa_41 (e : Evidence) :
    inspectCase check_a60e4d438bfa_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a60e4d438bfa_41.situation = .yes ∧ e.responseScope check_a60e4d438bfa_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a60e4d438bfa_41.branch e = .yes ∧
    e.record check_a60e4d438bfa_41.branch check_a60e4d438bfa_41.response = .yes :=
  documented_iff check_a60e4d438bfa_41 e
example : tests check_a60e4d438bfa_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a696797c6dc5
原文节选
第六十五条（节选）　违反本条例规定，构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_4a59f2d6ac94_65 : Rule :=
  ⟨"违反本条例规定，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_4a59f2d6ac94_65 (e : Evidence) :
    inspectCase check_4a59f2d6ac94_65 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4a59f2d6ac94_65.situation = .yes ∧ e.responseScope check_4a59f2d6ac94_65.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4a59f2d6ac94_65.branch e = .yes ∧
    e.record check_4a59f2d6ac94_65.branch check_4a59f2d6ac94_65.response = .yes :=
  documented_iff check_4a59f2d6ac94_65 e
example : tests check_4a59f2d6ac94_65 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b21a7d351320
原文节选
第三十二条（节选）　规范性文件未按时报送备案经函告后仍未报送，或者因报送备案的材料不全要求重新报送备案仍未报送的，由备案审查工作机构责令限期报送。
责令事项及前提核对
-/
def check_b10fe4d451d5_32 : Rule :=
  ⟨"规范性文件未按时报送备案经函告后仍未报送，或者因报送备案的材料不全要求重新报送备案仍未报送的", "由备案审查工作机构责令限期报送", .rectify⟩
theorem rule_b10fe4d451d5_32 (e : Evidence) :
    inspectCase check_b10fe4d451d5_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b10fe4d451d5_32.situation = .yes ∧ e.responseScope check_b10fe4d451d5_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b10fe4d451d5_32.branch e = .yes ∧
    e.record check_b10fe4d451d5_32.branch check_b10fe4d451d5_32.response = .yes :=
  documented_iff check_b10fe4d451d5_32 e
example : tests check_b10fe4d451d5_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d70d5617161c0
原文节选
第二十条（节选）　因经营者的原因造成消费者或者他人损失的，市场开办者应督促经营者赔偿消费者或者他人的损失。
赔偿和致损归属核对
-/
def check_d1a373923578_20 : Rule :=
  ⟨"因经营者的原因造成消费者或者他人损失的", "市场开办者应督促经营者赔偿消费者或者他人的损失", .compensate⟩
theorem rule_d1a373923578_20 (e : Evidence) :
    inspectCase check_d1a373923578_20 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d1a373923578_20.situation = .yes ∧ e.responseScope check_d1a373923578_20.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d1a373923578_20.branch e = .yes ∧
    e.record check_d1a373923578_20.branch check_d1a373923578_20.response = .yes :=
  documented_iff check_d1a373923578_20 e
example : tests check_d1a373923578_20 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《新疆维吾尔自治区喀什古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a62b1ab67c1
原文节选
第二十八条（节选）　负有喀什古城保护管理职责的单位的工作人员滥用职权、玩忽职守、徇私舞弊的，依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_57cd084872b5_28 : Rule :=
  ⟨"负有喀什古城保护管理职责的单位的工作人员滥用职权、玩忽职守、徇私舞弊的", "依法给予处分", .discipline⟩
theorem rule_57cd084872b5_28 (e : Evidence) :
    inspectCase check_57cd084872b5_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_57cd084872b5_28.situation = .yes ∧ e.responseScope check_57cd084872b5_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_57cd084872b5_28.branch e = .yes ∧
    e.record check_57cd084872b5_28.branch check_57cd084872b5_28.response = .yes :=
  documented_iff check_57cd084872b5_28 e
example : tests check_57cd084872b5_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区国家建设项目审计监督条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20175115d2d9a2e4c
原文节选
第十七条（节选）　违反本条例第六条第二款规定，拒绝或者拖延提供与审计事项有关资料的，由审计机关依照《中华人民共和国审计法》、《中华人民共和国审计法实施条例》的有关规定处罚。
处罚条件及认定核对
-/
def check_4d7b8990ed61_17 : Rule :=
  ⟨"违反本条例第六条第二款规定，拒绝或者拖延提供与审计事项有关资料的", "由审计机关依照《中华人民共和国审计法》、《中华人民共和国审计法实施条例》的有关规定处罚", .impose⟩
theorem rule_4d7b8990ed61_17 (e : Evidence) :
    inspectCase check_4d7b8990ed61_17 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4d7b8990ed61_17.situation = .yes ∧ e.responseScope check_4d7b8990ed61_17.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4d7b8990ed61_17.branch e = .yes ∧
    e.record check_4d7b8990ed61_17.branch check_4d7b8990ed61_17.response = .yes :=
  documented_iff check_4d7b8990ed61_17 e
example : tests check_4d7b8990ed61_17 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区地下水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39e18632d3
原文节选
第三十二条（节选）　负有地下水管理职责的行政机关在地下水管理工作中玩忽职守、滥用职权、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_3eeed51b503f_32 : Rule :=
  ⟨"负有地下水管理职责的行政机关在地下水管理工作中玩忽职守、滥用职权、徇私舞弊的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_3eeed51b503f_32 (e : Evidence) :
    inspectCase check_3eeed51b503f_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3eeed51b503f_32.situation = .yes ∧ e.responseScope check_3eeed51b503f_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3eeed51b503f_32.branch e = .yes ∧
    e.record check_3eeed51b503f_32.branch check_3eeed51b503f_32.response = .yes :=
  documented_iff check_3eeed51b503f_32 e
example : tests check_3eeed51b503f_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区地下水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39e18632d3
原文节选
第三十三条（节选）　违反本条例规定，擅自更新井、将勘探井变为取水井使用或者擅自凿井的，由县级以上人民政府水行政主管部门责令改正，并处五千元以上二万元以下罚款。
责令事项及前提核对
-/
def check_3eeed51b503f_33 : Rule :=
  ⟨"违反本条例规定，擅自更新井、将勘探井变为取水井使用或者擅自凿井的", "由县级以上人民政府水行政主管部门责令改正，并处五千元以上二万元以下罚款", .rectify⟩
theorem rule_3eeed51b503f_33 (e : Evidence) :
    inspectCase check_3eeed51b503f_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3eeed51b503f_33.situation = .yes ∧ e.responseScope check_3eeed51b503f_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3eeed51b503f_33.branch e = .yes ∧
    e.record check_3eeed51b503f_33.branch check_3eeed51b503f_33.response = .yes :=
  documented_iff check_3eeed51b503f_33 e
example : tests check_3eeed51b503f_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd143d1991ee9
原文节选
第二十九条（节选）　违反本条例规定，应当给予处罚的其他行为，依照有关法律、法规执行。
处罚条件及认定核对
-/
def check_5338eb723ebe_29 : Rule :=
  ⟨"违反本条例规定", "应当给予处罚的其他行为，依照有关法律、法规执行", .impose⟩
theorem rule_5338eb723ebe_29 (e : Evidence) :
    inspectCase check_5338eb723ebe_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5338eb723ebe_29.situation = .yes ∧ e.responseScope check_5338eb723ebe_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5338eb723ebe_29.branch e = .yes ∧
    e.record check_5338eb723ebe_29.branch check_5338eb723ebe_29.response = .yes :=
  documented_iff check_5338eb723ebe_29 e
example : tests check_5338eb723ebe_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd143d1991ee9
原文节选
第三十条（节选）　履行地质环境保护职责的部门及其工作人员违反本条例规定，滥用职权、玩忽职守、徇私舞弊，尚不构成犯罪的，由其主管部门或者监察机关依照法定权限和程序责令改正，给予处分；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
责令事项及前提核对
-/
def check_5338eb723ebe_30 : Rule :=
  ⟨"履行地质环境保护职责的部门及其工作人员违反本条例规定，滥用职权、玩忽职守、徇私舞弊，尚不构成犯罪的", "由其主管部门或者监察机关依照法定权限和程序责令改正，给予处分", .rectify⟩
theorem rule_5338eb723ebe_30 (e : Evidence) :
    inspectCase check_5338eb723ebe_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5338eb723ebe_30.situation = .yes ∧ e.responseScope check_5338eb723ebe_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5338eb723ebe_30.branch e = .yes ∧
    e.record check_5338eb723ebe_30.branch check_5338eb723ebe_30.response = .yes :=
  documented_iff check_5338eb723ebe_30 e
example : tests check_5338eb723ebe_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区坎儿井保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a158de86b165f3
原文节选
第三十三条（节选）　各级人民政府和有关部门及其工作人员在坎儿井保护、传承和利用工作中玩忽职守、滥用职权、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_b4af8d981ad3_33 : Rule :=
  ⟨"各级人民政府和有关部门及其工作人员在坎儿井保护、传承和利用工作中玩忽职守、滥用职权、徇私舞弊的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_b4af8d981ad3_33 (e : Evidence) :
    inspectCase check_b4af8d981ad3_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b4af8d981ad3_33.situation = .yes ∧ e.responseScope check_b4af8d981ad3_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b4af8d981ad3_33.branch e = .yes ∧
    e.record check_b4af8d981ad3_33.branch check_b4af8d981ad3_33.response = .yes :=
  documented_iff check_b4af8d981ad3_33 e
example : tests check_b4af8d981ad3_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区城市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f287d15d911a6
原文节选
第六十条（节选）　违反本条例规定，因登记机构过错造成登记错误，或者无故拖延登记、拒绝房屋权利人及利害关系人正当查询登记请求的，由其所在单位或者有关主管部门对负有责任的主管领导和直接责任人员，给予行政处分；对房屋权利人或者其他人造成损害的，依法承担赔偿责任。
处分对象及认定核对
-/
def check_9305dbd0e8f0_60 : Rule :=
  ⟨"违反本条例规定，因登记机构过错造成登记错误，或者无故拖延登记、拒绝房屋权利人及利害关系人正当查询登记请求的", "由其所在单位或者有关主管部门对负有责任的主管领导和直接责任人员，给予行政处分", .discipline⟩
theorem rule_9305dbd0e8f0_60 (e : Evidence) :
    inspectCase check_9305dbd0e8f0_60 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9305dbd0e8f0_60.situation = .yes ∧ e.responseScope check_9305dbd0e8f0_60.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9305dbd0e8f0_60.branch e = .yes ∧
    e.record check_9305dbd0e8f0_60.branch check_9305dbd0e8f0_60.response = .yes :=
  documented_iff check_9305dbd0e8f0_60 e
example : tests check_9305dbd0e8f0_60 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区城市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f287d15d911a6
原文节选
第六十四条（节选）　建造人未在规定的期限内申请办理初始登记或者不协助预购人同时办理转移登记，有关行政主管部门又为其办理新建项目的审批手续或者批准房屋预售许可的，由本级人民政府或者上级监察机关对直接负责的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_9305dbd0e8f0_64 : Rule :=
  ⟨"建造人未在规定的期限内申请办理初始登记或者不协助预购人同时办理转移登记，有关行政主管部门又为其办理新建项目的审批手续或者批准房屋预售许可的", "由本级人民政府或者上级监察机关对直接负责的主管人员和其他直接责任人员依法给予行政处分", .discipline⟩
theorem rule_9305dbd0e8f0_64 (e : Evidence) :
    inspectCase check_9305dbd0e8f0_64 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9305dbd0e8f0_64.situation = .yes ∧ e.responseScope check_9305dbd0e8f0_64.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9305dbd0e8f0_64.branch e = .yes ∧
    e.record check_9305dbd0e8f0_64.branch check_9305dbd0e8f0_64.response = .yes :=
  documented_iff check_9305dbd0e8f0_64 e
example : tests check_9305dbd0e8f0_64 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd13503812f4d
原文节选
第三十七条（节选）　违反本条例规定，供热单位未取得供热经营许可证擅自从事供热经营活动的，由县级以上人民政府供热主管部门责令停止违法行为，没收违法所得，并处十万元以上二十万元以下罚款；情节严重的，并处二十万元以上五十万元以下罚款。
责令事项及前提核对
-/
def check_ce80f8961a30_37 : Rule :=
  ⟨"违反本条例规定，供热单位未取得供热经营许可证擅自从事供热经营活动的", "由县级以上人民政府供热主管部门责令停止违法行为，没收违法所得，并处十万元以上二十万元以下罚款", .rectify⟩
theorem rule_ce80f8961a30_37 (e : Evidence) :
    inspectCase check_ce80f8961a30_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ce80f8961a30_37.situation = .yes ∧ e.responseScope check_ce80f8961a30_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ce80f8961a30_37.branch e = .yes ∧
    e.record check_ce80f8961a30_37.branch check_ce80f8961a30_37.response = .yes :=
  documented_iff check_ce80f8961a30_37 e
example : tests check_ce80f8961a30_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd13503812f4d
原文节选
第三十八条（节选）　违反本条例规定，建设单位未在设计、施工及竣工验收阶段及时征求供热单位意见建议，致使供热设施出现未完工、质量故障等问题影响正常供热的，由县级以上人民政府供热主管部门责令限期改正，处十万元以上二十万元以下罚款；逾期不改正的，处二十万元以上五十万元以下罚款。
责令事项及前提核对
-/
def check_ce80f8961a30_38 : Rule :=
  ⟨"违反本条例规定，建设单位未在设计、施工及竣工验收阶段及时征求供热单位意见建议，致使供热设施出现未完工、质量故障等问题影响正常供热的", "由县级以上人民政府供热主管部门责令限期改正，处十万元以上二十万元以下罚款", .rectify⟩
theorem rule_ce80f8961a30_38 (e : Evidence) :
    inspectCase check_ce80f8961a30_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ce80f8961a30_38.situation = .yes ∧ e.responseScope check_ce80f8961a30_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ce80f8961a30_38.branch e = .yes ∧
    e.record check_ce80f8961a30_38.branch check_ce80f8961a30_38.response = .yes :=
  documented_iff check_ce80f8961a30_38 e
example : tests check_ce80f8961a30_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd13503812f4d
原文节选
第三十九条（节选）　违反本条例规定，建设单位在保修期内不履行或者拖延履行保修责任的，由县级以上人民政府供热主管部门责令限期改正；逾期不改正的，处十万元以上二十万元以下罚款。
责令事项及前提核对
-/
def check_ce80f8961a30_39 : Rule :=
  ⟨"违反本条例规定，建设单位在保修期内不履行或者拖延履行保修责任的", "由县级以上人民政府供热主管部门责令限期改正", .rectify⟩
theorem rule_ce80f8961a30_39 (e : Evidence) :
    inspectCase check_ce80f8961a30_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ce80f8961a30_39.situation = .yes ∧ e.responseScope check_ce80f8961a30_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ce80f8961a30_39.branch e = .yes ∧
    e.record check_ce80f8961a30_39.branch check_ce80f8961a30_39.response = .yes :=
  documented_iff check_ce80f8961a30_39 e
example : tests check_ce80f8961a30_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd13503812f4d
原文节选
第四十条（节选）　违反本条例规定，热源单位擅自中断热力供应的，由县级以上人民政府供热主管部门责令限期改正，处十万元以上二十万元以下罚款；逾期不改正的，处二十万元以上五十万元以下罚款。
责令事项及前提核对
-/
def check_ce80f8961a30_40 : Rule :=
  ⟨"违反本条例规定，热源单位擅自中断热力供应的", "由县级以上人民政府供热主管部门责令限期改正，处十万元以上二十万元以下罚款", .rectify⟩
theorem rule_ce80f8961a30_40 (e : Evidence) :
    inspectCase check_ce80f8961a30_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ce80f8961a30_40.situation = .yes ∧ e.responseScope check_ce80f8961a30_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ce80f8961a30_40.branch e = .yes ∧
    e.record check_ce80f8961a30_40.branch check_ce80f8961a30_40.response = .yes :=
  documented_iff check_ce80f8961a30_40 e
example : tests check_ce80f8961a30_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd13503812f4d
原文节选
第四十一条（节选）　违反本条例规定，热源单位在供热期内供热设施发生故障，未及时组织抢修，造成严重后果的，由县级以上人民政府供热主管部门责令限期改正，处五万元以上十万元以下罚款。
责令事项及前提核对
-/
def check_ce80f8961a30_41 : Rule :=
  ⟨"违反本条例规定，热源单位在供热期内供热设施发生故障，未及时组织抢修，造成严重后果的", "由县级以上人民政府供热主管部门责令限期改正，处五万元以上十万元以下罚款", .rectify⟩
theorem rule_ce80f8961a30_41 (e : Evidence) :
    inspectCase check_ce80f8961a30_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ce80f8961a30_41.situation = .yes ∧ e.responseScope check_ce80f8961a30_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ce80f8961a30_41.branch e = .yes ∧
    e.record check_ce80f8961a30_41.branch check_ce80f8961a30_41.response = .yes :=
  documented_iff check_ce80f8961a30_41 e
example : tests check_ce80f8961a30_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd13503812f4d
原文节选
第四十二条（节选）　违反本条例规定，供热单位擅自停业、歇业的，由县级以上人民政府供热主管部门责令限期改正，处十万元以上二十万元以下罚款；逾期不改正的，处二十万元以上五十万元以下罚款；严重影响社会公共利益和安全的，吊销供热经营许可证。
责令事项及前提核对
-/
def check_ce80f8961a30_42 : Rule :=
  ⟨"违反本条例规定，供热单位擅自停业、歇业的", "由县级以上人民政府供热主管部门责令限期改正，处十万元以上二十万元以下罚款", .rectify⟩
theorem rule_ce80f8961a30_42 (e : Evidence) :
    inspectCase check_ce80f8961a30_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ce80f8961a30_42.situation = .yes ∧ e.responseScope check_ce80f8961a30_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ce80f8961a30_42.branch e = .yes ∧
    e.record check_ce80f8961a30_42.branch check_ce80f8961a30_42.response = .yes :=
  documented_iff check_ce80f8961a30_42 e
example : tests check_ce80f8961a30_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd13503812f4d
原文节选
第四十四条（节选）　热用户有妨碍供热设施正常运行行为的，由县级以上人民政府供热主管部门责令限期改正；逾期不改正的，对个人处二百元以上一千元以下罚款，对单位处一万元以上五万元以下罚款。
责令事项及前提核对
-/
def check_ce80f8961a30_44 : Rule :=
  ⟨"热用户有妨碍供热设施正常运行行为的", "由县级以上人民政府供热主管部门责令限期改正", .rectify⟩
theorem rule_ce80f8961a30_44 (e : Evidence) :
    inspectCase check_ce80f8961a30_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ce80f8961a30_44.situation = .yes ∧ e.responseScope check_ce80f8961a30_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ce80f8961a30_44.branch e = .yes ∧
    e.record check_ce80f8961a30_44.branch check_ce80f8961a30_44.response = .yes :=
  documented_iff check_ce80f8961a30_44 e
example : tests check_ce80f8961a30_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd13503812f4d
原文节选
第四十五条（节选）　负有城镇供热用热监督管理职责的有关部门及其工作人员在工作中玩忽职守、徇私舞弊、滥用职权的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象及认定核对
-/
def check_ce80f8961a30_45 : Rule :=
  ⟨"负有城镇供热用热监督管理职责的有关部门及其工作人员在工作中玩忽职守、徇私舞弊、滥用职权的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_ce80f8961a30_45 (e : Evidence) :
    inspectCase check_ce80f8961a30_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ce80f8961a30_45.situation = .yes ∧ e.responseScope check_ce80f8961a30_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ce80f8961a30_45.branch e = .yes ∧
    e.record check_ce80f8961a30_45.branch check_ce80f8961a30_45.response = .yes :=
  documented_iff check_ce80f8961a30_45 e
example : tests check_ce80f8961a30_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区城镇生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd14db1a8303e
原文节选
第四十四条（节选）　各级人民政府和负有生活垃圾管理职责的部门在生活垃圾管理工作中，滥用职权、玩忽职守、徇私舞弊的，由有关部门对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_75d4392dc205_44 : Rule :=
  ⟨"各级人民政府和负有生活垃圾管理职责的部门在生活垃圾管理工作中，滥用职权、玩忽职守、徇私舞弊的", "由有关部门对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_75d4392dc205_44 (e : Evidence) :
    inspectCase check_75d4392dc205_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_75d4392dc205_44.situation = .yes ∧ e.responseScope check_75d4392dc205_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_75d4392dc205_44.branch e = .yes ∧
    e.record check_75d4392dc205_44.branch check_75d4392dc205_44.response = .yes :=
  documented_iff check_75d4392dc205_44 e
example : tests check_75d4392dc205_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区塔里木河流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39dead2b76
原文节选
第四十四条（节选）　违反本条例规定，采用截断水道、引流扬水和筑坝蓄水等方式人工育苇的，由县级以上人民政府水行政主管部门或者流域管理机构依据职权，责令限期改正，处一万元以上五万元以下的罚款。
责令事项及前提核对
-/
def check_8786994bacf9_44 : Rule :=
  ⟨"违反本条例规定，采用截断水道、引流扬水和筑坝蓄水等方式人工育苇的", "由县级以上人民政府水行政主管部门或者流域管理机构依据职权，责令限期改正，处一万元以上五万元以下的罚款", .rectify⟩
theorem rule_8786994bacf9_44 (e : Evidence) :
    inspectCase check_8786994bacf9_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8786994bacf9_44.situation = .yes ∧ e.responseScope check_8786994bacf9_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8786994bacf9_44.branch e = .yes ∧
    e.record check_8786994bacf9_44.branch check_8786994bacf9_44.response = .yes :=
  documented_iff check_8786994bacf9_44 e
example : tests check_8786994bacf9_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681222b847010b
原文节选
第六十一条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，依照其规定执行。
处理依据转引核对
-/
def check_651d17aa03ad_61 : Rule :=
  ⟨"违反本条例规定的行为，法律、法规已有处罚规定的", "依照其规定执行", .refer⟩
theorem rule_651d17aa03ad_61 (e : Evidence) :
    inspectCase check_651d17aa03ad_61 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_651d17aa03ad_61.situation = .yes ∧ e.responseScope check_651d17aa03ad_61.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_651d17aa03ad_61.branch e = .yes ∧
    e.record check_651d17aa03ad_61.branch check_651d17aa03ad_61.response = .yes :=
  documented_iff check_651d17aa03ad_61 e
example : tests check_651d17aa03ad_61 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681222b847010b
原文节选
第六十五条（节选）　违反本条例规定，在人口密集区和其他需要特殊保护的区域及其周边新建、改建和扩建易产生恶臭气体的生产项目或者从事产生恶臭气体的生产经营活动的，由生态环境主管部门或者其他负有监督管理职责的部门按照职责责令改正，处一万元以上十万元以下罚款。
责令事项及前提核对
-/
def check_651d17aa03ad_65 : Rule :=
  ⟨"违反本条例规定，在人口密集区和其他需要特殊保护的区域及其周边新建、改建和扩建易产生恶臭气体的生产项目或者从事产生恶臭气体的生产经营活动的", "由生态环境主管部门或者其他负有监督管理职责的部门按照职责责令改正，处一万元以上十万元以下罚款", .rectify⟩
theorem rule_651d17aa03ad_65 (e : Evidence) :
    inspectCase check_651d17aa03ad_65 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_651d17aa03ad_65.situation = .yes ∧ e.responseScope check_651d17aa03ad_65.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_651d17aa03ad_65.branch e = .yes ∧
    e.record check_651d17aa03ad_65.branch check_651d17aa03ad_65.response = .yes :=
  documented_iff check_651d17aa03ad_65 e
example : tests check_651d17aa03ad_65 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681222b847010b
原文节选
第六十六条（节选）　违反本条例规定，施工单位未采取扬尘防治措施，建筑垃圾未按照规定的运输时间、路线和要求清运到指定场所处理，或者在场地内堆存未有效覆盖的，由县级以上人民政府住房城乡建设主管部门或者其他负有监督管理职责的部门按照职责责令改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治。
责令事项及前提核对
-/
def check_651d17aa03ad_66 : Rule :=
  ⟨"违反本条例规定，施工单位未采取扬尘防治措施，建筑垃圾未按照规定的运输时间、路线和要求清运到指定场所处理，或者在场地内堆存未有效覆盖的", "由县级以上人民政府住房城乡建设主管部门或者其他负有监督管理职责的部门按照职责责令改正，处一万元以上十万元以下罚款", .rectify⟩
theorem rule_651d17aa03ad_66 (e : Evidence) :
    inspectCase check_651d17aa03ad_66 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_651d17aa03ad_66.situation = .yes ∧ e.responseScope check_651d17aa03ad_66.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_651d17aa03ad_66.branch e = .yes ∧
    e.record check_651d17aa03ad_66.branch check_651d17aa03ad_66.response = .yes :=
  documented_iff check_651d17aa03ad_66 e
example : tests check_651d17aa03ad_66 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681222b847010b
原文节选
第六十八条（节选）　违反本条例规定，造成损害的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
赔偿和致损归属核对
-/
def check_651d17aa03ad_68 : Rule :=
  ⟨"违反本条例规定，造成损害的", "依法承担赔偿责任", .compensate⟩
theorem rule_651d17aa03ad_68 (e : Evidence) :
    inspectCase check_651d17aa03ad_68 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_651d17aa03ad_68.situation = .yes ∧ e.responseScope check_651d17aa03ad_68.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_651d17aa03ad_68.branch e = .yes ∧
    e.record check_651d17aa03ad_68.branch check_651d17aa03ad_68.response = .yes :=
  documented_iff check_651d17aa03ad_68 e
example : tests check_651d17aa03ad_68 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《新疆维吾尔自治区天山自然遗产地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511e6c5862bb0
原文节选
第三十一条（节选）　违反本条例规定，未经天山自然遗产管理机构审核同意，擅自在天山自然遗产地内开展科学研究、设置户外广告，或者未经自治区林业和草原行政主管部门审核同意，擅自进行大型演出、影视拍摄等活动的，由天山自然遗产管理机构责令停止违法行为、恢复原状或者采取其他补救措施，没收违法所得，可以并处十万元以上二十万元以下罚款。
责令事项及前提核对
-/
def check_9ad033b7f82c_31 : Rule :=
  ⟨"违反本条例规定，未经天山自然遗产管理机构审核同意，擅自在天山自然遗产地内开展科学研究、设置户外广告，或者未经自治区林业和草原行政主管部门审核同意，擅自进行大型演出、影视拍摄等活动的", "由天山自然遗产管理机构责令停止违法行为、恢复原状或者采取其他补救措施，没收违法所得，可以并处十万元以上二十万元以下罚款", .rectify⟩
theorem rule_9ad033b7f82c_31 (e : Evidence) :
    inspectCase check_9ad033b7f82c_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9ad033b7f82c_31.situation = .yes ∧ e.responseScope check_9ad033b7f82c_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9ad033b7f82c_31.branch e = .yes ∧
    e.record check_9ad033b7f82c_31.branch check_9ad033b7f82c_31.response = .yes :=
  documented_iff check_9ad033b7f82c_31 e
example : tests check_9ad033b7f82c_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区奶业条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7c2259196300
原文节选
第三十九条（节选）　违反本条例第十条规定的，依照有关法律法规予以处罚；开办奶畜养殖场、养殖小区未备案的，由县级以上人民政府畜牧兽医行政主管部门责令限期改正，逾期不改正的，可以处一千元以上一万元以下罚款。
处理依据转引核对
-/
def check_501be4bbe817_39 : Rule :=
  ⟨"违反本条例第十条规定的", "依照有关法律法规予以处罚", .refer⟩
theorem rule_501be4bbe817_39 (e : Evidence) :
    inspectCase check_501be4bbe817_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_501be4bbe817_39.situation = .yes ∧ e.responseScope check_501be4bbe817_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_501be4bbe817_39.branch e = .yes ∧
    e.record check_501be4bbe817_39.branch check_501be4bbe817_39.response = .yes :=
  documented_iff check_501be4bbe817_39 e
example : tests check_501be4bbe817_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区奶业条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7c2259196300
原文节选
第四十条（节选）　违反本条例第二十五条规定，销售的散装生鲜乳不符合国家质量安全标准的，由县级以上人民政府工商行政主管部门责令改正；不改正的，没收违法销售的散装生鲜乳和相关的设备，可以并处五百元以上三千元以下罚款。
责令事项及前提核对
-/
def check_501be4bbe817_40 : Rule :=
  ⟨"违反本条例第二十五条规定，销售的散装生鲜乳不符合国家质量安全标准的", "由县级以上人民政府工商行政主管部门责令改正", .rectify⟩
theorem rule_501be4bbe817_40 (e : Evidence) :
    inspectCase check_501be4bbe817_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_501be4bbe817_40.situation = .yes ∧ e.responseScope check_501be4bbe817_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_501be4bbe817_40.branch e = .yes ∧
    e.record check_501be4bbe817_40.branch check_501be4bbe817_40.response = .yes :=
  documented_iff check_501be4bbe817_40 e
example : tests check_501be4bbe817_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a69bd00c6645
原文节选
第三十三条（节选）　国家机关在妇女权益保障工作中滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员，依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_6f3e0f6994b1_33 : Rule :=
  ⟨"国家机关在妇女权益保障工作中滥用职权、玩忽职守、徇私舞弊的", "对直接负责的主管人员和其他直接责任人员，依法给予处分", .discipline⟩
theorem rule_6f3e0f6994b1_33 (e : Evidence) :
    inspectCase check_6f3e0f6994b1_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6f3e0f6994b1_33.situation = .yes ∧ e.responseScope check_6f3e0f6994b1_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6f3e0f6994b1_33.branch e = .yes ∧
    e.record check_6f3e0f6994b1_33.branch check_6f3e0f6994b1_33.response = .yes :=
  documented_iff check_6f3e0f6994b1_33 e
example : tests check_6f3e0f6994b1_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b663051931bc6
原文节选
第四十五条（节选）　各级人民政府和负有安全生产监督管理职责的部门工作人员违反本条例规定滥用职权、玩忽职守、徇私舞弊的，依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_f852ae56985f_45 : Rule :=
  ⟨"各级人民政府和负有安全生产监督管理职责的部门工作人员违反本条例规定滥用职权、玩忽职守、徇私舞弊的", "依法给予处分", .discipline⟩
theorem rule_f852ae56985f_45 (e : Evidence) :
    inspectCase check_f852ae56985f_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f852ae56985f_45.situation = .yes ∧ e.responseScope check_f852ae56985f_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f852ae56985f_45.branch e = .yes ∧
    e.record check_f852ae56985f_45.branch check_f852ae56985f_45.response = .yes :=
  documented_iff check_f852ae56985f_45 e
example : tests check_f852ae56985f_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce8a39ebb63f1
原文节选
第六十一条（节选）　违反本条例第五条规定，构成犯罪的，依法追究刑事责任；尚不构成犯罪的，由有关部门依法给予行政处罚；对公民、法人或者其他组织造成损失的，依法承担民事责任。
追责前提及认定核对
-/
def check_bffa01816302_61 : Rule :=
  ⟨"违反本条例第五条规定，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_bffa01816302_61 (e : Evidence) :
    inspectCase check_bffa01816302_61 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bffa01816302_61.situation = .yes ∧ e.responseScope check_bffa01816302_61.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bffa01816302_61.branch e = .yes ∧
    e.record check_bffa01816302_61.branch check_bffa01816302_61.response = .yes :=
  documented_iff check_bffa01816302_61 e
example : tests check_bffa01816302_61 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce8a39ebb63f1
原文节选
第六十二条（节选）　违反本条例第十二条规定，宗教团体擅自认定、委派、指定、聘任或者撤换宗教教职人员的，由县级以上人民政府宗教事务部门批评教育，责令改正。
责令事项及前提核对
-/
def check_bffa01816302_62 : Rule :=
  ⟨"违反本条例第十二条规定，宗教团体擅自认定、委派、指定、聘任或者撤换宗教教职人员的", "由县级以上人民政府宗教事务部门批评教育，责令改正", .rectify⟩
theorem rule_bffa01816302_62 (e : Evidence) :
    inspectCase check_bffa01816302_62 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bffa01816302_62.situation = .yes ∧ e.responseScope check_bffa01816302_62.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bffa01816302_62.branch e = .yes ∧
    e.record check_bffa01816302_62.branch check_bffa01816302_62.response = .yes :=
  documented_iff check_bffa01816302_62 e
example : tests check_bffa01816302_62 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce8a39ebb63f1
原文节选
第六十四条（节选）　违反本条例第十八条规定的，由县级以上人民政府宗教事务部门会同有关部门责令停止活动；有违法所得的，没收违法所得，可以并处二万元以上二十万元以下的罚款；构成犯罪的，依法追究刑事责任。
责令事项及前提核对
-/
def check_bffa01816302_64 : Rule :=
  ⟨"违反本条例第十八条规定的", "由县级以上人民政府宗教事务部门会同有关部门责令停止活动", .rectify⟩
theorem rule_bffa01816302_64 (e : Evidence) :
    inspectCase check_bffa01816302_64 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bffa01816302_64.situation = .yes ∧ e.responseScope check_bffa01816302_64.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bffa01816302_64.branch e = .yes ∧
    e.record check_bffa01816302_64.branch check_bffa01816302_64.response = .yes :=
  documented_iff check_bffa01816302_64 e
example : tests check_bffa01816302_64 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce8a39ebb63f1
原文节选
第七十一条（节选）　违反本条例第四十二条规定的，由县级以上人民政府宗教事务部门会同有关部门责令停止活动，可以并处十万元以上三十万元以下的罚款；有违法所得、非法财物的，没收违法所得和非法财物。
责令事项及前提核对
-/
def check_bffa01816302_71 : Rule :=
  ⟨"违反本条例第四十二条规定的", "由县级以上人民政府宗教事务部门会同有关部门责令停止活动，可以并处十万元以上三十万元以下的罚款", .rectify⟩
theorem rule_bffa01816302_71 (e : Evidence) :
    inspectCase check_bffa01816302_71 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bffa01816302_71.situation = .yes ∧ e.responseScope check_bffa01816302_71.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bffa01816302_71.branch e = .yes ∧
    e.record check_bffa01816302_71.branch check_bffa01816302_71.response = .yes :=
  documented_iff check_bffa01816302_71 e
example : tests check_bffa01816302_71 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce8a39ebb63f1
原文节选
第七十二条（节选）　违反本条例第四十四条规定的，由县级以上人民政府宗教事务部门会同有关部门责令停止活动，可以并处二万元以上二十万元以下的罚款；有违法所得的，没收违法所得；构成犯罪的，依法追究刑事责任。
责令事项及前提核对
-/
def check_bffa01816302_72 : Rule :=
  ⟨"违反本条例第四十四条规定的", "由县级以上人民政府宗教事务部门会同有关部门责令停止活动，可以并处二万元以上二十万元以下的罚款", .rectify⟩
theorem rule_bffa01816302_72 (e : Evidence) :
    inspectCase check_bffa01816302_72 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bffa01816302_72.situation = .yes ∧ e.responseScope check_bffa01816302_72.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bffa01816302_72.branch e = .yes ∧
    e.record check_bffa01816302_72.branch check_bffa01816302_72.response = .yes :=
  documented_iff check_bffa01816302_72 e
example : tests check_bffa01816302_72 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce8a39ebb63f1
原文节选
第七十三条（节选）　违反本条例第四十五条规定的，由宗教事务部门责令改正；情节较重的，由登记管理机关或者批准设立机关责令其撤换直接负责的主管人员；情节严重的，由登记管理机关或者批准设立机关责令停止日常活动，改组管理组织，限期整改，拒不整改的，依法吊销其登记证书或者设立许可；有违法所得、非法财物的，予以没收。
责令事项及前提核对
-/
def check_bffa01816302_73 : Rule :=
  ⟨"违反本条例第四十五条规定的", "由宗教事务部门责令改正", .rectify⟩
theorem rule_bffa01816302_73 (e : Evidence) :
    inspectCase check_bffa01816302_73 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bffa01816302_73.situation = .yes ∧ e.responseScope check_bffa01816302_73.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bffa01816302_73.branch e = .yes ∧
    e.record check_bffa01816302_73.branch check_bffa01816302_73.response = .yes :=
  documented_iff check_bffa01816302_73 e
example : tests check_bffa01816302_73 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce8a39ebb63f1
原文节选
第七十六条（节选）　违反本条例第四十八条、第四十九条、第五十条、第五十二条规定的，由县级以上人民政府宗教事务部门会同有关部门对相关责任单位及人员依法给予行政处罚；构成犯罪的，依法追究刑事责任。
处罚条件及认定核对
-/
def check_bffa01816302_76 : Rule :=
  ⟨"违反本条例第四十八条、第四十九条、第五十条、第五十二条规定的", "由县级以上人民政府宗教事务部门会同有关部门对相关责任单位及人员依法给予行政处罚", .impose⟩
theorem rule_bffa01816302_76 (e : Evidence) :
    inspectCase check_bffa01816302_76 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bffa01816302_76.situation = .yes ∧ e.responseScope check_bffa01816302_76.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bffa01816302_76.branch e = .yes ∧
    e.record check_bffa01816302_76.branch check_bffa01816302_76.response = .yes :=
  documented_iff check_bffa01816302_76 e
example : tests check_bffa01816302_76 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39eccc32e4
原文节选
第三十条（节选）　交通运输主管部门、公路管理机构工作人员玩忽职守、徇私舞弊、滥用职权的，依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_abedd4760fa5_30 : Rule :=
  ⟨"交通运输主管部门、公路管理机构工作人员玩忽职守、徇私舞弊、滥用职权的", "依法给予处分", .discipline⟩
theorem rule_abedd4760fa5_30 (e : Evidence) :
    inspectCase check_abedd4760fa5_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_abedd4760fa5_30.situation = .yes ∧ e.responseScope check_abedd4760fa5_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_abedd4760fa5_30.branch e = .yes ∧
    e.record check_abedd4760fa5_30.branch check_abedd4760fa5_30.response = .yes :=
  documented_iff check_abedd4760fa5_30 e
example : tests check_abedd4760fa5_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39ea0f16e3
原文节选
第三十二条（节选）　违反本办法规定，给消费者造成损害的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
赔偿和致损归属核对
-/
def check_45f2a7fda67e_32 : Rule :=
  ⟨"违反本办法规定，给消费者造成损害的", "依法承担赔偿责任", .compensate⟩
theorem rule_45f2a7fda67e_32 (e : Evidence) :
    inspectCase check_45f2a7fda67e_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_45f2a7fda67e_32.situation = .yes ∧ e.responseScope check_45f2a7fda67e_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_45f2a7fda67e_32.branch e = .yes ∧
    e.record check_45f2a7fda67e_32.branch check_45f2a7fda67e_32.response = .yes :=
  documented_iff check_45f2a7fda67e_32 e
example : tests check_45f2a7fda67e_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401838d95ac5727ee
原文节选
第五十六条（节选）　县级以上人民政府自然资源主管部门依照土地管理法律法规规定，没收在非法转让或者非法占用的土地上新建的建筑物和其他设施的，应当在行政处罚决定生效后九十日内移交同级财政部门处理，或者拟定处置方案报本级人民政府批准后实施。
处罚条件及认定核对
-/
def check_07312b78c923_56 : Rule :=
  ⟨"县级以上人民政府自然资源主管部门依照土地管理法律法规规定，没收在非法转让或者非法占用的土地上新建的建筑物和其他设施的", "应当在行政处罚决定生效后九十日内移交同级财政部门处理，或者拟定处置方案报本级人民政府批准后实施", .impose⟩
theorem rule_07312b78c923_56 (e : Evidence) :
    inspectCase check_07312b78c923_56 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_07312b78c923_56.situation = .yes ∧ e.responseScope check_07312b78c923_56.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_07312b78c923_56.branch e = .yes ∧
    e.record check_07312b78c923_56.branch check_07312b78c923_56.response = .yes :=
  documented_iff check_07312b78c923_56 e
example : tests check_07312b78c923_56 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401838d95ac5727ee
原文节选
第五十七条（节选）　负有土地管理职责的行政机关工作人员玩忽职守、滥用职权、徇私舞弊的，依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_07312b78c923_57 : Rule :=
  ⟨"负有土地管理职责的行政机关工作人员玩忽职守、滥用职权、徇私舞弊的", "依法给予处分", .discipline⟩
theorem rule_07312b78c923_57 (e : Evidence) :
    inspectCase check_07312b78c923_57 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_07312b78c923_57.situation = .yes ∧ e.responseScope check_07312b78c923_57.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_07312b78c923_57.branch e = .yes ∧
    e.record check_07312b78c923_57.branch check_07312b78c923_57.response = .yes :=
  documented_iff check_07312b78c923_57 e
example : tests check_07312b78c923_57 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887859d3ee5
原文节选
第五十六条（节选）　上级人民政府或者城乡规划行政主管部门发现下级人民政府或者城乡规划行政主管部门违反上层级规划制定和实施城乡规划的，应当责令有关人民政府或者城乡规划行政主管部门予以改正。
责令事项及前提核对
-/
def check_751548831eca_56 : Rule :=
  ⟨"上级人民政府或者城乡规划行政主管部门发现下级人民政府或者城乡规划行政主管部门违反上层级规划制定和实施城乡规划的", "应当责令有关人民政府或者城乡规划行政主管部门予以改正", .rectify⟩
theorem rule_751548831eca_56 (e : Evidence) :
    inspectCase check_751548831eca_56 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_751548831eca_56.situation = .yes ∧ e.responseScope check_751548831eca_56.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_751548831eca_56.branch e = .yes ∧
    e.record check_751548831eca_56.branch check_751548831eca_56.response = .yes :=
  documented_iff check_751548831eca_56 e
example : tests check_751548831eca_56 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887859d3ee5
原文节选
第五十七条（节选）　城市、县人民政府城乡规划行政主管部门和镇人民政府，对违反城乡规划许可进行建设的行为未依法制止，或者未责令建设单位限期改正的，本级人民政府或者上级城乡规划行政主管部门应当责令其作出具体行政行为。
责令事项及前提核对
-/
def check_751548831eca_57 : Rule :=
  ⟨"城市、县人民政府城乡规划行政主管部门和镇人民政府，对违反城乡规划许可进行建设的行为未依法制止，或者未责令建设单位限期改正的", "本级人民政府或者上级城乡规划行政主管部门应当责令其作出具体行政行为", .rectify⟩
theorem rule_751548831eca_57 (e : Evidence) :
    inspectCase check_751548831eca_57 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_751548831eca_57.situation = .yes ∧ e.responseScope check_751548831eca_57.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_751548831eca_57.branch e = .yes ∧
    e.record check_751548831eca_57.branch check_751548831eca_57.response = .yes :=
  documented_iff check_751548831eca_57 e
example : tests check_751548831eca_57 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887859d3ee5
原文节选
第六十条（节选）　建设工程勘察设计单位违反城乡规划或者规划许可的规定编制勘察、设计文件，施工图审查机构对未取得规划许可或者违反规划许可规定的建设项目出具施工图审查合格文件的，由县级以上人民政府城乡规划行政主管部门责令改正，处以合同约定的勘察费、设计费、施工图审查费一倍以上二倍以下的罚款。
责令事项及前提核对
-/
def check_751548831eca_60 : Rule :=
  ⟨"建设工程勘察设计单位违反城乡规划或者规划许可的规定编制勘察、设计文件，施工图审查机构对未取得规划许可或者违反规划许可规定的建设项目出具施工图审查合格文件的", "由县级以上人民政府城乡规划行政主管部门责令改正，处以合同约定的勘察费、设计费、施工图审查费一倍以上二倍以下的罚款", .rectify⟩
theorem rule_751548831eca_60 (e : Evidence) :
    inspectCase check_751548831eca_60 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_751548831eca_60.situation = .yes ∧ e.responseScope check_751548831eca_60.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_751548831eca_60.branch e = .yes ∧
    e.record check_751548831eca_60.branch check_751548831eca_60.response = .yes :=
  documented_iff check_751548831eca_60 e
example : tests check_751548831eca_60 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887859d3ee5
原文节选
第六十一条（节选）　测量单位违反国家、自治区有关测量技术规范和规划许可证的规定，由城市、县人民政府城乡规划行政主管部门责令停止违法行为，没收违法所得，处测绘约定报酬一倍以上二倍以下的罚款；情节严重的，由原发证机关降低资质等级或者吊销资质证书。
责令事项及前提核对
-/
def check_751548831eca_61 : Rule :=
  ⟨"测量单位违反国家、自治区有关测量技术规范和规划许可证的规定", "由城市、县人民政府城乡规划行政主管部门责令停止违法行为，没收违法所得，处测绘约定报酬一倍以上二倍以下的罚款", .rectify⟩
theorem rule_751548831eca_61 (e : Evidence) :
    inspectCase check_751548831eca_61 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_751548831eca_61.situation = .yes ∧ e.responseScope check_751548831eca_61.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_751548831eca_61.branch e = .yes ∧
    e.record check_751548831eca_61.branch check_751548831eca_61.response = .yes :=
  documented_iff check_751548831eca_61 e
example : tests check_751548831eca_61 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887859d3ee5
原文节选
第六十二条（节选）　未取得规划竣工认可文件，建设单位组织竣工验收的，由县级以上人民政府城乡规划行政主管部门责令改正，处建设工程造价2---4%的罚款；已经办理竣工验收备案、不动产权属登记的，由备案、登记机关撤销备案、登记。
责令事项及前提核对
-/
def check_751548831eca_62 : Rule :=
  ⟨"未取得规划竣工认可文件，建设单位组织竣工验收的", "由县级以上人民政府城乡规划行政主管部门责令改正，处建设工程造价2---4%的罚款", .rectify⟩
theorem rule_751548831eca_62 (e : Evidence) :
    inspectCase check_751548831eca_62 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_751548831eca_62.situation = .yes ∧ e.responseScope check_751548831eca_62.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_751548831eca_62.branch e = .yes ∧
    e.record check_751548831eca_62.branch check_751548831eca_62.response = .yes :=
  documented_iff check_751548831eca_62 e
example : tests check_751548831eca_62 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887859d3ee5
原文节选
第六十四条（节选）　违反本办法规定，应当给予处罚的其他行为，依照有关法律、法规的规定执行。
处罚条件及认定核对
-/
def check_751548831eca_64 : Rule :=
  ⟨"违反本办法规定", "应当给予处罚的其他行为，依照有关法律、法规的规定执行", .impose⟩
theorem rule_751548831eca_64 (e : Evidence) :
    inspectCase check_751548831eca_64 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_751548831eca_64.situation = .yes ∧ e.responseScope check_751548831eca_64.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_751548831eca_64.branch e = .yes ∧
    e.record check_751548831eca_64.branch check_751548831eca_64.response = .yes :=
  documented_iff check_751548831eca_64 e
example : tests check_751548831eca_64 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b49fc6167983
原文节选
第五十六条（节选）　用人单位、人力资源服务机构、职业技能培训机构采取虚报人数等手段骗取政府补贴资金的，由人力资源和社会保障部门依法追回，并处骗取金额一倍以上三倍以下罚款；构成犯罪的，依法追究刑事责任。
处罚条件及认定核对
-/
def check_b55d1ba6d076_56 : Rule :=
  ⟨"用人单位、人力资源服务机构、职业技能培训机构采取虚报人数等手段骗取政府补贴资金的", "由人力资源和社会保障部门依法追回，并处骗取金额一倍以上三倍以下罚款", .impose⟩
theorem rule_b55d1ba6d076_56 (e : Evidence) :
    inspectCase check_b55d1ba6d076_56 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b55d1ba6d076_56.situation = .yes ∧ e.responseScope check_b55d1ba6d076_56.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b55d1ba6d076_56.branch e = .yes ∧
    e.record check_b55d1ba6d076_56.branch check_b55d1ba6d076_56.response = .yes :=
  documented_iff check_b55d1ba6d076_56 e
example : tests check_b55d1ba6d076_56 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b49fc6167983
原文节选
第五十七条（节选）　用人单位未按照规定为劳动者办理就业登记的，由人力资源和社会保障部门责令限期改正。
责令事项及前提核对
-/
def check_b55d1ba6d076_57 : Rule :=
  ⟨"用人单位未按照规定为劳动者办理就业登记的", "由人力资源和社会保障部门责令限期改正", .rectify⟩
theorem rule_b55d1ba6d076_57 (e : Evidence) :
    inspectCase check_b55d1ba6d076_57 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b55d1ba6d076_57.situation = .yes ∧ e.responseScope check_b55d1ba6d076_57.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b55d1ba6d076_57.branch e = .yes ∧
    e.record check_b55d1ba6d076_57.branch check_b55d1ba6d076_57.response = .yes :=
  documented_iff check_b55d1ba6d076_57 e
example : tests check_b55d1ba6d076_57 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d712751092d4a
原文节选
第三十五条（节选）　不按规定支付工会工作人员劳动报酬和其他福利待遇的，由劳动行政部门责令其所在单位按规定支付。
责令事项及前提核对
-/
def check_f78c1d920c4d_35 : Rule :=
  ⟨"不按规定支付工会工作人员劳动报酬和其他福利待遇的", "由劳动行政部门责令其所在单位按规定支付", .rectify⟩
theorem rule_f78c1d920c4d_35 (e : Evidence) :
    inspectCase check_f78c1d920c4d_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f78c1d920c4d_35.situation = .yes ∧ e.responseScope check_f78c1d920c4d_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f78c1d920c4d_35.branch e = .yes ∧
    e.record check_f78c1d920c4d_35.branch check_f78c1d920c4d_35.response = .yes :=
  documented_iff check_f78c1d920c4d_35 e
example : tests check_f78c1d920c4d_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d712751092d4a
原文节选
第三十六条（节选）　有关主管部门工作人员和工会工作人员违反《工会法》和本办法规定，不依法履行职责，使职工或者工会的合法权益受到侵害的，由其所在单位或者上级机关责令改正或者予以行政处分；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
责令事项及前提核对
-/
def check_f78c1d920c4d_36 : Rule :=
  ⟨"有关主管部门工作人员和工会工作人员违反《工会法》和本办法规定，不依法履行职责，使职工或者工会的合法权益受到侵害的", "由其所在单位或者上级机关责令改正或者予以行政处分", .rectify⟩
theorem rule_f78c1d920c4d_36 (e : Evidence) :
    inspectCase check_f78c1d920c4d_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f78c1d920c4d_36.situation = .yes ∧ e.responseScope check_f78c1d920c4d_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f78c1d920c4d_36.branch e = .yes ∧
    e.record check_f78c1d920c4d_36.branch check_f78c1d920c4d_36.response = .yes :=
  documented_iff check_f78c1d920c4d_36 e
example : tests check_f78c1d920c4d_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71299d472d50
原文节选
第二十三条（节选）　对违反本办法规定、侵害归侨、侨眷合法权益的行为，依照《中华人民共和国归侨侨眷权益保护法》、《中华人民共和国归侨侨眷权益保护法实施办法》等有关法律、法规的规定，由有关行政主管部门予以处罚。
处理依据转引核对
-/
def check_cd8a871ed4fa_23 : Rule :=
  ⟨"对违反本办法规定、侵害归侨、侨眷合法权益的行为", "依照《中华人民共和国归侨侨眷权益保护法》、《中华人民共和国归侨侨眷权益保护法实施办法》等有关法律、法规的规定，由有关行政主管部门予以处罚", .refer⟩
theorem rule_cd8a871ed4fa_23 (e : Evidence) :
    inspectCase check_cd8a871ed4fa_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cd8a871ed4fa_23.situation = .yes ∧ e.responseScope check_cd8a871ed4fa_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cd8a871ed4fa_23.branch e = .yes ∧
    e.record check_cd8a871ed4fa_23.branch check_cd8a871ed4fa_23.response = .yes :=
  documented_iff check_cd8a871ed4fa_23 e
example : tests check_cd8a871ed4fa_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国教师法》若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d70d69de161c7
原文节选
第二十七条（节选）　违反本规定，拖欠教师工资或者侵犯教师其他合法权益的，由人民政府或上级主管机关责令限期改正；情节严重的，对直接责任人员给予行政处分；构成犯罪的，依法追究刑事责任。
责令事项及前提核对
-/
def check_9ed8dc006024_27 : Rule :=
  ⟨"违反本规定，拖欠教师工资或者侵犯教师其他合法权益的", "由人民政府或上级主管机关责令限期改正", .rectify⟩
theorem rule_9ed8dc006024_27 (e : Evidence) :
    inspectCase check_9ed8dc006024_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9ed8dc006024_27.situation = .yes ∧ e.responseScope check_9ed8dc006024_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9ed8dc006024_27.branch e = .yes ∧
    e.record check_9ed8dc006024_27.branch check_9ed8dc006024_27.response = .yes :=
  documented_iff check_9ed8dc006024_27 e
example : tests check_9ed8dc006024_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d718e5af52dca
原文节选
第三十五条（节选）　违反本办法规定，伪造、涂改、毁损、挪用或者更换销售标识的，由自治区文物行政部门责令改正，并处5000元以上30000元以下罚款。
责令事项及前提核对
-/
def check_65f87b0c8753_35 : Rule :=
  ⟨"违反本办法规定，伪造、涂改、毁损、挪用或者更换销售标识的", "由自治区文物行政部门责令改正，并处5000元以上30000元以下罚款", .rectify⟩
theorem rule_65f87b0c8753_35 (e : Evidence) :
    inspectCase check_65f87b0c8753_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_65f87b0c8753_35.situation = .yes ∧ e.responseScope check_65f87b0c8753_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_65f87b0c8753_35.branch e = .yes ∧
    e.record check_65f87b0c8753_35.branch check_65f87b0c8753_35.response = .yes :=
  documented_iff check_65f87b0c8753_35 e
example : tests check_65f87b0c8753_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128877f093ee1
原文节选
第二十六条（节选）　侵占村集体和村民资产、资金的，责令其如数退赔；构成犯罪的，依法追究刑事责任。
责令事项及前提核对
-/
def check_e86281f5d44d_26 : Rule :=
  ⟨"侵占村集体和村民资产、资金的", "责令其如数退赔", .rectify⟩
theorem rule_e86281f5d44d_26 (e : Evidence) :
    inspectCase check_e86281f5d44d_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e86281f5d44d_26.situation = .yes ∧ e.responseScope check_e86281f5d44d_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e86281f5d44d_26.branch e = .yes ∧
    e.record check_e86281f5d44d_26.branch check_e86281f5d44d_26.response = .yes :=
  documented_iff check_e86281f5d44d_26 e
example : tests check_e86281f5d44d_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128877f093ee1
原文节选
第二十七条（节选）　乡（镇）人民政府及其工作人员违反法律规定，干预依法属于村民自治权利、自治事项的，按照有关法律、法规追究责任。
处理依据转引核对
-/
def check_e86281f5d44d_27 : Rule :=
  ⟨"乡（镇）人民政府及其工作人员违反法律规定，干预依法属于村民自治权利、自治事项的", "按照有关法律、法规追究责任", .refer⟩
theorem rule_e86281f5d44d_27 (e : Evidence) :
    inspectCase check_e86281f5d44d_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e86281f5d44d_27.situation = .yes ∧ e.responseScope check_e86281f5d44d_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e86281f5d44d_27.branch e = .yes ∧
    e.record check_e86281f5d44d_27.branch check_e86281f5d44d_27.response = .yes :=
  documented_iff check_e86281f5d44d_27 e
example : tests check_e86281f5d44d_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f31ce7db52e3
原文节选
第四十四条（节选）　档案主管部门和其他有关部门及其工作人员违反本办法规定，不履行法定监督管理职责或者滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员，依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_0a95932082e7_44 : Rule :=
  ⟨"档案主管部门和其他有关部门及其工作人员违反本办法规定，不履行法定监督管理职责或者滥用职权、玩忽职守、徇私舞弊的", "对直接负责的主管人员和其他直接责任人员，依法给予处分", .discipline⟩
theorem rule_0a95932082e7_44 (e : Evidence) :
    inspectCase check_0a95932082e7_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0a95932082e7_44.situation = .yes ∧ e.responseScope check_0a95932082e7_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0a95932082e7_44.branch e = .yes ∧
    e.record check_0a95932082e7_44.branch check_0a95932082e7_44.response = .yes :=
  documented_iff check_0a95932082e7_44 e
example : tests check_0a95932082e7_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a0d7c40d2
原文节选
第三十二条（节选）　违反本办法规定，非法从事开垦、开发等活动，破坏植被、沙壳、结皮等原生地貌的，由县级以上人民政府水行政主管部门责令停止违法行为，采取退耕、恢复植被等补救措施，并按照破坏面积对个人处每平方米二元的罚款，对单位处每平方米十元的罚款。
责令事项及前提核对
-/
def check_8e3612cdba1d_32 : Rule :=
  ⟨"违反本办法规定，非法从事开垦、开发等活动，破坏植被、沙壳、结皮等原生地貌的", "由县级以上人民政府水行政主管部门责令停止违法行为，采取退耕、恢复植被等补救措施，并按照破坏面积对个人处每平方米二元的罚款，对单位处每平方米十元的罚款", .rectify⟩
theorem rule_8e3612cdba1d_32 (e : Evidence) :
    inspectCase check_8e3612cdba1d_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8e3612cdba1d_32.situation = .yes ∧ e.responseScope check_8e3612cdba1d_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8e3612cdba1d_32.branch e = .yes ∧
    e.record check_8e3612cdba1d_32.branch check_8e3612cdba1d_32.response = .yes :=
  documented_iff check_8e3612cdba1d_32 e
example : tests check_8e3612cdba1d_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a0d7c40d2
原文节选
第三十七条（节选）　违反本办法规定，应当承担法律责任的其他行为，依照《中华人民共和国水土保持法》和有关法律、法规予以处罚。
处罚条件及认定核对
-/
def check_8e3612cdba1d_37 : Rule :=
  ⟨"违反本办法规定", "应当承担法律责任的其他行为，依照《中华人民共和国水土保持法》和有关法律、法规予以处罚", .impose⟩
theorem rule_8e3612cdba1d_37 (e : Evidence) :
    inspectCase check_8e3612cdba1d_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8e3612cdba1d_37.situation = .yes ∧ e.responseScope check_8e3612cdba1d_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8e3612cdba1d_37.branch e = .yes ∧
    e.record check_8e3612cdba1d_37.branch check_8e3612cdba1d_37.response = .yes :=
  documented_iff check_8e3612cdba1d_37 e
example : tests check_8e3612cdba1d_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b666160e41cf7
原文节选
第三十六条（节选）　违反本办法第二十五条规定，未经许可在河流、湖泊上扒口设泵或者修筑临时设施擅自取水的，由县级以上人民政府水行政主管部门或者流域管理机构依据职权，责令停止违法行为，限期采取补救措施，处二万元以上十万元以下罚款。
责令事项及前提核对
-/
def check_c4b4ccb13a8e_36 : Rule :=
  ⟨"违反本办法第二十五条规定，未经许可在河流、湖泊上扒口设泵或者修筑临时设施擅自取水的", "由县级以上人民政府水行政主管部门或者流域管理机构依据职权，责令停止违法行为，限期采取补救措施，处二万元以上十万元以下罚款", .rectify⟩
theorem rule_c4b4ccb13a8e_36 (e : Evidence) :
    inspectCase check_c4b4ccb13a8e_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c4b4ccb13a8e_36.situation = .yes ∧ e.responseScope check_c4b4ccb13a8e_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c4b4ccb13a8e_36.branch e = .yes ∧
    e.record check_c4b4ccb13a8e_36.branch check_c4b4ccb13a8e_36.response = .yes :=
  documented_iff check_c4b4ccb13a8e_36 e
example : tests check_c4b4ccb13a8e_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
