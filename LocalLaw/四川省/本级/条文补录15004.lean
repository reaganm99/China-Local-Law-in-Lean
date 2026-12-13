import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《四川省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f290f87df36b6
原文节选
第六条（节选）　县级以上地方人民政府司法行政部门主管本行政区域公共法律服务工作，具体负责协调推进公共法律服务体系建设，指导、监督、管理公共法律服务工作。
机构身份与职责记录
-/
def check_711c07427cd1_6 : Rule :=
  ⟨"县级以上地方人民政府司法行政部门", "本行政区域公共法律服务工作，具体负责协调推进公共法律服务体系建设，指导、监督、管理公共法律服务工作", .responsible⟩
theorem rule_711c07427cd1_6 (e : Evidence) :
    review check_711c07427cd1_6 e = finding check_711c07427cd1_6.role true ↔ e.sameCase = true ∧
    e.identity check_711c07427cd1_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_711c07427cd1_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_711c07427cd1_6.office check_711c07427cd1_6.remit = .yes :=
  seen_iff check_711c07427cd1_6 e
example : tests check_711c07427cd1_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《四川省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a24dd7a345a9f
原文节选
第二十二条（节选）　省人民政府林业草原主管部门会同科技等有关部门制定林木育种规划，指导有关科研和生产单位开展林木品种选育工作。
明示公共机构与工作事项核对
-/
def check_87c33af3c91a_22 : Rule :=
  ⟨"省人民政府林业草原主管部门", "会同科技等有关部门制定林木育种规划，指导有关科研和生产单位开展林木品种选育工作", .responsible⟩
theorem rule_87c33af3c91a_22 (e : Evidence) :
    review check_87c33af3c91a_22 e = finding check_87c33af3c91a_22.role true ↔ e.sameCase = true ∧
    e.identity check_87c33af3c91a_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_87c33af3c91a_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_87c33af3c91a_22.office check_87c33af3c91a_22.remit = .yes :=
  seen_iff check_87c33af3c91a_22 e
example : tests check_87c33af3c91a_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
