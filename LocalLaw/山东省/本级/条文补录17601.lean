import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《山东省院前急救条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f77b14be5eae
原文节选
第七条（节选）　设区的市、县（市、区）急救（指挥）中心负责院前医疗急救工作的指挥调度，承担重大社会活动院前医疗急救保障、突发事件医疗急救处置以及急救能力培训等工作。
同一办理主体的机构身份与职责记录
-/
def check_3e6fad004101_7 : Rule :=
  ⟨"设区的市、县（市、区）急救（指挥）中心", "院前医疗急救工作的指挥调度，承担重大社会活动院前医疗急救保障、突发事件医疗急救处置以及急救能力培训等工作", .responsible⟩
theorem rule_3e6fad004101_7 (e : Evidence) :
    review check_3e6fad004101_7 e = finding check_3e6fad004101_7.role true ↔ e.sameCase = true ∧
    e.identity check_3e6fad004101_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3e6fad004101_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3e6fad004101_7.office check_3e6fad004101_7.remit = .yes :=
  seen_iff check_3e6fad004101_7 e
example : tests check_3e6fad004101_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《山东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b3492f2637f67
原文节选
第五十条（节选）　公安、民政、司法行政、人力资源社会保障等有关部门以及共产主义青年团、妇女联合会等人民团体、社会组织应当和专门学校建立帮教对接机制，加强与结束专门教育的未成年人的联系，开展困难帮扶、社会融入等服务，帮助解决实际困难和问题；
同一办理主体的机构身份与应办事项记录
-/
def check_0384efc776c0_50 : Rule :=
  ⟨"公安、民政、司法行政、人力资源社会保障等有关部门以及共产主义青年团、妇女联合会等人民团体、社会组织", "和专门学校建立帮教对接机制，加强与结束专门教育的未成年人的联系，开展困难帮扶、社会融入等服务，帮助解决实际困难和问题", .duty⟩
theorem rule_0384efc776c0_50 (e : Evidence) :
    review check_0384efc776c0_50 e = finding check_0384efc776c0_50.role true ↔ e.sameCase = true ∧
    e.identity check_0384efc776c0_50.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0384efc776c0_50.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0384efc776c0_50.office check_0384efc776c0_50.remit = .yes :=
  seen_iff check_0384efc776c0_50 e
example : tests check_0384efc776c0_50 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《山东省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d0b40436e
原文节选
第六条（节选）　风景名胜区所在地县级以上人民政府设置的风景名胜区管理机构，负责风景名胜区的保护、利用和管理的具体工作，并接受风景名胜区主管部门的指导和监督。
同一办理主体的机构身份与职责记录
-/
def check_9e65b85b63f3_6 : Rule :=
  ⟨"风景名胜区所在地县级以上人民政府设置的风景名胜区管理机构", "风景名胜区的保护、利用和管理的具体工作，并接受风景名胜区主管部门的指导和监督", .responsible⟩
theorem rule_9e65b85b63f3_6 (e : Evidence) :
    review check_9e65b85b63f3_6 e = finding check_9e65b85b63f3_6.role true ↔ e.sameCase = true ∧
    e.identity check_9e65b85b63f3_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9e65b85b63f3_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9e65b85b63f3_6.office check_9e65b85b63f3_6.remit = .yes :=
  seen_iff check_9e65b85b63f3_6 e
example : tests check_9e65b85b63f3_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
