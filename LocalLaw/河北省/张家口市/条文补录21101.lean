import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《张家口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6118f7632ce4
原文节选
第二十二条（节选）　遵守物业管理区域内共有部位和共用设施设备的使用、公共秩序和环境卫生的维护以及应对突发事件等方面的制度要求；
地方治理明确措施的记录
-/
def check_499e39475d2a_22 : Rule :=
  ⟨"按原文核实本地适用主体、条件及例外", ["遵守"], "物业管理区域内共有部位和共用设施设备的使用、公共秩序和环境卫生的维护以及应对突发事件等方面的制度要求"⟩
theorem rule_499e39475d2a_22 (e : Evidence) (f : String → Fact) :
    ((review check_499e39475d2a_22 e).1 = .recorded ↔
      check_499e39475d2a_22.verbs ≠ [] ∧ e.scope check_499e39475d2a_22.context = .yes ∧
      e.sameSubject check_499e39475d2a_22.subject = .yes ∧
      ∀ v ∈ check_499e39475d2a_22.verbs, e.measure v check_499e39475d2a_22.subject = .yes) ∧
    review check_499e39475d2a_22 {e with outcome := f} = ((review check_499e39475d2a_22 e).1, f check_499e39475d2a_22.subject) :=
  ⟨recorded_iff check_499e39475d2a_22 e, outcome_independent check_499e39475d2a_22 e f⟩
example : tests check_499e39475d2a_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
