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
第二十三条（节选）　市、县（区）人民政府整合婚纱摄影、住宿餐饮、旅游景区（点）、旅行社等资源，培育婚恋旅拍新业态，举办特色婚恋活动，打造蜜月旅行精品线路，构建婚恋旅游全产业链条。
地方治理明确措施的记录
-/
def check_f15b0f499e32_23 : Rule :=
  ⟨"市、县（区）人民政府整合婚纱摄影、住宿餐饮、旅游景区（点）、旅行社等资源，", ["培育"], "婚恋旅拍新业态"⟩
theorem rule_f15b0f499e32_23 (e : Evidence) (f : String → Fact) :
    ((review check_f15b0f499e32_23 e).1 = .recorded ↔
      check_f15b0f499e32_23.verbs ≠ [] ∧ e.scope check_f15b0f499e32_23.context = .yes ∧
      e.sameSubject check_f15b0f499e32_23.subject = .yes ∧
      ∀ v ∈ check_f15b0f499e32_23.verbs, e.measure v check_f15b0f499e32_23.subject = .yes) ∧
    review check_f15b0f499e32_23 {e with outcome := f} = ((review check_f15b0f499e32_23 e).1, f check_f15b0f499e32_23.subject) :=
  ⟨recorded_iff check_f15b0f499e32_23 e, outcome_independent check_f15b0f499e32_23 e f⟩
example : tests check_f15b0f499e32_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
