import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《玉溪市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dc15b7270261f
原文节选
第四条（节选）　文明行为促进工作应当弘扬聂耳精神、玉溪精神，维护玉溪文明形象。
核对同一事项的多项行动记录
-/
def check_ebc49b155cab_4 : Rule :=
  ⟨"文明行为促进工作应当", ["弘扬聂耳精神、玉溪精神", "维护玉溪文明形象"]⟩
theorem rule_ebc49b155cab_4 (e : Evidence) :
    (review check_ebc49b155cab_4 e = .supported ↔
      check_ebc49b155cab_4.actions ≠ [] ∧ e.scope check_ebc49b155cab_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_ebc49b155cab_4.actions, e.action s = .yes) ∧
    (review check_ebc49b155cab_4 e = .gap ↔
      check_ebc49b155cab_4.actions ≠ [] ∧ e.scope check_ebc49b155cab_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_ebc49b155cab_4.actions, e.action s = .no) :=
  outcomes check_ebc49b155cab_4 e
example : tests check_ebc49b155cab_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
