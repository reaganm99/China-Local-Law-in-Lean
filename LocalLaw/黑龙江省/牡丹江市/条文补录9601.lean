import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《牡丹江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a34405de26a9
原文节选
第四条（节选）　地方立法应当坚持以经济建设为中心，坚持改革开放，贯彻新发展理念，推动本市高质量发展。
核对同一事项的多项行动记录
-/
def check_6a4070e826e5_4 : Rule :=
  ⟨"地方立法应当", ["坚持以经济建设为中心", "坚持改革开放", "贯彻新发展理念", "推动本市高质量发展"]⟩
theorem rule_6a4070e826e5_4 (e : Evidence) :
    (review check_6a4070e826e5_4 e = .supported ↔
      check_6a4070e826e5_4.actions ≠ [] ∧ e.scope check_6a4070e826e5_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_6a4070e826e5_4.actions, e.action s = .yes) ∧
    (review check_6a4070e826e5_4 e = .gap ↔
      check_6a4070e826e5_4.actions ≠ [] ∧ e.scope check_6a4070e826e5_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_6a4070e826e5_4.actions, e.action s = .no) :=
  outcomes check_6a4070e826e5_4 e
example : tests check_6a4070e826e5_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《镜泊湖水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be9b058fd4e1b
原文节选
第三条（节选）　镜泊湖水生态环境保护应当坚持中国共产党的领导，践行绿水青山就是金山银山的理念，统筹水资源、水环境、水生态治理，遵循预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责的原则。
核对同一事项的多项行动记录
-/
def check_7621443fc67e_3 : Rule :=
  ⟨"镜泊湖水生态环境保护应当", ["坚持中国共产党的领导", "践行绿水青山就是金山银山的理念", "统筹水资源、水环境、水生态治理", "遵循预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责的原则"]⟩
theorem rule_7621443fc67e_3 (e : Evidence) :
    (review check_7621443fc67e_3 e = .supported ↔
      check_7621443fc67e_3.actions ≠ [] ∧ e.scope check_7621443fc67e_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_7621443fc67e_3.actions, e.action s = .yes) ∧
    (review check_7621443fc67e_3 e = .gap ↔
      check_7621443fc67e_3.actions ≠ [] ∧ e.scope check_7621443fc67e_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_7621443fc67e_3.actions, e.action s = .no) :=
  outcomes check_7621443fc67e_3 e
example : tests check_7621443fc67e_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
