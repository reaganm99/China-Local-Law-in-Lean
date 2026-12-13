import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《嘉兴市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e910bc80b6855
原文节选
第四条（节选）　市、县（市、区）精神文明建设委员会统筹推进本区域内的文明行为促进工作。
地方行动与政策成效分开记录
-/
def check_93a09c89a283_4 : Rule :=
  ⟨"市、县（市、区）精神文明建设委员会", ["统筹"], "推进本区域内的文明行为促进工作"⟩
theorem rule_93a09c89a283_4 (e : Evidence) (f : String → Fact) :
    ((review check_93a09c89a283_4 e).1 = .recorded ↔
      check_93a09c89a283_4.verbs ≠ [] ∧ e.scope check_93a09c89a283_4.context = .yes ∧
      e.sameSubject check_93a09c89a283_4.subject = .yes ∧
      ∀ v ∈ check_93a09c89a283_4.verbs, e.measure v check_93a09c89a283_4.subject = .yes) ∧
    review check_93a09c89a283_4 {e with outcome := f} = ((review check_93a09c89a283_4 e).1, f check_93a09c89a283_4.subject) :=
  ⟨recorded_iff check_93a09c89a283_4 e, outcome_independent check_93a09c89a283_4 e f⟩
example : tests check_93a09c89a283_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
