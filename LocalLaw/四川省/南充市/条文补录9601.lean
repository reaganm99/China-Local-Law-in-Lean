import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《南充市传统地方戏剧保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8f2607a020dc
原文节选
第四条（节选）　传统地方戏剧保护应当坚持政府主导、社会参与、保护为主、合理利用的原则，保持传统地方戏剧的真实性、整体性和独特性。
核对同一事项的多项行动记录
-/
def check_4b4f180cab7f_4 : Rule :=
  ⟨"传统地方戏剧保护应当", ["坚持政府主导、社会参与、保护为主、合理利用的原则", "保持传统地方戏剧的真实性、整体性和独特性"]⟩
theorem rule_4b4f180cab7f_4 (e : Evidence) :
    (review check_4b4f180cab7f_4 e = .supported ↔
      check_4b4f180cab7f_4.actions ≠ [] ∧ e.scope check_4b4f180cab7f_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_4b4f180cab7f_4.actions, e.action s = .yes) ∧
    (review check_4b4f180cab7f_4 e = .gap ↔
      check_4b4f180cab7f_4.actions ≠ [] ∧ e.scope check_4b4f180cab7f_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_4b4f180cab7f_4.actions, e.action s = .no) :=
  outcomes check_4b4f180cab7f_4 e
example : tests check_4b4f180cab7f_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
