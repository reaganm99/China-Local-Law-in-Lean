import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《辽阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b48490083
原文节选
第三条（节选）　文明行为促进工作应当构建党委统一领导、政府组织实施、各方分工负责、全社会积极参与的工作机制，加强社会公德、职业道德、家庭美德和个人品德教育，发挥市民主体作用，引导市民增强法治意识、权利意识、责任意识、公共意识、民主意识。
核对同一事项的多项行动记录
-/
def check_94b247d91894_3 : Rule :=
  ⟨"文明行为促进工作应当", ["构建党委统一领导、政府组织实施、各方分工负责、全社会积极参与的工作机制", "加强社会公德、职业道德、家庭美德和个人品德教育", "发挥市民主体作用", "引导市民增强法治意识、权利意识、责任意识、公共意识、民主意识"]⟩
theorem rule_94b247d91894_3 (e : Evidence) :
    (review check_94b247d91894_3 e = .supported ↔
      check_94b247d91894_3.actions ≠ [] ∧ e.scope check_94b247d91894_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_94b247d91894_3.actions, e.action s = .yes) ∧
    (review check_94b247d91894_3 e = .gap ↔
      check_94b247d91894_3.actions ≠ [] ∧ e.scope check_94b247d91894_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_94b247d91894_3.actions, e.action s = .no) :=
  outcomes check_94b247d91894_3 e
example : tests check_94b247d91894_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
