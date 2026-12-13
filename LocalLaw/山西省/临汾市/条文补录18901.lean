import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《临汾市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dd3d01899bdb04785a6d
原文节选
第四条（节选）　海绵城市建设管理遵循全域谋划、生态优先，规划引领、统筹推进，政府主导、社会参与，因地制宜、有序实施的原则。
专门事项的工作原则与地方行动
-/
def check_8fd637efd0d6_4 : Rule :=
  ⟨"海绵城市建设管理", ["遵循"], "全域谋划、生态优先，规划引领、统筹推进，政府主导、社会参与，因地制宜、有序实施的原则"⟩
theorem rule_8fd637efd0d6_4 (e : Evidence) (f : String → Fact) :
    ((review check_8fd637efd0d6_4 e).1 = .recorded ↔
      check_8fd637efd0d6_4.verbs ≠ [] ∧ e.scope check_8fd637efd0d6_4.context = .yes ∧
      e.sameSubject check_8fd637efd0d6_4.subject = .yes ∧
      ∀ v ∈ check_8fd637efd0d6_4.verbs, e.measure v check_8fd637efd0d6_4.subject = .yes) ∧
    review check_8fd637efd0d6_4 {e with outcome := f} = ((review check_8fd637efd0d6_4 e).1, f check_8fd637efd0d6_4.subject) :=
  ⟨recorded_iff check_8fd637efd0d6_4 e, outcome_independent check_8fd637efd0d6_4 e f⟩
example : tests check_8fd637efd0d6_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
