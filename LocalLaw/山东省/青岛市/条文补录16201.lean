import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《青岛市海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02351616d5ceb
原文节选
第四条（节选）　生态环境主管部门负责管辖区域内海洋生态环境的监督管理，负责防治陆源污染物、海岸工程和海洋工程建设项目对海洋污染损害的环境保护工作，指导、协调和监督海洋生态保护修复工作。
分句明示机构与承办事项
-/
def check_aaa49c3aa5b6_4 : Rule :=
  ⟨"生态环境主管部门", "负责管辖区域内海洋生态环境的监督管理，负责防治陆源污染物、海岸工程和海洋工程建设项目对海洋污染损害的环境保护工作，指导、协调和监督海洋生态保护修复工作", .responsible⟩
theorem rule_aaa49c3aa5b6_4 (e : Evidence) :
    review check_aaa49c3aa5b6_4 e = finding check_aaa49c3aa5b6_4.role true ↔ e.sameCase = true ∧
    e.identity check_aaa49c3aa5b6_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_aaa49c3aa5b6_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_aaa49c3aa5b6_4.office check_aaa49c3aa5b6_4.remit = .yes :=
  seen_iff check_aaa49c3aa5b6_4 e
example : tests check_aaa49c3aa5b6_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《青岛市种业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f79cdf936007
原文节选
第五条（节选）　发展改革、科技、财政、人力资源社会保障、自然资源和规划、市场监管、大数据、金融等部门按照各自职责，做好种业发展促进的相关工作。
分句明示机构与承办事项
-/
def check_1136f1144e33_5 : Rule :=
  ⟨"发展改革、科技、财政、人力资源社会保障、自然资源和规划、市场监管、大数据、金融等部门", "按照各自职责，做好种业发展促进的相关工作", .responsible⟩
theorem rule_1136f1144e33_5 (e : Evidence) :
    review check_1136f1144e33_5 e = finding check_1136f1144e33_5.role true ↔ e.sameCase = true ∧
    e.identity check_1136f1144e33_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1136f1144e33_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1136f1144e33_5.office check_1136f1144e33_5.remit = .yes :=
  seen_iff check_1136f1144e33_5 e
example : tests check_1136f1144e33_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《青岛市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a11f38c972aa
原文节选
第七条（节选）　街道办事处在区（市）人民政府领导下，组织开展本辖区内的违法建设治理工作；
分句明示机构与承办事项
-/
def check_c24146af72c0_7 : Rule :=
  ⟨"街道办事处在区（市）人民政府", "领导下，组织开展本辖区内的违法建设治理工作", .responsible⟩
theorem rule_c24146af72c0_7 (e : Evidence) :
    review check_c24146af72c0_7 e = finding check_c24146af72c0_7.role true ↔ e.sameCase = true ∧
    e.identity check_c24146af72c0_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c24146af72c0_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c24146af72c0_7.office check_c24146af72c0_7.remit = .yes :=
  seen_iff check_c24146af72c0_7 e
example : tests check_c24146af72c0_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
