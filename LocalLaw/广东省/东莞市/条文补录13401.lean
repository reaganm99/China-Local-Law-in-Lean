import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《东莞市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741ed17ef46fb4
原文节选
第十六条（节选）　城市管理综合执法部门可以在重点地段设置城市管理综合执法服务点，并安排相关执法人员，对周边路段、区域进行巡查，及时制止占道经营、店外经营、乱搭乱建、乱摆摊位等行为，教育、引导其合法经营。
机构身份与可选事项记录
-/
def check_ddb2befdfc25_16 : Rule :=
  ⟨"城市管理综合执法部门", "在重点地段设置城市管理综合执法服务点，并安排相关执法人员，对周边路段、区域进行巡查，及时制止占道经营、店外经营、乱搭乱建、乱摆摊位等行为，教育、引导其合法经营", .permission⟩
theorem rule_ddb2befdfc25_16 (e : Evidence) :
    review check_ddb2befdfc25_16 e = finding check_ddb2befdfc25_16.role true ↔ e.sameCase = true ∧
    e.identity check_ddb2befdfc25_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ddb2befdfc25_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ddb2befdfc25_16.office check_ddb2befdfc25_16.remit = .yes :=
  seen_iff check_ddb2befdfc25_16 e
example : tests check_ddb2befdfc25_16 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
