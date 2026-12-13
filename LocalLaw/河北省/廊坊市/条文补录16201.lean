import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《廊坊市公共卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45cc82760af5
原文节选
第十六条（节选）　市、县（市、区）人民政府对本行政区域的食品药品安全监督管理工作负责，统一领导、组织、协调本行政区域的食品药品安全监督管理工作以及食品药品安全突发事件应对工作，建立健全食品药品安全监督管理工作机制和信息共享机制。
分句明示机构与承办事项
-/
def check_e6dcb20bf463_16 : Rule :=
  ⟨"市、县（市、区）人民政府", "对本行政区域的食品药品安全监督管理工作负责，统一领导、组织、协调本行政区域的食品药品安全监督管理工作以及食品药品安全突发事件应对工作，建立健全食品药品安全监督管理工作机制和信息共享机制", .responsible⟩
theorem rule_e6dcb20bf463_16 (e : Evidence) :
    review check_e6dcb20bf463_16 e = finding check_e6dcb20bf463_16.role true ↔ e.sameCase = true ∧
    e.identity check_e6dcb20bf463_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e6dcb20bf463_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e6dcb20bf463_16.office check_e6dcb20bf463_16.remit = .yes :=
  seen_iff check_e6dcb20bf463_16 e
example : tests check_e6dcb20bf463_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
