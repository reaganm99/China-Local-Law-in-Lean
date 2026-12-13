import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《白城市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966a8145511b78
原文节选
第六条（节选）　商务部门负责协调编制农贸市场规划，推动农贸市场升级改造，指导标准化建设。
分句明示机构与承办事项
-/
def check_52ca4ea54e95_6 : Rule :=
  ⟨"商务部门", "负责协调编制农贸市场规划，推动农贸市场升级改造，指导标准化建设", .responsible⟩
theorem rule_52ca4ea54e95_6 (e : Evidence) :
    review check_52ca4ea54e95_6 e = finding check_52ca4ea54e95_6.role true ↔ e.sameCase = true ∧
    e.identity check_52ca4ea54e95_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_52ca4ea54e95_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_52ca4ea54e95_6.office check_52ca4ea54e95_6.remit = .yes :=
  seen_iff check_52ca4ea54e95_6 e
example : tests check_52ca4ea54e95_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《白城市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966a84616c652a
原文节选
第五条（节选）　城市管理行政执法部门负责办理养犬登记；
分句明示机构与承办事项
-/
def check_811d9e33df94_5 : Rule :=
  ⟨"城市管理行政执法部门", "负责办理养犬登记", .responsible⟩
theorem rule_811d9e33df94_5 (e : Evidence) :
    review check_811d9e33df94_5 e = finding check_811d9e33df94_5.role true ↔ e.sameCase = true ∧
    e.identity check_811d9e33df94_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_811d9e33df94_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_811d9e33df94_5.office check_811d9e33df94_5.remit = .yes :=
  seen_iff check_811d9e33df94_5 e
example : tests check_811d9e33df94_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
