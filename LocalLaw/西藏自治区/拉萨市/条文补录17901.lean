import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《拉萨市中心城区水系保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8506580d68a2
原文节选
第三条（节选）　水系保护坚持全面规划、保护优先、统一管理、综合治理、公众参与、损害担责的原则，与拉萨河、拉鲁湿地系统保护、协同保护。
制度和政策行动的记录与成效分核
-/
def check_235a1e614333_3 : Rule :=
  ⟨"水系保护", ["坚持"], "全面规划、保护优先、统一管理、综合治理、公众参与、损害担责的原则，与拉萨河、拉鲁湿地系统保护、协同保护"⟩
theorem rule_235a1e614333_3 (e : Evidence) (f : String → Fact) :
    ((review check_235a1e614333_3 e).1 = .recorded ↔
      check_235a1e614333_3.verbs ≠ [] ∧ e.scope check_235a1e614333_3.context = .yes ∧
      e.sameSubject check_235a1e614333_3.subject = .yes ∧
      ∀ v ∈ check_235a1e614333_3.verbs, e.measure v check_235a1e614333_3.subject = .yes) ∧
    review check_235a1e614333_3 {e with outcome := f} = ((review check_235a1e614333_3 e).1, f check_235a1e614333_3.subject) :=
  ⟨recorded_iff check_235a1e614333_3 e, outcome_independent check_235a1e614333_3 e f⟩
example : tests check_235a1e614333_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《拉萨市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790744a8d75ecc
原文节选
第三十条（节选）　常务委员会围绕全市工作大局和人民群众普遍关注的热点难点问题，在广泛征求各方意见的基础上，开展专题询问。
制度和政策行动的记录与成效分核
-/
def check_53f650789672_30 : Rule :=
  ⟨"常务委员会围绕全市工作大局和人民群众普遍关注的热点难点问题，在广泛征求各方意见的基础上，", ["开展"], "专题询问"⟩
theorem rule_53f650789672_30 (e : Evidence) (f : String → Fact) :
    ((review check_53f650789672_30 e).1 = .recorded ↔
      check_53f650789672_30.verbs ≠ [] ∧ e.scope check_53f650789672_30.context = .yes ∧
      e.sameSubject check_53f650789672_30.subject = .yes ∧
      ∀ v ∈ check_53f650789672_30.verbs, e.measure v check_53f650789672_30.subject = .yes) ∧
    review check_53f650789672_30 {e with outcome := f} = ((review check_53f650789672_30 e).1, f check_53f650789672_30.subject) :=
  ⟨recorded_iff check_53f650789672_30 e, outcome_independent check_53f650789672_30 e f⟩
example : tests check_53f650789672_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《拉萨市全域旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977cc3900061e4
原文节选
第十九条（节选）　市、县（区）人民政府依托当地资源禀赋建设唐卡、藏香、藏毯等非物质文化遗产文创基地，推动数字艺术与手工艺融合，开发特色文创产品。
制度和政策行动的记录与成效分核
-/
def check_f15b0f499e32_19 : Rule :=
  ⟨"市、县（区）人民政府依托当地资源禀赋建设唐卡、藏香、藏毯等非物质文化遗产文创基地，", ["推动"], "数字艺术与手工艺融合，开发特色文创产品"⟩
theorem rule_f15b0f499e32_19 (e : Evidence) (f : String → Fact) :
    ((review check_f15b0f499e32_19 e).1 = .recorded ↔
      check_f15b0f499e32_19.verbs ≠ [] ∧ e.scope check_f15b0f499e32_19.context = .yes ∧
      e.sameSubject check_f15b0f499e32_19.subject = .yes ∧
      ∀ v ∈ check_f15b0f499e32_19.verbs, e.measure v check_f15b0f499e32_19.subject = .yes) ∧
    review check_f15b0f499e32_19 {e with outcome := f} = ((review check_f15b0f499e32_19 e).1, f check_f15b0f499e32_19.subject) :=
  ⟨recorded_iff check_f15b0f499e32_19 e, outcome_independent check_f15b0f499e32_19 e f⟩
example : tests check_f15b0f499e32_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《拉萨市全域旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977cc3900061e4
原文节选
第二十八条（节选）　市、县（区）人民政府依托沟域自然和人文景观资源优势，依法推进休闲观光体验、民俗文化传承、文化旅游创意和科普教育基地建设，构建具有区域特色的沟域旅游产业集聚区。
制度和政策行动的记录与成效分核
-/
def check_f15b0f499e32_28 : Rule :=
  ⟨"市、县（区）人民政府依托沟域自然和人文景观资源优势，依法", ["推进"], "休闲观光体验、民俗文化传承、文化旅游创意和科普教育基地建设，构建具有区域特色的沟域旅游产业集聚区"⟩
theorem rule_f15b0f499e32_28 (e : Evidence) (f : String → Fact) :
    ((review check_f15b0f499e32_28 e).1 = .recorded ↔
      check_f15b0f499e32_28.verbs ≠ [] ∧ e.scope check_f15b0f499e32_28.context = .yes ∧
      e.sameSubject check_f15b0f499e32_28.subject = .yes ∧
      ∀ v ∈ check_f15b0f499e32_28.verbs, e.measure v check_f15b0f499e32_28.subject = .yes) ∧
    review check_f15b0f499e32_28 {e with outcome := f} = ((review check_f15b0f499e32_28 e).1, f check_f15b0f499e32_28.subject) :=
  ⟨recorded_iff check_f15b0f499e32_28 e, outcome_independent check_f15b0f499e32_28 e f⟩
example : tests check_f15b0f499e32_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《拉萨市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeacde241570
原文节选
第三条（节选）　养犬管理实行严格管理、禁限结合、养犬人自律、基层组织参与、社会公众监督相结合的原则。
制度和政策行动的记录与成效分核
-/
def check_d62ee5de5ed7_3 : Rule :=
  ⟨"养犬管理", ["实行"], "严格管理、禁限结合、养犬人自律、基层组织参与、社会公众监督相结合的原则"⟩
theorem rule_d62ee5de5ed7_3 (e : Evidence) (f : String → Fact) :
    ((review check_d62ee5de5ed7_3 e).1 = .recorded ↔
      check_d62ee5de5ed7_3.verbs ≠ [] ∧ e.scope check_d62ee5de5ed7_3.context = .yes ∧
      e.sameSubject check_d62ee5de5ed7_3.subject = .yes ∧
      ∀ v ∈ check_d62ee5de5ed7_3.verbs, e.measure v check_d62ee5de5ed7_3.subject = .yes) ∧
    review check_d62ee5de5ed7_3 {e with outcome := f} = ((review check_d62ee5de5ed7_3 e).1, f check_d62ee5de5ed7_3.subject) :=
  ⟨recorded_iff check_d62ee5de5ed7_3 e, outcome_independent check_d62ee5de5ed7_3 e f⟩
example : tests check_d62ee5de5ed7_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《拉萨市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ee2d3a8527507
原文节选
第三条（节选）　文明行为促进工作坚持党委领导、政府实施、社会协同、全民参与的原则，健全法治与德治、倡导与约束、自律与他律相结合的长效工作机制。
制度和政策行动的记录与成效分核
-/
def check_4f8c9b50beff_3 : Rule :=
  ⟨"文明行为促进工作", ["坚持"], "党委领导、政府实施、社会协同、全民参与的原则，健全法治与德治、倡导与约束、自律与他律相结合的长效工作机制"⟩
theorem rule_4f8c9b50beff_3 (e : Evidence) (f : String → Fact) :
    ((review check_4f8c9b50beff_3 e).1 = .recorded ↔
      check_4f8c9b50beff_3.verbs ≠ [] ∧ e.scope check_4f8c9b50beff_3.context = .yes ∧
      e.sameSubject check_4f8c9b50beff_3.subject = .yes ∧
      ∀ v ∈ check_4f8c9b50beff_3.verbs, e.measure v check_4f8c9b50beff_3.subject = .yes) ∧
    review check_4f8c9b50beff_3 {e with outcome := f} = ((review check_4f8c9b50beff_3 e).1, f check_4f8c9b50beff_3.subject) :=
  ⟨recorded_iff check_4f8c9b50beff_3 e, outcome_independent check_4f8c9b50beff_3 e f⟩
example : tests check_4f8c9b50beff_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
