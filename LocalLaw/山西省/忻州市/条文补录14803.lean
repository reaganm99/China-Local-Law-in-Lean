import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《忻州市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801781f371d463848
原文节选
第七条（节选）　市、县（市、区）文物主管部门负责对本行政区域内长城保护工作实施统一管理和监督，组织开展长城普查工作，对新发现的长城依法履行认定程序。
机构身份与职责记录
-/
def check_b2f38f12b7e2_7 : Rule :=
  ⟨"市、县（市、区）文物主管部门", "对本行政区域内长城保护工作实施统一管理和监督，组织开展长城普查工作，对新发现的长城依法履行认定程序", .responsible⟩
theorem rule_b2f38f12b7e2_7 (e : Evidence) :
    review check_b2f38f12b7e2_7 e = finding check_b2f38f12b7e2_7.role true ↔ e.sameCase = true ∧
    e.identity check_b2f38f12b7e2_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b2f38f12b7e2_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b2f38f12b7e2_7.office check_b2f38f12b7e2_7.remit = .yes :=
  seen_iff check_b2f38f12b7e2_7 e
example : tests check_b2f38f12b7e2_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
