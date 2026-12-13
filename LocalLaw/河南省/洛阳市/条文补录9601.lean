import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《洛阳市法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3fc191322
原文节选
第四条（节选）　法制宣传教育应当坚持与法治实践和政治文明建设相结合，采取总体规划、统一管理、分步实施、分类指导、条块结合、以块为主的方式进行。
核对同一事项的多项行动记录
-/
def check_745bc3093c10_4 : Rule :=
  ⟨"法制宣传教育应当", ["坚持与法治实践和政治文明建设相结合", "采取总体规划、统一管理、分步实施、分类指导、条块结合、以块为主的方式进行"]⟩
theorem rule_745bc3093c10_4 (e : Evidence) :
    (review check_745bc3093c10_4 e = .supported ↔
      check_745bc3093c10_4.actions ≠ [] ∧ e.scope check_745bc3093c10_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_745bc3093c10_4.actions, e.action s = .yes) ∧
    (review check_745bc3093c10_4 e = .gap ↔
      check_745bc3093c10_4.actions ≠ [] ∧ e.scope check_745bc3093c10_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_745bc3093c10_4.actions, e.action s = .no) :=
  outcomes check_745bc3093c10_4 e
example : tests check_745bc3093c10_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
