import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《亳州国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282221016402
原文节选
第三条（节选）　历史文化名城的保护遵循政府主导、社会参与、保护为主、合理利用的原则，统筹经济社会发展与历史文化遗产保护的关系。
制度和政策行动的记录与成效分核
-/
def check_58af7047817d_3 : Rule :=
  ⟨"历史文化名城的保护", ["遵循"], "政府主导、社会参与、保护为主、合理利用的原则，统筹经济社会发展与历史文化遗产保护的关系"⟩
theorem rule_58af7047817d_3 (e : Evidence) (f : String → Fact) :
    ((review check_58af7047817d_3 e).1 = .recorded ↔
      check_58af7047817d_3.verbs ≠ [] ∧ e.scope check_58af7047817d_3.context = .yes ∧
      e.sameSubject check_58af7047817d_3.subject = .yes ∧
      ∀ v ∈ check_58af7047817d_3.verbs, e.measure v check_58af7047817d_3.subject = .yes) ∧
    review check_58af7047817d_3 {e with outcome := f} = ((review check_58af7047817d_3 e).1, f check_58af7047817d_3.subject) :=
  ⟨recorded_iff check_58af7047817d_3 e, outcome_independent check_58af7047817d_3 e f⟩
example : tests check_58af7047817d_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
