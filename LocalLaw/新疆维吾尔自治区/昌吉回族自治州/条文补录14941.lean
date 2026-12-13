import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《昌吉回族自治州促进农作物种子产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019155a273b30c67
原文节选
第四条（节选）　州、县（市）农业农村主管部门负责本行政区域内农作物种子生产的指导、监督和管理，建立种子追溯体系，保障种子质量安全，支持和鼓励农作物种子生产企业建立稳定的生产基地，为生产企业和基地农户提供信息、咨询、技术等公共服务。
明示公共机构与工作事项核对
-/
def check_4bed2e30dbb4_4 : Rule :=
  ⟨"州、县（市）农业农村主管部门", "负责本行政区域内农作物种子生产的指导、监督和管理，建立种子追溯体系，保障种子质量安全，支持和鼓励农作物种子生产企业建立稳定的生产基地，为生产企业和基地农户提供信息、咨询、技术等公共服务", .responsible⟩
theorem rule_4bed2e30dbb4_4 (e : Evidence) :
    review check_4bed2e30dbb4_4 e = finding check_4bed2e30dbb4_4.role true ↔ e.sameCase = true ∧
    e.identity check_4bed2e30dbb4_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4bed2e30dbb4_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4bed2e30dbb4_4.office check_4bed2e30dbb4_4.remit = .yes :=
  seen_iff check_4bed2e30dbb4_4 e
example : tests check_4bed2e30dbb4_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《昌吉回族自治州促进农作物种子产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019155a273b30c67
原文节选
第七条（节选）　县（市）、乡（镇）人民政府支持、协调、指导种子生产基地土地流转工作，通过农村综合产权交易中心，规范土地流转，保障种子生产基地稳定。
明示公共机构与工作事项核对
-/
def check_4bed2e30dbb4_7 : Rule :=
  ⟨"县（市）、乡（镇）人民政府", "支持、协调、指导种子生产基地土地流转工作，通过农村综合产权交易中心，规范土地流转，保障种子生产基地稳定", .responsible⟩
theorem rule_4bed2e30dbb4_7 (e : Evidence) :
    review check_4bed2e30dbb4_7 e = finding check_4bed2e30dbb4_7.role true ↔ e.sameCase = true ∧
    e.identity check_4bed2e30dbb4_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4bed2e30dbb4_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4bed2e30dbb4_7.office check_4bed2e30dbb4_7.remit = .yes :=
  seen_iff check_4bed2e30dbb4_7 e
example : tests check_4bed2e30dbb4_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
