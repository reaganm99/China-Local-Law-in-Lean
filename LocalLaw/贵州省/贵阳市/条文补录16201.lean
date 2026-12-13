import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《贵阳市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06560c71f0f0d
原文节选
第六条（节选）　村（居）民委员会协助人民政府及其相关部门做好村庄清扫保洁以及农村生活垃圾的源头减量、分类投放、分类收集等农村生活垃圾治理相关工作。
分句明示机构与承办事项
-/
def check_5d5472d2cef0_6 : Rule :=
  ⟨"村（居）民委员会", "协助人民政府及其相关部门做好村庄清扫保洁以及农村生活垃圾的源头减量、分类投放、分类收集等农村生活垃圾治理相关工作", .responsible⟩
theorem rule_5d5472d2cef0_6 (e : Evidence) :
    review check_5d5472d2cef0_6 e = finding check_5d5472d2cef0_6.role true ↔ e.sameCase = true ∧
    e.identity check_5d5472d2cef0_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5d5472d2cef0_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5d5472d2cef0_6.office check_5d5472d2cef0_6.remit = .yes :=
  seen_iff check_5d5472d2cef0_6 e
example : tests check_5d5472d2cef0_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
