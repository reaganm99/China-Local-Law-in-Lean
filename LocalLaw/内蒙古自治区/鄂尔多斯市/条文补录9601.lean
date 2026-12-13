import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《鄂尔多斯市农村牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05722454f47b3
原文节选
第三十八条（节选）　村容镇貌建设应当突出乡土特色和地域特点，保护传统村落、古建筑、历史文化名村名镇和文物。
核对同一事项的多项行动记录
-/
def check_1a31f5ffe9b1_38 : Rule :=
  ⟨"村容镇貌建设应当", ["突出乡土特色和地域特点", "保护传统村落、古建筑、历史文化名村名镇和文物"]⟩
theorem rule_1a31f5ffe9b1_38 (e : Evidence) :
    (review check_1a31f5ffe9b1_38 e = .supported ↔
      check_1a31f5ffe9b1_38.actions ≠ [] ∧ e.scope check_1a31f5ffe9b1_38.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_1a31f5ffe9b1_38.actions, e.action s = .yes) ∧
    (review check_1a31f5ffe9b1_38 e = .gap ↔
      check_1a31f5ffe9b1_38.actions ≠ [] ∧ e.scope check_1a31f5ffe9b1_38.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_1a31f5ffe9b1_38.actions, e.action s = .no) :=
  outcomes check_1a31f5ffe9b1_38 e
example : tests check_1a31f5ffe9b1_38 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
