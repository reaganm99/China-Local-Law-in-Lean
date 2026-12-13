import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《梧州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cc601964443
原文节选
第十九条（节选）　街道两侧和公共广场周围建（构）筑物内的经营者不得违反市容和环境卫生、道路通行等规定，擅自超出门窗、外墙占用户外场地进行室外生产、施工、作业、经营、展示、宣传等活动。
机构身份与禁止事项记录
-/
def check_51a243f639ad_19 : Rule :=
  ⟨"街道两侧和公共广场周围建（构）筑物内的经营者", "违反市容和环境卫生、道路通行等规定，擅自超出门窗、外墙占用户外场地进行室外生产、施工、作业、经营、展示、宣传等活动", .prohibition⟩
theorem rule_51a243f639ad_19 (e : Evidence) :
    review check_51a243f639ad_19 e = finding check_51a243f639ad_19.role true ↔ e.sameCase = true ∧
    e.identity check_51a243f639ad_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_51a243f639ad_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_51a243f639ad_19.office check_51a243f639ad_19.remit = .yes :=
  seen_iff check_51a243f639ad_19 e
example : tests check_51a243f639ad_19 =
    [.detected, .notSeen, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
