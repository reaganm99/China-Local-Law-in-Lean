import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《泉州市晋江洛阳江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18553dde3696c
原文节选
第三条（节选）　晋江、洛阳江流域水生态环境保护应当坚持预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责的原则，正确处理水生态环境保护和经济发展、民生保障的关系，确保水生态环境质量只能更好、不能变坏。
核对同一事项的多项行动记录
-/
def check_4a1070bdf27d_3 : Rule :=
  ⟨"晋江、洛阳江流域水生态环境保护应当", ["坚持预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责的原则", "正确处理水生态环境保护和经济发展、民生保障的关系", "确保水生态环境质量只能更好、不能变坏"]⟩
theorem rule_4a1070bdf27d_3 (e : Evidence) :
    (review check_4a1070bdf27d_3 e = .supported ↔
      check_4a1070bdf27d_3.actions ≠ [] ∧ e.scope check_4a1070bdf27d_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_4a1070bdf27d_3.actions, e.action s = .yes) ∧
    (review check_4a1070bdf27d_3 e = .gap ↔
      check_4a1070bdf27d_3.actions ≠ [] ∧ e.scope check_4a1070bdf27d_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_4a1070bdf27d_3.actions, e.action s = .no) :=
  outcomes check_4a1070bdf27d_3 e
example : tests check_4a1070bdf27d_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
