import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《大理白族自治州民宿管理和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b070fcddc3297
原文节选
第六条（节选）　文化旅游部门负责统筹协调有关部门做好民宿管理和促进工作。
分句明示机构与承办事项
-/
def check_49f3d306932f_6 : Rule :=
  ⟨"文化旅游部门", "负责统筹协调有关部门做好民宿管理和促进工作", .responsible⟩
theorem rule_49f3d306932f_6 (e : Evidence) :
    review check_49f3d306932f_6 e = finding check_49f3d306932f_6.role true ↔ e.sameCase = true ∧
    e.identity check_49f3d306932f_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_49f3d306932f_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_49f3d306932f_6.office check_49f3d306932f_6.remit = .yes :=
  seen_iff check_49f3d306932f_6 e
example : tests check_49f3d306932f_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
