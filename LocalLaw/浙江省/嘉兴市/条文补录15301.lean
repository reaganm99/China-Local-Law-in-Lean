import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《嘉兴市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d096e43017d0ccf16be04fc
原文节选
第三条（节选）　市、县（市、区）人民政府、嘉兴经济技术开发区（国际商务区）管委会、嘉兴港区管委会应当加强对养犬管理工作的领导，建立养犬管理协调和保障机制，协调解决养犬管理工作中的重大问题，将养犬管理工作所需资金纳入财政预算。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9afbb6882797_3 : Rule :=
  ⟨"市、县（市、区）人民政府、嘉兴经济技术开发区（国际商务区）管委会、嘉兴港区管委会", "本分句依上下文确定的适用主体", "", "加强对养犬管理工作的领导，建立养犬管理协调和保障机制，协调解决养犬管理工作中的重大问题，将养犬管理工作所需资金纳入财政预算", .duty⟩
theorem rule_9afbb6882797_3 (e : Evidence) :
    review check_9afbb6882797_3 e = outcome check_9afbb6882797_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_9afbb6882797_3.context = .yes ∧ e.party check_9afbb6882797_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9afbb6882797_3.action = .yes ∧ qualification check_9afbb6882797_3 e = .yes :=
  review_iff check_9afbb6882797_3 e
example : tests check_9afbb6882797_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《嘉兴市智能网联车辆道路测试与应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dce0118552f83
原文节选
第十九条（节选）　经济和信息化部门应当会同公安机关交通管理、交通运输、应急管理和数据资源管理等部门加强智能网联车辆风险与突发事件应对工作，制定应急预案，对相关企业风险与突发事件应对活动进行指导和监督。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2a059e1b9798_19 : Rule :=
  ⟨"经济和信息化部门", "经济和信息化部门", "", "会同公安机关交通管理、交通运输、应急管理和数据资源管理等部门加强智能网联车辆风险与突发事件应对工作，制定应急预案，对相关企业风险与突发事件应对活动进行指导和监督", .duty⟩
theorem rule_2a059e1b9798_19 (e : Evidence) :
    review check_2a059e1b9798_19 e = outcome check_2a059e1b9798_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_2a059e1b9798_19.context = .yes ∧ e.party check_2a059e1b9798_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2a059e1b9798_19.action = .yes ∧ qualification check_2a059e1b9798_19 e = .yes :=
  review_iff check_2a059e1b9798_19 e
example : tests check_2a059e1b9798_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
