import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《沈阳市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926612117a1f21
原文节选
第四十条（节选）　市和区、县（市）人民政府及其有关部门对报告重大事故隐患或者举报安全生产违法行为的有功人员，依法给予奖励。
明示公共机构与工作事项核对
-/
def check_0d54bd2d8dd6_40 : Rule :=
  ⟨"市和区、县（市）人民政府及其有关部门", "对报告重大事故隐患或者举报安全生产违法行为的有功人员，依法给予奖励", .responsible⟩
theorem rule_0d54bd2d8dd6_40 (e : Evidence) :
    review check_0d54bd2d8dd6_40 e = finding check_0d54bd2d8dd6_40.role true ↔ e.sameCase = true ∧
    e.identity check_0d54bd2d8dd6_40.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0d54bd2d8dd6_40.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0d54bd2d8dd6_40.office check_0d54bd2d8dd6_40.remit = .yes :=
  seen_iff check_0d54bd2d8dd6_40 e
example : tests check_0d54bd2d8dd6_40 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《沈阳市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edb0da2d6f
原文节选
第四条（节选）　市和区、县（市）教育督导机构代表本级人民政府行使教育行政监督职权。
明示公共机构与工作事项核对
-/
def check_93e1e9685eff_4 : Rule :=
  ⟨"市和区、县（市）教育督导机构代表本级人民政府", "行使教育行政监督职权", .responsible⟩
theorem rule_93e1e9685eff_4 (e : Evidence) :
    review check_93e1e9685eff_4 e = finding check_93e1e9685eff_4.role true ↔ e.sameCase = true ∧
    e.identity check_93e1e9685eff_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_93e1e9685eff_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_93e1e9685eff_4.office check_93e1e9685eff_4.remit = .yes :=
  seen_iff check_93e1e9685eff_4 e
example : tests check_93e1e9685eff_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《沈阳市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a69e68a875745
原文节选
第五条（节选）　市和区、县（市）卫生健康主管部门负责组织、协调本行政区域内院前医疗急救工作，并对院前医疗急救活动进行监督管理。
明示公共机构与工作事项核对
-/
def check_12142d42b192_5 : Rule :=
  ⟨"市和区、县（市）卫生健康主管部门", "负责组织、协调本行政区域内院前医疗急救工作，并对院前医疗急救活动进行监督管理", .responsible⟩
theorem rule_12142d42b192_5 (e : Evidence) :
    review check_12142d42b192_5 e = finding check_12142d42b192_5.role true ↔ e.sameCase = true ∧
    e.identity check_12142d42b192_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_12142d42b192_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_12142d42b192_5.office check_12142d42b192_5.remit = .yes :=
  seen_iff check_12142d42b192_5 e
example : tests check_12142d42b192_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
