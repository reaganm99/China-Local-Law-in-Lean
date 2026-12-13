import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《佛山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e313801809e727c8300ff
原文节选
第六条（节选）　工会、共青团、妇联、残联等人民团体应当发挥各自职能作用，做好文明行为促进工作。
机构身份与应办事项记录
-/
def check_8449a2a20fc1_6 : Rule :=
  ⟨"工会、共青团、妇联、残联等人民团体", "发挥各自职能作用，做好文明行为促进工作", .duty⟩
theorem rule_8449a2a20fc1_6 (e : Evidence) :
    review check_8449a2a20fc1_6 e = finding check_8449a2a20fc1_6.role true ↔ e.sameCase = true ∧
    e.identity check_8449a2a20fc1_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8449a2a20fc1_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8449a2a20fc1_6.office check_8449a2a20fc1_6.remit = .yes :=
  seen_iff check_8449a2a20fc1_6 e
example : tests check_8449a2a20fc1_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《佛山市非户籍人口居住登记条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36bc11b50300
原文节选
第六条（节选）　相关行政主管部门和单位应当将采集到的非本市户籍人口的居住、就业、教育、社保、房产、信用、卫生、计生、婚姻、住房公积金、随迁子女等信息，纳入全市统一的非本市户籍人口信息数据库进行管理和应用，推进非本市户籍人口信息一次录入、多方互通、资源共享，为实现基本公共服务常住人口全覆盖提供信息支持，为非本市户籍人口办理有关事项和获取公共服务提供便利。
机构身份与应办事项记录
-/
def check_3f45855cd70b_6 : Rule :=
  ⟨"相关行政主管部门和单位", "将采集到的非本市户籍人口的居住、就业、教育、社保、房产、信用、卫生、计生、婚姻、住房公积金、随迁子女等信息，纳入全市统一的非本市户籍人口信息数据库进行管理和应用，推进非本市户籍人口信息一次录入、多方互通、资源共享，为实现基本公共服务常住人口全覆盖提供信息支持，为非本市户籍人口办理有关事项和获取公共服务提供便利", .duty⟩
theorem rule_3f45855cd70b_6 (e : Evidence) :
    review check_3f45855cd70b_6 e = finding check_3f45855cd70b_6.role true ↔ e.sameCase = true ∧
    e.identity check_3f45855cd70b_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3f45855cd70b_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3f45855cd70b_6.office check_3f45855cd70b_6.remit = .yes :=
  seen_iff check_3f45855cd70b_6 e
example : tests check_3f45855cd70b_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
