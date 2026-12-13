import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《西安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a66735300db
原文节选
第三条（节选）　城市绿化应当坚持科学规划、合理布局、因地制宜、植护并重的原则，注重生态与景观相协调，突出古城风貌和历史文化特色。
核对同一事项的多项行动记录
-/
def check_b6800c02fabb_3 : Rule :=
  ⟨"城市绿化应当", ["坚持科学规划、合理布局、因地制宜、植护并重的原则", "注重生态与景观相协调", "突出古城风貌和历史文化特色"]⟩
theorem rule_b6800c02fabb_3 (e : Evidence) :
    (review check_b6800c02fabb_3 e = .supported ↔
      check_b6800c02fabb_3.actions ≠ [] ∧ e.scope check_b6800c02fabb_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_b6800c02fabb_3.actions, e.action s = .yes) ∧
    (review check_b6800c02fabb_3 e = .gap ↔
      check_b6800c02fabb_3.actions ≠ [] ∧ e.scope check_b6800c02fabb_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_b6800c02fabb_3.actions, e.action s = .no) :=
  outcomes check_b6800c02fabb_3 e
example : tests check_b6800c02fabb_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《西安市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1ed82ab2f19fb
原文节选
第二十条（节选）　市、区县人民政府和开发区管理委员会应当发挥自然资源优势，推动生态旅游区、地质公园、植物园建设，开发观光、休闲、度假、康养旅游产品，发展生态旅游。
核对同一事项的多项行动记录
-/
def check_14146639e4df_20 : Rule :=
  ⟨"市、区县人民政府和开发区管理委员会应当", ["发挥自然资源优势", "推动生态旅游区、地质公园、植物园建设", "开发观光、休闲、度假、康养旅游产品", "发展生态旅游"]⟩
theorem rule_14146639e4df_20 (e : Evidence) :
    (review check_14146639e4df_20 e = .supported ↔
      check_14146639e4df_20.actions ≠ [] ∧ e.scope check_14146639e4df_20.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_14146639e4df_20.actions, e.action s = .yes) ∧
    (review check_14146639e4df_20 e = .gap ↔
      check_14146639e4df_20.actions ≠ [] ∧ e.scope check_14146639e4df_20.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_14146639e4df_20.actions, e.action s = .no) :=
  outcomes check_14146639e4df_20 e
example : tests check_14146639e4df_20 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
