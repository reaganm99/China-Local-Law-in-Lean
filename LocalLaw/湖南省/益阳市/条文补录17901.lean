import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《益阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a1002957c5d
原文节选
第四条（节选）　扬尘污染防治坚持政府主导、部门监管、公众参与、损害担责的原则，实行源头控制、防治结合、综合治理。
制度和政策行动的记录与成效分核
-/
def check_729396205fcc_4 : Rule :=
  ⟨"扬尘污染防治", ["坚持"], "政府主导、部门监管、公众参与、损害担责的原则，实行源头控制、防治结合、综合治理"⟩
theorem rule_729396205fcc_4 (e : Evidence) (f : String → Fact) :
    ((review check_729396205fcc_4 e).1 = .recorded ↔
      check_729396205fcc_4.verbs ≠ [] ∧ e.scope check_729396205fcc_4.context = .yes ∧
      e.sameSubject check_729396205fcc_4.subject = .yes ∧
      ∀ v ∈ check_729396205fcc_4.verbs, e.measure v check_729396205fcc_4.subject = .yes) ∧
    review check_729396205fcc_4 {e with outcome := f} = ((review check_729396205fcc_4 e).1, f check_729396205fcc_4.subject) :=
  ⟨recorded_iff check_729396205fcc_4 e, outcome_independent check_729396205fcc_4 e f⟩
example : tests check_729396205fcc_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
