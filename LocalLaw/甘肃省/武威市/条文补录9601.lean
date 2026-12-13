import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《武威市防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06696b6d419c5
原文节选
第十二条（节选）　在规划期内不具备治理条件以及因保护生态需要不宜开发利用的连片沙化土地，应当规划为沙化土地封禁保护区，实行封禁保护。
核对同一事项的多项行动记录
-/
def check_39c0eee88c4c_12 : Rule :=
  ⟨"在规划期内不具备治理条件以及因保护生态需要不宜开发利用的连片沙化土地，应当", ["规划为沙化土地封禁保护区", "实行封禁保护"]⟩
theorem rule_39c0eee88c4c_12 (e : Evidence) :
    (review check_39c0eee88c4c_12 e = .supported ↔
      check_39c0eee88c4c_12.actions ≠ [] ∧ e.scope check_39c0eee88c4c_12.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_39c0eee88c4c_12.actions, e.action s = .yes) ∧
    (review check_39c0eee88c4c_12 e = .gap ↔
      check_39c0eee88c4c_12.actions ≠ [] ∧ e.scope check_39c0eee88c4c_12.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_39c0eee88c4c_12.actions, e.action s = .no) :=
  outcomes check_39c0eee88c4c_12 e
example : tests check_39c0eee88c4c_12 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
