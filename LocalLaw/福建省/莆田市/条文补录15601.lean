import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《莆田市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558686d02745
原文节选
第二十九条（节选）　推进新时代文明实践中心、所、站建设。
地方行动与政策成效分开记录
-/
def check_cbbd90c03a4a_29 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推进"], "新时代文明实践中心、所、站建设"⟩
theorem rule_cbbd90c03a4a_29 (e : Evidence) (f : String → Fact) :
    ((review check_cbbd90c03a4a_29 e).1 = .recorded ↔
      check_cbbd90c03a4a_29.verbs ≠ [] ∧ e.scope check_cbbd90c03a4a_29.context = .yes ∧
      e.sameSubject check_cbbd90c03a4a_29.subject = .yes ∧
      ∀ v ∈ check_cbbd90c03a4a_29.verbs, e.measure v check_cbbd90c03a4a_29.subject = .yes) ∧
    review check_cbbd90c03a4a_29 {e with outcome := f} = ((review check_cbbd90c03a4a_29 e).1, f check_cbbd90c03a4a_29.subject) :=
  ⟨recorded_iff check_cbbd90c03a4a_29 e, outcome_independent check_cbbd90c03a4a_29 e f⟩
example : tests check_cbbd90c03a4a_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
