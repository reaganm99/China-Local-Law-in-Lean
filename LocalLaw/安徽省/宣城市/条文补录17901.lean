import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《宣城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f620219c12d2
原文节选
第四条（节选）　文明行为促进工作坚持党委统一领导、政府组织实施、社会积极参与、各方协同配合，以人为本、共建共享，引导、鼓励、教育与处罚相结合的原则。
制度和政策行动的记录与成效分核
-/
def check_ee2f43aacf4d_4 : Rule :=
  ⟨"文明行为促进工作", ["坚持"], "党委统一领导、政府组织实施、社会积极参与、各方协同配合，以人为本、共建共享，引导、鼓励、教育与处罚相结合的原则"⟩
theorem rule_ee2f43aacf4d_4 (e : Evidence) (f : String → Fact) :
    ((review check_ee2f43aacf4d_4 e).1 = .recorded ↔
      check_ee2f43aacf4d_4.verbs ≠ [] ∧ e.scope check_ee2f43aacf4d_4.context = .yes ∧
      e.sameSubject check_ee2f43aacf4d_4.subject = .yes ∧
      ∀ v ∈ check_ee2f43aacf4d_4.verbs, e.measure v check_ee2f43aacf4d_4.subject = .yes) ∧
    review check_ee2f43aacf4d_4 {e with outcome := f} = ((review check_ee2f43aacf4d_4 e).1, f check_ee2f43aacf4d_4.subject) :=
  ⟨recorded_iff check_ee2f43aacf4d_4 e, outcome_independent check_ee2f43aacf4d_4 e f⟩
example : tests check_ee2f43aacf4d_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
