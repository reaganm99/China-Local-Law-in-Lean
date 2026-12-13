import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《镇江市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a25384b010854
原文节选
第二十九条（节选）　市场监督管理部门负责对农贸市场交易秩序和食品安全进行监督管理，牵头实施农贸市场长效管理综合考评工作。
分句明示机构与承办事项
-/
def check_2b7ce37ec522_29 : Rule :=
  ⟨"市场监督管理部门", "负责对农贸市场交易秩序和食品安全进行监督管理，牵头实施农贸市场长效管理综合考评工作", .responsible⟩
theorem rule_2b7ce37ec522_29 (e : Evidence) :
    review check_2b7ce37ec522_29 e = finding check_2b7ce37ec522_29.role true ↔ e.sameCase = true ∧
    e.identity check_2b7ce37ec522_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2b7ce37ec522_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2b7ce37ec522_29.office check_2b7ce37ec522_29.remit = .yes :=
  seen_iff check_2b7ce37ec522_29 e
example : tests check_2b7ce37ec522_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《镇江市房屋安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585369b931355
原文节选
第四条（节选）　市住房和城乡建设部门负责全市房屋安全工作的统一指导和综合监督管理，建立房屋安全信息平台和管理档案制度，组织编制房屋安全管理应急预案，指导县级市（区）住房和城乡建设部门开展房屋安全管理工作。
分句明示机构与承办事项
-/
def check_c5fafa6f8ab2_4 : Rule :=
  ⟨"市住房和城乡建设部门", "负责全市房屋安全工作的统一指导和综合监督管理，建立房屋安全信息平台和管理档案制度，组织编制房屋安全管理应急预案，指导县级市（区）住房和城乡建设部门开展房屋安全管理工作", .responsible⟩
theorem rule_c5fafa6f8ab2_4 (e : Evidence) :
    review check_c5fafa6f8ab2_4 e = finding check_c5fafa6f8ab2_4.role true ↔ e.sameCase = true ∧
    e.identity check_c5fafa6f8ab2_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c5fafa6f8ab2_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c5fafa6f8ab2_4.office check_c5fafa6f8ab2_4.remit = .yes :=
  seen_iff check_c5fafa6f8ab2_4 e
example : tests check_c5fafa6f8ab2_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
