import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《黑龙江省产品质量条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48812873cdf
原文节选
第十条（节选）　监督检查抽取的样品由被检查者按照标准数量无偿提供，抽检单位对抽取的样品应当进行登记。
适用语境与履行义务
-/
def check_d5e72f3df432_10 : Rule :=
  ⟨"监督检查抽取的样品由被检查者按照标准数量无偿提供", "抽检单位对抽取的样品", "", "进行登记", .duty⟩
theorem rule_d5e72f3df432_10 (e : Evidence) :
    review check_d5e72f3df432_10 e = outcome check_d5e72f3df432_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_d5e72f3df432_10.context = .yes ∧ e.party check_d5e72f3df432_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d5e72f3df432_10.action = .yes ∧ qualification check_d5e72f3df432_10 e = .yes :=
  review_iff check_d5e72f3df432_10 e
example : tests check_d5e72f3df432_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省产品质量条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48812873cdf
原文节选
第二十二条（节选）　在产品销售和服务贸易中的赠品，各种抽奖活动中的奖品以及削价产品，应当符合质量规定。
适用语境与履行义务
-/
def check_d5e72f3df432_22 : Rule :=
  ⟨"在产品销售和服务贸易中的赠品，各种抽奖活动中的奖品以及削价产品", "在产品销售和服务贸易中的赠品，各种抽奖活动中的奖品以及削价产品", "", "符合质量规定", .duty⟩
theorem rule_d5e72f3df432_22 (e : Evidence) :
    review check_d5e72f3df432_22 e = outcome check_d5e72f3df432_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_d5e72f3df432_22.context = .yes ∧ e.party check_d5e72f3df432_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d5e72f3df432_22.action = .yes ∧ qualification check_d5e72f3df432_22 e = .yes :=
  review_iff check_d5e72f3df432_22 e
example : tests check_d5e72f3df432_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省企业事业单位职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfd6b21eba
原文节选
第三十二条（节选）　企业、事业单位对职工代表行使职权打击报复的，本单位工会委员会、上级工会有权提请人民政府或者有关部门依法进行处理。
适用语境与行使权利
-/
def check_6093593b1cdf_32 : Rule :=
  ⟨"企业、事业单位对职工代表行使职权打击报复的", "本单位工会委员会、上级工会", "", "提请人民政府或者有关部门依法进行处理", .right⟩
theorem rule_6093593b1cdf_32 (e : Evidence) :
    review check_6093593b1cdf_32 e = outcome check_6093593b1cdf_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_6093593b1cdf_32.context = .yes ∧ e.party check_6093593b1cdf_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6093593b1cdf_32.action = .yes ∧ qualification check_6093593b1cdf_32 e = .yes :=
  review_iff check_6093593b1cdf_32 e
example : tests check_6093593b1cdf_32 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《黑龙江省体育场所管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec05145f97748
原文节选
第十八条（节选）　登记情况应当上报省体育行政部门备案。
适用语境与履行义务
-/
def check_c19d20ccd193_18 : Rule :=
  ⟨"登记情况", "登记情况", "", "上报省体育行政部门备案", .duty⟩
theorem rule_c19d20ccd193_18 (e : Evidence) :
    review check_c19d20ccd193_18 e = outcome check_c19d20ccd193_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_c19d20ccd193_18.context = .yes ∧ e.party check_c19d20ccd193_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c19d20ccd193_18.action = .yes ∧ qualification check_c19d20ccd193_18 e = .yes :=
  review_iff check_c19d20ccd193_18 e
example : tests check_c19d20ccd193_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省发展乡镇企业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf70e8fb50a9
原文节选
第八条（节选）　乡镇企业负责人应当依法产生。
限定方式与履行义务
-/
def check_be3312706a53_8 : Rule :=
  ⟨"乡镇企业负责人", "乡镇企业负责人", "依法", "产生", .duty⟩
theorem rule_be3312706a53_8 (e : Evidence) :
    review check_be3312706a53_8 e = outcome check_be3312706a53_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_be3312706a53_8.context = .yes ∧ e.party check_be3312706a53_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_be3312706a53_8.action = .yes ∧ qualification check_be3312706a53_8 e = .yes :=
  review_iff check_be3312706a53_8 e
example : tests check_be3312706a53_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《黑龙江省发展乡镇企业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf70e8fb50a9
原文节选
第十九条（节选）　鼓励大中专毕业生、行政机关的分流人员、事业单位和国有企业的科技人员、经营管理人员向乡镇企业流动，有关部门应当在户籍、人事档案、专业技术职称评定、社会保障等方面给予支持。
适用语境与履行义务
-/
def check_be3312706a53_19 : Rule :=
  ⟨"鼓励大中专毕业生、行政机关的分流人员、事业单位和国有企业的科技人员、经营管理人员向乡镇企业流动", "有关部门", "", "在户籍、人事档案、专业技术职称评定、社会保障等方面给予支持", .duty⟩
theorem rule_be3312706a53_19 (e : Evidence) :
    review check_be3312706a53_19 e = outcome check_be3312706a53_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_be3312706a53_19.context = .yes ∧ e.party check_be3312706a53_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_be3312706a53_19.action = .yes ∧ qualification check_be3312706a53_19 e = .yes :=
  review_iff check_be3312706a53_19 e
example : tests check_be3312706a53_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省唐渤海国上京龙泉府遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128468f5905ad
原文节选
第三条（节选）　对渤海上京遗址的保护以及在渤海上京遗址保护区域内从事生产、建设、旅游和其他活动的单位和个人，应当遵守本条例。
适用语境与履行义务
-/
def check_65200513a5f1_3 : Rule :=
  ⟨"对渤海上京遗址的保护以及在渤海上京遗址保护区域内从事生产、建设、旅游和其他活动的单位和个人", "对渤海上京遗址的保护以及在渤海上京遗址保护区域内从事生产、建设、旅游和其他活动的单位和个人", "", "遵守本条例", .duty⟩
theorem rule_65200513a5f1_3 (e : Evidence) :
    review check_65200513a5f1_3 e = outcome check_65200513a5f1_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_65200513a5f1_3.context = .yes ∧ e.party check_65200513a5f1_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_65200513a5f1_3.action = .yes ∧ qualification check_65200513a5f1_3 e = .yes :=
  review_iff check_65200513a5f1_3 e
example : tests check_65200513a5f1_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省唐渤海国上京龙泉府遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128468f5905ad
原文节选
第十一条（节选）　对保护渤海上京遗址做出突出贡献的单位和个人，政府和有关部门应当给予表彰或者奖励。
适用语境与履行义务
-/
def check_65200513a5f1_11 : Rule :=
  ⟨"对保护渤海上京遗址做出突出贡献的单位和个人", "政府和有关部门", "", "给予表彰或者奖励", .duty⟩
theorem rule_65200513a5f1_11 (e : Evidence) :
    review check_65200513a5f1_11 e = outcome check_65200513a5f1_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_65200513a5f1_11.context = .yes ∧ e.party check_65200513a5f1_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_65200513a5f1_11.action = .yes ∧ qualification check_65200513a5f1_11 e = .yes :=
  review_iff check_65200513a5f1_11 e
example : tests check_65200513a5f1_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省唐渤海国上京龙泉府遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128468f5905ad
原文节选
第十八条（节选）　在特别保护区内，禁止进行与文物保护无关的一切动土及其他影响文物安全的活动。
适用语境与禁止行为
-/
def check_65200513a5f1_18 : Rule :=
  ⟨"在特别保护区内", "在特别保护区内", "", "进行与文物保护无关的一切动土及其他影响文物安全的活动", .ban⟩
theorem rule_65200513a5f1_18 (e : Evidence) :
    review check_65200513a5f1_18 e = outcome check_65200513a5f1_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_65200513a5f1_18.context = .yes ∧ e.party check_65200513a5f1_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_65200513a5f1_18.action = .yes ∧ qualification check_65200513a5f1_18 e = .yes :=
  review_iff check_65200513a5f1_18 e
example : tests check_65200513a5f1_18 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《黑龙江省唐渤海国上京龙泉府遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128468f5905ad
原文节选
第二十条（节选）　在一般保护区内，城镇和村屯以外的区域不得进行改变或者破坏地貌、风貌、环境等工程活动。
适用语境与禁止行为
-/
def check_65200513a5f1_20 : Rule :=
  ⟨"在一般保护区内", "城镇和村屯以外的区域", "", "进行改变或者破坏地貌、风貌、环境等工程活动", .ban⟩
theorem rule_65200513a5f1_20 (e : Evidence) :
    review check_65200513a5f1_20 e = outcome check_65200513a5f1_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_65200513a5f1_20.context = .yes ∧ e.party check_65200513a5f1_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_65200513a5f1_20.action = .yes ∧ qualification check_65200513a5f1_20 e = .yes :=
  review_iff check_65200513a5f1_20 e
example : tests check_65200513a5f1_20 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《黑龙江省唐渤海国上京龙泉府遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128468f5905ad
原文节选
第二十一条（节选）　在建设控制地带内，禁止建设破坏渤海上京遗址历史风貌和造成环境污染的设施。
适用语境与禁止行为
-/
def check_65200513a5f1_21 : Rule :=
  ⟨"在建设控制地带内", "在建设控制地带内", "", "建设破坏渤海上京遗址历史风貌和造成环境污染的设施", .ban⟩
theorem rule_65200513a5f1_21 (e : Evidence) :
    review check_65200513a5f1_21 e = outcome check_65200513a5f1_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_65200513a5f1_21.context = .yes ∧ e.party check_65200513a5f1_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_65200513a5f1_21.action = .yes ∧ qualification check_65200513a5f1_21 e = .yes :=
  review_iff check_65200513a5f1_21 e
example : tests check_65200513a5f1_21 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《黑龙江省唐渤海国上京龙泉府遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128468f5905ad
原文节选
第二十八条（节选）　因制作出版物、音像制品以及其他需要，在保护范围内拍摄影像资料，应当在渤海上京遗址保护管理机构工作人员的监督下进行。
适用语境与履行义务
-/
def check_65200513a5f1_28 : Rule :=
  ⟨"因制作出版物、音像制品以及其他需要，在保护范围内拍摄影像资料", "因制作出版物、音像制品以及其他需要，在保护范围内拍摄影像资料", "", "在渤海上京遗址保护管理机构工作人员的监督下进行", .duty⟩
theorem rule_65200513a5f1_28 (e : Evidence) :
    review check_65200513a5f1_28 e = outcome check_65200513a5f1_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_65200513a5f1_28.context = .yes ∧ e.party check_65200513a5f1_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_65200513a5f1_28.action = .yes ∧ qualification check_65200513a5f1_28 e = .yes :=
  review_iff check_65200513a5f1_28 e
example : tests check_65200513a5f1_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省城市民族工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed3f4191633dd
原文节选
第五条（节选）　各级国家机关在处理城市少数民族的特殊问题时，必须与他们的代表和民族工作部门充分协商，尊重他们的意见。
适用语境与履行义务
-/
def check_ffe702c5e8ef_5 : Rule :=
  ⟨"各级国家机关在处理城市少数民族的特殊问题时", "各级国家机关在处理城市少数民族的特殊问题时", "", "与他们的代表和民族工作部门充分协商，尊重他们的意见", .duty⟩
theorem rule_ffe702c5e8ef_5 (e : Evidence) :
    review check_ffe702c5e8ef_5 e = outcome check_ffe702c5e8ef_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_ffe702c5e8ef_5.context = .yes ∧ e.party check_ffe702c5e8ef_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ffe702c5e8ef_5.action = .yes ∧ qualification check_ffe702c5e8ef_5 e = .yes :=
  review_iff check_ffe702c5e8ef_5 e
example : tests check_ffe702c5e8ef_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省城市民族工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed3f4191633dd
原文节选
第十六条（节选）　生产、经营清真饮食品单位的主要负责人和肉食加工、保管、销售等主要岗位的工作，应由相应的少数民族职工担任，禁止其他民族人员承包清真饮食业和开办饮食业时挂清真标志的牌匾。
适用语境与禁止行为
-/
def check_ffe702c5e8ef_16 : Rule :=
  ⟨"生产、经营清真饮食品单位的主要负责人和肉食加工、保管、销售等主要岗位的工作，应由相应的少数民族职工担任", "生产、经营清真饮食品单位的主要负责人和肉食加工、保管、销售等主要岗位的工作，应由相应的少数民族职工担任", "", "其他民族人员承包清真饮食业和开办饮食业时挂清真标志的牌匾", .ban⟩
theorem rule_ffe702c5e8ef_16 (e : Evidence) :
    review check_ffe702c5e8ef_16 e = outcome check_ffe702c5e8ef_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_ffe702c5e8ef_16.context = .yes ∧ e.party check_ffe702c5e8ef_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ffe702c5e8ef_16.action = .yes ∧ qualification check_ffe702c5e8ef_16 e = .yes :=
  review_iff check_ffe702c5e8ef_16 e
example : tests check_ffe702c5e8ef_16 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《黑龙江省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06dec9d7c7b
原文节选
第十四条（节选）　单位由于停产、半停产等原因，无力缴纳失业保险费的，应当向社会保险经办机构申请，办理缓缴审批手续，核定缓缴期限。
适用语境与履行义务
-/
def check_fe251720b6fc_14 : Rule :=
  ⟨"单位由于停产、半停产等原因，无力缴纳失业保险费的", "单位由于停产、半停产等原因，无力缴纳失业保险费的", "", "向社会保险经办机构申请，办理缓缴审批手续，核定缓缴期限", .duty⟩
theorem rule_fe251720b6fc_14 (e : Evidence) :
    review check_fe251720b6fc_14 e = outcome check_fe251720b6fc_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_fe251720b6fc_14.context = .yes ∧ e.party check_fe251720b6fc_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fe251720b6fc_14.action = .yes ∧ qualification check_fe251720b6fc_14 e = .yes :=
  review_iff check_fe251720b6fc_14 e
example : tests check_fe251720b6fc_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06dec9d7c7b
原文节选
第十五条（节选）　地方税务机关按照社会保险经办机构提供的缴纳失业保险费单位名单、应当缴纳失业保险费金额等数据按月征收失业保险费。
适用语境与履行义务
-/
def check_fe251720b6fc_15 : Rule :=
  ⟨"地方税务机关按照社会保险经办机构提供的缴纳失业保险费单位名单、", "地方税务机关按照社会保险经办机构提供的缴纳失业保险费单位名单、", "", "缴纳失业保险费金额等数据按月征收失业保险费", .duty⟩
theorem rule_fe251720b6fc_15 (e : Evidence) :
    review check_fe251720b6fc_15 e = outcome check_fe251720b6fc_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_fe251720b6fc_15.context = .yes ∧ e.party check_fe251720b6fc_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fe251720b6fc_15.action = .yes ∧ qualification check_fe251720b6fc_15 e = .yes :=
  review_iff check_fe251720b6fc_15 e
example : tests check_fe251720b6fc_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06dec9d7c7b
原文节选
第十七条（节选）　失业保险基金必须专款专用。
适用语境与履行义务
-/
def check_fe251720b6fc_17 : Rule :=
  ⟨"失业保险基金", "失业保险基金", "", "专款专用", .duty⟩
theorem rule_fe251720b6fc_17 (e : Evidence) :
    review check_fe251720b6fc_17 e = outcome check_fe251720b6fc_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_fe251720b6fc_17.context = .yes ∧ e.party check_fe251720b6fc_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fe251720b6fc_17.action = .yes ∧ qualification check_fe251720b6fc_17 e = .yes :=
  review_iff check_fe251720b6fc_17 e
example : tests check_fe251720b6fc_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06dec9d7c7b
原文节选
第三十七条（节选）　失业人员重新就业时，应当10日内到社会保险经办机构办理有关手续。
适用语境与履行义务
-/
def check_fe251720b6fc_37 : Rule :=
  ⟨"失业人员重新就业时", "失业人员重新就业时", "", "10日内到社会保险经办机构办理有关手续", .duty⟩
theorem rule_fe251720b6fc_37 (e : Evidence) :
    review check_fe251720b6fc_37 e = outcome check_fe251720b6fc_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_fe251720b6fc_37.context = .yes ∧ e.party check_fe251720b6fc_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fe251720b6fc_37.action = .yes ∧ qualification check_fe251720b6fc_37 e = .yes :=
  review_iff check_fe251720b6fc_37 e
example : tests check_fe251720b6fc_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省奶业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb813b041533
原文节选
第八条（节选）　奶户、场应当建立奶牛档案。
适用语境与履行义务
-/
def check_0256bb63654b_8 : Rule :=
  ⟨"奶户、场", "奶户、场", "", "建立奶牛档案", .duty⟩
theorem rule_0256bb63654b_8 (e : Evidence) :
    review check_0256bb63654b_8 e = outcome check_0256bb63654b_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_0256bb63654b_8.context = .yes ∧ e.party check_0256bb63654b_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0256bb63654b_8.action = .yes ∧ qualification check_0256bb63654b_8 e = .yes :=
  review_iff check_0256bb63654b_8 e
example : tests check_0256bb63654b_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省奶业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb813b041533
原文节选
第十五条（节选）　各级人民政府对奶源基地建设应当统筹规划、完善服务体系，逐步形成奶牛养殖专业小区、专业村、专业乡（镇），发展适度规模经营。
适用语境与履行义务
-/
def check_0256bb63654b_15 : Rule :=
  ⟨"各级人民政府对奶源基地建设", "各级人民政府对奶源基地建设", "", "统筹规划、完善服务体系，逐步形成奶牛养殖专业小区、专业村、专业乡（镇），发展适度规模经营", .duty⟩
theorem rule_0256bb63654b_15 (e : Evidence) :
    review check_0256bb63654b_15 e = outcome check_0256bb63654b_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_0256bb63654b_15.context = .yes ∧ e.party check_0256bb63654b_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0256bb63654b_15.action = .yes ∧ qualification check_0256bb63654b_15 e = .yes :=
  review_iff check_0256bb63654b_15 e
example : tests check_0256bb63654b_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省奶业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb813b041533
原文节选
第十九条（节选）　收购生牛奶的质量应当符合国家标准。
适用语境与履行义务
-/
def check_0256bb63654b_19 : Rule :=
  ⟨"收购生牛奶的质量", "收购生牛奶的质量", "", "符合国家标准", .duty⟩
theorem rule_0256bb63654b_19 (e : Evidence) :
    review check_0256bb63654b_19 e = outcome check_0256bb63654b_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_0256bb63654b_19.context = .yes ∧ e.party check_0256bb63654b_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0256bb63654b_19.action = .yes ∧ qualification check_0256bb63654b_19 e = .yes :=
  review_iff check_0256bb63654b_19 e
example : tests check_0256bb63654b_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省奶业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb813b041533
原文节选
第三十四条（节选）　收购生牛奶的价格应当实行按质论价，优质优价。
适用语境与履行义务
-/
def check_0256bb63654b_34 : Rule :=
  ⟨"收购生牛奶的价格", "收购生牛奶的价格", "", "实行按质论价，优质优价", .duty⟩
theorem rule_0256bb63654b_34 (e : Evidence) :
    review check_0256bb63654b_34 e = outcome check_0256bb63654b_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_0256bb63654b_34.context = .yes ∧ e.party check_0256bb63654b_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0256bb63654b_34.action = .yes ∧ qualification check_0256bb63654b_34 e = .yes :=
  review_iff check_0256bb63654b_34 e
example : tests check_0256bb63654b_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省实施《中华人民共和国义务教育法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837c4707748
原文节选
第九条（节选）　条件不具备的地区，接受义务教育的儿童的入学年龄可以推迟到七周岁。
适用语境与选择办理
-/
def check_32b7abce4e02_9 : Rule :=
  ⟨"条件不具备的地区", "接受义务教育的儿童的入学年龄", "", "推迟到七周岁", .choice⟩
theorem rule_32b7abce4e02_9 (e : Evidence) :
    review check_32b7abce4e02_9 e = outcome check_32b7abce4e02_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_32b7abce4e02_9.context = .yes ∧ e.party check_32b7abce4e02_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_32b7abce4e02_9.action = .yes ∧ qualification check_32b7abce4e02_9 e = .yes :=
  review_iff check_32b7abce4e02_9 e
example : tests check_32b7abce4e02_9 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《黑龙江省实施《中华人民共和国义务教育法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837c4707748
原文节选
第十四条（节选）　教师应当热爱社会主义教育事业，努力提高自己的思想、文化、业务水平，爱护学生，忠于职责。
适用语境与履行义务
-/
def check_32b7abce4e02_14 : Rule :=
  ⟨"教师", "教师", "", "热爱社会主义教育事业，努力提高自己的思想、文化、业务水平，爱护学生，忠于职责", .duty⟩
theorem rule_32b7abce4e02_14 (e : Evidence) :
    review check_32b7abce4e02_14 e = outcome check_32b7abce4e02_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_32b7abce4e02_14.context = .yes ∧ e.party check_32b7abce4e02_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_32b7abce4e02_14.action = .yes ∧ qualification check_32b7abce4e02_14 e = .yes :=
  review_iff check_32b7abce4e02_14 e
example : tests check_32b7abce4e02_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省实施《中华人民共和国公益事业捐赠法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d760381659
原文节选
第八条（节选）　捐赠人有权对其捐赠款物的使用情况进行询问、投诉。
适用语境与行使权利
-/
def check_7cfc5bd2fa3b_8 : Rule :=
  ⟨"捐赠人", "捐赠人", "", "对其捐赠款物的使用情况进行询问、投诉", .right⟩
theorem rule_7cfc5bd2fa3b_8 (e : Evidence) :
    review check_7cfc5bd2fa3b_8 e = outcome check_7cfc5bd2fa3b_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_7cfc5bd2fa3b_8.context = .yes ∧ e.party check_7cfc5bd2fa3b_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7cfc5bd2fa3b_8.action = .yes ∧ qualification check_7cfc5bd2fa3b_8 e = .yes :=
  review_iff check_7cfc5bd2fa3b_8 e
example : tests check_7cfc5bd2fa3b_8 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《黑龙江省实施《中华人民共和国公益事业捐赠法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d760381659
原文节选
第十一条（节选）　受赠人必须按照实际发生的捐赠情况，制定受赠款物的使用计划，并依法进行会计核算，编制财务会计报告，报主管部门。
适用语境与履行义务
-/
def check_7cfc5bd2fa3b_11 : Rule :=
  ⟨"受赠人", "受赠人", "", "按照实际发生的捐赠情况，制定受赠款物的使用计划，并依法进行会计核算，编制财务会计报告，报主管部门", .duty⟩
theorem rule_7cfc5bd2fa3b_11 (e : Evidence) :
    review check_7cfc5bd2fa3b_11 e = outcome check_7cfc5bd2fa3b_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_7cfc5bd2fa3b_11.context = .yes ∧ e.party check_7cfc5bd2fa3b_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7cfc5bd2fa3b_11.action = .yes ∧ qualification check_7cfc5bd2fa3b_11 e = .yes :=
  review_iff check_7cfc5bd2fa3b_11 e
example : tests check_7cfc5bd2fa3b_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省实施《中华人民共和国公益事业捐赠法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d760381659
原文节选
第十五条（节选）　对易损、易变质的捐赠物资，为降低损耗，征得捐赠人同意，可以直接发给受益人，并按规定逐级上报备案。
适用语境与选择办理
-/
def check_7cfc5bd2fa3b_15 : Rule :=
  ⟨"对易损、易变质的捐赠物资，为降低损耗，征得捐赠人同意", "对易损、易变质的捐赠物资，为降低损耗，征得捐赠人同意", "", "直接发给受益人，并按规定逐级上报备案", .choice⟩
theorem rule_7cfc5bd2fa3b_15 (e : Evidence) :
    review check_7cfc5bd2fa3b_15 e = outcome check_7cfc5bd2fa3b_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_7cfc5bd2fa3b_15.context = .yes ∧ e.party check_7cfc5bd2fa3b_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7cfc5bd2fa3b_15.action = .yes ∧ qualification check_7cfc5bd2fa3b_15 e = .yes :=
  review_iff check_7cfc5bd2fa3b_15 e
example : tests check_7cfc5bd2fa3b_15 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《黑龙江省实施《中华人民共和国公益事业捐赠法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d760381659
原文节选
第十六条（节选）　捐赠物品报损，受赠人应当依据有关业务部门出具的物品失效、过期、变质、损坏等证明，向主管部门申报处理。
适用语境与履行义务
-/
def check_7cfc5bd2fa3b_16 : Rule :=
  ⟨"捐赠物品报损", "受赠人", "", "依据有关业务部门出具的物品失效、过期、变质、损坏等证明，向主管部门申报处理", .duty⟩
theorem rule_7cfc5bd2fa3b_16 (e : Evidence) :
    review check_7cfc5bd2fa3b_16 e = outcome check_7cfc5bd2fa3b_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_7cfc5bd2fa3b_16.context = .yes ∧ e.party check_7cfc5bd2fa3b_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7cfc5bd2fa3b_16.action = .yes ∧ qualification check_7cfc5bd2fa3b_16 e = .yes :=
  review_iff check_7cfc5bd2fa3b_16 e
example : tests check_7cfc5bd2fa3b_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省实施《中华人民共和国公益事业捐赠法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d760381659
原文节选
第二十条（节选）　因城乡建设需要拆迁捐建的公益项目，受赠人应当事先告知捐赠人，并按照有关规定得到相应补偿。
适用语境与履行义务
-/
def check_7cfc5bd2fa3b_20 : Rule :=
  ⟨"因城乡建设需要拆迁捐建的公益项目", "受赠人", "", "事先告知捐赠人，并按照有关规定得到相应补偿", .duty⟩
theorem rule_7cfc5bd2fa3b_20 (e : Evidence) :
    review check_7cfc5bd2fa3b_20 e = outcome check_7cfc5bd2fa3b_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_7cfc5bd2fa3b_20.context = .yes ∧ e.party check_7cfc5bd2fa3b_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7cfc5bd2fa3b_20.action = .yes ∧ qualification check_7cfc5bd2fa3b_20 e = .yes :=
  review_iff check_7cfc5bd2fa3b_20 e
example : tests check_7cfc5bd2fa3b_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d259ab11bc
原文节选
第七条（节选）　台湾同胞投资者经批准可以兴办商业、保险业、金融业等第三产业和教育、卫生等公益事业。
适用语境与选择办理
-/
def check_8c060a090c18_7 : Rule :=
  ⟨"台湾同胞投资者经批准", "台湾同胞投资者经批准", "", "兴办商业、保险业、金融业等第三产业和教育、卫生等公益事业", .choice⟩
theorem rule_8c060a090c18_7 (e : Evidence) :
    review check_8c060a090c18_7 e = outcome check_8c060a090c18_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_8c060a090c18_7.context = .yes ∧ e.party check_8c060a090c18_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8c060a090c18_7.action = .yes ∧ qualification check_8c060a090c18_7 e = .yes :=
  review_iff check_8c060a090c18_7 e
example : tests check_8c060a090c18_7 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《黑龙江省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d259ab11bc
原文节选
第八条（节选）　台湾同胞投资改造的国有大中型企业，允许该企业转产，产品可以内销。
适用语境与选择办理
-/
def check_8c060a090c18_8 : Rule :=
  ⟨"台湾同胞投资改造的国有大中型企业，允许该企业转产", "产品", "", "内销", .choice⟩
theorem rule_8c060a090c18_8 (e : Evidence) :
    review check_8c060a090c18_8 e = outcome check_8c060a090c18_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_8c060a090c18_8.context = .yes ∧ e.party check_8c060a090c18_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8c060a090c18_8.action = .yes ∧ qualification check_8c060a090c18_8 e = .yes :=
  review_iff check_8c060a090c18_8 e
example : tests check_8c060a090c18_8 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《黑龙江省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d259ab11bc
原文节选
第十九条（节选）　台湾同胞投资企业可以根据生产经营需要，自行确定机构编制;依法招收、聘用和经营管理人员、专业技术人员和工人并签订劳动合同，依法自主确定职工工资标准、工资形式、奖励和津贴等。
适用语境与选择办理
-/
def check_8c060a090c18_19 : Rule :=
  ⟨"台湾同胞投资企业", "台湾同胞投资企业", "", "根据生产经营需要，自行确定机构编制;依法招收、聘用和经营管理人员、专业技术人员和工人并签订劳动合同，依法自主确定职工工资标准、工资形式、奖励和津贴等", .choice⟩
theorem rule_8c060a090c18_19 (e : Evidence) :
    review check_8c060a090c18_19 e = outcome check_8c060a090c18_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_8c060a090c18_19.context = .yes ∧ e.party check_8c060a090c18_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8c060a090c18_19.action = .yes ∧ qualification check_8c060a090c18_19 e = .yes :=
  review_iff check_8c060a090c18_19 e
example : tests check_8c060a090c18_19 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《黑龙江省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d259ab11bc
原文节选
第二十三条（节选）　国家机关及其工作人员违法行使职权，给台湾同胞投资者造成经济损失的，台湾同胞投资者可以依照《中华人民共和国国家赔偿法》的规定要求赔偿。
适用语境与选择办理
-/
def check_8c060a090c18_23 : Rule :=
  ⟨"国家机关及其工作人员违法行使职权，给台湾同胞投资者造成经济损失的", "台湾同胞投资者", "", "依照《中华人民共和国国家赔偿法》的规定要求赔偿", .choice⟩
theorem rule_8c060a090c18_23 (e : Evidence) :
    review check_8c060a090c18_23 e = outcome check_8c060a090c18_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_8c060a090c18_23.context = .yes ∧ e.party check_8c060a090c18_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8c060a090c18_23.action = .yes ∧ qualification check_8c060a090c18_23 e = .yes :=
  review_iff check_8c060a090c18_23 e
example : tests check_8c060a090c18_23 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《黑龙江省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec01681a06b5b
原文节选
第七条（节选）　居民委员会成员可以兼任下属委员会的成员。
适用语境与选择办理
-/
def check_caba268d0afc_7 : Rule :=
  ⟨"居民委员会成员", "居民委员会成员", "", "兼任下属委员会的成员", .choice⟩
theorem rule_caba268d0afc_7 (e : Evidence) :
    review check_caba268d0afc_7 e = outcome check_caba268d0afc_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_caba268d0afc_7.context = .yes ∧ e.party check_caba268d0afc_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_caba268d0afc_7.action = .yes ∧ qualification check_caba268d0afc_7 e = .yes :=
  review_iff check_caba268d0afc_7 e
example : tests check_caba268d0afc_7 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《黑龙江省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec01681a06b5b
原文节选
第八条（节选）　居民委员会兴办的便民利民生产、生活服务单位，由居民委员会负责按集体经济组织管理，任何部门、单位和个人都不得上收、平调或侵占。
适用语境与禁止行为
-/
def check_caba268d0afc_8 : Rule :=
  ⟨"居民委员会兴办的便民利民生产、生活服务单位，由居民委员会负责按集体经济组织管理", "任何部门、单位和个人都", "", "上收、平调或侵占", .ban⟩
theorem rule_caba268d0afc_8 (e : Evidence) :
    review check_caba268d0afc_8 e = outcome check_caba268d0afc_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_caba268d0afc_8.context = .yes ∧ e.party check_caba268d0afc_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_caba268d0afc_8.action = .yes ∧ qualification check_caba268d0afc_8 e = .yes :=
  review_iff check_caba268d0afc_8 e
example : tests check_caba268d0afc_8 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《黑龙江省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec01681a06b5b
原文节选
第二十五条（节选）　依照法律被剥夺政治权利的人编入居民小组，居民委员会应当对他们进行监督和教育。
适用语境与履行义务
-/
def check_caba268d0afc_25 : Rule :=
  ⟨"依照法律被剥夺政治权利的人编入居民小组", "居民委员会", "", "对他们进行监督和教育", .duty⟩
theorem rule_caba268d0afc_25 (e : Evidence) :
    review check_caba268d0afc_25 e = outcome check_caba268d0afc_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_caba268d0afc_25.context = .yes ∧ e.party check_caba268d0afc_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_caba268d0afc_25.action = .yes ∧ qualification check_caba268d0afc_25 e = .yes :=
  review_iff check_caba268d0afc_25 e
example : tests check_caba268d0afc_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e90a41285c
原文节选
第二十四条（节选）　各级人口和计划生育技术服务机构，应当为育龄妇女提供计划生育生殖健康服务。
适用语境与履行义务
-/
def check_2e9ac0e0265f_24 : Rule :=
  ⟨"各级人口和计划生育技术服务机构", "各级人口和计划生育技术服务机构", "", "为育龄妇女提供计划生育生殖健康服务", .duty⟩
theorem rule_2e9ac0e0265f_24 (e : Evidence) :
    review check_2e9ac0e0265f_24 e = outcome check_2e9ac0e0265f_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_2e9ac0e0265f_24.context = .yes ∧ e.party check_2e9ac0e0265f_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2e9ac0e0265f_24.action = .yes ∧ qualification check_2e9ac0e0265f_24 e = .yes :=
  review_iff check_2e9ac0e0265f_24 e
example : tests check_2e9ac0e0265f_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省实施《中华人民共和国教师法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840fc840080
原文节选
第八条（节选）　取得教师资格应当具备《教师法》第十条、第十一条规定的条件。
适用语境与履行义务
-/
def check_34ed1c097421_8 : Rule :=
  ⟨"取得教师资格", "取得教师资格", "", "具备《教师法》第十条、第十一条规定的条件", .duty⟩
theorem rule_34ed1c097421_8 (e : Evidence) :
    review check_34ed1c097421_8 e = outcome check_34ed1c097421_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_34ed1c097421_8.context = .yes ∧ e.party check_34ed1c097421_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_34ed1c097421_8.action = .yes ∧ qualification check_34ed1c097421_8 e = .yes :=
  review_iff check_34ed1c097421_8 e
example : tests check_34ed1c097421_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省实施《中华人民共和国红十字会法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d25fa611c0
原文节选
第八条（节选）　红十字会会员应当热爱红十字事业，遵守《中华人民共和国红十字会法》和本条例，享受会员合法权益，履行会员义务。
适用语境与履行义务
-/
def check_bc1c7fcb64f3_8 : Rule :=
  ⟨"红十字会会员", "红十字会会员", "", "热爱红十字事业，遵守《中华人民共和国红十字会法》和本条例，享受会员合法权益，履行会员义务", .duty⟩
theorem rule_bc1c7fcb64f3_8 (e : Evidence) :
    review check_bc1c7fcb64f3_8 e = outcome check_bc1c7fcb64f3_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_bc1c7fcb64f3_8.context = .yes ∧ e.party check_bc1c7fcb64f3_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bc1c7fcb64f3_8.action = .yes ∧ qualification check_bc1c7fcb64f3_8 e = .yes :=
  review_iff check_bc1c7fcb64f3_8 e
example : tests check_bc1c7fcb64f3_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省实施《中华人民共和国红十字会法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d25fa611c0
原文节选
第十条（节选）　红十字会接受捐赠的款物应当用于红十字事业。
适用语境与履行义务
-/
def check_bc1c7fcb64f3_10 : Rule :=
  ⟨"红十字会接受捐赠的款物", "红十字会接受捐赠的款物", "", "用于红十字事业", .duty⟩
theorem rule_bc1c7fcb64f3_10 (e : Evidence) :
    review check_bc1c7fcb64f3_10 e = outcome check_bc1c7fcb64f3_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_bc1c7fcb64f3_10.context = .yes ∧ e.party check_bc1c7fcb64f3_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bc1c7fcb64f3_10.action = .yes ∧ qualification check_bc1c7fcb64f3_10 e = .yes :=
  review_iff check_bc1c7fcb64f3_10 e
example : tests check_bc1c7fcb64f3_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284041927fc2
原文节选
第十六条（节选）　审计机关在每一预算年度终了后，应当对本级预算执行情况进行审计监督，向本级人民政府和上一级审计机关提出审计结果报告。
适用语境与履行义务
-/
def check_b8b5bce993c6_16 : Rule :=
  ⟨"审计机关在每一预算年度终了后", "审计机关在每一预算年度终了后", "", "对本级预算执行情况进行审计监督，向本级人民政府和上一级审计机关提出审计结果报告", .duty⟩
theorem rule_b8b5bce993c6_16 (e : Evidence) :
    review check_b8b5bce993c6_16 e = outcome check_b8b5bce993c6_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_b8b5bce993c6_16.context = .yes ∧ e.party check_b8b5bce993c6_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b8b5bce993c6_16.action = .yes ∧ qualification check_b8b5bce993c6_16 e = .yes :=
  review_iff check_b8b5bce993c6_16 e
example : tests check_b8b5bce993c6_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284041927fc2
原文节选
第二十一条（节选）　审计机关对本级人民政府指定审计的集体企业，应当进行审计监督。
适用语境与履行义务
-/
def check_b8b5bce993c6_21 : Rule :=
  ⟨"审计机关对本级人民政府指定审计的集体企业", "审计机关对本级人民政府指定审计的集体企业", "", "进行审计监督", .duty⟩
theorem rule_b8b5bce993c6_21 (e : Evidence) :
    review check_b8b5bce993c6_21 e = outcome check_b8b5bce993c6_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_b8b5bce993c6_21.context = .yes ∧ e.party check_b8b5bce993c6_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b8b5bce993c6_21.action = .yes ∧ qualification check_b8b5bce993c6_21 e = .yes :=
  review_iff check_b8b5bce993c6_21 e
example : tests check_b8b5bce993c6_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284041927fc2
原文节选
第二十九条（节选）　地方人民政府各部门、国有金融机构和企业事业单位，应当建立健全内部审计制度，配备专、兼职审计人员，依法开展财务收支、经济责任审计监督工作。
适用语境与履行义务
-/
def check_b8b5bce993c6_29 : Rule :=
  ⟨"地方人民政府各部门、国有金融机构和企业事业单位", "地方人民政府各部门、国有金融机构和企业事业单位", "", "建立健全内部审计制度，配备专、兼职审计人员，依法开展财务收支、经济责任审计监督工作", .duty⟩
theorem rule_b8b5bce993c6_29 (e : Evidence) :
    review check_b8b5bce993c6_29 e = outcome check_b8b5bce993c6_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_b8b5bce993c6_29.context = .yes ∧ e.party check_b8b5bce993c6_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b8b5bce993c6_29.action = .yes ∧ qualification check_b8b5bce993c6_29 e = .yes :=
  review_iff check_b8b5bce993c6_29 e
example : tests check_b8b5bce993c6_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284041927fc2
原文节选
第三十一条（节选）　被审计单位及其有关人员不得拒绝、拖延、谎报。
适用语境与禁止行为
-/
def check_b8b5bce993c6_31 : Rule :=
  ⟨"被审计单位及其有关人员", "被审计单位及其有关人员", "", "拒绝、拖延、谎报", .ban⟩
theorem rule_b8b5bce993c6_31 (e : Evidence) :
    review check_b8b5bce993c6_31 e = outcome check_b8b5bce993c6_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_b8b5bce993c6_31.context = .yes ∧ e.party check_b8b5bce993c6_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b8b5bce993c6_31.action = .yes ∧ qualification check_b8b5bce993c6_31 e = .yes :=
  review_iff check_b8b5bce993c6_31 e
example : tests check_b8b5bce993c6_31 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《黑龙江省审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284041927fc2
原文节选
第三十九条（节选）　审计人员可以通过审查会计凭证、会计账簿、会计报表，查阅与审计事项有关的文件、资料，检查现金、实物、有价证券，向有关单位和个人调查，参加有关会议方式进行审计，并取得证明材料。
适用语境与选择办理
-/
def check_b8b5bce993c6_39 : Rule :=
  ⟨"审计人员", "审计人员", "", "通过审查会计凭证、会计账簿、会计报表，查阅与审计事项有关的文件、资料，检查现金、实物、有价证券，向有关单位和个人调查，参加有关会议方式进行审计，并取得证明材料", .choice⟩
theorem rule_b8b5bce993c6_39 (e : Evidence) :
    review check_b8b5bce993c6_39 e = outcome check_b8b5bce993c6_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_b8b5bce993c6_39.context = .yes ∧ e.party check_b8b5bce993c6_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b8b5bce993c6_39.action = .yes ∧ qualification check_b8b5bce993c6_39 e = .yes :=
  review_iff check_b8b5bce993c6_39 e
example : tests check_b8b5bce993c6_39 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《黑龙江省审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284041927fc2
原文节选
第四十一条（节选）　有关部门和单位应当自接到审计建议书之日起30日内，将处理、处罚情况书面报告审计机关。
适用语境与履行义务
-/
def check_b8b5bce993c6_41 : Rule :=
  ⟨"有关部门和单位", "有关部门和单位", "", "自接到审计建议书之日起30日内，将处理、处罚情况书面报告审计机关", .duty⟩
theorem rule_b8b5bce993c6_41 (e : Evidence) :
    review check_b8b5bce993c6_41 e = outcome check_b8b5bce993c6_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_b8b5bce993c6_41.context = .yes ∧ e.party check_b8b5bce993c6_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b8b5bce993c6_41.action = .yes ∧ qualification check_b8b5bce993c6_41 e = .yes :=
  review_iff check_b8b5bce993c6_41 e
example : tests check_b8b5bce993c6_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省文明单位建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816e7327db016e7d668ee8101e
原文节选
第三十条（节选）　文明单位由命名机关颁发奖牌和光荣册，制作奖牌和光荣册的经费应当列入命名机关同级财政预算。
适用语境与履行义务
-/
def check_199f3cada03f_30 : Rule :=
  ⟨"文明单位由命名机关颁发奖牌和光荣册", "制作奖牌和光荣册的经费", "", "列入命名机关同级财政预算", .duty⟩
theorem rule_199f3cada03f_30 (e : Evidence) :
    review check_199f3cada03f_30 e = outcome check_199f3cada03f_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_199f3cada03f_30.context = .yes ∧ e.party check_199f3cada03f_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_199f3cada03f_30.action = .yes ∧ qualification check_199f3cada03f_30 e = .yes :=
  review_iff check_199f3cada03f_30 e
example : tests check_199f3cada03f_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省文物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0b4bd310b09
原文节选
第十六条（节选）　试掘面积不得超过国家规定。
适用语境与禁止行为
-/
def check_68dcd8146f67_16 : Rule :=
  ⟨"试掘面积", "试掘面积", "", "超过国家规定", .ban⟩
theorem rule_68dcd8146f67_16 (e : Evidence) :
    review check_68dcd8146f67_16 e = outcome check_68dcd8146f67_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_68dcd8146f67_16.context = .yes ∧ e.party check_68dcd8146f67_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_68dcd8146f67_16.action = .yes ∧ qualification check_68dcd8146f67_16 e = .yes :=
  review_iff check_68dcd8146f67_16 e
example : tests check_68dcd8146f67_16 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《黑龙江省文物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0b4bd310b09
原文节选
第十七条（节选）　一切考古发掘必须按《中华人民共和国文物保护法》和文物管理机构的要求履行报批手续。
适用语境与履行义务
-/
def check_68dcd8146f67_17 : Rule :=
  ⟨"一切考古发掘", "一切考古发掘", "", "按《中华人民共和国文物保护法》和文物管理机构的要求履行报批手续", .duty⟩
theorem rule_68dcd8146f67_17 (e : Evidence) :
    review check_68dcd8146f67_17 e = outcome check_68dcd8146f67_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_68dcd8146f67_17.context = .yes ∧ e.party check_68dcd8146f67_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_68dcd8146f67_17.action = .yes ∧ qualification check_68dcd8146f67_17 e = .yes :=
  review_iff check_68dcd8146f67_17 e
example : tests check_68dcd8146f67_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省文物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0b4bd310b09
原文节选
第二十五条（节选）　未经批准，任何单位个人不得调用文物。
适用语境与禁止行为
-/
def check_68dcd8146f67_25 : Rule :=
  ⟨"未经批准", "任何单位个人", "", "调用文物", .ban⟩
theorem rule_68dcd8146f67_25 (e : Evidence) :
    review check_68dcd8146f67_25 e = outcome check_68dcd8146f67_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_68dcd8146f67_25.context = .yes ∧ e.party check_68dcd8146f67_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_68dcd8146f67_25.action = .yes ∧ qualification check_68dcd8146f67_25 e = .yes :=
  review_iff check_68dcd8146f67_25 e
example : tests check_68dcd8146f67_25 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《黑龙江省文物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0b4bd310b09
原文节选
第三十一条（节选）　馆藏文物的复制，按文物的级别由省文物管理机构指定的单位进行，其他单位不得复制。
适用语境与禁止行为
-/
def check_68dcd8146f67_31 : Rule :=
  ⟨"馆藏文物的复制，按文物的级别由省文物管理机构指定的单位进行", "其他单位", "", "复制", .ban⟩
theorem rule_68dcd8146f67_31 (e : Evidence) :
    review check_68dcd8146f67_31 e = outcome check_68dcd8146f67_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_68dcd8146f67_31.context = .yes ∧ e.party check_68dcd8146f67_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_68dcd8146f67_31.action = .yes ∧ qualification check_68dcd8146f67_31 e = .yes :=
  review_iff check_68dcd8146f67_31 e
example : tests check_68dcd8146f67_31 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《黑龙江省民族乡条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e39064492
原文节选
第二十五条（节选）　为民族乡所设的专项资金和临时性补助专款，任何部门不得扣减、截留、挪用。
适用语境与禁止行为
-/
def check_8d80eb2d91e9_25 : Rule :=
  ⟨"为民族乡所设的专项资金和临时性补助专款", "任何部门", "", "扣减、截留、挪用", .ban⟩
theorem rule_8d80eb2d91e9_25 (e : Evidence) :
    review check_8d80eb2d91e9_25 e = outcome check_8d80eb2d91e9_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_8d80eb2d91e9_25.context = .yes ∧ e.party check_8d80eb2d91e9_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8d80eb2d91e9_25.action = .yes ∧ qualification check_8d80eb2d91e9_25 e = .yes :=
  review_iff check_8d80eb2d91e9_25 e
example : tests check_8d80eb2d91e9_25 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《黑龙江省民族教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842ce4a0249
原文节选
第二条（节选）　发展民族教育事业应当坚持贯彻执行党和国家教育方针同民族政策相结合的原则。
适用语境与履行义务
-/
def check_a82d1d841bfd_2 : Rule :=
  ⟨"发展民族教育事业", "发展民族教育事业", "", "坚持贯彻执行党和国家教育方针同民族政策相结合的原则", .duty⟩
theorem rule_a82d1d841bfd_2 (e : Evidence) :
    review check_a82d1d841bfd_2 e = outcome check_a82d1d841bfd_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_a82d1d841bfd_2.context = .yes ∧ e.party check_a82d1d841bfd_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a82d1d841bfd_2.action = .yes ∧ qualification check_a82d1d841bfd_2 e = .yes :=
  review_iff check_a82d1d841bfd_2 e
example : tests check_a82d1d841bfd_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省民族教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842ce4a0249
原文节选
第三条（节选）　坚持教育与宗教相分离的原则，任何组织和个人不得利用宗教妨碍民族学校的教育教学。
适用语境与禁止行为
-/
def check_a82d1d841bfd_3 : Rule :=
  ⟨"坚持教育与宗教相分离的原则", "任何组织和个人", "", "利用宗教妨碍民族学校的教育教学", .ban⟩
theorem rule_a82d1d841bfd_3 (e : Evidence) :
    review check_a82d1d841bfd_3 e = outcome check_a82d1d841bfd_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_a82d1d841bfd_3.context = .yes ∧ e.party check_a82d1d841bfd_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a82d1d841bfd_3.action = .yes ∧ qualification check_a82d1d841bfd_3 e = .yes :=
  review_iff check_a82d1d841bfd_3 e
example : tests check_a82d1d841bfd_3 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《黑龙江省民族教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842ce4a0249
原文节选
第十六条（节选）　民族学校所在地方的教师进修院校应当加强民族教研工作。
适用语境与履行义务
-/
def check_a82d1d841bfd_16 : Rule :=
  ⟨"民族学校所在地方的教师进修院校", "民族学校所在地方的教师进修院校", "", "加强民族教研工作", .duty⟩
theorem rule_a82d1d841bfd_16 (e : Evidence) :
    review check_a82d1d841bfd_16 e = outcome check_a82d1d841bfd_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_a82d1d841bfd_16.context = .yes ∧ e.party check_a82d1d841bfd_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a82d1d841bfd_16.action = .yes ∧ qualification check_a82d1d841bfd_16 e = .yes :=
  review_iff check_a82d1d841bfd_16 e
example : tests check_a82d1d841bfd_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省民族教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842ce4a0249
原文节选
第二十条（节选）　人力资源社会保障行政部门、教育行政部门在评聘教师专业技术职务、评定特级教师、优秀教师、骨干教师、学科带头人时，应当对民族学校适当增加数额。
适用语境与履行义务
-/
def check_a82d1d841bfd_20 : Rule :=
  ⟨"人力资源社会保障行政部门、教育行政部门在评聘教师专业技术职务、评定特级教师、优秀教师、骨干教师、学科带头人时", "人力资源社会保障行政部门、教育行政部门在评聘教师专业技术职务、评定特级教师、优秀教师、骨干教师、学科带头人时", "", "对民族学校适当增加数额", .duty⟩
theorem rule_a82d1d841bfd_20 (e : Evidence) :
    review check_a82d1d841bfd_20 e = outcome check_a82d1d841bfd_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_a82d1d841bfd_20.context = .yes ∧ e.party check_a82d1d841bfd_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a82d1d841bfd_20.action = .yes ∧ qualification check_a82d1d841bfd_20 e = .yes :=
  review_iff check_a82d1d841bfd_20 e
example : tests check_a82d1d841bfd_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省民族教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842ce4a0249
原文节选
第二十四条（节选）　县级以上人民政府在安排教育经费时，应当充分考虑民族教育特点，对民族学校优先安排并给予适当照顾。
适用语境与履行义务
-/
def check_a82d1d841bfd_24 : Rule :=
  ⟨"县级以上人民政府在安排教育经费时", "县级以上人民政府在安排教育经费时", "", "充分考虑民族教育特点，对民族学校优先安排并给予适当照顾", .duty⟩
theorem rule_a82d1d841bfd_24 (e : Evidence) :
    review check_a82d1d841bfd_24 e = outcome check_a82d1d841bfd_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_a82d1d841bfd_24.context = .yes ∧ e.party check_a82d1d841bfd_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a82d1d841bfd_24.action = .yes ∧ qualification check_a82d1d841bfd_24 e = .yes :=
  review_iff check_a82d1d841bfd_24 e
example : tests check_a82d1d841bfd_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4b027a33faa
原文节选
第四条（节选）　气象灾害防御工作应当坚持以人为本、统筹规划、预防为主、防治结合、分类指导、分级负责的原则。
适用语境与履行义务
-/
def check_4d08e0b01843_4 : Rule :=
  ⟨"气象灾害防御工作", "气象灾害防御工作", "", "坚持以人为本、统筹规划、预防为主、防治结合、分类指导、分级负责的原则", .duty⟩
theorem rule_4d08e0b01843_4 (e : Evidence) :
    review check_4d08e0b01843_4 e = outcome check_4d08e0b01843_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_4d08e0b01843_4.context = .yes ∧ e.party check_4d08e0b01843_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4d08e0b01843_4.action = .yes ∧ qualification check_4d08e0b01843_4 e = .yes :=
  review_iff check_4d08e0b01843_4 e
example : tests check_4d08e0b01843_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4b027a33faa
原文节选
第十二条（节选）　灾害性天气可能引发气象衍生灾害的，有关主管部门应当按国家有关规定发布。
适用语境与履行义务
-/
def check_4d08e0b01843_12 : Rule :=
  ⟨"灾害性天气可能引发气象衍生灾害的", "有关主管部门", "", "按国家有关规定发布", .duty⟩
theorem rule_4d08e0b01843_12 (e : Evidence) :
    review check_4d08e0b01843_12 e = outcome check_4d08e0b01843_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_4d08e0b01843_12.context = .yes ∧ e.party check_4d08e0b01843_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4d08e0b01843_12.action = .yes ∧ qualification check_4d08e0b01843_12 e = .yes :=
  review_iff check_4d08e0b01843_12 e
example : tests check_4d08e0b01843_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4b027a33faa
原文节选
第十八条（节选）　县级以上气象主管机构所属气象台（站）应当建立气候监测、分析和评价业务系统，开展气候变暖及其引发的极端天气气候事件对水资源、粮食生产、生态环境等的影响评估和应对措施研究，及时发布气候状况公报，提供防御气象灾害依据。
适用语境与履行义务
-/
def check_4d08e0b01843_18 : Rule :=
  ⟨"县级以上气象主管机构所属气象台（站）", "县级以上气象主管机构所属气象台（站）", "", "建立气候监测、分析和评价业务系统，开展气候变暖及其引发的极端天气气候事件对水资源、粮食生产、生态环境等的影响评估和应对措施研究，及时发布气候状况公报，提供防御气象灾害依据", .duty⟩
theorem rule_4d08e0b01843_18 (e : Evidence) :
    review check_4d08e0b01843_18 e = outcome check_4d08e0b01843_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_4d08e0b01843_18.context = .yes ∧ e.party check_4d08e0b01843_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4d08e0b01843_18.action = .yes ∧ qualification check_4d08e0b01843_18 e = .yes :=
  review_iff check_4d08e0b01843_18 e
example : tests check_4d08e0b01843_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4b027a33faa
原文节选
第二十五条（节选）　气象灾害发生地的公民、法人和其他组织，可以依照省人民政府批准发布的防御指南，自主选择适当的防御措施避险。
适用语境与选择办理
-/
def check_4d08e0b01843_25 : Rule :=
  ⟨"气象灾害发生地的公民、法人和其他组织", "气象灾害发生地的公民、法人和其他组织", "", "依照省人民政府批准发布的防御指南，自主选择适当的防御措施避险", .choice⟩
theorem rule_4d08e0b01843_25 (e : Evidence) :
    review check_4d08e0b01843_25 e = outcome check_4d08e0b01843_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_4d08e0b01843_25.context = .yes ∧ e.party check_4d08e0b01843_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4d08e0b01843_25.action = .yes ∧ qualification check_4d08e0b01843_25 e = .yes :=
  review_iff check_4d08e0b01843_25 e
example : tests check_4d08e0b01843_25 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《黑龙江省汉语言文字应用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cf0080bb4
原文节选
第四条（节选）　凡本省行政区域内一切组织和个人，在执行公务或在公共场合的正式活动中使用汉语言文字时，应当遵守本条例。
适用语境与履行义务
-/
def check_eb04d6a5d824_4 : Rule :=
  ⟨"凡本省行政区域内一切组织和个人，在执行公务或在公共场合的正式活动中使用汉语言文字时", "凡本省行政区域内一切组织和个人，在执行公务或在公共场合的正式活动中使用汉语言文字时", "", "遵守本条例", .duty⟩
theorem rule_eb04d6a5d824_4 (e : Evidence) :
    review check_eb04d6a5d824_4 e = outcome check_eb04d6a5d824_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_eb04d6a5d824_4.context = .yes ∧ e.party check_eb04d6a5d824_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eb04d6a5d824_4.action = .yes ∧ qualification check_eb04d6a5d824_4 e = .yes :=
  review_iff check_eb04d6a5d824_4 e
example : tests check_eb04d6a5d824_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省汉语言文字应用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cf0080bb4
原文节选
第八条（节选）　国家机关、人民团体、企业事业组织的工作人员，在执行公务或在公共场合的正式活动中，应当以普通话和规范汉字为工作用语用字。
适用语境与履行义务
-/
def check_eb04d6a5d824_8 : Rule :=
  ⟨"国家机关、人民团体、企业事业组织的工作人员，在执行公务或在公共场合的正式活动中", "国家机关、人民团体、企业事业组织的工作人员，在执行公务或在公共场合的正式活动中", "", "以普通话和规范汉字为工作用语用字", .duty⟩
theorem rule_eb04d6a5d824_8 (e : Evidence) :
    review check_eb04d6a5d824_8 e = outcome check_eb04d6a5d824_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_eb04d6a5d824_8.context = .yes ∧ e.party check_eb04d6a5d824_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eb04d6a5d824_8.action = .yes ∧ qualification check_eb04d6a5d824_8 e = .yes :=
  review_iff check_eb04d6a5d824_8 e
example : tests check_eb04d6a5d824_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省汉语言文字应用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cf0080bb4
原文节选
第二十条（节选）　民族自治地方各级国家机关公务人员，在执行公务或在公共场合的正式活动中，使用汉语言文字时，应当使用普通话和规范汉字。
适用语境与履行义务
-/
def check_eb04d6a5d824_20 : Rule :=
  ⟨"民族自治地方各级国家机关公务人员，在执行公务或在公共场合的正式活动中，使用汉语言文字时", "民族自治地方各级国家机关公务人员，在执行公务或在公共场合的正式活动中，使用汉语言文字时", "", "使用普通话和规范汉字", .duty⟩
theorem rule_eb04d6a5d824_20 (e : Evidence) :
    review check_eb04d6a5d824_20 e = outcome check_eb04d6a5d824_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_eb04d6a5d824_20.context = .yes ∧ e.party check_eb04d6a5d824_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eb04d6a5d824_20.action = .yes ∧ qualification check_eb04d6a5d824_20 e = .yes :=
  review_iff check_eb04d6a5d824_20 e
example : tests check_eb04d6a5d824_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省汉语言文字应用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cf0080bb4
原文节选
第二十二条（节选）　民族自治地方的新闻出版、广播影视及公共服务行业，使用汉语言文字时，应当使用普通话和规范汉字。
适用语境与履行义务
-/
def check_eb04d6a5d824_22 : Rule :=
  ⟨"民族自治地方的新闻出版、广播影视及公共服务行业，使用汉语言文字时", "民族自治地方的新闻出版、广播影视及公共服务行业，使用汉语言文字时", "", "使用普通话和规范汉字", .duty⟩
theorem rule_eb04d6a5d824_22 (e : Evidence) :
    review check_eb04d6a5d824_22 e = outcome check_eb04d6a5d824_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_eb04d6a5d824_22.context = .yes ∧ e.party check_eb04d6a5d824_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eb04d6a5d824_22.action = .yes ∧ qualification check_eb04d6a5d824_22 e = .yes :=
  review_iff check_eb04d6a5d824_22 e
example : tests check_eb04d6a5d824_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省涉案物价格鉴证条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed499ebb83e34
原文节选
第十六条（节选）　对重大或者疑难的价格鉴证项目，应当经价格鉴证机构集体审议后作出鉴证结论。
适用语境与履行义务
-/
def check_70c73e77f330_16 : Rule :=
  ⟨"对重大或者疑难的价格鉴证项目", "对重大或者疑难的价格鉴证项目", "", "经价格鉴证机构集体审议后作出鉴证结论", .duty⟩
theorem rule_70c73e77f330_16 (e : Evidence) :
    review check_70c73e77f330_16 e = outcome check_70c73e77f330_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_70c73e77f330_16.context = .yes ∧ e.party check_70c73e77f330_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_70c73e77f330_16.action = .yes ∧ qualification check_70c73e77f330_16 e = .yes :=
  review_iff check_70c73e77f330_16 e
example : tests check_70c73e77f330_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省涉案物价格鉴证条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed499ebb83e34
原文节选
第二十一条（节选）　对无形资产、文物、邮品、字画，贵重金属、珠宝及其制品以及其他特殊财物进行价格鉴证时，价格鉴证机构可以聘请有关专业人员参加价格鉴证。
适用语境与选择办理
-/
def check_70c73e77f330_21 : Rule :=
  ⟨"对无形资产、文物、邮品、字画，贵重金属、珠宝及其制品以及其他特殊财物进行价格鉴证时", "价格鉴证机构", "", "聘请有关专业人员参加价格鉴证", .choice⟩
theorem rule_70c73e77f330_21 (e : Evidence) :
    review check_70c73e77f330_21 e = outcome check_70c73e77f330_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_70c73e77f330_21.context = .yes ∧ e.party check_70c73e77f330_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_70c73e77f330_21.action = .yes ∧ qualification check_70c73e77f330_21 e = .yes :=
  review_iff check_70c73e77f330_21 e
example : tests check_70c73e77f330_21 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《黑龙江省献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec070c2f87d04
原文节选
第十一条（节选）　经省卫生和计划生育行政部门批准，边远的垦区、林区可以设立相应的采供血机构，负责区域内的采供血工作。
适用语境与选择办理
-/
def check_0bad8bc0616e_11 : Rule :=
  ⟨"经省卫生和计划生育行政部门批准", "边远的垦区、林区", "", "设立相应的采供血机构，负责区域内的采供血工作", .choice⟩
theorem rule_0bad8bc0616e_11 (e : Evidence) :
    review check_0bad8bc0616e_11 e = outcome check_0bad8bc0616e_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_0bad8bc0616e_11.context = .yes ∧ e.party check_0bad8bc0616e_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0bad8bc0616e_11.action = .yes ∧ qualification check_0bad8bc0616e_11 e = .yes :=
  review_iff check_0bad8bc0616e_11 e
example : tests check_0bad8bc0616e_11 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《黑龙江省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4d260c94293
原文节选
第十五条（节选）　超越房屋等建筑物、构筑物的物体高度或者周边延伸出的物体长度必须符合安全距离的要求。
适用语境与履行义务
-/
def check_6609f2a8cf6b_15 : Rule :=
  ⟨"超越房屋等建筑物、构筑物的物体高度或者周边延伸出的物体长度", "超越房屋等建筑物、构筑物的物体高度或者周边延伸出的物体长度", "", "符合安全距离的要求", .duty⟩
theorem rule_6609f2a8cf6b_15 (e : Evidence) :
    review check_6609f2a8cf6b_15 e = outcome check_6609f2a8cf6b_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_6609f2a8cf6b_15.context = .yes ∧ e.party check_6609f2a8cf6b_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6609f2a8cf6b_15.action = .yes ∧ qualification check_6609f2a8cf6b_15 e = .yes :=
  review_iff check_6609f2a8cf6b_15 e
example : tests check_6609f2a8cf6b_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6928c25b7
原文节选
第五条（节选）　科协应当开展科学技术学术交流，开展科学技术普及工作，发展国际民间学术交流与科学技术合作。
适用语境与履行义务
-/
def check_c65493e8105c_5 : Rule :=
  ⟨"科协", "科协", "", "开展科学技术学术交流，开展科学技术普及工作，发展国际民间学术交流与科学技术合作", .duty⟩
theorem rule_c65493e8105c_5 (e : Evidence) :
    review check_c65493e8105c_5 e = outcome check_c65493e8105c_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_c65493e8105c_5.context = .yes ∧ e.party check_c65493e8105c_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c65493e8105c_5.action = .yes ∧ qualification check_c65493e8105c_5 e = .yes :=
  review_iff check_c65493e8105c_5 e
example : tests check_c65493e8105c_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6928c25b7
原文节选
第九条（节选）　科协应当坚持民主办会的原则，依照科协章程独立自主地开展工作，管理内部事务。
适用语境与履行义务
-/
def check_c65493e8105c_9 : Rule :=
  ⟨"科协", "科协", "", "坚持民主办会的原则，依照科协章程独立自主地开展工作，管理内部事务", .duty⟩
theorem rule_c65493e8105c_9 (e : Evidence) :
    review check_c65493e8105c_9 e = outcome check_c65493e8105c_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_c65493e8105c_9.context = .yes ∧ e.party check_c65493e8105c_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c65493e8105c_9.action = .yes ∧ qualification check_c65493e8105c_9 e = .yes :=
  review_iff check_c65493e8105c_9 e
example : tests check_c65493e8105c_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6928c25b7
原文节选
第十三条（节选）　县、乡科协应当对其进行业务指导。
适用语境与履行义务
-/
def check_c65493e8105c_13 : Rule :=
  ⟨"县、乡科协", "县、乡科协", "", "对其进行业务指导", .duty⟩
theorem rule_c65493e8105c_13 (e : Evidence) :
    review check_c65493e8105c_13 e = outcome check_c65493e8105c_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_c65493e8105c_13.context = .yes ∧ e.party check_c65493e8105c_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c65493e8105c_13.action = .yes ∧ qualification check_c65493e8105c_13 e = .yes :=
  review_iff check_c65493e8105c_13 e
example : tests check_c65493e8105c_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6928c25b7
原文节选
第二十条（节选）　科协的经费支出应当执行国家有关规定，主要用于科协章程所规定的各项业务活动和事业发展，并接受人民政府有关部门的审计、检查和监督。
适用语境与履行义务
-/
def check_c65493e8105c_20 : Rule :=
  ⟨"科协的经费支出", "科协的经费支出", "", "执行国家有关规定，主要用于科协章程所规定的各项业务活动和事业发展，并接受人民政府有关部门的审计、检查和监督", .duty⟩
theorem rule_c65493e8105c_20 (e : Evidence) :
    review check_c65493e8105c_20 e = outcome check_c65493e8105c_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_c65493e8105c_20.context = .yes ∧ e.party check_c65493e8105c_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c65493e8105c_20.action = .yes ∧ qualification check_c65493e8105c_20 e = .yes :=
  review_iff check_c65493e8105c_20 e
example : tests check_c65493e8105c_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省绿色食品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d263ae08c23b8
原文节选
第七条（节选）　生产、经营绿色食品的单位和个人，应当依法取得绿色食品标志的使用权。
限定方式与履行义务
-/
def check_b37d833d52df_7 : Rule :=
  ⟨"生产、经营绿色食品的单位和个人", "生产、经营绿色食品的单位和个人", "依法", "取得绿色食品标志的使用权", .duty⟩
theorem rule_b37d833d52df_7 (e : Evidence) :
    review check_b37d833d52df_7 e = outcome check_b37d833d52df_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_b37d833d52df_7.context = .yes ∧ e.party check_b37d833d52df_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b37d833d52df_7.action = .yes ∧ qualification check_b37d833d52df_7 e = .yes :=
  review_iff check_b37d833d52df_7 e
example : tests check_b37d833d52df_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《黑龙江省绿色食品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d263ae08c23b8
原文节选
第十八条（节选）　省人民政府农业农村行政主管部门，应当适时推介用于绿色食品生产的生产资料。
限定方式与履行义务
-/
def check_b37d833d52df_18 : Rule :=
  ⟨"省人民政府农业农村行政主管部门", "省人民政府农业农村行政主管部门", "适时", "推介用于绿色食品生产的生产资料", .duty⟩
theorem rule_b37d833d52df_18 (e : Evidence) :
    review check_b37d833d52df_18 e = outcome check_b37d833d52df_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_b37d833d52df_18.context = .yes ∧ e.party check_b37d833d52df_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b37d833d52df_18.action = .yes ∧ qualification check_b37d833d52df_18 e = .yes :=
  review_iff check_b37d833d52df_18 e
example : tests check_b37d833d52df_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《黑龙江省绿色食品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d263ae08c23b8
原文节选
第四十二条（节选）　绿色食品标志使用权受到不法侵害，造成损失的，绿色食品标志使用权人可以向侵害人提出赔偿要求。
适用语境与选择办理
-/
def check_b37d833d52df_42 : Rule :=
  ⟨"绿色食品标志使用权受到不法侵害，造成损失的", "绿色食品标志使用权人", "", "向侵害人提出赔偿要求", .choice⟩
theorem rule_b37d833d52df_42 (e : Evidence) :
    review check_b37d833d52df_42 e = outcome check_b37d833d52df_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_b37d833d52df_42.context = .yes ∧ e.party check_b37d833d52df_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b37d833d52df_42.action = .yes ∧ qualification check_b37d833d52df_42 e = .yes :=
  review_iff check_b37d833d52df_42 e
example : tests check_b37d833d52df_42 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《黑龙江省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48a81303d32
原文节选
第五条（节选）　各级人民政府对本行政区域内的职业教育工作实行统一领导，应当将职业教育摆在与普通教育同等重要的地位，纳入本地区经济和社会发展规划。
适用语境与履行义务
-/
def check_98b9df1fa250_5 : Rule :=
  ⟨"各级人民政府对本行政区域内的职业教育工作实行统一领导", "各级人民政府对本行政区域内的职业教育工作实行统一领导", "", "将职业教育摆在与普通教育同等重要的地位，纳入本地区经济和社会发展规划", .duty⟩
theorem rule_98b9df1fa250_5 (e : Evidence) :
    review check_98b9df1fa250_5 e = outcome check_98b9df1fa250_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_98b9df1fa250_5.context = .yes ∧ e.party check_98b9df1fa250_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_98b9df1fa250_5.action = .yes ∧ qualification check_98b9df1fa250_5 e = .yes :=
  review_iff check_98b9df1fa250_5 e
example : tests check_98b9df1fa250_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48a81303d32
原文节选
第三十条（节选）　各级人民政府用于举办职业学校和职业培训机构的财政性经费应当逐步增长。
适用语境与履行义务
-/
def check_98b9df1fa250_30 : Rule :=
  ⟨"各级人民政府用于举办职业学校和职业培训机构的财政性经费", "各级人民政府用于举办职业学校和职业培训机构的财政性经费", "", "逐步增长", .duty⟩
theorem rule_98b9df1fa250_30 (e : Evidence) :
    review check_98b9df1fa250_30 e = outcome check_98b9df1fa250_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_98b9df1fa250_30.context = .yes ∧ e.party check_98b9df1fa250_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_98b9df1fa250_30.action = .yes ∧ qualification check_98b9df1fa250_30 e = .yes :=
  review_iff check_98b9df1fa250_30 e
example : tests check_98b9df1fa250_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48a81303d32
原文节选
第三十六条（节选）　对家庭确有困难的学生，可以减免学费和杂费。
适用语境与选择办理
-/
def check_98b9df1fa250_36 : Rule :=
  ⟨"对家庭确有困难的学生", "对家庭确有困难的学生", "", "减免学费和杂费", .choice⟩
theorem rule_98b9df1fa250_36 (e : Evidence) :
    review check_98b9df1fa250_36 e = outcome check_98b9df1fa250_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_98b9df1fa250_36.context = .yes ∧ e.party check_98b9df1fa250_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_98b9df1fa250_36.action = .yes ∧ qualification check_98b9df1fa250_36 e = .yes :=
  review_iff check_98b9df1fa250_36 e
example : tests check_98b9df1fa250_36 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《黑龙江省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48a81303d32
原文节选
第三十七条（节选）　各级人民政府在安排国家和省有关教师培训的专项经费时，应当将职业教育教师培训与普通教育教师培训同等对待。
适用语境与履行义务
-/
def check_98b9df1fa250_37 : Rule :=
  ⟨"各级人民政府在安排国家和省有关教师培训的专项经费时", "各级人民政府在安排国家和省有关教师培训的专项经费时", "", "将职业教育教师培训与普通教育教师培训同等对待", .duty⟩
theorem rule_98b9df1fa250_37 (e : Evidence) :
    review check_98b9df1fa250_37 e = outcome check_98b9df1fa250_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_98b9df1fa250_37.context = .yes ∧ e.party check_98b9df1fa250_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_98b9df1fa250_37.action = .yes ∧ qualification check_98b9df1fa250_37 e = .yes :=
  review_iff check_98b9df1fa250_37 e
example : tests check_98b9df1fa250_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48a81303d32
原文节选
第四十条（节选）　各级人民政府及其有关行政部门，对在职业教育工作中做出显著成绩的单位和个人应当予以表彰和奖励。
适用语境与履行义务
-/
def check_98b9df1fa250_40 : Rule :=
  ⟨"各级人民政府及其有关行政部门", "对在职业教育工作中做出显著成绩的单位和个人", "", "予以表彰和奖励", .duty⟩
theorem rule_98b9df1fa250_40 (e : Evidence) :
    review check_98b9df1fa250_40 e = outcome check_98b9df1fa250_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_98b9df1fa250_40.context = .yes ∧ e.party check_98b9df1fa250_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_98b9df1fa250_40.action = .yes ∧ qualification check_98b9df1fa250_40 e = .yes :=
  review_iff check_98b9df1fa250_40 e
example : tests check_98b9df1fa250_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省边境经济合作区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d851121748
原文节选
第三条（节选）　合作区应当加速完善基础设施建设，引进国内外资金、技术、设备、人才，发展开放型经济，保障经济快速、高效、健康发展。
适用语境与履行义务
-/
def check_dbb87c3a9025_3 : Rule :=
  ⟨"合作区", "合作区", "", "加速完善基础设施建设，引进国内外资金、技术、设备、人才，发展开放型经济，保障经济快速、高效、健康发展", .duty⟩
theorem rule_dbb87c3a9025_3 (e : Evidence) :
    review check_dbb87c3a9025_3 e = outcome check_dbb87c3a9025_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_dbb87c3a9025_3.context = .yes ∧ e.party check_dbb87c3a9025_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dbb87c3a9025_3.action = .yes ∧ qualification check_dbb87c3a9025_3 e = .yes :=
  review_iff check_dbb87c3a9025_3 e
example : tests check_dbb87c3a9025_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省边境经济合作区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d851121748
原文节选
第九条（节选）　合作区内可以设立律师事务所、注册会计师事务所、审计事务所、资产评估事务所，以及其他咨询、服务机构。
适用语境与选择办理
-/
def check_dbb87c3a9025_9 : Rule :=
  ⟨"合作区内", "合作区内", "", "设立律师事务所、注册会计师事务所、审计事务所、资产评估事务所，以及其他咨询、服务机构", .choice⟩
theorem rule_dbb87c3a9025_9 (e : Evidence) :
    review check_dbb87c3a9025_9 e = outcome check_dbb87c3a9025_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_dbb87c3a9025_9.context = .yes ∧ e.party check_dbb87c3a9025_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dbb87c3a9025_9.action = .yes ∧ qualification check_dbb87c3a9025_9 e = .yes :=
  review_iff check_dbb87c3a9025_9 e
example : tests check_dbb87c3a9025_9 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《黑龙江省边境经济合作区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d851121748
原文节选
第十八条（节选）　合作区内的企业依法自主经营，自负盈亏，企业资产可以依法转让。
限定方式与选择办理
-/
def check_dbb87c3a9025_18 : Rule :=
  ⟨"合作区内的企业依法自主经营，自负盈亏", "企业资产", "依法", "转让", .choice⟩
theorem rule_dbb87c3a9025_18 (e : Evidence) :
    review check_dbb87c3a9025_18 e = outcome check_dbb87c3a9025_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_dbb87c3a9025_18.context = .yes ∧ e.party check_dbb87c3a9025_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dbb87c3a9025_18.action = .yes ∧ qualification check_dbb87c3a9025_18 e = .yes :=
  review_iff check_dbb87c3a9025_18 e
example : tests check_dbb87c3a9025_18 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

/- 《黑龙江省边境经济合作区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d851121748
原文节选
第二十五条（节选）　合作区内的企业、事业单位的职工有权依法成立工会组织，开展工会活动。
适用语境与行使权利
-/
def check_dbb87c3a9025_25 : Rule :=
  ⟨"合作区内的企业、事业单位的职工", "合作区内的企业、事业单位的职工", "", "依法成立工会组织，开展工会活动", .right⟩
theorem rule_dbb87c3a9025_25 (e : Evidence) :
    review check_dbb87c3a9025_25 e = outcome check_dbb87c3a9025_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_dbb87c3a9025_25.context = .yes ∧ e.party check_dbb87c3a9025_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dbb87c3a9025_25.action = .yes ∧ qualification check_dbb87c3a9025_25 e = .yes :=
  review_iff check_dbb87c3a9025_25 e
example : tests check_dbb87c3a9025_25 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《黑龙江省遗体和眼角膜捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2a21a3280
原文节选
第四条（节选）　捐献人的意思表示应当真实、明确。
适用语境与履行义务
-/
def check_2890d68474e8_4 : Rule :=
  ⟨"捐献人的意思表示", "捐献人的意思表示", "", "真实、明确", .duty⟩
theorem rule_2890d68474e8_4 (e : Evidence) :
    review check_2890d68474e8_4 e = outcome check_2890d68474e8_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_2890d68474e8_4.context = .yes ∧ e.party check_2890d68474e8_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2890d68474e8_4.action = .yes ∧ qualification check_2890d68474e8_4 e = .yes :=
  review_iff check_2890d68474e8_4 e
example : tests check_2890d68474e8_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省遗体和眼角膜捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2a21a3280
原文节选
第六条（节选）　广播、电视、报刊、网络等媒体应当开展遗体和眼角膜捐献工作的公益性宣传。
适用语境与履行义务
-/
def check_2890d68474e8_6 : Rule :=
  ⟨"广播、电视、报刊、网络等媒体", "广播、电视、报刊、网络等媒体", "", "开展遗体和眼角膜捐献工作的公益性宣传", .duty⟩
theorem rule_2890d68474e8_6 (e : Evidence) :
    review check_2890d68474e8_6 e = outcome check_2890d68474e8_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_2890d68474e8_6.context = .yes ∧ e.party check_2890d68474e8_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2890d68474e8_6.action = .yes ∧ qualification check_2890d68474e8_6 e = .yes :=
  review_iff check_2890d68474e8_6 e
example : tests check_2890d68474e8_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省遗体和眼角膜捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2a21a3280
原文节选
第九条（节选）　具有完全民事行为能力的自然人可以捐献遗体和眼角膜。
适用语境与选择办理
-/
def check_2890d68474e8_9 : Rule :=
  ⟨"具有完全民事行为能力的自然人", "具有完全民事行为能力的自然人", "", "捐献遗体和眼角膜", .choice⟩
theorem rule_2890d68474e8_9 (e : Evidence) :
    review check_2890d68474e8_9 e = outcome check_2890d68474e8_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_2890d68474e8_9.context = .yes ∧ e.party check_2890d68474e8_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2890d68474e8_9.action = .yes ∧ qualification check_2890d68474e8_9 e = .yes :=
  review_iff check_2890d68474e8_9 e
example : tests check_2890d68474e8_9 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《黑龙江省遗体和眼角膜捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2a21a3280
原文节选
第十二条（节选）　办理遗体和眼角膜捐献登记应当填写捐献登记表。
适用语境与履行义务
-/
def check_2890d68474e8_12 : Rule :=
  ⟨"办理遗体和眼角膜捐献登记", "办理遗体和眼角膜捐献登记", "", "填写捐献登记表", .duty⟩
theorem rule_2890d68474e8_12 (e : Evidence) :
    review check_2890d68474e8_12 e = outcome check_2890d68474e8_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_2890d68474e8_12.context = .yes ∧ e.party check_2890d68474e8_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2890d68474e8_12.action = .yes ∧ qualification check_2890d68474e8_12 e = .yes :=
  review_iff check_2890d68474e8_12 e
example : tests check_2890d68474e8_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省遗体和眼角膜捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2a21a3280
原文节选
第十四条（节选）　登记机构登记后，应当向捐献人颁发志愿捐献卡，并在三个工作日内将遗体和眼角膜捐献情况告知接受机构。
适用语境与履行义务
-/
def check_2890d68474e8_14 : Rule :=
  ⟨"登记机构登记后", "登记机构登记后", "", "向捐献人颁发志愿捐献卡，并在三个工作日内将遗体和眼角膜捐献情况告知接受机构", .duty⟩
theorem rule_2890d68474e8_14 (e : Evidence) :
    review check_2890d68474e8_14 e = outcome check_2890d68474e8_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_2890d68474e8_14.context = .yes ∧ e.party check_2890d68474e8_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2890d68474e8_14.action = .yes ∧ qualification check_2890d68474e8_14 e = .yes :=
  review_iff check_2890d68474e8_14 e
example : tests check_2890d68474e8_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省遗体和眼角膜捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2a21a3280
原文节选
第十七条（节选）　捐献人死亡后，捐献执行人应当按照捐献人意思表示和捐献登记表中约定的时限通知接受机构，并持捐献人死亡证明、捐献登记表、志愿捐献卡等资料与接受机构办理遗体或者眼角膜捐献交接手续。
适用语境与履行义务
-/
def check_2890d68474e8_17 : Rule :=
  ⟨"捐献人死亡后", "捐献执行人", "", "按照捐献人意思表示和捐献登记表中约定的时限通知接受机构，并持捐献人死亡证明、捐献登记表、志愿捐献卡等资料与接受机构办理遗体或者眼角膜捐献交接手续", .duty⟩
theorem rule_2890d68474e8_17 (e : Evidence) :
    review check_2890d68474e8_17 e = outcome check_2890d68474e8_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_2890d68474e8_17.context = .yes ∧ e.party check_2890d68474e8_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2890d68474e8_17.action = .yes ∧ qualification check_2890d68474e8_17 e = .yes :=
  review_iff check_2890d68474e8_17 e
example : tests check_2890d68474e8_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省遗体和眼角膜捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2a21a3280
原文节选
第二十条（节选）　接受机构接受遗体或者眼角膜后，应当向捐献执行人出具遗体或者眼角膜捐献证明，并通知登记机构。
适用语境与履行义务
-/
def check_2890d68474e8_20 : Rule :=
  ⟨"接受机构接受遗体或者眼角膜后", "接受机构接受遗体或者眼角膜后", "", "向捐献执行人出具遗体或者眼角膜捐献证明，并通知登记机构", .duty⟩
theorem rule_2890d68474e8_20 (e : Evidence) :
    review check_2890d68474e8_20 e = outcome check_2890d68474e8_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_2890d68474e8_20.context = .yes ∧ e.party check_2890d68474e8_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2890d68474e8_20.action = .yes ∧ qualification check_2890d68474e8_20 e = .yes :=
  review_iff check_2890d68474e8_20 e
example : tests check_2890d68474e8_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
