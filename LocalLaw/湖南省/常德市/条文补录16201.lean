import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《常德市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0fa2996a3904
原文节选
第四条（节选）　公安机关主管本行政区域内的养犬管理工作。
分句明示机构与承办事项
-/
def check_eb20ec0ccf3c_4 : Rule :=
  ⟨"公安机关", "主管本行政区域内的养犬管理工作", .responsible⟩
theorem rule_eb20ec0ccf3c_4 (e : Evidence) :
    review check_eb20ec0ccf3c_4 e = finding check_eb20ec0ccf3c_4.role true ↔ e.sameCase = true ∧
    e.identity check_eb20ec0ccf3c_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_eb20ec0ccf3c_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_eb20ec0ccf3c_4.office check_eb20ec0ccf3c_4.remit = .yes :=
  seen_iff check_eb20ec0ccf3c_4 e
example : tests check_eb20ec0ccf3c_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
