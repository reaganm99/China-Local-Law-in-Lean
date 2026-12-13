import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《东莞市挥发性有机物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd83562c86968
原文节选
第三条（节选）　挥发性有机物污染防治坚持源头控制、综合治理、绿色发展、公众参与、损害担责的原则。
制度和政策行动的记录与成效分核
-/
def check_f323c20a92b8_3 : Rule :=
  ⟨"挥发性有机物污染防治", ["坚持"], "源头控制、综合治理、绿色发展、公众参与、损害担责的原则"⟩
theorem rule_f323c20a92b8_3 (e : Evidence) (f : String → Fact) :
    ((review check_f323c20a92b8_3 e).1 = .recorded ↔
      check_f323c20a92b8_3.verbs ≠ [] ∧ e.scope check_f323c20a92b8_3.context = .yes ∧
      e.sameSubject check_f323c20a92b8_3.subject = .yes ∧
      ∀ v ∈ check_f323c20a92b8_3.verbs, e.measure v check_f323c20a92b8_3.subject = .yes) ∧
    review check_f323c20a92b8_3 {e with outcome := f} = ((review check_f323c20a92b8_3 e).1, f check_f323c20a92b8_3.subject) :=
  ⟨recorded_iff check_f323c20a92b8_3 e, outcome_independent check_f323c20a92b8_3 e f⟩
example : tests check_f323c20a92b8_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
