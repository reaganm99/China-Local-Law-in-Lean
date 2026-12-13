import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《宁波国家高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e82530169c23dc8d86bc8
原文节选
第三十条（节选）　在高新区工作的高科技企业人员出国（境）进行技术考察、技术交流和商务活动，外籍人员来高新区工作，有关部门应当在法律、行政法规规定的范围内简化出入境办理手续。
主语或事项与履行记录
-/
def check_97021d2cfcef_30 : Rule :=
  ⟨"在高新区工作的高科技企业人员出国（境）进行技术考察、技术交流和商务活动，外籍人员来高新区工作，有关部门", .subject, "应当在法律、行政法规规定的范围内简化出入境办理手续"⟩
theorem rule_97021d2cfcef_30 (e : Evidence) :
    review check_97021d2cfcef_30 e = .supports ↔ e.scope check_97021d2cfcef_30.lead = .yes ∧
      e.subject check_97021d2cfcef_30.lead = .yes ∧ frameMatches check_97021d2cfcef_30 e = .yes ∧ e.excepted = .no ∧
      found check_97021d2cfcef_30 e true = true ∧ found check_97021d2cfcef_30 e false = false :=
  support_iff check_97021d2cfcef_30 e
example : tests check_97021d2cfcef_30 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁波市中等职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bf8e32a6c
原文节选
第十六条（节选）　中等职业学校的专业设置，应适应当地经济建设和社会发展对人才的要求。
主语或事项与履行记录
-/
def check_a89cd1c9031c_16 : Rule :=
  ⟨"中等职业学校的专业设置，应适", .subject, "应当地经济建设和社会发展对人才的要求"⟩
theorem rule_a89cd1c9031c_16 (e : Evidence) :
    review check_a89cd1c9031c_16 e = .supports ↔ e.scope check_a89cd1c9031c_16.lead = .yes ∧
      e.subject check_a89cd1c9031c_16.lead = .yes ∧ frameMatches check_a89cd1c9031c_16 e = .yes ∧ e.excepted = .no ∧
      found check_a89cd1c9031c_16 e true = true ∧ found check_a89cd1c9031c_16 e false = false :=
  support_iff check_a89cd1c9031c_16 e
example : tests check_a89cd1c9031c_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁波市停车场规划建设和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cdccd2b3e
原文节选
第十七条（节选）　建设工程配建停车场应当与主体工程同时设计、同时施工、同时交付使用。
主语或事项与履行记录
-/
def check_26dac7a75827_17 : Rule :=
  ⟨"建设工程配建停车场", .subject, "应当与主体工程同时设计、同时施工、同时交付使用"⟩
theorem rule_26dac7a75827_17 (e : Evidence) :
    review check_26dac7a75827_17 e = .supports ↔ e.scope check_26dac7a75827_17.lead = .yes ∧
      e.subject check_26dac7a75827_17.lead = .yes ∧ frameMatches check_26dac7a75827_17 e = .yes ∧ e.excepted = .no ∧
      found check_26dac7a75827_17 e true = true ∧ found check_26dac7a75827_17 e false = false :=
  support_iff check_26dac7a75827_17 e
example : tests check_26dac7a75827_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁波市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aae224b6e7d76
原文节选
第十二条（节选）　区县（市）人民政府、产业园区管理机构应当依照公共体育设施建设专项规划等国土空间规划，在企业集聚地建设公共体育设施，方便职工就近参加健身活动。
主语或事项与履行记录
-/
def check_9278970dc434_12 : Rule :=
  ⟨"区县（市）人民政府、产业园区管理机构", .subject, "应当依照公共体育设施建设专项规划等国土空间规划，在企业集聚地建设公共体育设施，方便职工就近参加健身活动"⟩
theorem rule_9278970dc434_12 (e : Evidence) :
    review check_9278970dc434_12 e = .supports ↔ e.scope check_9278970dc434_12.lead = .yes ∧
      e.subject check_9278970dc434_12.lead = .yes ∧ frameMatches check_9278970dc434_12 e = .yes ∧ e.excepted = .no ∧
      found check_9278970dc434_12 e true = true ∧ found check_9278970dc434_12 e false = false :=
  support_iff check_9278970dc434_12 e
example : tests check_9278970dc434_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁波市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd8ab2eb365df
原文节选
第十五条（节选）　历史文化名城、街区、名镇、名村保护规划的编制应当注重整体保护，保持和延续其传统格局、历史风貌、空间尺度，保护与之相互依存的建（构）筑物、道路、河湖、树木和绿地等物质形态和环境要素。
主语或事项与履行记录
-/
def check_584f3ba643b1_15 : Rule :=
  ⟨"历史文化名城、街区、名镇、名村保护规划的编制", .subject, "应当注重整体保护，保持和延续其传统格局、历史风貌、空间尺度，保护与之相互依存的建（构）筑物、道路、河湖、树木和绿地等物质形态和环境要素"⟩
theorem rule_584f3ba643b1_15 (e : Evidence) :
    review check_584f3ba643b1_15 e = .supports ↔ e.scope check_584f3ba643b1_15.lead = .yes ∧
      e.subject check_584f3ba643b1_15.lead = .yes ∧ frameMatches check_584f3ba643b1_15 e = .yes ∧ e.excepted = .no ∧
      found check_584f3ba643b1_15 e true = true ∧ found check_584f3ba643b1_15 e false = false :=
  support_iff check_584f3ba643b1_15 e
example : tests check_584f3ba643b1_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁波市征收集体所有土地房屋补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9216b9d34d0d
原文节选
第四十一条（节选）　重大设施搬迁损失补偿费应当经符合法律、法规规定条件的评估机构按照重置价结合成新扣除残值进行评估。
主语或事项与履行记录
-/
def check_1c9aab94460e_41 : Rule :=
  ⟨"重大设施搬迁损失补偿费", .subject, "应当经符合法律、法规规定条件的评估机构按照重置价结合成新扣除残值进行评估"⟩
theorem rule_1c9aab94460e_41 (e : Evidence) :
    review check_1c9aab94460e_41 e = .supports ↔ e.scope check_1c9aab94460e_41.lead = .yes ∧
      e.subject check_1c9aab94460e_41.lead = .yes ∧ frameMatches check_1c9aab94460e_41 e = .yes ∧ e.excepted = .no ∧
      found check_1c9aab94460e_41 e true = true ∧ found check_1c9aab94460e_41 e false = false :=
  support_iff check_1c9aab94460e_41 e
example : tests check_1c9aab94460e_41 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁波市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b7d2529f9
原文节选
第十九条（节选）　根据本市历史发展沿革、有关史料记载情况及地下和水下文物分布的状况，市和县（市）区文物行政部门应当组织力量，实施本行政区域内地下和水下文物的勘查，并会同规划、建设、国土、水利、海洋等有关部门划定地下文物埋藏区和水下文物保护区的范围，报县级以上人民政府核定并公布。
主语或事项与履行记录
-/
def check_0620c51a80d2_19 : Rule :=
  ⟨"根据本市历史发展沿革、有关史料记载情况及地下和水下文物分布的状况，市和县（市）区文物行政部门", .subject, "应当组织力量，实施本行政区域内地下和水下文物的勘查，并会同规划、建设、国土、水利、海洋等有关部门划定地下文物埋藏区和水下文物保护区的范围，报县级以上人民政府核定并公布"⟩
theorem rule_0620c51a80d2_19 (e : Evidence) :
    review check_0620c51a80d2_19 e = .supports ↔ e.scope check_0620c51a80d2_19.lead = .yes ∧
      e.subject check_0620c51a80d2_19.lead = .yes ∧ frameMatches check_0620c51a80d2_19 e = .yes ∧ e.excepted = .no ∧
      found check_0620c51a80d2_19 e true = true ∧ found check_0620c51a80d2_19 e false = false :=
  support_iff check_0620c51a80d2_19 e
example : tests check_0620c51a80d2_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁波市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c1e1b4cbd
原文节选
第十条（节选）　发放丧葬费用，应当凭殡仪馆出具的火化证明。
主语或事项与履行记录
-/
def check_75aea8d96bfc_10 : Rule :=
  ⟨"发放丧葬费用，", .subject, "应当凭殡仪馆出具的火化证明"⟩
theorem rule_75aea8d96bfc_10 (e : Evidence) :
    review check_75aea8d96bfc_10 e = .supports ↔ e.scope check_75aea8d96bfc_10.lead = .yes ∧
      e.subject check_75aea8d96bfc_10.lead = .yes ∧ frameMatches check_75aea8d96bfc_10 e = .yes ∧ e.excepted = .no ∧
      found check_75aea8d96bfc_10 e true = true ∧ found check_75aea8d96bfc_10 e false = false :=
  support_iff check_75aea8d96bfc_10 e
example : tests check_75aea8d96bfc_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁波市水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c120c2a80
原文节选
第四条（节选）　市和县（市）、区人民政府制定国民经济和社会发展计划，确定城市发展规模，调整产业结构和布局，必须充分考虑水资源条件。
主语或事项与履行记录
-/
def check_684860845023_4 : Rule :=
  ⟨"市和县（市）、区人民政府制定国民经济和社会发展计划，确定城市发展规模，调整产业结构和布局，", .subject, "必须充分考虑水资源条件"⟩
theorem rule_684860845023_4 (e : Evidence) :
    review check_684860845023_4 e = .supports ↔ e.scope check_684860845023_4.lead = .yes ∧
      e.subject check_684860845023_4.lead = .yes ∧ frameMatches check_684860845023_4 e = .yes ∧ e.excepted = .no ∧
      found check_684860845023_4 e true = true ∧ found check_684860845023_4 e false = false :=
  support_iff check_684860845023_4 e
example : tests check_684860845023_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁波市水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c120c2a80
原文节选
第九条（节选）　开发利用水资源，应当首先满足城乡居民生活用水，统筹兼顾农业、工业用水和航运需要。
主语或事项与履行记录
-/
def check_684860845023_9 : Rule :=
  ⟨"开发利用水资源，", .subject, "应当首先满足城乡居民生活用水，统筹兼顾农业、工业用水和航运需要"⟩
theorem rule_684860845023_9 (e : Evidence) :
    review check_684860845023_9 e = .supports ↔ e.scope check_684860845023_9.lead = .yes ∧
      e.subject check_684860845023_9.lead = .yes ∧ frameMatches check_684860845023_9 e = .yes ∧ e.excepted = .no ∧
      found check_684860845023_9 e true = true ∧ found check_684860845023_9 e false = false :=
  support_iff check_684860845023_9 e
example : tests check_684860845023_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁波市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdafa25e0895
原文节选
第九条（节选）　新建、改建、扩建燃气工程项目应当符合市、县（市）燃气专项规划。
主语或事项与履行记录
-/
def check_96e9ff15fea7_9 : Rule :=
  ⟨"新建、改建、扩建燃气工程项目", .subject, "应当符合市、县（市）燃气专项规划"⟩
theorem rule_96e9ff15fea7_9 (e : Evidence) :
    review check_96e9ff15fea7_9 e = .supports ↔ e.scope check_96e9ff15fea7_9.lead = .yes ∧
      e.subject check_96e9ff15fea7_9.lead = .yes ∧ frameMatches check_96e9ff15fea7_9 e = .yes ∧ e.excepted = .no ∧
      found check_96e9ff15fea7_9 e true = true ∧ found check_96e9ff15fea7_9 e false = false :=
  support_iff check_96e9ff15fea7_9 e
example : tests check_96e9ff15fea7_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁波市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bb8bd7eb789c
原文节选
第十二条（节选）　电梯的安装、改造、修理，应当由电梯制造单位或者其委托的依法取得相应许可的单位进行。
主语或事项与履行记录
-/
def check_9d4dc449bf19_12 : Rule :=
  ⟨"电梯的安装、改造、修理，", .subject, "应当由电梯制造单位或者其委托的依法取得相应许可的单位进行"⟩
theorem rule_9d4dc449bf19_12 (e : Evidence) :
    review check_9d4dc449bf19_12 e = .supports ↔ e.scope check_9d4dc449bf19_12.lead = .yes ∧
      e.subject check_9d4dc449bf19_12.lead = .yes ∧ frameMatches check_9d4dc449bf19_12 e = .yes ∧ e.excepted = .no ∧
      found check_9d4dc449bf19_12 e true = true ∧ found check_9d4dc449bf19_12 e false = false :=
  support_iff check_9d4dc449bf19_12 e
example : tests check_9d4dc449bf19_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁波市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685acbc6f50f56
原文节选
第二十九条（节选）　镇（乡）人民政府、街道办事处应当指导、支持村（居）民委员会利用所在地的科学技术、教育、文化、卫生、旅游等资源和农村文化礼堂、社区文化中心、科普宣传栏等设施，结合村（居）民的生产、生活等实际需求开展科普活动，倡导形成科学的生产方式和文明健康的生活方式。
主语或事项与履行记录
-/
def check_60c958db5407_29 : Rule :=
  ⟨"镇（乡）人民政府、街道办事处", .subject, "应当指导、支持村（居）民委员会利用所在地的科学技术、教育、文化、卫生、旅游等资源和农村文化礼堂、社区文化中心、科普宣传栏等设施，结合村（居）民的生产、生活等实际需求开展科普活动，倡导形成科学的生产方式和文明健康的生活方式"⟩
theorem rule_60c958db5407_29 (e : Evidence) :
    review check_60c958db5407_29 e = .supports ↔ e.scope check_60c958db5407_29.lead = .yes ∧
      e.subject check_60c958db5407_29.lead = .yes ∧ frameMatches check_60c958db5407_29 e = .yes ∧ e.excepted = .no ∧
      found check_60c958db5407_29 e true = true ∧ found check_60c958db5407_29 e false = false :=
  support_iff check_60c958db5407_29 e
set_option maxRecDepth 4096 in
example : tests check_60c958db5407_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁波市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964821c133240c
原文节选
第三十六条（节选）　市和区（县、市）科技主管部门应当通过设立青年科技人员培育项目、提高青年科技人员主持或者参与科技项目比例等途径，支持高等学校、科研机构、企业等建立健全符合人才成长规律、长期稳定的青年科技人员培养制度。
主语或事项与履行记录
-/
def check_934c12544aa9_36 : Rule :=
  ⟨"市和区（县、市）科技主管部门", .subject, "应当通过设立青年科技人员培育项目、提高青年科技人员主持或者参与科技项目比例等途径，支持高等学校、科研机构、企业等建立健全符合人才成长规律、长期稳定的青年科技人员培养制度"⟩
theorem rule_934c12544aa9_36 (e : Evidence) :
    review check_934c12544aa9_36 e = .supports ↔ e.scope check_934c12544aa9_36.lead = .yes ∧
      e.subject check_934c12544aa9_36.lead = .yes ∧ frameMatches check_934c12544aa9_36 e = .yes ∧ e.excepted = .no ∧
      found check_934c12544aa9_36 e true = true ∧ found check_934c12544aa9_36 e false = false :=
  support_iff check_934c12544aa9_36 e
example : tests check_934c12544aa9_36 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁波杭州湾新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b674d4c4c
原文节选
第十七条（节选）　新区管委会应当培育或者引进国内外科研院所、科技园、创业园等创新载体，引进创业投资基金、风险投资等资本，促进人才、技术等创新要素的集聚，建立与产业紧密结合的高端创新创业基地。
主语或事项与履行记录
-/
def check_434b2668630b_17 : Rule :=
  ⟨"新区管委会", .subject, "应当培育或者引进国内外科研院所、科技园、创业园等创新载体，引进创业投资基金、风险投资等资本，促进人才、技术等创新要素的集聚，建立与产业紧密结合的高端创新创业基地"⟩
theorem rule_434b2668630b_17 (e : Evidence) :
    review check_434b2668630b_17 e = .supports ↔ e.scope check_434b2668630b_17.lead = .yes ∧
      e.subject check_434b2668630b_17.lead = .yes ∧ frameMatches check_434b2668630b_17 e = .yes ∧ e.excepted = .no ∧
      found check_434b2668630b_17 e true = true ∧ found check_434b2668630b_17 e false = false :=
  support_iff check_434b2668630b_17 e
example : tests check_434b2668630b_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁波杭州湾新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b674d4c4c
原文节选
第二十二条（节选）　新区应当按照宁波市信息化总体规划和智慧城市发展部署的要求，以信息资源开发利用为核心，以现代信息技术为依托，建设国际先进水准的信息化基础设施，推进数字技术在行政管理、企业经营、公共服务、社区建设等领域的应用。
主语或事项与履行记录
-/
def check_434b2668630b_22 : Rule :=
  ⟨"新区", .subject, "应当按照宁波市信息化总体规划和智慧城市发展部署的要求，以信息资源开发利用为核心，以现代信息技术为依托，建设国际先进水准的信息化基础设施，推进数字技术在行政管理、企业经营、公共服务、社区建设等领域的应用"⟩
theorem rule_434b2668630b_22 (e : Evidence) :
    review check_434b2668630b_22 e = .supports ↔ e.scope check_434b2668630b_22.lead = .yes ∧
      e.subject check_434b2668630b_22.lead = .yes ∧ frameMatches check_434b2668630b_22 e = .yes ∧ e.excepted = .no ∧
      found check_434b2668630b_22 e true = true ∧ found check_434b2668630b_22 e false = false :=
  support_iff check_434b2668630b_22 e
example : tests check_434b2668630b_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁波杭州湾新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b674d4c4c
原文节选
第二十四条（节选）　新区应当探索建立以人为本、协商民主、多元参与的公共事务治理机制，促进公共事务的有效治理。
主语或事项与履行记录
-/
def check_434b2668630b_24 : Rule :=
  ⟨"新区", .subject, "应当探索建立以人为本、协商民主、多元参与的公共事务治理机制，促进公共事务的有效治理"⟩
theorem rule_434b2668630b_24 (e : Evidence) :
    review check_434b2668630b_24 e = .supports ↔ e.scope check_434b2668630b_24.lead = .yes ∧
      e.subject check_434b2668630b_24.lead = .yes ∧ frameMatches check_434b2668630b_24 e = .yes ∧ e.excepted = .no ∧
      found check_434b2668630b_24 e true = true ∧ found check_434b2668630b_24 e false = false :=
  support_iff check_434b2668630b_24 e
example : tests check_434b2668630b_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
