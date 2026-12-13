import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《广安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965ceb57bf2307
原文节选
第十三条（节选）　根据立法项目库，结合实际，编制年度立法计划。
制度和政策行动的记录与成效分核
-/
def check_a86f31bf00d7_13 : Rule :=
  ⟨"根据立法项目库，结合实际，", ["编制"], "年度立法计划"⟩
theorem rule_a86f31bf00d7_13 (e : Evidence) (f : String → Fact) :
    ((review check_a86f31bf00d7_13 e).1 = .recorded ↔
      check_a86f31bf00d7_13.verbs ≠ [] ∧ e.scope check_a86f31bf00d7_13.context = .yes ∧
      e.sameSubject check_a86f31bf00d7_13.subject = .yes ∧
      ∀ v ∈ check_a86f31bf00d7_13.verbs, e.measure v check_a86f31bf00d7_13.subject = .yes) ∧
    review check_a86f31bf00d7_13 {e with outcome := f} = ((review check_a86f31bf00d7_13 e).1, f check_a86f31bf00d7_13.subject) :=
  ⟨recorded_iff check_a86f31bf00d7_13 e, outcome_independent check_a86f31bf00d7_13 e f⟩
example : tests check_a86f31bf00d7_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
