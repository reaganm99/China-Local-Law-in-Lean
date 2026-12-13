import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《北京市危险废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e55ed1d51955
原文节选
第二十七条（节选）　卫生健康、生态环境、城市管理、交通等主管部门应当协同配合，依法履行应急处置职责。
同一主体整组行为的履行义务
-/
def check_e7a45bffd17e_27 : Rule :=
  ⟨"本条适用范围与共同条件", "卫生健康、生态环境、城市管理、交通等主管部门", "", "协同配合，依法履行应急处置职责", .duty⟩
theorem rule_e7a45bffd17e_27 (e : Evidence) :
    review check_e7a45bffd17e_27 e = outcome check_e7a45bffd17e_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_e7a45bffd17e_27.context = .yes ∧ e.party check_e7a45bffd17e_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e7a45bffd17e_27.action = .yes ∧ qualification check_e7a45bffd17e_27 e = .yes :=
  review_iff check_e7a45bffd17e_27 e
example : tests check_e7a45bffd17e_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市大型群众性活动安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ccd862b2e
原文节选
第六条（节选）　市和区、县人民政府及其有关部门应当采取多种形式，加强与大型活动安全有关的法律、法规和安全知识的宣传，增强有关单位、个人及社会公众的安全意识和安全防范能力。
同一主体整组行为的履行义务
-/
def check_6975d7e377d9_6 : Rule :=
  ⟨"本条适用范围与共同条件", "市和区、县人民政府及其有关部门", "", "采取多种形式，加强与大型活动安全有关的法律、法规和安全知识的宣传，增强有关单位、个人及社会公众的安全意识和安全防范能力", .duty⟩
theorem rule_6975d7e377d9_6 (e : Evidence) :
    review check_6975d7e377d9_6 e = outcome check_6975d7e377d9_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_6975d7e377d9_6.context = .yes ∧ e.party check_6975d7e377d9_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6975d7e377d9_6.action = .yes ∧ qualification check_6975d7e377d9_6 e = .yes :=
  review_iff check_6975d7e377d9_6 e
example : tests check_6975d7e377d9_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019125b7fad62cc2
原文节选
第五十四条（节选）　危险物品的生产、经营、储存单位以及矿山、金属冶炼、城市轨道交通运营、建筑施工单位应当建立应急救援队伍；
同一主体整组行为的履行义务
-/
def check_714a6aeecc12_54 : Rule :=
  ⟨"本条适用范围与共同条件", "危险物品的生产、经营、储存单位以及矿山、金属冶炼、城市轨道交通运营、建筑施工单位", "", "建立应急救援队伍", .duty⟩
theorem rule_714a6aeecc12_54 (e : Evidence) :
    review check_714a6aeecc12_54 e = outcome check_714a6aeecc12_54.mode true ↔ e.sameEvent = true ∧
    e.applies check_714a6aeecc12_54.context = .yes ∧ e.party check_714a6aeecc12_54.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_714a6aeecc12_54.action = .yes ∧ qualification check_714a6aeecc12_54 e = .yes :=
  review_iff check_714a6aeecc12_54 e
example : tests check_714a6aeecc12_54 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文节选
第十三条（节选）　公安机关交通管理部门应当依法对机动车安全技术检验机构进行监督管理。
同一主体整组行为的履行义务
-/
def check_b63be49b9f98_13 : Rule :=
  ⟨"本条适用范围与共同条件", "公安机关交通管理部门", "", "依法对机动车安全技术检验机构进行监督管理", .duty⟩
theorem rule_b63be49b9f98_13 (e : Evidence) :
    review check_b63be49b9f98_13 e = outcome check_b63be49b9f98_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_b63be49b9f98_13.context = .yes ∧ e.party check_b63be49b9f98_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b63be49b9f98_13.action = .yes ∧ qualification check_b63be49b9f98_13 e = .yes :=
  review_iff check_b63be49b9f98_13 e
example : tests check_b63be49b9f98_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文节选
第七十七条（节选）　市和区人民政府各部门应当按照隶属关系督促本系统各单位执行道路交通安全防范责任制度。
同一主体整组行为的履行义务
-/
def check_b63be49b9f98_77 : Rule :=
  ⟨"本条适用范围与共同条件", "市和区人民政府各部门", "", "按照隶属关系督促本系统各单位执行道路交通安全防范责任制度", .duty⟩
theorem rule_b63be49b9f98_77 (e : Evidence) :
    review check_b63be49b9f98_77 e = outcome check_b63be49b9f98_77.mode true ↔ e.sameEvent = true ∧
    e.applies check_b63be49b9f98_77.context = .yes ∧ e.party check_b63be49b9f98_77.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b63be49b9f98_77.action = .yes ∧ qualification check_b63be49b9f98_77 e = .yes :=
  review_iff check_b63be49b9f98_77 e
example : tests check_b63be49b9f98_77 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e28d3f21876
原文节选
第五十三条（节选）　可能发生水污染事故的企业事业单位和其他生产经营者，应当制定有关水污染事故的应急方案，建设事故状态下的水污染防治设施，储备相应的应急救援物资，做好应急准备，并定期进行演练。
同一主体整组行为的履行义务
-/
def check_c07088b7d566_53 : Rule :=
  ⟨"本条适用范围与共同条件", "可能发生水污染事故的企业事业单位和其他生产经营者", "", "制定有关水污染事故的应急方案，建设事故状态下的水污染防治设施，储备相应的应急救援物资，做好应急准备，并定期进行演练", .duty⟩
theorem rule_c07088b7d566_53 (e : Evidence) :
    review check_c07088b7d566_53 e = outcome check_c07088b7d566_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_c07088b7d566_53.context = .yes ∧ e.party check_c07088b7d566_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c07088b7d566_53.action = .yes ∧ qualification check_c07088b7d566_53 e = .yes :=
  review_iff check_c07088b7d566_53 e
example : tests check_c07088b7d566_53 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3ea4191707b6
原文节选
第二十七条（节选）　公共汽电车、城市轨道交通、出租汽车、长途汽车和航空、铁路等公共交通运输经营企业、校车运营单位以及驾驶员培训机构，应当加强对驾驶人员、教练员的禁毒教育培训，建立驾驶人员、教练员涉毒筛查制度；
同一主体整组行为的履行义务
-/
def check_ea0d759128f0_27 : Rule :=
  ⟨"本条适用范围与共同条件", "公共汽电车、城市轨道交通、出租汽车、长途汽车和航空、铁路等公共交通运输经营企业、校车运营单位以及驾驶员培训机构", "", "加强对驾驶人员、教练员的禁毒教育培训，建立驾驶人员、教练员涉毒筛查制度", .duty⟩
theorem rule_ea0d759128f0_27 (e : Evidence) :
    review check_ea0d759128f0_27 e = outcome check_ea0d759128f0_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_ea0d759128f0_27.context = .yes ∧ e.party check_ea0d759128f0_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ea0d759128f0_27.action = .yes ∧ qualification check_ea0d759128f0_27 e = .yes :=
  review_iff check_ea0d759128f0_27 e
example : tests check_ea0d759128f0_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3ea4191707b6
原文节选
第四十一条（节选）　公安机关、司法行政部门及其他有关部门、街道办事处、乡镇人民政府，可以聘请具备相应能力的社会组织、社会工作者或者其他人员配合开展禁毒宣传教育、戒毒康复指导、吸毒人员心理干预等专业服务，并为其提供必要的工作条件和保障。
同一主体整组行为的选择办理
-/
def check_ea0d759128f0_41 : Rule :=
  ⟨"本条适用范围与共同条件", "公安机关、司法行政部门及其他有关部门、街道办事处、乡镇人民政府", "", "聘请具备相应能力的社会组织、社会工作者或者其他人员配合开展禁毒宣传教育、戒毒康复指导、吸毒人员心理干预等专业服务，并为其提供必要的工作条件和保障", .choice⟩
theorem rule_ea0d759128f0_41 (e : Evidence) :
    review check_ea0d759128f0_41 e = outcome check_ea0d759128f0_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_ea0d759128f0_41.context = .yes ∧ e.party check_ea0d759128f0_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ea0d759128f0_41.action = .yes ∧ qualification check_ea0d759128f0_41 e = .yes :=
  review_iff check_ea0d759128f0_41 e
example : tests check_ea0d759128f0_41 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《北京市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7690bb9e3173
原文节选
第十六条（节选）　市农业农村、园林绿化部门应当对从境外引进的种质资源进行登记，依托种质资源保护单位做好样品保存工作。
同一主体整组行为的履行义务
-/
def check_ea7d5f1b9db0_16 : Rule :=
  ⟨"本条适用范围与共同条件", "市农业农村、园林绿化部门", "", "对从境外引进的种质资源进行登记，依托种质资源保护单位做好样品保存工作", .duty⟩
theorem rule_ea7d5f1b9db0_16 (e : Evidence) :
    review check_ea7d5f1b9db0_16 e = outcome check_ea7d5f1b9db0_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_ea7d5f1b9db0_16.context = .yes ∧ e.party check_ea7d5f1b9db0_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ea7d5f1b9db0_16.action = .yes ∧ qualification check_ea7d5f1b9db0_16 e = .yes :=
  review_iff check_ea7d5f1b9db0_16 e
example : tests check_ea7d5f1b9db0_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市突发公共卫生事件应急条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178685f400b1830
原文节选
第三十二条（节选）　卫生健康部门应当予以指导、规范，保障救治渠道畅通。
同一主体整组行为的履行义务
-/
def check_d0d3c410d074_32 : Rule :=
  ⟨"本条适用范围与共同条件", "卫生健康部门", "", "予以指导、规范，保障救治渠道畅通", .duty⟩
theorem rule_d0d3c410d074_32 (e : Evidence) :
    review check_d0d3c410d074_32 e = outcome check_d0d3c410d074_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_d0d3c410d074_32.context = .yes ∧ e.party check_d0d3c410d074_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d0d3c410d074_32.action = .yes ∧ qualification check_d0d3c410d074_32 e = .yes :=
  review_iff check_d0d3c410d074_32 e
example : tests check_d0d3c410d074_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7652a165d
原文节选
第三十八条（节选）　老年人的合法权益受到侵害，被侵害人或者其代理人有权要求有关部门予以处理，或者依法向人民法院提起诉讼。
同一主体整组行为的行使权利
-/
def check_e5aafec255f5_38 : Rule :=
  ⟨"老年人的合法权益受到侵害", "被侵害人或者其代理人", "", "要求有关部门予以处理，或者依法向人民法院提起诉讼", .right⟩
theorem rule_e5aafec255f5_38 (e : Evidence) :
    review check_e5aafec255f5_38 e = outcome check_e5aafec255f5_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_e5aafec255f5_38.context = .yes ∧ e.party check_e5aafec255f5_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e5aafec255f5_38.action = .yes ∧ qualification check_e5aafec255f5_38 e = .yes :=
  review_iff check_e5aafec255f5_38 e
example : tests check_e5aafec255f5_38 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《北京市野生动物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c3f2987380c
原文节选
第十条（节选）　市野生动物主管部门应当会同规划和自然资源、生态环境、水务等有关部门，对野生动物的物种、数量、分布、生存环境、主要威胁因素、人工繁育等情况进行日常动态监测，建立健全野生动物及其栖息地档案和数据库，每五年组织一次野生动物及其栖息地状况普查；
同一主体整组行为的履行义务
-/
def check_57c160480a31_10 : Rule :=
  ⟨"本条适用范围与共同条件", "市野生动物主管部门", "", "会同规划和自然资源、生态环境、水务等有关部门，对野生动物的物种、数量、分布、生存环境、主要威胁因素、人工繁育等情况进行日常动态监测，建立健全野生动物及其栖息地档案和数据库，每五年组织一次野生动物及其栖息地状况普查", .duty⟩
theorem rule_57c160480a31_10 (e : Evidence) :
    review check_57c160480a31_10 e = outcome check_57c160480a31_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_57c160480a31_10.context = .yes ∧ e.party check_57c160480a31_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_57c160480a31_10.action = .yes ∧ qualification check_57c160480a31_10 e = .yes :=
  review_iff check_57c160480a31_10 e
example : tests check_57c160480a31_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
