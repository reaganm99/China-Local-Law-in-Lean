import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《阜阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a203f471c07a9
原文节选
第二十九条（节选）　有关部门应当推动政务服务事项在线填报、在线提交和在线审查，推动线下和线上政务服务融合。
核对同一事项的多项行动记录
-/
def check_3c6a2eefc720_29 : Rule :=
  ⟨"有关部门应当", ["推动政务服务事项在线填报、在线提交和在线审查", "推动线下和线上政务服务融合"]⟩
theorem rule_3c6a2eefc720_29 (e : Evidence) :
    (review check_3c6a2eefc720_29 e = .supported ↔
      check_3c6a2eefc720_29.actions ≠ [] ∧ e.scope check_3c6a2eefc720_29.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_3c6a2eefc720_29.actions, e.action s = .yes) ∧
    (review check_3c6a2eefc720_29 e = .gap ↔
      check_3c6a2eefc720_29.actions ≠ [] ∧ e.scope check_3c6a2eefc720_29.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_3c6a2eefc720_29.actions, e.action s = .no) :=
  outcomes check_3c6a2eefc720_29 e
example : tests check_3c6a2eefc720_29 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
