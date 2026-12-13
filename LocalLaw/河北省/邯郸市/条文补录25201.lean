import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《邯郸市防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d066f5e3d
原文节选
第六条（节选）　防汛抗洪工作实行行政首长负责制、分级负责制、分部门负责制、技术参谋责任制、防汛岗位责任制。
制度实行的事项与前提
-/
def check_2870ed6439a8_6 : Rule :=
  ⟨"防汛抗洪工作", ["实行"], "行政首长负责制、分级负责制、分部门负责制、技术参谋责任制、防汛岗位责任制"⟩
theorem rule_2870ed6439a8_6 (e : Evidence) (f : String → Fact) :
    ((review check_2870ed6439a8_6 e).1 = .recorded ↔
      check_2870ed6439a8_6.verbs ≠ [] ∧ e.scope check_2870ed6439a8_6.context = .yes ∧
      e.sameSubject check_2870ed6439a8_6.subject = .yes ∧
      ∀ v ∈ check_2870ed6439a8_6.verbs, e.measure v check_2870ed6439a8_6.subject = .yes) ∧
    review check_2870ed6439a8_6 {e with outcome := f} = ((review check_2870ed6439a8_6 e).1, f check_2870ed6439a8_6.subject) :=
  ⟨recorded_iff check_2870ed6439a8_6 e, outcome_independent check_2870ed6439a8_6 e f⟩
example : tests check_2870ed6439a8_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
