import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《晋城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018518dffcb355c4
原文节选
第六条（节选）　各县（市）人民政府指定的机动车停车管理主管部门负责本行政区域内停车管理的组织实施。
机构身份与职责记录
-/
def check_75f9b2eea2da_6 : Rule :=
  ⟨"各县（市）人民政府指定的机动车停车管理主管部门", "本行政区域内停车管理的组织实施", .responsible⟩
theorem rule_75f9b2eea2da_6 (e : Evidence) :
    review check_75f9b2eea2da_6 e = finding check_75f9b2eea2da_6.role true ↔ e.sameCase = true ∧
    e.identity check_75f9b2eea2da_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_75f9b2eea2da_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_75f9b2eea2da_6.office check_75f9b2eea2da_6.remit = .yes :=
  seen_iff check_75f9b2eea2da_6 e
example : tests check_75f9b2eea2da_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
