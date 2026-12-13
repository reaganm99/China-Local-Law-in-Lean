import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《眉山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191defea8f72260
原文节选
第三十条（节选）　市、县（区）人民政府政务服务主管部门应当建立健全预约办理、预审咨询和“前台综合受理、后台分类审批、综合窗口出件”等制度，实行首问负责、一次告知、延时服务、帮办代办、责任追究等制度。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3d593e3ad18e_30 : Rule :=
  ⟨"市、县（区）人民政府政务服务主管部门", "市、县（区）人民政府政务服务主管部门", "", "建立健全预约办理、预审咨询和“前台综合受理、后台分类审批、综合窗口出件”等制度，实行首问负责、一次告知、延时服务、帮办代办、责任追究等制度", .duty⟩
theorem rule_3d593e3ad18e_30 (e : Evidence) :
    review check_3d593e3ad18e_30 e = outcome check_3d593e3ad18e_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_3d593e3ad18e_30.context = .yes ∧ e.party check_3d593e3ad18e_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3d593e3ad18e_30.action = .yes ∧ qualification check_3d593e3ad18e_30 e = .yes :=
  review_iff check_3d593e3ad18e_30 e
example : tests check_3d593e3ad18e_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《眉山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee6caec44a98
原文节选
第二十条（节选）　因特殊情况需要临时占用广场、公园等公共场地进行文化、宣传等活动的，应当经市容环境卫生行政主管部门批准；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_97d3876da6a5_20 : Rule :=
  ⟨"因特殊情况需要临时占用广场、公园等公共场地进行文化、宣传等活动的，", "本分句依上下文确定的适用主体", "", "经市容环境卫生行政主管部门批准", .duty⟩
theorem rule_97d3876da6a5_20 (e : Evidence) :
    review check_97d3876da6a5_20 e = outcome check_97d3876da6a5_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_97d3876da6a5_20.context = .yes ∧ e.party check_97d3876da6a5_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_97d3876da6a5_20.action = .yes ∧ qualification check_97d3876da6a5_20 e = .yes :=
  review_iff check_97d3876da6a5_20 e
example : tests check_97d3876da6a5_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《眉山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee6caec44a98
原文节选
第四十条（节选）　乡（镇）人民政府所在地建成区街道或者其他公共区域内，不得敞养家畜家禽。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_97d3876da6a5_40 : Rule :=
  ⟨"乡（镇）人民政府所在地建成区街道或者其他公共区域内，", "本分句依上下文确定的适用主体", "", "敞养家畜家禽", .ban⟩
theorem rule_97d3876da6a5_40 (e : Evidence) :
    review check_97d3876da6a5_40 e = outcome check_97d3876da6a5_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_97d3876da6a5_40.context = .yes ∧ e.party check_97d3876da6a5_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_97d3876da6a5_40.action = .yes ∧ qualification check_97d3876da6a5_40 e = .yes :=
  review_iff check_97d3876da6a5_40 e
example : tests check_97d3876da6a5_40 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
