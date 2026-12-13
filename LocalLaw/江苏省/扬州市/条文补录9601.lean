import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《扬州市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084e53b27285d
原文节选
第十二条（节选）　公园设计应当保护并合理利用原有地形地貌、水体植被等自然条件，注重人文景观和文化艺术教育内涵。
核对同一事项的多项行动记录
-/
def check_8f2a63b7cb35_12 : Rule :=
  ⟨"公园设计应当", ["保护并合理利用原有地形地貌、水体植被等自然条件", "注重人文景观和文化艺术教育内涵"]⟩
theorem rule_8f2a63b7cb35_12 (e : Evidence) :
    (review check_8f2a63b7cb35_12 e = .supported ↔
      check_8f2a63b7cb35_12.actions ≠ [] ∧ e.scope check_8f2a63b7cb35_12.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_8f2a63b7cb35_12.actions, e.action s = .yes) ∧
    (review check_8f2a63b7cb35_12 e = .gap ↔
      check_8f2a63b7cb35_12.actions ≠ [] ∧ e.scope check_8f2a63b7cb35_12.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_8f2a63b7cb35_12.actions, e.action s = .no) :=
  outcomes check_8f2a63b7cb35_12 e
example : tests check_8f2a63b7cb35_12 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《扬州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e87fd65a9a
原文节选
第四条（节选）　立法应当坚持以经济建设为中心，坚持改革开放，贯彻新发展理念，推动扬州在高质量发展上走在前列。
核对同一事项的多项行动记录
-/
def check_3416fc61315e_4 : Rule :=
  ⟨"立法应当", ["坚持以经济建设为中心", "坚持改革开放", "贯彻新发展理念", "推动扬州在高质量发展上走在前列"]⟩
theorem rule_3416fc61315e_4 (e : Evidence) :
    (review check_3416fc61315e_4 e = .supported ↔
      check_3416fc61315e_4.actions ≠ [] ∧ e.scope check_3416fc61315e_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_3416fc61315e_4.actions, e.action s = .yes) ∧
    (review check_3416fc61315e_4 e = .gap ↔
      check_3416fc61315e_4.actions ≠ [] ∧ e.scope check_3416fc61315e_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_3416fc61315e_4.actions, e.action s = .no) :=
  outcomes check_3416fc61315e_4 e
example : tests check_3416fc61315e_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
