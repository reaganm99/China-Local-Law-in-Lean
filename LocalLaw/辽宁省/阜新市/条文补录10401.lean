import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《阜新市细河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926636464f580e
原文节选
第三十六条（节选）　鼓励和支持工业企业废水零排放。
两项措施逐项核对
-/
def check_99b2301e1739_36 : Rule :=
  ⟨"", ["鼓励", "支持"], "工业企业废水零排放"⟩
theorem rule_99b2301e1739_36 (e : Evidence) (f : String → Fact) :
    ((review check_99b2301e1739_36 e).1 = .recorded ↔
      check_99b2301e1739_36.verbs ≠ [] ∧ e.scope check_99b2301e1739_36.context = .yes ∧
      e.sameSubject check_99b2301e1739_36.subject = .yes ∧
      ∀ v ∈ check_99b2301e1739_36.verbs, e.measure v check_99b2301e1739_36.subject = .yes) ∧
    review check_99b2301e1739_36 {e with outcome := f} = ((review check_99b2301e1739_36 e).1, f check_99b2301e1739_36.subject) :=
  ⟨recorded_iff check_99b2301e1739_36 e, outcome_independent check_99b2301e1739_36 e f⟩
example : tests check_99b2301e1739_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
