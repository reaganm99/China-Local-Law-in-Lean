import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《晋城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169465f94401a8f
原文节选
第七条（节选）　鼓励组织和单位结合实际，制定文明公约、村规民约等，倡导文明行为。
地方行动与政策成效分开记录
-/
def check_e810d1c5a589_7 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "组织和单位结合实际，制定文明公约、村规民约等，倡导文明行为"⟩
theorem rule_e810d1c5a589_7 (e : Evidence) (f : String → Fact) :
    ((review check_e810d1c5a589_7 e).1 = .recorded ↔
      check_e810d1c5a589_7.verbs ≠ [] ∧ e.scope check_e810d1c5a589_7.context = .yes ∧
      e.sameSubject check_e810d1c5a589_7.subject = .yes ∧
      ∀ v ∈ check_e810d1c5a589_7.verbs, e.measure v check_e810d1c5a589_7.subject = .yes) ∧
    review check_e810d1c5a589_7 {e with outcome := f} = ((review check_e810d1c5a589_7 e).1, f check_e810d1c5a589_7.subject) :=
  ⟨recorded_iff check_e810d1c5a589_7 e, outcome_independent check_e810d1c5a589_7 e f⟩
example : tests check_e810d1c5a589_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
