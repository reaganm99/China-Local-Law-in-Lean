import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《鞍山市城市房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa61f03b2a
原文节选
第十三条（节选）　街道办事处和其他有关部门在各自的职权范围内，对物业管理工作进行指导、协调和监督。
明示公共机构与工作事项核对
-/
def check_0b7d940cc60a_13 : Rule :=
  ⟨"街道办事处和其他有关部门", "在各自的职权范围内，对物业管理工作进行指导、协调和监督", .responsible⟩
theorem rule_0b7d940cc60a_13 (e : Evidence) :
    review check_0b7d940cc60a_13 e = finding check_0b7d940cc60a_13.role true ↔ e.sameCase = true ∧
    e.identity check_0b7d940cc60a_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0b7d940cc60a_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0b7d940cc60a_13.office check_0b7d940cc60a_13.remit = .yes :=
  seen_iff check_0b7d940cc60a_13 e
example : tests check_0b7d940cc60a_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《鞍山市矿山地质环境治理恢复条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171e912a73a1750
原文节选
第二十四条（节选）　市、县（市）自然资源主管部门负责对本地区矿山地质环境治理恢复情况的监测评估，建立综合监测网络和植被恢复等指标体系及相应的信息系统，对矿山占用山体及治理恢复等活动实行动态监测。
明示公共机构与工作事项核对
-/
def check_cab53316512f_24 : Rule :=
  ⟨"市、县（市）自然资源主管部门", "负责对本地区矿山地质环境治理恢复情况的监测评估，建立综合监测网络和植被恢复等指标体系及相应的信息系统，对矿山占用山体及治理恢复等活动实行动态监测", .responsible⟩
theorem rule_cab53316512f_24 (e : Evidence) :
    review check_cab53316512f_24 e = finding check_cab53316512f_24.role true ↔ e.sameCase = true ∧
    e.identity check_cab53316512f_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cab53316512f_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cab53316512f_24.office check_cab53316512f_24.remit = .yes :=
  seen_iff check_cab53316512f_24 e
example : tests check_cab53316512f_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
