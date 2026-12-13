import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《张家口市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa8b993530e7
原文节选
第六条（节选）　各级爱国卫生运动委员会在本级人民政府领导下，负责组织、指导、协调相关行政部门的控制吸烟工作，组织开展控制吸烟工作的宣传、教育和实施的监测评估。
分句明示机构与承办事项
-/
def check_f76cb9b8cb10_6 : Rule :=
  ⟨"各级爱国卫生运动委员会在本级人民政府", "领导下，负责组织、指导、协调相关行政部门的控制吸烟工作，组织开展控制吸烟工作的宣传、教育和实施的监测评估", .responsible⟩
theorem rule_f76cb9b8cb10_6 (e : Evidence) :
    review check_f76cb9b8cb10_6 e = finding check_f76cb9b8cb10_6.role true ↔ e.sameCase = true ∧
    e.identity check_f76cb9b8cb10_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f76cb9b8cb10_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f76cb9b8cb10_6.office check_f76cb9b8cb10_6.remit = .yes :=
  seen_iff check_f76cb9b8cb10_6 e
example : tests check_f76cb9b8cb10_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《张家口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6118f7632ce4
原文节选
第十五条（节选）　街道办事处、乡镇人民政府指导开展物业承接查验工作并公开结果，监督物业项目有序交接。
分句明示机构与承办事项
-/
def check_499e39475d2a_15 : Rule :=
  ⟨"街道办事处、乡镇人民政府", "指导开展物业承接查验工作并公开结果，监督物业项目有序交接", .responsible⟩
theorem rule_499e39475d2a_15 (e : Evidence) :
    review check_499e39475d2a_15 e = finding check_499e39475d2a_15.role true ↔ e.sameCase = true ∧
    e.identity check_499e39475d2a_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_499e39475d2a_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_499e39475d2a_15.office check_499e39475d2a_15.remit = .yes :=
  seen_iff check_499e39475d2a_15 e
example : tests check_499e39475d2a_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
