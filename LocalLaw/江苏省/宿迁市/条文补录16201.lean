import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《宿迁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954150da2226ea
原文节选
第四条（节选）　城市管理主管部门负责查处占用道路售犬和养犬影响市容市貌和环境卫生的违法行为。
分句明示机构与承办事项
-/
def check_c80d78761488_4 : Rule :=
  ⟨"城市管理主管部门", "负责查处占用道路售犬和养犬影响市容市貌和环境卫生的违法行为", .responsible⟩
theorem rule_c80d78761488_4 (e : Evidence) :
    review check_c80d78761488_4 e = finding check_c80d78761488_4.role true ↔ e.sameCase = true ∧
    e.identity check_c80d78761488_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c80d78761488_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c80d78761488_4.office check_c80d78761488_4.remit = .yes :=
  seen_iff check_c80d78761488_4 e
example : tests check_c80d78761488_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宿迁市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bab2a8e7cdc
原文节选
第四条（节选）　市、县（区）人民政府领导农贸市场规划、建设和监督管理工作，研究解决农贸市场建设、管理中的重大问题。
分句明示机构与承办事项
-/
def check_713f456be461_4 : Rule :=
  ⟨"市、县（区）人民政府", "领导农贸市场规划、建设和监督管理工作，研究解决农贸市场建设、管理中的重大问题", .responsible⟩
theorem rule_713f456be461_4 (e : Evidence) :
    review check_713f456be461_4 e = finding check_713f456be461_4.role true ↔ e.sameCase = true ∧
    e.identity check_713f456be461_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_713f456be461_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_713f456be461_4.office check_713f456be461_4.remit = .yes :=
  seen_iff check_713f456be461_4 e
example : tests check_713f456be461_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
