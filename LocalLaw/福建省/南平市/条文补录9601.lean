import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《南平市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804631136936a2
原文节选
第三条（节选）　文明行为促进工作应当坚持党委领导、政府推动、社会协同、公众参与的原则，建立健全德治与法治相结合、倡导与治理相结合、自律与他律相结合的长效机制。
核对同一事项的多项行动记录
-/
def check_f5323bec3bc2_3 : Rule :=
  ⟨"文明行为促进工作应当", ["坚持党委领导、政府推动、社会协同、公众参与的原则", "建立健全德治与法治相结合、倡导与治理相结合、自律与他律相结合的长效机制"]⟩
theorem rule_f5323bec3bc2_3 (e : Evidence) :
    (review check_f5323bec3bc2_3 e = .supported ↔
      check_f5323bec3bc2_3.actions ≠ [] ∧ e.scope check_f5323bec3bc2_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_f5323bec3bc2_3.actions, e.action s = .yes) ∧
    (review check_f5323bec3bc2_3 e = .gap ↔
      check_f5323bec3bc2_3.actions ≠ [] ∧ e.scope check_f5323bec3bc2_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_f5323bec3bc2_3.actions, e.action s = .no) :=
  outcomes check_f5323bec3bc2_3 e
example : tests check_f5323bec3bc2_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
