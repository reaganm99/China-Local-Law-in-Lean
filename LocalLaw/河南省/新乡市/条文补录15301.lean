import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《新乡市北部矿山生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f4c51bb23d7
原文节选
第二十五条（节选）　市、北部矿山所在地县级人民政府自然资源和规划、生态环境、公安、交通运输等部门应当强化执法协作，定期开展专项整治和监督检查，依法严厉打击借助矿山生态修复、项目建设、水泥生产等名义非法开采土石料的行为，加强对非法采矿等破坏北部矿山生态环境行为的监督管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_01f1c77c94f8_25 : Rule :=
  ⟨"市、北部矿山所在地县级人民政府自然资源和规划、生态环境、公安、交通运输等部门", "市、北部矿山所在地县级人民政府自然资源和规划、生态环境、公安、交通运输等部门", "", "强化执法协作，定期开展专项整治和监督检查，依法严厉打击借助矿山生态修复、项目建设、水泥生产等名义非法开采土石料的行为，加强对非法采矿等破坏北部矿山生态环境行为的监督管理", .duty⟩
theorem rule_01f1c77c94f8_25 (e : Evidence) :
    review check_01f1c77c94f8_25 e = outcome check_01f1c77c94f8_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_01f1c77c94f8_25.context = .yes ∧ e.party check_01f1c77c94f8_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_01f1c77c94f8_25.action = .yes ∧ qualification check_01f1c77c94f8_25 e = .yes :=
  review_iff check_01f1c77c94f8_25 e
example : tests check_01f1c77c94f8_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新乡市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192acd7c7905ae7
原文节选
第十五条（节选）　古树名木受到损毁或者生长异常的，养护责任人应当及时报告古树名木主管部门。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_41c80db29a2b_15 : Rule :=
  ⟨"古树名木受到损毁或者生长异常的", "养护责任人", "及时", "报告古树名木主管部门", .duty⟩
theorem rule_41c80db29a2b_15 (e : Evidence) :
    review check_41c80db29a2b_15 e = outcome check_41c80db29a2b_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_41c80db29a2b_15.context = .yes ∧ e.party check_41c80db29a2b_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_41c80db29a2b_15.action = .yes ∧ qualification check_41c80db29a2b_15 e = .yes :=
  review_iff check_41c80db29a2b_15 e
example : tests check_41c80db29a2b_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《新乡市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f639510e0d7e
原文节选
第二十七条（节选）　大型户外广告设施在设置期内，设置人应当每年安排专业人员进行安全检测，确保设施安全。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fc66f68e80e6_27 : Rule :=
  ⟨"大型户外广告设施在设置期内，设置人", "本分句依上下文确定的适用主体", "", "每年安排专业人员进行安全检测，确保设施安全", .duty⟩
theorem rule_fc66f68e80e6_27 (e : Evidence) :
    review check_fc66f68e80e6_27 e = outcome check_fc66f68e80e6_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc66f68e80e6_27.context = .yes ∧ e.party check_fc66f68e80e6_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc66f68e80e6_27.action = .yes ∧ qualification check_fc66f68e80e6_27 e = .yes :=
  review_iff check_fc66f68e80e6_27 e
example : tests check_fc66f68e80e6_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
