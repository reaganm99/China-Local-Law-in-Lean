import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《汕尾市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c8ce659499c
原文节选
第十二条（节选）　市人民代表大会常务委员会通过立法规划和年度立法计划、专项立法计划的编制实施，统筹安排本市制定地方性法规工作。
地方治理明确措施的记录
-/
def check_689b32c685c6_12 : Rule :=
  ⟨"市人民代表大会常务委员会通过立法规划和年度立法计划、专项立法计划的编制实施，", ["统筹"], "安排本市制定地方性法规工作"⟩
theorem rule_689b32c685c6_12 (e : Evidence) (f : String → Fact) :
    ((review check_689b32c685c6_12 e).1 = .recorded ↔
      check_689b32c685c6_12.verbs ≠ [] ∧ e.scope check_689b32c685c6_12.context = .yes ∧
      e.sameSubject check_689b32c685c6_12.subject = .yes ∧
      ∀ v ∈ check_689b32c685c6_12.verbs, e.measure v check_689b32c685c6_12.subject = .yes) ∧
    review check_689b32c685c6_12 {e with outcome := f} = ((review check_689b32c685c6_12 e).1, f check_689b32c685c6_12.subject) :=
  ⟨recorded_iff check_689b32c685c6_12 e, outcome_independent check_689b32c685c6_12 e f⟩
example : tests check_689b32c685c6_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
