import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《阜阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a085517bf33b38
原文节选
第九条（节选）　农村生活垃圾的管理，推行村收集、乡镇转运、市县处置的模式。
制度和政策行动的记录与成效分核
-/
def check_3e9bab3be2d2_9 : Rule :=
  ⟨"农村生活垃圾的管理，", ["推行"], "村收集、乡镇转运、市县处置的模式"⟩
theorem rule_3e9bab3be2d2_9 (e : Evidence) (f : String → Fact) :
    ((review check_3e9bab3be2d2_9 e).1 = .recorded ↔
      check_3e9bab3be2d2_9.verbs ≠ [] ∧ e.scope check_3e9bab3be2d2_9.context = .yes ∧
      e.sameSubject check_3e9bab3be2d2_9.subject = .yes ∧
      ∀ v ∈ check_3e9bab3be2d2_9.verbs, e.measure v check_3e9bab3be2d2_9.subject = .yes) ∧
    review check_3e9bab3be2d2_9 {e with outcome := f} = ((review check_3e9bab3be2d2_9 e).1, f check_3e9bab3be2d2_9.subject) :=
  ⟨recorded_iff check_3e9bab3be2d2_9 e, outcome_independent check_3e9bab3be2d2_9 e f⟩
example : tests check_3e9bab3be2d2_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
