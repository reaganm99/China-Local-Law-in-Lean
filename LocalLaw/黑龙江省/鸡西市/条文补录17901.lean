import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《鸡西市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0063c2e450c1
原文节选
第三条（节选）　城市市容和环境卫生工作坚持统一领导、分级管理、公众参与、社会监督相结合的原则。
制度和政策行动的记录与成效分核
-/
def check_d944cdefc289_3 : Rule :=
  ⟨"城市市容和环境卫生工作", ["坚持"], "统一领导、分级管理、公众参与、社会监督相结合的原则"⟩
theorem rule_d944cdefc289_3 (e : Evidence) (f : String → Fact) :
    ((review check_d944cdefc289_3 e).1 = .recorded ↔
      check_d944cdefc289_3.verbs ≠ [] ∧ e.scope check_d944cdefc289_3.context = .yes ∧
      e.sameSubject check_d944cdefc289_3.subject = .yes ∧
      ∀ v ∈ check_d944cdefc289_3.verbs, e.measure v check_d944cdefc289_3.subject = .yes) ∧
    review check_d944cdefc289_3 {e with outcome := f} = ((review check_d944cdefc289_3 e).1, f check_d944cdefc289_3.subject) :=
  ⟨recorded_iff check_d944cdefc289_3 e, outcome_independent check_d944cdefc289_3 e f⟩
example : tests check_d944cdefc289_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
