import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《福州市寿山石资源保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ad4641a33
原文节选
第四条（节选）　福州市国土资源行政主管部门负责寿山石资源勘查、保护与开发的监督管理工作。
机构身份与职责记录
-/
def check_48bfa20e89df_4 : Rule :=
  ⟨"福州市国土资源行政主管部门", "寿山石资源勘查、保护与开发的监督管理工作", .responsible⟩
theorem rule_48bfa20e89df_4 (e : Evidence) :
    review check_48bfa20e89df_4 e = finding check_48bfa20e89df_4.role true ↔ e.sameCase = true ∧
    e.identity check_48bfa20e89df_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_48bfa20e89df_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_48bfa20e89df_4.office check_48bfa20e89df_4.remit = .yes :=
  seen_iff check_48bfa20e89df_4 e
example : tests check_48bfa20e89df_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
