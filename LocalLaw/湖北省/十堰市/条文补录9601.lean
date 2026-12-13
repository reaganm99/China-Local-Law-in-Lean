import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《十堰市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e359b2e65a7
原文节选
第七条（节选）　国家机关、企业事业单位、社会团体和其他组织应当推行、制定行业文明行为标准和行业文明行为规范引导措施，加强文明行为培训，提升服务效能，树立文明形象。
核对同一事项的多项行动记录
-/
def check_5a029a726531_7 : Rule :=
  ⟨"国家机关、企业事业单位、社会团体和其他组织应当", ["推行、制定行业文明行为标准和行业文明行为规范引导措施", "加强文明行为培训", "提升服务效能", "树立文明形象"]⟩
theorem rule_5a029a726531_7 (e : Evidence) :
    (review check_5a029a726531_7 e = .supported ↔
      check_5a029a726531_7.actions ≠ [] ∧ e.scope check_5a029a726531_7.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_5a029a726531_7.actions, e.action s = .yes) ∧
    (review check_5a029a726531_7 e = .gap ↔
      check_5a029a726531_7.actions ≠ [] ∧ e.scope check_5a029a726531_7.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_5a029a726531_7.actions, e.action s = .no) :=
  outcomes check_5a029a726531_7 e
example : tests check_5a029a726531_7 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
