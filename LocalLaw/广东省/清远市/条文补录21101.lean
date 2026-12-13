import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《清远市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4d1b5aa1636f
原文节选
第十二条（节选）　市人民代表大会常务委员会通过年度立法计划的编制和落实，加强对立法工作的统筹安排，提高立法的及时性、针对性。
地方治理明确措施的记录
-/
def check_90a8829823c6_12 : Rule :=
  ⟨"市人民代表大会常务委员会通过年度立法计划的编制和落实，", ["加强"], "对立法工作的统筹安排"⟩
theorem rule_90a8829823c6_12 (e : Evidence) (f : String → Fact) :
    ((review check_90a8829823c6_12 e).1 = .recorded ↔
      check_90a8829823c6_12.verbs ≠ [] ∧ e.scope check_90a8829823c6_12.context = .yes ∧
      e.sameSubject check_90a8829823c6_12.subject = .yes ∧
      ∀ v ∈ check_90a8829823c6_12.verbs, e.measure v check_90a8829823c6_12.subject = .yes) ∧
    review check_90a8829823c6_12 {e with outcome := f} = ((review check_90a8829823c6_12 e).1, f check_90a8829823c6_12.subject) :=
  ⟨recorded_iff check_90a8829823c6_12 e, outcome_independent check_90a8829823c6_12 e f⟩
example : tests check_90a8829823c6_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
