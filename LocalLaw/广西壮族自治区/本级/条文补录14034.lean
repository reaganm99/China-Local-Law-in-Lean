import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《广西壮族自治区红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c32399650f8c
原文节选
第五十五条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_0e52eec342f2_55 : Rule :=
  ⟨"违反本条例规定的行为，法律、行政法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_0e52eec342f2_55 (e : Evidence) :
    inspectCase check_0e52eec342f2_55 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0e52eec342f2_55.situation = .yes ∧ e.responseScope check_0e52eec342f2_55.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0e52eec342f2_55.branch e = .yes ∧
    e.record check_0e52eec342f2_55.branch check_0e52eec342f2_55.response = .yes :=
  documented_iff check_0e52eec342f2_55 e
example : tests check_0e52eec342f2_55 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c32399650f8c
原文节选
第六十条（节选）　县级以上人民政府有关部门及其工作人员在红色资源保护传承工作中不履行或者不正确履行职责的，依照法律法规和国家有关规定追究责任，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
处理依据转引核对
-/
def check_0e52eec342f2_60 : Rule :=
  ⟨"县级以上人民政府有关部门及其工作人员在红色资源保护传承工作中不履行或者不正确履行职责的", "依照法律法规和国家有关规定追究责任，对直接负责的主管人员和其他直接责任人员依法给予处分", .refer⟩
theorem rule_0e52eec342f2_60 (e : Evidence) :
    inspectCase check_0e52eec342f2_60 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0e52eec342f2_60.situation = .yes ∧ e.responseScope check_0e52eec342f2_60.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0e52eec342f2_60.branch e = .yes ∧
    e.record check_0e52eec342f2_60.branch check_0e52eec342f2_60.response = .yes :=
  documented_iff check_0e52eec342f2_60 e
example : tests check_0e52eec342f2_60 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区统计监督检查条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb501e2f61f77
原文节选
第二十三条（节选）　逾期不答复或者发出《行政处分建议书》的人民政府统计机构对答复有异议的，由发出《行政处分建议书》的人民政府统计机构提请同级人民政府或者有关上级主管机关决定。
处分对象及认定核对
-/
def check_a95482820f0a_23 : Rule :=
  ⟨"逾期不答复或者发出《行政处分建议书》的人民政府统计机构对答复有异议的", "由发出《行政处分建议书》的人民政府统计机构提请同级人民政府或者有关上级主管机关决定", .discipline⟩
theorem rule_a95482820f0a_23 (e : Evidence) :
    inspectCase check_a95482820f0a_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a95482820f0a_23.situation = .yes ∧ e.responseScope check_a95482820f0a_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a95482820f0a_23.branch e = .yes ∧
    e.record check_a95482820f0a_23.branch check_a95482820f0a_23.response = .yes :=
  documented_iff check_a95482820f0a_23 e
example : tests check_a95482820f0a_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区航道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019242727b7a3879
原文节选
第十二条（节选）　因航道建设损坏依法建设的其他工程或者设施的，建设单位应当予以修复或者依法赔偿。
赔偿和致损归属核对
-/
def check_d04208e346a6_12 : Rule :=
  ⟨"因航道建设损坏依法建设的其他工程或者设施的", "建设单位应当予以修复或者依法赔偿", .compensate⟩
theorem rule_d04208e346a6_12 (e : Evidence) :
    inspectCase check_d04208e346a6_12 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d04208e346a6_12.situation = .yes ∧ e.responseScope check_d04208e346a6_12.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d04208e346a6_12.branch e = .yes ∧
    e.record check_d04208e346a6_12.branch check_d04208e346a6_12.response = .yes :=
  documented_iff check_d04208e346a6_12 e
example : tests check_d04208e346a6_12 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《广西壮族自治区航道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019242727b7a3879
原文节选
第三十三条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_d04208e346a6_33 : Rule :=
  ⟨"违反本条例规定的行为，法律、法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_d04208e346a6_33 (e : Evidence) :
    inspectCase check_d04208e346a6_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d04208e346a6_33.situation = .yes ∧ e.responseScope check_d04208e346a6_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d04208e346a6_33.branch e = .yes ∧
    e.record check_d04208e346a6_33.branch check_d04208e346a6_33.response = .yes :=
  documented_iff check_d04208e346a6_33 e
example : tests check_d04208e346a6_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区航道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019242727b7a3879
原文节选
第三十四条（节选）　违反本条例第二十二条规定，建设前未按照国家规定的通航标准和技术要求进行疏浚的，责令限期疏浚，可以处二万元以下的罚款；逾期仍未疏浚的，处三万元以上二十万元以下的罚款。
责令事项及前提核对
-/
def check_d04208e346a6_34 : Rule :=
  ⟨"违反本条例第二十二条规定，建设前未按照国家规定的通航标准和技术要求进行疏浚的", "责令限期疏浚，可以处二万元以下的罚款", .rectify⟩
theorem rule_d04208e346a6_34 (e : Evidence) :
    inspectCase check_d04208e346a6_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d04208e346a6_34.situation = .yes ∧ e.responseScope check_d04208e346a6_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d04208e346a6_34.branch e = .yes ∧
    e.record check_d04208e346a6_34.branch check_d04208e346a6_34.response = .yes :=
  documented_iff check_d04208e346a6_34 e
example : tests check_d04208e346a6_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0a3fead4a71
原文节选
第四十五条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_6bd0c9510954_45 : Rule :=
  ⟨"违反本条例规定的行为，法律、行政法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_6bd0c9510954_45 (e : Evidence) :
    inspectCase check_6bd0c9510954_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6bd0c9510954_45.situation = .yes ∧ e.responseScope check_6bd0c9510954_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6bd0c9510954_45.branch e = .yes ∧
    e.record check_6bd0c9510954_45.branch check_6bd0c9510954_45.response = .yes :=
  documented_iff check_6bd0c9510954_45 e
example : tests check_6bd0c9510954_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0a3fead4a71
原文节选
第四十六条（节选）　各级人民政府以及有关部门未按照本条例规定履行艾滋病防治的组织、领导、保障、监督和管理工作职责，或者未采取艾滋病防治和救助措施的，应当责令改正，通报批评；造成艾滋病传播、流行或者其他严重后果的，对负有责任的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任。
责令事项及前提核对
-/
def check_6bd0c9510954_46 : Rule :=
  ⟨"各级人民政府以及有关部门未按照本条例规定履行艾滋病防治的组织、领导、保障、监督和管理工作职责，或者未采取艾滋病防治和救助措施的", "应当责令改正，通报批评", .rectify⟩
theorem rule_6bd0c9510954_46 (e : Evidence) :
    inspectCase check_6bd0c9510954_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6bd0c9510954_46.situation = .yes ∧ e.responseScope check_6bd0c9510954_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6bd0c9510954_46.branch e = .yes ∧
    e.record check_6bd0c9510954_46.branch check_6bd0c9510954_46.response = .yes :=
  documented_iff check_6bd0c9510954_46 e
example : tests check_6bd0c9510954_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区著作权管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857d4281725
原文节选
第三十一条（节选）　著作权行政管理部门工作人员滥用职权、玩忽职守、徇私舞弊的，由所在单位或者上级主管部门给予行政处分；构成犯罪的，依法追究其刑事责任。
处分对象及认定核对
-/
def check_efda952372af_31 : Rule :=
  ⟨"著作权行政管理部门工作人员滥用职权、玩忽职守、徇私舞弊的", "由所在单位或者上级主管部门给予行政处分", .discipline⟩
theorem rule_efda952372af_31 (e : Evidence) :
    inspectCase check_efda952372af_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_efda952372af_31.situation = .yes ∧ e.responseScope check_efda952372af_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_efda952372af_31.branch e = .yes ∧
    e.record check_efda952372af_31.branch check_efda952372af_31.response = .yes :=
  documented_iff check_efda952372af_31 e
example : tests check_efda952372af_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区蚕种管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265a62a9e
原文节选
第二十九条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_8917d8171631_29 : Rule :=
  ⟨"违反本条例规定的行为，法律、行政法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_8917d8171631_29 (e : Evidence) :
    inspectCase check_8917d8171631_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8917d8171631_29.situation = .yes ∧ e.responseScope check_8917d8171631_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8917d8171631_29.branch e = .yes ∧
    e.record check_8917d8171631_29.branch check_8917d8171631_29.response = .yes :=
  documented_iff check_8917d8171631_29 e
example : tests check_8917d8171631_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区蚕种管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265a62a9e
原文节选
第三十一条（节选）　违反本条例第十一条第二款规定，无许可证生产、经营或者违反许可规定从事蚕种生产、经营活动或者转让、租借蚕种生产、经营许可证的，由县级以上人民政府农业农村主管部门责令停止违法行为，没收违法销售的蚕种和违法所得；违法所得在三万元以上的，并处违法所得一倍以上三倍以下罚款；没有违法所得或者违法所得不足三万元的，并处三千元以上三万元以下罚款；情节严重的，并处吊销蚕种生产、经营许可证。
责令事项及前提核对
-/
def check_8917d8171631_31 : Rule :=
  ⟨"违反本条例第十一条第二款规定，无许可证生产、经营或者违反许可规定从事蚕种生产、经营活动或者转让、租借蚕种生产、经营许可证的", "由县级以上人民政府农业农村主管部门责令停止违法行为，没收违法销售的蚕种和违法所得", .rectify⟩
theorem rule_8917d8171631_31 (e : Evidence) :
    inspectCase check_8917d8171631_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8917d8171631_31.situation = .yes ∧ e.responseScope check_8917d8171631_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8917d8171631_31.branch e = .yes ∧
    e.record check_8917d8171631_31.branch check_8917d8171631_31.response = .yes :=
  documented_iff check_8917d8171631_31 e
example : tests check_8917d8171631_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区计量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e09e171f7f
原文节选
第二十七条（节选）　违反本条例第五条规定，使用非法定计量单位的，责令其改正，可并处一千元以下的罚款。
责令事项及前提核对
-/
def check_0e9ac936dafa_27 : Rule :=
  ⟨"违反本条例第五条规定，使用非法定计量单位的", "责令其改正，可并处一千元以下的罚款", .rectify⟩
theorem rule_0e9ac936dafa_27 (e : Evidence) :
    inspectCase check_0e9ac936dafa_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0e9ac936dafa_27.situation = .yes ∧ e.responseScope check_0e9ac936dafa_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0e9ac936dafa_27.branch e = .yes ∧
    e.record check_0e9ac936dafa_27.branch check_0e9ac936dafa_27.response = .yes :=
  documented_iff check_0e9ac936dafa_27 e
example : tests check_0e9ac936dafa_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区计量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e09e171f7f
原文节选
第二十八条（节选）　违反本条例第六条第一款规定的，责令其停止生产、停止营业，登记保存其制造、修理的计量器具，没收违法所得，可并处违法所得百分之十至百分之五十的罚款。
责令事项及前提核对
-/
def check_0e9ac936dafa_28 : Rule :=
  ⟨"违反本条例第六条第一款规定的", "责令其停止生产、停止营业，登记保存其制造、修理的计量器具，没收违法所得，可并处违法所得百分之十至百分之五十的罚款", .rectify⟩
theorem rule_0e9ac936dafa_28 (e : Evidence) :
    inspectCase check_0e9ac936dafa_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0e9ac936dafa_28.situation = .yes ∧ e.responseScope check_0e9ac936dafa_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0e9ac936dafa_28.branch e = .yes ∧
    e.record check_0e9ac936dafa_28.branch check_0e9ac936dafa_28.response = .yes :=
  documented_iff check_0e9ac936dafa_28 e
example : tests check_0e9ac936dafa_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区计量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e09e171f7f
原文节选
第二十九条（节选）　违反本条例第八条第（五）项规定的，责令其停止制造、销售，没收违法所得，可并处三千元以下的罚款。
责令事项及前提核对
-/
def check_0e9ac936dafa_29 : Rule :=
  ⟨"违反本条例第八条第（五）项规定的", "责令其停止制造、销售，没收违法所得，可并处三千元以下的罚款", .rectify⟩
theorem rule_0e9ac936dafa_29 (e : Evidence) :
    inspectCase check_0e9ac936dafa_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0e9ac936dafa_29.situation = .yes ∧ e.responseScope check_0e9ac936dafa_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0e9ac936dafa_29.branch e = .yes ∧
    e.record check_0e9ac936dafa_29.branch check_0e9ac936dafa_29.response = .yes :=
  documented_iff check_0e9ac936dafa_29 e
example : tests check_0e9ac936dafa_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区计量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e09e171f7f
原文节选
第三十条（节选）　违反本条例第十二条、第十三条、第十六条第一款规定的，责令其改正，没收违法所得，可并处一千元以下的罚款。
责令事项及前提核对
-/
def check_0e9ac936dafa_30 : Rule :=
  ⟨"违反本条例第十二条、第十三条、第十六条第一款规定的", "责令其改正，没收违法所得，可并处一千元以下的罚款", .rectify⟩
theorem rule_0e9ac936dafa_30 (e : Evidence) :
    inspectCase check_0e9ac936dafa_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0e9ac936dafa_30.situation = .yes ∧ e.responseScope check_0e9ac936dafa_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0e9ac936dafa_30.branch e = .yes ∧
    e.record check_0e9ac936dafa_30.branch check_0e9ac936dafa_30.response = .yes :=
  documented_iff check_0e9ac936dafa_30 e
example : tests check_0e9ac936dafa_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区计量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e09e171f7f
原文节选
第三十一条（节选）　违反本条例第十条第二款、第十一条第（三）项、第（四）项或者第十七条规定的，责令其停止使用计量器具，可并处一千元以下的罚款。
责令事项及前提核对
-/
def check_0e9ac936dafa_31 : Rule :=
  ⟨"违反本条例第十条第二款、第十一条第（三）项、第（四）项或者第十七条规定的", "责令其停止使用计量器具，可并处一千元以下的罚款", .rectify⟩
theorem rule_0e9ac936dafa_31 (e : Evidence) :
    inspectCase check_0e9ac936dafa_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0e9ac936dafa_31.situation = .yes ∧ e.responseScope check_0e9ac936dafa_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0e9ac936dafa_31.branch e = .yes ∧
    e.record check_0e9ac936dafa_31.branch check_0e9ac936dafa_31.response = .yes :=
  documented_iff check_0e9ac936dafa_31 e
example : tests check_0e9ac936dafa_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区计量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e09e171f7f
原文节选
第三十二条（节选）　违反本条例第十四条规定的，责令其改正，免收检定、测试费用，可并处检定测试费用一倍的罚款。
责令事项及前提核对
-/
def check_0e9ac936dafa_32 : Rule :=
  ⟨"违反本条例第十四条规定的", "责令其改正，免收检定、测试费用，可并处检定测试费用一倍的罚款", .rectify⟩
theorem rule_0e9ac936dafa_32 (e : Evidence) :
    inspectCase check_0e9ac936dafa_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0e9ac936dafa_32.situation = .yes ∧ e.responseScope check_0e9ac936dafa_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0e9ac936dafa_32.branch e = .yes ∧
    e.record check_0e9ac936dafa_32.branch check_0e9ac936dafa_32.response = .yes :=
  documented_iff check_0e9ac936dafa_32 e
example : tests check_0e9ac936dafa_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区计量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e09e171f7f
原文节选
第三十四条（节选）　违反本条例第十八条第一款、第三款或者第二十条第二款、第二十一条规定的，责令其改正，可并处三百元以上二千元以下的罚款。
责令事项及前提核对
-/
def check_0e9ac936dafa_34 : Rule :=
  ⟨"违反本条例第十八条第一款、第三款或者第二十条第二款、第二十一条规定的", "责令其改正，可并处三百元以上二千元以下的罚款", .rectify⟩
theorem rule_0e9ac936dafa_34 (e : Evidence) :
    inspectCase check_0e9ac936dafa_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0e9ac936dafa_34.situation = .yes ∧ e.responseScope check_0e9ac936dafa_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0e9ac936dafa_34.branch e = .yes ∧
    e.record check_0e9ac936dafa_34.branch check_0e9ac936dafa_34.response = .yes :=
  documented_iff check_0e9ac936dafa_34 e
example : tests check_0e9ac936dafa_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区计量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e09e171f7f
原文节选
第三十六条（节选）　计量监督执法人员违反本条例规定，违法登记保存计量器具、产（商）品，给相对人造成损失的，应当按照国家赔偿法的有关规定负责赔偿。
处理依据转引核对
-/
def check_0e9ac936dafa_36 : Rule :=
  ⟨"计量监督执法人员违反本条例规定，违法登记保存计量器具、产（商）品，给相对人造成损失的", "应当按照国家赔偿法的有关规定负责赔偿", .refer⟩
theorem rule_0e9ac936dafa_36 (e : Evidence) :
    inspectCase check_0e9ac936dafa_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0e9ac936dafa_36.situation = .yes ∧ e.responseScope check_0e9ac936dafa_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0e9ac936dafa_36.branch e = .yes ∧
    e.record check_0e9ac936dafa_36.branch check_0e9ac936dafa_36.response = .yes :=
  documented_iff check_0e9ac936dafa_36 e
example : tests check_0e9ac936dafa_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eddc142da2
原文节选
第二十六条（节选）　财政部门违法实施财政监督的，由本级人民政府或者上一级财政部门责令改正，予以通报批评，并对直接负责的主管人员和其他直接责任人员依法给予行政处分。
责令事项及前提核对
-/
def check_39c6fad0c7ba_26 : Rule :=
  ⟨"财政部门违法实施财政监督的", "由本级人民政府或者上一级财政部门责令改正，予以通报批评，并对直接负责的主管人员和其他直接责任人员依法给予行政处分", .rectify⟩
theorem rule_39c6fad0c7ba_26 (e : Evidence) :
    inspectCase check_39c6fad0c7ba_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_39c6fad0c7ba_26.situation = .yes ∧ e.responseScope check_39c6fad0c7ba_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_39c6fad0c7ba_26.branch e = .yes ∧
    e.record check_39c6fad0c7ba_26.branch check_39c6fad0c7ba_26.response = .yes :=
  documented_iff check_39c6fad0c7ba_26 e
example : tests check_39c6fad0c7ba_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eddc142da2
原文节选
第二十八条（节选）　违反本条例规定，法律、行政法规已有处理、处罚规定的，从其规定。
处理依据转引核对
-/
def check_39c6fad0c7ba_28 : Rule :=
  ⟨"违反本条例规定，法律、行政法规已有处理、处罚规定的", "从其规定", .refer⟩
theorem rule_39c6fad0c7ba_28 (e : Evidence) :
    inspectCase check_39c6fad0c7ba_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_39c6fad0c7ba_28.situation = .yes ∧ e.responseScope check_39c6fad0c7ba_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_39c6fad0c7ba_28.branch e = .yes ∧
    e.record check_39c6fad0c7ba_28.branch check_39c6fad0c7ba_28.response = .yes :=
  documented_iff check_39c6fad0c7ba_28 e
example : tests check_39c6fad0c7ba_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区赃物估价管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eedfe52eaf
原文节选
第十七条（节选）　行政执法机关、司法机关工作人员擅自变卖赃物的，按照价格管理法规予以处罚，并由其主管部门或者监察部门对直接责任人给予行政处分；构成犯罪的，由司法机关追究刑事责任。
处理依据转引核对
-/
def check_fb53560c8771_17 : Rule :=
  ⟨"行政执法机关、司法机关工作人员擅自变卖赃物的", "按照价格管理法规予以处罚，并由其主管部门或者监察部门对直接责任人给予行政处分", .refer⟩
theorem rule_fb53560c8771_17 (e : Evidence) :
    inspectCase check_fb53560c8771_17 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fb53560c8771_17.situation = .yes ∧ e.responseScope check_fb53560c8771_17.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fb53560c8771_17.branch e = .yes ∧
    e.record check_fb53560c8771_17.branch check_fb53560c8771_17.response = .yes :=
  documented_iff check_fb53560c8771_17 e
example : tests check_fb53560c8771_17 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cac2773f9
原文节选
第五十二条（节选）　给予罚款处罚的，按照本条例规定的标准执行；法律、行政法规另有规定的，从其规定。
处理依据转引核对
-/
def check_2ae4e0e4396f_52 : Rule :=
  ⟨"给予罚款处罚的", "按照本条例规定的标准执行", .refer⟩
theorem rule_2ae4e0e4396f_52 (e : Evidence) :
    inspectCase check_2ae4e0e4396f_52 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2ae4e0e4396f_52.situation = .yes ∧ e.responseScope check_2ae4e0e4396f_52.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2ae4e0e4396f_52.branch e = .yes ∧
    e.record check_2ae4e0e4396f_52.branch check_2ae4e0e4396f_52.response = .yes :=
  documented_iff check_2ae4e0e4396f_52 e
example : tests check_2ae4e0e4396f_52 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cac2773f9
原文节选
第六十七条（节选）　未取得临时通行牌证，驾驶尚未登记的机动车上道路行驶，或者未按规定办理注册登记驾驶机动车上道路行驶的，处200元罚款。
处罚条件及认定核对
-/
def check_2ae4e0e4396f_67 : Rule :=
  ⟨"未取得临时通行牌证，驾驶尚未登记的机动车上道路行驶，或者未按规定办理注册登记驾驶机动车上道路行驶的", "处200元罚款", .impose⟩
theorem rule_2ae4e0e4396f_67 (e : Evidence) :
    inspectCase check_2ae4e0e4396f_67 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2ae4e0e4396f_67.situation = .yes ∧ e.responseScope check_2ae4e0e4396f_67.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2ae4e0e4396f_67.branch e = .yes ∧
    e.record check_2ae4e0e4396f_67.branch check_2ae4e0e4396f_67.response = .yes :=
  documented_iff check_2ae4e0e4396f_67 e
example : tests check_2ae4e0e4396f_67 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cac2773f9
原文节选
第六十九条（节选）　货运机动车违反规定载人的，处200元罚款。
处罚条件及认定核对
-/
def check_2ae4e0e4396f_69 : Rule :=
  ⟨"货运机动车违反规定载人的", "处200元罚款", .impose⟩
theorem rule_2ae4e0e4396f_69 (e : Evidence) :
    inspectCase check_2ae4e0e4396f_69 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2ae4e0e4396f_69.situation = .yes ∧ e.responseScope check_2ae4e0e4396f_69.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2ae4e0e4396f_69.branch e = .yes ∧
    e.record check_2ae4e0e4396f_69.branch check_2ae4e0e4396f_69.response = .yes :=
  documented_iff check_2ae4e0e4396f_69 e
example : tests check_2ae4e0e4396f_69 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cac2773f9
原文节选
第七十条（节选）　违反规定在公路上运载超限的不可解体物品，依照《中华人民共和国公路法》的规定处罚。
处理依据转引核对
-/
def check_2ae4e0e4396f_70 : Rule :=
  ⟨"违反规定在公路上运载超限的不可解体物品", "依照《中华人民共和国公路法》的规定处罚", .refer⟩
theorem rule_2ae4e0e4396f_70 (e : Evidence) :
    inspectCase check_2ae4e0e4396f_70 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2ae4e0e4396f_70.situation = .yes ∧ e.responseScope check_2ae4e0e4396f_70.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2ae4e0e4396f_70.branch e = .yes ∧
    e.record check_2ae4e0e4396f_70.branch check_2ae4e0e4396f_70.response = .yes :=
  documented_iff check_2ae4e0e4396f_70 e
example : tests check_2ae4e0e4396f_70 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cac2773f9
原文节选
第七十二条（节选）　将机动车交由未取得机动车驾驶证或者机动车驾驶证被吊销、被暂扣的人驾驶的，处200元罚款。
处罚条件及认定核对
-/
def check_2ae4e0e4396f_72 : Rule :=
  ⟨"将机动车交由未取得机动车驾驶证或者机动车驾驶证被吊销、被暂扣的人驾驶的", "处200元罚款", .impose⟩
theorem rule_2ae4e0e4396f_72 (e : Evidence) :
    inspectCase check_2ae4e0e4396f_72 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2ae4e0e4396f_72.situation = .yes ∧ e.responseScope check_2ae4e0e4396f_72.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2ae4e0e4396f_72.branch e = .yes ∧
    e.record check_2ae4e0e4396f_72.branch check_2ae4e0e4396f_72.response = .yes :=
  documented_iff check_2ae4e0e4396f_72 e
example : tests check_2ae4e0e4396f_72 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e268f02aba
原文节选
第四十一条（节选）　违反本条例第七条第四款规定，邮政企业将划拨的提供邮政普遍服务的邮政营业场所或者邮件处理场所的建设用地擅自改变用途的，由邮政管理部门责令限期改正；逾期不改正的，由县级以上人民政府自然资源主管部门责令交还所划拨的建设用地，并处以每平方米十元以上三十元以下罚款。
责令事项及前提核对
-/
def check_395b168e7eb3_41 : Rule :=
  ⟨"违反本条例第七条第四款规定，邮政企业将划拨的提供邮政普遍服务的邮政营业场所或者邮件处理场所的建设用地擅自改变用途的", "由邮政管理部门责令限期改正", .rectify⟩
theorem rule_395b168e7eb3_41 (e : Evidence) :
    inspectCase check_395b168e7eb3_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_395b168e7eb3_41.situation = .yes ∧ e.responseScope check_395b168e7eb3_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_395b168e7eb3_41.branch e = .yes ∧
    e.record check_395b168e7eb3_41.branch check_395b168e7eb3_41.response = .yes :=
  documented_iff check_395b168e7eb3_41 e
example : tests check_395b168e7eb3_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e268f02aba
原文节选
第四十二条（节选）　违反本条例第十五条第一款规定，邮政企业、快递企业未按照要求公示、公布、标明有关内容的，由邮政管理部门责令限期改正；逾期不改正的，处一万元以下罚款。
责令事项及前提核对
-/
def check_395b168e7eb3_42 : Rule :=
  ⟨"违反本条例第十五条第一款规定，邮政企业、快递企业未按照要求公示、公布、标明有关内容的", "由邮政管理部门责令限期改正", .rectify⟩
theorem rule_395b168e7eb3_42 (e : Evidence) :
    inspectCase check_395b168e7eb3_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_395b168e7eb3_42.situation = .yes ∧ e.responseScope check_395b168e7eb3_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_395b168e7eb3_42.branch e = .yes ∧
    e.record check_395b168e7eb3_42.branch check_395b168e7eb3_42.response = .yes :=
  documented_iff check_395b168e7eb3_42 e
example : tests check_395b168e7eb3_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e268f02aba
原文节选
第四十三条（节选）　违反本条例第十九条规定，邮政企业将邮政营业场所改为委托代办场所未按照要求备案的，由邮政管理部门责令改正，可以处二万元以下罚款；情节严重的，处二万元以上十万元以下罚款；对直接负责的主管人员和其他直接责任人员给予处分。
责令事项及前提核对
-/
def check_395b168e7eb3_43 : Rule :=
  ⟨"违反本条例第十九条规定，邮政企业将邮政营业场所改为委托代办场所未按照要求备案的", "由邮政管理部门责令改正，可以处二万元以下罚款", .rectify⟩
theorem rule_395b168e7eb3_43 (e : Evidence) :
    inspectCase check_395b168e7eb3_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_395b168e7eb3_43.situation = .yes ∧ e.responseScope check_395b168e7eb3_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_395b168e7eb3_43.branch e = .yes ∧
    e.record check_395b168e7eb3_43.branch check_395b168e7eb3_43.response = .yes :=
  documented_iff check_395b168e7eb3_43 e
example : tests check_395b168e7eb3_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e268f02aba
原文节选
第四十四条（节选）　违反本条例第二十三条第五项规定，邮政企业擅自改变实行政府定价的邮政业务资费收费项目、标准或者增加收费项目的，由价格主管部门依照《中华人民共和国价格法》的规定处罚。
处罚条件及认定核对
-/
def check_395b168e7eb3_44 : Rule :=
  ⟨"违反本条例第二十三条第五项规定，邮政企业擅自改变实行政府定价的邮政业务资费收费项目、标准或者增加收费项目的", "由价格主管部门依照《中华人民共和国价格法》的规定处罚", .impose⟩
theorem rule_395b168e7eb3_44 (e : Evidence) :
    inspectCase check_395b168e7eb3_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_395b168e7eb3_44.situation = .yes ∧ e.responseScope check_395b168e7eb3_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_395b168e7eb3_44.branch e = .yes ∧
    e.record check_395b168e7eb3_44.branch check_395b168e7eb3_44.response = .yes :=
  documented_iff check_395b168e7eb3_44 e
example : tests check_395b168e7eb3_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e268f02aba
原文节选
第四十六条（节选）　违反本条例第二十八条第一款规定，快递服务组织向用户提供的快递运单不符合快递服务国家标准的，由邮政管理部门责令限期改正；逾期不改正的，处三千元以上一万元以下罚款。
责令事项及前提核对
-/
def check_395b168e7eb3_46 : Rule :=
  ⟨"违反本条例第二十八条第一款规定，快递服务组织向用户提供的快递运单不符合快递服务国家标准的", "由邮政管理部门责令限期改正", .rectify⟩
theorem rule_395b168e7eb3_46 (e : Evidence) :
    inspectCase check_395b168e7eb3_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_395b168e7eb3_46.situation = .yes ∧ e.responseScope check_395b168e7eb3_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_395b168e7eb3_46.branch e = .yes ∧
    e.record check_395b168e7eb3_46.branch check_395b168e7eb3_46.response = .yes :=
  documented_iff check_395b168e7eb3_46 e
example : tests check_395b168e7eb3_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e268f02aba
原文节选
第四十七条（节选）　违反本条例第三十二条规定，快递服务组织擅自中止、终止快递服务的，由邮政管理部门责令限期改正；逾期不改正的，可以处五千元以上二万元以下罚款。
责令事项及前提核对
-/
def check_395b168e7eb3_47 : Rule :=
  ⟨"违反本条例第三十二条规定，快递服务组织擅自中止、终止快递服务的", "由邮政管理部门责令限期改正", .rectify⟩
theorem rule_395b168e7eb3_47 (e : Evidence) :
    inspectCase check_395b168e7eb3_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_395b168e7eb3_47.situation = .yes ∧ e.responseScope check_395b168e7eb3_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_395b168e7eb3_47.branch e = .yes ∧
    e.record check_395b168e7eb3_47.branch check_395b168e7eb3_47.response = .yes :=
  documented_iff check_395b168e7eb3_47 e
example : tests check_395b168e7eb3_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e268f02aba
原文节选
第四十八条（节选）　违反本条例第三十三条第二项规定，快递服务组织及其从业人员串通操纵市场价格，损害其他快递企业或者用户的合法权益的，由价格主管部门依法处罚。
处罚条件及认定核对
-/
def check_395b168e7eb3_48 : Rule :=
  ⟨"违反本条例第三十三条第二项规定，快递服务组织及其从业人员串通操纵市场价格，损害其他快递企业或者用户的合法权益的", "由价格主管部门依法处罚", .impose⟩
theorem rule_395b168e7eb3_48 (e : Evidence) :
    inspectCase check_395b168e7eb3_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_395b168e7eb3_48.situation = .yes ∧ e.responseScope check_395b168e7eb3_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_395b168e7eb3_48.branch e = .yes ∧
    e.record check_395b168e7eb3_48.branch check_395b168e7eb3_48.response = .yes :=
  documented_iff check_395b168e7eb3_48 e
example : tests check_395b168e7eb3_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e268f02aba
原文节选
第四十九条（节选）　违反本条例第三十七条第二款规定，邮政企业、快递企业未按照规定向邮政管理部门报告有关情况的，由邮政管理部门责令限期改正；逾期不改正的，处二千元以上五千元以下罚款。
责令事项及前提核对
-/
def check_395b168e7eb3_49 : Rule :=
  ⟨"违反本条例第三十七条第二款规定，邮政企业、快递企业未按照规定向邮政管理部门报告有关情况的", "由邮政管理部门责令限期改正", .rectify⟩
theorem rule_395b168e7eb3_49 (e : Evidence) :
    inspectCase check_395b168e7eb3_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_395b168e7eb3_49.situation = .yes ∧ e.responseScope check_395b168e7eb3_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_395b168e7eb3_49.branch e = .yes ∧
    e.record check_395b168e7eb3_49.branch check_395b168e7eb3_49.response = .yes :=
  documented_iff check_395b168e7eb3_49 e
example : tests check_395b168e7eb3_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e268f02aba
原文节选
第五十条（节选）　违反本条例第三十九条第二款规定，违法生产、销售已经实行监制的邮政用品用具，伪造、冒用他人的邮政用品用具生产监制证书的，由邮政管理部门责令改正，处一万元以下罚款；有违法所得的，没收违法所得，并处一万元以上三万元以下罚款。
责令事项及前提核对
-/
def check_395b168e7eb3_50 : Rule :=
  ⟨"违反本条例第三十九条第二款规定，违法生产、销售已经实行监制的邮政用品用具，伪造、冒用他人的邮政用品用具生产监制证书的", "由邮政管理部门责令改正，处一万元以下罚款", .rectify⟩
theorem rule_395b168e7eb3_50 (e : Evidence) :
    inspectCase check_395b168e7eb3_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_395b168e7eb3_50.situation = .yes ∧ e.responseScope check_395b168e7eb3_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_395b168e7eb3_50.branch e = .yes ∧
    e.record check_395b168e7eb3_50.branch check_395b168e7eb3_50.response = .yes :=
  documented_iff check_395b168e7eb3_50 e
example : tests check_395b168e7eb3_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区钟乳石资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b4c7dbfa13a5
原文节选
第二十一条（节选）　违反本条例第四条规定，侵占、破坏或者擅自开采钟乳石的，由县级以上自然资源主管部门责令停止违法行为、赔偿损失，没收采出的钟乳石和违法所得，可以并处二千元以上十万元以下的罚款；构成犯罪的，依法追究刑事责任。
责令事项及前提核对
-/
def check_411729dea105_21 : Rule :=
  ⟨"违反本条例第四条规定，侵占、破坏或者擅自开采钟乳石的", "由县级以上自然资源主管部门责令停止违法行为、赔偿损失，没收采出的钟乳石和违法所得，可以并处二千元以上十万元以下的罚款", .rectify⟩
theorem rule_411729dea105_21 (e : Evidence) :
    inspectCase check_411729dea105_21 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_411729dea105_21.situation = .yes ∧ e.responseScope check_411729dea105_21.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_411729dea105_21.branch e = .yes ∧
    e.record check_411729dea105_21.branch check_411729dea105_21.response = .yes :=
  documented_iff check_411729dea105_21 e
example : tests check_411729dea105_21 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区钟乳石资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b4c7dbfa13a5
原文节选
第二十二条（节选）　违反本条例第七条规定，未取得采矿许可证擅自采集钟乳石的，由县级以上自然资源主管部门责令停止采集、赔偿损失，没收采出的钟乳石；情节严重的，可以并处二千元以上十万元以下的罚款。
责令事项及前提核对
-/
def check_411729dea105_22 : Rule :=
  ⟨"违反本条例第七条规定，未取得采矿许可证擅自采集钟乳石的", "由县级以上自然资源主管部门责令停止采集、赔偿损失，没收采出的钟乳石", .rectify⟩
theorem rule_411729dea105_22 (e : Evidence) :
    inspectCase check_411729dea105_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_411729dea105_22.situation = .yes ∧ e.responseScope check_411729dea105_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_411729dea105_22.branch e = .yes ∧
    e.record check_411729dea105_22.branch check_411729dea105_22.response = .yes :=
  documented_iff check_411729dea105_22 e
example : tests check_411729dea105_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区钟乳石资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b4c7dbfa13a5
原文节选
第二十三条（节选）　违反本条例第八条第二款规定，出售钟乳石样品的，由县级以上自然资源主管部门没收违法所得，可以并处一万元以下的罚款。
处罚条件及认定核对
-/
def check_411729dea105_23 : Rule :=
  ⟨"违反本条例第八条第二款规定，出售钟乳石样品的", "由县级以上自然资源主管部门没收违法所得，可以并处一万元以下的罚款", .impose⟩
theorem rule_411729dea105_23 (e : Evidence) :
    inspectCase check_411729dea105_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_411729dea105_23.situation = .yes ∧ e.responseScope check_411729dea105_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_411729dea105_23.branch e = .yes ∧
    e.record check_411729dea105_23.branch check_411729dea105_23.response = .yes :=
  documented_iff check_411729dea105_23 e
example : tests check_411729dea105_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区钟乳石资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b4c7dbfa13a5
原文节选
第二十六条（节选）　违反本条例第十四条第二款规定，采集钟乳石的类型、数量、具体位置未经核准的，由县级以上自然资源主管部门责令停止采集，可以并处一千元以上五万元以下的罚款。
责令事项及前提核对
-/
def check_411729dea105_26 : Rule :=
  ⟨"违反本条例第十四条第二款规定，采集钟乳石的类型、数量、具体位置未经核准的", "由县级以上自然资源主管部门责令停止采集，可以并处一千元以上五万元以下的罚款", .rectify⟩
theorem rule_411729dea105_26 (e : Evidence) :
    inspectCase check_411729dea105_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_411729dea105_26.situation = .yes ∧ e.responseScope check_411729dea105_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_411729dea105_26.branch e = .yes ∧
    e.record check_411729dea105_26.branch check_411729dea105_26.response = .yes :=
  documented_iff check_411729dea105_26 e
example : tests check_411729dea105_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区钟乳石资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b4c7dbfa13a5
原文节选
第二十八条（节选）　钟乳石经营者违反本条例第十八条第二款、第四款规定，未在其经营的钟乳石上标明来源、采集的时间、地点和钟乳石类型、未随附该钟乳石采集人依法取得的采矿许可证复印件或者未将本条例施行前已采集的钟乳石的有关资料报送当地县级以上自然资源主管部门登记、造册的，由县级以上市场监督管理部门没收钟乳石和违法所得，可以并处货值一倍以下的罚款。
处罚条件及认定核对
-/
def check_411729dea105_28 : Rule :=
  ⟨"钟乳石经营者违反本条例第十八条第二款、第四款规定，未在其经营的钟乳石上标明来源、采集的时间、地点和钟乳石类型、未随附该钟乳石采集人依法取得的采矿许可证复印件或者未将本条例施行前已采集的钟乳石的有关资料报送当地县级以上自然资源主管部门登记、造册的", "由县级以上市场监督管理部门没收钟乳石和违法所得，可以并处货值一倍以下的罚款", .impose⟩
theorem rule_411729dea105_28 (e : Evidence) :
    inspectCase check_411729dea105_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_411729dea105_28.situation = .yes ∧ e.responseScope check_411729dea105_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_411729dea105_28.branch e = .yes ∧
    e.record check_411729dea105_28.branch check_411729dea105_28.response = .yes :=
  documented_iff check_411729dea105_28 e
example : tests check_411729dea105_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区钟乳石资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b4c7dbfa13a5
原文节选
第三十一条（节选）　负责钟乳石资源保护监督工作的国家工作人员和其他有关国家工作人员徇私舞弊、滥用职权或者玩忽职守，违反本条例规定批准开发、采集钟乳石资源和颁发采矿许可证，或者对违法开发、采集行为不依法予以制止、处罚，尚未构成犯罪的，依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_411729dea105_31 : Rule :=
  ⟨"负责钟乳石资源保护监督工作的国家工作人员和其他有关国家工作人员徇私舞弊、滥用职权或者玩忽职守，违反本条例规定批准开发、采集钟乳石资源和颁发采矿许可证，或者对违法开发、采集行为不依法予以制止、处罚，尚未构成犯罪的", "依法给予处分", .discipline⟩
theorem rule_411729dea105_31 (e : Evidence) :
    inspectCase check_411729dea105_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_411729dea105_31.situation = .yes ∧ e.responseScope check_411729dea105_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_411729dea105_31.branch e = .yes ∧
    e.record check_411729dea105_31.branch check_411729dea105_31.response = .yes :=
  documented_iff check_411729dea105_31 e
example : tests check_411729dea105_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb330acd4ef0
原文节选
第五十一条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_2defe9659d0d_51 : Rule :=
  ⟨"违反本条例规定，法律、行政法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_2defe9659d0d_51 (e : Evidence) :
    inspectCase check_2defe9659d0d_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2defe9659d0d_51.situation = .yes ∧ e.responseScope check_2defe9659d0d_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2defe9659d0d_51.branch e = .yes ∧
    e.record check_2defe9659d0d_51.branch check_2defe9659d0d_51.response = .yes :=
  documented_iff check_2defe9659d0d_51 e
example : tests check_2defe9659d0d_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb330acd4ef0
原文节选
第五十三条（节选）　违反本条例第二十七条第一款规定的，由县级以上人民政府住房和城乡建设、自然资源、城市管理、生态环境等主管部门按照管理权限责令停止施工作业，采取必要的安全保护措施，对单位可以处三万元以下的罚款，对个人可以处一千元以下的罚款。
责令事项及前提核对
-/
def check_2defe9659d0d_53 : Rule :=
  ⟨"违反本条例第二十七条第一款规定的", "由县级以上人民政府住房和城乡建设、自然资源、城市管理、生态环境等主管部门按照管理权限责令停止施工作业，采取必要的安全保护措施，对单位可以处三万元以下的罚款，对个人可以处一千元以下的罚款", .rectify⟩
theorem rule_2defe9659d0d_53 (e : Evidence) :
    inspectCase check_2defe9659d0d_53 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2defe9659d0d_53.situation = .yes ∧ e.responseScope check_2defe9659d0d_53.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2defe9659d0d_53.branch e = .yes ∧
    e.record check_2defe9659d0d_53.branch check_2defe9659d0d_53.response = .yes :=
  documented_iff check_2defe9659d0d_53 e
example : tests check_2defe9659d0d_53 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb330acd4ef0
原文节选
第五十四条（节选）　违反本条例第三十条、第三十一条第二款规定的，由县级以上人民政府自然资源、住房和城乡建设、水利、市场监管等主管部门按照管理权限责令停止违法行为、恢复原状，可以处十万元以下的罚款。
责令事项及前提核对
-/
def check_2defe9659d0d_54 : Rule :=
  ⟨"违反本条例第三十条、第三十一条第二款规定的", "由县级以上人民政府自然资源、住房和城乡建设、水利、市场监管等主管部门按照管理权限责令停止违法行为、恢复原状，可以处十万元以下的罚款", .rectify⟩
theorem rule_2defe9659d0d_54 (e : Evidence) :
    inspectCase check_2defe9659d0d_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2defe9659d0d_54.situation = .yes ∧ e.responseScope check_2defe9659d0d_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2defe9659d0d_54.branch e = .yes ∧
    e.record check_2defe9659d0d_54.branch check_2defe9659d0d_54.response = .yes :=
  documented_iff check_2defe9659d0d_54 e
example : tests check_2defe9659d0d_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb330acd4ef0
原文节选
第五十六条（节选）　铁路运输企业未依法履行安全管理职责和企业安全生产主体责任的，由铁路监督管理机构责令改正；对直接负责的主管人员和其他直接责任人员，可以建议其上级主管单位依法给予处分；构成犯罪的，依法追究刑事责任。
责令事项及前提核对
-/
def check_2defe9659d0d_56 : Rule :=
  ⟨"铁路运输企业未依法履行安全管理职责和企业安全生产主体责任的", "由铁路监督管理机构责令改正", .rectify⟩
theorem rule_2defe9659d0d_56 (e : Evidence) :
    inspectCase check_2defe9659d0d_56 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2defe9659d0d_56.situation = .yes ∧ e.responseScope check_2defe9659d0d_56.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2defe9659d0d_56.branch e = .yes ∧
    e.record check_2defe9659d0d_56.branch check_2defe9659d0d_56.response = .yes :=
  documented_iff check_2defe9659d0d_56 e
example : tests check_2defe9659d0d_56 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb137234a5d8b
原文节选
第五十一条（节选）　违反本条例第十五条第一款规定，未建设专用地震监测台网或者未设置强震动监测设施的，由县级以上人民政府地震工作主管部门责令限期改正；逾期不改正的，处二万元以上二十万元以下的罚款。
责令事项及前提核对
-/
def check_1bc0869c33b6_51 : Rule :=
  ⟨"违反本条例第十五条第一款规定，未建设专用地震监测台网或者未设置强震动监测设施的", "由县级以上人民政府地震工作主管部门责令限期改正", .rectify⟩
theorem rule_1bc0869c33b6_51 (e : Evidence) :
    inspectCase check_1bc0869c33b6_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1bc0869c33b6_51.situation = .yes ∧ e.responseScope check_1bc0869c33b6_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1bc0869c33b6_51.branch e = .yes ∧
    e.record check_1bc0869c33b6_51.branch check_1bc0869c33b6_51.response = .yes :=
  documented_iff check_1bc0869c33b6_51 e
example : tests check_1bc0869c33b6_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb137234a5d8b
原文节选
第五十四条（节选）　违反本条例第二十三条第一款规定，建设工程未依法进行地震安全性评价，或者未按照经审定的地震安全性评价报告所确定的抗震设防要求进行抗震设防的，由县级以上人民政府地震工作主管部门责令限期改正；逾期不改正的，处三万元以上三十万元以下的罚款。
责令事项及前提核对
-/
def check_1bc0869c33b6_54 : Rule :=
  ⟨"违反本条例第二十三条第一款规定，建设工程未依法进行地震安全性评价，或者未按照经审定的地震安全性评价报告所确定的抗震设防要求进行抗震设防的", "由县级以上人民政府地震工作主管部门责令限期改正", .rectify⟩
theorem rule_1bc0869c33b6_54 (e : Evidence) :
    inspectCase check_1bc0869c33b6_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1bc0869c33b6_54.situation = .yes ∧ e.responseScope check_1bc0869c33b6_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1bc0869c33b6_54.branch e = .yes ∧
    e.record check_1bc0869c33b6_54.branch check_1bc0869c33b6_54.response = .yes :=
  documented_iff check_1bc0869c33b6_54 e
example : tests check_1bc0869c33b6_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb4b372ae1
原文节选
第四十八条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_f7666d3403b1_48 : Rule :=
  ⟨"违反本条例规定的行为，法律、行政法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_f7666d3403b1_48 (e : Evidence) :
    inspectCase check_f7666d3403b1_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f7666d3403b1_48.situation = .yes ∧ e.responseScope check_f7666d3403b1_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f7666d3403b1_48.branch e = .yes ∧
    e.record check_f7666d3403b1_48.branch check_f7666d3403b1_48.response = .yes :=
  documented_iff check_f7666d3403b1_48 e
example : tests check_f7666d3403b1_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb4b372ae1
原文节选
第五十一条（节选）　侵占、破坏已列入非物质文化遗产代表性项目名录项目相关资料、实物、建（构）筑物、场所的，依法承担民事责任，并由县级以上人民政府文化主管部门处二千元以上二万元以下罚款；情节严重的，处二万元以上十万元以下罚款；有违法所得的，没收违法所得。
追责前提及认定核对
-/
def check_f7666d3403b1_51 : Rule :=
  ⟨"侵占、破坏已列入非物质文化遗产代表性项目名录项目相关资料、实物、建（构）筑物、场所的", "依法承担民事责任，并由县级以上人民政府文化主管部门处二千元以上二万元以下罚款", .liability⟩
theorem rule_f7666d3403b1_51 (e : Evidence) :
    inspectCase check_f7666d3403b1_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f7666d3403b1_51.situation = .yes ∧ e.responseScope check_f7666d3403b1_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f7666d3403b1_51.branch e = .yes ∧
    e.record check_f7666d3403b1_51.branch check_f7666d3403b1_51.response = .yes :=
  documented_iff check_f7666d3403b1_51 e
example : tests check_f7666d3403b1_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e9d053b25b9a
原文节选
第五十七条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_716111822760_57 : Rule :=
  ⟨"违反本条例规定的行为，法律、行政法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_716111822760_57 (e : Evidence) :
    inspectCase check_716111822760_57 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_716111822760_57.situation = .yes ∧ e.responseScope check_716111822760_57.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_716111822760_57.branch e = .yes ∧
    e.record check_716111822760_57.branch check_716111822760_57.response = .yes :=
  documented_iff check_716111822760_57 e
example : tests check_716111822760_57 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a8fef0970
原文节选
第十八条（节选）　违反本条例第六条第一项规定，窃电行为不构成犯罪的，由县级以上人民政府电力管理部门责令停止违法行为，追缴电费，并处应交电费一倍以上五倍以下的罚款。
责令事项及前提核对
-/
def check_e38e2c5daf31_18 : Rule :=
  ⟨"违反本条例第六条第一项规定，窃电行为不构成犯罪的", "由县级以上人民政府电力管理部门责令停止违法行为，追缴电费，并处应交电费一倍以上五倍以下的罚款", .rectify⟩
theorem rule_e38e2c5daf31_18 (e : Evidence) :
    inspectCase check_e38e2c5daf31_18 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e38e2c5daf31_18.situation = .yes ∧ e.responseScope check_e38e2c5daf31_18.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e38e2c5daf31_18.branch e = .yes ∧
    e.record check_e38e2c5daf31_18.branch check_e38e2c5daf31_18.response = .yes :=
  documented_iff check_e38e2c5daf31_18 e
example : tests check_e38e2c5daf31_18 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a8fef0970
原文节选
第二十条（节选）　违反本条例第六条第三项规定，生产、销售或者提供窃电装置的，由县级以上人民政府电力管理部门或者工商行政管理部门按照各自权限责令停止违法行为，没收违法所得、窃电装置和生产窃电装置的设备，并处一万元以上五万元以下的罚款；构成犯罪的，依法追究刑事责任。
责令事项及前提核对
-/
def check_e38e2c5daf31_20 : Rule :=
  ⟨"违反本条例第六条第三项规定，生产、销售或者提供窃电装置的", "由县级以上人民政府电力管理部门或者工商行政管理部门按照各自权限责令停止违法行为，没收违法所得、窃电装置和生产窃电装置的设备，并处一万元以上五万元以下的罚款", .rectify⟩
theorem rule_e38e2c5daf31_20 (e : Evidence) :
    inspectCase check_e38e2c5daf31_20 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e38e2c5daf31_20.situation = .yes ∧ e.responseScope check_e38e2c5daf31_20.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e38e2c5daf31_20.branch e = .yes ∧
    e.record check_e38e2c5daf31_20.branch check_e38e2c5daf31_20.response = .yes :=
  documented_iff check_e38e2c5daf31_20 e
example : tests check_e38e2c5daf31_20 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a8fef0970
原文节选
第二十三条（节选）　供电企业及其用电检查人员违反本条例规定，非法中止供电、未按时恢复供电或者有其他违法行使职权的，由县级以上人民政府电力管理部门责令改正；造成民事损害的，依法承担民事责任；构成犯罪的，依法追究刑事责任。
责令事项及前提核对
-/
def check_e38e2c5daf31_23 : Rule :=
  ⟨"供电企业及其用电检查人员违反本条例规定，非法中止供电、未按时恢复供电或者有其他违法行使职权的", "由县级以上人民政府电力管理部门责令改正", .rectify⟩
theorem rule_e38e2c5daf31_23 (e : Evidence) :
    inspectCase check_e38e2c5daf31_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e38e2c5daf31_23.situation = .yes ∧ e.responseScope check_e38e2c5daf31_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e38e2c5daf31_23.branch e = .yes ∧
    e.record check_e38e2c5daf31_23.branch check_e38e2c5daf31_23.response = .yes :=
  documented_iff check_e38e2c5daf31_23 e
example : tests check_e38e2c5daf31_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a8fef0970
原文节选
第二十四条（节选）　电力管理部门和有关行政管理部门的工作人员在查处窃电行为工作中玩忽职守、滥用职权、徇私舞弊的，对直接负责的主管人员和其他直接责任人员由有关部门依法给予行政处分；造成民事损害的，依法承担民事责任；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_e38e2c5daf31_24 : Rule :=
  ⟨"电力管理部门和有关行政管理部门的工作人员在查处窃电行为工作中玩忽职守、滥用职权、徇私舞弊的", "对直接负责的主管人员和其他直接责任人员由有关部门依法给予行政处分", .discipline⟩
theorem rule_e38e2c5daf31_24 (e : Evidence) :
    inspectCase check_e38e2c5daf31_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e38e2c5daf31_24.situation = .yes ∧ e.responseScope check_e38e2c5daf31_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e38e2c5daf31_24.branch e = .yes ∧
    e.record check_e38e2c5daf31_24.branch check_e38e2c5daf31_24.response = .yes :=
  documented_iff check_e38e2c5daf31_24 e
example : tests check_e38e2c5daf31_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a17666aa50f60
原文节选
第四十六条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_7fb4ee274020_46 : Rule :=
  ⟨"违反本条例规定的行为，法律、行政法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_7fb4ee274020_46 (e : Evidence) :
    inspectCase check_7fb4ee274020_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7fb4ee274020_46.situation = .yes ∧ e.responseScope check_7fb4ee274020_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7fb4ee274020_46.branch e = .yes ∧
    e.record check_7fb4ee274020_46.branch check_7fb4ee274020_46.response = .yes :=
  documented_iff check_7fb4ee274020_46 e
example : tests check_7fb4ee274020_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a17666aa50f60
原文节选
第四十七条（节选）　有关国家机关、人民团体及其工作人员在预防未成年人犯罪工作中滥用职权、玩忽职守、徇私舞弊的，由主管机关或者所在单位对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_7fb4ee274020_47 : Rule :=
  ⟨"有关国家机关、人民团体及其工作人员在预防未成年人犯罪工作中滥用职权、玩忽职守、徇私舞弊的", "由主管机关或者所在单位对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_7fb4ee274020_47 (e : Evidence) :
    inspectCase check_7fb4ee274020_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7fb4ee274020_47.situation = .yes ∧ e.responseScope check_7fb4ee274020_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7fb4ee274020_47.branch e = .yes ∧
    e.record check_7fb4ee274020_47.branch check_7fb4ee274020_47.response = .yes :=
  documented_iff check_7fb4ee274020_47 e
example : tests check_7fb4ee274020_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5aac2252c2b
原文节选
第三十七条（节选）　违反本条例的行为，法律、行政法规已有处罚规定的，从其规定；法律、行政法规没有规定的，依照本条例的规定处理。
处理依据转引核对
-/
def check_ad85c9b891b0_37 : Rule :=
  ⟨"违反本条例的行为，法律、行政法规已有处罚规定的", "从其规定", .refer⟩
theorem rule_ad85c9b891b0_37 (e : Evidence) :
    inspectCase check_ad85c9b891b0_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ad85c9b891b0_37.situation = .yes ∧ e.responseScope check_ad85c9b891b0_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ad85c9b891b0_37.branch e = .yes ∧
    e.record check_ad85c9b891b0_37.branch check_ad85c9b891b0_37.response = .yes :=
  documented_iff check_ad85c9b891b0_37 e
example : tests check_ad85c9b891b0_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5aac2252c2b
原文节选
第四十三条（节选）　在城市规划区范围内，违反本条例第二十九条、第三十条规定，砍伐、擅自移植、损坏古树名木和风景林木的，由风景名胜区行政主管部门或者有关主管部门责令停止违法行为、赔偿损失，可并处1000元以上5000元以下罚款。
责令事项及前提核对
-/
def check_ad85c9b891b0_43 : Rule :=
  ⟨"在城市规划区范围内，违反本条例第二十九条、第三十条规定，砍伐、擅自移植、损坏古树名木和风景林木的", "由风景名胜区行政主管部门或者有关主管部门责令停止违法行为、赔偿损失，可并处1000元以上5000元以下罚款", .rectify⟩
theorem rule_ad85c9b891b0_43 (e : Evidence) :
    inspectCase check_ad85c9b891b0_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ad85c9b891b0_43.situation = .yes ∧ e.responseScope check_ad85c9b891b0_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ad85c9b891b0_43.branch e = .yes ∧
    e.record check_ad85c9b891b0_43.branch check_ad85c9b891b0_43.response = .yes :=
  documented_iff check_ad85c9b891b0_43 e
example : tests check_ad85c9b891b0_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5aac2252c2b
原文节选
第四十六条（节选）　造成损失的，赔偿损失。
赔偿和致损归属核对
-/
def check_ad85c9b891b0_46 : Rule :=
  ⟨"造成损失的", "赔偿损失", .compensate⟩
theorem rule_ad85c9b891b0_46 (e : Evidence) :
    inspectCase check_ad85c9b891b0_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ad85c9b891b0_46.situation = .yes ∧ e.responseScope check_ad85c9b891b0_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ad85c9b891b0_46.branch e = .yes ∧
    e.record check_ad85c9b891b0_46.branch check_ad85c9b891b0_46.response = .yes :=
  documented_iff check_ad85c9b891b0_46 e
example : tests check_ad85c9b891b0_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《广西壮族自治区食品小作坊小餐饮和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b6f0f70171b72115b10037
原文节选
第三十六条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_a5651f64cedf_36 : Rule :=
  ⟨"违反本条例规定，法律、行政法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_a5651f64cedf_36 (e : Evidence) :
    inspectCase check_a5651f64cedf_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a5651f64cedf_36.situation = .yes ∧ e.responseScope check_a5651f64cedf_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a5651f64cedf_36.branch e = .yes ∧
    e.record check_a5651f64cedf_36.branch check_a5651f64cedf_36.response = .yes :=
  documented_iff check_a5651f64cedf_36 e
example : tests check_a5651f64cedf_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b074713004530
原文节选
第三十七条（节选）　违反国家财政、财务制度，挪用、截留财政用于高新技术及其产业化经费的，依照国务院有关财政违法行为处罚处分的规定予以处理；构成犯罪的，依法追究刑事责任。
处理依据转引核对
-/
def check_11b5f0992d8d_37 : Rule :=
  ⟨"违反国家财政、财务制度，挪用、截留财政用于高新技术及其产业化经费的", "依照国务院有关财政违法行为处罚处分的规定予以处理", .refer⟩
theorem rule_11b5f0992d8d_37 (e : Evidence) :
    inspectCase check_11b5f0992d8d_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_11b5f0992d8d_37.situation = .yes ∧ e.responseScope check_11b5f0992d8d_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_11b5f0992d8d_37.branch e = .yes ∧
    e.record check_11b5f0992d8d_37.branch check_11b5f0992d8d_37.response = .yes :=
  documented_iff check_11b5f0992d8d_37 e
example : tests check_11b5f0992d8d_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b074713004530
原文节选
第三十八条（节选）　各级行政管理部门和其他有关部门的工作人员，滥用职权，玩忽职守，徇私舞弊，以权谋私，受贿索贿，侵犯高新区内的企业和科技人员合法权益的，依照管理权限和程序，由其所在单位或者上级主管部门、监察机关依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_11b5f0992d8d_38 : Rule :=
  ⟨"各级行政管理部门和其他有关部门的工作人员，滥用职权，玩忽职守，徇私舞弊，以权谋私，受贿索贿，侵犯高新区内的企业和科技人员合法权益的", "依照管理权限和程序，由其所在单位或者上级主管部门、监察机关依法给予处分", .discipline⟩
theorem rule_11b5f0992d8d_38 (e : Evidence) :
    inspectCase check_11b5f0992d8d_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_11b5f0992d8d_38.situation = .yes ∧ e.responseScope check_11b5f0992d8d_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_11b5f0992d8d_38.branch e = .yes ∧
    e.record check_11b5f0992d8d_38.branch check_11b5f0992d8d_38.response = .yes :=
  documented_iff check_11b5f0992d8d_38 e
example : tests check_11b5f0992d8d_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c5a17050065
原文节选
第四十二条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_a940fc36abe8_42 : Rule :=
  ⟨"违反本条例规定的行为，法律、法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_a940fc36abe8_42 (e : Evidence) :
    inspectCase check_a940fc36abe8_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a940fc36abe8_42.situation = .yes ∧ e.responseScope check_a940fc36abe8_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a940fc36abe8_42.branch e = .yes ∧
    e.record check_a940fc36abe8_42.branch check_a940fc36abe8_42.response = .yes :=
  documented_iff check_a940fc36abe8_42 e
example : tests check_a940fc36abe8_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
