import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《濮阳市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e35e2da65b2
原文节选
第三条（节选）　农村生活垃圾治理遵循政府主导、属地管理、社会参与、因地制宜、源头治理、综合利用的原则，促进农村生活垃圾的减量化、资源化、无害化。
制度和政策行动的记录与成效分核
-/
def check_409e03e541f8_3 : Rule :=
  ⟨"农村生活垃圾治理", ["遵循"], "政府主导、属地管理、社会参与、因地制宜、源头治理、综合利用的原则，促进农村生活垃圾的减量化、资源化、无害化"⟩
theorem rule_409e03e541f8_3 (e : Evidence) (f : String → Fact) :
    ((review check_409e03e541f8_3 e).1 = .recorded ↔
      check_409e03e541f8_3.verbs ≠ [] ∧ e.scope check_409e03e541f8_3.context = .yes ∧
      e.sameSubject check_409e03e541f8_3.subject = .yes ∧
      ∀ v ∈ check_409e03e541f8_3.verbs, e.measure v check_409e03e541f8_3.subject = .yes) ∧
    review check_409e03e541f8_3 {e with outcome := f} = ((review check_409e03e541f8_3 e).1, f check_409e03e541f8_3.subject) :=
  ⟨recorded_iff check_409e03e541f8_3 e, outcome_independent check_409e03e541f8_3 e f⟩
example : tests check_409e03e541f8_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《濮阳市散煤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e33369a4e41
原文节选
第三条（节选）　散煤污染防治坚持政府主导、属地管理、公众参与、防治结合、损害担责的原则。
制度和政策行动的记录与成效分核
-/
def check_e4025a4eb01d_3 : Rule :=
  ⟨"散煤污染防治", ["坚持"], "政府主导、属地管理、公众参与、防治结合、损害担责的原则"⟩
theorem rule_e4025a4eb01d_3 (e : Evidence) (f : String → Fact) :
    ((review check_e4025a4eb01d_3 e).1 = .recorded ↔
      check_e4025a4eb01d_3.verbs ≠ [] ∧ e.scope check_e4025a4eb01d_3.context = .yes ∧
      e.sameSubject check_e4025a4eb01d_3.subject = .yes ∧
      ∀ v ∈ check_e4025a4eb01d_3.verbs, e.measure v check_e4025a4eb01d_3.subject = .yes) ∧
    review check_e4025a4eb01d_3 {e with outcome := f} = ((review check_e4025a4eb01d_3 e).1, f check_e4025a4eb01d_3.subject) :=
  ⟨recorded_iff check_e4025a4eb01d_3 e, outcome_independent check_e4025a4eb01d_3 e f⟩
example : tests check_e4025a4eb01d_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
