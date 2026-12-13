import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《南京市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128739641318a
原文节选
第二十一条（节选）　市、县、区地名主管部门和专业主管部门，负责编纂本行政区域或者本系统的标准地名出版物，及时向社会提供标准地名。
同一办理主体的机构身份与职责记录
-/
def check_607306b04582_21 : Rule :=
  ⟨"市、县、区地名主管部门和专业主管部门", "编纂本行政区域或者本系统的标准地名出版物，及时向社会提供标准地名", .responsible⟩
theorem rule_607306b04582_21 (e : Evidence) :
    review check_607306b04582_21 e = finding check_607306b04582_21.role true ↔ e.sameCase = true ∧
    e.identity check_607306b04582_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_607306b04582_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_607306b04582_21.office check_607306b04582_21.remit = .yes :=
  seen_iff check_607306b04582_21 e
example : tests check_607306b04582_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
