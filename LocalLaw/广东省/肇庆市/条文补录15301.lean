import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《肇庆市供电设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2c2042c0e5c
原文节选
第十七条（节选）　在依法划定的电力设施保护区内进行打桩、钻探、开挖、使用起重机械、升降机械等可能危及供电设施安全的作业，应当经所在地人民政府电力管理部门批准。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0ce5bdf6fc37_17 : Rule :=
  ⟨"在依法划定的电力设施保护区内进行打桩、钻探、开挖、使用起重机械、升降机械等可能危及供电设施安全的作业，", "本分句依上下文确定的适用主体", "", "经所在地人民政府电力管理部门批准", .duty⟩
theorem rule_0ce5bdf6fc37_17 (e : Evidence) :
    review check_0ce5bdf6fc37_17 e = outcome check_0ce5bdf6fc37_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_0ce5bdf6fc37_17.context = .yes ∧ e.party check_0ce5bdf6fc37_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0ce5bdf6fc37_17.action = .yes ∧ qualification check_0ce5bdf6fc37_17 e = .yes :=
  review_iff check_0ce5bdf6fc37_17 e
example : tests check_0ce5bdf6fc37_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《肇庆市供电设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2c2042c0e5c
原文节选
第二十条（节选）　用户应当对其设备的用电安全负责，防止因设备故障或者安全事故影响电网安全运行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0ce5bdf6fc37_20 : Rule :=
  ⟨"用户", "本分句依上下文确定的适用主体", "", "对其设备的用电安全负责，防止因设备故障或者安全事故影响电网安全运行", .duty⟩
theorem rule_0ce5bdf6fc37_20 (e : Evidence) :
    review check_0ce5bdf6fc37_20 e = outcome check_0ce5bdf6fc37_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_0ce5bdf6fc37_20.context = .yes ∧ e.party check_0ce5bdf6fc37_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0ce5bdf6fc37_20.action = .yes ∧ qualification check_0ce5bdf6fc37_20 e = .yes :=
  review_iff check_0ce5bdf6fc37_20 e
example : tests check_0ce5bdf6fc37_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《肇庆市供电设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2c2042c0e5c
原文节选
第二十三条（节选）　市、县（市、区）电网警务室应当建立健全工作台账制度、联合执法制度和案件线索移送制度，确保电力设施安全和电网运行稳定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0ce5bdf6fc37_23 : Rule :=
  ⟨"市、县（市、区）电网警务室", "本分句依上下文确定的适用主体", "", "建立健全工作台账制度、联合执法制度和案件线索移送制度，确保电力设施安全和电网运行稳定", .duty⟩
theorem rule_0ce5bdf6fc37_23 (e : Evidence) :
    review check_0ce5bdf6fc37_23 e = outcome check_0ce5bdf6fc37_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_0ce5bdf6fc37_23.context = .yes ∧ e.party check_0ce5bdf6fc37_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0ce5bdf6fc37_23.action = .yes ∧ qualification check_0ce5bdf6fc37_23 e = .yes :=
  review_iff check_0ce5bdf6fc37_23 e
example : tests check_0ce5bdf6fc37_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《肇庆市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7604ab9f1027
原文节选
第四十三条（节选）　县（市、区）人民政府林业主管部门应当指导古树名木养护责任人，按照有关技术规范进行科学养护管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2049b3595901_43 : Rule :=
  ⟨"县（市、区）人民政府林业主管部门", "县（市、区）人民政府林业主管部门", "", "指导古树名木养护责任人，按照有关技术规范进行科学养护管理", .duty⟩
theorem rule_2049b3595901_43 (e : Evidence) :
    review check_2049b3595901_43 e = outcome check_2049b3595901_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_2049b3595901_43.context = .yes ∧ e.party check_2049b3595901_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2049b3595901_43.action = .yes ∧ qualification check_2049b3595901_43 e = .yes :=
  review_iff check_2049b3595901_43 e
example : tests check_2049b3595901_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《肇庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741e87234e6bc1
原文节选
第三十九条（节选）　市、县（市、区）人民政府应当设立投诉举报平台，受理不文明行为的投诉举报，并及时查处、反馈结果，为投诉人、举报人保密。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_72aa8655c830_39 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "", "设立投诉举报平台，受理不文明行为的投诉举报，并及时查处、反馈结果，为投诉人、举报人保密", .duty⟩
theorem rule_72aa8655c830_39 (e : Evidence) :
    review check_72aa8655c830_39 e = outcome check_72aa8655c830_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_72aa8655c830_39.context = .yes ∧ e.party check_72aa8655c830_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_72aa8655c830_39.action = .yes ∧ qualification check_72aa8655c830_39 e = .yes :=
  review_iff check_72aa8655c830_39 e
example : tests check_72aa8655c830_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《肇庆市端砚石资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2067536a04928
原文节选
第十三条（节选）　基本建设、旅游发展不得对端砚石资源造成破坏。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a743344a668c_13 : Rule :=
  ⟨"基本建设、旅游发展", "本分句依上下文确定的适用主体", "", "对端砚石资源造成破坏", .ban⟩
theorem rule_a743344a668c_13 (e : Evidence) :
    review check_a743344a668c_13 e = outcome check_a743344a668c_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_a743344a668c_13.context = .yes ∧ e.party check_a743344a668c_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a743344a668c_13.action = .yes ∧ qualification check_a743344a668c_13 e = .yes :=
  review_iff check_a743344a668c_13 e
example : tests check_a743344a668c_13 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
