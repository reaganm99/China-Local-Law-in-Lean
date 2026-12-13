import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《新余市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a299670091070
原文节选
第四条（节选）　养犬管理实行政府监管、养犬人自律、基层组织参与、社会公众监督相结合的原则。
制度和政策行动的记录与成效分核
-/
def check_c14790ea3bc6_4 : Rule :=
  ⟨"养犬管理", ["实行"], "政府监管、养犬人自律、基层组织参与、社会公众监督相结合的原则"⟩
theorem rule_c14790ea3bc6_4 (e : Evidence) (f : String → Fact) :
    ((review check_c14790ea3bc6_4 e).1 = .recorded ↔
      check_c14790ea3bc6_4.verbs ≠ [] ∧ e.scope check_c14790ea3bc6_4.context = .yes ∧
      e.sameSubject check_c14790ea3bc6_4.subject = .yes ∧
      ∀ v ∈ check_c14790ea3bc6_4.verbs, e.measure v check_c14790ea3bc6_4.subject = .yes) ∧
    review check_c14790ea3bc6_4 {e with outcome := f} = ((review check_c14790ea3bc6_4 e).1, f check_c14790ea3bc6_4.subject) :=
  ⟨recorded_iff check_c14790ea3bc6_4 e, outcome_independent check_c14790ea3bc6_4 e f⟩
example : tests check_c14790ea3bc6_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新余市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd29ace12f72
原文节选
第三条（节选）　文明行为促进工作在习近平新时代中国特色社会主义思想指导下，坚持党委领导、政府推进，充分发挥公民主体作用，遵循法治与德治相结合、教育先行、奖惩并举和全社会共建、共治、共享的基本原则。
制度和政策行动的记录与成效分核
-/
def check_67b52c40a270_3 : Rule :=
  ⟨"文明行为促进工作在习近平新时代中国特色社会主义思想指导下，", ["坚持"], "党委领导、政府推进，充分发挥公民主体作用，遵循法治与德治相结合、教育先行、奖惩并举和全社会共建、共治、共享的基本原则"⟩
theorem rule_67b52c40a270_3 (e : Evidence) (f : String → Fact) :
    ((review check_67b52c40a270_3 e).1 = .recorded ↔
      check_67b52c40a270_3.verbs ≠ [] ∧ e.scope check_67b52c40a270_3.context = .yes ∧
      e.sameSubject check_67b52c40a270_3.subject = .yes ∧
      ∀ v ∈ check_67b52c40a270_3.verbs, e.measure v check_67b52c40a270_3.subject = .yes) ∧
    review check_67b52c40a270_3 {e with outcome := f} = ((review check_67b52c40a270_3 e).1, f check_67b52c40a270_3.subject) :=
  ⟨recorded_iff check_67b52c40a270_3 e, outcome_independent check_67b52c40a270_3 e f⟩
example : tests check_67b52c40a270_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
