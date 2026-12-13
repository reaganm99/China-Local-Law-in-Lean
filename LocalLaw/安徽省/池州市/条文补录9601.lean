import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《池州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b2db21e6987
原文节选
第十四条（节选）　市和县、区人民政府应当优化完善政务服务事项实施清单，建立健全与权责清单和公共服务清单协调联动的动态调整机制，推进同一事项无差别受理、同标准办理。
核对同一事项的多项行动记录
-/
def check_61756dabb70e_14 : Rule :=
  ⟨"市和县、区人民政府应当", ["优化完善政务服务事项实施清单", "建立健全与权责清单和公共服务清单协调联动的动态调整机制", "推进同一事项无差别受理、同标准办理"]⟩
theorem rule_61756dabb70e_14 (e : Evidence) :
    (review check_61756dabb70e_14 e = .supported ↔
      check_61756dabb70e_14.actions ≠ [] ∧ e.scope check_61756dabb70e_14.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_61756dabb70e_14.actions, e.action s = .yes) ∧
    (review check_61756dabb70e_14 e = .gap ↔
      check_61756dabb70e_14.actions ≠ [] ∧ e.scope check_61756dabb70e_14.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_61756dabb70e_14.actions, e.action s = .no) :=
  outcomes check_61756dabb70e_14 e
example : tests check_61756dabb70e_14 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《池州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd82ee85f4024
原文节选
第四条（节选）　居家养老服务应当坚持党委领导、政府主导、家庭尽责、社会参与、市场运作，坚持保障基本、适度普惠、城乡统筹、就近便利。
核对同一事项的多项行动记录
-/
def check_a25ae08e6792_4 : Rule :=
  ⟨"居家养老服务应当", ["坚持党委领导、政府主导、家庭尽责、社会参与、市场运作", "坚持保障基本、适度普惠、城乡统筹、就近便利"]⟩
theorem rule_a25ae08e6792_4 (e : Evidence) :
    (review check_a25ae08e6792_4 e = .supported ↔
      check_a25ae08e6792_4.actions ≠ [] ∧ e.scope check_a25ae08e6792_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_a25ae08e6792_4.actions, e.action s = .yes) ∧
    (review check_a25ae08e6792_4 e = .gap ↔
      check_a25ae08e6792_4.actions ≠ [] ∧ e.scope check_a25ae08e6792_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_a25ae08e6792_4.actions, e.action s = .no) :=
  outcomes check_a25ae08e6792_4 e
example : tests check_a25ae08e6792_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
