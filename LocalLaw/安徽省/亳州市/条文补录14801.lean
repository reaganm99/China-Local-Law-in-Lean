import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《亳州市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e4a2d452e75
原文节选
第四条（节选）　住房城乡建设部门负责建设工程中住宅电梯机房、井道、底坑等工程质量的监督管理，对设计、建设等单位落实住宅电梯选型配置具体规定的情况进行监督检查，督促建设单位在住宅电梯移交给使用单位前履行住宅电梯安全管理职责，指导、监督物业专项维修资金的申请和使用，督促受委托管理住宅电梯的物业服务企业履行使用单位职责。
机构身份与职责记录
-/
def check_d66c86b18850_4 : Rule :=
  ⟨"住房城乡建设部门", "建设工程中住宅电梯机房、井道、底坑等工程质量的监督管理，对设计、建设等单位落实住宅电梯选型配置具体规定的情况进行监督检查，督促建设单位在住宅电梯移交给使用单位前履行住宅电梯安全管理职责，指导、监督物业专项维修资金的申请和使用，督促受委托管理住宅电梯的物业服务企业履行使用单位职责", .responsible⟩
theorem rule_d66c86b18850_4 (e : Evidence) :
    review check_d66c86b18850_4 e = finding check_d66c86b18850_4.role true ↔ e.sameCase = true ∧
    e.identity check_d66c86b18850_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d66c86b18850_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d66c86b18850_4.office check_d66c86b18850_4.remit = .yes :=
  seen_iff check_d66c86b18850_4 e
example : tests check_d66c86b18850_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
