import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《洛阳市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851ee9211a7
原文节选
第三十二条（节选）　市政设施行政主管部门可以根据城市建设或者其他特殊需要，决定停止临时占用城市道路设施、缩小临时占用范围、缩短临时占用时间，并由收费管理机构在七日内退还部分城市道路设施占用费。
机构身份与可选事项记录
-/
def check_9ed1898c7425_32 : Rule :=
  ⟨"市政设施行政主管部门", "根据城市建设或者其他特殊需要，决定停止临时占用城市道路设施、缩小临时占用范围、缩短临时占用时间，并由收费管理机构在七日内退还部分城市道路设施占用费", .permission⟩
theorem rule_9ed1898c7425_32 (e : Evidence) :
    review check_9ed1898c7425_32 e = finding check_9ed1898c7425_32.role true ↔ e.sameCase = true ∧
    e.identity check_9ed1898c7425_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9ed1898c7425_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9ed1898c7425_32.office check_9ed1898c7425_32.remit = .yes :=
  seen_iff check_9ed1898c7425_32 e
example : tests check_9ed1898c7425_32 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
