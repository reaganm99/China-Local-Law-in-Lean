import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《遵义市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d112bcf150e65
原文节选
第十一条（节选）　县级以上自然资源主管部门对城乡规划区内依法取得规划许可的建设工程实施后续监管。
明示公共机构与工作事项核对
-/
def check_a47651b214d0_11 : Rule :=
  ⟨"县级以上自然资源主管部门", "对城乡规划区内依法取得规划许可的建设工程实施后续监管", .responsible⟩
theorem rule_a47651b214d0_11 (e : Evidence) :
    review check_a47651b214d0_11 e = finding check_a47651b214d0_11.role true ↔ e.sameCase = true ∧
    e.identity check_a47651b214d0_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a47651b214d0_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a47651b214d0_11.office check_a47651b214d0_11.remit = .yes :=
  seen_iff check_a47651b214d0_11 e
example : tests check_a47651b214d0_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
