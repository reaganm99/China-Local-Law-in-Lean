import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《郑州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c179318343d1d
原文节选
第六条（节选）　发展改革、城乡建设、自然资源和规划、司法行政、市场监督管理、应急管理、公安、城市管理、园林绿化、生态环境、卫生健康、消防救援机构等部门和单位按照各自职责，做好物业管理活动的监督管理相关工作。
分句明示机构与承办事项
-/
def check_b41c2e8766ba_6 : Rule :=
  ⟨"发展改革、城乡建设、自然资源和规划、司法行政、市场监督管理、应急管理、公安、城市管理、园林绿化、生态环境、卫生健康、消防救援机构等部门和单位", "按照各自职责，做好物业管理活动的监督管理相关工作", .responsible⟩
theorem rule_b41c2e8766ba_6 (e : Evidence) :
    review check_b41c2e8766ba_6 e = finding check_b41c2e8766ba_6.role true ↔ e.sameCase = true ∧
    e.identity check_b41c2e8766ba_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b41c2e8766ba_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b41c2e8766ba_6.office check_b41c2e8766ba_6.remit = .yes :=
  seen_iff check_b41c2e8766ba_6 e
example : tests check_b41c2e8766ba_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
