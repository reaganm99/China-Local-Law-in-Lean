import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《上海口岸服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e715700b375e
原文节选
第二十条（节选）　对口岸与海关特殊监管区域间的保税货物流转，市发展改革、口岸服务等部门和本市海关特殊监管区域管理机构应当配合口岸查验机构，
配合职责核对
-/
def check_762eb46939fe_20 : Rule := ⟨"对口岸与海关特殊监管区域间的保税货物流转，市发展改革、口岸服务等部门和本市海关特殊监管区域管理机构", .assistance, "配合", "口岸查验机构"⟩
theorem rule_762eb46939fe_20 (e : Evidence) :
    review check_762eb46939fe_20 e = .met ↔ fulfilled check_762eb46939fe_20 e :=
  met_iff check_762eb46939fe_20 e
example : tests check_762eb46939fe_20 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《上海口岸服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e715700b375e
原文节选
第二十四条（节选）　市经济信息化、口岸服务、商务、市场监管、税务等部门应当会同口岸查验机构、人民银行、外汇管理部门建立企业诚信信息共享机制，
会同职责核对
-/
def check_762eb46939fe_24 : Rule := ⟨"市经济信息化、口岸服务、商务、市场监管、税务等部门", .coordination, "会同", "口岸查验机构、人民银行、外汇管理部门建立企业诚信信息共享机制"⟩
theorem rule_762eb46939fe_24 (e : Evidence) :
    review check_762eb46939fe_24 e = .met ↔ fulfilled check_762eb46939fe_24 e :=
  met_iff check_762eb46939fe_24 e
example : tests check_762eb46939fe_24 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《上海口岸服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e715700b375e
原文节选
第二十五条（节选）　市发展改革、市场监管、商务、交通、口岸服务等部门应当协同口岸查验机构引导国际货运代理、国际船舶代理、报检报关代理等中介服务机构发展，
协同职责核对
-/
def check_762eb46939fe_25 : Rule := ⟨"市发展改革、市场监管、商务、交通、口岸服务等部门", .coordination, "协同", "口岸查验机构引导国际货运代理、国际船舶代理、报检报关代理等中介服务机构发展"⟩
theorem rule_762eb46939fe_25 (e : Evidence) :
    review check_762eb46939fe_25 e = .met ↔ fulfilled check_762eb46939fe_25 e :=
  met_iff check_762eb46939fe_25 e
example : tests check_762eb46939fe_25 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《上海市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0be490185c447276a0f71
原文节选
第十四条（节选）　各级人民政府应当推动农村养老事业发展，
推动职责核对
-/
def check_94f4eb59eabd_14 : Rule := ⟨"各级人民政府", .promotion, "推动", "农村养老事业发展"⟩
theorem rule_94f4eb59eabd_14 (e : Evidence) :
    review check_94f4eb59eabd_14 e = .met ↔ fulfilled check_94f4eb59eabd_14 e :=
  met_iff check_94f4eb59eabd_14 e
example : tests check_94f4eb59eabd_14 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《上海市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0be490185c447276a0f71
原文节选
第十六条（节选）　相关区人民政府应当统筹考虑乡村聚落格局以及基础设施和公共服务设施用地布局，
统筹职责核对
-/
def check_94f4eb59eabd_16 : Rule := ⟨"相关区人民政府", .coordination, "统筹", "考虑乡村聚落格局以及基础设施和公共服务设施用地布局"⟩
theorem rule_94f4eb59eabd_16 (e : Evidence) :
    review check_94f4eb59eabd_16 e = .met ↔ fulfilled check_94f4eb59eabd_16 e :=
  met_iff check_94f4eb59eabd_16 e
example : tests check_94f4eb59eabd_16 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《上海市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4f90542e04f4
原文节选
第五条（节选）　工会、共产主义青年团、妇女联合会，计划生育协会、人口学会等社会团体，企业、事业单位、其他社会组织和公民都应当协助人民政府开展人口与计划生育工作。
协助职责核对
-/
def check_638d23623fa4_5 : Rule := ⟨"工会、共产主义青年团、妇女联合会，计划生育协会、人口学会等社会团体，企业、事业单位、其他社会组织和公民都", .assistance, "协助", "人民政府开展人口与计划生育工作"⟩
theorem rule_638d23623fa4_5 (e : Evidence) :
    review check_638d23623fa4_5 e = .met ↔ fulfilled check_638d23623fa4_5 e :=
  met_iff check_638d23623fa4_5 e
example : tests check_638d23623fa4_5 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《上海市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
原文节选
第十九条（节选）　行业协会、商会应当加强内部管理和能力建设，
加强工作力度核对
-/
def check_9f983cac7d49_19 : Rule := ⟨"行业协会、商会", .strengthen, "加强", "内部管理和能力建设"⟩
theorem rule_9f983cac7d49_19 (e : Evidence) :
    review check_9f983cac7d49_19 e = .met ↔ fulfilled check_9f983cac7d49_19 e :=
  met_iff check_9f983cac7d49_19 e
example : tests check_9f983cac7d49_19 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《上海市住宅物业管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786cda671707
原文节选
第二十五条（节选）　经百分之二十以上业主提议，业主委员会应当组织召开业主大会临时会议。
组织职责核对
-/
def check_8951bc663b8b_25 : Rule := ⟨"经百分之二十以上业主提议，业主委员会", .coordination, "组织", "召开业主大会临时会议"⟩
theorem rule_8951bc663b8b_25 (e : Evidence) :
    review check_8951bc663b8b_25 e = .met ↔ fulfilled check_8951bc663b8b_25 e :=
  met_iff check_8951bc663b8b_25 e
example : tests check_8951bc663b8b_25 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《上海市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cebe351d85720
原文节选
第十五条（节选）　教育、体育部门应当协同落实国家青少年和学校体育活动促进计划，
协同职责核对
-/
def check_5ebc768aea75_15 : Rule := ⟨"教育、体育部门", .coordination, "协同", "落实国家青少年和学校体育活动促进计划"⟩
theorem rule_5ebc768aea75_15 (e : Evidence) :
    review check_5ebc768aea75_15 e = .met ↔ fulfilled check_5ebc768aea75_15 e :=
  met_iff check_5ebc768aea75_15 e
example : tests check_5ebc768aea75_15 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《上海市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cebe351d85720
原文节选
第四十一条（节选）　市、区体育总会应当加强对体育组织的指导和服务，
加强工作力度核对
-/
def check_5ebc768aea75_41 : Rule := ⟨"市、区体育总会", .strengthen, "加强", "对体育组织的指导和服务"⟩
theorem rule_5ebc768aea75_41 (e : Evidence) :
    review check_5ebc768aea75_41 e = .met ↔ fulfilled check_5ebc768aea75_41 e :=
  met_iff check_5ebc768aea75_41 e
example : tests check_5ebc768aea75_41 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《上海市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc304a233630
原文节选
第三十条（节选）　本市商务等行政管理部门、商会、行业协会等应当加强对中小企业在投资、开拓市场等方面的指导和服务。
加强工作力度核对
-/
def check_475433db1909_30 : Rule := ⟨"本市商务等行政管理部门、商会、行业协会等", .strengthen, "加强", "对中小企业在投资、开拓市场等方面的指导和服务"⟩
theorem rule_475433db1909_30 (e : Evidence) :
    review check_475433db1909_30 e = .met ↔ fulfilled check_475433db1909_30 e :=
  met_iff check_475433db1909_30 e
example : tests check_475433db1909_30 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《上海市促进多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b4d00d84711cc
原文节选
第七条（节选）　负责组织协调矛盾纠纷多元化解工作的机构，应当协调完善矛盾纠纷多元化解工作综合机制，
协调职责核对
-/
def check_6fc2556db1f8_7 : Rule := ⟨"负责组织协调矛盾纠纷多元化解工作的机构，", .coordination, "协调", "完善矛盾纠纷多元化解工作综合机制"⟩
theorem rule_6fc2556db1f8_7 (e : Evidence) :
    review check_6fc2556db1f8_7 e = .met ↔ fulfilled check_6fc2556db1f8_7 e :=
  met_iff check_6fc2556db1f8_7 e
example : tests check_6fc2556db1f8_7 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《上海市促进多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b4d00d84711cc
原文节选
第六十三条（节选）　乡镇和街道司法所应当加强对社区调解员队伍和基层大调解工作的日常指导，
加强工作力度核对
-/
def check_6fc2556db1f8_63 : Rule := ⟨"乡镇和街道司法所", .strengthen, "加强", "对社区调解员队伍和基层大调解工作的日常指导"⟩
theorem rule_6fc2556db1f8_63 (e : Evidence) :
    review check_6fc2556db1f8_63 e = .met ↔ fulfilled check_6fc2556db1f8_63 e :=
  met_iff check_6fc2556db1f8_63 e
example : tests check_6fc2556db1f8_63 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《上海市促进大型科学仪器设施共享规定》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4f84ed113012
原文节选
第五条（节选）　对使用财政资金出资购置、建设的大型科学仪器设施，管理单位应当加强集中集约管理和信息化建设，
加强工作力度核对
-/
def check_3530722c2e52_5 : Rule := ⟨"对使用财政资金出资购置、建设的大型科学仪器设施，管理单位", .strengthen, "加强", "集中集约管理和信息化建设"⟩
theorem rule_3530722c2e52_5 (e : Evidence) :
    review check_3530722c2e52_5 e = .met ↔ fulfilled check_3530722c2e52_5 e :=
  met_iff check_3530722c2e52_5 e
example : tests check_3530722c2e52_5 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《上海市促进家庭农场发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d78670c271a17
原文节选
第十三条（节选）　农业科研、农技推广等机构应当组织农业科研人员、农技推广人员，
组织职责核对
-/
def check_b4a32d80851a_13 : Rule := ⟨"农业科研、农技推广等机构", .coordination, "组织", "农业科研人员、农技推广人员"⟩
theorem rule_b4a32d80851a_13 (e : Evidence) :
    review check_b4a32d80851a_13 e = .met ↔ fulfilled check_b4a32d80851a_13 e :=
  met_iff check_b4a32d80851a_13 e
example : tests check_b4a32d80851a_13 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《上海市促进电子商务发展规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe68a33f8e
原文节选
第十三条（节选）　市口岸、经济信息化和商务行政管理部门应当推进电子口岸数据交换平台应用功能的拓展，
推进职责核对
-/
def check_22cbefb63cac_13 : Rule := ⟨"市口岸、经济信息化和商务行政管理部门", .promotion, "推进", "电子口岸数据交换平台应用功能的拓展"⟩
theorem rule_22cbefb63cac_13 (e : Evidence) :
    review check_22cbefb63cac_13 e = .met ↔ fulfilled check_22cbefb63cac_13 e :=
  met_iff check_22cbefb63cac_13 e
example : tests check_22cbefb63cac_13 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《上海市促进虹桥国际中央商务区发展条例》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186926061a27cd0
原文节选
第二十七条（节选）　商务区应当促进会展流量转化为区域消费增量、贸易增量和产业增量。
促进职责核对
-/
def check_303415c401bf_27 : Rule := ⟨"商务区", .promotion, "促进", "会展流量转化为区域消费增量、贸易增量和产业增量"⟩
theorem rule_303415c401bf_27 (e : Evidence) :
    review check_303415c401bf_27 e = .met ↔ fulfilled check_303415c401bf_27 e :=
  met_iff check_303415c401bf_27 e
example : tests check_303415c401bf_27 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《上海市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b838f2662b8a
原文节选
第十六条（节选）　文化、科技等部门应当推动公共图书馆、文化馆、国有博物馆（纪念馆）、国有美术馆、科技馆等公共文化设施的管理单位根据其功能定位，
推动职责核对
-/
def check_59b5edb871ff_16 : Rule := ⟨"文化、科技等部门", .promotion, "推动", "公共图书馆、文化馆、国有博物馆（纪念馆）、国有美术馆、科技馆等公共文化设施的管理单位根据其功能定位"⟩
theorem rule_59b5edb871ff_16 (e : Evidence) :
    review check_59b5edb871ff_16 e = .met ↔ fulfilled check_59b5edb871ff_16 e :=
  met_iff check_59b5edb871ff_16 e
example : tests check_59b5edb871ff_16 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《上海市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b838f2662b8a
原文节选
第五十七条（节选）　财政、税务、民政等部门应当支持符合条件的公益性社会团体依法申请公益性捐赠税前扣除。
支持职责核对
-/
def check_59b5edb871ff_57 : Rule := ⟨"财政、税务、民政等部门", .assistance, "支持", "符合条件的公益性社会团体依法申请公益性捐赠税前扣除"⟩
theorem rule_59b5edb871ff_57 (e : Evidence) :
    review check_59b5edb871ff_57 e = .met ↔ fulfilled check_59b5edb871ff_57 e :=
  met_iff check_59b5edb871ff_57 e
example : tests check_59b5edb871ff_57 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《上海市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fa519ff262a
原文节选
第五十九条（节选）　收费期限届满的收费公路，市交通行政管理部门应当组织收费单位及时拆除收费站设施。
组织职责核对
-/
def check_a738fb39af4d_59 : Rule := ⟨"收费期限届满的收费公路，市交通行政管理部门", .coordination, "组织", "收费单位及时拆除收费站设施"⟩
theorem rule_a738fb39af4d_59 (e : Evidence) :
    review check_a738fb39af4d_59 e = .met ↔ fulfilled check_a738fb39af4d_59 e :=
  met_iff check_a738fb39af4d_59 e
example : tests check_a738fb39af4d_59 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《上海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955f2223e93f6e
原文节选
第三十六条（节选）　常务委员会会议审议地方性法规案，应当邀请市人民代表大会代表列席，
邀请职责核对
-/
def check_46784262d050_36 : Rule := ⟨"常务委员会会议审议地方性法规案，", .procedure, "邀请", "市人民代表大会代表列席"⟩
theorem rule_46784262d050_36 (e : Evidence) :
    review check_46784262d050_36 e = .met ↔ fulfilled check_46784262d050_36 e :=
  met_iff check_46784262d050_36 e
example : tests check_46784262d050_36 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《上海市区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4fa5883415dc
原文节选
第十条（节选）　人大街道工委应当加强自身建设，
加强工作力度核对
-/
def check_6922a75821e5_10 : Rule := ⟨"人大街道工委", .strengthen, "加强", "自身建设"⟩
theorem rule_6922a75821e5_10 (e : Evidence) :
    review check_6922a75821e5_10 e = .met ↔ fulfilled check_6922a75821e5_10 e :=
  met_iff check_6922a75821e5_10 e
example : tests check_6922a75821e5_10 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《上海市区和乡镇人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c78b05bc75e9e
原文节选
第十七条（节选）　设在乡镇行政区域内的区属单位的职工，应当参加区和乡镇人民代表大会代表的选举；
参加职责核对
-/
def check_c4eb1675a11e_17 : Rule := ⟨"设在乡镇行政区域内的区属单位的职工，", .procedure, "参加", "区和乡镇人民代表大会代表的选举"⟩
theorem rule_c4eb1675a11e_17 (e : Evidence) :
    review check_c4eb1675a11e_17 e = .met ↔ fulfilled check_c4eb1675a11e_17 e :=
  met_iff check_c4eb1675a11e_17 e
example : tests check_c4eb1675a11e_17 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《上海市单用途预付消费卡管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c5166bf244e67
原文节选
第九条（节选）　单用途卡行业组织以及相关行业协会、商会应当加强行业自律，
加强工作力度核对
-/
def check_99fe222c87bb_9 : Rule := ⟨"单用途卡行业组织以及相关行业协会、商会", .strengthen, "加强", "行业自律"⟩
theorem rule_99fe222c87bb_9 (e : Evidence) :
    review check_99fe222c87bb_9 e = .met ↔ fulfilled check_99fe222c87bb_9 e :=
  met_iff check_99fe222c87bb_9 e
example : tests check_99fe222c87bb_9 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《上海市发展方式绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d732a18a61211
原文节选
第四十五条（节选）　市、区人民政府应当加大对绿色转型相关的技术创新、产业发展和金融服务等活动的财政支持力度。
加强工作力度核对
-/
def check_0805a830aefd_45 : Rule := ⟨"市、区人民政府", .strengthen, "加大", "对绿色转型相关的技术创新、产业发展和金融服务等活动的财政支持力度"⟩
theorem rule_0805a830aefd_45 (e : Evidence) :
    review check_0805a830aefd_45 e = .met ↔ fulfilled check_0805a830aefd_45 e :=
  met_iff check_0805a830aefd_45 e
example : tests check_0805a830aefd_45 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《上海市发展规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997a87f64e48ca
原文节选
第二十条（节选）　编制发展规划应当征求本级人民代表大会有关专门委员会和常务委员会有关工作机构、本级政治协商会议有关专门委员会、同级有关部门和单位、下一级人民政府的意见。
征求职责核对
-/
def check_0cdb7b1f3301_20 : Rule := ⟨"编制发展规划", .procedure, "征求", "本级人民代表大会有关专门委员会和常务委员会有关工作机构、本级政治协商会议有关专门委员会、同级有关部门和单位、下一级人民政府的意见"⟩
theorem rule_0cdb7b1f3301_20 (e : Evidence) :
    review check_0cdb7b1f3301_20 e = .met ↔ fulfilled check_0cdb7b1f3301_20 e :=
  met_iff check_0cdb7b1f3301_20 e
example : tests check_0cdb7b1f3301_20 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《上海市发展规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997a87f64e48ca
原文节选
第二十九条（节选）　市、区人民政府和有关部门应当引导要素资源向有利于发展规划实施的方向和结构合理配置，
引导职责核对
-/
def check_0cdb7b1f3301_29 : Rule := ⟨"市、区人民政府和有关部门", .promotion, "引导", "要素资源向有利于发展规划实施的方向和结构合理配置"⟩
theorem rule_0cdb7b1f3301_29 (e : Evidence) :
    review check_0cdb7b1f3301_29 e = .met ↔ fulfilled check_0cdb7b1f3301_29 e :=
  met_iff check_0cdb7b1f3301_29 e
example : tests check_0cdb7b1f3301_29 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《上海市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051e1326660b9
原文节选
第三十五条（节选）　鉴定机构应当支持鉴定人出庭作证，
支持职责核对
-/
def check_48d2c42b3aa9_35 : Rule := ⟨"鉴定机构", .assistance, "支持", "鉴定人出庭作证"⟩
theorem rule_48d2c42b3aa9_35 (e : Evidence) :
    review check_48d2c42b3aa9_35 e = .met ↔ fulfilled check_48d2c42b3aa9_35 e :=
  met_iff check_48d2c42b3aa9_35 e
example : tests check_48d2c42b3aa9_35 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《上海市国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285983c418e4
原文节选
第十七条（节选）　文广影视、新闻出版部门应当指导有关单位做好国防教育题材的文学、艺术、影视作品的创作、出版、展览展示、演出、播映等工作。
指导职责核对
-/
def check_0da91c4e8402_17 : Rule := ⟨"文广影视、新闻出版部门", .assistance, "指导", "有关单位做好国防教育题材的文学、艺术、影视作品的创作、出版、展览展示、演出、播映等工作"⟩
theorem rule_0da91c4e8402_17 (e : Evidence) :
    review check_0da91c4e8402_17 e = .met ↔ fulfilled check_0da91c4e8402_17 e :=
  met_iff check_0da91c4e8402_17 e
example : tests check_0da91c4e8402_17 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《上海市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786c84951a9f
原文节选
第七条（节选）　本市应当加强城市管理行政执法队伍建设，
加强工作力度核对
-/
def check_36f69333fd7f_7 : Rule := ⟨"本市", .strengthen, "加强", "城市管理行政执法队伍建设"⟩
theorem rule_36f69333fd7f_7 (e : Evidence) :
    review check_36f69333fd7f_7 e = .met ↔ fulfilled check_36f69333fd7f_7 e :=
  met_iff check_36f69333fd7f_7 e
example : tests check_36f69333fd7f_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《上海市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786c84951a9f
原文节选
第八条（节选）　各级人民政府和相关行政管理部门以及广播电台、电视台、报刊和互联网站等新闻媒体应当加强城市管理法律法规的宣传，
加强工作力度核对
-/
def check_36f69333fd7f_8 : Rule := ⟨"各级人民政府和相关行政管理部门以及广播电台、电视台、报刊和互联网站等新闻媒体", .strengthen, "加强", "城市管理法律法规的宣传"⟩
theorem rule_36f69333fd7f_8 (e : Evidence) :
    review check_36f69333fd7f_8 e = .met ↔ fulfilled check_36f69333fd7f_8 e :=
  met_iff check_36f69333fd7f_8 e
example : tests check_36f69333fd7f_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《上海市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4d7f6cfd1801
原文节选
第十三条（节选）　市应急管理部门应当会同其他负有安全生产监督管理职责的部门与长江三角洲区域的相关部门建立安全生产工作协作机制，
会同职责核对
-/
def check_52431c4bad2c_13 : Rule := ⟨"市应急管理部门", .coordination, "会同", "其他负有安全生产监督管理职责的部门与长江三角洲区域的相关部门建立安全生产工作协作机制"⟩
theorem rule_52431c4bad2c_13 (e : Evidence) :
    review check_52431c4bad2c_13 e = .met ↔ fulfilled check_52431c4bad2c_13 e :=
  met_iff check_52431c4bad2c_13 e
example : tests check_52431c4bad2c_13 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《上海市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4d7f6cfd1801
原文节选
第六十五条（节选）　应急管理综合执法队伍应当加强安全生产执法，
加强工作力度核对
-/
def check_52431c4bad2c_65 : Rule := ⟨"应急管理综合执法队伍", .strengthen, "加强", "安全生产执法"⟩
theorem rule_52431c4bad2c_65 (e : Evidence) :
    review check_52431c4bad2c_65 e = .met ↔ fulfilled check_52431c4bad2c_65 e :=
  met_iff check_52431c4bad2c_65 e
example : tests check_52431c4bad2c_65 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《上海市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc32fcdb3686
原文节选
第十四条（节选）　市突发公共事件应急管理委员会办公室应当加强对本市单元化应急管理工作的指导，
加强工作力度核对
-/
def check_65cd11a7a5ee_14 : Rule := ⟨"市突发公共事件应急管理委员会办公室", .strengthen, "加强", "对本市单元化应急管理工作的指导"⟩
theorem rule_65cd11a7a5ee_14 (e : Evidence) :
    review check_65cd11a7a5ee_14 e = .met ↔ fulfilled check_65cd11a7a5ee_14 e :=
  met_iff check_65cd11a7a5ee_14 e
example : tests check_65cd11a7a5ee_14 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《上海市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc32fcdb3686
原文节选
第十五条（节选）　实行单元化应急管理区域的相关单位应当配合做好本区域的突发事件应对工作。
配合职责核对
-/
def check_65cd11a7a5ee_15 : Rule := ⟨"实行单元化应急管理区域的相关单位", .assistance, "配合", "做好本区域的突发事件应对工作"⟩
theorem rule_65cd11a7a5ee_15 (e : Evidence) :
    review check_65cd11a7a5ee_15 e = .met ↔ fulfilled check_65cd11a7a5ee_15 e :=
  met_iff check_65cd11a7a5ee_15 e
example : tests check_65cd11a7a5ee_15 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《上海市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc32fcdb3686
原文节选
第二十七条（节选）　广播、电视、报刊等新闻媒体和互联网新闻信息服务单位、电信运营企业、公共场所电子显示屏管理单位，应当配合做好预警信息的发布工作。
配合职责核对
-/
def check_65cd11a7a5ee_27 : Rule := ⟨"广播、电视、报刊等新闻媒体和互联网新闻信息服务单位、电信运营企业、公共场所电子显示屏管理单位，", .assistance, "配合", "做好预警信息的发布工作"⟩
theorem rule_65cd11a7a5ee_27 (e : Evidence) :
    review check_65cd11a7a5ee_27 e = .met ↔ fulfilled check_65cd11a7a5ee_27 e :=
  met_iff check_65cd11a7a5ee_27 e
example : tests check_65cd11a7a5ee_27 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《上海市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc32fcdb3686
原文节选
第四十一条（节选）　价格管理部门在突发事件发生后，应当加强价格监管，
加强工作力度核对
-/
def check_65cd11a7a5ee_41 : Rule := ⟨"价格管理部门在突发事件发生后，", .strengthen, "加强", "价格监管"⟩
theorem rule_65cd11a7a5ee_41 (e : Evidence) :
    review check_65cd11a7a5ee_41 e = .met ↔ fulfilled check_65cd11a7a5ee_41 e :=
  met_iff check_65cd11a7a5ee_41 e
example : tests check_65cd11a7a5ee_41 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《上海市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051f884766103
原文节选
第六条（节选）　工会、共产主义青年团、妇女联合会等团体应当协助做好促进家政服务业发展的相关工作。
协助职责核对
-/
def check_473182527b7b_6 : Rule := ⟨"工会、共产主义青年团、妇女联合会等团体", .assistance, "协助", "做好促进家政服务业发展的相关工作"⟩
theorem rule_473182527b7b_6 (e : Evidence) :
    review check_473182527b7b_6 e = .met ↔ fulfilled check_473182527b7b_6 e :=
  met_iff check_473182527b7b_6 e
example : tests check_473182527b7b_6 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《上海市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188b7ecc606067d
原文节选
第六十六条（节选）　市、区人民政府及相关部门应当加大对个体经营、非全日制以及新就业形态等灵活就业方式的支持力度，
加强工作力度核对
-/
def check_cec54cbf2876_66 : Rule := ⟨"市、区人民政府及相关部门", .strengthen, "加大", "对个体经营、非全日制以及新就业形态等灵活就业方式的支持力度"⟩
theorem rule_cec54cbf2876_66 (e : Evidence) :
    review check_cec54cbf2876_66 e = .met ↔ fulfilled check_cec54cbf2876_66 e :=
  met_iff check_cec54cbf2876_66 e
example : tests check_cec54cbf2876_66 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《上海市居民委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e72237ae379b
原文节选
第七条（节选）　国家机关、社会组织、企业事业单位应当支持所在地的居民委员会的工作，
支持职责核对
-/
def check_142b5a1330fc_7 : Rule := ⟨"国家机关、社会组织、企业事业单位", .assistance, "支持", "所在地的居民委员会的工作"⟩
theorem rule_142b5a1330fc_7 (e : Evidence) :
    review check_142b5a1330fc_7 e = .met ↔ fulfilled check_142b5a1330fc_7 e :=
  met_iff check_142b5a1330fc_7 e
example : tests check_142b5a1330fc_7 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《上海市居民委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e72237ae379b
原文节选
第二十九条（节选）　对街道办事处、乡镇人民政府、区人民政府职能部门派出机构及其相关工作人员工作情况的考核，应当听取居民委员会的意见。
听取职责核对
-/
def check_142b5a1330fc_29 : Rule := ⟨"对街道办事处、乡镇人民政府、区人民政府职能部门派出机构及其相关工作人员工作情况的考核，", .procedure, "听取", "居民委员会的意见"⟩
theorem rule_142b5a1330fc_29 (e : Evidence) :
    review check_142b5a1330fc_29 e = .met ↔ fulfilled check_142b5a1330fc_29 e :=
  met_iff check_142b5a1330fc_29 e
example : tests check_142b5a1330fc_29 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《上海市工会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184a8bd2b8d7a6f
原文节选
第十一条（节选）　企业、事业单位、社会组织在筹建的同时应当支持职工筹建工会。
支持职责核对
-/
def check_104aa92e6ec7_11 : Rule := ⟨"企业、事业单位、社会组织在筹建的同时", .assistance, "支持", "职工筹建工会"⟩
theorem rule_104aa92e6ec7_11 (e : Evidence) :
    review check_104aa92e6ec7_11 e = .met ↔ fulfilled check_104aa92e6ec7_11 e :=
  met_iff check_104aa92e6ec7_11 e
example : tests check_104aa92e6ec7_11 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《上海市工会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184a8bd2b8d7a6f
原文节选
第十八条（节选）　市、区人民政府制定国民经济和社会发展计划，市人民政府研究起草涉及职工切身利益的重大问题的法规、规章时，应当听取同级工会的意见。
听取职责核对
-/
def check_104aa92e6ec7_18 : Rule := ⟨"市、区人民政府制定国民经济和社会发展计划，市人民政府研究起草涉及职工切身利益的重大问题的法规、规章时，", .procedure, "听取", "同级工会的意见"⟩
theorem rule_104aa92e6ec7_18 (e : Evidence) :
    review check_104aa92e6ec7_18 e = .met ↔ fulfilled check_104aa92e6ec7_18 e :=
  met_iff check_104aa92e6ec7_18 e
example : tests check_104aa92e6ec7_18 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《上海市工会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184a8bd2b8d7a6f
原文节选
第二十条（节选）　企业、事业单位、社会组织研究经营管理和发展的重大问题应当听取工会的意见；
听取职责核对
-/
def check_104aa92e6ec7_20 : Rule := ⟨"企业、事业单位、社会组织研究经营管理和发展的重大问题", .procedure, "听取", "工会的意见"⟩
theorem rule_104aa92e6ec7_20 (e : Evidence) :
    review check_104aa92e6ec7_20 e = .met ↔ fulfilled check_104aa92e6ec7_20 e :=
  met_iff check_104aa92e6ec7_20 e
example : tests check_104aa92e6ec7_20 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《上海市工会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184a8bd2b8d7a6f
原文节选
第三十四条（节选）　工会应当支持用人单位的经营、管理者依法进行生产、经营活动和科学管理，
支持职责核对
-/
def check_104aa92e6ec7_34 : Rule := ⟨"工会", .assistance, "支持", "用人单位的经营、管理者依法进行生产、经营活动和科学管理"⟩
theorem rule_104aa92e6ec7_34 (e : Evidence) :
    review check_104aa92e6ec7_34 e = .met ↔ fulfilled check_104aa92e6ec7_34 e :=
  met_iff check_104aa92e6ec7_34 e
example : tests check_104aa92e6ec7_34 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《上海市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6964018692527b550143
原文节选
第五十六条（节选）　市、区绿化市容部门以及街道办事处、乡镇人民政府在制定规划、标准、技术规范、导则以及有关管理方案等工作中，应当听取相关单位、个人以及其他社会公众的意见。
听取职责核对
-/
def check_99d08ad3a950_56 : Rule := ⟨"市、区绿化市容部门以及街道办事处、乡镇人民政府在制定规划、标准、技术规范、导则以及有关管理方案等工作中，", .procedure, "听取", "相关单位、个人以及其他社会公众的意见"⟩
theorem rule_99d08ad3a950_56 (e : Evidence) :
    review check_99d08ad3a950_56 e = .met ↔ fulfilled check_99d08ad3a950_56 e :=
  met_iff check_99d08ad3a950_56 e
example : tests check_99d08ad3a950_56 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《上海市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6964018692527b550143
原文节选
第五十七条（节选）　绿化市容部门和教育、卫生健康、商务、交通、文化旅游等部门，以及机场、车站、码头、旅游景点、公园绿地等公共场所的经营、管理单位，应当加强市容环境卫生的宣传教育，
加强工作力度核对
-/
def check_99d08ad3a950_57 : Rule := ⟨"绿化市容部门和教育、卫生健康、商务、交通、文化旅游等部门，以及机场、车站、码头、旅游景点、公园绿地等公共场所的经营、管理单位，", .strengthen, "加强", "市容环境卫生的宣传教育"⟩
theorem rule_99d08ad3a950_57 (e : Evidence) :
    review check_99d08ad3a950_57 e = .met ↔ fulfilled check_99d08ad3a950_57 e :=
  met_iff check_99d08ad3a950_57 e
example : tests check_99d08ad3a950_57 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《上海市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051fc91cd6140
原文节选
第八条（节选）　本市有关部门组织编制国土空间规划，应当统筹考虑雨水和污水源头减排、污水收集处理和再生利用、污泥处理处置和污泥、雨水的资源化利用。
统筹职责核对
-/
def check_efc9d9465cf8_8 : Rule := ⟨"本市有关部门组织编制国土空间规划，", .coordination, "统筹", "考虑雨水和污水源头减排、污水收集处理和再生利用、污泥处理处置和污泥、雨水的资源化利用"⟩
theorem rule_efc9d9465cf8_8 (e : Evidence) :
    review check_efc9d9465cf8_8 e = .met ↔ fulfilled check_efc9d9465cf8_8 e :=
  met_iff check_efc9d9465cf8_8 e
example : tests check_efc9d9465cf8_8 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《上海市推进国际商事仲裁中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cebce82a75598
原文节选
第二十三条（节选）　仲裁机构和仲裁员应当加强对虚假仲裁的识别防范。
加强工作力度核对
-/
def check_901fbde0c448_23 : Rule := ⟨"仲裁机构和仲裁员", .strengthen, "加强", "对虚假仲裁的识别防范"⟩
theorem rule_901fbde0c448_23 (e : Evidence) :
    review check_901fbde0c448_23 e = .met ↔ fulfilled check_901fbde0c448_23 e :=
  met_iff check_901fbde0c448_23 e
example : tests check_901fbde0c448_23 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《上海市推进国际贸易中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72003c7d088a
原文节选
第二十九条（节选）　市经济信息化、发展改革、网信、商务等部门应当支持上海数据交易所国际板建设。
支持职责核对
-/
def check_3fad0a1087d9_29 : Rule := ⟨"市经济信息化、发展改革、网信、商务等部门", .assistance, "支持", "上海数据交易所国际板建设"⟩
theorem rule_3fad0a1087d9_29 (e : Evidence) :
    review check_3fad0a1087d9_29 e = .met ↔ fulfilled check_3fad0a1087d9_29 e :=
  met_iff check_3fad0a1087d9_29 e
example : tests check_3fad0a1087d9_29 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《上海市推进国际贸易中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72003c7d088a
原文节选
第三十六条（节选）　本市各类贸易促进机构应当组织企业参加境内外展会，
组织职责核对
-/
def check_3fad0a1087d9_36 : Rule := ⟨"本市各类贸易促进机构", .coordination, "组织", "企业参加境内外展会"⟩
theorem rule_3fad0a1087d9_36 (e : Evidence) :
    review check_3fad0a1087d9_36 e = .met ↔ fulfilled check_3fad0a1087d9_36 e :=
  met_iff check_3fad0a1087d9_36 e
example : tests check_3fad0a1087d9_36 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《上海市推进国际贸易中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72003c7d088a
原文节选
第四十九条（节选）　市、区商务部门应当引导符合条件的企业申请海关高级认证企业，
引导职责核对
-/
def check_3fad0a1087d9_49 : Rule := ⟨"市、区商务部门", .promotion, "引导", "符合条件的企业申请海关高级认证企业"⟩
theorem rule_3fad0a1087d9_49 (e : Evidence) :
    review check_3fad0a1087d9_49 e = .met ↔ fulfilled check_3fad0a1087d9_49 e :=
  met_iff check_3fad0a1087d9_49 e
example : tests check_3fad0a1087d9_49 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《上海市推进国际贸易中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72003c7d088a
原文节选
第五十一条（节选）　市商务部门应当会同市经济信息化、人力资源社会保障、财政等部门为受贸易环境变化影响的企业提供咨询、培训、技术指导等方面的援助，
会同职责核对
-/
def check_3fad0a1087d9_51 : Rule := ⟨"市商务部门", .coordination, "会同", "市经济信息化、人力资源社会保障、财政等部门为受贸易环境变化影响的企业提供咨询、培训、技术指导等方面的援助"⟩
theorem rule_3fad0a1087d9_51 (e : Evidence) :
    review check_3fad0a1087d9_51 e = .met ↔ fulfilled check_3fad0a1087d9_51 e :=
  met_iff check_3fad0a1087d9_51 e
example : tests check_3fad0a1087d9_51 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《上海市推进国际贸易中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72003c7d088a
原文节选
第五十六条（节选）　市商务部门应当会同市发展改革、交通、规划资源等部门和有关区人民政府根据贸易发展需要，
会同职责核对
-/
def check_3fad0a1087d9_56 : Rule := ⟨"市商务部门", .coordination, "会同", "市发展改革、交通、规划资源等部门和有关区人民政府根据贸易发展需要"⟩
theorem rule_3fad0a1087d9_56 (e : Evidence) :
    review check_3fad0a1087d9_56 e = .met ↔ fulfilled check_3fad0a1087d9_56 e :=
  met_iff check_3fad0a1087d9_56 e
example : tests check_3fad0a1087d9_56 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《上海市推进国际贸易中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72003c7d088a
原文节选
第五十八条（节选）　市教育、人力资源社会保障、商务等部门应当强化高水平贸易人才队伍培育，
加强工作力度核对
-/
def check_3fad0a1087d9_58 : Rule := ⟨"市教育、人力资源社会保障、商务等部门", .strengthen, "强化", "高水平贸易人才队伍培育"⟩
theorem rule_3fad0a1087d9_58 (e : Evidence) :
    review check_3fad0a1087d9_58 e = .met ↔ fulfilled check_3fad0a1087d9_58 e :=
  met_iff check_3fad0a1087d9_58 e
example : tests check_3fad0a1087d9_58 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《上海市推进国际金融中心建设条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927552348b44fd
原文节选
第三条（节选）　本市应当加强现代金融体系建设，
加强工作力度核对
-/
def check_7d11432b70f0_3 : Rule := ⟨"本市", .strengthen, "加强", "现代金融体系建设"⟩
theorem rule_7d11432b70f0_3 (e : Evidence) :
    review check_7d11432b70f0_3 e = .met ↔ fulfilled check_7d11432b70f0_3 e :=
  met_iff check_7d11432b70f0_3 e
example : tests check_7d11432b70f0_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《上海市推进国际金融中心建设条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927552348b44fd
原文节选
第四十八条（节选）　市地方金融、应急管理等部门应当会同中央金融管理部门在沪机构建立金融突发事件应急工作体系，
会同职责核对
-/
def check_7d11432b70f0_48 : Rule := ⟨"市地方金融、应急管理等部门", .coordination, "会同", "中央金融管理部门在沪机构建立金融突发事件应急工作体系"⟩
theorem rule_7d11432b70f0_48 (e : Evidence) :
    review check_7d11432b70f0_48 e = .met ↔ fulfilled check_7d11432b70f0_48 e :=
  met_iff check_7d11432b70f0_48 e
example : tests check_7d11432b70f0_48 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《上海市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e2e7c047dd7
原文节选
第四十五条（节选）　知识产权相关主管部门应当引导创新主体建立和完善知识产权内部管理和保护机制。
引导职责核对
-/
def check_4201e9beaee2_45 : Rule := ⟨"知识产权相关主管部门", .promotion, "引导", "创新主体建立和完善知识产权内部管理和保护机制"⟩
theorem rule_4201e9beaee2_45 (e : Evidence) :
    review check_4201e9beaee2_45 e = .met ↔ fulfilled check_4201e9beaee2_45 e :=
  met_iff check_4201e9beaee2_45 e
example : tests check_4201e9beaee2_45 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《上海市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e2e7c047dd7
原文节选
第四十六条（节选）　知识产权相关主管部门应当会同有关部门发布重点产业领域的知识产权发展态势报告，
会同职责核对
-/
def check_4201e9beaee2_46 : Rule := ⟨"知识产权相关主管部门", .coordination, "会同有关部门", "发布重点产业领域的知识产权发展态势报告"⟩
theorem rule_4201e9beaee2_46 (e : Evidence) :
    review check_4201e9beaee2_46 e = .met ↔ fulfilled check_4201e9beaee2_46 e :=
  met_iff check_4201e9beaee2_46 e
example : tests check_4201e9beaee2_46 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《上海市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f79964d067d
原文节选
第四十四条（节选）　市政府办公厅应当组织制定公共数据授权运营管理办法，
组织职责核对
-/
def check_73ae098bb7c2_44 : Rule := ⟨"市政府办公厅", .coordination, "组织", "制定公共数据授权运营管理办法"⟩
theorem rule_73ae098bb7c2_44 (e : Evidence) :
    review check_73ae098bb7c2_44 e = .met ↔ fulfilled check_73ae098bb7c2_44 e :=
  met_iff check_73ae098bb7c2_44 e
example : tests check_73ae098bb7c2_44 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《上海市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed267a2ce7
原文节选
第八条（节选）　文物、教育、新闻出版、文广影视等行政管理部门，学校、社区，以及广播电台、电视台、报刊、网站等媒体应当加强文物保护的宣传教育，
加强工作力度核对
-/
def check_016c7267f7f9_8 : Rule := ⟨"文物、教育、新闻出版、文广影视等行政管理部门，学校、社区，以及广播电台、电视台、报刊、网站等媒体", .strengthen, "加强", "文物保护的宣传教育"⟩
theorem rule_016c7267f7f9_8 (e : Evidence) :
    review check_016c7267f7f9_8 e = .met ↔ fulfilled check_016c7267f7f9_8 e :=
  met_iff check_016c7267f7f9_8 e
example : tests check_016c7267f7f9_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《上海市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e70dc14a3733
原文节选
第三十三条（节选）　编制旅游规划，应当听取公众的意见。
听取职责核对
-/
def check_e522a675232f_33 : Rule := ⟨"编制旅游规划，", .procedure, "听取", "公众的意见"⟩
theorem rule_e522a675232f_33 (e : Evidence) :
    review check_e522a675232f_33 e = .met ↔ fulfilled check_e522a675232f_33 e :=
  met_iff check_e522a675232f_33 e
example : tests check_e522a675232f_33 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《上海市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831f1c05d2633
原文节选
第八条（节选）　编制无障碍环境建设发展规划和相关领域专项规划，应当征求残疾人联合会、依法设立的老年人组织等社会各方的意见，
征求职责核对
-/
def check_8ffd735b1987_8 : Rule := ⟨"编制无障碍环境建设发展规划和相关领域专项规划，", .procedure, "征求", "残疾人联合会、依法设立的老年人组织等社会各方的意见"⟩
theorem rule_8ffd735b1987_8 (e : Evidence) :
    review check_8ffd735b1987_8 e = .met ↔ fulfilled check_8ffd735b1987_8 e :=
  met_iff check_8ffd735b1987_8 e
example : tests check_8ffd735b1987_8 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《上海市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831f1c05d2633
原文节选
第十二条（节选）　黄浦江和苏州河滨水公共空间、五个新城、临港新片区、虹桥国际中央商务区等重点区域应当加强系统规划，
加强工作力度核对
-/
def check_8ffd735b1987_12 : Rule := ⟨"黄浦江和苏州河滨水公共空间、五个新城、临港新片区、虹桥国际中央商务区等重点区域", .strengthen, "加强", "系统规划"⟩
theorem rule_8ffd735b1987_12 (e : Evidence) :
    review check_8ffd735b1987_12 e = .met ↔ fulfilled check_8ffd735b1987_12 e :=
  met_iff check_8ffd735b1987_12 e
example : tests check_8ffd735b1987_12 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《上海市服务办好中国国际进口博览会条例》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186979ed34d6c9f
原文节选
第二十八条（节选）　市高级法院、司法行政等部门，以及有关仲裁机构在进口博览会举办期间应当组织专业人员进驻，
组织职责核对
-/
def check_ef47906d77e0_28 : Rule := ⟨"市高级法院、司法行政等部门，以及有关仲裁机构在进口博览会举办期间", .coordination, "组织", "专业人员进驻"⟩
theorem rule_ef47906d77e0_28 (e : Evidence) :
    review check_ef47906d77e0_28 e = .met ↔ fulfilled check_ef47906d77e0_28 e :=
  met_iff check_ef47906d77e0_28 e
example : tests check_ef47906d77e0_28 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《上海市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518eb28e4d7d
原文节选
第四十八条（节选）　政府、社会、学校和家庭应当加强未成年人网络素养宣传教育，
加强工作力度核对
-/
def check_c997d5bb5253_48 : Rule := ⟨"政府、社会、学校和家庭", .strengthen, "加强", "未成年人网络素养宣传教育"⟩
theorem rule_c997d5bb5253_48 (e : Evidence) :
    review check_c997d5bb5253_48 e = .met ↔ fulfilled check_c997d5bb5253_48 e :=
  met_iff check_c997d5bb5253_48 e
example : tests check_c997d5bb5253_48 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《上海市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518eb28e4d7d
原文节选
第五十六条（节选）　教育部门、妇女联合会应当会同卫生健康、民政等部门和其他有关社会组织开展家庭教育指导，
会同职责核对
-/
def check_c997d5bb5253_56 : Rule := ⟨"教育部门、妇女联合会", .coordination, "会同", "卫生健康、民政等部门和其他有关社会组织开展家庭教育指导"⟩
theorem rule_c997d5bb5253_56 (e : Evidence) :
    review check_c997d5bb5253_56 e = .met ↔ fulfilled check_c997d5bb5253_56 e :=
  met_iff check_c997d5bb5253_56 e
example : tests check_c997d5bb5253_56 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《上海市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4a200f0c235d
原文节选
第二十二条（节选）　市、区档案主管部门应当会同相关主管部门、档案馆建立健全本行政区域内重要会议、重要工作、重大活动和重大突发事件应对的档案收集、整理、保护、利用工作机制，
会同职责核对
-/
def check_d5645e67f5b6_22 : Rule := ⟨"市、区档案主管部门", .coordination, "会同", "相关主管部门、档案馆建立健全本行政区域内重要会议、重要工作、重大活动和重大突发事件应对的档案收集、整理、保护、利用工作机制"⟩
theorem rule_d5645e67f5b6_22 (e : Evidence) :
    review check_d5645e67f5b6_22 e = .met ↔ fulfilled check_d5645e67f5b6_22 e :=
  met_iff check_d5645e67f5b6_22 e
example : tests check_d5645e67f5b6_22 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《上海市民用机场地区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b90411ae4
原文节选
第二十条（节选）　机场管理机构应当协助有关主管部门做好航空油料管线设施的保护工作。
协助职责核对
-/
def check_a263785f8cf4_20 : Rule := ⟨"机场管理机构", .assistance, "协助", "有关主管部门做好航空油料管线设施的保护工作"⟩
theorem rule_a263785f8cf4_20 (e : Evidence) :
    review check_a263785f8cf4_20 e = .met ↔ fulfilled check_a263785f8cf4_20 e :=
  met_iff check_a263785f8cf4_20 e
example : tests check_a263785f8cf4_20 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《上海市气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019318f20e052871
原文节选
第二十条（节选）　气象主管机构所属气象台站应当推动气象服务升级，
推动职责核对
-/
def check_3d1bc764b829_20 : Rule := ⟨"气象主管机构所属气象台站", .promotion, "推动", "气象服务升级"⟩
theorem rule_3d1bc764b829_20 (e : Evidence) :
    review check_3d1bc764b829_20 e = .met ↔ fulfilled check_3d1bc764b829_20 e :=
  met_iff check_3d1bc764b829_20 e
example : tests check_3d1bc764b829_20 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《上海市水资源管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d7873bc9c1580
原文节选
第十五条（节选）　本市应当加强水功能区限制纳污管理，
加强工作力度核对
-/
def check_fd9a52212196_15 : Rule := ⟨"本市", .strengthen, "加强", "水功能区限制纳污管理"⟩
theorem rule_fd9a52212196_15 (e : Evidence) :
    review check_fd9a52212196_15 e = .met ↔ fulfilled check_fd9a52212196_15 e :=
  met_iff check_fd9a52212196_15 e
example : tests check_fd9a52212196_15 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《上海市水路运输管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f780f83807
原文节选
第二十条（节选）　水路运输行政管理部门和市航务处、区、县航管署（所）应当加强对水路运输活动的监督、检查。
加强工作力度核对
-/
def check_8e8be50d9280_20 : Rule := ⟨"水路运输行政管理部门和市航务处、区、县航管署（所）", .strengthen, "加强", "对水路运输活动的监督、检查"⟩
theorem rule_8e8be50d9280_20 (e : Evidence) :
    review check_8e8be50d9280_20 e = .met ↔ fulfilled check_8e8be50d9280_20 e :=
  met_iff check_8e8be50d9280_20 e
example : tests check_8e8be50d9280_20 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《上海市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0e08477363c
原文节选
第四十三条（节选）　突发公共卫生事件发生时，市、区人民政府应当统筹协调医疗废物收运、贮存、处置，
统筹协调职责核对
-/
def check_5065a928fc91_43 : Rule := ⟨"突发公共卫生事件发生时，市、区人民政府", .coordination, "统筹协调", "医疗废物收运、贮存、处置"⟩
theorem rule_5065a928fc91_43 (e : Evidence) :
    review check_5065a928fc91_43 e = .met ↔ fulfilled check_5065a928fc91_43 e :=
  met_iff check_5065a928fc91_43 e
example : tests check_5065a928fc91_43 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《上海市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169b27b26176aeb
原文节选
第十一条（节选）　本市有关部门组织编制的城乡规划、土地利用规划，应当统筹考虑减少生活垃圾产生量、促进生活垃圾资源化利用和无害化处置。
统筹职责核对
-/
def check_247de5fb2342_11 : Rule := ⟨"本市有关部门组织编制的城乡规划、土地利用规划，", .coordination, "统筹", "考虑减少生活垃圾产生量、促进生活垃圾资源化利用和无害化处置"⟩
theorem rule_247de5fb2342_11 (e : Evidence) :
    review check_247de5fb2342_11 e = .met ↔ fulfilled check_247de5fb2342_11 e :=
  met_iff check_247de5fb2342_11 e
example : tests check_247de5fb2342_11 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《上海市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a2e2abe017a31a290d60543
原文节选
第十六条（节选）　对于外国投资者并购境内企业中涉及的知识产权对外转让，本市相关部门应当配合国家有关部门做好审查工作。
配合职责核对
-/
def check_e20ebd3c05f8_16 : Rule := ⟨"对于外国投资者并购境内企业中涉及的知识产权对外转让，本市相关部门", .assistance, "配合", "国家有关部门做好审查工作"⟩
theorem rule_e20ebd3c05f8_16 (e : Evidence) :
    review check_e20ebd3c05f8_16 e = .met ↔ fulfilled check_e20ebd3c05f8_16 e :=
  met_iff check_e20ebd3c05f8_16 e
example : tests check_e20ebd3c05f8_16 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《上海市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a2e2abe017a31a290d60543
原文节选
第三十五条（节选）　市知识产权部门应当会同有关部门定期编制本市知识产权保护白皮书和典型案例。
会同职责核对
-/
def check_e20ebd3c05f8_35 : Rule := ⟨"市知识产权部门", .coordination, "会同有关部门", "定期编制本市知识产权保护白皮书和典型案例"⟩
theorem rule_e20ebd3c05f8_35 (e : Evidence) :
    review check_e20ebd3c05f8_35 e = .met ↔ fulfilled check_e20ebd3c05f8_35 e :=
  met_iff check_e20ebd3c05f8_35 e
example : tests check_e20ebd3c05f8_35 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《上海市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbeb25742f3c
原文节选
第二十八条（节选）　乡镇、街道综治委及其相关成员单位应当组织居（村）民委员会、专业社会组织和志愿者队伍，
组织职责核对
-/
def check_b665fd80fd95_28 : Rule := ⟨"乡镇、街道综治委及其相关成员单位", .coordination, "组织", "居（村）民委员会、专业社会组织和志愿者队伍"⟩
theorem rule_b665fd80fd95_28 (e : Evidence) :
    review check_b665fd80fd95_28 e = .met ↔ fulfilled check_b665fd80fd95_28 e :=
  met_iff check_b665fd80fd95_28 e
example : tests check_b665fd80fd95_28 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《上海市红色资源传承弘扬和保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d45c38b8d6874
原文节选
第二十条（节选）　宣传、统战、档案等部门和党史研究、社科研究、党校、高校等机构，以及红色资源相关管理单位应当组织开展红色资源理论研究，
组织开展职责核对
-/
def check_37432314a98e_20 : Rule := ⟨"宣传、统战、档案等部门和党史研究、社科研究、党校、高校等机构，以及红色资源相关管理单位", .combined, "组织开展", "红色资源理论研究"⟩
theorem rule_37432314a98e_20 (e : Evidence) :
    review check_37432314a98e_20 e = .met ↔ fulfilled check_37432314a98e_20 e :=
  met_iff check_37432314a98e_20 e
example : tests check_37432314a98e_20 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《上海市统计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f72b1837a2
原文节选
第十五条（节选）　委托方应当督促受托方严格履行合同。
督促职责核对
-/
def check_09241ef1afe9_15 : Rule := ⟨"委托方", .procedure, "督促", "受托方严格履行合同"⟩
theorem rule_09241ef1afe9_15 (e : Evidence) :
    review check_09241ef1afe9_15 e = .met ↔ fulfilled check_09241ef1afe9_15 e :=
  met_iff check_09241ef1afe9_15 e
example : tests check_09241ef1afe9_15 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《上海市统计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f72b1837a2
原文节选
第三十四条（节选）　市和区人民政府有关部门应当协助同级人民政府统计机构加强对本部门和本业务领域统计调查对象的监督检查，
协助职责核对
-/
def check_09241ef1afe9_34 : Rule := ⟨"市和区人民政府有关部门", .assistance, "协助", "同级人民政府统计机构加强对本部门和本业务领域统计调查对象的监督检查"⟩
theorem rule_09241ef1afe9_34 (e : Evidence) :
    review check_09241ef1afe9_34 e = .met ↔ fulfilled check_09241ef1afe9_34 e :=
  met_iff check_09241ef1afe9_34 e
example : tests check_09241ef1afe9_34 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《上海市职工代表大会条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161ff7c13ad2fa4
原文节选
第八条（节选）　上级工会、行业协会和相关企业联合组织应当指导和帮助企事业单位建立健全职工代表大会制度。
指导帮助职责核对
-/
def check_2e3e8cbd58a1_8 : Rule := ⟨"上级工会、行业协会和相关企业联合组织", .combined, "指导和帮助", "企事业单位建立健全职工代表大会制度"⟩
theorem rule_2e3e8cbd58a1_8 (e : Evidence) :
    review check_2e3e8cbd58a1_8 e = .met ↔ fulfilled check_2e3e8cbd58a1_8 e :=
  met_iff check_2e3e8cbd58a1_8 e
example : tests check_2e3e8cbd58a1_8 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《上海市职工代表大会条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161ff7c13ad2fa4
原文节选
第三十条（节选）　职工代表团（组）应当组织职工代表讨论，
组织职责核对
-/
def check_2e3e8cbd58a1_30 : Rule := ⟨"职工代表团（组）", .coordination, "组织", "职工代表讨论"⟩
theorem rule_2e3e8cbd58a1_30 (e : Evidence) :
    review check_2e3e8cbd58a1_30 e = .met ↔ fulfilled check_2e3e8cbd58a1_30 e :=
  met_iff check_2e3e8cbd58a1_30 e
example : tests check_2e3e8cbd58a1_30 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《上海市航道条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eceeebc1e0cd5
原文节选
第三十二条（节选）　编制涉及与长江三角洲区域其他省连通的航道规划，市交通行政管理部门应当征求相关省人民政府交通行政管理部门的意见。
征求职责核对
-/
def check_3b2b686147cd_32 : Rule := ⟨"编制涉及与长江三角洲区域其他省连通的航道规划，市交通行政管理部门", .procedure, "征求", "相关省人民政府交通行政管理部门的意见"⟩
theorem rule_3b2b686147cd_32 (e : Evidence) :
    review check_3b2b686147cd_32 e = .met ↔ fulfilled check_3b2b686147cd_32 e :=
  met_iff check_3b2b686147cd_32 e
example : tests check_3b2b686147cd_32 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《上海市遗体捐献条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a3808c7b707e3
原文节选
第七条（节选）　广播、电视、报刊等新闻单位应当配合开展遗体捐献工作的公益性宣传。
配合职责核对
-/
def check_ab8a3b0368e8_7 : Rule := ⟨"广播、电视、报刊等新闻单位", .assistance, "配合", "开展遗体捐献工作的公益性宣传"⟩
theorem rule_ab8a3b0368e8_7 (e : Evidence) :
    review check_ab8a3b0368e8_7 e = .met ↔ fulfilled check_ab8a3b0368e8_7 e :=
  met_iff check_ab8a3b0368e8_7 e
example : tests check_ab8a3b0368e8_7 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《上海市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e29bcda96638b
原文节选
第三十三条（节选）　市、区人大常委会和乡、镇人大主席团应当加强对预算执行的监督，
加强工作力度核对
-/
def check_9b22b1f1488f_33 : Rule := ⟨"市、区人大常委会和乡、镇人大主席团", .strengthen, "加强", "对预算执行的监督"⟩
theorem rule_9b22b1f1488f_33 (e : Evidence) :
    review check_9b22b1f1488f_33 e = .met ↔ fulfilled check_9b22b1f1488f_33 e :=
  met_iff check_9b22b1f1488f_33 e
example : tests check_9b22b1f1488f_33 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《上海市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e29bcda96638b
原文节选
第五十六条（节选）　市、区人大常委会应当听取和审议本级政府提出的上一年预算执行和其他财政收支的审计工作报告。
听取审议职责核对
-/
def check_9b22b1f1488f_56 : Rule := ⟨"市、区人大常委会", .combined, "听取和审议", "本级政府提出的上一年预算执行和其他财政收支的审计工作报告"⟩
theorem rule_9b22b1f1488f_56 (e : Evidence) :
    review check_9b22b1f1488f_56 e = .met ↔ fulfilled check_9b22b1f1488f_56 e :=
  met_iff check_9b22b1f1488f_56 e
example : tests check_9b22b1f1488f_56 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《上海市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140184079108763296
原文节选
第三十二条（节选）　学校对实施不良行为的未成年学生，应当加强管理教育，
加强工作力度核对
-/
def check_861079669184_32 : Rule := ⟨"学校对实施不良行为的未成年学生，", .strengthen, "加强", "管理教育"⟩
theorem rule_861079669184_32 (e : Evidence) :
    review check_861079669184_32 e = .met ↔ fulfilled check_861079669184_32 e :=
  met_iff check_861079669184_32 e
example : tests check_861079669184_32 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《上海市黄浦江苏州河滨水公共空间条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f6f8c5703a5
原文节选
第三十五条（节选）　本市有关部门、沿岸区人民政府以及镇人民政府、街道办事处应当加强对设施维护管理单位维护养护工作的监督管理。
加强工作力度核对
-/
def check_4eb9d9312d05_35 : Rule := ⟨"本市有关部门、沿岸区人民政府以及镇人民政府、街道办事处", .strengthen, "加强", "对设施维护管理单位维护养护工作的监督管理"⟩
theorem rule_4eb9d9312d05_35 (e : Evidence) :
    review check_4eb9d9312d05_35 e = .met ↔ fulfilled check_4eb9d9312d05_35 e :=
  met_iff check_4eb9d9312d05_35 e
example : tests check_4eb9d9312d05_35 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《中国（上海）自由贸易试验区临港新片区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea8e7a7e1b7b
原文节选
第七条（节选）　本市应当配合国家有关部门制定放宽市场准入特别清单（特别措施），
配合职责核对
-/
def check_cfdad18b2283_7 : Rule := ⟨"本市", .assistance, "配合", "国家有关部门制定放宽市场准入特别清单（特别措施）"⟩
theorem rule_cfdad18b2283_7 (e : Evidence) :
    review check_cfdad18b2283_7 e = .met ↔ fulfilled check_cfdad18b2283_7 e :=
  met_iff check_cfdad18b2283_7 e
example : tests check_cfdad18b2283_7 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《中国（上海）自由贸易试验区临港新片区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea8e7a7e1b7b
原文节选
第四十八条（节选）　管委会应当会同相关部门和单位建立企业合规监督评估机制，
会同职责核对
-/
def check_cfdad18b2283_48 : Rule := ⟨"管委会", .coordination, "会同", "相关部门和单位建立企业合规监督评估机制"⟩
theorem rule_cfdad18b2283_48 (e : Evidence) :
    review check_cfdad18b2283_48 e = .met ↔ fulfilled check_cfdad18b2283_48 e :=
  met_iff check_cfdad18b2283_48 e
example : tests check_cfdad18b2283_48 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《中国（上海）自由贸易试验区临港新片区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea8e7a7e1b7b
原文节选
第五十条（节选）　临港新片区应当强化竞争政策基础地位，
加强工作力度核对
-/
def check_cfdad18b2283_50 : Rule := ⟨"临港新片区", .strengthen, "强化", "竞争政策基础地位"⟩
theorem rule_cfdad18b2283_50 (e : Evidence) :
    review check_cfdad18b2283_50 e = .met ↔ fulfilled check_cfdad18b2283_50 e :=
  met_iff check_cfdad18b2283_50 e
example : tests check_cfdad18b2283_50 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《中国（上海）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac96123b02cad
原文节选
第四十六条（节选）　自贸试验区应当推进产城融合发展，
推进职责核对
-/
def check_61edc11408c6_46 : Rule := ⟨"自贸试验区", .promotion, "推进", "产城融合发展"⟩
theorem rule_61edc11408c6_46 (e : Evidence) :
    review check_61edc11408c6_46 e = .met ↔ fulfilled check_61edc11408c6_46 e :=
  met_iff check_61edc11408c6_46 e
example : tests check_61edc11408c6_46 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
