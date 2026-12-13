import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《延安市城市市容市貌管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd67114ea38de
原文节选
第五十一条（节选）　建设或者施工单位负责工地出入口、围墙及施工地段的保洁。
机构身份与职责记录
-/
def check_acb4bdf41d93_51 : Rule :=
  ⟨"建设或者施工单位", "工地出入口、围墙及施工地段的保洁", .responsible⟩
theorem rule_acb4bdf41d93_51 (e : Evidence) :
    review check_acb4bdf41d93_51 e = finding check_acb4bdf41d93_51.role true ↔ e.sameCase = true ∧
    e.identity check_acb4bdf41d93_51.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_acb4bdf41d93_51.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_acb4bdf41d93_51.office check_acb4bdf41d93_51.remit = .yes :=
  seen_iff check_acb4bdf41d93_51 e
example : tests check_acb4bdf41d93_51 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
