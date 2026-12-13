import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《运城市伍姓湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f53bd85a84fef
原文节选
第三条（节选）　伍姓湖保护遵循保护优先、科学规划、合理利用、综合治理的原则，实施水质、水量、生态、功能和生物多样性等保护。
制度和政策行动的记录与成效分核
-/
def check_20af533136c1_3 : Rule :=
  ⟨"伍姓湖保护", ["遵循"], "保护优先、科学规划、合理利用、综合治理的原则，实施水质、水量、生态、功能和生物多样性等保护"⟩
theorem rule_20af533136c1_3 (e : Evidence) (f : String → Fact) :
    ((review check_20af533136c1_3 e).1 = .recorded ↔
      check_20af533136c1_3.verbs ≠ [] ∧ e.scope check_20af533136c1_3.context = .yes ∧
      e.sameSubject check_20af533136c1_3.subject = .yes ∧
      ∀ v ∈ check_20af533136c1_3.verbs, e.measure v check_20af533136c1_3.subject = .yes) ∧
    review check_20af533136c1_3 {e with outcome := f} = ((review check_20af533136c1_3 e).1, f check_20af533136c1_3.subject) :=
  ⟨recorded_iff check_20af533136c1_3 e, outcome_independent check_20af533136c1_3 e f⟩
example : tests check_20af533136c1_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
