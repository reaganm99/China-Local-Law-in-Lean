import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《安徽省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892405448df
原文节选
第七条（节选）　卫生计生行政部门负责戒毒医疗机构的监督管理，指导戒毒医疗服务，组织、指导吸毒所致精神障碍的防治等工作。
同一办理主体的机构身份与职责记录
-/
def check_5438c35b5889_7 : Rule :=
  ⟨"卫生计生行政部门", "戒毒医疗机构的监督管理，指导戒毒医疗服务，组织、指导吸毒所致精神障碍的防治等工作", .responsible⟩
theorem rule_5438c35b5889_7 (e : Evidence) :
    review check_5438c35b5889_7 e = finding check_5438c35b5889_7.role true ↔ e.sameCase = true ∧
    e.identity check_5438c35b5889_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5438c35b5889_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5438c35b5889_7.office check_5438c35b5889_7.remit = .yes :=
  seen_iff check_5438c35b5889_7 e
example : tests check_5438c35b5889_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
