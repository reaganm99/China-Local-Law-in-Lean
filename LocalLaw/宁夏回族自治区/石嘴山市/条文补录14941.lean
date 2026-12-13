import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《石嘴山市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30d47cc763fd
原文节选
第十九条（节选）　城市管理主管部门依据非机动车保有量、停车设施使用情况、停车需求，在不影响行人通行、不占用盲道等无障碍设施的前提下，合理规划并设置非机动车停放区。
明示公共机构与工作事项核对
-/
def check_7678dc79ca7b_19 : Rule :=
  ⟨"城市管理主管部门", "依据非机动车保有量、停车设施使用情况、停车需求，在不影响行人通行、不占用盲道等无障碍设施的前提下，合理规划并设置非机动车停放区", .responsible⟩
theorem rule_7678dc79ca7b_19 (e : Evidence) :
    review check_7678dc79ca7b_19 e = finding check_7678dc79ca7b_19.role true ↔ e.sameCase = true ∧
    e.identity check_7678dc79ca7b_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7678dc79ca7b_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7678dc79ca7b_19.office check_7678dc79ca7b_19.remit = .yes :=
  seen_iff check_7678dc79ca7b_19 e
example : tests check_7678dc79ca7b_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《石嘴山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6e90508f4827
原文节选
第六条（节选）　居（村）民委员会在街道办事处、乡（镇）人民政府指导下开展物业管理相关工作，对设立业主大会和选举业主委员会给予指导和协助，调解物业管理纠纷。
明示公共机构与工作事项核对
-/
def check_e18d872fbe8c_6 : Rule :=
  ⟨"居（村）民委员会在街道办事处、乡（镇）人民政府", "指导下开展物业管理相关工作，对设立业主大会和选举业主委员会给予指导和协助，调解物业管理纠纷", .responsible⟩
theorem rule_e18d872fbe8c_6 (e : Evidence) :
    review check_e18d872fbe8c_6 e = finding check_e18d872fbe8c_6.role true ↔ e.sameCase = true ∧
    e.identity check_e18d872fbe8c_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e18d872fbe8c_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e18d872fbe8c_6.office check_e18d872fbe8c_6.remit = .yes :=
  seen_iff check_e18d872fbe8c_6 e
example : tests check_e18d872fbe8c_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
