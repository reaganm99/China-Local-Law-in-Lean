import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《宜宾市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0ec1650040
原文节选
第四条（节选）　地方立法应当坚持以经济建设为中心，坚持改革开放，贯彻新发展理念，推动高质量发展。
核对同一事项的多项行动记录
-/
def check_6debdb6cee23_4 : Rule :=
  ⟨"地方立法应当", ["坚持以经济建设为中心", "坚持改革开放", "贯彻新发展理念", "推动高质量发展"]⟩
theorem rule_6debdb6cee23_4 (e : Evidence) :
    (review check_6debdb6cee23_4 e = .supported ↔
      check_6debdb6cee23_4.actions ≠ [] ∧ e.scope check_6debdb6cee23_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_6debdb6cee23_4.actions, e.action s = .yes) ∧
    (review check_6debdb6cee23_4 e = .gap ↔
      check_6debdb6cee23_4.actions ≠ [] ∧ e.scope check_6debdb6cee23_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_6debdb6cee23_4.actions, e.action s = .no) :=
  outcomes check_6debdb6cee23_4 e
example : tests check_6debdb6cee23_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《宜宾市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b85adfb3301
原文节选
第三条（节选）　海绵城市规划建设管理应当践行人民城市理念，坚持生态为本、自然循环、规划引领、统筹推进、政府引导、社会参与的原则。
核对同一事项的多项行动记录
-/
def check_bc812ecb41d5_3 : Rule :=
  ⟨"海绵城市规划建设管理应当", ["践行人民城市理念", "坚持生态为本、自然循环、规划引领、统筹推进、政府引导、社会参与的原则"]⟩
theorem rule_bc812ecb41d5_3 (e : Evidence) :
    (review check_bc812ecb41d5_3 e = .supported ↔
      check_bc812ecb41d5_3.actions ≠ [] ∧ e.scope check_bc812ecb41d5_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_bc812ecb41d5_3.actions, e.action s = .yes) ∧
    (review check_bc812ecb41d5_3 e = .gap ↔
      check_bc812ecb41d5_3.actions ≠ [] ∧ e.scope check_bc812ecb41d5_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_bc812ecb41d5_3.actions, e.action s = .no) :=
  outcomes check_bc812ecb41d5_3 e
example : tests check_bc812ecb41d5_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
