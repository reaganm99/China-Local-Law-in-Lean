import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《西藏自治区实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aba35b6220d4
原文节选
第六条（节选）　县级以上人民政府负责管理、指导和协调本行政区域内的科技成果转化工作。
机构身份与职责记录
-/
def check_62a7c8aac3fc_6 : Rule :=
  ⟨"县级以上人民政府", "管理、指导和协调本行政区域内的科技成果转化工作", .responsible⟩
theorem rule_62a7c8aac3fc_6 (e : Evidence) :
    review check_62a7c8aac3fc_6 e = finding check_62a7c8aac3fc_6.role true ↔ e.sameCase = true ∧
    e.identity check_62a7c8aac3fc_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_62a7c8aac3fc_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_62a7c8aac3fc_6.office check_62a7c8aac3fc_6.remit = .yes :=
  seen_iff check_62a7c8aac3fc_6 e
example : tests check_62a7c8aac3fc_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国统计法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866cb152591
原文节选
第四条（节选）　县级以上人民政府统计机构负责对本行政区域内统计工作的组织领导和综合协调，对统计制度和统计标准执行、统计调查项目以及统计数据发布进行监督和管理。
机构身份与职责记录
-/
def check_e43192586c54_4 : Rule :=
  ⟨"县级以上人民政府统计机构", "对本行政区域内统计工作的组织领导和综合协调，对统计制度和统计标准执行、统计调查项目以及统计数据发布进行监督和管理", .responsible⟩
theorem rule_e43192586c54_4 (e : Evidence) :
    review check_e43192586c54_4 e = finding check_e43192586c54_4.role true ↔ e.sameCase = true ∧
    e.identity check_e43192586c54_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e43192586c54_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e43192586c54_4.office check_e43192586c54_4.remit = .yes :=
  seen_iff check_e43192586c54_4 e
example : tests check_e43192586c54_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
