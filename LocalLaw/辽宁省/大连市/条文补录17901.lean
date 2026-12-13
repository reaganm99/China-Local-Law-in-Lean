import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《大连市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa57d7d986c57
原文节选
第二十六条（节选）　市人民代表大会会议运用现代信息技术，推进会议文件资料电子化，采用网络视频等方式为代表履职提供便利和服务。
制度和政策行动的记录与成效分核
-/
def check_212099df0f53_26 : Rule :=
  ⟨"市人民代表大会会议运用现代信息技术，", ["推进"], "会议文件资料电子化，采用网络视频等方式为代表履职提供便利和服务"⟩
theorem rule_212099df0f53_26 (e : Evidence) (f : String → Fact) :
    ((review check_212099df0f53_26 e).1 = .recorded ↔
      check_212099df0f53_26.verbs ≠ [] ∧ e.scope check_212099df0f53_26.context = .yes ∧
      e.sameSubject check_212099df0f53_26.subject = .yes ∧
      ∀ v ∈ check_212099df0f53_26.verbs, e.measure v check_212099df0f53_26.subject = .yes) ∧
    review check_212099df0f53_26 {e with outcome := f} = ((review check_212099df0f53_26 e).1, f check_212099df0f53_26.subject) :=
  ⟨recorded_iff check_212099df0f53_26 e, outcome_independent check_212099df0f53_26 e f⟩
example : tests check_212099df0f53_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《大连市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e82e54833b5
原文节选
第四条（节选）　供水用水实行开发水源、保护水源与计划用水、节约用水并重，保障供水与保证水质并重的原则，优先保障居民生活用水，统筹兼顾生产及其他用水。
制度和政策行动的记录与成效分核
-/
def check_eebe28fada6e_4 : Rule :=
  ⟨"供水用水", ["实行"], "开发水源、保护水源与计划用水、节约用水并重，保障供水与保证水质并重的原则，优先保障居民生活用水，统筹兼顾生产及其他用水"⟩
theorem rule_eebe28fada6e_4 (e : Evidence) (f : String → Fact) :
    ((review check_eebe28fada6e_4 e).1 = .recorded ↔
      check_eebe28fada6e_4.verbs ≠ [] ∧ e.scope check_eebe28fada6e_4.context = .yes ∧
      e.sameSubject check_eebe28fada6e_4.subject = .yes ∧
      ∀ v ∈ check_eebe28fada6e_4.verbs, e.measure v check_eebe28fada6e_4.subject = .yes) ∧
    review check_eebe28fada6e_4 {e with outcome := f} = ((review check_eebe28fada6e_4 e).1, f check_eebe28fada6e_4.subject) :=
  ⟨recorded_iff check_eebe28fada6e_4 e, outcome_independent check_eebe28fada6e_4 e f⟩
example : tests check_eebe28fada6e_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《大连市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e82e54833b5
原文节选
第五条（节选）　建设城乡一体化优质、可靠的供水体系，提高供水保障程度和应急能力，逐步推行直饮水入户。
制度和政策行动的记录与成效分核
-/
def check_eebe28fada6e_5 : Rule :=
  ⟨"建设城乡一体化优质、可靠的供水体系，提高供水保障程度和应急能力，逐步", ["推行"], "直饮水入户"⟩
theorem rule_eebe28fada6e_5 (e : Evidence) (f : String → Fact) :
    ((review check_eebe28fada6e_5 e).1 = .recorded ↔
      check_eebe28fada6e_5.verbs ≠ [] ∧ e.scope check_eebe28fada6e_5.context = .yes ∧
      e.sameSubject check_eebe28fada6e_5.subject = .yes ∧
      ∀ v ∈ check_eebe28fada6e_5.verbs, e.measure v check_eebe28fada6e_5.subject = .yes) ∧
    review check_eebe28fada6e_5 {e with outcome := f} = ((review check_eebe28fada6e_5 e).1, f check_eebe28fada6e_5.subject) :=
  ⟨recorded_iff check_eebe28fada6e_5 e, outcome_independent check_eebe28fada6e_5 e f⟩
example : tests check_eebe28fada6e_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《大连市促进科技中介服务发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b2530847f1ad3
原文节选
第十六条（节选）　科技中介服务收费实行在国家价格政策调控、引导下，主要由市场形成价格的制度。
制度和政策行动的记录与成效分核
-/
def check_48f4f5e7cbf3_16 : Rule :=
  ⟨"科技中介服务收费", ["实行"], "在国家价格政策调控、引导下，主要由市场形成价格的制度"⟩
theorem rule_48f4f5e7cbf3_16 (e : Evidence) (f : String → Fact) :
    ((review check_48f4f5e7cbf3_16 e).1 = .recorded ↔
      check_48f4f5e7cbf3_16.verbs ≠ [] ∧ e.scope check_48f4f5e7cbf3_16.context = .yes ∧
      e.sameSubject check_48f4f5e7cbf3_16.subject = .yes ∧
      ∀ v ∈ check_48f4f5e7cbf3_16.verbs, e.measure v check_48f4f5e7cbf3_16.subject = .yes) ∧
    review check_48f4f5e7cbf3_16 {e with outcome := f} = ((review check_48f4f5e7cbf3_16 e).1, f check_48f4f5e7cbf3_16.subject) :=
  ⟨recorded_iff check_48f4f5e7cbf3_16 e, outcome_independent check_48f4f5e7cbf3_16 e f⟩
example : tests check_48f4f5e7cbf3_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《大连市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176df9fe3ce09da
原文节选
第十七条（节选）　相关专项规划实行目录清单管理。
制度和政策行动的记录与成效分核
-/
def check_a10de80f26eb_17 : Rule :=
  ⟨"相关专项规划", ["实行"], "目录清单管理"⟩
theorem rule_a10de80f26eb_17 (e : Evidence) (f : String → Fact) :
    ((review check_a10de80f26eb_17 e).1 = .recorded ↔
      check_a10de80f26eb_17.verbs ≠ [] ∧ e.scope check_a10de80f26eb_17.context = .yes ∧
      e.sameSubject check_a10de80f26eb_17.subject = .yes ∧
      ∀ v ∈ check_a10de80f26eb_17.verbs, e.measure v check_a10de80f26eb_17.subject = .yes) ∧
    review check_a10de80f26eb_17 {e with outcome := f} = ((review check_a10de80f26eb_17 e).1, f check_a10de80f26eb_17.subject) :=
  ⟨recorded_iff check_a10de80f26eb_17 e, outcome_independent check_a10de80f26eb_17 e f⟩
example : tests check_a10de80f26eb_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《大连市外商投资促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018ba7ed09ff0e32
原文节选
第四条（节选）　本市按照国家对外开放总体部署，对标高标准国际投资贸易通行规则，推进从商品和要素流动型开放向规则、规制、管理、标准等制度型开放拓展，不断增强区域门户开放功能，加快建成东北亚国际航运中心、东北亚国际物流中心、区域性金融中心，打造面向东北亚开放合作新前沿。
制度和政策行动的记录与成效分核
-/
def check_f976b1814a85_4 : Rule :=
  ⟨"本市按照国家对外开放总体部署，对标高标准国际投资贸易通行规则，", ["推进"], "从商品和要素流动型开放向规则、规制、管理、标准等制度型开放拓展，不断增强区域门户开放功能，加快建成东北亚国际航运中心、东北亚国际物流中心、区域性金融中心，打造面向东北亚开放合作新前沿"⟩
theorem rule_f976b1814a85_4 (e : Evidence) (f : String → Fact) :
    ((review check_f976b1814a85_4 e).1 = .recorded ↔
      check_f976b1814a85_4.verbs ≠ [] ∧ e.scope check_f976b1814a85_4.context = .yes ∧
      e.sameSubject check_f976b1814a85_4.subject = .yes ∧
      ∀ v ∈ check_f976b1814a85_4.verbs, e.measure v check_f976b1814a85_4.subject = .yes) ∧
    review check_f976b1814a85_4 {e with outcome := f} = ((review check_f976b1814a85_4 e).1, f check_f976b1814a85_4.subject) :=
  ⟨recorded_iff check_f976b1814a85_4 e, outcome_independent check_f976b1814a85_4 e f⟩
example : tests check_f976b1814a85_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《大连市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c51a155b0350
原文节选
第十四条（节选）　鼓励有条件的医疗卫生机构设立戒烟门诊，为吸烟者提供专业的戒烟咨询、诊疗服务。
制度和政策行动的记录与成效分核
-/
def check_5201e509f8de_14 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "有条件的医疗卫生机构设立戒烟门诊，为吸烟者提供专业的戒烟咨询、诊疗服务"⟩
theorem rule_5201e509f8de_14 (e : Evidence) (f : String → Fact) :
    ((review check_5201e509f8de_14 e).1 = .recorded ↔
      check_5201e509f8de_14.verbs ≠ [] ∧ e.scope check_5201e509f8de_14.context = .yes ∧
      e.sameSubject check_5201e509f8de_14.subject = .yes ∧
      ∀ v ∈ check_5201e509f8de_14.verbs, e.measure v check_5201e509f8de_14.subject = .yes) ∧
    review check_5201e509f8de_14 {e with outcome := f} = ((review check_5201e509f8de_14 e).1, f check_5201e509f8de_14.subject) :=
  ⟨recorded_iff check_5201e509f8de_14 e, outcome_independent check_5201e509f8de_14 e f⟩
example : tests check_5201e509f8de_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《大连市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932ad3246c5350
原文节选
第十六条（节选）　倡导公民文明旅游，尊重当地风俗习惯和宗教信仰，爱护公共设施和文物古迹，保护风景名胜等旅游资源，服从景区、景点的引导和管理，不从事危及人身财产安全的活动。
制度和政策行动的记录与成效分核
-/
def check_32261f92ae51_16 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["倡导"], "公民文明旅游，尊重当地风俗习惯和宗教信仰，爱护公共设施和文物古迹，保护风景名胜等旅游资源，服从景区、景点的引导和管理，不从事危及人身财产安全的活动"⟩
theorem rule_32261f92ae51_16 (e : Evidence) (f : String → Fact) :
    ((review check_32261f92ae51_16 e).1 = .recorded ↔
      check_32261f92ae51_16.verbs ≠ [] ∧ e.scope check_32261f92ae51_16.context = .yes ∧
      e.sameSubject check_32261f92ae51_16.subject = .yes ∧
      ∀ v ∈ check_32261f92ae51_16.verbs, e.measure v check_32261f92ae51_16.subject = .yes) ∧
    review check_32261f92ae51_16 {e with outcome := f} = ((review check_32261f92ae51_16 e).1, f check_32261f92ae51_16.subject) :=
  ⟨recorded_iff check_32261f92ae51_16 e, outcome_independent check_32261f92ae51_16 e f⟩
example : tests check_32261f92ae51_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《大连市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932acef5ad0be4
原文节选
第三条（节选）　环境保护坚持保护优先、预防为主、规划先行、综合治理、公众参与、损害担责的原则。
制度和政策行动的记录与成效分核
-/
def check_320925f3caed_3 : Rule :=
  ⟨"环境保护", ["坚持"], "保护优先、预防为主、规划先行、综合治理、公众参与、损害担责的原则"⟩
theorem rule_320925f3caed_3 (e : Evidence) (f : String → Fact) :
    ((review check_320925f3caed_3 e).1 = .recorded ↔
      check_320925f3caed_3.verbs ≠ [] ∧ e.scope check_320925f3caed_3.context = .yes ∧
      e.sameSubject check_320925f3caed_3.subject = .yes ∧
      ∀ v ∈ check_320925f3caed_3.verbs, e.measure v check_320925f3caed_3.subject = .yes) ∧
    review check_320925f3caed_3 {e with outcome := f} = ((review check_320925f3caed_3 e).1, f check_320925f3caed_3.subject) :=
  ⟨recorded_iff check_320925f3caed_3 e, outcome_independent check_320925f3caed_3 e f⟩
example : tests check_320925f3caed_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
