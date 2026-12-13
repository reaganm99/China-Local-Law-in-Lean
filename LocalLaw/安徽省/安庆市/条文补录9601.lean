import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《安庆市无废城市建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d79550f0321
原文节选
第二十八条（节选）　国家机关、社会团体、企业事业单位、基层群众性自治组织和新闻媒体应当加强无废城市建设的宣传教育和科学普及，推动形成全民共建无废城市的良好局面。
核对同一事项的多项行动记录
-/
def check_2460bbe74fb5_28 : Rule :=
  ⟨"国家机关、社会团体、企业事业单位、基层群众性自治组织和新闻媒体应当", ["加强无废城市建设的宣传教育和科学普及", "推动形成全民共建无废城市的良好局面"]⟩
theorem rule_2460bbe74fb5_28 (e : Evidence) :
    (review check_2460bbe74fb5_28 e = .supported ↔
      check_2460bbe74fb5_28.actions ≠ [] ∧ e.scope check_2460bbe74fb5_28.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_2460bbe74fb5_28.actions, e.action s = .yes) ∧
    (review check_2460bbe74fb5_28 e = .gap ↔
      check_2460bbe74fb5_28.actions ≠ [] ∧ e.scope check_2460bbe74fb5_28.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_2460bbe74fb5_28.actions, e.action s = .no) :=
  outcomes check_2460bbe74fb5_28 e
example : tests check_2460bbe74fb5_28 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《安庆市机动车船和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba086d20a4f05
原文节选
第六条（节选）　国家机关、社会团体、企业事业单位、基层群众性自治组织和新闻媒体应当加强机动车船和非道路移动机械排气污染防治的宣传教育和科学普及，增强公众的大气污染防治意识，营造全民保护大气环境的良好氛围。
核对同一事项的多项行动记录
-/
def check_610e69c3c7a6_6 : Rule :=
  ⟨"国家机关、社会团体、企业事业单位、基层群众性自治组织和新闻媒体应当", ["加强机动车船和非道路移动机械排气污染防治的宣传教育和科学普及", "增强公众的大气污染防治意识", "营造全民保护大气环境的良好氛围"]⟩
theorem rule_610e69c3c7a6_6 (e : Evidence) :
    (review check_610e69c3c7a6_6 e = .supported ↔
      check_610e69c3c7a6_6.actions ≠ [] ∧ e.scope check_610e69c3c7a6_6.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_610e69c3c7a6_6.actions, e.action s = .yes) ∧
    (review check_610e69c3c7a6_6 e = .gap ↔
      check_610e69c3c7a6_6.actions ≠ [] ∧ e.scope check_610e69c3c7a6_6.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_610e69c3c7a6_6.actions, e.action s = .no) :=
  outcomes check_610e69c3c7a6_6 e
example : tests check_610e69c3c7a6_6 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
