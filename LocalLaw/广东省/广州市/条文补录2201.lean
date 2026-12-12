import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《广州国际商事仲裁中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd8313ad26930
原文节选
第七条（节选）　本市仲裁机构由市人民政府组织有关部门和商会统一组建，
组织实施主体
-/
def check_30f6a0731878_7 : Rule := ⟨"本市仲裁机构", "市人民政府", .organize, "组织有关部门和商会统一组建", false, false⟩
theorem rule_30f6a0731878_7 (e : Evidence) :
    review check_30f6a0731878_7 e = .missing ↔ gap check_30f6a0731878_7 e :=
  gap_iff check_30f6a0731878_7 e
example : tests check_30f6a0731878_7 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广州市人才市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7a548169c
原文节选
第六条（节选）　举办人才交流会的具体办法，由市人民政府另行制定。
制定编制主体
-/
def check_ae28ce52073e_6 : Rule := ⟨"举办人才交流会的具体办法，", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_ae28ce52073e_6 (e : Evidence) :
    review check_ae28ce52073e_6 e = .missing ↔ gap check_ae28ce52073e_6 e :=
  gap_iff check_ae28ce52073e_6 e
example : tests check_ae28ce52073e_6 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《广州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436ccb0f5fef
原文节选
第三十五条（节选）　具体办法由市政务服务管理部门制定并向社会公布。
制定编制主体
-/
def check_0b518ae15e59_35 : Rule := ⟨"具体办法", "市政务服务管理部门", .prepare, "制定并向社会公布", false, false⟩
theorem rule_0b518ae15e59_35 (e : Evidence) :
    review check_0b518ae15e59_35 e = .missing ↔ gap check_0b518ae15e59_35 e :=
  gap_iff check_0b518ae15e59_35 e
example : tests check_0b518ae15e59_35 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广州市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016be00b4e9930f7
原文节选
第十二条（节选）　公共供水设施配建的公共消火栓由供水单位负责建设、维护和管理，
办理管理主体
-/
def check_4e2181b9fd90_12 : Rule := ⟨"公共供水设施配建的公共消火栓", "供水单位", .administer, "负责建设、维护和管理", false, false⟩
theorem rule_4e2181b9fd90_12 (e : Evidence) :
    review check_4e2181b9fd90_12 e = .missing ↔ gap check_4e2181b9fd90_12 e :=
  gap_iff check_4e2181b9fd90_12 e
example : tests check_4e2181b9fd90_12 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广州市信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851fdde11b4
原文节选
第六条（节选）　考核的具体办法由市人民政府制定。
制定编制主体
-/
def check_ee33a9bef93f_6 : Rule := ⟨"考核的具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_ee33a9bef93f_6 (e : Evidence) :
    review check_ee33a9bef93f_6 e = .missing ↔ gap check_ee33a9bef93f_6 e :=
  gap_iff check_ee33a9bef93f_6 e
example : tests check_ee33a9bef93f_6 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b972234a7b77
原文节选
第二十六条（节选）　具体办法由市人民政府制定。
制定编制主体
-/
def check_f8e710213dd4_26 : Rule := ⟨"具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_f8e710213dd4_26 (e : Evidence) :
    review check_f8e710213dd4_26 e = .missing ↔ gap check_f8e710213dd4_26 e :=
  gap_iff check_f8e710213dd4_26 e
example : tests check_f8e710213dd4_26 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36ee7e8803fd
原文节选
第十五条（节选）　农村敬老院及利用学校、厂房、商业场所等举办的符合消防安全要求的养老机构，因未办理不动产登记、土地规划等手续问题未能通过消防审验的，由市、区人民政府组织有关部门集中研究处置。
组织实施主体
-/
def check_9082bdd79955_15 : Rule := ⟨"农村敬老院及利用学校、厂房、商业场所等举办的符合消防安全要求的养老机构，因未办理不动产登记、土地规划等手续问题未能通过消防审验的，", "市、区人民政府", .organize, "组织有关部门集中研究处置", false, false⟩
theorem rule_9082bdd79955_15 (e : Evidence) :
    review check_9082bdd79955_15 e = .missing ↔ gap check_9082bdd79955_15 e :=
  gap_iff check_9082bdd79955_15 e
example : tests check_9082bdd79955_15 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广州市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75f609d67a5e
原文节选
第十五条（节选）　控制性详细规划中实行弹性管控的目录和要求，由市人民政府另行制定并向社会公布。
制定编制主体
-/
def check_394abda6a156_15 : Rule := ⟨"控制性详细规划中实行弹性管控的目录和要求，", "市人民政府", .prepare, "制定并向社会公布", false, true⟩
theorem rule_394abda6a156_15 (e : Evidence) :
    review check_394abda6a156_15 e = .missing ↔ gap check_394abda6a156_15 e :=
  gap_iff check_394abda6a156_15 e
example : tests check_394abda6a156_15 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《广州市地方性法规制定办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cc90a5d2664
原文节选
第五十四条（节选）　地方性法规解释草案由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_c864b564e634_54 : Rule := ⟨"地方性法规解释草案", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_c864b564e634_54 (e : Evidence) :
    review check_c864b564e634_54 e = .missing ↔ gap check_c864b564e634_54 e :=
  gap_iff check_c864b564e634_54 e
example : tests check_c864b564e634_54 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广州市城中村改造条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4ce617317377
原文节选
第十九条（节选）　纳入城中村改造年度计划的项目，由区人民政府组织编制城中村改造方案并报市人民政府审定。
组织实施主体
-/
def check_b0f3d1000090_19 : Rule := ⟨"纳入城中村改造年度计划的项目，", "区人民政府", .organize, "组织编制城中村改造方案并报市人民政府审定", false, false⟩
theorem rule_b0f3d1000090_19 (e : Evidence) :
    review check_b0f3d1000090_19 e = .missing ↔ gap check_b0f3d1000090_19 e :=
  gap_iff check_b0f3d1000090_19 e
example : tests check_b0f3d1000090_19 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广州市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a54a0093a
原文节选
第五条（节选）　城市管理综合执法机关行使行政处罚权的具体范围，由市人民政府向社会公布。
公告发布主体
-/
def check_cc21165aaf13_5 : Rule := ⟨"城市管理综合执法机关行使行政处罚权的具体范围，", "市人民政府", .publish, "向社会公布", false, false⟩
theorem rule_cc21165aaf13_5 (e : Evidence) :
    review check_cc21165aaf13_5 e = .missing ↔ gap check_cc21165aaf13_5 e :=
  gap_iff check_cc21165aaf13_5 e
example : tests check_cc21165aaf13_5 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广州市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a54a0093a
原文节选
第七条（节选）　城市管理综合执法机关与相关行政机关对职责范围发生争议的，由市、区人民政府处理。
办理管理主体
-/
def check_cc21165aaf13_7 : Rule := ⟨"城市管理综合执法机关与相关行政机关对职责范围发生争议的，", "市、区人民政府", .administer, "处理", false, false⟩
theorem rule_cc21165aaf13_7 (e : Evidence) :
    review check_cc21165aaf13_7 e = .missing ↔ gap check_cc21165aaf13_7 e :=
  gap_iff check_cc21165aaf13_7 e
example : tests check_cc21165aaf13_7 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6dcb13637e8
原文节选
第四条（节选）　城市轨道交通经营单位由市人民政府依法确定。
决定审批主体
-/
def check_bd6d64d17615_4 : Rule := ⟨"城市轨道交通经营单位", "市人民政府", .decide, "确定", true, false⟩
theorem rule_bd6d64d17615_4 (e : Evidence) :
    review check_bd6d64d17615_4 e = .missing ↔ gap check_bd6d64d17615_4 e :=
  gap_iff check_bd6d64d17615_4 e
example : tests check_bd6d64d17615_4 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《广州市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b96b0ad076e6
原文节选
第十条（节选）　因见义勇为而牺牲的人员，符合革命烈士条件的，按有关规定由发生地的人民政府逐级报省人民政府批准。
决定审批主体
-/
def check_c3c0c3cf606d_10 : Rule := ⟨"因见义勇为而牺牲的人员，符合革命烈士条件的，按有关规定", "发生地的人民政府逐级报省人民政府", .decide, "批准", false, false⟩
theorem rule_c3c0c3cf606d_10 (e : Evidence) :
    review check_c3c0c3cf606d_10 e = .missing ↔ gap check_c3c0c3cf606d_10 e :=
  gap_iff check_c3c0c3cf606d_10 e
example : tests check_c3c0c3cf606d_10 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b95831094d96
原文节选
第三十八条（节选）　建筑施工现场安全生产由建筑施工企业负责。
办理管理主体
-/
def check_bf01e52da037_38 : Rule := ⟨"建筑施工现场安全生产", "建筑施工企业", .administer, "负责", false, false⟩
theorem rule_bf01e52da037_38 (e : Evidence) :
    review check_bf01e52da037_38 e = .missing ↔ gap check_bf01e52da037_38 e :=
  gap_iff check_bf01e52da037_38 e
example : tests check_bf01e52da037_38 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广州市市容环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173eb33f53939b1
原文节选
第十八条（节选）　没有特定经营管理单位的道路、桥梁、地下通道、公共广场、公共水域等城市公共区域以及公共厕所、垃圾转运站及其他环境卫生公共设施的市容环境卫生，由城市管理行政主管部门负责。
办理管理主体
-/
def check_96bfb17d468d_18 : Rule := ⟨"没有特定经营管理单位的道路、桥梁、地下通道、公共广场、公共水域等城市公共区域以及公共厕所、垃圾转运站及其他环境卫生公共设施的市容环境卫生，", "城市管理行政主管部门", .administer, "负责", false, false⟩
theorem rule_96bfb17d468d_18 (e : Evidence) :
    review check_96bfb17d468d_18 e = .missing ↔ gap check_96bfb17d468d_18 e :=
  gap_iff check_96bfb17d468d_18 e
example : tests check_96bfb17d468d_18 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广州市市容环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173eb33f53939b1
原文节选
第六十三条（节选）　参照适用的，由区人民政府负责组织实施。
办理管理主体
-/
def check_96bfb17d468d_63 : Rule := ⟨"参照适用的，", "区人民政府", .administer, "负责组织实施", false, false⟩
theorem rule_96bfb17d468d_63 (e : Evidence) :
    review check_96bfb17d468d_63 e = .missing ↔ gap check_96bfb17d468d_63 e :=
  gap_iff check_96bfb17d468d_63 e
example : tests check_96bfb17d468d_63 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广州市建筑废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908422a5a26b1
原文节选
第二十七条（节选）　非许可类装饰装修废弃物排放规范和管理责任人职责的具体管理办法由市城市管理综合执法部门依法另行制定并向社会公布。
制定编制主体
-/
def check_a50098e4f01b_27 : Rule := ⟨"非许可类装饰装修废弃物排放规范和管理责任人职责的具体管理办法", "市城市管理综合执法部门", .prepare, "制定并向社会公布", true, true⟩
theorem rule_a50098e4f01b_27 (e : Evidence) :
    review check_a50098e4f01b_27 e = .missing ↔ gap check_a50098e4f01b_27 e :=
  gap_iff check_a50098e4f01b_27 e
example : tests check_a50098e4f01b_27 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .outside, .pending, .pending] := by rfl

/- 《广州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a765699f6188b
原文节选
第三十一条（节选）　未及时拆除、迁移的，由相关行政主管部门责令限期改正。
责令改正主体
-/
def check_f9097eda5949_31 : Rule := ⟨"未及时拆除、迁移的，", "相关行政主管部门", .orderCorrection, "责令限期改正", false, false⟩
theorem rule_f9097eda5949_31 (e : Evidence) :
    review check_f9097eda5949_31 e = .missing ↔ gap check_f9097eda5949_31 e :=
  gap_iff check_f9097eda5949_31 e
example : tests check_f9097eda5949_31 =
    [.missing, .missing, .missing, .missing, .missing, .met, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广州市排水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cfea0c81f435f
原文节选
第三十八条（节选）　排水与污水处理设施验收合格移交前，由建设单位负责维护管理。
办理管理主体
-/
def check_a15888d3b283_38 : Rule := ⟨"排水与污水处理设施验收合格移交前，", "建设单位", .administer, "负责维护管理", false, false⟩
theorem rule_a15888d3b283_38 (e : Evidence) :
    review check_a15888d3b283_38 e = .missing ↔ gap check_a15888d3b283_38 e :=
  gap_iff check_a15888d3b283_38 e
example : tests check_a15888d3b283_38 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广州市文物保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b97c79df4eaf
原文节选
第二十四条（节选）　具体补助办法由市人民政府制定并公布实施。
制定编制主体
-/
def check_e055e87aa3da_24 : Rule := ⟨"具体补助办法", "市人民政府", .prepare, "制定并公布实施", false, false⟩
theorem rule_e055e87aa3da_24 (e : Evidence) :
    review check_e055e87aa3da_24 e = .missing ↔ gap check_e055e87aa3da_24 e :=
  gap_iff check_e055e87aa3da_24 e
example : tests check_e055e87aa3da_24 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广州市文物保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b97c79df4eaf
原文节选
第三十六条（节选）　修复、迁移以及拆除不可移动文物所需费用由建设单位负责。
办理管理主体
-/
def check_e055e87aa3da_36 : Rule := ⟨"修复、迁移以及拆除不可移动文物所需费用", "建设单位", .administer, "负责", false, false⟩
theorem rule_e055e87aa3da_36 (e : Evidence) :
    review check_e055e87aa3da_36 e = .missing ↔ gap check_e055e87aa3da_36 e :=
  gap_iff check_e055e87aa3da_36 e
example : tests check_e055e87aa3da_36 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec1341b44b6
原文节选
第九条（节选）　旅游交通标识及主要旅游区（点）交通导向指示牌，由旅游行政主管部门编制设置方案，
制定编制主体
-/
def check_f7b9a5611aae_9 : Rule := ⟨"旅游交通标识及主要旅游区（点）交通导向指示牌，", "旅游行政主管部门", .prepare, "编制设置方案", false, false⟩
theorem rule_f7b9a5611aae_9 (e : Evidence) :
    review check_f7b9a5611aae_9 e = .missing ↔ gap check_f7b9a5611aae_9 e :=
  gap_iff check_f7b9a5611aae_9 e
example : tests check_f7b9a5611aae_9 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广州市森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b975745b7b9e
原文节选
第八条（节选）　设立森林公园，由兴建单位向拟建森林公园所在地的区林业行政主管部门提出申请。
制定编制主体
-/
def check_0b64f3448075_8 : Rule := ⟨"设立森林公园，", "兴建单位向拟建森林公园所在地的区林业行政主管部门", .prepare, "提出申请", false, false⟩
theorem rule_0b64f3448075_8 (e : Evidence) :
    review check_0b64f3448075_8 e = .missing ↔ gap check_0b64f3448075_8 e :=
  gap_iff check_0b64f3448075_8 e
example : tests check_0b64f3448075_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广州市森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b975745b7b9e
原文节选
第十八条（节选）　森林公园的门票和园内交通运输服务价格等由价格行政主管部门制定，
制定编制主体
-/
def check_0b64f3448075_18 : Rule := ⟨"森林公园的门票和园内交通运输服务价格等", "价格行政主管部门", .prepare, "制定", false, false⟩
theorem rule_0b64f3448075_18 (e : Evidence) :
    review check_0b64f3448075_18 e = .missing ↔ gap check_0b64f3448075_18 e :=
  gap_iff check_0b64f3448075_18 e
example : tests check_0b64f3448075_18 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广州市残疾人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b95c8a377acf
原文节选
第六十一条（节选）　具体办法由市人民政府另行制定。
制定编制主体
-/
def check_44d37c6babfb_61 : Rule := ⟨"具体办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_44d37c6babfb_61 (e : Evidence) :
    review check_44d37c6babfb_61 e = .missing ↔ gap check_44d37c6babfb_61 e :=
  gap_iff check_44d37c6babfb_61 e
example : tests check_44d37c6babfb_61 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《广州市殡葬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfeefa07e4833
原文节选
第十九条（节选）　公墓墓区具体建设标准，由市民政部门制定。
制定编制主体
-/
def check_32b2fa54186e_19 : Rule := ⟨"公墓墓区具体建设标准，", "市民政部门", .prepare, "制定", false, false⟩
theorem rule_32b2fa54186e_19 (e : Evidence) :
    review check_32b2fa54186e_19 e = .missing ↔ gap check_32b2fa54186e_19 e :=
  gap_iff check_32b2fa54186e_19 e
example : tests check_32b2fa54186e_19 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广州市水务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc56369590a
原文节选
第十七条（节选）　河道、河涌的名录和管理主体由市水务行政主管部门向社会公布。
公告发布主体
-/
def check_ec3525720597_17 : Rule := ⟨"河道、河涌的名录和管理主体", "市水务行政主管部门", .publish, "向社会公布", false, false⟩
theorem rule_ec3525720597_17 (e : Evidence) :
    review check_ec3525720597_17 e = .missing ↔ gap check_ec3525720597_17 e :=
  gap_iff check_ec3525720597_17 e
example : tests check_ec3525720597_17 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广州市湿地保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b978ff867bba
原文节选
第十条（节选）　位于本市行政区域内的湿地名录由市林业行政主管部门向社会公布。
公告发布主体
-/
def check_67d15eb20b3b_10 : Rule := ⟨"位于本市行政区域内的湿地名录", "市林业行政主管部门", .publish, "向社会公布", false, false⟩
theorem rule_67d15eb20b3b_10 (e : Evidence) :
    review check_67d15eb20b3b_10 e = .missing ↔ gap check_67d15eb20b3b_10 e :=
  gap_iff check_67d15eb20b3b_10 e
example : tests check_67d15eb20b3b_10 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广州市生态公益林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b97839757bae
原文节选
第二十六条（节选）　具体办法由市人民政府制定。
制定编制主体
-/
def check_94541b94951b_26 : Rule := ⟨"具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_94541b94951b_26 (e : Evidence) :
    review check_94541b94951b_26 e = .missing ↔ gap check_94541b94951b_26 e :=
  gap_iff check_94541b94951b_26 e
example : tests check_94541b94951b_26 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广州市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181809e313801809e6724b700bd
原文节选
第五十二条（节选）　本市依法建立环境信用分级分类动态评价及联合激励惩戒机制，具体实施办法由市人民政府另行制定。
制定编制主体
-/
def check_369481497de3_52 : Rule := ⟨"本市依法建立环境信用分级分类动态评价及联合激励惩戒机制，具体实施办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_369481497de3_52 (e : Evidence) :
    review check_369481497de3_52 e = .missing ↔ gap check_369481497de3_52 e :=
  gap_iff check_369481497de3_52 e
example : tests check_369481497de3_52 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《广州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b976cfa47bab
原文节选
第四十七条（节选）　具体办法由市人民政府另行制定。
制定编制主体
-/
def check_b0306e9adc9d_47 : Rule := ⟨"具体办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_b0306e9adc9d_47 (e : Evidence) :
    review check_b0306e9adc9d_47 e = .missing ↔ gap check_b0306e9adc9d_47 e :=
  gap_iff check_b0306e9adc9d_47 e
example : tests check_b0306e9adc9d_47 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《广州市白云山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b95b2c4a7ab7
原文节选
第二十三条（节选）　具体办法由市人民政府另行制定。
制定编制主体
-/
def check_3eb914793bf4_23 : Rule := ⟨"具体办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_3eb914793bf4_23 (e : Evidence) :
    review check_3eb914793bf4_23 e = .missing ↔ gap check_3eb914793bf4_23 e :=
  gap_iff check_3eb914793bf4_23 e
example : tests check_3eb914793bf4_23 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《广州市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965c7e9e0e7734
原文节选
第二十五条（节选）　两个以上行政机关都有管理权限的，由最先收到行政调解申请的行政机关受理。
办理管理主体
-/
def check_ebb6bed89426_25 : Rule := ⟨"两个以上行政机关都有管理权限的，", "最先收到行政调解申请的行政机关", .administer, "受理", false, false⟩
theorem rule_ebb6bed89426_25 (e : Evidence) :
    review check_ebb6bed89426_25 e = .missing ↔ gap check_ebb6bed89426_25 e :=
  gap_iff check_ebb6bed89426_25 e
example : tests check_ebb6bed89426_25 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广州市禁止滥食野生动物条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eb06c70d392f
原文节选
第十六条（节选）　补偿办法由市人民政府另行制定。
制定编制主体
-/
def check_3a5b581ffc8d_16 : Rule := ⟨"补偿办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_3a5b581ffc8d_16 (e : Evidence) :
    review check_3a5b581ffc8d_16 e = .missing ↔ gap check_3a5b581ffc8d_16 e :=
  gap_iff check_3a5b581ffc8d_16 e
example : tests check_3a5b581ffc8d_16 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《广州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b87d8c5cf72c0
原文节选
第二十四条（节选）　市科普基地认定办法和扶持政策由市人民政府另行制定。
制定编制主体
-/
def check_4b067e99f7ea_24 : Rule := ⟨"市科普基地认定办法和扶持政策", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_4b067e99f7ea_24 (e : Evidence) :
    review check_4b067e99f7ea_24 e = .missing ↔ gap check_4b067e99f7ea_24 e :=
  gap_iff check_4b067e99f7ea_24 e
example : tests check_4b067e99f7ea_24 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《广州市销售燃放烟花爆竹管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c6e521baf
原文节选
第十八条（节选）　本规定的实施细则，由市人民政府制定。
制定编制主体
-/
def check_3476dca8e565_18 : Rule := ⟨"本规定的实施细则，", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_3476dca8e565_18 (e : Evidence) :
    review check_3476dca8e565_18 e = .missing ↔ gap check_3476dca8e565_18 e :=
  gap_iff check_3476dca8e565_18 e
example : tests check_3476dca8e565_18 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广州市非机动车和摩托车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b6daa6966a2
原文节选
第十三条（节选）　具体管理办法由市人民政府另行制定。
制定编制主体
-/
def check_670724c0a563_13 : Rule := ⟨"具体管理办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_670724c0a563_13 (e : Evidence) :
    review check_670724c0a563_13 e = .missing ↔ gap check_670724c0a563_13 e :=
  gap_iff check_670724c0a563_13 e
example : tests check_670724c0a563_13 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《广州市非机动车和摩托车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b6daa6966a2
原文节选
第二十二条（节选）　具体办法由市人民政府另行制定。
制定编制主体
-/
def check_670724c0a563_22 : Rule := ⟨"具体办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_670724c0a563_22 (e : Evidence) :
    review check_670724c0a563_22 e = .missing ↔ gap check_670724c0a563_22 e :=
  gap_iff check_670724c0a563_22 e
example : tests check_670724c0a563_22 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
