import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《榆林市无定河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb10df111be7
原文节选
第四十二条（节选）　乡（镇）人民政府、街道办事处建立农用残膜、果袋、废弃农药、化肥及农药包装物等废弃物回收奖励制度，减少对土壤和水体的污染。
地方行动与政策成效分开记录
-/
def check_4454751c6179_42 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处", ["建立"], "农用残膜、果袋、废弃农药、化肥及农药包装物等废弃物回收奖励制度，减少对土壤和水体的污染"⟩
theorem rule_4454751c6179_42 (e : Evidence) (f : String → Fact) :
    ((review check_4454751c6179_42 e).1 = .recorded ↔
      check_4454751c6179_42.verbs ≠ [] ∧ e.scope check_4454751c6179_42.context = .yes ∧
      e.sameSubject check_4454751c6179_42.subject = .yes ∧
      ∀ v ∈ check_4454751c6179_42.verbs, e.measure v check_4454751c6179_42.subject = .yes) ∧
    review check_4454751c6179_42 {e with outcome := f} = ((review check_4454751c6179_42 e).1, f check_4454751c6179_42.subject) :=
  ⟨recorded_iff check_4454751c6179_42 e, outcome_independent check_4454751c6179_42 e f⟩
example : tests check_4454751c6179_42 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
