import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《济南市既有多层住宅增设电梯规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f02ce8313ecb
原文节选
第六条（节选）　受委托的建设单位负责协调业主关系，组织方案制定、项目报建、设备采购、工程实施、维护管理等相关工作，承担相关法律、法规规定及双方约定的责任和义务。
机构身份与职责记录
-/
def check_42993a6cb260_6 : Rule :=
  ⟨"受委托的建设单位", "协调业主关系，组织方案制定、项目报建、设备采购、工程实施、维护管理等相关工作，承担相关法律、法规规定及双方约定的责任和义务", .responsible⟩
theorem rule_42993a6cb260_6 (e : Evidence) :
    review check_42993a6cb260_6 e = finding check_42993a6cb260_6.role true ↔ e.sameCase = true ∧
    e.identity check_42993a6cb260_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_42993a6cb260_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_42993a6cb260_6.office check_42993a6cb260_6.remit = .yes :=
  seen_iff check_42993a6cb260_6 e
example : tests check_42993a6cb260_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《济南市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858fc21185a
原文节选
第二十三条（节选）　市、县（市、区）人民政府和烟草专卖行政主管部门应当对检举、协助查处烟草专卖违法案件的有功单位和个人给予表彰奖励。
机构身份与应办事项记录
-/
def check_9a2180065b06_23 : Rule :=
  ⟨"市、县（市、区）人民政府和烟草专卖行政主管部门", "对检举、协助查处烟草专卖违法案件的有功单位和个人给予表彰奖励", .duty⟩
theorem rule_9a2180065b06_23 (e : Evidence) :
    review check_9a2180065b06_23 e = finding check_9a2180065b06_23.role true ↔ e.sameCase = true ∧
    e.identity check_9a2180065b06_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9a2180065b06_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9a2180065b06_23.office check_9a2180065b06_23.remit = .yes :=
  seen_iff check_9a2180065b06_23 e
example : tests check_9a2180065b06_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
