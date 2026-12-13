import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《南宁市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929e1b8cba57f6
原文节选
第四条（节选）　市、县（市、区）人民政府商务主管部门负责组织编制农贸市场网点布局专项规划，监督指导农贸市场建设和升级改造工作。
分句明示机构与承办事项
-/
def check_2a2244430007_4 : Rule :=
  ⟨"市、县（市、区）人民政府商务主管部门", "负责组织编制农贸市场网点布局专项规划，监督指导农贸市场建设和升级改造工作", .responsible⟩
theorem rule_2a2244430007_4 (e : Evidence) :
    review check_2a2244430007_4 e = finding check_2a2244430007_4.role true ↔ e.sameCase = true ∧
    e.identity check_2a2244430007_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2a2244430007_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2a2244430007_4.office check_2a2244430007_4.remit = .yes :=
  seen_iff check_2a2244430007_4 e
example : tests check_2a2244430007_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《南宁市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929e1b8cba57f6
原文节选
第九条（节选）　市人民政府商务主管部门会同市场监督管理、自然资源、住房和城乡建设、农业农村、卫生健康、市政和园林管理、生态环境等有关部门制定本市农贸市场建设规范，报市人民政府批准后公布实施。
分句明示机构与承办事项
-/
def check_2a2244430007_9 : Rule :=
  ⟨"市人民政府商务主管部门", "会同市场监督管理、自然资源、住房和城乡建设、农业农村、卫生健康、市政和园林管理、生态环境等有关部门制定本市农贸市场建设规范，报市人民政府批准后公布实施", .responsible⟩
theorem rule_2a2244430007_9 (e : Evidence) :
    review check_2a2244430007_9 e = finding check_2a2244430007_9.role true ↔ e.sameCase = true ∧
    e.identity check_2a2244430007_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2a2244430007_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2a2244430007_9.office check_2a2244430007_9.remit = .yes :=
  seen_iff check_2a2244430007_9 e
example : tests check_2a2244430007_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
