import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《秦皇岛市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169adfeaf4051
原文节选
第十七条（节选）　旅行社应当完善和优化出行信息、在线预订、旅途即时、游后反馈等全过程的线上服务，提升服务水平。
核对同一事项的多项行动记录
-/
def check_c815a808ddc9_17 : Rule :=
  ⟨"旅行社应当", ["完善和优化出行信息、在线预订、旅途即时、游后反馈等全过程的线上服务", "提升服务水平"]⟩
theorem rule_c815a808ddc9_17 (e : Evidence) :
    (review check_c815a808ddc9_17 e = .supported ↔
      check_c815a808ddc9_17.actions ≠ [] ∧ e.scope check_c815a808ddc9_17.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_c815a808ddc9_17.actions, e.action s = .yes) ∧
    (review check_c815a808ddc9_17 e = .gap ↔
      check_c815a808ddc9_17.actions ≠ [] ∧ e.scope check_c815a808ddc9_17.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_c815a808ddc9_17.actions, e.action s = .no) :=
  outcomes check_c815a808ddc9_17 e
example : tests check_c815a808ddc9_17 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
