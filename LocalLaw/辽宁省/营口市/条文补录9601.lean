import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《营口市饮用水水源保护区污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181983199e801983f8dd105539d
原文节选
第十九条（节选）　饮用水水源上游不在本市行政区域内的，市生态环境、水行政等部门应当加强与水源上游城市相关部门的联系和沟通，建立饮用水水源污染防治协调合作机制，研究解决饮用水水源污染防治工作中的重大问题，做好饮用水水源保护区的污染防治工作。
核对同一事项的多项行动记录
-/
def check_eb769f1df913_19 : Rule :=
  ⟨"饮用水水源上游不在本市行政区域内的，市生态环境、水行政等部门应当", ["加强与水源上游城市相关部门的联系和沟通", "建立饮用水水源污染防治协调合作机制", "研究解决饮用水水源污染防治工作中的重大问题", "做好饮用水水源保护区的污染防治工作"]⟩
theorem rule_eb769f1df913_19 (e : Evidence) :
    (review check_eb769f1df913_19 e = .supported ↔
      check_eb769f1df913_19.actions ≠ [] ∧ e.scope check_eb769f1df913_19.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_eb769f1df913_19.actions, e.action s = .yes) ∧
    (review check_eb769f1df913_19 e = .gap ↔
      check_eb769f1df913_19.actions ≠ [] ∧ e.scope check_eb769f1df913_19.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_eb769f1df913_19.actions, e.action s = .no) :=
  outcomes check_eb769f1df913_19 e
example : tests check_eb769f1df913_19 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
