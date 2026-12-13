import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《承德市城镇住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315f972b52a85
原文节选
第四十条（节选）　供水、供电、供气、供热、通信、有线电视等专项服务的主管部门和专业监管部门依法依规履行相应的职责，依法查处物业管理区域内的违法违规行为。
明示公共机构与工作事项核对
-/
def check_cde8c0d8a177_40 : Rule :=
  ⟨"供水、供电、供气、供热、通信、有线电视等专项服务的主管部门和专业监管部门", "依法依规履行相应的职责，依法查处物业管理区域内的违法违规行为", .responsible⟩
theorem rule_cde8c0d8a177_40 (e : Evidence) :
    review check_cde8c0d8a177_40 e = finding check_cde8c0d8a177_40.role true ↔ e.sameCase = true ∧
    e.identity check_cde8c0d8a177_40.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cde8c0d8a177_40.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cde8c0d8a177_40.office check_cde8c0d8a177_40.remit = .yes :=
  seen_iff check_cde8c0d8a177_40 e
example : tests check_cde8c0d8a177_40 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《承德市野外用火管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45c9444a18ad
原文节选
第九条（节选）　各级人民政府按照属地管理原则，对本行政区域内林边、地边、路边、坟边、矿边、隔离带内的秸秆、杂草、垃圾等可燃物定期巡查并进行全面清理，消除火灾隐患。
明示公共机构与工作事项核对
-/
def check_ca3c3155b874_9 : Rule :=
  ⟨"各级人民政府", "按照属地管理原则，对本行政区域内林边、地边、路边、坟边、矿边、隔离带内的秸秆、杂草、垃圾等可燃物定期巡查并进行全面清理，消除火灾隐患", .responsible⟩
theorem rule_ca3c3155b874_9 (e : Evidence) :
    review check_ca3c3155b874_9 e = finding check_ca3c3155b874_9.role true ↔ e.sameCase = true ∧
    e.identity check_ca3c3155b874_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ca3c3155b874_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ca3c3155b874_9.office check_ca3c3155b874_9.remit = .yes :=
  seen_iff check_ca3c3155b874_9 e
example : tests check_ca3c3155b874_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
