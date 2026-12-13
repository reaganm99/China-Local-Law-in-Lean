import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《韶关市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fda1840c514a
原文节选
第七条（节选）　国家机关、社会团体、企业事业单位、基层群众性自治组织和新闻媒体应当加强建筑垃圾污染防治宣传教育和科学普及，增强公众建筑垃圾污染防治意识。
核对同一事项的多项行动记录
-/
def check_48c968b262ab_7 : Rule :=
  ⟨"国家机关、社会团体、企业事业单位、基层群众性自治组织和新闻媒体应当", ["加强建筑垃圾污染防治宣传教育和科学普及", "增强公众建筑垃圾污染防治意识"]⟩
theorem rule_48c968b262ab_7 (e : Evidence) :
    (review check_48c968b262ab_7 e = .supported ↔
      check_48c968b262ab_7.actions ≠ [] ∧ e.scope check_48c968b262ab_7.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_48c968b262ab_7.actions, e.action s = .yes) ∧
    (review check_48c968b262ab_7 e = .gap ↔
      check_48c968b262ab_7.actions ≠ [] ∧ e.scope check_48c968b262ab_7.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_48c968b262ab_7.actions, e.action s = .no) :=
  outcomes check_48c968b262ab_7 e
example : tests check_48c968b262ab_7 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
