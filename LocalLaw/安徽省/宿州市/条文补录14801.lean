import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《宿州市农村垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0853433a41389
原文节选
第二十二条（节选）　提倡农村垃圾分类投放、分类收集、分类运输和分类处置。
工作措施与目标分列核对
-/
def check_224267fe70b0_22 : Rule :=
  ⟨"", ["提倡"], "农村垃圾分类投放、分类收集、分类运输和分类处置"⟩
theorem rule_224267fe70b0_22 (e : Evidence) (f : String → Fact) :
    ((review check_224267fe70b0_22 e).1 = .recorded ↔
      check_224267fe70b0_22.verbs ≠ [] ∧ e.scope check_224267fe70b0_22.context = .yes ∧
      e.sameSubject check_224267fe70b0_22.subject = .yes ∧
      ∀ v ∈ check_224267fe70b0_22.verbs, e.measure v check_224267fe70b0_22.subject = .yes) ∧
    review check_224267fe70b0_22 {e with outcome := f} = ((review check_224267fe70b0_22 e).1, f check_224267fe70b0_22.subject) :=
  ⟨recorded_iff check_224267fe70b0_22 e, outcome_independent check_224267fe70b0_22 e f⟩
example : tests check_224267fe70b0_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
