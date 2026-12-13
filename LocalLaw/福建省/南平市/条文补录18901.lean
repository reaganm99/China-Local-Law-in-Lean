import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《南平市城市防洪排涝管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67ded1146b69
原文节选
第三条（节选）　城市防洪排涝工作实行系统规划、统筹兼顾，预防为主、综合治理，因地制宜、一城一策，政府主导、社会参与的原则。
专门事项的工作原则与地方行动
-/
def check_1d6a08926a99_3 : Rule :=
  ⟨"城市防洪排涝工作", ["实行"], "系统规划、统筹兼顾，预防为主、综合治理，因地制宜、一城一策，政府主导、社会参与的原则"⟩
theorem rule_1d6a08926a99_3 (e : Evidence) (f : String → Fact) :
    ((review check_1d6a08926a99_3 e).1 = .recorded ↔
      check_1d6a08926a99_3.verbs ≠ [] ∧ e.scope check_1d6a08926a99_3.context = .yes ∧
      e.sameSubject check_1d6a08926a99_3.subject = .yes ∧
      ∀ v ∈ check_1d6a08926a99_3.verbs, e.measure v check_1d6a08926a99_3.subject = .yes) ∧
    review check_1d6a08926a99_3 {e with outcome := f} = ((review check_1d6a08926a99_3 e).1, f check_1d6a08926a99_3.subject) :=
  ⟨recorded_iff check_1d6a08926a99_3 e, outcome_independent check_1d6a08926a99_3 e f⟩
example : tests check_1d6a08926a99_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
