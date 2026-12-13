import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《银川市人民代表大会常务委员会讨论决定重大事项条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0162b79b3e8c3804
原文节选
第二条（节选）　市人大常委会讨论、决定重大事项，应当坚持党的领导原则、职权法定原则、民主集中制原则、可行性原则，实行一事一议、一事一决。
核对同一事项的多项行动记录
-/
def check_65b9e3a65d68_2 : Rule :=
  ⟨"市人大常委会讨论、决定重大事项，应当", ["坚持党的领导原则、职权法定原则、民主集中制原则、可行性原则", "实行一事一议、一事一决"]⟩
theorem rule_65b9e3a65d68_2 (e : Evidence) :
    (review check_65b9e3a65d68_2 e = .supported ↔
      check_65b9e3a65d68_2.actions ≠ [] ∧ e.scope check_65b9e3a65d68_2.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_65b9e3a65d68_2.actions, e.action s = .yes) ∧
    (review check_65b9e3a65d68_2 e = .gap ↔
      check_65b9e3a65d68_2.actions ≠ [] ∧ e.scope check_65b9e3a65d68_2.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_65b9e3a65d68_2.actions, e.action s = .no) :=
  outcomes check_65b9e3a65d68_2 e
example : tests check_65b9e3a65d68_2 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《银川市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c6e37bd0d13f5
原文节选
第二十条（节选）　鼓励和引导建立旅游行业协会，旅游行业协会应当发挥服务和引导作用，完善行业自律制度。
核对同一事项的多项行动记录
-/
def check_1f28022bcdd8_20 : Rule :=
  ⟨"鼓励和引导建立旅游行业协会，旅游行业协会应当", ["发挥服务和引导作用", "完善行业自律制度"]⟩
theorem rule_1f28022bcdd8_20 (e : Evidence) :
    (review check_1f28022bcdd8_20 e = .supported ↔
      check_1f28022bcdd8_20.actions ≠ [] ∧ e.scope check_1f28022bcdd8_20.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_1f28022bcdd8_20.actions, e.action s = .yes) ∧
    (review check_1f28022bcdd8_20 e = .gap ↔
      check_1f28022bcdd8_20.actions ≠ [] ∧ e.scope check_1f28022bcdd8_20.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_1f28022bcdd8_20.actions, e.action s = .no) :=
  outcomes check_1f28022bcdd8_20 e
example : tests check_1f28022bcdd8_20 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
