import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《柳州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166535c601d03b4
原文节选
第四条（节选）　城市绿化应当坚持生态优先、因地制宜、科学规划、建管并重的原则，优化植物配置，发挥城市绿地的生态、景观及游憩等功能，推广彩色绿化、立体绿化等绿化形式，突出本市山水园林城市风貌和特点。
核对同一事项的多项行动记录
-/
def check_ee089d6b8452_4 : Rule :=
  ⟨"城市绿化应当", ["坚持生态优先、因地制宜、科学规划、建管并重的原则", "优化植物配置", "发挥城市绿地的生态、景观及游憩等功能", "推广彩色绿化、立体绿化等绿化形式", "突出本市山水园林城市风貌和特点"]⟩
theorem rule_ee089d6b8452_4 (e : Evidence) :
    (review check_ee089d6b8452_4 e = .supported ↔
      check_ee089d6b8452_4.actions ≠ [] ∧ e.scope check_ee089d6b8452_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_ee089d6b8452_4.actions, e.action s = .yes) ∧
    (review check_ee089d6b8452_4 e = .gap ↔
      check_ee089d6b8452_4.actions ≠ [] ∧ e.scope check_ee089d6b8452_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_ee089d6b8452_4.actions, e.action s = .no) :=
  outcomes check_ee089d6b8452_4 e
example : tests check_ee089d6b8452_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
