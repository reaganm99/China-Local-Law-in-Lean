import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《通辽市蒙医正骨保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966190811c4975
原文节选
第七条（节选）　市、旗县级人民政府文化旅游主管部门负责蒙医正骨非物质文化遗产认定、记录、建档、传承和传播工作，组织协调有关部门对蒙医正骨资源状况进行调查，建立蒙医正骨资料档案，指导、监督蒙医正骨非物质文化遗产代表性传承人开展授徒传艺活动，培养后继人才，依法查处蒙医正骨非物质文化遗产认定、记录、建档、传承和传播工作的违法行为，并履行法律法规规定的其他蒙医正骨非物质文化遗产保护职责。
机构身份与职责记录
-/
def check_79a6c54cd685_7 : Rule :=
  ⟨"市、旗县级人民政府文化旅游主管部门", "蒙医正骨非物质文化遗产认定、记录、建档、传承和传播工作，组织协调有关部门对蒙医正骨资源状况进行调查，建立蒙医正骨资料档案，指导、监督蒙医正骨非物质文化遗产代表性传承人开展授徒传艺活动，培养后继人才，依法查处蒙医正骨非物质文化遗产认定、记录、建档、传承和传播工作的违法行为，并履行法律法规规定的其他蒙医正骨非物质文化遗产保护职责", .responsible⟩
theorem rule_79a6c54cd685_7 (e : Evidence) :
    review check_79a6c54cd685_7 e = finding check_79a6c54cd685_7.role true ↔ e.sameCase = true ∧
    e.identity check_79a6c54cd685_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_79a6c54cd685_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_79a6c54cd685_7.office check_79a6c54cd685_7.remit = .yes :=
  seen_iff check_79a6c54cd685_7 e
example : tests check_79a6c54cd685_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《通辽市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05701f21d381b
原文节选
第九条（节选）　市、旗县级人民政府规划主管部门负责会同生态环境、水行政、供水行业主管部门等有关部门将饮用水水源保护专项规划、饮用水水源建设专项规划、供水规划等纳入国土空间规划和矿产资源总体规划，并履行法律、法规规定的其他监督管理职责。
机构身份与职责记录
-/
def check_93acefba464f_9 : Rule :=
  ⟨"市、旗县级人民政府规划主管部门", "会同生态环境、水行政、供水行业主管部门等有关部门将饮用水水源保护专项规划、饮用水水源建设专项规划、供水规划等纳入国土空间规划和矿产资源总体规划，并履行法律、法规规定的其他监督管理职责", .responsible⟩
theorem rule_93acefba464f_9 (e : Evidence) :
    review check_93acefba464f_9 e = finding check_93acefba464f_9.role true ↔ e.sameCase = true ∧
    e.identity check_93acefba464f_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_93acefba464f_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_93acefba464f_9.office check_93acefba464f_9.remit = .yes :=
  seen_iff check_93acefba464f_9 e
example : tests check_93acefba464f_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
