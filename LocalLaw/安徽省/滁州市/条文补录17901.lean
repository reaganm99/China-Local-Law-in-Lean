import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《滁州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcb1e1dc21a32
原文节选
第三条（节选）　文明行为促进工作坚持党委领导、政府实施、各方协同、统筹推进、全民参与、以人为本、奖惩结合的原则，形成文明行为促进工作长效机制。
制度和政策行动的记录与成效分核
-/
def check_1b32cbeff3d9_3 : Rule :=
  ⟨"文明行为促进工作", ["坚持"], "党委领导、政府实施、各方协同、统筹推进、全民参与、以人为本、奖惩结合的原则，形成文明行为促进工作长效机制"⟩
theorem rule_1b32cbeff3d9_3 (e : Evidence) (f : String → Fact) :
    ((review check_1b32cbeff3d9_3 e).1 = .recorded ↔
      check_1b32cbeff3d9_3.verbs ≠ [] ∧ e.scope check_1b32cbeff3d9_3.context = .yes ∧
      e.sameSubject check_1b32cbeff3d9_3.subject = .yes ∧
      ∀ v ∈ check_1b32cbeff3d9_3.verbs, e.measure v check_1b32cbeff3d9_3.subject = .yes) ∧
    review check_1b32cbeff3d9_3 {e with outcome := f} = ((review check_1b32cbeff3d9_3 e).1, f check_1b32cbeff3d9_3.subject) :=
  ⟨recorded_iff check_1b32cbeff3d9_3 e, outcome_independent check_1b32cbeff3d9_3 e f⟩
example : tests check_1b32cbeff3d9_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
