import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《安顺市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e23a0973ee
原文节选
第三条（节选）　城镇绿化应当坚持以人为本、合理规划、生态优先、因地制宜、建管并重的原则，突出山体绿化保护，注重与河湖水系、历史文化、民族特色等自然、人文资源相协调。
核对同一事项的多项行动记录
-/
def check_f5f96acfdd47_3 : Rule :=
  ⟨"城镇绿化应当", ["坚持以人为本、合理规划、生态优先、因地制宜、建管并重的原则", "突出山体绿化保护", "注重与河湖水系、历史文化、民族特色等自然、人文资源相协调"]⟩
theorem rule_f5f96acfdd47_3 (e : Evidence) :
    (review check_f5f96acfdd47_3 e = .supported ↔
      check_f5f96acfdd47_3.actions ≠ [] ∧ e.scope check_f5f96acfdd47_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_f5f96acfdd47_3.actions, e.action s = .yes) ∧
    (review check_f5f96acfdd47_3 e = .gap ↔
      check_f5f96acfdd47_3.actions ≠ [] ∧ e.scope check_f5f96acfdd47_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_f5f96acfdd47_3.actions, e.action s = .no) :=
  outcomes check_f5f96acfdd47_3 e
example : tests check_f5f96acfdd47_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《安顺市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e2c46773f2
原文节选
第三条（节选）　文明行为促进工作应当坚持党委领导、政府主导、社会协同、全民参与的工作格局，遵循法治与德治、他律与自律、奖励与惩戒相结合的原则。
核对同一事项的多项行动记录
-/
def check_edc6d03ca419_3 : Rule :=
  ⟨"文明行为促进工作应当", ["坚持党委领导、政府主导、社会协同、全民参与的工作格局", "遵循法治与德治、他律与自律、奖励与惩戒相结合的原则"]⟩
theorem rule_edc6d03ca419_3 (e : Evidence) :
    (review check_edc6d03ca419_3 e = .supported ↔
      check_edc6d03ca419_3.actions ≠ [] ∧ e.scope check_edc6d03ca419_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_edc6d03ca419_3.actions, e.action s = .yes) ∧
    (review check_edc6d03ca419_3 e = .gap ↔
      check_edc6d03ca419_3.actions ≠ [] ∧ e.scope check_edc6d03ca419_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_edc6d03ca419_3.actions, e.action s = .no) :=
  outcomes check_edc6d03ca419_3 e
example : tests check_edc6d03ca419_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
