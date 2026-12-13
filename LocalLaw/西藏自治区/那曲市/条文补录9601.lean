import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《那曲市那曲冬虫夏草保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963226b38c4c17
原文节选
第三条（节选）　那曲冬虫夏草的保护和管理应当坚持绿色发展、保护为主、合理利用等原则，建立健全党委统一领导、人大依法监督、政府统筹推进、部门协调联动、行业自律引导、社会协同参与的工作机制。
核对同一事项的多项行动记录
-/
def check_5972f075a288_3 : Rule :=
  ⟨"那曲冬虫夏草的保护和管理应当", ["坚持绿色发展、保护为主、合理利用等原则", "建立健全党委统一领导、人大依法监督、政府统筹推进、部门协调联动、行业自律引导、社会协同参与的工作机制"]⟩
theorem rule_5972f075a288_3 (e : Evidence) :
    (review check_5972f075a288_3 e = .supported ↔
      check_5972f075a288_3.actions ≠ [] ∧ e.scope check_5972f075a288_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_5972f075a288_3.actions, e.action s = .yes) ∧
    (review check_5972f075a288_3 e = .gap ↔
      check_5972f075a288_3.actions ≠ [] ∧ e.scope check_5972f075a288_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_5972f075a288_3.actions, e.action s = .no) :=
  outcomes check_5972f075a288_3 e
example : tests check_5972f075a288_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
