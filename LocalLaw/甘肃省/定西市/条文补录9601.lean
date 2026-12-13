import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《定西市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017cde38061a0a75
原文节选
第二十四条（节选）　红色资源的传承弘扬，应当坚持以社会主义核心价值观为引领，加强对红色资源原有历史价值和文化内涵的传承，保持与历史氛围和场所精神的适应协调。
核对同一事项的多项行动记录
-/
def check_36b7e20ad8e0_24 : Rule :=
  ⟨"红色资源的传承弘扬，应当", ["坚持以社会主义核心价值观为引领", "加强对红色资源原有历史价值和文化内涵的传承", "保持与历史氛围和场所精神的适应协调"]⟩
theorem rule_36b7e20ad8e0_24 (e : Evidence) :
    (review check_36b7e20ad8e0_24 e = .supported ↔
      check_36b7e20ad8e0_24.actions ≠ [] ∧ e.scope check_36b7e20ad8e0_24.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_36b7e20ad8e0_24.actions, e.action s = .yes) ∧
    (review check_36b7e20ad8e0_24 e = .gap ↔
      check_36b7e20ad8e0_24.actions ≠ [] ∧ e.scope check_36b7e20ad8e0_24.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_36b7e20ad8e0_24.actions, e.action s = .no) :=
  outcomes check_36b7e20ad8e0_24 e
example : tests check_36b7e20ad8e0_24 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
