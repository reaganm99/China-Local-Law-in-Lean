import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《崇左市旅游民宿促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b2c1db852209
原文节选
第四条（节选）　乡镇人民政府、街道办事处负责做好本行政区域内旅游民宿的促进、服务、管理等工作。
机构身份与职责记录
-/
def check_9d97705d184e_4 : Rule :=
  ⟨"乡镇人民政府、街道办事处", "做好本行政区域内旅游民宿的促进、服务、管理等工作", .responsible⟩
theorem rule_9d97705d184e_4 (e : Evidence) :
    review check_9d97705d184e_4 e = finding check_9d97705d184e_4.role true ↔ e.sameCase = true ∧
    e.identity check_9d97705d184e_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9d97705d184e_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9d97705d184e_4.office check_9d97705d184e_4.remit = .yes :=
  seen_iff check_9d97705d184e_4 e
example : tests check_9d97705d184e_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
