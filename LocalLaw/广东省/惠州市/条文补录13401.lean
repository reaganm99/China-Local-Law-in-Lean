import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《惠州市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde35db575fe0
原文节选
第十七条（节选）　（六）用人单位应当根据工作地点、工作性质、防灾避险需要等，安排工作人员推迟上班、提前下班或者部分停工，并为在岗工作人员和滞留人员提供必要的避险保障措施。
机构身份与应办事项记录
-/
def check_827649f3ef20_17 : Rule :=
  ⟨"（六）用人单位", "根据工作地点、工作性质、防灾避险需要等，安排工作人员推迟上班、提前下班或者部分停工，并为在岗工作人员和滞留人员提供必要的避险保障措施", .duty⟩
theorem rule_827649f3ef20_17 (e : Evidence) :
    review check_827649f3ef20_17 e = finding check_827649f3ef20_17.role true ↔ e.sameCase = true ∧
    e.identity check_827649f3ef20_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_827649f3ef20_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_827649f3ef20_17.office check_827649f3ef20_17.remit = .yes :=
  seen_iff check_827649f3ef20_17 e
example : tests check_827649f3ef20_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
