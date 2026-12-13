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
第二十一条（节选）　农村垃圾清扫、投放责任人负责清扫责任区内的垃圾，并将生活垃圾投放至垃圾桶（箱）、收集点或者其他指定地点；
专门事项的工作原则与地方行动
-/
def check_224267fe70b0_21 : Rule :=
  ⟨"农村垃圾清扫、投放责任人", ["负责"], "清扫责任区内的垃圾，并将生活垃圾投放至垃圾桶（箱）、收集点或者其他指定地点"⟩
theorem rule_224267fe70b0_21 (e : Evidence) (f : String → Fact) :
    ((review check_224267fe70b0_21 e).1 = .recorded ↔
      check_224267fe70b0_21.verbs ≠ [] ∧ e.scope check_224267fe70b0_21.context = .yes ∧
      e.sameSubject check_224267fe70b0_21.subject = .yes ∧
      ∀ v ∈ check_224267fe70b0_21.verbs, e.measure v check_224267fe70b0_21.subject = .yes) ∧
    review check_224267fe70b0_21 {e with outcome := f} = ((review check_224267fe70b0_21 e).1, f check_224267fe70b0_21.subject) :=
  ⟨recorded_iff check_224267fe70b0_21 e, outcome_independent check_224267fe70b0_21 e f⟩
example : tests check_224267fe70b0_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
