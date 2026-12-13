import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《云浮市石材生产加工污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21082b0f80993
原文节选
第三条（节选）　石材生产加工污染防治，坚持预防为主、防治结合、综合治理、公众参与、损害担责的原则，促进生产清洁化、污染减量化、废物资源化。
制度和政策行动的记录与成效分核
-/
def check_4f588c050059_3 : Rule :=
  ⟨"石材生产加工污染防治，", ["坚持"], "预防为主、防治结合、综合治理、公众参与、损害担责的原则，促进生产清洁化、污染减量化、废物资源化"⟩
theorem rule_4f588c050059_3 (e : Evidence) (f : String → Fact) :
    ((review check_4f588c050059_3 e).1 = .recorded ↔
      check_4f588c050059_3.verbs ≠ [] ∧ e.scope check_4f588c050059_3.context = .yes ∧
      e.sameSubject check_4f588c050059_3.subject = .yes ∧
      ∀ v ∈ check_4f588c050059_3.verbs, e.measure v check_4f588c050059_3.subject = .yes) ∧
    review check_4f588c050059_3 {e with outcome := f} = ((review check_4f588c050059_3 e).1, f check_4f588c050059_3.subject) :=
  ⟨recorded_iff check_4f588c050059_3 e, outcome_independent check_4f588c050059_3 e f⟩
example : tests check_4f588c050059_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
