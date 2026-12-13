import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《鹤岗市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dff3c8530579
原文节选
第四条（节选）　市、县（区）人民政府应急管理部门对本行政区域内的居民住宅区消防工作实施监督管理。
明示公共机构与工作事项核对
-/
def check_c95a34ffa890_4 : Rule :=
  ⟨"市、县（区）人民政府应急管理部门", "对本行政区域内的居民住宅区消防工作实施监督管理", .responsible⟩
theorem rule_c95a34ffa890_4 (e : Evidence) :
    review check_c95a34ffa890_4 e = finding check_c95a34ffa890_4.role true ↔ e.sameCase = true ∧
    e.identity check_c95a34ffa890_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c95a34ffa890_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c95a34ffa890_4.office check_c95a34ffa890_4.remit = .yes :=
  seen_iff check_c95a34ffa890_4 e
example : tests check_c95a34ffa890_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
