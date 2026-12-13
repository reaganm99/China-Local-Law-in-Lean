import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《昌吉回族自治州促进农作物种子产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019155a273b30c67
原文节选
第十七条（节选）　州人民政府依托昌吉国家农业高新技术产业示范区，建立种业科技孵化产业园，形成种业资源共享、优势互补的产业集群。
制度和政策行动的记录与成效分核
-/
def check_4bed2e30dbb4_17 : Rule :=
  ⟨"州人民政府依托昌吉国家农业高新技术产业示范区，", ["建立"], "种业科技孵化产业园，形成种业资源共享、优势互补的产业集群"⟩
theorem rule_4bed2e30dbb4_17 (e : Evidence) (f : String → Fact) :
    ((review check_4bed2e30dbb4_17 e).1 = .recorded ↔
      check_4bed2e30dbb4_17.verbs ≠ [] ∧ e.scope check_4bed2e30dbb4_17.context = .yes ∧
      e.sameSubject check_4bed2e30dbb4_17.subject = .yes ∧
      ∀ v ∈ check_4bed2e30dbb4_17.verbs, e.measure v check_4bed2e30dbb4_17.subject = .yes) ∧
    review check_4bed2e30dbb4_17 {e with outcome := f} = ((review check_4bed2e30dbb4_17 e).1, f check_4bed2e30dbb4_17.subject) :=
  ⟨recorded_iff check_4bed2e30dbb4_17 e, outcome_independent check_4bed2e30dbb4_17 e f⟩
example : tests check_4bed2e30dbb4_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《昌吉回族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a9dc11ce562a
原文节选
第三条（节选）　文明行为促进工作坚持党委统一领导、政府组织实施、社会共同参与、各方协同配合的工作机制，遵循以人为本、共建共享、倡导与治理相结合的原则。
制度和政策行动的记录与成效分核
-/
def check_99fc2cf806ac_3 : Rule :=
  ⟨"文明行为促进工作", ["坚持"], "党委统一领导、政府组织实施、社会共同参与、各方协同配合的工作机制，遵循以人为本、共建共享、倡导与治理相结合的原则"⟩
theorem rule_99fc2cf806ac_3 (e : Evidence) (f : String → Fact) :
    ((review check_99fc2cf806ac_3 e).1 = .recorded ↔
      check_99fc2cf806ac_3.verbs ≠ [] ∧ e.scope check_99fc2cf806ac_3.context = .yes ∧
      e.sameSubject check_99fc2cf806ac_3.subject = .yes ∧
      ∀ v ∈ check_99fc2cf806ac_3.verbs, e.measure v check_99fc2cf806ac_3.subject = .yes) ∧
    review check_99fc2cf806ac_3 {e with outcome := f} = ((review check_99fc2cf806ac_3 e).1, f check_99fc2cf806ac_3.subject) :=
  ⟨recorded_iff check_99fc2cf806ac_3 e, outcome_independent check_99fc2cf806ac_3 e f⟩
example : tests check_99fc2cf806ac_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
