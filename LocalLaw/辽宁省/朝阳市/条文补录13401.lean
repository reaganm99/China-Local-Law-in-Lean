import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《朝阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0bda8ef6a7dd8
原文节选
第七条（节选）　市、县（市）区环境卫生主管部门负责本行政区生活垃圾分类管理工作的组织协调、监督管理和指导检查，并组织相关单位开展生活垃圾分类投放、收集、运输、处理等工作。
机构身份与职责记录
-/
def check_56f412c2b1ac_7 : Rule :=
  ⟨"市、县（市）区环境卫生主管部门", "本行政区生活垃圾分类管理工作的组织协调、监督管理和指导检查，并组织相关单位开展生活垃圾分类投放、收集、运输、处理等工作", .responsible⟩
theorem rule_56f412c2b1ac_7 (e : Evidence) :
    review check_56f412c2b1ac_7 e = finding check_56f412c2b1ac_7.role true ↔ e.sameCase = true ∧
    e.identity check_56f412c2b1ac_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_56f412c2b1ac_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_56f412c2b1ac_7.office check_56f412c2b1ac_7.remit = .yes :=
  seen_iff check_56f412c2b1ac_7 e
example : tests check_56f412c2b1ac_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
