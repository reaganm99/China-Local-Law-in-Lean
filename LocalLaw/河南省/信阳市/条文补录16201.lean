import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《信阳市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594d384dd2c9a
原文节选
第三十三条（节选）　市、县、区人民政府对本级政务服务部门和下级人民政府政务服务工作进行监督,实行政务服务的绩效管理、目标考核和责任追究制度。
分句明示机构与承办事项
-/
def check_1b4553b9c3f5_33 : Rule :=
  ⟨"市、县、区人民政府", "对本级政务服务部门和下级人民政府政务服务工作进行监督,实行政务服务的绩效管理、目标考核和责任追究制度", .responsible⟩
theorem rule_1b4553b9c3f5_33 (e : Evidence) :
    review check_1b4553b9c3f5_33 e = finding check_1b4553b9c3f5_33.role true ↔ e.sameCase = true ∧
    e.identity check_1b4553b9c3f5_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1b4553b9c3f5_33.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1b4553b9c3f5_33.office check_1b4553b9c3f5_33.remit = .yes :=
  seen_iff check_1b4553b9c3f5_33 e
example : tests check_1b4553b9c3f5_33 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
