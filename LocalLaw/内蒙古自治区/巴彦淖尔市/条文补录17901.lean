import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《巴彦淖尔市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018543e56f9034b9
原文节选
第三条（节选）　养犬管理实行政府监管、基层组织参与、养犬人和公众自律、社会监督相结合的原则。
制度和政策行动的记录与成效分核
-/
def check_dd0c30e2b8cb_3 : Rule :=
  ⟨"养犬管理", ["实行"], "政府监管、基层组织参与、养犬人和公众自律、社会监督相结合的原则"⟩
theorem rule_dd0c30e2b8cb_3 (e : Evidence) (f : String → Fact) :
    ((review check_dd0c30e2b8cb_3 e).1 = .recorded ↔
      check_dd0c30e2b8cb_3.verbs ≠ [] ∧ e.scope check_dd0c30e2b8cb_3.context = .yes ∧
      e.sameSubject check_dd0c30e2b8cb_3.subject = .yes ∧
      ∀ v ∈ check_dd0c30e2b8cb_3.verbs, e.measure v check_dd0c30e2b8cb_3.subject = .yes) ∧
    review check_dd0c30e2b8cb_3 {e with outcome := f} = ((review check_dd0c30e2b8cb_3 e).1, f check_dd0c30e2b8cb_3.subject) :=
  ⟨recorded_iff check_dd0c30e2b8cb_3 e, outcome_independent check_dd0c30e2b8cb_3 e f⟩
example : tests check_dd0c30e2b8cb_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
