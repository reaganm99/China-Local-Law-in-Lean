import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《兰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b6db5a6734c
原文节选
第四十条（节选）　积极开展老年疾病防治、认知障碍干预、意外伤害预防、心理健康与关怀等健康促进活动，提升老年人健康生活水平。
制度和政策行动的记录与成效分核
-/
def check_e0f019f0edb5_40 : Rule :=
  ⟨"积极", ["开展"], "老年疾病防治、认知障碍干预、意外伤害预防、心理健康与关怀等健康促进活动，提升老年人健康生活水平"⟩
theorem rule_e0f019f0edb5_40 (e : Evidence) (f : String → Fact) :
    ((review check_e0f019f0edb5_40 e).1 = .recorded ↔
      check_e0f019f0edb5_40.verbs ≠ [] ∧ e.scope check_e0f019f0edb5_40.context = .yes ∧
      e.sameSubject check_e0f019f0edb5_40.subject = .yes ∧
      ∀ v ∈ check_e0f019f0edb5_40.verbs, e.measure v check_e0f019f0edb5_40.subject = .yes) ∧
    review check_e0f019f0edb5_40 {e with outcome := f} = ((review check_e0f019f0edb5_40 e).1, f check_e0f019f0edb5_40.subject) :=
  ⟨recorded_iff check_e0f019f0edb5_40 e, outcome_independent check_e0f019f0edb5_40 e f⟩
example : tests check_e0f019f0edb5_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《兰州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4e5dd2d356d
原文节选
第五十七条（节选）　突出山水城市整体格局和组团城市特色，提升城市品质，完善城市功能，推进片区、街区规制，建立与宜居城市相适应的开敞空间系统，建立山、河、园相融合的山水城市景观风貌。
制度和政策行动的记录与成效分核
-/
def check_63e4f5ba690c_57 : Rule :=
  ⟨"突出山水城市整体格局和组团城市特色，提升城市品质，", ["完善"], "城市功能，推进片区、街区规制，建立与宜居城市相适应的开敞空间系统，建立山、河、园相融合的山水城市景观风貌"⟩
theorem rule_63e4f5ba690c_57 (e : Evidence) (f : String → Fact) :
    ((review check_63e4f5ba690c_57 e).1 = .recorded ↔
      check_63e4f5ba690c_57.verbs ≠ [] ∧ e.scope check_63e4f5ba690c_57.context = .yes ∧
      e.sameSubject check_63e4f5ba690c_57.subject = .yes ∧
      ∀ v ∈ check_63e4f5ba690c_57.verbs, e.measure v check_63e4f5ba690c_57.subject = .yes) ∧
    review check_63e4f5ba690c_57 {e with outcome := f} = ((review check_63e4f5ba690c_57 e).1, f check_63e4f5ba690c_57.subject) :=
  ⟨recorded_iff check_63e4f5ba690c_57 e, outcome_independent check_63e4f5ba690c_57 e f⟩
example : tests check_63e4f5ba690c_57 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《兰州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03dbcef3c49a3
原文节选
第三条（节选）　大气污染防治坚持预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责的原则。
制度和政策行动的记录与成效分核
-/
def check_50618bb65177_3 : Rule :=
  ⟨"大气污染防治", ["坚持"], "预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责的原则"⟩
theorem rule_50618bb65177_3 (e : Evidence) (f : String → Fact) :
    ((review check_50618bb65177_3 e).1 = .recorded ↔
      check_50618bb65177_3.verbs ≠ [] ∧ e.scope check_50618bb65177_3.context = .yes ∧
      e.sameSubject check_50618bb65177_3.subject = .yes ∧
      ∀ v ∈ check_50618bb65177_3.verbs, e.measure v check_50618bb65177_3.subject = .yes) ∧
    review check_50618bb65177_3 {e with outcome := f} = ((review check_50618bb65177_3 e).1, f check_50618bb65177_3.subject) :=
  ⟨recorded_iff check_50618bb65177_3 e, outcome_independent check_50618bb65177_3 e f⟩
example : tests check_50618bb65177_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《兰州市文明城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199287d786275eb
原文节选
第二十四条（节选）　坚持党建引领构建田字型基层治理体系，健全城乡基层综合服务设施，完善网格化管理、精细化服务、信息化支撑、开放共享的基层治理模式。
制度和政策行动的记录与成效分核
-/
def check_24ab4220355f_24 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["坚持"], "党建引领构建田字型基层治理体系，健全城乡基层综合服务设施，完善网格化管理、精细化服务、信息化支撑、开放共享的基层治理模式"⟩
theorem rule_24ab4220355f_24 (e : Evidence) (f : String → Fact) :
    ((review check_24ab4220355f_24 e).1 = .recorded ↔
      check_24ab4220355f_24.verbs ≠ [] ∧ e.scope check_24ab4220355f_24.context = .yes ∧
      e.sameSubject check_24ab4220355f_24.subject = .yes ∧
      ∀ v ∈ check_24ab4220355f_24.verbs, e.measure v check_24ab4220355f_24.subject = .yes) ∧
    review check_24ab4220355f_24 {e with outcome := f} = ((review check_24ab4220355f_24 e).1, f check_24ab4220355f_24.subject) :=
  ⟨recorded_iff check_24ab4220355f_24 e, outcome_independent check_24ab4220355f_24 e f⟩
example : tests check_24ab4220355f_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《兰州市机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03dbb30df764d
原文节选
第三条（节选）　机动车排气污染防治坚持预防为主、防控结合、系统治理、生态优先、绿色发展、公众参与、损害担责的原则。
制度和政策行动的记录与成效分核
-/
def check_cb1297de6897_3 : Rule :=
  ⟨"机动车排气污染防治", ["坚持"], "预防为主、防控结合、系统治理、生态优先、绿色发展、公众参与、损害担责的原则"⟩
theorem rule_cb1297de6897_3 (e : Evidence) (f : String → Fact) :
    ((review check_cb1297de6897_3 e).1 = .recorded ↔
      check_cb1297de6897_3.verbs ≠ [] ∧ e.scope check_cb1297de6897_3.context = .yes ∧
      e.sameSubject check_cb1297de6897_3.subject = .yes ∧
      ∀ v ∈ check_cb1297de6897_3.verbs, e.measure v check_cb1297de6897_3.subject = .yes) ∧
    review check_cb1297de6897_3 {e with outcome := f} = ((review check_cb1297de6897_3 e).1, f check_cb1297de6897_3.subject) :=
  ⟨recorded_iff check_cb1297de6897_3 e, outcome_independent check_cb1297de6897_3 e f⟩
example : tests check_cb1297de6897_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《兰州市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a3e3d19a1
原文节选
第三条（节选）　殡葬管理工作坚持积极地、有步骤地实行火葬，改革土葬，节约殡葬用地，革除丧葬陋俗，提倡文明节俭办丧事的方针。
制度和政策行动的记录与成效分核
-/
def check_1bbf353f357e_3 : Rule :=
  ⟨"殡葬管理工作", ["坚持"], "积极地、有步骤地实行火葬，改革土葬，节约殡葬用地，革除丧葬陋俗，提倡文明节俭办丧事的方针"⟩
theorem rule_1bbf353f357e_3 (e : Evidence) (f : String → Fact) :
    ((review check_1bbf353f357e_3 e).1 = .recorded ↔
      check_1bbf353f357e_3.verbs ≠ [] ∧ e.scope check_1bbf353f357e_3.context = .yes ∧
      e.sameSubject check_1bbf353f357e_3.subject = .yes ∧
      ∀ v ∈ check_1bbf353f357e_3.verbs, e.measure v check_1bbf353f357e_3.subject = .yes) ∧
    review check_1bbf353f357e_3 {e with outcome := f} = ((review check_1bbf353f357e_3 e).1, f check_1bbf353f357e_3.subject) :=
  ⟨recorded_iff check_1bbf353f357e_3 e, outcome_independent check_1bbf353f357e_3 e f⟩
example : tests check_1bbf353f357e_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《兰州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4d346e33515
原文节选
第三条（节选）　本市爱国卫生工作实行政府组织、部门协作、属地管理、全民参与、科学治理、社会监督的原则。
制度和政策行动的记录与成效分核
-/
def check_8633607682b5_3 : Rule :=
  ⟨"本市爱国卫生工作", ["实行"], "政府组织、部门协作、属地管理、全民参与、科学治理、社会监督的原则"⟩
theorem rule_8633607682b5_3 (e : Evidence) (f : String → Fact) :
    ((review check_8633607682b5_3 e).1 = .recorded ↔
      check_8633607682b5_3.verbs ≠ [] ∧ e.scope check_8633607682b5_3.context = .yes ∧
      e.sameSubject check_8633607682b5_3.subject = .yes ∧
      ∀ v ∈ check_8633607682b5_3.verbs, e.measure v check_8633607682b5_3.subject = .yes) ∧
    review check_8633607682b5_3 {e with outcome := f} = ((review check_8633607682b5_3 e).1, f check_8633607682b5_3.subject) :=
  ⟨recorded_iff check_8633607682b5_3 e, outcome_independent check_8633607682b5_3 e f⟩
example : tests check_8633607682b5_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
