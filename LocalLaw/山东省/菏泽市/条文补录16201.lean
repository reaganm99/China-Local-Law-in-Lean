import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《菏泽市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1816904fa3
原文节选
第五条（节选）　城市管理部门负责指导、监督城市公园、广场、绿地等公共场所设置犬只禁入标识，查处携带犬只出户不即时清除犬只粪便等影响环境卫生的行为。
分句明示机构与承办事项
-/
def check_617c9c77aa82_5 : Rule :=
  ⟨"城市管理部门", "负责指导、监督城市公园、广场、绿地等公共场所设置犬只禁入标识，查处携带犬只出户不即时清除犬只粪便等影响环境卫生的行为", .responsible⟩
theorem rule_617c9c77aa82_5 (e : Evidence) :
    review check_617c9c77aa82_5 e = finding check_617c9c77aa82_5.role true ↔ e.sameCase = true ∧
    e.identity check_617c9c77aa82_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_617c9c77aa82_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_617c9c77aa82_5.office check_617c9c77aa82_5.remit = .yes :=
  seen_iff check_617c9c77aa82_5 e
example : tests check_617c9c77aa82_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
