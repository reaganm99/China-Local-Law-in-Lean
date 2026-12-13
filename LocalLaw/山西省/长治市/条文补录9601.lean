import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《长治市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cbbe40abc1c49
原文节选
第三条（节选）　养老服务应当坚持以人民为中心的发展思想，实行政府主导、社会参与、家庭关爱、市场运作、统筹发展、保障基本、适度普惠的原则，持续优化居家为基础、社区为依托、机构为专业支撑、医养康养相结合的养老服务供给格局。
核对同一事项的多项行动记录
-/
def check_2a31c16b0e0b_3 : Rule :=
  ⟨"养老服务应当", ["坚持以人民为中心的发展思想", "实行政府主导、社会参与、家庭关爱、市场运作、统筹发展、保障基本、适度普惠的原则", "持续优化居家为基础、社区为依托、机构为专业支撑、医养康养相结合的养老服务供给格局"]⟩
theorem rule_2a31c16b0e0b_3 (e : Evidence) :
    (review check_2a31c16b0e0b_3 e = .supported ↔
      check_2a31c16b0e0b_3.actions ≠ [] ∧ e.scope check_2a31c16b0e0b_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_2a31c16b0e0b_3.actions, e.action s = .yes) ∧
    (review check_2a31c16b0e0b_3 e = .gap ↔
      check_2a31c16b0e0b_3.actions ≠ [] ∧ e.scope check_2a31c16b0e0b_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_2a31c16b0e0b_3.actions, e.action s = .no) :=
  outcomes check_2a31c16b0e0b_3 e
example : tests check_2a31c16b0e0b_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《长治市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83aae2d3724f
原文节选
第六条（节选）　地方立法应当坚持和发展全过程人民民主，尊重和保障人权，保障和促进社会公平正义。
核对同一事项的多项行动记录
-/
def check_ff67299ea24b_6 : Rule :=
  ⟨"地方立法应当", ["坚持和发展全过程人民民主", "尊重和保障人权", "保障和促进社会公平正义"]⟩
theorem rule_ff67299ea24b_6 (e : Evidence) :
    (review check_ff67299ea24b_6 e = .supported ↔
      check_ff67299ea24b_6.actions ≠ [] ∧ e.scope check_ff67299ea24b_6.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_ff67299ea24b_6.actions, e.action s = .yes) ∧
    (review check_ff67299ea24b_6 e = .gap ↔
      check_ff67299ea24b_6.actions ≠ [] ∧ e.scope check_ff67299ea24b_6.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_ff67299ea24b_6.actions, e.action s = .no) :=
  outcomes check_ff67299ea24b_6 e
example : tests check_ff67299ea24b_6 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
