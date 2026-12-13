import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《酒泉市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bac9ec8252a1e
原文节选
第二十六条（节选）　市住房和城乡建设部门根据本地实际，应当制定和发布住宅物业管理服务事项清单，明确物业管理服务内容和标准。
核对同一事项的多项行动记录
-/
def check_a0ee6a018fa7_26 : Rule :=
  ⟨"市住房和城乡建设部门根据本地实际，应当", ["制定和发布住宅物业管理服务事项清单", "明确物业管理服务内容和标准"]⟩
theorem rule_a0ee6a018fa7_26 (e : Evidence) :
    (review check_a0ee6a018fa7_26 e = .supported ↔
      check_a0ee6a018fa7_26.actions ≠ [] ∧ e.scope check_a0ee6a018fa7_26.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_a0ee6a018fa7_26.actions, e.action s = .yes) ∧
    (review check_a0ee6a018fa7_26 e = .gap ↔
      check_a0ee6a018fa7_26.actions ≠ [] ∧ e.scope check_a0ee6a018fa7_26.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_a0ee6a018fa7_26.actions, e.action s = .no) :=
  outcomes check_a0ee6a018fa7_26 e
example : tests check_a0ee6a018fa7_26 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
