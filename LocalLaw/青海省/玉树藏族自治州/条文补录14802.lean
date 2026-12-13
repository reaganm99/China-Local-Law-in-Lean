import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《玉树藏族自治州国际生态旅游目的地建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd7b40a53563
原文节选
第二十七条（节选）　州、县（市）人民政府应当开发具有地域特色、民族特色的体育项目，加强对高原民族民间体育项目的保护和扶持，完善体育基础设施，推进体育运动与生态旅游融合发展。
机构身份与应办事项记录
-/
def check_767f05af29a5_27 : Rule :=
  ⟨"州、县（市）人民政府", "开发具有地域特色、民族特色的体育项目，加强对高原民族民间体育项目的保护和扶持，完善体育基础设施，推进体育运动与生态旅游融合发展", .duty⟩
theorem rule_767f05af29a5_27 (e : Evidence) :
    review check_767f05af29a5_27 e = finding check_767f05af29a5_27.role true ↔ e.sameCase = true ∧
    e.identity check_767f05af29a5_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_767f05af29a5_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_767f05af29a5_27.office check_767f05af29a5_27.remit = .yes :=
  seen_iff check_767f05af29a5_27 e
example : tests check_767f05af29a5_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
