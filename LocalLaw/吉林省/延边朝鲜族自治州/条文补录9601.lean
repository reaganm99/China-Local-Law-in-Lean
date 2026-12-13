import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《延边朝鲜族自治州立法规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c90166c31267
原文节选
第四条（节选）　立法工作应当坚持党的领导，坚持和发展全过程人民民主，倡导和弘扬社会主义核心价值观，坚持以铸牢中华民族共同体意识为主线。
核对同一事项的多项行动记录
-/
def check_820c4fada633_4 : Rule :=
  ⟨"立法工作应当", ["坚持党的领导", "坚持和发展全过程人民民主", "倡导和弘扬社会主义核心价值观", "坚持以铸牢中华民族共同体意识为主线"]⟩
theorem rule_820c4fada633_4 (e : Evidence) :
    (review check_820c4fada633_4 e = .supported ↔
      check_820c4fada633_4.actions ≠ [] ∧ e.scope check_820c4fada633_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_820c4fada633_4.actions, e.action s = .yes) ∧
    (review check_820c4fada633_4 e = .gap ↔
      check_820c4fada633_4.actions ≠ [] ∧ e.scope check_820c4fada633_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_820c4fada633_4.actions, e.action s = .no) :=
  outcomes check_820c4fada633_4 e
example : tests check_820c4fada633_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
