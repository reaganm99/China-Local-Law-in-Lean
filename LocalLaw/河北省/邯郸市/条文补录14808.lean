import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《邯郸市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f499360702de3
原文节选
第三条（节选）　市城市排水主管部门负责市主城区排水与污水处理的监督管理工作，市城市排水管理单位受市城市排水主管部门委托具体实施日常运营管理工作。
机构身份与职责记录
-/
def check_b6fa0ff1c522_3 : Rule :=
  ⟨"市城市排水主管部门", "市主城区排水与污水处理的监督管理工作，市城市排水管理单位受市城市排水主管部门委托具体实施日常运营管理工作", .responsible⟩
theorem rule_b6fa0ff1c522_3 (e : Evidence) :
    review check_b6fa0ff1c522_3 e = finding check_b6fa0ff1c522_3.role true ↔ e.sameCase = true ∧
    e.identity check_b6fa0ff1c522_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b6fa0ff1c522_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b6fa0ff1c522_3.office check_b6fa0ff1c522_3.remit = .yes :=
  seen_iff check_b6fa0ff1c522_3 e
example : tests check_b6fa0ff1c522_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
