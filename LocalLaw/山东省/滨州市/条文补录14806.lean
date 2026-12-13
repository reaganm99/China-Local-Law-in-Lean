import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《滨州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ceb557012
原文节选
第九条（节选）　市、县人民政府及其城乡规划主管部门应当加强规划的综合研究，建立城乡规划管理信息系统，加强地理信息和各类城乡规划数据库的建设和管理，提高城乡规划的科技水平和管理效能。
机构身份与应办事项记录
-/
def check_0c9ba6bfcf7f_9 : Rule :=
  ⟨"市、县人民政府及其城乡规划主管部门", "加强规划的综合研究，建立城乡规划管理信息系统，加强地理信息和各类城乡规划数据库的建设和管理，提高城乡规划的科技水平和管理效能", .duty⟩
theorem rule_0c9ba6bfcf7f_9 (e : Evidence) :
    review check_0c9ba6bfcf7f_9 e = finding check_0c9ba6bfcf7f_9.role true ↔ e.sameCase = true ∧
    e.identity check_0c9ba6bfcf7f_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0c9ba6bfcf7f_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0c9ba6bfcf7f_9.office check_0c9ba6bfcf7f_9.remit = .yes :=
  seen_iff check_0c9ba6bfcf7f_9 e
example : tests check_0c9ba6bfcf7f_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《滨州市城区道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cff2d20fc0
原文节选
第八条（节选）　市、县（区）人民政府应当建立城区道路管理的考核机制，定期对城区道路管理工作进行考核、通报。
机构身份与应办事项记录
-/
def check_ab4a4b09ee0a_8 : Rule :=
  ⟨"市、县（区）人民政府", "建立城区道路管理的考核机制，定期对城区道路管理工作进行考核、通报", .duty⟩
theorem rule_ab4a4b09ee0a_8 (e : Evidence) :
    review check_ab4a4b09ee0a_8 e = finding check_ab4a4b09ee0a_8.role true ↔ e.sameCase = true ∧
    e.identity check_ab4a4b09ee0a_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ab4a4b09ee0a_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ab4a4b09ee0a_8.office check_ab4a4b09ee0a_8.remit = .yes :=
  seen_iff check_ab4a4b09ee0a_8 e
example : tests check_ab4a4b09ee0a_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
