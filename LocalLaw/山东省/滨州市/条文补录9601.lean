import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《滨州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca217b1755af
原文节选
第九条（节选）　市人民代表大会及其常务委员会在地方立法中应当发挥主导作用，突出地方特色，注重实效。
核对同一事项的多项行动记录
-/
def check_de3dc0281809_9 : Rule :=
  ⟨"市人民代表大会及其常务委员会在地方立法中应当", ["发挥主导作用", "突出地方特色", "注重实效"]⟩
theorem rule_de3dc0281809_9 (e : Evidence) :
    (review check_de3dc0281809_9 e = .supported ↔
      check_de3dc0281809_9.actions ≠ [] ∧ e.scope check_de3dc0281809_9.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_de3dc0281809_9.actions, e.action s = .yes) ∧
    (review check_de3dc0281809_9 e = .gap ↔
      check_de3dc0281809_9.actions ≠ [] ∧ e.scope check_de3dc0281809_9.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_de3dc0281809_9.actions, e.action s = .no) :=
  outcomes check_de3dc0281809_9 e
example : tests check_de3dc0281809_9 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《滨州市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02459c98b6b2b
原文节选
第三条（节选）　城镇容貌和环境卫生管理工作，应当坚持以人为本，遵循统一领导、分级负责、公众参与、社会监督的原则。
核对同一事项的多项行动记录
-/
def check_2db1b8a357d7_3 : Rule :=
  ⟨"城镇容貌和环境卫生管理工作，应当", ["坚持以人为本", "遵循统一领导、分级负责、公众参与、社会监督的原则"]⟩
theorem rule_2db1b8a357d7_3 (e : Evidence) :
    (review check_2db1b8a357d7_3 e = .supported ↔
      check_2db1b8a357d7_3.actions ≠ [] ∧ e.scope check_2db1b8a357d7_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_2db1b8a357d7_3.actions, e.action s = .yes) ∧
    (review check_2db1b8a357d7_3 e = .gap ↔
      check_2db1b8a357d7_3.actions ≠ [] ∧ e.scope check_2db1b8a357d7_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_2db1b8a357d7_3.actions, e.action s = .no) :=
  outcomes check_2db1b8a357d7_3 e
example : tests check_2db1b8a357d7_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
