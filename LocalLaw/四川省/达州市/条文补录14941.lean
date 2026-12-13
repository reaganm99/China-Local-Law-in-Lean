import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《达州市巴遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477a942f367a
原文节选
第六条（节选）　市、县级人民政府对在巴遗址遗迹保护、管理和利用工作中作出突出贡献的单位或者个人，依法给予表扬奖励。
明示公共机构与工作事项核对
-/
def check_0938bb995836_6 : Rule :=
  ⟨"市、县级人民政府", "对在巴遗址遗迹保护、管理和利用工作中作出突出贡献的单位或者个人，依法给予表扬奖励", .responsible⟩
theorem rule_0938bb995836_6 (e : Evidence) :
    review check_0938bb995836_6 e = finding check_0938bb995836_6.role true ↔ e.sameCase = true ∧
    e.identity check_0938bb995836_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0938bb995836_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0938bb995836_6.office check_0938bb995836_6.remit = .yes :=
  seen_iff check_0938bb995836_6 e
example : tests check_0938bb995836_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《达州市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153ac902d3ae7
原文节选
第六条（节选）　市人民政府城管执法部门、县（市、区）人民政府综合执法部门或者县（市、区）人民政府依法确定的行政部门按照职责负责本辖区城、镇规划区内违法建设查处工作。
明示公共机构与工作事项核对
-/
def check_6ac9d1651f08_6 : Rule :=
  ⟨"市人民政府城管执法部门、县（市、区）人民政府综合执法部门或者县（市、区）人民政府", "依法确定的行政部门按照职责负责本辖区城、镇规划区内违法建设查处工作", .responsible⟩
theorem rule_6ac9d1651f08_6 (e : Evidence) :
    review check_6ac9d1651f08_6 e = finding check_6ac9d1651f08_6.role true ↔ e.sameCase = true ∧
    e.identity check_6ac9d1651f08_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6ac9d1651f08_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6ac9d1651f08_6.office check_6ac9d1651f08_6.remit = .yes :=
  seen_iff check_6ac9d1651f08_6 e
example : tests check_6ac9d1651f08_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
