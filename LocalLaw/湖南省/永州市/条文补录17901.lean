import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《永州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0610d560905c4
原文节选
第三条（节选）　生活垃圾分类管理工作，遵循政府主导、全民参与、城乡统筹、因地制宜、简便易行、循序渐进的原则。
制度和政策行动的记录与成效分核
-/
def check_e5618af11904_3 : Rule :=
  ⟨"生活垃圾分类管理工作，", ["遵循"], "政府主导、全民参与、城乡统筹、因地制宜、简便易行、循序渐进的原则"⟩
theorem rule_e5618af11904_3 (e : Evidence) (f : String → Fact) :
    ((review check_e5618af11904_3 e).1 = .recorded ↔
      check_e5618af11904_3.verbs ≠ [] ∧ e.scope check_e5618af11904_3.context = .yes ∧
      e.sameSubject check_e5618af11904_3.subject = .yes ∧
      ∀ v ∈ check_e5618af11904_3.verbs, e.measure v check_e5618af11904_3.subject = .yes) ∧
    review check_e5618af11904_3 {e with outcome := f} = ((review check_e5618af11904_3 e).1, f check_e5618af11904_3.subject) :=
  ⟨recorded_iff check_e5618af11904_3 e, outcome_independent check_e5618af11904_3 e f⟩
example : tests check_e5618af11904_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
