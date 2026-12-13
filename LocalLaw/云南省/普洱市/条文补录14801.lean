import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《普洱市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90c8c5f80011
原文节选
第二十五条（节选）　鼓励和支持乡村医护人员发挥专业特长，为农村居家失能老年人提供上门护理服务，或者对其家庭成员进行护理指导。
两项措施逐项核对
-/
def check_0e62bd00764a_25 : Rule :=
  ⟨"", ["鼓励", "支持"], "乡村医护人员发挥专业特长，为农村居家失能老年人提供上门护理服务，或者对其家庭成员进行护理指导"⟩
theorem rule_0e62bd00764a_25 (e : Evidence) (f : String → Fact) :
    ((review check_0e62bd00764a_25 e).1 = .recorded ↔
      check_0e62bd00764a_25.verbs ≠ [] ∧ e.scope check_0e62bd00764a_25.context = .yes ∧
      e.sameSubject check_0e62bd00764a_25.subject = .yes ∧
      ∀ v ∈ check_0e62bd00764a_25.verbs, e.measure v check_0e62bd00764a_25.subject = .yes) ∧
    review check_0e62bd00764a_25 {e with outcome := f} = ((review check_0e62bd00764a_25 e).1, f check_0e62bd00764a_25.subject) :=
  ⟨recorded_iff check_0e62bd00764a_25 e, outcome_independent check_0e62bd00764a_25 e f⟩
example : tests check_0e62bd00764a_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《普洱市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b201749f02c3fd05bb
原文节选
第二十二条（节选）　倡导公民、法人和其他组织参加志愿服务活动，以及扶贫、济困、救孤、赈灾和扶老、助残、助学、助医等慈善公益活动。
工作措施与目标分列核对
-/
def check_0e8aec98c0c4_22 : Rule :=
  ⟨"", ["倡导"], "公民、法人和其他组织参加志愿服务活动，以及扶贫、济困、救孤、赈灾和扶老、助残、助学、助医等慈善公益活动"⟩
theorem rule_0e8aec98c0c4_22 (e : Evidence) (f : String → Fact) :
    ((review check_0e8aec98c0c4_22 e).1 = .recorded ↔
      check_0e8aec98c0c4_22.verbs ≠ [] ∧ e.scope check_0e8aec98c0c4_22.context = .yes ∧
      e.sameSubject check_0e8aec98c0c4_22.subject = .yes ∧
      ∀ v ∈ check_0e8aec98c0c4_22.verbs, e.measure v check_0e8aec98c0c4_22.subject = .yes) ∧
    review check_0e8aec98c0c4_22 {e with outcome := f} = ((review check_0e8aec98c0c4_22 e).1, f check_0e8aec98c0c4_22.subject) :=
  ⟨recorded_iff check_0e8aec98c0c4_22 e, outcome_independent check_0e8aec98c0c4_22 e f⟩
example : tests check_0e8aec98c0c4_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
