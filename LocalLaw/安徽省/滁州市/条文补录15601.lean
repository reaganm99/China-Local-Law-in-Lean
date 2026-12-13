import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《滁州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc62941790842
原文节选
第十条（节选）　健全产业链链长牵头调度和全链条服务保障机制，将招商引资和招才引智一体推进，常态化招引产业链头部企业和重大项目、人才团队。
地方行动与政策成效分开记录
-/
def check_3a4a2cfe2c46_10 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["健全"], "产业链链长牵头调度和全链条服务保障机制，将招商引资和招才引智一体推进，常态化招引产业链头部企业和重大项目、人才团队"⟩
theorem rule_3a4a2cfe2c46_10 (e : Evidence) (f : String → Fact) :
    ((review check_3a4a2cfe2c46_10 e).1 = .recorded ↔
      check_3a4a2cfe2c46_10.verbs ≠ [] ∧ e.scope check_3a4a2cfe2c46_10.context = .yes ∧
      e.sameSubject check_3a4a2cfe2c46_10.subject = .yes ∧
      ∀ v ∈ check_3a4a2cfe2c46_10.verbs, e.measure v check_3a4a2cfe2c46_10.subject = .yes) ∧
    review check_3a4a2cfe2c46_10 {e with outcome := f} = ((review check_3a4a2cfe2c46_10 e).1, f check_3a4a2cfe2c46_10.subject) :=
  ⟨recorded_iff check_3a4a2cfe2c46_10 e, outcome_independent check_3a4a2cfe2c46_10 e f⟩
example : tests check_3a4a2cfe2c46_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《滁州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc62941790842
原文节选
第十五条（节选）　建立全市统一的公共资源交易、服务、监管电子系统和交易信用信息共享机制。
地方行动与政策成效分开记录
-/
def check_3a4a2cfe2c46_15 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "全市统一的公共资源交易、服务、监管电子系统和交易信用信息共享机制"⟩
theorem rule_3a4a2cfe2c46_15 (e : Evidence) (f : String → Fact) :
    ((review check_3a4a2cfe2c46_15 e).1 = .recorded ↔
      check_3a4a2cfe2c46_15.verbs ≠ [] ∧ e.scope check_3a4a2cfe2c46_15.context = .yes ∧
      e.sameSubject check_3a4a2cfe2c46_15.subject = .yes ∧
      ∀ v ∈ check_3a4a2cfe2c46_15.verbs, e.measure v check_3a4a2cfe2c46_15.subject = .yes) ∧
    review check_3a4a2cfe2c46_15 {e with outcome := f} = ((review check_3a4a2cfe2c46_15 e).1, f check_3a4a2cfe2c46_15.subject) :=
  ⟨recorded_iff check_3a4a2cfe2c46_15 e, outcome_independent check_3a4a2cfe2c46_15 e f⟩
example : tests check_3a4a2cfe2c46_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《滁州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc62941790842
原文节选
第十七条（节选）　加强知识产权保护，完善快速维权和维权援助机制，完善行政保护与司法保护衔接机制，多元化解决知识产权纠纷。
地方行动与政策成效分开记录
-/
def check_3a4a2cfe2c46_17 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "知识产权保护，完善快速维权和维权援助机制，完善行政保护与司法保护衔接机制，多元化解决知识产权纠纷"⟩
theorem rule_3a4a2cfe2c46_17 (e : Evidence) (f : String → Fact) :
    ((review check_3a4a2cfe2c46_17 e).1 = .recorded ↔
      check_3a4a2cfe2c46_17.verbs ≠ [] ∧ e.scope check_3a4a2cfe2c46_17.context = .yes ∧
      e.sameSubject check_3a4a2cfe2c46_17.subject = .yes ∧
      ∀ v ∈ check_3a4a2cfe2c46_17.verbs, e.measure v check_3a4a2cfe2c46_17.subject = .yes) ∧
    review check_3a4a2cfe2c46_17 {e with outcome := f} = ((review check_3a4a2cfe2c46_17 e).1, f check_3a4a2cfe2c46_17.subject) :=
  ⟨recorded_iff check_3a4a2cfe2c46_17 e, outcome_independent check_3a4a2cfe2c46_17 e f⟩
example : tests check_3a4a2cfe2c46_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《滁州市促进光伏产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b0ffb0768a7
原文节选
第七条（节选）　推动光伏产业长三角一体化协同发展，促进产城融合，打造产业聚集发展、有影响力的光伏之都，将光伏产业打造成本市城市名片。
地方行动与政策成效分开记录
-/
def check_b70f48f99b83_7 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推动"], "光伏产业长三角一体化协同发展，促进产城融合，打造产业聚集发展、有影响力的光伏之都，将光伏产业打造成本市城市名片"⟩
theorem rule_b70f48f99b83_7 (e : Evidence) (f : String → Fact) :
    ((review check_b70f48f99b83_7 e).1 = .recorded ↔
      check_b70f48f99b83_7.verbs ≠ [] ∧ e.scope check_b70f48f99b83_7.context = .yes ∧
      e.sameSubject check_b70f48f99b83_7.subject = .yes ∧
      ∀ v ∈ check_b70f48f99b83_7.verbs, e.measure v check_b70f48f99b83_7.subject = .yes) ∧
    review check_b70f48f99b83_7 {e with outcome := f} = ((review check_b70f48f99b83_7 e).1, f check_b70f48f99b83_7.subject) :=
  ⟨recorded_iff check_b70f48f99b83_7 e, outcome_independent check_b70f48f99b83_7 e f⟩
example : tests check_b70f48f99b83_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《滁州市促进光伏产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b0ffb0768a7
原文节选
第十三条（节选）　建立健全光伏产业品牌培育和发展机制，支持光伏企业品牌设计与运营。
地方行动与政策成效分开记录
-/
def check_b70f48f99b83_13 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "光伏产业品牌培育和发展机制，支持光伏企业品牌设计与运营"⟩
theorem rule_b70f48f99b83_13 (e : Evidence) (f : String → Fact) :
    ((review check_b70f48f99b83_13 e).1 = .recorded ↔
      check_b70f48f99b83_13.verbs ≠ [] ∧ e.scope check_b70f48f99b83_13.context = .yes ∧
      e.sameSubject check_b70f48f99b83_13.subject = .yes ∧
      ∀ v ∈ check_b70f48f99b83_13.verbs, e.measure v check_b70f48f99b83_13.subject = .yes) ∧
    review check_b70f48f99b83_13 {e with outcome := f} = ((review check_b70f48f99b83_13 e).1, f check_b70f48f99b83_13.subject) :=
  ⟨recorded_iff check_b70f48f99b83_13 e, outcome_independent check_b70f48f99b83_13 e f⟩
example : tests check_b70f48f99b83_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《滁州市促进光伏产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b0ffb0768a7
原文节选
第十九条（节选）　推动光伏制造与人工智能、工业互联网、大数据等深度融合，鼓励光伏企业加快设备更新，促进智能化生产装备的研发与应用，加强光伏产业智能工厂和数字化车间建设。
地方行动与政策成效分开记录
-/
def check_b70f48f99b83_19 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推动"], "光伏制造与人工智能、工业互联网、大数据等深度融合，鼓励光伏企业加快设备更新，促进智能化生产装备的研发与应用，加强光伏产业智能工厂和数字化车间建设"⟩
theorem rule_b70f48f99b83_19 (e : Evidence) (f : String → Fact) :
    ((review check_b70f48f99b83_19 e).1 = .recorded ↔
      check_b70f48f99b83_19.verbs ≠ [] ∧ e.scope check_b70f48f99b83_19.context = .yes ∧
      e.sameSubject check_b70f48f99b83_19.subject = .yes ∧
      ∀ v ∈ check_b70f48f99b83_19.verbs, e.measure v check_b70f48f99b83_19.subject = .yes) ∧
    review check_b70f48f99b83_19 {e with outcome := f} = ((review check_b70f48f99b83_19 e).1, f check_b70f48f99b83_19.subject) :=
  ⟨recorded_iff check_b70f48f99b83_19 e, outcome_independent check_b70f48f99b83_19 e f⟩
example : tests check_b70f48f99b83_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《滁州市促进光伏产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b0ffb0768a7
原文节选
第三十二条（节选）　加强光伏领域宣传，搭建光伏产业展示、交流、交易、合作平台，支持举办光伏行业大会，鼓励参与国内外展览、展会等活动，提高知晓度，推动合作与交流。
地方行动与政策成效分开记录
-/
def check_b70f48f99b83_32 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "光伏领域宣传，搭建光伏产业展示、交流、交易、合作平台，支持举办光伏行业大会，鼓励参与国内外展览、展会等活动，提高知晓度，推动合作与交流"⟩
theorem rule_b70f48f99b83_32 (e : Evidence) (f : String → Fact) :
    ((review check_b70f48f99b83_32 e).1 = .recorded ↔
      check_b70f48f99b83_32.verbs ≠ [] ∧ e.scope check_b70f48f99b83_32.context = .yes ∧
      e.sameSubject check_b70f48f99b83_32.subject = .yes ∧
      ∀ v ∈ check_b70f48f99b83_32.verbs, e.measure v check_b70f48f99b83_32.subject = .yes) ∧
    review check_b70f48f99b83_32 {e with outcome := f} = ((review check_b70f48f99b83_32 e).1, f check_b70f48f99b83_32.subject) :=
  ⟨recorded_iff check_b70f48f99b83_32 e, outcome_independent check_b70f48f99b83_32 e f⟩
example : tests check_b70f48f99b83_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《滁州市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019752275c352a6f
原文节选
第八条（节选）　开展长三角区域养老服务协同协作，加强人才培养、项目投资、异地养老、康养基地建设等合作，落实异地就医结算政策，实现养老服务资源共建共享、信息互联互通。
地方行动与政策成效分开记录
-/
def check_0b0baaf00115_8 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["开展"], "长三角区域养老服务协同协作，加强人才培养、项目投资、异地养老、康养基地建设等合作，落实异地就医结算政策，实现养老服务资源共建共享、信息互联互通"⟩
theorem rule_0b0baaf00115_8 (e : Evidence) (f : String → Fact) :
    ((review check_0b0baaf00115_8 e).1 = .recorded ↔
      check_0b0baaf00115_8.verbs ≠ [] ∧ e.scope check_0b0baaf00115_8.context = .yes ∧
      e.sameSubject check_0b0baaf00115_8.subject = .yes ∧
      ∀ v ∈ check_0b0baaf00115_8.verbs, e.measure v check_0b0baaf00115_8.subject = .yes) ∧
    review check_0b0baaf00115_8 {e with outcome := f} = ((review check_0b0baaf00115_8 e).1, f check_0b0baaf00115_8.subject) :=
  ⟨recorded_iff check_0b0baaf00115_8 e, outcome_independent check_0b0baaf00115_8 e f⟩
example : tests check_0b0baaf00115_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《滁州市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019752275c352a6f
原文节选
第二十九条（节选）　支持执业医师、护士到养老机构内设置的医疗卫生机构开展多机构执业，支持有相关专业特长的医师和其他专业人员到养老机构开展疾病预防、营养、中医调理养生等健康服务。
地方行动与政策成效分开记录
-/
def check_0b0baaf00115_29 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "执业医师、护士到养老机构内设置的医疗卫生机构开展多机构执业，支持有相关专业特长的医师和其他专业人员到养老机构开展疾病预防、营养、中医调理养生等健康服务"⟩
theorem rule_0b0baaf00115_29 (e : Evidence) (f : String → Fact) :
    ((review check_0b0baaf00115_29 e).1 = .recorded ↔
      check_0b0baaf00115_29.verbs ≠ [] ∧ e.scope check_0b0baaf00115_29.context = .yes ∧
      e.sameSubject check_0b0baaf00115_29.subject = .yes ∧
      ∀ v ∈ check_0b0baaf00115_29.verbs, e.measure v check_0b0baaf00115_29.subject = .yes) ∧
    review check_0b0baaf00115_29 {e with outcome := f} = ((review check_0b0baaf00115_29 e).1, f check_0b0baaf00115_29.subject) :=
  ⟨recorded_iff check_0b0baaf00115_29 e, outcome_independent check_0b0baaf00115_29 e f⟩
example : tests check_0b0baaf00115_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
