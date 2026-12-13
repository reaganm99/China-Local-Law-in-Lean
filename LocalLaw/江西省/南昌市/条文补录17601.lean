import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《南昌市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280935c84b1e
原文节选
第十八条（节选）　电力、通信、供水、燃气等企业以及照明、排水、有线电视、交通信号等设施权属单位，负责各自专业管线、井具、变电箱、控制柜等设施的维修、养护和安全。
同一办理主体的机构身份与职责记录
-/
def check_9618c25b6bd6_18 : Rule :=
  ⟨"电力、通信、供水、燃气等企业以及照明、排水、有线电视、交通信号等设施权属单位", "各自专业管线、井具、变电箱、控制柜等设施的维修、养护和安全", .responsible⟩
theorem rule_9618c25b6bd6_18 (e : Evidence) :
    review check_9618c25b6bd6_18 e = finding check_9618c25b6bd6_18.role true ↔ e.sameCase = true ∧
    e.identity check_9618c25b6bd6_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9618c25b6bd6_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9618c25b6bd6_18.office check_9618c25b6bd6_18.remit = .yes :=
  seen_iff check_9618c25b6bd6_18 e
example : tests check_9618c25b6bd6_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
