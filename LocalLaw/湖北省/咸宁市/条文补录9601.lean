import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《咸宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941be43fd97081
原文节选
第五条（节选）　地方立法应当深入开展调查研究，广泛听取意见，保障人民通过多种途径参与立法活动。
核对同一事项的多项行动记录
-/
def check_e2c60e2ae236_5 : Rule :=
  ⟨"地方立法应当", ["深入开展调查研究", "广泛听取意见", "保障人民通过多种途径参与立法活动"]⟩
theorem rule_e2c60e2ae236_5 (e : Evidence) :
    (review check_e2c60e2ae236_5 e = .supported ↔
      check_e2c60e2ae236_5.actions ≠ [] ∧ e.scope check_e2c60e2ae236_5.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_e2c60e2ae236_5.actions, e.action s = .yes) ∧
    (review check_e2c60e2ae236_5 e = .gap ↔
      check_e2c60e2ae236_5.actions ≠ [] ∧ e.scope check_e2c60e2ae236_5.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_e2c60e2ae236_5.actions, e.action s = .no) :=
  outcomes check_e2c60e2ae236_5 e
example : tests check_e2c60e2ae236_5 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《咸宁市陆水流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181798d3c3b01798da31ceb0036
原文节选
第四十条（节选）　陆水流域河道整治应当注重防洪安全、水生态安全以及水环境的改善和维护，保持河流自然流向和河道自然形态，保障水域面积。
核对同一事项的多项行动记录
-/
def check_4f9ed77475b2_40 : Rule :=
  ⟨"陆水流域河道整治应当", ["注重防洪安全、水生态安全以及水环境的改善和维护", "保持河流自然流向和河道自然形态", "保障水域面积"]⟩
theorem rule_4f9ed77475b2_40 (e : Evidence) :
    (review check_4f9ed77475b2_40 e = .supported ↔
      check_4f9ed77475b2_40.actions ≠ [] ∧ e.scope check_4f9ed77475b2_40.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_4f9ed77475b2_40.actions, e.action s = .yes) ∧
    (review check_4f9ed77475b2_40 e = .gap ↔
      check_4f9ed77475b2_40.actions ≠ [] ∧ e.scope check_4f9ed77475b2_40.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_4f9ed77475b2_40.actions, e.action s = .no) :=
  outcomes check_4f9ed77475b2_40 e
example : tests check_4f9ed77475b2_40 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
