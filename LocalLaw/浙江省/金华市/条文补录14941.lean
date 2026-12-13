import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《金华市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce1ec9e4390f
原文节选
第五条（节选）　发展改革、公安、民政、财政、自然资源和规划、生态环境、市场监督管理、应急管理、综合行政执法、卫生健康、消防救援等有关部门按照各自职责做好物业管理的相关监督管理工作，依法及时处理物业服务区域内的违法行为。
明示公共机构与工作事项核对
-/
def check_9d30557dfcb1_5 : Rule :=
  ⟨"发展改革、公安、民政、财政、自然资源和规划、生态环境、市场监督管理、应急管理、综合行政执法、卫生健康、消防救援等有关部门", "按照各自职责做好物业管理的相关监督管理工作，依法及时处理物业服务区域内的违法行为", .responsible⟩
theorem rule_9d30557dfcb1_5 (e : Evidence) :
    review check_9d30557dfcb1_5 e = finding check_9d30557dfcb1_5.role true ↔ e.sameCase = true ∧
    e.identity check_9d30557dfcb1_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9d30557dfcb1_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9d30557dfcb1_5.office check_9d30557dfcb1_5.remit = .yes :=
  seen_iff check_9d30557dfcb1_5 e
example : tests check_9d30557dfcb1_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
