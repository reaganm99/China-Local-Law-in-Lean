import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《邵阳市邵水保护条例》
https://flk.npc.gov.cn/detail?id=ff808181831d248b01833f0b785d627e
原文节选
第十八条（节选）　邵水流域县级以上人民政府应当建立健全节水投入保障和激励机制，加强用水总量控制和定额管理，引导用水单位和个人对水资源进行综合利用，支持水循环利用。
核对同一事项的多项行动记录
-/
def check_324d4842daa0_18 : Rule :=
  ⟨"邵水流域县级以上人民政府应当", ["建立健全节水投入保障和激励机制", "加强用水总量控制和定额管理", "引导用水单位和个人对水资源进行综合利用", "支持水循环利用"]⟩
theorem rule_324d4842daa0_18 (e : Evidence) :
    (review check_324d4842daa0_18 e = .supported ↔
      check_324d4842daa0_18.actions ≠ [] ∧ e.scope check_324d4842daa0_18.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_324d4842daa0_18.actions, e.action s = .yes) ∧
    (review check_324d4842daa0_18 e = .gap ↔
      check_324d4842daa0_18.actions ≠ [] ∧ e.scope check_324d4842daa0_18.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_324d4842daa0_18.actions, e.action s = .no) :=
  outcomes check_324d4842daa0_18 e
example : tests check_324d4842daa0_18 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
