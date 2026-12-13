import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《克孜勒苏柯尔克孜自治州城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181835a53bb01835a5fb29d00da
原文节选
第十九条（节选）　从事工程建设不得影响供热设施安全。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_787e04958ef7_19 : Rule :=
  ⟨"从事工程建设", "从事工程建设", "", "影响供热设施安全", .ban⟩
theorem rule_787e04958ef7_19 (e : Evidence) :
    review check_787e04958ef7_19 e = outcome check_787e04958ef7_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_787e04958ef7_19.context = .yes ∧ e.party check_787e04958ef7_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_787e04958ef7_19.action = .yes ∧ qualification check_787e04958ef7_19 e = .yes :=
  review_iff check_787e04958ef7_19 e
example : tests check_787e04958ef7_19 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《克孜勒苏柯尔克孜自治州城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181835a53bb01835a5fb29d00da
原文节选
第二十八条（节选）　供热企业应当制定供热突发事件应急预案，储备应急物资和装备，组建应急抢险队伍，每年至少组织一次供热突发事件的综合应急演练。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_787e04958ef7_28 : Rule :=
  ⟨"供热企业", "供热企业", "", "制定供热突发事件应急预案，储备应急物资和装备，组建应急抢险队伍，每年至少组织一次供热突发事件的综合应急演练", .duty⟩
theorem rule_787e04958ef7_28 (e : Evidence) :
    review check_787e04958ef7_28 e = outcome check_787e04958ef7_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_787e04958ef7_28.context = .yes ∧ e.party check_787e04958ef7_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_787e04958ef7_28.action = .yes ∧ qualification check_787e04958ef7_28 e = .yes :=
  review_iff check_787e04958ef7_28 e
example : tests check_787e04958ef7_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《克孜勒苏柯尔克孜自治州燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fae908621e
原文节选
第十一条（节选）　管道燃气经营者入户检查发现燃气安全隐患的，应当提醒燃气用户及时整改；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3751c6989b44_11 : Rule :=
  ⟨"管道燃气经营者入户检查发现燃气安全隐患的，", "本分句依上下文确定的适用主体", "", "提醒燃气用户及时整改", .duty⟩
theorem rule_3751c6989b44_11 (e : Evidence) :
    review check_3751c6989b44_11 e = outcome check_3751c6989b44_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_3751c6989b44_11.context = .yes ∧ e.party check_3751c6989b44_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3751c6989b44_11.action = .yes ∧ qualification check_3751c6989b44_11 e = .yes :=
  review_iff check_3751c6989b44_11 e
example : tests check_3751c6989b44_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《克孜勒苏柯尔克孜自治州绿色矿山建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bc99f0256f05
原文节选
第十四条（节选）　矿山企业应当注重科技创新，加快推动绿色低碳先进适用技术应用，建设数字化矿山，实现生产、经营和管理信息化、智能化；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fd538ac1607f_14 : Rule :=
  ⟨"矿山企业", "矿山企业", "", "注重科技创新，加快推动绿色低碳先进适用技术应用，建设数字化矿山，实现生产、经营和管理信息化、智能化", .duty⟩
theorem rule_fd538ac1607f_14 (e : Evidence) :
    review check_fd538ac1607f_14 e = outcome check_fd538ac1607f_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_fd538ac1607f_14.context = .yes ∧ e.party check_fd538ac1607f_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fd538ac1607f_14.action = .yes ∧ qualification check_fd538ac1607f_14 e = .yes :=
  review_iff check_fd538ac1607f_14 e
example : tests check_fd538ac1607f_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《克孜勒苏柯尔克孜自治州防范和治理拖欠中小企业款项和农民工工资条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3aa108f1424c
原文节选
第七条（节选）　机关、事业单位从中小企业采购货物、工程、服务，应当自货物、工程、服务交付之日起三十日内支付款项；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_dc6cc4a09377_7 : Rule :=
  ⟨"机关、事业单位从中小企业采购货物、工程、服务，", "本分句依上下文确定的适用主体", "", "自货物、工程、服务交付之日起三十日内支付款项", .duty⟩
theorem rule_dc6cc4a09377_7 (e : Evidence) :
    review check_dc6cc4a09377_7 e = outcome check_dc6cc4a09377_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_dc6cc4a09377_7.context = .yes ∧ e.party check_dc6cc4a09377_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dc6cc4a09377_7.action = .yes ∧ qualification check_dc6cc4a09377_7 e = .yes :=
  review_iff check_dc6cc4a09377_7 e
example : tests check_dc6cc4a09377_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《克孜勒苏柯尔克孜自治州阿图什无花果产业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd7d03c602904
原文节选
第十条（节选）　自治州和有关县（市）人民政府应当支持生产经营主体以阿图什无花果果实、叶片等为原料，开发无花果食品、保健品、含无花果成分的药品等衍生高附加值产品，延长无花果产业链。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_db9752601df9_10 : Rule :=
  ⟨"自治州和有关县（市）人民政府", "自治州和有关县（市）人民政府", "", "支持生产经营主体以阿图什无花果果实、叶片等为原料，开发无花果食品、保健品、含无花果成分的药品等衍生高附加值产品，延长无花果产业链", .duty⟩
theorem rule_db9752601df9_10 (e : Evidence) :
    review check_db9752601df9_10 e = outcome check_db9752601df9_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_db9752601df9_10.context = .yes ∧ e.party check_db9752601df9_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_db9752601df9_10.action = .yes ∧ qualification check_db9752601df9_10 e = .yes :=
  review_iff check_db9752601df9_10 e
example : tests check_db9752601df9_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
