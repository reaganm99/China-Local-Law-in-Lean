import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《中国（陕西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f63da26e2469d
原文节选
第二十五条（节选）　自贸试验区应当按照国家规定开展税收政策试点改革，
依指定依据办理
-/
def check_614625c854e5_25 : Rule := ⟨.basis, "自贸试验区", "按照国家规定", "开展税收政策试点改革"⟩
theorem rule_614625c854e5_25 (e : Evidence) :
    review check_614625c854e5_25 e = .complete ↔ fulfilled check_614625c854e5_25 e :=
  complete_iff check_614625c854e5_25 e
example : tests check_614625c854e5_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《中国（陕西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f63da26e2469d
原文节选
第五十九条（节选）　对接受自贸试验区有关单位和组织邀请开展商务贸易、学术交流和参观访问等活动的外籍人员，出入境管理部门应当按照国家规定给予过境免签和临时入境便利。
依指定依据办理
-/
def check_614625c854e5_59 : Rule := ⟨.basis, "对接受自贸试验区有关单位和组织邀请开展商务贸易、学术交流和参观访问等活动的外籍人员，出入境管理部门", "按照国家规定", "给予过境免签和临时入境便利"⟩
theorem rule_614625c854e5_59 (e : Evidence) :
    review check_614625c854e5_59 e = .complete ↔ fulfilled check_614625c854e5_59 e :=
  complete_iff check_614625c854e5_59 e
example : tests check_614625c854e5_59 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《中国（陕西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f63da26e2469d
原文节选
第六十六条（节选）　自贸试验区改革创新需要暂时调整或者暂时停止适用有关法律、行政法规、部门规章的部分规定的，有关部门应当及时提出意见，
及时办理
-/
def check_614625c854e5_66 : Rule := ⟨.time, "自贸试验区改革创新需要暂时调整或者暂时停止适用有关法律、行政法规、部门规章的部分规定的，有关部门", "及时", "提出意见"⟩
theorem rule_614625c854e5_66 (e : Evidence) :
    review check_614625c854e5_66 e = .complete ↔ fulfilled check_614625c854e5_66 e :=
  complete_iff check_614625c854e5_66 e
example : tests check_614625c854e5_66 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省个体工商户和私营企业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba4248a863bc
原文节选
第三十二条（节选）　环境保护、市容、卫生和计划生育行政管理部门应当及时进行检查指导，
及时办理
-/
def check_2b3f3302ce0d_32 : Rule := ⟨.time, "环境保护、市容、卫生和计划生育行政管理部门", "及时", "进行检查指导"⟩
theorem rule_2b3f3302ce0d_32 (e : Evidence) :
    review check_2b3f3302ce0d_32 e = .complete ↔ fulfilled check_2b3f3302ce0d_32 e :=
  complete_iff check_2b3f3302ce0d_32 e
example : tests check_2b3f3302ce0d_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c2d47cb926ff
原文节选
第十一条（节选）　举办中医医疗机构，应当按照国家和本省有关医疗机构管理的规定办理审批手续，
依指定依据办理
-/
def check_c552c996af78_11 : Rule := ⟨.basis, "举办中医医疗机构，", "按照国家和本省有关医疗机构管理的规定", "办理审批手续"⟩
theorem rule_c552c996af78_11 (e : Evidence) :
    review check_c552c996af78_11 e = .complete ↔ fulfilled check_c552c996af78_11 e :=
  complete_iff check_c552c996af78_11 e
example : tests check_c552c996af78_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省乡村规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128470cd90627
原文节选
第四十六条（节选）　乡（镇）人民政府和村民委员会对乡村建设中形成的具有保存价值的文件、图纸等资料应当及时整理归档。
及时办理
-/
def check_8cf4d2f42fa4_46 : Rule := ⟨.time, "乡（镇）人民政府和村民委员会对乡村建设中形成的具有保存价值的文件、图纸等资料", "及时", "整理归档"⟩
theorem rule_8cf4d2f42fa4_46 (e : Evidence) :
    review check_8cf4d2f42fa4_46 e = .complete ↔ fulfilled check_8cf4d2f42fa4_46 e :=
  complete_iff check_8cf4d2f42fa4_46 e
example : tests check_8cf4d2f42fa4_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b6c278f3b97
原文节选
第十六条（节选）　常务委员会组成人员应当按时出席会议，
按时办理
-/
def check_52d9ef2a5f71_16 : Rule := ⟨.time, "常务委员会组成人员", "按时", "出席会议"⟩
theorem rule_52d9ef2a5f71_16 (e : Evidence) :
    review check_52d9ef2a5f71_16 e = .complete ↔ fulfilled check_52d9ef2a5f71_16 e :=
  complete_iff check_52d9ef2a5f71_16 e
example : tests check_52d9ef2a5f71_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b6c278f3b97
原文节选
第三十七条（节选）　专题询问中提出的意见交由有关机关研究处理，有关机关应当及时向常务委员会提交研究处理情况报告。
及时办理
-/
def check_52d9ef2a5f71_37 : Rule := ⟨.time, "专题询问中提出的意见交由有关机关研究处理，有关机关", "及时", "向常务委员会提交研究处理情况报告"⟩
theorem rule_52d9ef2a5f71_37 (e : Evidence) :
    review check_52d9ef2a5f71_37 e = .complete ↔ fulfilled check_52d9ef2a5f71_37 e :=
  complete_iff check_52d9ef2a5f71_37 e
example : tests check_52d9ef2a5f71_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784a7c29756ba4
原文节选
第五十九条（节选）　发布的公告，以及法规草案的说明、审议结果的报告等相关立法文件，应当及时在常务委员会公报和陕西人大网上刊载。
及时办理
-/
def check_39dd36ea59f5_59 : Rule := ⟨.time, "发布的公告，以及法规草案的说明、审议结果的报告等相关立法文件，", "及时", "在常务委员会公报和陕西人大网上刊载"⟩
theorem rule_39dd36ea59f5_59 (e : Evidence) :
    review check_39dd36ea59f5_59 e = .complete ↔ fulfilled check_39dd36ea59f5_59 e :=
  complete_iff check_39dd36ea59f5_59 e
example : tests check_39dd36ea59f5_59 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e84a672787
原文节选
第三十六条（节选）　人民调解委员会应当及时调解纠纷，
及时办理
-/
def check_5f75d21c9deb_36 : Rule := ⟨.time, "人民调解委员会", "及时", "调解纠纷"⟩
theorem rule_5f75d21c9deb_36 (e : Evidence) :
    review check_5f75d21c9deb_36 e = .complete ↔ fulfilled check_5f75d21c9deb_36 e :=
  complete_iff check_5f75d21c9deb_36 e
example : tests check_5f75d21c9deb_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851e698119f
原文节选
第八条（节选）　经营者应当按照价格主管部门的规定对商品和服务明码标价，
依指定依据办理
-/
def check_1a4f310e09fc_8 : Rule := ⟨.basis, "经营者", "按照价格主管部门的规定", "对商品和服务明码标价"⟩
theorem rule_1a4f310e09fc_8 (e : Evidence) :
    review check_1a4f310e09fc_8 e = .complete ↔ fulfilled check_1a4f310e09fc_8 e :=
  complete_iff check_1a4f310e09fc_8 e
example : tests check_1a4f310e09fc_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省体育场馆管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128435b1e02d3
原文节选
第十三条（节选）　体育场馆的管理机构，应当依照有关规定建立健全体育场馆管理制度，
依指定依据办理
-/
def check_cbecf423e4da_13 : Rule := ⟨.basis, "体育场馆的管理机构，", "依照有关规定", "建立健全体育场馆管理制度"⟩
theorem rule_cbecf423e4da_13 (e : Evidence) :
    review check_cbecf423e4da_13 e = .complete ↔ fulfilled check_cbecf423e4da_13 e :=
  complete_iff check_cbecf423e4da_13 e
example : tests check_cbecf423e4da_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846cd8d05e8
原文节选
第三十五条（节选）　保健用品检验机构应当如实出具检验报告。
如实提供
-/
def check_96f5d98f296a_35 : Rule := ⟨.truthful, "保健用品检验机构", "如实", "出具检验报告"⟩
theorem rule_96f5d98f296a_35 (e : Evidence) :
    review check_96f5d98f296a_35 e = .complete ↔ fulfilled check_96f5d98f296a_35 e :=
  complete_iff check_96f5d98f296a_35 e
example : tests check_96f5d98f296a_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79ef57fb07b7
原文节选
第十九条（节选）　举办大型全民健身赛事活动，应当按照有关规定向公安机关申请安全许可。
依指定依据办理
-/
def check_754ec10b081f_19 : Rule := ⟨.basis, "举办大型全民健身赛事活动，", "按照有关规定", "向公安机关申请安全许可"⟩
theorem rule_754ec10b081f_19 (e : Evidence) :
    review check_754ec10b081f_19 e = .complete ↔ fulfilled check_754ec10b081f_19 e :=
  complete_iff check_754ec10b081f_19 e
example : tests check_754ec10b081f_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171292f275c3869
原文节选
第二十六条（节选）　文化主管部门应当定期公布机关、学校和其他企业事业单位的文化体育设施向公众开放情况。
周期办理
-/
def check_4856bd18d1e6_26 : Rule := ⟨.period, "文化主管部门", "定期", "公布机关、学校和其他企业事业单位的文化体育设施向公众开放情况"⟩
theorem rule_4856bd18d1e6_26 (e : Evidence) :
    review check_4856bd18d1e6_26 e = .complete ↔ fulfilled check_4856bd18d1e6_26 e :=
  complete_iff check_4856bd18d1e6_26 e
example : tests check_4856bd18d1e6_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a503ba74bf
原文节选
第二十二条（节选）　公路建设项目完工后，项目法人应当按照有关规定组织设计、施工、监理等相关单位进行交工验收，
依指定依据办理
-/
def check_d932bb9df816_22 : Rule := ⟨.basis, "公路建设项目完工后，项目法人", "按照有关规定", "组织设计、施工、监理等相关单位进行交工验收"⟩
theorem rule_d932bb9df816_22 (e : Evidence) :
    review check_d932bb9df816_22 e = .complete ↔ fulfilled check_d932bb9df816_22 e :=
  complete_iff check_d932bb9df816_22 e
example : tests check_d932bb9df816_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a503ba74bf
原文节选
第五十四条（节选）　收费公路道口发生拥堵的，应当及时采取措施疏导、分流车辆，
及时办理
-/
def check_d932bb9df816_54 : Rule := ⟨.time, "收费公路道口发生拥堵的，", "及时", "采取措施疏导、分流车辆"⟩
theorem rule_d932bb9df816_54 (e : Evidence) :
    review check_d932bb9df816_54 e = .complete ↔ fulfilled check_d932bb9df816_54 e :=
  complete_iff check_d932bb9df816_54 e
example : tests check_d932bb9df816_54 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a503ba74bf
原文节选
第五十七条（节选）　收费公路经营企业发现载运不可解体物品的超限运输车辆，无超限运输通行证或者实际状况与超限运输通行证上信息不一致的，应当及时报告公路管理机构处理。
及时办理
-/
def check_d932bb9df816_57 : Rule := ⟨.time, "收费公路经营企业发现载运不可解体物品的超限运输车辆，无超限运输通行证或者实际状况与超限运输通行证上信息不一致的，", "及时", "报告公路管理机构处理"⟩
theorem rule_d932bb9df816_57 (e : Evidence) :
    review check_d932bb9df816_57 e = .complete ↔ fulfilled check_d932bb9df816_57 e :=
  complete_iff check_d932bb9df816_57 e
example : tests check_d932bb9df816_57 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省医疗纠纷处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4fd0c4b63b0a
原文节选
第十一条（节选）　公安机关接到关于医疗纠纷的警情后，应当立即组织警力赶赴现场，
立即办理
-/
def check_de60116f8dbe_11 : Rule := ⟨.time, "公安机关接到关于医疗纠纷的警情后，", "立即", "组织警力赶赴现场"⟩
theorem rule_de60116f8dbe_11 (e : Evidence) :
    review check_de60116f8dbe_11 e = .complete ↔ fulfilled check_de60116f8dbe_11 e :=
  complete_iff check_de60116f8dbe_11 e
example : tests check_de60116f8dbe_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省华山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15dd24707778d
原文节选
第十八条（节选）　建设项目竣工后，应当及时清理场地，
及时办理
-/
def check_c4b4f35d218b_18 : Rule := ⟨.time, "建设项目竣工后，", "及时", "清理场地"⟩
theorem rule_c4b4f35d218b_18 (e : Evidence) :
    review check_c4b4f35d218b_18 e = .complete ↔ fulfilled check_c4b4f35d218b_18 e :=
  complete_iff check_c4b4f35d218b_18 e
example : tests check_c4b4f35d218b_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c328040221284
原文节选
第五十六条（节选）　市、县（区）人民政府应当每年对历史文化名城、名镇、名村，
逐年办理
-/
def check_d3e0ed22b841_56 : Rule := ⟨.period, "市、县（区）人民政府", "每年", "对历史文化名城、名镇、名村"⟩
theorem rule_d3e0ed22b841_56 (e : Evidence) :
    review check_d3e0ed22b841_56 e = .complete ↔ fulfilled check_d3e0ed22b841_56 e :=
  complete_iff check_d3e0ed22b841_56 e
example : tests check_d3e0ed22b841_56 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9f929e0cf9
原文节选
第二十三条（节选）　移植古树名木，移出地与移入地的古树名木主管部门应当及时变更相关信息。
及时办理
-/
def check_b81869629ec6_23 : Rule := ⟨.time, "移植古树名木，移出地与移入地的古树名木主管部门", "及时", "变更相关信息"⟩
theorem rule_b81869629ec6_23 (e : Evidence) :
    review check_b81869629ec6_23 e = .complete ↔ fulfilled check_b81869629ec6_23 e :=
  complete_iff check_b81869629ec6_23 e
example : tests check_b81869629ec6_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9f929e0cf9
原文节选
第二十六条（节选）　古树名木比较集中的地方，县级人民政府应当定期向本级人大及其常委会报告古树名木保护工作情况。
周期办理
-/
def check_b81869629ec6_26 : Rule := ⟨.period, "古树名木比较集中的地方，县级人民政府", "定期", "向本级人大及其常委会报告古树名木保护工作情况"⟩
theorem rule_b81869629ec6_26 (e : Evidence) :
    review check_b81869629ec6_26 e = .complete ↔ fulfilled check_b81869629ec6_26 e :=
  complete_iff check_b81869629ec6_26 e
example : tests check_b81869629ec6_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省哲学社会科学发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a773446fb1f37
原文节选
第二十一条（节选）　哲学社会科学机构应当会同教育、财政等部门建立符合哲学社会科学研究特点的项目经费管理制度，
会同办理
-/
def check_e73d1826ba70_21 : Rule := ⟨.joint, "哲学社会科学机构", "会同教育、财政等部门", "建立符合哲学社会科学研究特点的项目经费管理制度"⟩
theorem rule_e73d1826ba70_21 (e : Evidence) :
    review check_e73d1826ba70_21 e = .complete ↔ fulfilled check_e73d1826ba70_21 e :=
  complete_iff check_e73d1826ba70_21 e
example : tests check_e73d1826ba70_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6aaf6530
原文节选
第五十条（节选）　被检查的单位和个人应当如实反映情况，
如实提供
-/
def check_6f3bf14badb0_50 : Rule := ⟨.truthful, "被检查的单位和个人", "如实", "反映情况"⟩
theorem rule_6f3bf14badb0_50 (e : Evidence) :
    review check_6f3bf14badb0_50 e = .complete ↔ fulfilled check_6f3bf14badb0_50 e :=
  complete_iff check_6f3bf14badb0_50 e
example : tests check_6f3bf14badb0_50 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省国家建设项目审计条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019400cb493b073b
原文节选
第二十三条（节选）　审计机关在对国家建设项目实施审计过程中，发现重大违法线索时，应当及时移送监察、检察、公安等机关予以查处。
及时办理
-/
def check_17f1625481ff_23 : Rule := ⟨.time, "审计机关在对国家建设项目实施审计过程中，发现重大违法线索时，", "及时", "移送监察、检察、公安等机关予以查处"⟩
theorem rule_17f1625481ff_23 (e : Evidence) :
    review check_17f1625481ff_23 e = .complete ↔ fulfilled check_17f1625481ff_23 e :=
  complete_iff check_17f1625481ff_23 e
example : tests check_17f1625481ff_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省地下水条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15dd2041f778a
原文节选
第四十五条（节选）　县级以上水利、自然资源、生态环境和其他有关主管部门发现地下水监测情况发生异常变化、接近管控指标时，应当及时向本级人民政府和上一级主管部门报告，
及时办理
-/
def check_5cbe3c1717c0_45 : Rule := ⟨.time, "县级以上水利、自然资源、生态环境和其他有关主管部门发现地下水监测情况发生异常变化、接近管控指标时，", "及时", "向本级人民政府和上一级主管部门报告"⟩
theorem rule_5cbe3c1717c0_45 (e : Evidence) :
    review check_5cbe3c1717c0_45 e = .complete ↔ fulfilled check_5cbe3c1717c0_45 e :=
  complete_iff check_5cbe3c1717c0_45 e
example : tests check_5cbe3c1717c0_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
原文节选
第五十七条（节选）　省地方性法规公布后，法规文本以及法规草案的说明、审议结果的报告等，应当及时在省人民代表大会常务委员会公报和中国人大网、陕西人大网以及陕西日报等全省范围内发行的报纸上刊载。
及时办理
-/
def check_83bf6fcfef56_57 : Rule := ⟨.time, "省地方性法规公布后，法规文本以及法规草案的说明、审议结果的报告等，", "及时", "在省人民代表大会常务委员会公报和中国人大网、陕西人大网以及陕西日报等全省范围内发行的报纸上刊载"⟩
theorem rule_83bf6fcfef56_57 (e : Evidence) :
    review check_83bf6fcfef56_57 e = .complete ↔ fulfilled check_83bf6fcfef56_57 e :=
  complete_iff check_83bf6fcfef56_57 e
example : tests check_83bf6fcfef56_57 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
原文节选
第七十七条（节选）　设区的市地方性法规公布后，法规文本以及法规草案的说明、审议结果的报告等，应当及时在设区的市人民代表大会常务委员会公报和中国人大网、陕西人大网、设区的市人民代表大会网站以及在设区的市行政区域范围内发行的报纸上刊载。
及时办理
-/
def check_83bf6fcfef56_77 : Rule := ⟨.time, "设区的市地方性法规公布后，法规文本以及法规草案的说明、审议结果的报告等，", "及时", "在设区的市人民代表大会常务委员会公报和中国人大网、陕西人大网、设区的市人民代表大会网站以及在设区的市行政区域范围内发行的报纸上刊载"⟩
theorem rule_83bf6fcfef56_77 (e : Evidence) :
    review check_83bf6fcfef56_77 e = .complete ↔ fulfilled check_83bf6fcfef56_77 e :=
  complete_iff check_83bf6fcfef56_77 e
example : tests check_83bf6fcfef56_77 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
原文节选
第八十四条（节选）　设区的市地方性法规与新制定或者修改的省地方性法规对同一事项规定不一致的，适用省地方性法规，设区的市地方性法规应当及时修改或者废止。
及时办理
-/
def check_83bf6fcfef56_84 : Rule := ⟨.time, "设区的市地方性法规与新制定或者修改的省地方性法规对同一事项规定不一致的，适用省地方性法规，设区的市地方性法规", "及时", "修改或者废止"⟩
theorem rule_83bf6fcfef56_84 (e : Evidence) :
    review check_83bf6fcfef56_84 e = .complete ↔ fulfilled check_83bf6fcfef56_84 e :=
  complete_iff check_83bf6fcfef56_84 e
example : tests check_83bf6fcfef56_84 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd5084e9f15d5
原文节选
第二十一条（节选）　对出现地质灾害前兆、可能造成人员伤亡或者重大财产损失的区域和地段，由县级人民政府组织有关部门、单位会商后，应当及时划定为地质灾害危险区，
及时办理
-/
def check_370b732889c7_21 : Rule := ⟨.time, "对出现地质灾害前兆、可能造成人员伤亡或者重大财产损失的区域和地段，由县级人民政府组织有关部门、单位会商后，", "及时", "划定为地质灾害危险区"⟩
theorem rule_370b732889c7_21 (e : Evidence) :
    review check_370b732889c7_21 e = .complete ↔ fulfilled check_370b732889c7_21 e :=
  complete_iff check_370b732889c7_21 e
example : tests check_370b732889c7_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd5084e9f15d5
原文节选
第三十条（节选）　发现地质灾害险情或者发生地质灾害灾情，县级以上人民政府应当立即派人赶赴现场，
立即办理
-/
def check_370b732889c7_30 : Rule := ⟨.time, "发现地质灾害险情或者发生地质灾害灾情，县级以上人民政府", "立即", "派人赶赴现场"⟩
theorem rule_370b732889c7_30 (e : Evidence) :
    review check_370b732889c7_30 e = .complete ↔ fulfilled check_370b732889c7_30 e :=
  complete_iff check_370b732889c7_30 e
example : tests check_370b732889c7_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd5084e9f15d5
原文节选
第三十九条（节选）　发生地质灾害险情或者灾情，不宜采取工程治理措施的，县级以上人民政府应当及时组织避灾搬迁。
及时办理
-/
def check_370b732889c7_39 : Rule := ⟨.time, "发生地质灾害险情或者灾情，不宜采取工程治理措施的，县级以上人民政府", "及时", "组织避灾搬迁"⟩
theorem rule_370b732889c7_39 (e : Evidence) :
    review check_370b732889c7_39 e = .complete ↔ fulfilled check_370b732889c7_39 e :=
  complete_iff check_370b732889c7_39 e
example : tests check_370b732889c7_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省城市公共空间管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9bb96f3509
原文节选
第三十六条（节选）　户外广告设施设置者应当定期对户外广告设施进行安全检查，
周期办理
-/
def check_36bb073df22f_36 : Rule := ⟨.period, "户外广告设施设置者", "定期", "对户外广告设施进行安全检查"⟩
theorem rule_36bb073df22f_36 (e : Evidence) :
    review check_36bb073df22f_36 e = .complete ↔ fulfilled check_36bb073df22f_36 e :=
  complete_iff check_36bb073df22f_36 e
example : tests check_36bb073df22f_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省城市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9cad273544
原文节选
第三十条（节选）　因意外事故损坏城市道路照明设施的，责任单位或个人在采取应急措施的同时，应当立即向设施管理机构报告，
立即办理
-/
def check_791e915abcf8_30 : Rule := ⟨.time, "因意外事故损坏城市道路照明设施的，责任单位或个人在采取应急措施的同时，", "立即", "向设施管理机构报告"⟩
theorem rule_791e915abcf8_30 (e : Evidence) :
    review check_791e915abcf8_30 e = .complete ↔ fulfilled check_791e915abcf8_30 e :=
  complete_iff check_791e915abcf8_30 e
example : tests check_791e915abcf8_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a537db8
原文节选
第二十二条（节选）　房地产权利人转让房地产，应当如实申报成交价格，
如实提供
-/
def check_08a127f5685d_22 : Rule := ⟨.truthful, "房地产权利人转让房地产，", "如实", "申报成交价格"⟩
theorem rule_08a127f5685d_22 (e : Evidence) :
    review check_08a127f5685d_22 e = .complete ↔ fulfilled check_08a127f5685d_22 e :=
  complete_iff check_08a127f5685d_22 e
example : tests check_08a127f5685d_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a537db8
原文节选
第二十六条（节选）　抵押人以已出租的房地产设定抵押权的，应当书面通知承租人，
书面方式
-/
def check_08a127f5685d_26 : Rule := ⟨.written, "抵押人以已出租的房地产设定抵押权的，", "书面", "通知承租人"⟩
theorem rule_08a127f5685d_26 (e : Evidence) :
    review check_08a127f5685d_26 e = .complete ↔ fulfilled check_08a127f5685d_26 e :=
  complete_iff check_08a127f5685d_26 e
example : tests check_08a127f5685d_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500e50dd0c04
原文节选
第三十五条（节选）　受移送的有关行政主管部门应当及时受理案件，
及时办理
-/
def check_472d861e4bd9_35 : Rule := ⟨.time, "受移送的有关行政主管部门", "及时", "受理案件"⟩
theorem rule_472d861e4bd9_35 (e : Evidence) :
    review check_472d861e4bd9_35 e = .complete ↔ fulfilled check_472d861e4bd9_35 e :=
  complete_iff check_472d861e4bd9_35 e
example : tests check_472d861e4bd9_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d86a0e1763
原文节选
第四十条（节选）　企业应当每年至少向职工公布一次职工缴费情况，
逐年办理
-/
def check_2445d4f8a228_40 : Rule := ⟨.period, "企业", "每年", "至少向职工公布一次职工缴费情况"⟩
theorem rule_2445d4f8a228_40 (e : Evidence) :
    review check_2445d4f8a228_40 e = .complete ↔ fulfilled check_2445d4f8a228_40 e :=
  complete_iff check_2445d4f8a228_40 e
example : tests check_2445d4f8a228_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省大数据条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860c3258fb42a3
原文节选
第二十一条（节选）　省大数据主管部门应当会同标准化管理部门制定数据收集、汇聚、共享、开放、交易等标准；
会同办理
-/
def check_81c10b79a073_21 : Rule := ⟨.joint, "省大数据主管部门", "会同标准化管理部门", "制定数据收集、汇聚、共享、开放、交易等标准"⟩
theorem rule_81c10b79a073_21 (e : Evidence) :
    review check_81c10b79a073_21 e = .complete ↔ fulfilled check_81c10b79a073_21 e :=
  complete_iff check_81c10b79a073_21 e
example : tests check_81c10b79a073_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省大数据条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860c3258fb42a3
原文节选
第六十九条（节选）　关键信息基础设施发生重大网络安全事件或者发现重大网络安全威胁时，运营者应当按照有关规定向负责关键信息基础设施安全保护工作的部门、公安机关报告。
依指定依据办理
-/
def check_81c10b79a073_69 : Rule := ⟨.basis, "关键信息基础设施发生重大网络安全事件或者发现重大网络安全威胁时，运营者", "按照有关规定", "向负责关键信息基础设施安全保护工作的部门、公安机关报告"⟩
theorem rule_81c10b79a073_69 (e : Evidence) :
    review check_81c10b79a073_69 e = .complete ↔ fulfilled check_81c10b79a073_69 e :=
  complete_iff check_81c10b79a073_69 e
example : tests check_81c10b79a073_69 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6ed701871ed
原文节选
第十四条（节选）　向大气排放污染物的企业事业单位和其他生产经营者，应当按照法律法规和国务院生态环境主管部门的规定设置、使用大气污染物排放口。
依指定依据办理
-/
def check_580eaeaf8397_14 : Rule := ⟨.basis, "向大气排放污染物的企业事业单位和其他生产经营者，", "按照法律法规和国务院生态环境主管部门的规定", "设置、使用大气污染物排放口"⟩
theorem rule_580eaeaf8397_14 (e : Evidence) :
    review check_580eaeaf8397_14 e = .complete ↔ fulfilled check_580eaeaf8397_14 e :=
  complete_iff check_580eaeaf8397_14 e
example : tests check_580eaeaf8397_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6ed701871ed
原文节选
第十八条（节选）　省生态环境主管部门应当定期公布设区的市的空气质量状况。
周期办理
-/
def check_580eaeaf8397_18 : Rule := ⟨.period, "省生态环境主管部门", "定期", "公布设区的市的空气质量状况"⟩
theorem rule_580eaeaf8397_18 (e : Evidence) :
    review check_580eaeaf8397_18 e = .complete ↔ fulfilled check_580eaeaf8397_18 e :=
  complete_iff check_580eaeaf8397_18 e
example : tests check_580eaeaf8397_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6ed701871ed
原文节选
第二十七条（节选）　未达到国家大气环境质量标准的地区所在设区的市、县（市、区）人民政府应当及时编制大气环境质量限期达标规划，
及时办理
-/
def check_580eaeaf8397_27 : Rule := ⟨.time, "未达到国家大气环境质量标准的地区所在设区的市、县（市、区）人民政府", "及时", "编制大气环境质量限期达标规划"⟩
theorem rule_580eaeaf8397_27 (e : Evidence) :
    review check_580eaeaf8397_27 e = .complete ↔ fulfilled check_580eaeaf8397_27 e :=
  complete_iff check_580eaeaf8397_27 e
example : tests check_580eaeaf8397_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f0c559eb126b
原文节选
第十三条（节选）　设区的市、县（市、区）人民政府对见义勇为人员应当及时予以表彰和奖励。
及时办理
-/
def check_4ca281ff9f8d_13 : Rule := ⟨.time, "设区的市、县（市、区）人民政府对见义勇为人员", "及时", "予以表彰和奖励"⟩
theorem rule_4ca281ff9f8d_13 (e : Evidence) :
    review check_4ca281ff9f8d_13 e = .complete ↔ fulfilled check_4ca281ff9f8d_13 e :=
  complete_iff check_4ca281ff9f8d_13 e
example : tests check_4ca281ff9f8d_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f0c559eb126b
原文节选
第十五条（节选）　对因见义勇为负伤人员，医疗机构应当及时组织救治，
及时办理
-/
def check_4ca281ff9f8d_15 : Rule := ⟨.time, "对因见义勇为负伤人员，医疗机构", "及时", "组织救治"⟩
theorem rule_4ca281ff9f8d_15 (e : Evidence) :
    review check_4ca281ff9f8d_15 e = .complete ↔ fulfilled check_4ca281ff9f8d_15 e :=
  complete_iff check_4ca281ff9f8d_15 e
example : tests check_4ca281ff9f8d_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c328488b812a4
原文节选
第十六条（节选）　不能处理的，应当及时报告本单位有关负责人，
及时办理
-/
def check_a97f9804cb12_16 : Rule := ⟨.time, "不能处理的，", "及时", "报告本单位有关负责人"⟩
theorem rule_a97f9804cb12_16 (e : Evidence) :
    review check_a97f9804cb12_16 e = .complete ↔ fulfilled check_a97f9804cb12_16 e :=
  complete_iff check_a97f9804cb12_16 e
example : tests check_a97f9804cb12_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c328488b812a4
原文节选
第十九条（节选）　治理方案、治理结果等情况应当及时向负有安全生产监督管理职责的部门和职工大会或者职工代表大会报告。
及时办理
-/
def check_a97f9804cb12_19 : Rule := ⟨.time, "治理方案、治理结果等情况", "及时", "向负有安全生产监督管理职责的部门和职工大会或者职工代表大会报告"⟩
theorem rule_a97f9804cb12_19 (e : Evidence) :
    review check_a97f9804cb12_19 e = .complete ↔ fulfilled check_a97f9804cb12_19 e :=
  complete_iff check_a97f9804cb12_19 e
example : tests check_a97f9804cb12_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c328488b812a4
原文节选
第三十二条（节选）　高层建筑、大型综合体、隧道桥梁、管线管廊、轨道交通、燃气、电力设施以及电梯、游乐设施等生产经营单位，应当按照有关规定定期进行安全风险评估，
依指定依据办理
-/
def check_a97f9804cb12_32 : Rule := ⟨.basis, "高层建筑、大型综合体、隧道桥梁、管线管廊、轨道交通、燃气、电力设施以及电梯、游乐设施等生产经营单位，", "按照有关规定", "定期进行安全风险评估"⟩
theorem rule_a97f9804cb12_32 (e : Evidence) :
    review check_a97f9804cb12_32 e = .complete ↔ fulfilled check_a97f9804cb12_32 e :=
  complete_iff check_a97f9804cb12_32 e
example : tests check_a97f9804cb12_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c328488b812a4
原文节选
第三十三条（节选）　物业服务人应当定期对其服务区域内的疏散通道、安全出口、建筑外墙、消防设施以及地下车库、充电桩、电梯、供排水、化粪池、窨井等重点部位进行安全检查。
周期办理
-/
def check_a97f9804cb12_33 : Rule := ⟨.period, "物业服务人", "定期", "对其服务区域内的疏散通道、安全出口、建筑外墙、消防设施以及地下车库、充电桩、电梯、供排水、化粪池、窨井等重点部位进行安全检查"⟩
theorem rule_a97f9804cb12_33 (e : Evidence) :
    review check_a97f9804cb12_33 e = .complete ↔ fulfilled check_a97f9804cb12_33 e :=
  complete_iff check_a97f9804cb12_33 e
example : tests check_a97f9804cb12_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c328488b812a4
原文节选
第四十五条（节选）　负有安全生产监督管理职责的部门对社会监督员反映的批评、意见、建议和提供的问题线索，应当及时办理并予以反馈。
及时办理
-/
def check_a97f9804cb12_45 : Rule := ⟨.time, "负有安全生产监督管理职责的部门对社会监督员反映的批评、意见、建议和提供的问题线索，", "及时", "办理并予以反馈"⟩
theorem rule_a97f9804cb12_45 (e : Evidence) :
    review check_a97f9804cb12_45 e = .complete ↔ fulfilled check_a97f9804cb12_45 e :=
  complete_iff check_a97f9804cb12_45 e
example : tests check_a97f9804cb12_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c328488b812a4
原文节选
第五十九条（节选）　事故调查组在事故调查中，发现事故责任单位以及有关责任人员涉嫌犯罪的，应当及时将有关线索依法移送处理。
及时办理
-/
def check_a97f9804cb12_59 : Rule := ⟨.time, "事故调查组在事故调查中，发现事故责任单位以及有关责任人员涉嫌犯罪的，", "及时", "将有关线索依法移送处理"⟩
theorem rule_a97f9804cb12_59 (e : Evidence) :
    review check_a97f9804cb12_59 e = .complete ↔ fulfilled check_a97f9804cb12_59 e :=
  complete_iff check_a97f9804cb12_59 e
example : tests check_a97f9804cb12_59 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fa5e01d017fa6ccfe830636
原文节选
第四十三条（节选）　政府采购活动中，采购人应当及时向社会公开采购信息，
及时办理
-/
def check_4bdb5d66fb2b_43 : Rule := ⟨.time, "政府采购活动中，采购人", "及时", "向社会公开采购信息"⟩
theorem rule_4bdb5d66fb2b_43 (e : Evidence) :
    review check_4bdb5d66fb2b_43 e = .complete ↔ fulfilled check_4bdb5d66fb2b_43 e :=
  complete_iff check_4bdb5d66fb2b_43 e
example : tests check_4bdb5d66fb2b_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9cfc8f2e20
原文节选
第十三条（节选）　学校和居民委员会、村民委员会发现未入学的适龄儿童、少年和辍学学生，应当及时向乡（镇）人民政府、城市街道办事处报告。
及时办理
-/
def check_d267e6151080_13 : Rule := ⟨.time, "学校和居民委员会、村民委员会发现未入学的适龄儿童、少年和辍学学生，", "及时", "向乡（镇）人民政府、城市街道办事处报告"⟩
theorem rule_d267e6151080_13 (e : Evidence) :
    review check_d267e6151080_13 e = .complete ↔ fulfilled check_d267e6151080_13 e :=
  complete_iff check_d267e6151080_13 e
example : tests check_d267e6151080_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e54a8366a3c09
原文节选
第十七条（节选）　组织代耕前，发包方应当书面告知承包方，
书面方式
-/
def check_f9e96bf302b1_17 : Rule := ⟨.written, "组织代耕前，发包方", "书面", "告知承包方"⟩
theorem rule_f9e96bf302b1_17 (e : Evidence) :
    review check_f9e96bf302b1_17 e = .complete ↔ fulfilled check_f9e96bf302b1_17 e :=
  complete_iff check_f9e96bf302b1_17 e
example : tests check_f9e96bf302b1_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a105a8842346
原文节选
第三十一条（节选）　执法检查组不直接处理执法问题，发现重大执法问题，应当及时向主任会议报告，
及时办理
-/
def check_221747cf4789_31 : Rule := ⟨.time, "执法检查组不直接处理执法问题，发现重大执法问题，", "及时", "向主任会议报告"⟩
theorem rule_221747cf4789_31 (e : Evidence) :
    review check_221747cf4789_31 e = .complete ↔ fulfilled check_221747cf4789_31 e :=
  complete_iff check_221747cf4789_31 e
example : tests check_221747cf4789_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国家庭教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194e49fb0473dbf
原文节选
第十一条（节选）　未成年人的父母或者其他监护人发现未成年人有心理或者行为异常的，应当及时了解情况，
及时办理
-/
def check_46d9e6c60d7d_11 : Rule := ⟨.time, "未成年人的父母或者其他监护人发现未成年人有心理或者行为异常的，", "及时", "了解情况"⟩
theorem rule_46d9e6c60d7d_11 (e : Evidence) :
    review check_46d9e6c60d7d_11 e = .complete ↔ fulfilled check_46d9e6c60d7d_11 e :=
  complete_iff check_46d9e6c60d7d_11 e
example : tests check_46d9e6c60d7d_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国家庭教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194e49fb0473dbf
原文节选
第三十一条（节选）　接到求助、举报的部门和单位应当及时依法处理。
及时办理
-/
def check_46d9e6c60d7d_31 : Rule := ⟨.time, "接到求助、举报的部门和单位", "及时", "依法处理"⟩
theorem rule_46d9e6c60d7d_31 (e : Evidence) :
    review check_46d9e6c60d7d_31 e = .complete ↔ fulfilled check_46d9e6c60d7d_31 e :=
  complete_iff check_46d9e6c60d7d_31 e
example : tests check_46d9e6c60d7d_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975e8d591e7271
原文节选
第八条（节选）　工会应当会同用人单位加强对职工的思想政治引领，
会同办理
-/
def check_1e5dcf0eaa52_8 : Rule := ⟨.joint, "工会", "会同用人单位", "加强对职工的思想政治引领"⟩
theorem rule_1e5dcf0eaa52_8 (e : Evidence) :
    review check_1e5dcf0eaa52_8 e = .complete ↔ fulfilled check_1e5dcf0eaa52_8 e :=
  complete_iff check_1e5dcf0eaa52_8 e
example : tests check_1e5dcf0eaa52_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975e8d591e7271
原文节选
第三十七条（节选）　对工会提出的意见建议，企业、事业单位、社会组织应当及时研究答复。
及时办理
-/
def check_1e5dcf0eaa52_37 : Rule := ⟨.time, "对工会提出的意见建议，企业、事业单位、社会组织", "及时", "研究答复"⟩
theorem rule_1e5dcf0eaa52_37 (e : Evidence) :
    review check_1e5dcf0eaa52_37 e = .complete ↔ fulfilled check_1e5dcf0eaa52_37 e :=
  complete_iff check_1e5dcf0eaa52_37 e
example : tests check_1e5dcf0eaa52_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283606d275ec
原文节选
第三十条（节选）　学校、其他教育机构或者其主管部门应当定期组织教师进行健康检查，
周期办理
-/
def check_e0bc554e1d1d_30 : Rule := ⟨.period, "学校、其他教育机构或者其主管部门", "定期", "组织教师进行健康检查"⟩
theorem rule_e0bc554e1d1d_30 (e : Evidence) :
    review check_e0bc554e1d1d_30 e = .complete ↔ fulfilled check_e0bc554e1d1d_30 e :=
  complete_iff check_e0bc554e1d1d_30 e
example : tests check_e0bc554e1d1d_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019058903a5f3d34
原文节选
第二十条（节选）　对遭受性侵害、性骚扰的未成年人，学校、幼儿园和托育机构应当及时采取相关保护措施。
及时办理
-/
def check_22c5cd8c48b6_20 : Rule := ⟨.time, "对遭受性侵害、性骚扰的未成年人，学校、幼儿园和托育机构", "及时", "采取相关保护措施"⟩
theorem rule_22c5cd8c48b6_20 (e : Evidence) :
    review check_22c5cd8c48b6_20 e = .complete ↔ fulfilled check_22c5cd8c48b6_20 e :=
  complete_iff check_22c5cd8c48b6_20 e
example : tests check_22c5cd8c48b6_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd50321f048a1
原文节选
第十二条（节选）　村民委员会每届任期五年，届满应当及时举行换届选举。
及时办理
-/
def check_30bb1f1dd100_12 : Rule := ⟨.time, "村民委员会每届任期五年，届满", "及时", "举行换届选举"⟩
theorem rule_30bb1f1dd100_12 (e : Evidence) :
    review check_30bb1f1dd100_12 e = .complete ↔ fulfilled check_30bb1f1dd100_12 e :=
  complete_iff check_30bb1f1dd100_12 e
example : tests check_30bb1f1dd100_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd50321f048a1
原文节选
第十六条（节选）　村民委员会成员丧失行为能力或者被判处刑罚的，其职务自行终止，村民委员会应当及时向本村村民公告。
及时办理
-/
def check_30bb1f1dd100_16 : Rule := ⟨.time, "村民委员会成员丧失行为能力或者被判处刑罚的，其职务自行终止，村民委员会", "及时", "向本村村民公告"⟩
theorem rule_30bb1f1dd100_16 (e : Evidence) :
    review check_30bb1f1dd100_16 e = .complete ↔ fulfilled check_30bb1f1dd100_16 e :=
  complete_iff check_30bb1f1dd100_16 e
example : tests check_30bb1f1dd100_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a342a2b7d5136
原文节选
第二十一条（节选）　母婴保健服务机构对孕产妇和婴儿死亡以及新生儿出生缺陷的情况，应当按照国务院有关规定向卫生健康主管部门部门报告。
依指定依据办理
-/
def check_9bcc500c60e1_21 : Rule := ⟨.basis, "母婴保健服务机构对孕产妇和婴儿死亡以及新生儿出生缺陷的情况，", "按照国务院有关规定", "向卫生健康主管部门部门报告"⟩
theorem rule_9bcc500c60e1_21 (e : Evidence) :
    review check_9bcc500c60e1_21 e = .complete ↔ fulfilled check_9bcc500c60e1_21 e :=
  complete_iff check_9bcc500c60e1_21 e
example : tests check_9bcc500c60e1_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee0a3294716e2
原文节选
第二十九条（节选）　在本省行政区域内，利用取水工程或者设施直接从江河、湖泊、水库、地下取用水资源的单位和个人，应当按照取水许可管理权限向水行政主管部门申请领取取水许可证。
依指定依据办理
-/
def check_c8ac1cd755d4_29 : Rule := ⟨.basis, "在本省行政区域内，利用取水工程或者设施直接从江河、湖泊、水库、地下取用水资源的单位和个人，", "按照取水许可管理权限", "向水行政主管部门申请领取取水许可证"⟩
theorem rule_c8ac1cd755d4_29 (e : Evidence) :
    review check_c8ac1cd755d4_29 e = .complete ↔ fulfilled check_c8ac1cd755d4_29 e :=
  complete_iff check_c8ac1cd755d4_29 e
example : tests check_c8ac1cd755d4_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee0a3294716e2
原文节选
第四十条（节选）　发生可能引起群体性事件、涉及公众利益等重大水事纠纷时，纠纷各方所在地的水行政主管部门应当及时报告同级人民政府及有关部门，
及时办理
-/
def check_c8ac1cd755d4_40 : Rule := ⟨.time, "发生可能引起群体性事件、涉及公众利益等重大水事纠纷时，纠纷各方所在地的水行政主管部门", "及时", "报告同级人民政府及有关部门"⟩
theorem rule_c8ac1cd755d4_40 (e : Evidence) :
    review check_c8ac1cd755d4_40 e = .complete ↔ fulfilled check_c8ac1cd755d4_40 e :=
  complete_iff check_c8ac1cd755d4_40 e
example : tests check_c8ac1cd755d4_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7eae22720
原文节选
第三十七条（节选）　获悉突发事件信息的公民、法人或者其他组织，应当立即通过110报警电话等各种渠道向所在地人民政府、有关部门或者有关专业机构报告。
立即办理
-/
def check_8aee92e0b832_37 : Rule := ⟨.time, "获悉突发事件信息的公民、法人或者其他组织，", "立即", "通过110报警电话等各种渠道向所在地人民政府、有关部门或者有关专业机构报告"⟩
theorem rule_8aee92e0b832_37 (e : Evidence) :
    review check_8aee92e0b832_37 e = .complete ↔ fulfilled check_8aee92e0b832_37 e :=
  complete_iff check_8aee92e0b832_37 e
example : tests check_8aee92e0b832_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7eae22720
原文节选
第四十一条（节选）　有事实证明不可能发生突发事件或者危险已经解除的，发布预警的人民政府应当立即宣布解除预警，
立即办理
-/
def check_8aee92e0b832_41 : Rule := ⟨.time, "有事实证明不可能发生突发事件或者危险已经解除的，发布预警的人民政府", "立即", "宣布解除预警"⟩
theorem rule_8aee92e0b832_41 (e : Evidence) :
    review check_8aee92e0b832_41 e = .complete ↔ fulfilled check_8aee92e0b832_41 e :=
  complete_iff check_8aee92e0b832_41 e
example : tests check_8aee92e0b832_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7eae22720
原文节选
第五十一条（节选）　〔事后评估〕突发事件应急处置工作结束后，履行统一领导职责或者组织处置突发事件的人民政府及其有关部门应当及时组织专业人员，
及时办理
-/
def check_8aee92e0b832_51 : Rule := ⟨.time, "〔事后评估〕突发事件应急处置工作结束后，履行统一领导职责或者组织处置突发事件的人民政府及其有关部门", "及时", "组织专业人员"⟩
theorem rule_8aee92e0b832_51 (e : Evidence) :
    review check_8aee92e0b832_51 e = .complete ↔ fulfilled check_8aee92e0b832_51 e :=
  complete_iff check_8aee92e0b832_51 e
example : tests check_8aee92e0b832_51 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国粮食安全保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a133e4312894
原文节选
第十九条（节选）　县级以上人民政府应当及时足额落实核定的储备规模，
及时办理
-/
def check_835ba899f1a9_19 : Rule := ⟨.time, "县级以上人民政府", "及时", "足额落实核定的储备规模"⟩
theorem rule_835ba899f1a9_19 (e : Evidence) :
    review check_835ba899f1a9_19 e = .complete ↔ fulfilled check_835ba899f1a9_19 e :=
  complete_iff check_835ba899f1a9_19 e
example : tests check_835ba899f1a9_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b1090c73ae9
原文节选
第四十六条（节选）　县级以上红十字会对按照捐赠协议接受的捐赠财产，应当及时主动向捐赠人反馈管理使用情况。
及时办理
-/
def check_16098ed68b90_46 : Rule := ⟨.time, "县级以上红十字会对按照捐赠协议接受的捐赠财产，", "及时", "主动向捐赠人反馈管理使用情况"⟩
theorem rule_16098ed68b90_46 (e : Evidence) :
    review check_16098ed68b90_46 e = .complete ↔ fulfilled check_16098ed68b90_46 e :=
  complete_iff check_16098ed68b90_46 e
example : tests check_16098ed68b90_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019400cb23e40739
原文节选
第二十条（节选）　居民委员会、村民委员会、老年人组织和老年人所在单位发现对老年人实施家庭暴力的，应当及时通报公安机关，
及时办理
-/
def check_d8db80da7842_20 : Rule := ⟨.time, "居民委员会、村民委员会、老年人组织和老年人所在单位发现对老年人实施家庭暴力的，", "及时", "通报公安机关"⟩
theorem rule_d8db80da7842_20 (e : Evidence) :
    review check_d8db80da7842_20 e = .complete ↔ fulfilled check_d8db80da7842_20 e :=
  complete_iff check_d8db80da7842_20 e
example : tests check_d8db80da7842_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019400cb23e40739
原文节选
第二十二条（节选）　省人民政府及其公安、人力资源和社会保障、卫生健康、民政、住房和城乡建设等有关部门应当根据国家有关规定制定具体办法，
依指定依据办理
-/
def check_d8db80da7842_22 : Rule := ⟨.basis, "省人民政府及其公安、人力资源和社会保障、卫生健康、民政、住房和城乡建设等有关部门", "根据国家有关规定", "制定具体办法"⟩
theorem rule_d8db80da7842_22 (e : Evidence) :
    review check_d8db80da7842_22 e = .complete ↔ fulfilled check_d8db80da7842_22 e :=
  complete_iff check_d8db80da7842_22 e
example : tests check_d8db80da7842_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文节选
第三十条（节选）　已经设置的公共汽车、长途汽车和旅游汽车行驶路线、站点，严重影响道路通行的，公安机关交通管理部门应当及时提出调整意见，
及时办理
-/
def check_d4eb0b0ee6bd_30 : Rule := ⟨.time, "已经设置的公共汽车、长途汽车和旅游汽车行驶路线、站点，严重影响道路通行的，公安机关交通管理部门", "及时", "提出调整意见"⟩
theorem rule_d4eb0b0ee6bd_30 (e : Evidence) :
    review check_d4eb0b0ee6bd_30 e = .complete ↔ fulfilled check_d4eb0b0ee6bd_30 e :=
  complete_iff check_d4eb0b0ee6bd_30 e
example : tests check_d4eb0b0ee6bd_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fee65346d0f34
原文节选
第二十九条（节选）　野生动物保护主管部门应当会同有关部门加强对放生野生动物活动的规范和引导。
会同办理
-/
def check_0c9f6a7a60d7_29 : Rule := ⟨.joint, "野生动物保护主管部门", "会同有关部门", "加强对放生野生动物活动的规范和引导"⟩
theorem rule_0c9f6a7a60d7_29 (e : Evidence) :
    review check_0c9f6a7a60d7_29 e = .complete ↔ fulfilled check_0c9f6a7a60d7_29 e :=
  complete_iff check_0c9f6a7a60d7_29 e
example : tests check_0c9f6a7a60d7_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018eb6738e0e4e8a
原文节选
第二十九条（节选）　发现险情，必须立即进行排除并及时上报。
立即办理
-/
def check_0fe6b905fee2_29 : Rule := ⟨.time, "发现险情，", "立即", "进行排除并及时上报"⟩
theorem rule_0fe6b905fee2_29 (e : Evidence) :
    review check_0fe6b905fee2_29 e = .complete ↔ fulfilled check_0fe6b905fee2_29 e :=
  complete_iff check_0fe6b905fee2_29 e
example : tests check_0fe6b905fee2_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b266ce84b08b1
原文节选
第二十一条（节选）　学校发现未成年学生有不良行为的，应当及时制止和纠正，
及时办理
-/
def check_77f92a76a749_21 : Rule := ⟨.time, "学校发现未成年学生有不良行为的，", "及时", "制止和纠正"⟩
theorem rule_77f92a76a749_21 (e : Evidence) :
    review check_77f92a76a749_21 e = .complete ↔ fulfilled check_77f92a76a749_21 e :=
  complete_iff check_77f92a76a749_21 e
example : tests check_77f92a76a749_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019347a4d6c67480
原文节选
第十二条（节选）　县级以上总工会、省级产业工会应当定期对工会劳动法律监督员进行培训，
周期办理
-/
def check_30978083a6d0_12 : Rule := ⟨.period, "县级以上总工会、省级产业工会", "定期", "对工会劳动法律监督员进行培训"⟩
theorem rule_30978083a6d0_12 (e : Evidence) :
    review check_30978083a6d0_12 e = .complete ↔ fulfilled check_30978083a6d0_12 e :=
  complete_iff check_30978083a6d0_12 e
example : tests check_30978083a6d0_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019347a4d6c67480
原文节选
第十六条（节选）　下级工会应当及时办理上级工会交办的劳动法律监督事项，
及时办理
-/
def check_30978083a6d0_16 : Rule := ⟨.time, "下级工会", "及时", "办理上级工会交办的劳动法律监督事项"⟩
theorem rule_30978083a6d0_16 (e : Evidence) :
    review check_30978083a6d0_16 e = .complete ↔ fulfilled check_30978083a6d0_16 e :=
  complete_iff check_30978083a6d0_16 e
example : tests check_30978083a6d0_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省律师条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b04b2583a2b
原文节选
第二十五条（节选）　律师事务所应当按照国家有关规定建立执业风险、事业发展和社会保障等基金。
依指定依据办理
-/
def check_90dd1051502b_25 : Rule := ⟨.basis, "律师事务所", "按照国家有关规定", "建立执业风险、事业发展和社会保障等基金"⟩
theorem rule_90dd1051502b_25 (e : Evidence) :
    review check_90dd1051502b_25 e = .complete ↔ fulfilled check_90dd1051502b_25 e :=
  complete_iff check_90dd1051502b_25 e
example : tests check_90dd1051502b_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省律师条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b04b2583a2b
原文节选
第四十一条（节选）　律师事务所应当及时安排本所律师承办法律援助案件，
及时办理
-/
def check_90dd1051502b_41 : Rule := ⟨.time, "律师事务所", "及时", "安排本所律师承办法律援助案件"⟩
theorem rule_90dd1051502b_41 (e : Evidence) :
    review check_90dd1051502b_41 e = .complete ↔ fulfilled check_90dd1051502b_41 e :=
  complete_iff check_90dd1051502b_41 e
example : tests check_90dd1051502b_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省放射性污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6a79652f
原文节选
第三十四条（节选）　发生或者可能发生辐射事故时，有关涉辐单位应当立即采取必要措施，
立即办理
-/
def check_66410aa3f088_34 : Rule := ⟨.time, "发生或者可能发生辐射事故时，有关涉辐单位", "立即", "采取必要措施"⟩
theorem rule_66410aa3f088_34 (e : Evidence) :
    review check_66410aa3f088_34 e = .complete ↔ fulfilled check_66410aa3f088_34 e :=
  complete_iff check_66410aa3f088_34 e
example : tests check_66410aa3f088_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2169e94e6295
原文节选
第二十条（节选）　无线电台执照有效期届满或者因其他原因终止使用无线电台（站）的，应当立即停止使用无线电台（站），
立即办理
-/
def check_7b73e7fdc556_20 : Rule := ⟨.time, "无线电台执照有效期届满或者因其他原因终止使用无线电台（站）的，", "立即", "停止使用无线电台（站）"⟩
theorem rule_7b73e7fdc556_20 (e : Evidence) :
    review check_7b73e7fdc556_20 e = .complete ↔ fulfilled check_7b73e7fdc556_20 e :=
  complete_iff check_7b73e7fdc556_20 e
example : tests check_7b73e7fdc556_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2169e94e6295
原文节选
第二十一条（节选）　民航、铁路、气象、广播电视、轨道交通、公众移动通信等使用无线电台（站）较多的单位，应当定期自检本单位无线电台（站）的工作状态和设备技术指标。
周期办理
-/
def check_7b73e7fdc556_21 : Rule := ⟨.period, "民航、铁路、气象、广播电视、轨道交通、公众移动通信等使用无线电台（站）较多的单位，", "定期", "自检本单位无线电台（站）的工作状态和设备技术指标"⟩
theorem rule_7b73e7fdc556_21 (e : Evidence) :
    review check_7b73e7fdc556_21 e = .complete ↔ fulfilled check_7b73e7fdc556_21 e :=
  complete_iff check_7b73e7fdc556_21 e
example : tests check_7b73e7fdc556_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a4e7db6
原文节选
第二十六条（节选）　村民选举委员会应当当场公布选举结果。
当场办理
-/
def check_9aa1d2537adf_26 : Rule := ⟨.time, "村民选举委员会", "当场", "公布选举结果"⟩
theorem rule_9aa1d2537adf_26 (e : Evidence) :
    review check_9aa1d2537adf_26 e = .complete ↔ fulfilled check_9aa1d2537adf_26 e :=
  complete_iff check_9aa1d2537adf_26 e
example : tests check_9aa1d2537adf_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196aa33a10f2d4c
原文节选
第二十一条（节选）　省、设区的市标准化行政主管部门应当向社会公开地方标准目录及其文本。
社会公开
-/
def check_68fd06760ad0_21 : Rule := ⟨.publicNotice, "省、设区的市标准化行政主管部门", "向社会", "公开地方标准目录及其文本"⟩
theorem rule_68fd06760ad0_21 (e : Evidence) :
    review check_68fd06760ad0_21 e = .complete ↔ fulfilled check_68fd06760ad0_21 e :=
  complete_iff check_68fd06760ad0_21 e
example : tests check_68fd06760ad0_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省森林管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975e8a761b0843
原文节选
第二十六条（节选）　国家投资或者以国家投资为主的造林绿化项目，应当按照国家规定使用林木良种。
依指定依据办理
-/
def check_d5a3e04a9e1a_26 : Rule := ⟨.basis, "国家投资或者以国家投资为主的造林绿化项目，", "按照国家规定", "使用林木良种"⟩
theorem rule_d5a3e04a9e1a_26 (e : Evidence) :
    review check_d5a3e04a9e1a_26 e = .complete ↔ fulfilled check_d5a3e04a9e1a_26 e :=
  complete_iff check_d5a3e04a9e1a_26 e
example : tests check_d5a3e04a9e1a_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省民用建筑节能与绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019348c2e183426b
原文节选
第三十三条（节选）　国家机关办公建筑、大型公共建筑、省级以上建筑节能示范工程和绿色建筑示范工程、财政支持实施节能改造的建筑应当按照国家有关规定对建筑能效进行测评和标识，
依指定依据办理
-/
def check_60dc079f50f2_33 : Rule := ⟨.basis, "国家机关办公建筑、大型公共建筑、省级以上建筑节能示范工程和绿色建筑示范工程、财政支持实施节能改造的建筑", "按照国家有关规定", "对建筑能效进行测评和标识"⟩
theorem rule_60dc079f50f2_33 (e : Evidence) :
    review check_60dc079f50f2_33 e = .complete ↔ fulfilled check_60dc079f50f2_33 e :=
  complete_iff check_60dc079f50f2_33 e
example : tests check_60dc079f50f2_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省民用建筑节能与绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019348c2e183426b
原文节选
第三十四条（节选）　省节能工作主管部门应当会同其他有关主管部门根据民用建筑的类型和能源消耗统计情况，
会同办理
-/
def check_60dc079f50f2_34 : Rule := ⟨.joint, "省节能工作主管部门", "会同其他有关主管部门", "根据民用建筑的类型和能源消耗统计情况"⟩
theorem rule_60dc079f50f2_34 (e : Evidence) :
    review check_60dc079f50f2_34 e = .complete ↔ fulfilled check_60dc079f50f2_34 e :=
  complete_iff check_60dc079f50f2_34 e
example : tests check_60dc079f50f2_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省民用建筑节能与绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019348c2e183426b
原文节选
第三十六条（节选）　县级以上住房城乡建设主管部门应当会同有关部门组织调查统计和分析本行政区域内既有建筑的建设年代、结构形式、用能系统、能源消耗指标、寿命期等，
会同办理
-/
def check_60dc079f50f2_36 : Rule := ⟨.joint, "县级以上住房城乡建设主管部门", "会同有关部门", "组织调查统计和分析本行政区域内既有建筑的建设年代、结构形式、用能系统、能源消耗指标、寿命期等"⟩
theorem rule_60dc079f50f2_36 (e : Evidence) :
    review check_60dc079f50f2_36 e = .complete ↔ fulfilled check_60dc079f50f2_36 e :=
  complete_iff check_60dc079f50f2_36 e
example : tests check_60dc079f50f2_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b7e22261039
原文节选
第二十六条（节选）　雷电防护装置应当每年检测一次，
逐年办理
-/
def check_b8f78d49542e_26 : Rule := ⟨.period, "雷电防护装置", "每年", "检测一次"⟩
theorem rule_b8f78d49542e_26 (e : Evidence) :
    review check_b8f78d49542e_26 e = .complete ↔ fulfilled check_b8f78d49542e_26 e :=
  complete_iff check_b8f78d49542e_26 e
example : tests check_b8f78d49542e_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b7e22261039
原文节选
第二十九条（节选）　县级以上气象主管机构应当会同发展改革、自然资源、生态环境、交通运输、水利、农业农村等有关部门编制本行政区域内气象设施布局和建设规划，
会同办理
-/
def check_b8f78d49542e_29 : Rule := ⟨.joint, "县级以上气象主管机构", "会同发展改革、自然资源、生态环境、交通运输、水利、农业农村等有关部门", "编制本行政区域内气象设施布局和建设规划"⟩
theorem rule_b8f78d49542e_29 (e : Evidence) :
    review check_b8f78d49542e_29 e = .complete ↔ fulfilled check_b8f78d49542e_29 e :=
  complete_iff check_b8f78d49542e_29 e
example : tests check_b8f78d49542e_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970f7d5d2478
原文节选
第九条（节选）　县级以上人民政府对在气象灾害防御工作中做出突出贡献的单位或者个人，应当按照国家和本省有关规定给予表彰和奖励。
依指定依据办理
-/
def check_12e4d23439a2_9 : Rule := ⟨.basis, "县级以上人民政府对在气象灾害防御工作中做出突出贡献的单位或者个人，", "按照国家和本省有关规定", "给予表彰和奖励"⟩
theorem rule_12e4d23439a2_9 (e : Evidence) :
    review check_12e4d23439a2_9 e = .complete ↔ fulfilled check_12e4d23439a2_9 e :=
  complete_iff check_12e4d23439a2_9 e
example : tests check_12e4d23439a2_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970f7d5d2478
原文节选
第三十一条（节选）　县级以上应急管理、水利、自然资源、生态环境、交通运输、农业农村、住房城乡建设、公安、发展改革、文化和旅游、教育、林业、卫生健康、通信管理等部门应当会同气象主管机构建立联合会商、联防联控工作机制，
会同办理
-/
def check_12e4d23439a2_31 : Rule := ⟨.joint, "县级以上应急管理、水利、自然资源、生态环境、交通运输、农业农村、住房城乡建设、公安、发展改革、文化和旅游、教育、林业、卫生健康、通信管理等部门", "会同气象主管机构", "建立联合会商、联防联控工作机制"⟩
theorem rule_12e4d23439a2_31 (e : Evidence) :
    review check_12e4d23439a2_31 e = .complete ↔ fulfilled check_12e4d23439a2_31 e :=
  complete_iff check_12e4d23439a2_31 e
example : tests check_12e4d23439a2_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省水文条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f00e3d333d93
原文节选
第十六条（节选）　承担水文信息采集和情报预报任务的水文测站，应当及时向县级以上应急管理和水行政主管部门提供实时水情信息及水文情报预报。
及时办理
-/
def check_8b6c80f213af_16 : Rule := ⟨.time, "承担水文信息采集和情报预报任务的水文测站，", "及时", "向县级以上应急管理和水行政主管部门提供实时水情信息及水文情报预报"⟩
theorem rule_8b6c80f213af_16 (e : Evidence) :
    review check_8b6c80f213af_16 e = .complete ↔ fulfilled check_8b6c80f213af_16 e :=
  complete_iff check_8b6c80f213af_16 e
example : tests check_8b6c80f213af_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省水文条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f00e3d333d93
原文节选
第十九条（节选）　水文机构借助公路、桥梁、渠道、航道进行水文监测作业时，应当按照国家有关规定设置警示标志，
依指定依据办理
-/
def check_8b6c80f213af_19 : Rule := ⟨.basis, "水文机构借助公路、桥梁、渠道、航道进行水文监测作业时，", "按照国家有关规定", "设置警示标志"⟩
theorem rule_8b6c80f213af_19 (e : Evidence) :
    review check_8b6c80f213af_19 e = .complete ↔ fulfilled check_8b6c80f213af_19 e :=
  complete_iff check_8b6c80f213af_19 e
example : tests check_8b6c80f213af_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a3428dc3b3fd7
原文节选
第十三条（节选）　在通航水域发生沉船和影响通航的沉物时，沉船、沉物的所有人或者经营人应当立即向交通运输主管部门报告，
立即办理
-/
def check_6a6d80b280cc_13 : Rule := ⟨.time, "在通航水域发生沉船和影响通航的沉物时，沉船、沉物的所有人或者经营人", "立即", "向交通运输主管部门报告"⟩
theorem rule_6a6d80b280cc_13 (e : Evidence) :
    review check_6a6d80b280cc_13 e = .complete ↔ fulfilled check_6a6d80b280cc_13 e :=
  complete_iff check_6a6d80b280cc_13 e
example : tests check_6a6d80b280cc_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省汉江丹江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fc6ef6a0f622b
原文节选
第七条（节选）　受理机关和部门应当按照有关规定予以处理。
依指定依据办理
-/
def check_57107dad1d56_7 : Rule := ⟨.basis, "受理机关和部门", "按照有关规定", "予以处理"⟩
theorem rule_57107dad1d56_7 (e : Evidence) :
    review check_57107dad1d56_7 e = .complete ↔ fulfilled check_57107dad1d56_7 e :=
  complete_iff check_57107dad1d56_7 e
example : tests check_57107dad1d56_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省汉江丹江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fc6ef6a0f622b
原文节选
第二十一条（节选）　汉江、丹江流域设区的市、县（市、区）人民政府，应当按照国家和本省有关规定开展重金属环境安全隐患排查整治，
依指定依据办理
-/
def check_57107dad1d56_21 : Rule := ⟨.basis, "汉江、丹江流域设区的市、县（市、区）人民政府，", "按照国家和本省有关规定", "开展重金属环境安全隐患排查整治"⟩
theorem rule_57107dad1d56_21 (e : Evidence) :
    review check_57107dad1d56_21 e = .complete ↔ fulfilled check_57107dad1d56_21 e :=
  complete_iff check_57107dad1d56_21 e
example : tests check_57107dad1d56_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省汉江丹江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fc6ef6a0f622b
原文节选
第二十四条（节选）　汉江、丹江流域发生或者可能发生水污染事故或者其他突发性事件，严重污染或者可能严重污染水环境，发生地的人民政府应当立即启动相应应急预案，
立即办理
-/
def check_57107dad1d56_24 : Rule := ⟨.time, "汉江、丹江流域发生或者可能发生水污染事故或者其他突发性事件，严重污染或者可能严重污染水环境，发生地的人民政府", "立即", "启动相应应急预案"⟩
theorem rule_57107dad1d56_24 (e : Evidence) :
    review check_57107dad1d56_24 e = .complete ↔ fulfilled check_57107dad1d56_24 e :=
  complete_iff check_57107dad1d56_24 e
example : tests check_57107dad1d56_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a342975b74144
原文节选
第十二条（节选）　公安机关办理货物运输车辆登记、交通运输主管部门实施道路货物运输经营许可时应当当场查验车辆，
当场办理
-/
def check_11747e6df200_12 : Rule := ⟨.time, "公安机关办理货物运输车辆登记、交通运输主管部门实施道路货物运输经营许可时", "当场", "查验车辆"⟩
theorem rule_11747e6df200_12 (e : Evidence) :
    review check_11747e6df200_12 e = .complete ↔ fulfilled check_11747e6df200_12 e :=
  complete_iff check_11747e6df200_12 e
example : tests check_11747e6df200_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省测绘成果管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed8de1112953
原文节选
第三十三条（节选）　利用涉及国家秘密测绘成果开发生产的产品，应当按照国家有关规定进行保密技术处理，
依指定依据办理
-/
def check_089c427b2d2f_33 : Rule := ⟨.basis, "利用涉及国家秘密测绘成果开发生产的产品，", "按照国家有关规定", "进行保密技术处理"⟩
theorem rule_089c427b2d2f_33 (e : Evidence) :
    review check_089c427b2d2f_33 e = .complete ↔ fulfilled check_089c427b2d2f_33 e :=
  complete_iff check_089c427b2d2f_33 e
example : tests check_089c427b2d2f_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174342c3c287a3c
原文节选
第四十九条（节选）　接到投诉举报的测绘地理信息主管部门应当及时依法处理。
及时办理
-/
def check_e5abfe534a05_49 : Rule := ⟨.time, "接到投诉举报的测绘地理信息主管部门", "及时", "依法处理"⟩
theorem rule_e5abfe534a05_49 (e : Evidence) :
    review check_e5abfe534a05_49 e = .complete ↔ fulfilled check_e5abfe534a05_49 e :=
  complete_iff check_e5abfe534a05_49 e
example : tests check_e5abfe534a05_49 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fe9cfc54b7de2
原文节选
第十八条（节选）　消费者人身、财产安全遇到危险的，经营者应当及时给予救助。
及时办理
-/
def check_79513a30ca8f_18 : Rule := ⟨.time, "消费者人身、财产安全遇到危险的，经营者", "及时", "给予救助"⟩
theorem rule_79513a30ca8f_18 (e : Evidence) :
    review check_79513a30ca8f_18 e = .complete ↔ fulfilled check_79513a30ca8f_18 e :=
  complete_iff check_79513a30ca8f_18 e
example : tests check_79513a30ca8f_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fe9cfc54b7de2
原文节选
第十九条（节选）　经营者发现其提供的商品或者服务存在缺陷，有危及人身、财产安全危险的，应当立即向有关行政主管部门报告和告知消费者，
立即办理
-/
def check_79513a30ca8f_19 : Rule := ⟨.time, "经营者发现其提供的商品或者服务存在缺陷，有危及人身、财产安全危险的，", "立即", "向有关行政主管部门报告和告知消费者"⟩
theorem rule_79513a30ca8f_19 (e : Evidence) :
    review check_79513a30ca8f_19 e = .complete ↔ fulfilled check_79513a30ca8f_19 e :=
  complete_iff check_79513a30ca8f_19 e
example : tests check_79513a30ca8f_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fe9cfc54b7de2
原文节选
第四十条（节选）　因经营者的原因需要返工、重作的，经营者应当免费返工、重作，
免费办理
-/
def check_79513a30ca8f_40 : Rule := ⟨.free, "因经营者的原因需要返工、重作的，经营者", "免费", "返工、重作"⟩
theorem rule_79513a30ca8f_40 (e : Evidence) :
    review check_79513a30ca8f_40 e = .complete ↔ fulfilled check_79513a30ca8f_40 e :=
  complete_iff check_79513a30ca8f_40 e
example : tests check_79513a30ca8f_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fe9cfc54b7de2
原文节选
第五十条（节选）　市场监督管理及其他行政主管部门在行政执法过程中，发现经营者的违法经营行为不属于本部门行政执法范畴的，应当及时将案件移送有管辖权的部门。
及时办理
-/
def check_79513a30ca8f_50 : Rule := ⟨.time, "市场监督管理及其他行政主管部门在行政执法过程中，发现经营者的违法经营行为不属于本部门行政执法范畴的，", "及时", "将案件移送有管辖权的部门"⟩
theorem rule_79513a30ca8f_50 (e : Evidence) :
    review check_79513a30ca8f_50 e = .complete ↔ fulfilled check_79513a30ca8f_50 e :=
  complete_iff check_79513a30ca8f_50 e
example : tests check_79513a30ca8f_50 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fe9cfc54b7de2
原文节选
第五十二条（节选）　市场监督管理及其他有关行政主管部门发现并认定经营者提供的商品或者服务存在缺陷，有危及人身、财产安全可能的，应当立即责令经营者采取停止销售、警示、召回、无害化处理、销毁、停止生产或者服务等措施。
立即办理
-/
def check_79513a30ca8f_52 : Rule := ⟨.time, "市场监督管理及其他有关行政主管部门发现并认定经营者提供的商品或者服务存在缺陷，有危及人身、财产安全可能的，", "立即", "责令经营者采取停止销售、警示、召回、无害化处理、销毁、停止生产或者服务等措施"⟩
theorem rule_79513a30ca8f_52 (e : Evidence) :
    review check_79513a30ca8f_52 e = .complete ↔ fulfilled check_79513a30ca8f_52 e :=
  complete_iff check_79513a30ca8f_52 e
example : tests check_79513a30ca8f_52 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9905390c99
原文节选
第三十五条（节选）　学校、医院、养老服务机构和福利院等应当按照有关规定对重点部位开展日间和夜间防火巡查。
依指定依据办理
-/
def check_a983eb2c3aed_35 : Rule := ⟨.basis, "学校、医院、养老服务机构和福利院等", "按照有关规定", "对重点部位开展日间和夜间防火巡查"⟩
theorem rule_a983eb2c3aed_35 (e : Evidence) :
    review check_a983eb2c3aed_35 e = .complete ↔ fulfilled check_a983eb2c3aed_35 e :=
  complete_iff check_a983eb2c3aed_35 e
example : tests check_a983eb2c3aed_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9905390c99
原文节选
第四十一条（节选）　管道燃气经营企业应当定期对其供气范围内的市政燃气设施、建筑区划内业主共有部分的燃气设施检测维护，
周期办理
-/
def check_a983eb2c3aed_41 : Rule := ⟨.period, "管道燃气经营企业", "定期", "对其供气范围内的市政燃气设施、建筑区划内业主共有部分的燃气设施检测维护"⟩
theorem rule_a983eb2c3aed_41 (e : Evidence) :
    review check_a983eb2c3aed_41 e = .complete ↔ fulfilled check_a983eb2c3aed_41 e :=
  complete_iff check_a983eb2c3aed_41 e
example : tests check_a983eb2c3aed_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9905390c99
原文节选
第六十九条（节选）　人员密集场所发生火灾，该场所的现场工作人员应当立即组织、引导人员疏散。
立即办理
-/
def check_a983eb2c3aed_69 : Rule := ⟨.time, "人员密集场所发生火灾，该场所的现场工作人员", "立即", "组织、引导人员疏散"⟩
theorem rule_a983eb2c3aed_69 (e : Evidence) :
    review check_a983eb2c3aed_69 e = .complete ↔ fulfilled check_a983eb2c3aed_69 e :=
  complete_iff check_a983eb2c3aed_69 e
example : tests check_a983eb2c3aed_69 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bcfb5e64e97
原文节选
第十三条（节选）　对需要进行真伪、质量、技术等检测或者鉴定的涉案财物，价格认定机构应当及时告知提出机关，
及时办理
-/
def check_9667a1721f6c_13 : Rule := ⟨.time, "对需要进行真伪、质量、技术等检测或者鉴定的涉案财物，价格认定机构", "及时", "告知提出机关"⟩
theorem rule_9667a1721f6c_13 (e : Evidence) :
    review check_9667a1721f6c_13 e = .complete ↔ fulfilled check_9667a1721f6c_13 e :=
  complete_iff check_9667a1721f6c_13 e
example : tests check_9667a1721f6c_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bcfb5e64e97
原文节选
第十六条（节选）　涉案财物价格认定应当按照国家有关规定进行查验、调查、测算、审核。
依指定依据办理
-/
def check_9667a1721f6c_16 : Rule := ⟨.basis, "涉案财物价格认定", "按照国家有关规定", "进行查验、调查、测算、审核"⟩
theorem rule_9667a1721f6c_16 (e : Evidence) :
    review check_9667a1721f6c_16 e = .complete ↔ fulfilled check_9667a1721f6c_16 e :=
  complete_iff check_9667a1721f6c_16 e
example : tests check_9667a1721f6c_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省渭河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd28c7c7a6e
原文节选
第三十一条（节选）　省水行政主管部门应当会同省自然资源、生态环境等有关主管部门根据国家划定的超采区，
会同办理
-/
def check_872bf1468634_31 : Rule := ⟨.joint, "省水行政主管部门", "会同省自然资源、生态环境等有关主管部门", "根据国家划定的超采区"⟩
theorem rule_872bf1468634_31 (e : Evidence) :
    review check_872bf1468634_31 e = .complete ↔ fulfilled check_872bf1468634_31 e :=
  complete_iff check_872bf1468634_31 e
example : tests check_872bf1468634_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省渭河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd28c7c7a6e
原文节选
第六十一条（节选）　渭河流域新建、改建、扩建直接或者间接向水体排放污染物的建设项目和其他水上设施，应当按照国家规定进行生态环境影响评价。
依指定依据办理
-/
def check_872bf1468634_61 : Rule := ⟨.basis, "渭河流域新建、改建、扩建直接或者间接向水体排放污染物的建设项目和其他水上设施，", "按照国家规定", "进行生态环境影响评价"⟩
theorem rule_872bf1468634_61 (e : Evidence) :
    review check_872bf1468634_61 e = .complete ↔ fulfilled check_872bf1468634_61 e :=
  complete_iff check_872bf1468634_61 e
example : tests check_872bf1468634_61 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6f16409654a
原文节选
第十三条（节选）　省林业主管部门应当会同省自然资源、水利、住房城乡建设、生态环境、农业农村等有关部门确定省级重要湿地名录及范围，
会同办理
-/
def check_ec8e9484c4d5_13 : Rule := ⟨.joint, "省林业主管部门", "会同省自然资源、水利、住房城乡建设、生态环境、农业农村等有关部门", "确定省级重要湿地名录及范围"⟩
theorem rule_ec8e9484c4d5_13 (e : Evidence) :
    review check_ec8e9484c4d5_13 e = .complete ↔ fulfilled check_ec8e9484c4d5_13 e :=
  complete_iff check_ec8e9484c4d5_13 e
example : tests check_ec8e9484c4d5_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6f16409654a
原文节选
第三十八条（节选）　旅游人数超过或者接近最大承载量时，应当及时发布相关信息或者采取必要措施，
及时办理
-/
def check_ec8e9484c4d5_38 : Rule := ⟨.time, "旅游人数超过或者接近最大承载量时，", "及时", "发布相关信息或者采取必要措施"⟩
theorem rule_ec8e9484c4d5_38 (e : Evidence) :
    review check_ec8e9484c4d5_38 e = .complete ↔ fulfilled check_ec8e9484c4d5_38 e :=
  complete_iff check_ec8e9484c4d5_38 e
example : tests check_ec8e9484c4d5_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6f16409654a
原文节选
第四十条（节选）　县级以上水行政主管部门应当会同公安、自然资源、林业、住房城乡建设、交通运输等主管部门开展常态化联合巡查，
会同办理
-/
def check_ec8e9484c4d5_40 : Rule := ⟨.joint, "县级以上水行政主管部门", "会同公安、自然资源、林业、住房城乡建设、交通运输等主管部门", "开展常态化联合巡查"⟩
theorem rule_ec8e9484c4d5_40 (e : Evidence) :
    review check_ec8e9484c4d5_40 e = .complete ↔ fulfilled check_ec8e9484c4d5_40 e :=
  complete_iff check_ec8e9484c4d5_40 e
example : tests check_ec8e9484c4d5_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省煤炭石油天然气开发生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fee64eb760ead
原文节选
第十九条（节选）　石油、天然气开发单位应当每年向所在地县级生态环境主管部门报送年度勘探、钻井、试油等作业计划和生态环境保护措施。
逐年办理
-/
def check_92a292533651_19 : Rule := ⟨.period, "石油、天然气开发单位", "每年", "向所在地县级生态环境主管部门报送年度勘探、钻井、试油等作业计划和生态环境保护措施"⟩
theorem rule_92a292533651_19 (e : Evidence) :
    review check_92a292533651_19 e = .complete ↔ fulfilled check_92a292533651_19 e :=
  complete_iff check_92a292533651_19 e
example : tests check_92a292533651_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省煤炭石油天然气开发生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fee64eb760ead
原文节选
第二十五条（节选）　排放废水应当按照法律、行政法规和国家有关规定设置排污口、安装水污染物排放自动在线监测设备，
依指定依据办理
-/
def check_92a292533651_25 : Rule := ⟨.basis, "排放废水", "按照法律、行政法规和国家有关规定", "设置排污口、安装水污染物排放自动在线监测设备"⟩
theorem rule_92a292533651_25 (e : Evidence) :
    review check_92a292533651_25 e = .complete ↔ fulfilled check_92a292533651_25 e :=
  complete_iff check_92a292533651_25 e
example : tests check_92a292533651_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9b92282def
原文节选
第十条（节选）　设区的市、县（市、区）燃气管理部门应当会同有关部门根据国土空间总体规划和当地经济社会发展规划编制燃气专项规划，
会同办理
-/
def check_5a07a741cbbe_10 : Rule := ⟨.joint, "设区的市、县（市、区）燃气管理部门", "会同有关部门", "根据国土空间总体规划和当地经济社会发展规划编制燃气专项规划"⟩
theorem rule_5a07a741cbbe_10 (e : Evidence) :
    review check_5a07a741cbbe_10 e = .complete ↔ fulfilled check_5a07a741cbbe_10 e :=
  complete_iff check_5a07a741cbbe_10 e
example : tests check_5a07a741cbbe_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9b92282def
原文节选
第二十三条（节选）　管道燃气经营企业应当定期对燃气用户免费进行安全检查，
周期办理
-/
def check_5a07a741cbbe_23 : Rule := ⟨.period, "管道燃气经营企业", "定期", "对燃气用户免费进行安全检查"⟩
theorem rule_5a07a741cbbe_23 (e : Evidence) :
    review check_5a07a741cbbe_23 e = .complete ↔ fulfilled check_5a07a741cbbe_23 e :=
  complete_iff check_5a07a741cbbe_23 e
example : tests check_5a07a741cbbe_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba1e28836106
原文节选
第二十条（节选）　乡（镇）人民政府、街道办事处和居民委员会、村民委员会应当定期组织所属辖区内的单位和居民进行杀灭老鼠、苍蝇、蚊子、蟑螂等病媒生物及清除其孳生地的活动，
周期办理
-/
def check_ac633ebc2004_20 : Rule := ⟨.period, "乡（镇）人民政府、街道办事处和居民委员会、村民委员会", "定期", "组织所属辖区内的单位和居民进行杀灭老鼠、苍蝇、蚊子、蟑螂等病媒生物及清除其孳生地的活动"⟩
theorem rule_ac633ebc2004_20 (e : Evidence) :
    review check_ac633ebc2004_20 e = .complete ↔ fulfilled check_ac633ebc2004_20 e :=
  complete_iff check_ac633ebc2004_20 e
example : tests check_ac633ebc2004_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba1e28836106
原文节选
第二十五条（节选）　省人民政府爱卫会应当定期对本省市场销售的卫生杀灭病媒生物药品组织质量检测，
周期办理
-/
def check_ac633ebc2004_25 : Rule := ⟨.period, "省人民政府爱卫会", "定期", "对本省市场销售的卫生杀灭病媒生物药品组织质量检测"⟩
theorem rule_ac633ebc2004_25 (e : Evidence) :
    review check_ac633ebc2004_25 e = .complete ↔ fulfilled check_ac633ebc2004_25 e :=
  complete_iff check_ac633ebc2004_25 e
example : tests check_ac633ebc2004_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文节选
第八十八条（节选）　省住房和城乡建设主管部门应当会同省财政部门对维修资金的缴存、使用、管理和退还等制定具体实施办法。
会同办理
-/
def check_8fbd45f5ed53_88 : Rule := ⟨.joint, "省住房和城乡建设主管部门", "会同省财政部门", "对维修资金的缴存、使用、管理和退还等制定具体实施办法"⟩
theorem rule_8fbd45f5ed53_88 (e : Evidence) :
    review check_8fbd45f5ed53_88 e = .complete ↔ fulfilled check_8fbd45f5ed53_88 e :=
  complete_iff check_8fbd45f5ed53_88 e
example : tests check_8fbd45f5ed53_88 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文节选
第一百一十三条（节选）　对于业主提出的合理意见，物业服务人应当及时予以解决；
及时办理
-/
def check_8fbd45f5ed53_113 : Rule := ⟨.time, "对于业主提出的合理意见，物业服务人", "及时", "予以解决"⟩
theorem rule_8fbd45f5ed53_113 (e : Evidence) :
    review check_8fbd45f5ed53_113 e = .complete ↔ fulfilled check_8fbd45f5ed53_113 e :=
  complete_iff check_8fbd45f5ed53_113 e
example : tests check_8fbd45f5ed53_113 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省特种设备安全监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128501dca0fea
原文节选
第三十六条（节选）　特种设备事故发生后，事故单位应当立即启动事故应急预案，
立即办理
-/
def check_0d63188a0bfd_36 : Rule := ⟨.time, "特种设备事故发生后，事故单位", "立即", "启动事故应急预案"⟩
theorem rule_0d63188a0bfd_36 (e : Evidence) :
    review check_0d63188a0bfd_36 e = .complete ↔ fulfilled check_0d63188a0bfd_36 e :=
  complete_iff check_0d63188a0bfd_36 e
example : tests check_0d63188a0bfd_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省生态环境监测服务监督管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fee6514672aab
原文节选
第七条（节选）　生态环境监测机构应当定期审查和完善管理体系，
周期办理
-/
def check_459b02bc5b9d_7 : Rule := ⟨.period, "生态环境监测机构", "定期", "审查和完善管理体系"⟩
theorem rule_459b02bc5b9d_7 (e : Evidence) :
    review check_459b02bc5b9d_7 e = .complete ↔ fulfilled check_459b02bc5b9d_7 e :=
  complete_iff check_459b02bc5b9d_7 e
example : tests check_459b02bc5b9d_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dd2748c10ac
原文节选
第三十一条（节选）　废弃家用电器应当按照国家有关废弃电器电子产品的规定进行处理。
依指定依据办理
-/
def check_8c4495325ef9_31 : Rule := ⟨.basis, "废弃家用电器", "按照国家有关废弃电器电子产品的规定", "进行处理"⟩
theorem rule_8c4495325ef9_31 (e : Evidence) :
    review check_8c4495325ef9_31 e = .complete ↔ fulfilled check_8c4495325ef9_31 e :=
  complete_iff check_8c4495325ef9_31 e
example : tests check_8c4495325ef9_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018eb65f6bc32cbd
原文节选
第三十条（节选）　知识产权技术调查官名录应当向社会公布并动态调整。
社会公开
-/
def check_4c67cd539f8b_30 : Rule := ⟨.publicNotice, "知识产权技术调查官名录", "向社会", "公布并动态调整"⟩
theorem rule_4c67cd539f8b_30 (e : Evidence) :
    review check_4c67cd539f8b_30 e = .complete ↔ fulfilled check_4c67cd539f8b_30 e :=
  complete_iff check_4c67cd539f8b_30 e
example : tests check_4c67cd539f8b_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018eb65f6bc32cbd
原文节选
第三十六条（节选）　省知识产权主管部门、负有知识产权保护职责的部门应当会同其他有关部门建立统一的知识产权鉴定机构名录库并予以公开和动态调整。
会同办理
-/
def check_4c67cd539f8b_36 : Rule := ⟨.joint, "省知识产权主管部门、负有知识产权保护职责的部门", "会同其他有关部门", "建立统一的知识产权鉴定机构名录库并予以公开和动态调整"⟩
theorem rule_4c67cd539f8b_36 (e : Evidence) :
    review check_4c67cd539f8b_36 e = .complete ↔ fulfilled check_4c67cd539f8b_36 e :=
  complete_iff check_4c67cd539f8b_36 e
example : tests check_4c67cd539f8b_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018eb65f6bc32cbd
原文节选
第三十八条（节选）　县级以上知识产权主管部门、负有知识产权保护职责的部门应当会同有关部门建立健全新技术、新产业、新业态、新模式知识产权保护规则，
会同办理
-/
def check_4c67cd539f8b_38 : Rule := ⟨.joint, "县级以上知识产权主管部门、负有知识产权保护职责的部门", "会同有关部门", "建立健全新技术、新产业、新业态、新模式知识产权保护规则"⟩
theorem rule_4c67cd539f8b_38 (e : Evidence) :
    review check_4c67cd539f8b_38 e = .complete ↔ fulfilled check_4c67cd539f8b_38 e :=
  complete_iff check_4c67cd539f8b_38 e
example : tests check_4c67cd539f8b_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348461867eea
原文节选
第三十六条（节选）　转让国家出资勘查形成的探矿权、采矿权，应当按照国家的规定进行评估和确认。
依指定依据办理
-/
def check_eca64a133a9b_36 : Rule := ⟨.basis, "转让国家出资勘查形成的探矿权、采矿权，", "按照国家的规定", "进行评估和确认"⟩
theorem rule_eca64a133a9b_36 (e : Evidence) :
    review check_eca64a133a9b_36 e = .complete ↔ fulfilled check_eca64a133a9b_36 e :=
  complete_iff check_eca64a133a9b_36 e
example : tests check_eca64a133a9b_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d30507ca9
原文节选
第三十七条（节选）　各级人民政府和有关行政管理部门、社会团体应当定期对在科普工作中做出突出贡献或者捐资数额较大的单位和个人，
周期办理
-/
def check_e3264b2340ff_37 : Rule := ⟨.period, "各级人民政府和有关行政管理部门、社会团体", "定期", "对在科普工作中做出突出贡献或者捐资数额较大的单位和个人"⟩
theorem rule_e3264b2340ff_37 (e : Evidence) :
    review check_e3264b2340ff_37 e = .complete ↔ fulfilled check_e3264b2340ff_37 e :=
  complete_iff check_e3264b2340ff_37 e
example : tests check_e3264b2340ff_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省秦始皇陵保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec98d0fe7226
原文节选
第三十条（节选）　对巡查中发现的问题应当立即采取措施，
立即办理
-/
def check_b8971c3d0208_30 : Rule := ⟨.time, "对巡查中发现的问题", "立即", "采取措施"⟩
theorem rule_b8971c3d0208_30 (e : Evidence) :
    review check_b8971c3d0208_30 e = .complete ↔ fulfilled check_b8971c3d0208_30 e :=
  complete_iff check_b8971c3d0208_30 e
example : tests check_b8971c3d0208_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193fce9f6d277f7
原文节选
第十七条（节选）　与取用水相关的水利规划、水利工程项目，需开展水资源论证的相关规划和需要办理取水许可的非水利建设项目，应当按照国家和本省有关规定开展节水评价。
依指定依据办理
-/
def check_d0ebfe740a93_17 : Rule := ⟨.basis, "与取用水相关的水利规划、水利工程项目，需开展水资源论证的相关规划和需要办理取水许可的非水利建设项目，", "按照国家和本省有关规定", "开展节水评价"⟩
theorem rule_d0ebfe740a93_17 (e : Evidence) :
    review check_d0ebfe740a93_17 e = .complete ↔ fulfilled check_d0ebfe740a93_17 e :=
  complete_iff check_d0ebfe740a93_17 e
example : tests check_d0ebfe740a93_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b1126d2
原文节选
第十四条（节选）　对国家规定淘汰期限的用能产品、设备、生产工艺，省发展改革行政主管部门应当会同有关部门制定淘汰计划，
会同办理
-/
def check_4c1341e9c87e_14 : Rule := ⟨.joint, "对国家规定淘汰期限的用能产品、设备、生产工艺，省发展改革行政主管部门", "会同有关部门", "制定淘汰计划"⟩
theorem rule_4c1341e9c87e_14 (e : Evidence) :
    review check_4c1341e9c87e_14 e = .complete ↔ fulfilled check_4c1341e9c87e_14 e :=
  complete_iff check_4c1341e9c87e_14 e
example : tests check_4c1341e9c87e_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128914f2d47f8
原文节选
第十四条（节选）　省人民政府及其财政部门、价格主管部门应当向社会公布批准的收费项目和收费标准。
社会公开
-/
def check_3a6329e2eed0_14 : Rule := ⟨.publicNotice, "省人民政府及其财政部门、价格主管部门", "向社会", "公布批准的收费项目和收费标准"⟩
theorem rule_3a6329e2eed0_14 (e : Evidence) :
    review check_3a6329e2eed0_14 e = .complete ↔ fulfilled check_3a6329e2eed0_14 e :=
  complete_iff check_3a6329e2eed0_14 e
example : tests check_3a6329e2eed0_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa8d093e1acc
原文节选
第九条（节选）　计量标准器具应当按照国家有关规定进行考核。
依指定依据办理
-/
def check_8f2b8b2069c3_9 : Rule := ⟨.basis, "计量标准器具", "按照国家有关规定", "进行考核"⟩
theorem rule_8f2b8b2069c3_9 (e : Evidence) :
    review check_8f2b8b2069c3_9 e = .complete ↔ fulfilled check_8f2b8b2069c3_9 e :=
  complete_iff check_8f2b8b2069c3_9 e
example : tests check_8f2b8b2069c3_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
