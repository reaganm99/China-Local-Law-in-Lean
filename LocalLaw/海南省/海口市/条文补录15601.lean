import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《海口市促进会展业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20afae019e2a2a22121f48
原文节选
第八条（节选）　支持健全会展产业链，构建以会展企业为龙头，交通、物流、通信、金融、旅游、餐饮、住宿等为支撑，策划、设计、租赁、法务、现场服务等为配套的产业集群，形成产业配套、运行高效的会展业服务体系，增强产业链上下游企业协同能力，带动会展业发展壮大。
地方行动与政策成效分开记录
-/
def check_a0e81457488b_8 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "健全会展产业链，构建以会展企业为龙头，交通、物流、通信、金融、旅游、餐饮、住宿等为支撑，策划、设计、租赁、法务、现场服务等为配套的产业集群，形成产业配套、运行高效的会展业服务体系，增强产业链上下游企业协同能力，带动会展业发展壮大"⟩
theorem rule_a0e81457488b_8 (e : Evidence) (f : String → Fact) :
    ((review check_a0e81457488b_8 e).1 = .recorded ↔
      check_a0e81457488b_8.verbs ≠ [] ∧ e.scope check_a0e81457488b_8.context = .yes ∧
      e.sameSubject check_a0e81457488b_8.subject = .yes ∧
      ∀ v ∈ check_a0e81457488b_8.verbs, e.measure v check_a0e81457488b_8.subject = .yes) ∧
    review check_a0e81457488b_8 {e with outcome := f} = ((review check_a0e81457488b_8 e).1, f check_a0e81457488b_8.subject) :=
  ⟨recorded_iff check_a0e81457488b_8 e, outcome_independent check_a0e81457488b_8 e f⟩
example : tests check_a0e81457488b_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《海口市促进会展业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20afae019e2a2a22121f48
原文节选
第十二条（节选）　支持引进与终端消费相关的展览，吸引高端会议与展览，利用免税品展示交易、特色精品展示，打造沉浸式、互动式消费体验，联动城市商业生态，延伸会展全周期消费链条，放大会展消费效应。
地方行动与政策成效分开记录
-/
def check_a0e81457488b_12 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "引进与终端消费相关的展览，吸引高端会议与展览，利用免税品展示交易、特色精品展示，打造沉浸式、互动式消费体验，联动城市商业生态，延伸会展全周期消费链条，放大会展消费效应"⟩
theorem rule_a0e81457488b_12 (e : Evidence) (f : String → Fact) :
    ((review check_a0e81457488b_12 e).1 = .recorded ↔
      check_a0e81457488b_12.verbs ≠ [] ∧ e.scope check_a0e81457488b_12.context = .yes ∧
      e.sameSubject check_a0e81457488b_12.subject = .yes ∧
      ∀ v ∈ check_a0e81457488b_12.verbs, e.measure v check_a0e81457488b_12.subject = .yes) ∧
    review check_a0e81457488b_12 {e with outcome := f} = ((review check_a0e81457488b_12 e).1, f check_a0e81457488b_12.subject) :=
  ⟨recorded_iff check_a0e81457488b_12 e, outcome_independent check_a0e81457488b_12 e f⟩
example : tests check_a0e81457488b_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《海口市促进会展业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20afae019e2a2a22121f48
原文节选
第十四条（节选）　鼓励利用会展平台构建交流展示场景，加强海南自由贸易港政策、发展条件和优势宣传推介，推动项目对接、渠道拓展、订单促成，开展招商引资跟踪服务，实现资源要素精准匹配，发挥会展业促进投资贸易效能。
地方行动与政策成效分开记录
-/
def check_a0e81457488b_14 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "利用会展平台构建交流展示场景，加强海南自由贸易港政策、发展条件和优势宣传推介，推动项目对接、渠道拓展、订单促成，开展招商引资跟踪服务，实现资源要素精准匹配，发挥会展业促进投资贸易效能"⟩
theorem rule_a0e81457488b_14 (e : Evidence) (f : String → Fact) :
    ((review check_a0e81457488b_14 e).1 = .recorded ↔
      check_a0e81457488b_14.verbs ≠ [] ∧ e.scope check_a0e81457488b_14.context = .yes ∧
      e.sameSubject check_a0e81457488b_14.subject = .yes ∧
      ∀ v ∈ check_a0e81457488b_14.verbs, e.measure v check_a0e81457488b_14.subject = .yes) ∧
    review check_a0e81457488b_14 {e with outcome := f} = ((review check_a0e81457488b_14 e).1, f check_a0e81457488b_14.subject) :=
  ⟨recorded_iff check_a0e81457488b_14 e, outcome_independent check_a0e81457488b_14 e f⟩
example : tests check_a0e81457488b_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《海口市促进会展业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20afae019e2a2a22121f48
原文节选
第十五条（节选）　支持引进国际国内经贸型、专业技术前沿型会议，提升会议专业化运营能力，构建优质会议生态，吸引跨国公司、知名企业、国际组织、行业协会举办年度大会、行业大会、供应商大会，吸引高校、科研机构等举办前沿学科学术交流会议，释放会议汇聚信息、促进合作、拉动消费的效能。
地方行动与政策成效分开记录
-/
def check_a0e81457488b_15 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "引进国际国内经贸型、专业技术前沿型会议，提升会议专业化运营能力，构建优质会议生态，吸引跨国公司、知名企业、国际组织、行业协会举办年度大会、行业大会、供应商大会，吸引高校、科研机构等举办前沿学科学术交流会议，释放会议汇聚信息、促进合作、拉动消费的效能"⟩
theorem rule_a0e81457488b_15 (e : Evidence) (f : String → Fact) :
    ((review check_a0e81457488b_15 e).1 = .recorded ↔
      check_a0e81457488b_15.verbs ≠ [] ∧ e.scope check_a0e81457488b_15.context = .yes ∧
      e.sameSubject check_a0e81457488b_15.subject = .yes ∧
      ∀ v ∈ check_a0e81457488b_15.verbs, e.measure v check_a0e81457488b_15.subject = .yes) ∧
    review check_a0e81457488b_15 {e with outcome := f} = ((review check_a0e81457488b_15 e).1, f check_a0e81457488b_15.subject) :=
  ⟨recorded_iff check_a0e81457488b_15 e, outcome_independent check_a0e81457488b_15 e f⟩
example : tests check_a0e81457488b_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《海口市促进会展业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20afae019e2a2a22121f48
原文节选
第十六条（节选）　支持淡季办展办会，统筹安排主题、档期、场馆等，引导举办单位、场馆单位、会展服务单位以及物流、餐饮、住宿等市场主体提供淡季服务优惠，做优“四季”会展经济。
地方行动与政策成效分开记录
-/
def check_a0e81457488b_16 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "淡季办展办会，统筹安排主题、档期、场馆等，引导举办单位、场馆单位、会展服务单位以及物流、餐饮、住宿等市场主体提供淡季服务优惠，做优“四季”会展经济"⟩
theorem rule_a0e81457488b_16 (e : Evidence) (f : String → Fact) :
    ((review check_a0e81457488b_16 e).1 = .recorded ↔
      check_a0e81457488b_16.verbs ≠ [] ∧ e.scope check_a0e81457488b_16.context = .yes ∧
      e.sameSubject check_a0e81457488b_16.subject = .yes ∧
      ∀ v ∈ check_a0e81457488b_16.verbs, e.measure v check_a0e81457488b_16.subject = .yes) ∧
    review check_a0e81457488b_16 {e with outcome := f} = ((review check_a0e81457488b_16 e).1, f check_a0e81457488b_16.subject) :=
  ⟨recorded_iff check_a0e81457488b_16 e, outcome_independent check_a0e81457488b_16 e f⟩
example : tests check_a0e81457488b_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《海口市促进会展业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20afae019e2a2a22121f48
原文节选
第十七条（节选）　支持会展业实施数字化、智慧化转型升级，推动会展载体、展陈技术、服务模式创新，运用人工智能、云计算、大数据、物联网、数字孪生等现代信息技术，促进线上线下会展活动融合创新发展，打造“永不落幕”的线上会展平台。
地方行动与政策成效分开记录
-/
def check_a0e81457488b_17 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "会展业实施数字化、智慧化转型升级，推动会展载体、展陈技术、服务模式创新，运用人工智能、云计算、大数据、物联网、数字孪生等现代信息技术，促进线上线下会展活动融合创新发展，打造“永不落幕”的线上会展平台"⟩
theorem rule_a0e81457488b_17 (e : Evidence) (f : String → Fact) :
    ((review check_a0e81457488b_17 e).1 = .recorded ↔
      check_a0e81457488b_17.verbs ≠ [] ∧ e.scope check_a0e81457488b_17.context = .yes ∧
      e.sameSubject check_a0e81457488b_17.subject = .yes ∧
      ∀ v ∈ check_a0e81457488b_17.verbs, e.measure v check_a0e81457488b_17.subject = .yes) ∧
    review check_a0e81457488b_17 {e with outcome := f} = ((review check_a0e81457488b_17 e).1, f check_a0e81457488b_17.subject) :=
  ⟨recorded_iff check_a0e81457488b_17 e, outcome_independent check_a0e81457488b_17 e f⟩
example : tests check_a0e81457488b_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《海口市促进会展业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20afae019e2a2a22121f48
原文节选
第十九条（节选）　加强会展业区域协同发展，推动与粤港澳大湾区、京津冀、长三角、长江经济带等区域合作，在产业信息共享、产业链构建、产业要素流动等方面，强化补缺提质，实现借力发展。
地方行动与政策成效分开记录
-/
def check_a0e81457488b_19 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "会展业区域协同发展，推动与粤港澳大湾区、京津冀、长三角、长江经济带等区域合作，在产业信息共享、产业链构建、产业要素流动等方面，强化补缺提质，实现借力发展"⟩
theorem rule_a0e81457488b_19 (e : Evidence) (f : String → Fact) :
    ((review check_a0e81457488b_19 e).1 = .recorded ↔
      check_a0e81457488b_19.verbs ≠ [] ∧ e.scope check_a0e81457488b_19.context = .yes ∧
      e.sameSubject check_a0e81457488b_19.subject = .yes ∧
      ∀ v ∈ check_a0e81457488b_19.verbs, e.measure v check_a0e81457488b_19.subject = .yes) ∧
    review check_a0e81457488b_19 {e with outcome := f} = ((review check_a0e81457488b_19 e).1, f check_a0e81457488b_19.subject) :=
  ⟨recorded_iff check_a0e81457488b_19 e, outcome_independent check_a0e81457488b_19 e f⟩
example : tests check_a0e81457488b_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《海口市民办教育促进和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f706860e5
原文节选
第二十八条（节选）　鼓励金融机构利用信贷手段支持民办教育发展。
地方行动与政策成效分开记录
-/
def check_039f9bb9df6c_28 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "金融机构利用信贷手段支持民办教育发展"⟩
theorem rule_039f9bb9df6c_28 (e : Evidence) (f : String → Fact) :
    ((review check_039f9bb9df6c_28 e).1 = .recorded ↔
      check_039f9bb9df6c_28.verbs ≠ [] ∧ e.scope check_039f9bb9df6c_28.context = .yes ∧
      e.sameSubject check_039f9bb9df6c_28.subject = .yes ∧
      ∀ v ∈ check_039f9bb9df6c_28.verbs, e.measure v check_039f9bb9df6c_28.subject = .yes) ∧
    review check_039f9bb9df6c_28 {e with outcome := f} = ((review check_039f9bb9df6c_28 e).1, f check_039f9bb9df6c_28.subject) :=
  ⟨recorded_iff check_039f9bb9df6c_28 e, outcome_independent check_039f9bb9df6c_28 e f⟩
example : tests check_039f9bb9df6c_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《海口市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddccc1a40e4c
原文节选
第三条（节选）　强化科技创新发展规划、政策措施、重大任务、科研力量、资源平台、区域创新等统筹协调，构建协同高效的决策和组织实施体系。
地方行动与政策成效分开记录
-/
def check_199af14e04bf_3 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["强化"], "科技创新发展规划、政策措施、重大任务、科研力量、资源平台、区域创新等统筹协调，构建协同高效的决策和组织实施体系"⟩
theorem rule_199af14e04bf_3 (e : Evidence) (f : String → Fact) :
    ((review check_199af14e04bf_3 e).1 = .recorded ↔
      check_199af14e04bf_3.verbs ≠ [] ∧ e.scope check_199af14e04bf_3.context = .yes ∧
      e.sameSubject check_199af14e04bf_3.subject = .yes ∧
      ∀ v ∈ check_199af14e04bf_3.verbs, e.measure v check_199af14e04bf_3.subject = .yes) ∧
    review check_199af14e04bf_3 {e with outcome := f} = ((review check_199af14e04bf_3 e).1, f check_199af14e04bf_3.subject) :=
  ⟨recorded_iff check_199af14e04bf_3 e, outcome_independent check_199af14e04bf_3 e f⟩
example : tests check_199af14e04bf_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《海口市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddccc1a40e4c
原文节选
第五条（节选）　建立科技奖励制度，强化科技创新激励，对在科技创新中做出突出贡献的单位和个人予以表彰、奖励。
地方行动与政策成效分开记录
-/
def check_199af14e04bf_5 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "科技奖励制度，强化科技创新激励，对在科技创新中做出突出贡献的单位和个人予以表彰、奖励"⟩
theorem rule_199af14e04bf_5 (e : Evidence) (f : String → Fact) :
    ((review check_199af14e04bf_5 e).1 = .recorded ↔
      check_199af14e04bf_5.verbs ≠ [] ∧ e.scope check_199af14e04bf_5.context = .yes ∧
      e.sameSubject check_199af14e04bf_5.subject = .yes ∧
      ∀ v ∈ check_199af14e04bf_5.verbs, e.measure v check_199af14e04bf_5.subject = .yes) ∧
    review check_199af14e04bf_5 {e with outcome := f} = ((review check_199af14e04bf_5 e).1, f check_199af14e04bf_5.subject) :=
  ⟨recorded_iff check_199af14e04bf_5 e, outcome_independent check_199af14e04bf_5 e f⟩
example : tests check_199af14e04bf_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《海口市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddccc1a40e4c
原文节选
第十一条（节选）　支持企业、高等学校、科研机构和其他组织建立产学研用创新联合体、服务综合体和产教融合实训基地等，推动产业链相关企业、科研机构和服务机构聚集。
地方行动与政策成效分开记录
-/
def check_199af14e04bf_11 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "企业、高等学校、科研机构和其他组织建立产学研用创新联合体、服务综合体和产教融合实训基地等，推动产业链相关企业、科研机构和服务机构聚集"⟩
theorem rule_199af14e04bf_11 (e : Evidence) (f : String → Fact) :
    ((review check_199af14e04bf_11 e).1 = .recorded ↔
      check_199af14e04bf_11.verbs ≠ [] ∧ e.scope check_199af14e04bf_11.context = .yes ∧
      e.sameSubject check_199af14e04bf_11.subject = .yes ∧
      ∀ v ∈ check_199af14e04bf_11.verbs, e.measure v check_199af14e04bf_11.subject = .yes) ∧
    review check_199af14e04bf_11 {e with outcome := f} = ((review check_199af14e04bf_11 e).1, f check_199af14e04bf_11.subject) :=
  ⟨recorded_iff check_199af14e04bf_11 e, outcome_independent check_199af14e04bf_11 e f⟩
example : tests check_199af14e04bf_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《海口市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddccc1a40e4c
原文节选
第二十三条（节选）　支持开展国际科技创新交流合作，推动创新要素跨境便捷流动和国际创新资源高效聚集，在商务考察、出国参展、贸易洽谈、离岸创新创业、技术贸易、出入境管理、外汇管理等方面，为创新主体提供服务和便利。
地方行动与政策成效分开记录
-/
def check_199af14e04bf_23 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "开展国际科技创新交流合作，推动创新要素跨境便捷流动和国际创新资源高效聚集，在商务考察、出国参展、贸易洽谈、离岸创新创业、技术贸易、出入境管理、外汇管理等方面，为创新主体提供服务和便利"⟩
theorem rule_199af14e04bf_23 (e : Evidence) (f : String → Fact) :
    ((review check_199af14e04bf_23 e).1 = .recorded ↔
      check_199af14e04bf_23.verbs ≠ [] ∧ e.scope check_199af14e04bf_23.context = .yes ∧
      e.sameSubject check_199af14e04bf_23.subject = .yes ∧
      ∀ v ∈ check_199af14e04bf_23.verbs, e.measure v check_199af14e04bf_23.subject = .yes) ∧
    review check_199af14e04bf_23 {e with outcome := f} = ((review check_199af14e04bf_23 e).1, f check_199af14e04bf_23.subject) :=
  ⟨recorded_iff check_199af14e04bf_23 e, outcome_independent check_199af14e04bf_23 e f⟩
example : tests check_199af14e04bf_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《海口市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddccc1a40e4c
原文节选
第二十四条（节选）　加强科技创新区域协同，推动与粤港澳大湾区和科技创新发达地区合作，建立与海南文昌国际航天城、海南博鳌乐城国际医疗旅游先行示范区、三亚崖州湾科技城等的科技创新协同联动机制，探索建立科技创新飞地，在科技创新平台共享、产业链构建、资源要素流动、成果转移转化等方面，实现优势互补、协同发展。
地方行动与政策成效分开记录
-/
def check_199af14e04bf_24 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "科技创新区域协同，推动与粤港澳大湾区和科技创新发达地区合作，建立与海南文昌国际航天城、海南博鳌乐城国际医疗旅游先行示范区、三亚崖州湾科技城等的科技创新协同联动机制，探索建立科技创新飞地，在科技创新平台共享、产业链构建、资源要素流动、成果转移转化等方面，实现优势互补、协同发展"⟩
theorem rule_199af14e04bf_24 (e : Evidence) (f : String → Fact) :
    ((review check_199af14e04bf_24 e).1 = .recorded ↔
      check_199af14e04bf_24.verbs ≠ [] ∧ e.scope check_199af14e04bf_24.context = .yes ∧
      e.sameSubject check_199af14e04bf_24.subject = .yes ∧
      ∀ v ∈ check_199af14e04bf_24.verbs, e.measure v check_199af14e04bf_24.subject = .yes) ∧
    review check_199af14e04bf_24 {e with outcome := f} = ((review check_199af14e04bf_24 e).1, f check_199af14e04bf_24.subject) :=
  ⟨recorded_iff check_199af14e04bf_24 e, outcome_independent check_199af14e04bf_24 e f⟩
example : tests check_199af14e04bf_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
