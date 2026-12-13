import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《三门峡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804181b21a1a
原文节选
第四条（节选）　文明行为促进工作以习近平新时代中国特色社会主义思想为指导，坚持党委统一领导、政府组织实施、各方协同配合、社会共同参与、全民共同遵守的工作机制，遵循以人为本、共建共享、表彰奖励、教育与处罚相结合的原则。
制度和政策行动的记录与成效分核
-/
def check_dfe6c882ef56_4 : Rule :=
  ⟨"文明行为促进工作以习近平新时代中国特色社会主义思想为指导，", ["坚持"], "党委统一领导、政府组织实施、各方协同配合、社会共同参与、全民共同遵守的工作机制，遵循以人为本、共建共享、表彰奖励、教育与处罚相结合的原则"⟩
theorem rule_dfe6c882ef56_4 (e : Evidence) (f : String → Fact) :
    ((review check_dfe6c882ef56_4 e).1 = .recorded ↔
      check_dfe6c882ef56_4.verbs ≠ [] ∧ e.scope check_dfe6c882ef56_4.context = .yes ∧
      e.sameSubject check_dfe6c882ef56_4.subject = .yes ∧
      ∀ v ∈ check_dfe6c882ef56_4.verbs, e.measure v check_dfe6c882ef56_4.subject = .yes) ∧
    review check_dfe6c882ef56_4 {e with outcome := f} = ((review check_dfe6c882ef56_4 e).1, f check_dfe6c882ef56_4.subject) :=
  ⟨recorded_iff check_dfe6c882ef56_4 e, outcome_independent check_dfe6c882ef56_4 e f⟩
example : tests check_dfe6c882ef56_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
