import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《河池市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c02c4248039d
原文节选
第二十九条（节选）　从事机动车辆清洗、维修等经营活动的单位和个人，应当采取有效措施，防止废水、废油污染经营场地及其周围环境。
核对同一事项的多项行动记录
-/
def check_95c5dd905a4d_29 : Rule :=
  ⟨"从事机动车辆清洗、维修等经营活动的单位和个人，应当", ["采取有效措施", "防止废水、废油污染经营场地及其周围环境"]⟩
theorem rule_95c5dd905a4d_29 (e : Evidence) :
    (review check_95c5dd905a4d_29 e = .supported ↔
      check_95c5dd905a4d_29.actions ≠ [] ∧ e.scope check_95c5dd905a4d_29.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_95c5dd905a4d_29.actions, e.action s = .yes) ∧
    (review check_95c5dd905a4d_29 e = .gap ↔
      check_95c5dd905a4d_29.actions ≠ [] ∧ e.scope check_95c5dd905a4d_29.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_95c5dd905a4d_29.actions, e.action s = .no) :=
  outcomes check_95c5dd905a4d_29 e
example : tests check_95c5dd905a4d_29 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
