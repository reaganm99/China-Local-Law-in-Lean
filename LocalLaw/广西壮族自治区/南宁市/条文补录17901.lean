import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《南宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baf06d09b352b
原文节选
第三条（节选）　养犬管理实行政府监管、养犬人自律、基层组织参与、社会公众监督相结合的原则。
制度和政策行动的记录与成效分核
-/
def check_858182c09009_3 : Rule :=
  ⟨"养犬管理", ["实行"], "政府监管、养犬人自律、基层组织参与、社会公众监督相结合的原则"⟩
theorem rule_858182c09009_3 (e : Evidence) (f : String → Fact) :
    ((review check_858182c09009_3 e).1 = .recorded ↔
      check_858182c09009_3.verbs ≠ [] ∧ e.scope check_858182c09009_3.context = .yes ∧
      e.sameSubject check_858182c09009_3.subject = .yes ∧
      ∀ v ∈ check_858182c09009_3.verbs, e.measure v check_858182c09009_3.subject = .yes) ∧
    review check_858182c09009_3 {e with outcome := f} = ((review check_858182c09009_3 e).1, f check_858182c09009_3.subject) :=
  ⟨recorded_iff check_858182c09009_3 e, outcome_independent check_858182c09009_3 e f⟩
example : tests check_858182c09009_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
