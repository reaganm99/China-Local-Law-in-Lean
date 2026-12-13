import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《黄山市民宿促进和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f520884df7129
原文节选
第五条（节选）　乡镇人民政府、街道办事处负责做好本辖区民宿促进和管理的相关工作。
机构身份与职责记录
-/
def check_2b9aee0fd7bf_5 : Rule :=
  ⟨"乡镇人民政府、街道办事处", "做好本辖区民宿促进和管理的相关工作", .responsible⟩
theorem rule_2b9aee0fd7bf_5 (e : Evidence) :
    review check_2b9aee0fd7bf_5 e = finding check_2b9aee0fd7bf_5.role true ↔ e.sameCase = true ∧
    e.identity check_2b9aee0fd7bf_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2b9aee0fd7bf_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2b9aee0fd7bf_5.office check_2b9aee0fd7bf_5.remit = .yes :=
  seen_iff check_2b9aee0fd7bf_5 e
example : tests check_2b9aee0fd7bf_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
