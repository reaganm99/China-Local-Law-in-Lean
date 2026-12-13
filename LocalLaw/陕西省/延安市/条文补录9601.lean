import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《延安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd670eb9138db
原文节选
第三十条（节选）　石油、天然气、煤炭、化工企业，应当加强管理，落实安全责任，采取措施回收、处理、综合利用伴生气等可燃性气体，防止和减少泄漏引起的大气污染事件。
核对同一事项的多项行动记录
-/
def check_9baf11b4df71_30 : Rule :=
  ⟨"石油、天然气、煤炭、化工企业，应当", ["加强管理", "落实安全责任", "采取措施回收、处理、综合利用伴生气等可燃性气体", "防止和减少泄漏引起的大气污染事件"]⟩
theorem rule_9baf11b4df71_30 (e : Evidence) :
    (review check_9baf11b4df71_30 e = .supported ↔
      check_9baf11b4df71_30.actions ≠ [] ∧ e.scope check_9baf11b4df71_30.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_9baf11b4df71_30.actions, e.action s = .yes) ∧
    (review check_9baf11b4df71_30 e = .gap ↔
      check_9baf11b4df71_30.actions ≠ [] ∧ e.scope check_9baf11b4df71_30.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_9baf11b4df71_30.actions, e.action s = .no) :=
  outcomes check_9baf11b4df71_30 e
example : tests check_9baf11b4df71_30 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《延安市宝塔山保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ac790ef4cb0
原文节选
第三条（节选）　宝塔山的保护、管理和利用应当坚持中国共产党的领导，贯彻新时代文物工作方针，正确处理经济建设、社会发展与文物保护的关系，确保宝塔安全和宝塔山的历史真实性、风貌完整性和文化延续性。
核对同一事项的多项行动记录
-/
def check_f598022aefb8_3 : Rule :=
  ⟨"宝塔山的保护、管理和利用应当", ["坚持中国共产党的领导", "贯彻新时代文物工作方针", "正确处理经济建设、社会发展与文物保护的关系", "确保宝塔安全和宝塔山的历史真实性、风貌完整性和文化延续性"]⟩
theorem rule_f598022aefb8_3 (e : Evidence) :
    (review check_f598022aefb8_3 e = .supported ↔
      check_f598022aefb8_3.actions ≠ [] ∧ e.scope check_f598022aefb8_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_f598022aefb8_3.actions, e.action s = .yes) ∧
    (review check_f598022aefb8_3 e = .gap ↔
      check_f598022aefb8_3.actions ≠ [] ∧ e.scope check_f598022aefb8_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_f598022aefb8_3.actions, e.action s = .no) :=
  outcomes check_f598022aefb8_3 e
example : tests check_f598022aefb8_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
