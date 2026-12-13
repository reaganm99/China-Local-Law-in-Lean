import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《周口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f7b5bc22520
原文节选
第四条（节选）　文明行为促进工作坚持倡导、鼓励、教育、惩戒相结合的原则，在党委的统一领导下，政府组织推进，部门各负其责，社会共同参与，形成共建、共治、共享的长效机制。
制度和政策行动的记录与成效分核
-/
def check_eb4b1286092b_4 : Rule :=
  ⟨"文明行为促进工作", ["坚持"], "倡导、鼓励、教育、惩戒相结合的原则，在党委的统一领导下，政府组织推进，部门各负其责，社会共同参与，形成共建、共治、共享的长效机制"⟩
theorem rule_eb4b1286092b_4 (e : Evidence) (f : String → Fact) :
    ((review check_eb4b1286092b_4 e).1 = .recorded ↔
      check_eb4b1286092b_4.verbs ≠ [] ∧ e.scope check_eb4b1286092b_4.context = .yes ∧
      e.sameSubject check_eb4b1286092b_4.subject = .yes ∧
      ∀ v ∈ check_eb4b1286092b_4.verbs, e.measure v check_eb4b1286092b_4.subject = .yes) ∧
    review check_eb4b1286092b_4 {e with outcome := f} = ((review check_eb4b1286092b_4 e).1, f check_eb4b1286092b_4.subject) :=
  ⟨recorded_iff check_eb4b1286092b_4 e, outcome_independent check_eb4b1286092b_4 e f⟩
example : tests check_eb4b1286092b_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
