import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《太原市城市供水管理办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56baafcb2cfc
原文节选
第四条（节选）　城市供水应当坚持合理开发水源和计划用水、节约用水相结合，优先保障生活用水，统筹兼顾工业用水和其他用水的原则。
核对同一事项的多项行动记录
-/
def check_ab59f7882512_4 : Rule :=
  ⟨"城市供水应当", ["坚持合理开发水源和计划用水、节约用水相结合", "优先保障生活用水", "统筹兼顾工业用水和其他用水的原则"]⟩
theorem rule_ab59f7882512_4 (e : Evidence) :
    (review check_ab59f7882512_4 e = .supported ↔
      check_ab59f7882512_4.actions ≠ [] ∧ e.scope check_ab59f7882512_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_ab59f7882512_4.actions, e.action s = .yes) ∧
    (review check_ab59f7882512_4 e = .gap ↔
      check_ab59f7882512_4.actions ≠ [] ∧ e.scope check_ab59f7882512_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_ab59f7882512_4.actions, e.action s = .no) :=
  outcomes check_ab59f7882512_4 e
example : tests check_ab59f7882512_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《太原市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56b9578e1d32
原文节选
第二条（节选）　残疾人应当遵守法律、法规，履行应尽的义务，遵守公共秩序，尊重社会公德。
核对同一事项的多项行动记录
-/
def check_5adcd3d18e69_2 : Rule :=
  ⟨"残疾人应当", ["遵守法律、法规", "履行应尽的义务", "遵守公共秩序", "尊重社会公德"]⟩
theorem rule_5adcd3d18e69_2 (e : Evidence) :
    (review check_5adcd3d18e69_2 e = .supported ↔
      check_5adcd3d18e69_2.actions ≠ [] ∧ e.scope check_5adcd3d18e69_2.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_5adcd3d18e69_2.actions, e.action s = .yes) ∧
    (review check_5adcd3d18e69_2 e = .gap ↔
      check_5adcd3d18e69_2.actions ≠ [] ∧ e.scope check_5adcd3d18e69_2.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_5adcd3d18e69_2.actions, e.action s = .no) :=
  outcomes check_5adcd3d18e69_2 e
example : tests check_5adcd3d18e69_2 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
