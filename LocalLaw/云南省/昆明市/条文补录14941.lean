import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《昆明市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d2499962fa7
原文节选
第七条（节选）　生态环境主管部门对大气污染防治实施统一监督管理，城市管理、公安、住房城乡建设、市场监管、农业农村、交通运输、工业和信息化、发展改革、自然资源、林草、应急、气象等部门在各自职责范围内对大气污染防治实施监督管理。
明示公共机构与工作事项核对
-/
def check_2de1d706e95b_7 : Rule :=
  ⟨"生态环境主管部门", "对大气污染防治实施统一监督管理，城市管理、公安、住房城乡建设、市场监管、农业农村、交通运输、工业和信息化、发展改革、自然资源、林草、应急、气象等部门在各自职责范围内对大气污染防治实施监督管理", .responsible⟩
theorem rule_2de1d706e95b_7 (e : Evidence) :
    review check_2de1d706e95b_7 e = finding check_2de1d706e95b_7.role true ↔ e.sameCase = true ∧
    e.identity check_2de1d706e95b_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2de1d706e95b_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2de1d706e95b_7.office check_2de1d706e95b_7.remit = .yes :=
  seen_iff check_2de1d706e95b_7 e
example : tests check_2de1d706e95b_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《昆明市松华坝水库保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f110ab30d6
原文节选
第二十六条（节选）　有关行政主管部门对在水源保护区的建设项目，从严控制，依法审批，加强日常监督管理工作。
明示公共机构与工作事项核对
-/
def check_846d07661d62_26 : Rule :=
  ⟨"有关行政主管部门", "对在水源保护区的建设项目，从严控制，依法审批，加强日常监督管理工作", .responsible⟩
theorem rule_846d07661d62_26 (e : Evidence) :
    review check_846d07661d62_26 e = finding check_846d07661d62_26.role true ↔ e.sameCase = true ∧
    e.identity check_846d07661d62_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_846d07661d62_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_846d07661d62_26.office check_846d07661d62_26.remit = .yes :=
  seen_iff check_846d07661d62_26 e
example : tests check_846d07661d62_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
