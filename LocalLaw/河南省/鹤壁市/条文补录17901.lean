import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《鹤壁市淇河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f1a0b212281
原文节选
第七条（节选）　淇河保护实行河长制，逐级分段落实淇河保护责任。
制度和政策行动的记录与成效分核
-/
def check_b57c8a14ed80_7 : Rule :=
  ⟨"淇河保护", ["实行"], "河长制，逐级分段落实淇河保护责任"⟩
theorem rule_b57c8a14ed80_7 (e : Evidence) (f : String → Fact) :
    ((review check_b57c8a14ed80_7 e).1 = .recorded ↔
      check_b57c8a14ed80_7.verbs ≠ [] ∧ e.scope check_b57c8a14ed80_7.context = .yes ∧
      e.sameSubject check_b57c8a14ed80_7.subject = .yes ∧
      ∀ v ∈ check_b57c8a14ed80_7.verbs, e.measure v check_b57c8a14ed80_7.subject = .yes) ∧
    review check_b57c8a14ed80_7 {e with outcome := f} = ((review check_b57c8a14ed80_7 e).1, f check_b57c8a14ed80_7.subject) :=
  ⟨recorded_iff check_b57c8a14ed80_7 e, outcome_independent check_b57c8a14ed80_7 e f⟩
example : tests check_b57c8a14ed80_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
