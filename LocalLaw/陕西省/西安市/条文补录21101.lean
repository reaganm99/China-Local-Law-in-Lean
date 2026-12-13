import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《西安市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f796f22df7e09
原文节选
第八条（节选）　树龄在300年以上不满500年的古树，实施二级保护；
地方治理明确措施的记录
-/
def check_61d81efdf0f2_8 : Rule :=
  ⟨"树龄在300年以上不满500年的古树，", ["实施"], "二级保护"⟩
theorem rule_61d81efdf0f2_8 (e : Evidence) (f : String → Fact) :
    ((review check_61d81efdf0f2_8 e).1 = .recorded ↔
      check_61d81efdf0f2_8.verbs ≠ [] ∧ e.scope check_61d81efdf0f2_8.context = .yes ∧
      e.sameSubject check_61d81efdf0f2_8.subject = .yes ∧
      ∀ v ∈ check_61d81efdf0f2_8.verbs, e.measure v check_61d81efdf0f2_8.subject = .yes) ∧
    review check_61d81efdf0f2_8 {e with outcome := f} = ((review check_61d81efdf0f2_8 e).1, f check_61d81efdf0f2_8.subject) :=
  ⟨recorded_iff check_61d81efdf0f2_8 e, outcome_independent check_61d81efdf0f2_8 e f⟩
example : tests check_61d81efdf0f2_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西安市经纪人条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7997aea755e9
原文节选
第五条（节选）　经纪人实行行业管理。
地方治理明确措施的记录
-/
def check_4aaf1f404228_5 : Rule :=
  ⟨"经纪人", ["实行"], "行业管理"⟩
theorem rule_4aaf1f404228_5 (e : Evidence) (f : String → Fact) :
    ((review check_4aaf1f404228_5 e).1 = .recorded ↔
      check_4aaf1f404228_5.verbs ≠ [] ∧ e.scope check_4aaf1f404228_5.context = .yes ∧
      e.sameSubject check_4aaf1f404228_5.subject = .yes ∧
      ∀ v ∈ check_4aaf1f404228_5.verbs, e.measure v check_4aaf1f404228_5.subject = .yes) ∧
    review check_4aaf1f404228_5 {e with outcome := f} = ((review check_4aaf1f404228_5 e).1, f check_4aaf1f404228_5.subject) :=
  ⟨recorded_iff check_4aaf1f404228_5 e, outcome_independent check_4aaf1f404228_5 e f⟩
example : tests check_4aaf1f404228_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
