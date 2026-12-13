import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《呼伦贝尔市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193fd7b9c9d0378
原文节选
第二十八条（节选）　市、旗（市、区）人民政府住房和城乡建设主管部门负责历史建筑的测绘、图片、影像等资料保存工作，建立历史建筑档案，开展历史建筑数字化信息采集和数据信息平台录入工作。
机构身份与职责记录
-/
def check_52afc730ab25_28 : Rule :=
  ⟨"市、旗（市、区）人民政府住房和城乡建设主管部门", "历史建筑的测绘、图片、影像等资料保存工作，建立历史建筑档案，开展历史建筑数字化信息采集和数据信息平台录入工作", .responsible⟩
theorem rule_52afc730ab25_28 (e : Evidence) :
    review check_52afc730ab25_28 e = finding check_52afc730ab25_28.role true ↔ e.sameCase = true ∧
    e.identity check_52afc730ab25_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_52afc730ab25_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_52afc730ab25_28.office check_52afc730ab25_28.remit = .yes :=
  seen_iff check_52afc730ab25_28 e
example : tests check_52afc730ab25_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
