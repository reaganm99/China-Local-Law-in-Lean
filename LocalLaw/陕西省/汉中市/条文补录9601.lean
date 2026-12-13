import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《汉中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd68172103913
原文节选
第三条（节选）　文明行为促进工作应当坚持以习近平新时代中国特色社会主义思想为指导，坚持法治与德治相结合、规范与治理相结合、政府主导与社会共治相结合、鼓励与惩戒相结合的原则。
核对同一事项的多项行动记录
-/
def check_a28afd057b94_3 : Rule :=
  ⟨"文明行为促进工作应当", ["坚持以习近平新时代中国特色社会主义思想为指导", "坚持法治与德治相结合、规范与治理相结合、政府主导与社会共治相结合、鼓励与惩戒相结合的原则"]⟩
theorem rule_a28afd057b94_3 (e : Evidence) :
    (review check_a28afd057b94_3 e = .supported ↔
      check_a28afd057b94_3.actions ≠ [] ∧ e.scope check_a28afd057b94_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_a28afd057b94_3.actions, e.action s = .yes) ∧
    (review check_a28afd057b94_3 e = .gap ↔
      check_a28afd057b94_3.actions ≠ [] ∧ e.scope check_a28afd057b94_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_a28afd057b94_3.actions, e.action s = .no) :=
  outcomes check_a28afd057b94_3 e
example : tests check_a28afd057b94_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
