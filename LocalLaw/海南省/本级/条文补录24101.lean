import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《海南省林长制规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c1c3578b679e
原文节选
第六条（节选）　本省实行林长责任区负责制。
地方措施的行为与目标分别核实
-/
def check_6da3d22aaf0e_6 : Rule :=
  ⟨"本省", ["实行"], "林长责任区负责制"⟩
theorem rule_6da3d22aaf0e_6 (e : Evidence) (f : String → Fact) :
    ((review check_6da3d22aaf0e_6 e).1 = .recorded ↔
      check_6da3d22aaf0e_6.verbs ≠ [] ∧ e.scope check_6da3d22aaf0e_6.context = .yes ∧
      e.sameSubject check_6da3d22aaf0e_6.subject = .yes ∧
      ∀ v ∈ check_6da3d22aaf0e_6.verbs, e.measure v check_6da3d22aaf0e_6.subject = .yes) ∧
    review check_6da3d22aaf0e_6 {e with outcome := f} = ((review check_6da3d22aaf0e_6 e).1, f check_6da3d22aaf0e_6.subject) :=
  ⟨recorded_iff check_6da3d22aaf0e_6 e, outcome_independent check_6da3d22aaf0e_6 e f⟩
example : tests check_6da3d22aaf0e_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
