import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《昌吉回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24b6256773c
原文节选
第四条（节选）　自治州立法应当坚持以人民为中心，坚持和发展全过程人民民主，尊重和保障人权，保障和促进社会公平正义，发挥实施性、补充性、探索性功能，突出地方特色。
核对同一事项的多项行动记录
-/
def check_5618bb46c001_4 : Rule :=
  ⟨"自治州立法应当", ["坚持以人民为中心", "坚持和发展全过程人民民主", "尊重和保障人权", "保障和促进社会公平正义", "发挥实施性、补充性、探索性功能", "突出地方特色"]⟩
theorem rule_5618bb46c001_4 (e : Evidence) :
    (review check_5618bb46c001_4 e = .supported ↔
      check_5618bb46c001_4.actions ≠ [] ∧ e.scope check_5618bb46c001_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_5618bb46c001_4.actions, e.action s = .yes) ∧
    (review check_5618bb46c001_4 e = .gap ↔
      check_5618bb46c001_4.actions ≠ [] ∧ e.scope check_5618bb46c001_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_5618bb46c001_4.actions, e.action s = .no) :=
  outcomes check_5618bb46c001_4 e
example : tests check_5618bb46c001_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
