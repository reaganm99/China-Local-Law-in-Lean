import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《广西壮族自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818124a72101813c25aaca32fa
原文节选
第五条（节选）　县级以上人民政府公安机关负责本行政区域内警务辅助人员招聘、使用、管理和监督工作。
明示公共机构与工作事项核对
-/
def check_0725ff15442c_5 : Rule :=
  ⟨"县级以上人民政府公安机关", "负责本行政区域内警务辅助人员招聘、使用、管理和监督工作", .responsible⟩
theorem rule_0725ff15442c_5 (e : Evidence) :
    review check_0725ff15442c_5 e = finding check_0725ff15442c_5.role true ↔ e.sameCase = true ∧
    e.identity check_0725ff15442c_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0725ff15442c_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0725ff15442c_5.office check_0725ff15442c_5.remit = .yes :=
  seen_iff check_0725ff15442c_5 e
example : tests check_0725ff15442c_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5ac5f91340c
原文节选
第八条（节选）　县级以上人民政府应急管理部门依法对本行政区域内的安全生产工作实施综合监督管理，指导协调、监督检查本级人民政府有关部门和下级人民政府安全生产工作，组织开展安全生产巡查考核。
明示公共机构与工作事项核对
-/
def check_5a84430c13b4_8 : Rule :=
  ⟨"县级以上人民政府应急管理部门", "依法对本行政区域内的安全生产工作实施综合监督管理，指导协调、监督检查本级人民政府有关部门和下级人民政府安全生产工作，组织开展安全生产巡查考核", .responsible⟩
theorem rule_5a84430c13b4_8 (e : Evidence) :
    review check_5a84430c13b4_8 e = finding check_5a84430c13b4_8.role true ↔ e.sameCase = true ∧
    e.identity check_5a84430c13b4_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5a84430c13b4_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5a84430c13b4_8.office check_5a84430c13b4_8.remit = .yes :=
  seen_iff check_5a84430c13b4_8 e
example : tests check_5a84430c13b4_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979ac269de6952
原文节选
第四条（节选）　县级以上人民政府司法行政部门指导、监督本行政区域的法律援助工作。
明示公共机构与工作事项核对
-/
def check_0418f6275e43_4 : Rule :=
  ⟨"县级以上人民政府司法行政部门", "指导、监督本行政区域的法律援助工作", .responsible⟩
theorem rule_0418f6275e43_4 (e : Evidence) :
    review check_0418f6275e43_4 e = finding check_0418f6275e43_4.role true ↔ e.sameCase = true ∧
    e.identity check_0418f6275e43_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0418f6275e43_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0418f6275e43_4.office check_0418f6275e43_4.remit = .yes :=
  seen_iff check_0418f6275e43_4 e
example : tests check_0418f6275e43_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d5e02eca2bf7
原文节选
第五条（节选）　县级以上人民政府民政部门负责把符合条件的精神障碍患者及时纳入最低生活保障、特困人员供养等基本生活救助范围，会同有关部门开展精神障碍社区康复服务工作。
机构身份与职责记录
-/
def check_84890e31113d_5 : Rule :=
  ⟨"县级以上人民政府民政部门", "把符合条件的精神障碍患者及时纳入最低生活保障、特困人员供养等基本生活救助范围，会同有关部门开展精神障碍社区康复服务工作", .responsible⟩
theorem rule_84890e31113d_5 (e : Evidence) :
    review check_84890e31113d_5 e = finding check_84890e31113d_5.role true ↔ e.sameCase = true ∧
    e.identity check_84890e31113d_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_84890e31113d_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_84890e31113d_5.office check_84890e31113d_5.remit = .yes :=
  seen_iff check_84890e31113d_5 e
example : tests check_84890e31113d_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
