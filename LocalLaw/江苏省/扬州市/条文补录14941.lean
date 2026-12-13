import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《扬州市老年人优待条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32c95201a38
原文节选
第二十九条（节选）　公安机关根据实际情况，为行动不便的老年人申领居民身份证提供上门采集信息等便利服务。
明示公共机构与工作事项核对
-/
def check_cf29c02bb1a5_29 : Rule :=
  ⟨"公安机关", "根据实际情况，为行动不便的老年人申领居民身份证提供上门采集信息等便利服务", .responsible⟩
theorem rule_cf29c02bb1a5_29 (e : Evidence) :
    review check_cf29c02bb1a5_29 e = finding check_cf29c02bb1a5_29.role true ↔ e.sameCase = true ∧
    e.identity check_cf29c02bb1a5_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cf29c02bb1a5_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cf29c02bb1a5_29.office check_cf29c02bb1a5_29.remit = .yes :=
  seen_iff check_cf29c02bb1a5_29 e
example : tests check_cf29c02bb1a5_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
