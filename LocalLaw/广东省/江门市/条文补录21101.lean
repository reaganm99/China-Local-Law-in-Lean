import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《江门市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193046cd246710d
原文节选
第九条（节选）　市人民代表大会常务委员会通过年度立法计划的编制和落实，加强对立法工作的统筹安排。
地方治理明确措施的记录
-/
def check_3fd52927ae36_9 : Rule :=
  ⟨"市人民代表大会常务委员会通过年度立法计划的编制和落实，", ["加强"], "对立法工作的统筹安排"⟩
theorem rule_3fd52927ae36_9 (e : Evidence) (f : String → Fact) :
    ((review check_3fd52927ae36_9 e).1 = .recorded ↔
      check_3fd52927ae36_9.verbs ≠ [] ∧ e.scope check_3fd52927ae36_9.context = .yes ∧
      e.sameSubject check_3fd52927ae36_9.subject = .yes ∧
      ∀ v ∈ check_3fd52927ae36_9.verbs, e.measure v check_3fd52927ae36_9.subject = .yes) ∧
    review check_3fd52927ae36_9 {e with outcome := f} = ((review check_3fd52927ae36_9 e).1, f check_3fd52927ae36_9.subject) :=
  ⟨recorded_iff check_3fd52927ae36_9 e, outcome_independent check_3fd52927ae36_9 e f⟩
example : tests check_3fd52927ae36_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
