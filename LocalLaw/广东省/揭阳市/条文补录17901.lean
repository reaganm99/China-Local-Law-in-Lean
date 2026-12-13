import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《揭阳市重点流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016931e24d3c0a91
原文节选
第三条（节选）　重点流域水环境保护坚持预防为主、保护优先、综合治理、社会参与、损害担责的原则。
制度和政策行动的记录与成效分核
-/
def check_ff3fc6fe5f77_3 : Rule :=
  ⟨"重点流域水环境保护", ["坚持"], "预防为主、保护优先、综合治理、社会参与、损害担责的原则"⟩
theorem rule_ff3fc6fe5f77_3 (e : Evidence) (f : String → Fact) :
    ((review check_ff3fc6fe5f77_3 e).1 = .recorded ↔
      check_ff3fc6fe5f77_3.verbs ≠ [] ∧ e.scope check_ff3fc6fe5f77_3.context = .yes ∧
      e.sameSubject check_ff3fc6fe5f77_3.subject = .yes ∧
      ∀ v ∈ check_ff3fc6fe5f77_3.verbs, e.measure v check_ff3fc6fe5f77_3.subject = .yes) ∧
    review check_ff3fc6fe5f77_3 {e with outcome := f} = ((review check_ff3fc6fe5f77_3 e).1, f check_ff3fc6fe5f77_3.subject) :=
  ⟨recorded_iff check_ff3fc6fe5f77_3 e, outcome_independent check_ff3fc6fe5f77_3 e f⟩
example : tests check_ff3fc6fe5f77_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
