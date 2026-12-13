import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《银川市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825d79b6846
原文节选
第三条（节选）　市、县（区、市）爱国卫生运动委员会（简称爱卫会）在本级人民政府领导下，负责组织协调本行政区域内的控制吸烟工作。
分句明示机构与承办事项
-/
def check_ba9a56074b51_3 : Rule :=
  ⟨"市、县（区、市）爱国卫生运动委员会（简称爱卫会）在本级人民政府", "领导下，负责组织协调本行政区域内的控制吸烟工作", .responsible⟩
theorem rule_ba9a56074b51_3 (e : Evidence) :
    review check_ba9a56074b51_3 e = finding check_ba9a56074b51_3.role true ↔ e.sameCase = true ∧
    e.identity check_ba9a56074b51_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ba9a56074b51_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ba9a56074b51_3.office check_ba9a56074b51_3.remit = .yes :=
  seen_iff check_ba9a56074b51_3 e
example : tests check_ba9a56074b51_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《银川市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df017236bb6c40101d
原文节选
第五条（节选）　市人民政府综合执法监督部门负责全市养犬管理工作的组织、监督和指导。
分句明示机构与承办事项
-/
def check_16373920787c_5 : Rule :=
  ⟨"市人民政府综合执法监督部门", "负责全市养犬管理工作的组织、监督和指导", .responsible⟩
theorem rule_16373920787c_5 (e : Evidence) :
    review check_16373920787c_5 e = finding check_16373920787c_5.role true ↔ e.sameCase = true ∧
    e.identity check_16373920787c_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_16373920787c_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_16373920787c_5.office check_16373920787c_5.remit = .yes :=
  seen_iff check_16373920787c_5 e
example : tests check_16373920787c_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《银川市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ec7c86028
原文节选
第五条（节选）　市、县(区)人民代表大会常务委员会对本级人民政府实行行政执法责任制的工作进行监督；
分句明示机构与承办事项
-/
def check_2ce60144cea6_5 : Rule :=
  ⟨"市、县(区)人民代表大会常务委员会", "对本级人民政府实行行政执法责任制的工作进行监督", .responsible⟩
theorem rule_2ce60144cea6_5 (e : Evidence) :
    review check_2ce60144cea6_5 e = finding check_2ce60144cea6_5.role true ↔ e.sameCase = true ∧
    e.identity check_2ce60144cea6_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2ce60144cea6_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2ce60144cea6_5.office check_2ce60144cea6_5.remit = .yes :=
  seen_iff check_2ce60144cea6_5 e
example : tests check_2ce60144cea6_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
