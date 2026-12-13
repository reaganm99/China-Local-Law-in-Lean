import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《黄冈市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cf72d378a1557
原文节选
第六条（节选）　教育、财政、住房和城乡建设、卫生健康、市场监督管理等部门根据各自职责，共同做好养犬管理工作。
分句明示机构与承办事项
-/
def check_e9d04fe8975e_6 : Rule :=
  ⟨"教育、财政、住房和城乡建设、卫生健康、市场监督管理等部门", "根据各自职责，共同做好养犬管理工作", .responsible⟩
theorem rule_e9d04fe8975e_6 (e : Evidence) :
    review check_e9d04fe8975e_6 e = finding check_e9d04fe8975e_6.role true ↔ e.sameCase = true ∧
    e.identity check_e9d04fe8975e_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e9d04fe8975e_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e9d04fe8975e_6.office check_e9d04fe8975e_6.remit = .yes :=
  seen_iff check_e9d04fe8975e_6 e
example : tests check_e9d04fe8975e_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
