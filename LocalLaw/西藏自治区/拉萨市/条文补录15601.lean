import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《拉萨市全域旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977cc3900061e4
原文节选
第二十二条（节选）　市、县（区）人民政府鼓励和支持社会力量挖掘地方特色饮食文化，以“西藏老字号”、“拉萨老字号”、地标美食等名优评选活动为依托，结合地域文化、民族风情和拉萨历史故事，创建拉萨美食名店、拉萨美食品牌菜肴，建设特色旅游美食街区；
同一事项的两项地方行动记录
-/
def check_f15b0f499e32_22 : Rule :=
  ⟨"市、县（区）人民政府", ["鼓励", "支持"], "社会力量挖掘地方特色饮食文化，以“西藏老字号”、“拉萨老字号”、地标美食等名优评选活动为依托，结合地域文化、民族风情和拉萨历史故事，创建拉萨美食名店、拉萨美食品牌菜肴，建设特色旅游美食街区"⟩
theorem rule_f15b0f499e32_22 (e : Evidence) (f : String → Fact) :
    ((review check_f15b0f499e32_22 e).1 = .recorded ↔
      check_f15b0f499e32_22.verbs ≠ [] ∧ e.scope check_f15b0f499e32_22.context = .yes ∧
      e.sameSubject check_f15b0f499e32_22.subject = .yes ∧
      ∀ v ∈ check_f15b0f499e32_22.verbs, e.measure v check_f15b0f499e32_22.subject = .yes) ∧
    review check_f15b0f499e32_22 {e with outcome := f} = ((review check_f15b0f499e32_22 e).1, f check_f15b0f499e32_22.subject) :=
  ⟨recorded_iff check_f15b0f499e32_22 e, outcome_independent check_f15b0f499e32_22 e f⟩
example : tests check_f15b0f499e32_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《拉萨市全域旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977cc3900061e4
原文节选
第二十四条（节选）　市、县（区）人民政府鼓励和支持利用生态资源、藏医药资源等，开发养老、养生等特色生态康养旅游项目。
同一事项的两项地方行动记录
-/
def check_f15b0f499e32_24 : Rule :=
  ⟨"市、县（区）人民政府", ["鼓励", "支持"], "利用生态资源、藏医药资源等，开发养老、养生等特色生态康养旅游项目"⟩
theorem rule_f15b0f499e32_24 (e : Evidence) (f : String → Fact) :
    ((review check_f15b0f499e32_24 e).1 = .recorded ↔
      check_f15b0f499e32_24.verbs ≠ [] ∧ e.scope check_f15b0f499e32_24.context = .yes ∧
      e.sameSubject check_f15b0f499e32_24.subject = .yes ∧
      ∀ v ∈ check_f15b0f499e32_24.verbs, e.measure v check_f15b0f499e32_24.subject = .yes) ∧
    review check_f15b0f499e32_24 {e with outcome := f} = ((review check_f15b0f499e32_24 e).1, f check_f15b0f499e32_24.subject) :=
  ⟨recorded_iff check_f15b0f499e32_24 e, outcome_independent check_f15b0f499e32_24 e f⟩
example : tests check_f15b0f499e32_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《拉萨市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ee2d3a8527507
原文节选
第二十条（节选）　建立不文明行为重点治理清单制度，对常见的、突出的不文明行为实施重点治理。
地方行动与政策成效分开记录
-/
def check_4f8c9b50beff_20 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "不文明行为重点治理清单制度，对常见的、突出的不文明行为实施重点治理"⟩
theorem rule_4f8c9b50beff_20 (e : Evidence) (f : String → Fact) :
    ((review check_4f8c9b50beff_20 e).1 = .recorded ↔
      check_4f8c9b50beff_20.verbs ≠ [] ∧ e.scope check_4f8c9b50beff_20.context = .yes ∧
      e.sameSubject check_4f8c9b50beff_20.subject = .yes ∧
      ∀ v ∈ check_4f8c9b50beff_20.verbs, e.measure v check_4f8c9b50beff_20.subject = .yes) ∧
    review check_4f8c9b50beff_20 {e with outcome := f} = ((review check_4f8c9b50beff_20 e).1, f check_4f8c9b50beff_20.subject) :=
  ⟨recorded_iff check_4f8c9b50beff_20 e, outcome_independent check_4f8c9b50beff_20 e f⟩
example : tests check_4f8c9b50beff_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
