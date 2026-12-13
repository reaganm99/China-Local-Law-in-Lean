import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《西安市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e54c1a5b37c7a
原文节选
第四十二条（节选）　违反本条例第三十一条第一款规定，举办单位随意变更会展活动地点、时间、内容或者扩大举办规模的，由公安机关按照《大型群众性活动安全管理条例》规定予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_e3e6db7db8c6_42 : Rule :=
  ⟨"违反本条例第三十一条第一款规定，举办单位随意变更会展活动地点、时间、内容或者扩大举办规模的", "由公安机关按照《大型群众性活动安全管理条例》规定予以处罚", .impose⟩
theorem rule_e3e6db7db8c6_42 (e : Evidence) :
    inspectCase check_e3e6db7db8c6_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e3e6db7db8c6_42.situation = .yes ∧ e.responseScope check_e3e6db7db8c6_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e3e6db7db8c6_42.branch e = .yes ∧
    e.record check_e3e6db7db8c6_42.branch check_e3e6db7db8c6_42.response = .yes :=
  documented_iff check_e3e6db7db8c6_42 e
example : tests check_e3e6db7db8c6_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《西安市体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f79add58a5ca3
原文节选
第十六条（节选）　行政管理部门及其工作人员违法行为造成体育活动的经营者损失的，体育活动的经营者有权要求赔偿，并有权向有关主管部门检举、控告。
明示条件分句·赔偿和致损归属核对
-/
def check_70f79fc066e5_16 : Rule :=
  ⟨"行政管理部门及其工作人员违法行为造成体育活动的经营者损失的", "体育活动的经营者有权要求赔偿，并有权向有关主管部门检举、控告", .compensate⟩
theorem rule_70f79fc066e5_16 (e : Evidence) :
    inspectCase check_70f79fc066e5_16 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_70f79fc066e5_16.situation = .yes ∧ e.responseScope check_70f79fc066e5_16.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_70f79fc066e5_16.branch e = .yes ∧
    e.record check_70f79fc066e5_16.branch check_70f79fc066e5_16.response = .yes :=
  documented_iff check_70f79fc066e5_16 e
example : tests check_70f79fc066e5_16 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《西安市体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f79add58a5ca3
原文节选
第二十六条（节选）　体育活动的经营者违反工商、税务、公安、卫生、环保等法律法规的，由有关行政管理部门依法实施行政处罚。
明示条件分句·处罚条件及认定核对
-/
def check_70f79fc066e5_26 : Rule :=
  ⟨"体育活动的经营者违反工商、税务、公安、卫生、环保等法律法规的", "由有关行政管理部门依法实施行政处罚", .impose⟩
theorem rule_70f79fc066e5_26 (e : Evidence) :
    inspectCase check_70f79fc066e5_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_70f79fc066e5_26.situation = .yes ∧ e.responseScope check_70f79fc066e5_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_70f79fc066e5_26.branch e = .yes ∧
    e.record check_70f79fc066e5_26.branch check_70f79fc066e5_26.response = .yes :=
  documented_iff check_70f79fc066e5_26 e
example : tests check_70f79fc066e5_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《西安市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ff720e129c
原文节选
第六十二条（节选）　对拒绝、阻挠公园管理工作人员依法执行职务，应当给予治安处罚的，依照《中华人民共和国治安管理处罚法》处罚。
明示条件分句·处理依据转引核对
-/
def check_429505fb179b_62 : Rule :=
  ⟨"对拒绝、阻挠公园管理工作人员依法执行职务，应当给予治安处罚的", "依照《中华人民共和国治安管理处罚法》处罚", .refer⟩
theorem rule_429505fb179b_62 (e : Evidence) :
    inspectCase check_429505fb179b_62 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_429505fb179b_62.situation = .yes ∧ e.responseScope check_429505fb179b_62.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_429505fb179b_62.branch e = .yes ∧
    e.record check_429505fb179b_62.branch check_429505fb179b_62.response = .yes :=
  documented_iff check_429505fb179b_62 e
example : tests check_429505fb179b_62 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《西安市周丰镐、秦阿房宫、汉长安城和唐大明宫遗址保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ffa476af922c4
原文节选
第二十六条（节选）　单位或者组织违反本条例规定的，除给予行政处罚外，对直接负责的主管人员和其他直接责任人员依法给予处分。
明示条件分句·处罚条件及认定核对
-/
def check_ae25c5f531da_26 : Rule :=
  ⟨"单位或者组织违反本条例规定的", "除给予行政处罚外，对直接负责的主管人员和其他直接责任人员依法给予处分", .impose⟩
theorem rule_ae25c5f531da_26 (e : Evidence) :
    inspectCase check_ae25c5f531da_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ae25c5f531da_26.situation = .yes ∧ e.responseScope check_ae25c5f531da_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ae25c5f531da_26.branch e = .yes ∧
    e.record check_ae25c5f531da_26.branch check_ae25c5f531da_26.response = .yes :=
  documented_iff check_ae25c5f531da_26 e
example : tests check_ae25c5f531da_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《西安市城市房屋租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f794a88c443da
原文节选
第三十五条（节选）　违反本条例第六条、第三十一条第二款规定，出租、转租房屋未办理登记手续的，责令限期补办登记手续，没收违法所得，并处以警告、违法所得百分之十至百分之三十的罚款。
明示条件分句·处罚条件及认定核对
-/
def check_43c3ff0b4ddb_35 : Rule :=
  ⟨"违反本条例第六条、第三十一条第二款规定，出租、转租房屋未办理登记手续的", "责令限期补办登记手续，没收违法所得，并处以警告、违法所得百分之十至百分之三十的罚款", .impose⟩
theorem rule_43c3ff0b4ddb_35 (e : Evidence) :
    inspectCase check_43c3ff0b4ddb_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_43c3ff0b4ddb_35.situation = .yes ∧ e.responseScope check_43c3ff0b4ddb_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_43c3ff0b4ddb_35.branch e = .yes ∧
    e.record check_43c3ff0b4ddb_35.branch check_43c3ff0b4ddb_35.response = .yes :=
  documented_iff check_43c3ff0b4ddb_35 e
example : tests check_43c3ff0b4ddb_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《西安市城市房屋租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f794a88c443da
原文节选
第三十六条（节选）　违反本条例第八条规定出租房屋的，除责令停止出租外，没收违法所得，并处警告或者违法所得一倍以下的罚款。
明示条件分句·处罚条件及认定核对
-/
def check_43c3ff0b4ddb_36 : Rule :=
  ⟨"违反本条例第八条规定出租房屋的", "除责令停止出租外，没收违法所得，并处警告或者违法所得一倍以下的罚款", .impose⟩
theorem rule_43c3ff0b4ddb_36 (e : Evidence) :
    inspectCase check_43c3ff0b4ddb_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_43c3ff0b4ddb_36.situation = .yes ∧ e.responseScope check_43c3ff0b4ddb_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_43c3ff0b4ddb_36.branch e = .yes ∧
    e.record check_43c3ff0b4ddb_36.branch check_43c3ff0b4ddb_36.response = .yes :=
  documented_iff check_43c3ff0b4ddb_36 e
example : tests check_43c3ff0b4ddb_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《西安市城市饮用水源污染防治管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970646cb240b
原文节选
第三十七条（节选）　违反本条例造成财产损失、人身伤害的，应当予以赔偿。
明示条件分句·赔偿和致损归属核对
-/
def check_db0e6432d667_37 : Rule :=
  ⟨"违反本条例造成财产损失、人身伤害的", "应当予以赔偿", .compensate⟩
theorem rule_db0e6432d667_37 (e : Evidence) :
    inspectCase check_db0e6432d667_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_db0e6432d667_37.situation = .yes ∧ e.responseScope check_db0e6432d667_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_db0e6432d667_37.branch e = .yes ∧
    e.record check_db0e6432d667_37.branch check_db0e6432d667_37.response = .yes :=
  documented_iff check_db0e6432d667_37 e
example : tests check_db0e6432d667_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《西安市城市饮用水源污染防治管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970646cb240b
原文节选
第三十八条（节选）　对造成一般或者较大水污染事故的，按照水污染事故造成的直接损失的百分之二十计算罚款；
明示条件分句·处罚条件及认定核对
-/
def check_db0e6432d667_38 : Rule :=
  ⟨"对造成一般或者较大水污染事故的", "按照水污染事故造成的直接损失的百分之二十计算罚款", .impose⟩
theorem rule_db0e6432d667_38 (e : Evidence) :
    inspectCase check_db0e6432d667_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_db0e6432d667_38.situation = .yes ∧ e.responseScope check_db0e6432d667_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_db0e6432d667_38.branch e = .yes ∧
    e.record check_db0e6432d667_38.branch check_db0e6432d667_38.response = .yes :=
  documented_iff check_db0e6432d667_38 e
example : tests check_db0e6432d667_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《西安市建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d663e1e278d
原文节选
第三十六条（节选）　违反本条例规定，建设工程勘察、设计单位承揽应当招标而未招标的建设工程项目勘察、设计的，责令停止勘察、设计，没收违法所得，并处合同约定勘察费、设计费一倍以下罚款。
明示条件分句·处罚条件及认定核对
-/
def check_09679902a487_36 : Rule :=
  ⟨"违反本条例规定，建设工程勘察、设计单位承揽应当招标而未招标的建设工程项目勘察、设计的", "责令停止勘察、设计，没收违法所得，并处合同约定勘察费、设计费一倍以下罚款", .impose⟩
theorem rule_09679902a487_36 (e : Evidence) :
    inspectCase check_09679902a487_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_09679902a487_36.situation = .yes ∧ e.responseScope check_09679902a487_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_09679902a487_36.branch e = .yes ∧
    e.record check_09679902a487_36.branch check_09679902a487_36.response = .yes :=
  documented_iff check_09679902a487_36 e
example : tests check_09679902a487_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《西安市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019448cc6c407fd7
原文节选
第四十八条（节选）　违反本条例第十四条第一款规定，驾驶排放检验不合格的机动车上道路行驶的，由公安机关交通管理部门处二百元罚款；
明示条件分句·处罚条件及认定核对
-/
def check_ae33cec9d551_48 : Rule :=
  ⟨"违反本条例第十四条第一款规定，驾驶排放检验不合格的机动车上道路行驶的", "由公安机关交通管理部门处二百元罚款", .impose⟩
theorem rule_ae33cec9d551_48 (e : Evidence) :
    inspectCase check_ae33cec9d551_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ae33cec9d551_48.situation = .yes ∧ e.responseScope check_ae33cec9d551_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ae33cec9d551_48.branch e = .yes ∧
    e.record check_ae33cec9d551_48.branch check_ae33cec9d551_48.response = .yes :=
  documented_iff check_ae33cec9d551_48 e
example : tests check_ae33cec9d551_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《西安市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d662aa72c93
原文节选
第三十九条（节选）　单位或者个人有第一款第三项、第四项违法行为之一的，由档案主管部门给予警告，没收违法所得，并对单位处一万元以上十万元以下罚款，对个人处五百元以上五千元以下罚款；
明示条件分句·处罚条件及认定核对
-/
def check_99e3e5a0c876_39 : Rule :=
  ⟨"单位或者个人有第一款第三项、第四项违法行为之一的", "由档案主管部门给予警告，没收违法所得，并对单位处一万元以上十万元以下罚款，对个人处五百元以上五千元以下罚款", .impose⟩
theorem rule_99e3e5a0c876_39 (e : Evidence) :
    inspectCase check_99e3e5a0c876_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_99e3e5a0c876_39.situation = .yes ∧ e.responseScope check_99e3e5a0c876_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_99e3e5a0c876_39.branch e = .yes ∧
    e.record check_99e3e5a0c876_39.branch check_99e3e5a0c876_39.response = .yes :=
  documented_iff check_99e3e5a0c876_39 e
example : tests check_99e3e5a0c876_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《西安市流动人口计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6fa847231a
原文节选
第三十一条（节选）　公安、工商、人力资源和社会保障、民政、教育、建设、房管等有关行政管理部门及其工作人员不履行流动人口计划生育管理责任的，由本级人民政府责令改正，并给予通报批评；
明示条件分句·责令事项及前提核对
-/
def check_4c967de3368c_31 : Rule :=
  ⟨"公安、工商、人力资源和社会保障、民政、教育、建设、房管等有关行政管理部门及其工作人员不履行流动人口计划生育管理责任的", "由本级人民政府责令改正，并给予通报批评", .rectify⟩
theorem rule_4c967de3368c_31 (e : Evidence) :
    inspectCase check_4c967de3368c_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4c967de3368c_31.situation = .yes ∧ e.responseScope check_4c967de3368c_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4c967de3368c_31.branch e = .yes ∧
    e.record check_4c967de3368c_31.branch check_4c967de3368c_31.response = .yes :=
  documented_iff check_4c967de3368c_31 e
example : tests check_4c967de3368c_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《西安市涉案物品价格鉴证条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79a53ee8521e
原文节选
第二十一条（节选）　价格鉴证人员徇私舞弊、弄虚作假或者挪用、损坏、调换涉案物品或泄漏有关秘密的，由价格行政管理部门对直接责任人给予警告；
明示条件分句·处罚条件及认定核对
-/
def check_c82fa09f88f7_21 : Rule :=
  ⟨"价格鉴证人员徇私舞弊、弄虚作假或者挪用、损坏、调换涉案物品或泄漏有关秘密的", "由价格行政管理部门对直接责任人给予警告", .impose⟩
theorem rule_c82fa09f88f7_21 (e : Evidence) :
    inspectCase check_c82fa09f88f7_21 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c82fa09f88f7_21.situation = .yes ∧ e.responseScope check_c82fa09f88f7_21.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c82fa09f88f7_21.branch e = .yes ∧
    e.record check_c82fa09f88f7_21.branch check_c82fa09f88f7_21.response = .yes :=
  documented_iff check_c82fa09f88f7_21 e
example : tests check_c82fa09f88f7_21 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《西安市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f24ab182a8c
原文节选
第五十二条（节选）　违反本条例第三十七条规定，燃气经营企业未及时排除安全隐患的，责令限期改正，处一万元以上十万元以下罚款。
明示条件分句·处罚条件及认定核对
-/
def check_4e370f67cd8c_52 : Rule :=
  ⟨"违反本条例第三十七条规定，燃气经营企业未及时排除安全隐患的", "责令限期改正，处一万元以上十万元以下罚款", .impose⟩
theorem rule_4e370f67cd8c_52 (e : Evidence) :
    inspectCase check_4e370f67cd8c_52 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4e370f67cd8c_52.situation = .yes ∧ e.responseScope check_4e370f67cd8c_52.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4e370f67cd8c_52.branch e = .yes ∧
    e.record check_4e370f67cd8c_52.branch check_4e370f67cd8c_52.response = .yes :=
  documented_iff check_4e370f67cd8c_52 e
example : tests check_4e370f67cd8c_52 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《西安市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79affda20685
原文节选
第四十条（节选）　统计机构、统计人员违反本条例规定，泄露公民、家庭的单项调查资料或统计调查对象的商业秘密及其他秘密，造成损害的，依法承担民事责任。
明示条件分句·追责前提及认定核对
-/
def check_96b0e35bfeda_40 : Rule :=
  ⟨"统计机构、统计人员违反本条例规定，泄露公民、家庭的单项调查资料或统计调查对象的商业秘密及其他秘密，造成损害的", "依法承担民事责任", .liability⟩
theorem rule_96b0e35bfeda_40 (e : Evidence) :
    inspectCase check_96b0e35bfeda_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_96b0e35bfeda_40.situation = .yes ∧ e.responseScope check_96b0e35bfeda_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_96b0e35bfeda_40.branch e = .yes ∧
    e.record check_96b0e35bfeda_40.branch check_96b0e35bfeda_40.response = .yes :=
  documented_iff check_96b0e35bfeda_40 e
example : tests check_96b0e35bfeda_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《西安市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33d7af9289a
原文节选
第五十六条（节选）　违反本条例第三十一条规定，未按规定要求使用公交专用道的，由公安机关交通管理部门处一百元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_7a974c3dd5b4_56 : Rule :=
  ⟨"违反本条例第三十一条规定，未按规定要求使用公交专用道的", "由公安机关交通管理部门处一百元罚款", .impose⟩
theorem rule_7a974c3dd5b4_56 (e : Evidence) :
    inspectCase check_7a974c3dd5b4_56 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7a974c3dd5b4_56.situation = .yes ∧ e.responseScope check_7a974c3dd5b4_56.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7a974c3dd5b4_56.branch e = .yes ∧
    e.record check_7a974c3dd5b4_56.branch check_7a974c3dd5b4_56.response = .yes :=
  documented_iff check_7a974c3dd5b4_56 e
example : tests check_7a974c3dd5b4_56 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《西安市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33d7af9289a
原文节选
第六十条（节选）　违反本条例第三十五条、第三十六条、第三十七条规定，机动车不按规定停放的，责令改正，处警告或者一百元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_7a974c3dd5b4_60 : Rule :=
  ⟨"违反本条例第三十五条、第三十六条、第三十七条规定，机动车不按规定停放的", "责令改正，处警告或者一百元罚款", .impose⟩
theorem rule_7a974c3dd5b4_60 (e : Evidence) :
    inspectCase check_7a974c3dd5b4_60 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7a974c3dd5b4_60.situation = .yes ∧ e.responseScope check_7a974c3dd5b4_60.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7a974c3dd5b4_60.branch e = .yes ∧
    e.record check_7a974c3dd5b4_60.branch check_7a974c3dd5b4_60.response = .yes :=
  documented_iff check_7a974c3dd5b4_60 e
example : tests check_7a974c3dd5b4_60 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《西安市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33d7af9289a
原文节选
第六十二条（节选）　违反本条例第四十七条第三款规定，对应当自行撤离现场而未撤离，影响道路通行的，公安机关交通管理部门应当责令当事人撤离现场，对驾驶人处以二百元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_7a974c3dd5b4_62 : Rule :=
  ⟨"违反本条例第四十七条第三款规定，对应当自行撤离现场而未撤离，影响道路通行的", "公安机关交通管理部门应当责令当事人撤离现场，对驾驶人处以二百元罚款", .impose⟩
theorem rule_7a974c3dd5b4_62 (e : Evidence) :
    inspectCase check_7a974c3dd5b4_62 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7a974c3dd5b4_62.situation = .yes ∧ e.responseScope check_7a974c3dd5b4_62.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7a974c3dd5b4_62.branch e = .yes ∧
    e.record check_7a974c3dd5b4_62.branch check_7a974c3dd5b4_62.response = .yes :=
  documented_iff check_7a974c3dd5b4_62 e
example : tests check_7a974c3dd5b4_62 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《西安市黑河引水系统保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019193468c0a42d6
原文节选
第三十一条（节选）　违反本条例第十七条、第十八条、第十九条规定的，由生态环境、资源规划、农业、文化旅游、卫生健康等部门按照有关法律法规的规定，依法处罚。
明示条件分句·处罚条件及认定核对
-/
def check_f1c3fa3435d7_31 : Rule :=
  ⟨"违反本条例第十七条、第十八条、第十九条规定的", "由生态环境、资源规划、农业、文化旅游、卫生健康等部门按照有关法律法规的规定，依法处罚", .impose⟩
theorem rule_f1c3fa3435d7_31 (e : Evidence) :
    inspectCase check_f1c3fa3435d7_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f1c3fa3435d7_31.situation = .yes ∧ e.responseScope check_f1c3fa3435d7_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f1c3fa3435d7_31.branch e = .yes ∧
    e.record check_f1c3fa3435d7_31.branch check_f1c3fa3435d7_31.response = .yes :=
  documented_iff check_f1c3fa3435d7_31 e
example : tests check_f1c3fa3435d7_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
