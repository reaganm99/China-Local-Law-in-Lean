import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《营口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a3c46ab951885
原文节选
第四条（节选）　本市文明行为促进工作以广泛、深入开展营口有礼主题活动为载体，培养市民形成文明礼仪习惯，促进文明城市建设。
地方治理明确措施的记录
-/
def check_1af973c245bb_4 : Rule :=
  ⟨"本市文明行为促进工作以广泛、深入开展营口有礼主题活动为载体，培养市民形成文明礼仪习惯，", ["促进"], "文明城市建设"⟩
theorem rule_1af973c245bb_4 (e : Evidence) (f : String → Fact) :
    ((review check_1af973c245bb_4 e).1 = .recorded ↔
      check_1af973c245bb_4.verbs ≠ [] ∧ e.scope check_1af973c245bb_4.context = .yes ∧
      e.sameSubject check_1af973c245bb_4.subject = .yes ∧
      ∀ v ∈ check_1af973c245bb_4.verbs, e.measure v check_1af973c245bb_4.subject = .yes) ∧
    review check_1af973c245bb_4 {e with outcome := f} = ((review check_1af973c245bb_4 e).1, f check_1af973c245bb_4.subject) :=
  ⟨recorded_iff check_1af973c245bb_4 e, outcome_independent check_1af973c245bb_4 e f⟩
example : tests check_1af973c245bb_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
