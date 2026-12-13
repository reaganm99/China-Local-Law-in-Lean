import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《天水市渭河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0667e93c628ad
原文节选
第二十一条（节选）　渭河流域生态保护与修复，应当坚持山水林田湖草沙一体化保护和系统治理，实行自然恢复为主、自然恢复与人工修复相结合的治理方式，提高渭河流域生态系统自我修复能力和稳定性。
核对同一事项的多项行动记录
-/
def check_0deb042d1e21_21 : Rule :=
  ⟨"渭河流域生态保护与修复，应当", ["坚持山水林田湖草沙一体化保护和系统治理", "实行自然恢复为主、自然恢复与人工修复相结合的治理方式", "提高渭河流域生态系统自我修复能力和稳定性"]⟩
theorem rule_0deb042d1e21_21 (e : Evidence) :
    (review check_0deb042d1e21_21 e = .supported ↔
      check_0deb042d1e21_21.actions ≠ [] ∧ e.scope check_0deb042d1e21_21.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_0deb042d1e21_21.actions, e.action s = .yes) ∧
    (review check_0deb042d1e21_21 e = .gap ↔
      check_0deb042d1e21_21.actions ≠ [] ∧ e.scope check_0deb042d1e21_21.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_0deb042d1e21_21.actions, e.action s = .no) :=
  outcomes check_0deb042d1e21_21 e
example : tests check_0deb042d1e21_21 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
