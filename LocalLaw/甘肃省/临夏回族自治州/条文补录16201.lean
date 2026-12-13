import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《临夏回族自治州养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dc5bdfa56140
原文节选
第五条（节选）　州、县（市）人民政府负责本条例的组织实施，建立由公安部门牵头负责，城市管理行政执法、农业农村、市场监管、卫生健康等有关部门参与的养犬管理协调机制，组织、指导、监督和保障养犬管理工作，协调解决养犬管理工作中的突出问题。
分句明示机构与承办事项
-/
def check_3ff74e0b5e16_5 : Rule :=
  ⟨"州、县（市）人民政府", "负责本条例的组织实施，建立由公安部门牵头负责，城市管理行政执法、农业农村、市场监管、卫生健康等有关部门参与的养犬管理协调机制，组织、指导、监督和保障养犬管理工作，协调解决养犬管理工作中的突出问题", .responsible⟩
theorem rule_3ff74e0b5e16_5 (e : Evidence) :
    review check_3ff74e0b5e16_5 e = finding check_3ff74e0b5e16_5.role true ↔ e.sameCase = true ∧
    e.identity check_3ff74e0b5e16_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3ff74e0b5e16_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3ff74e0b5e16_5.office check_3ff74e0b5e16_5.remit = .yes :=
  seen_iff check_3ff74e0b5e16_5 e
example : tests check_3ff74e0b5e16_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
