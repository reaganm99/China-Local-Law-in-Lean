import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《延边朝鲜族自治州城市管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190d810d3fd346d
原文节选
第三条（节选）　城市管理遵循以人为本、依法治理、权责一致、协调创新、公众参与、社会监督的原则。
制度和政策行动的记录与成效分核
-/
def check_ee8032f9c823_3 : Rule :=
  ⟨"城市管理", ["遵循"], "以人为本、依法治理、权责一致、协调创新、公众参与、社会监督的原则"⟩
theorem rule_ee8032f9c823_3 (e : Evidence) (f : String → Fact) :
    ((review check_ee8032f9c823_3 e).1 = .recorded ↔
      check_ee8032f9c823_3.verbs ≠ [] ∧ e.scope check_ee8032f9c823_3.context = .yes ∧
      e.sameSubject check_ee8032f9c823_3.subject = .yes ∧
      ∀ v ∈ check_ee8032f9c823_3.verbs, e.measure v check_ee8032f9c823_3.subject = .yes) ∧
    review check_ee8032f9c823_3 {e with outcome := f} = ((review check_ee8032f9c823_3 e).1, f check_ee8032f9c823_3.subject) :=
  ⟨recorded_iff check_ee8032f9c823_3 e, outcome_independent check_ee8032f9c823_3 e f⟩
example : tests check_ee8032f9c823_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
