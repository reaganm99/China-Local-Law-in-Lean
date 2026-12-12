import LocalLaw.Conditional

/- 按一个条号中的一整句建模，省略其余句，规范空格及换行。版本与条号见每段原文。
duty 和 ban 三项依次为条件、句内另列的主体、行为。主体为空时须根据语境确定。
both 三项依次为主体、首项义务、并列义务。两项都履行才记为符合。
输入须针对同一事件，先核对主体、语境、时间、例外和其他适用前提。标签内部的事实由外部核实。
probes 的六组输入（适用前提、行为一、行为二）依次是
（是，是，是）（是，否，待核）（是，是，否）（是，待核，是）（否，否，否）（待核，是，是）。
结果只反映与所选规范的关系，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conditional

/- 《天水市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191db29f9411235
原文节选
第十七条（节选）　提出立法建议项目时，应当提交立法项目建议书。
阶段义务
-/
def check_ff11cf0aafc1_17 : Clause := .duty "提出立法建议项目时" "" "提交立法项目建议书"
theorem rule_ff11cf0aafc1_17 (f : Key → Fact) :
    evaluate check_ff11cf0aafc1_17 f = .opposed ↔ Opposed check_ff11cf0aafc1_17 f :=
  opposed_iff _ _
example : probes check_ff11cf0aafc1_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天水市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191db29f9411235
原文节选
第十八条（节选）　立法计划在正式确定前，应当与省人民代表大会常务委员会法制工作机构和有关工作机构沟通并征求意见。
阶段义务
-/
def check_ff11cf0aafc1_18 : Clause := .duty "立法计划在正式确定前" "" "与省人民代表大会常务委员会法制工作机构和有关工作机构沟通并征求意见"
theorem rule_ff11cf0aafc1_18 (f : Key → Fact) :
    evaluate check_ff11cf0aafc1_18 f = .opposed ↔ Opposed check_ff11cf0aafc1_18 f :=
  opposed_iff _ _
example : probes check_ff11cf0aafc1_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天水市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191db29f9411235
原文节选
第二十二条（节选）　法规草案在市人民代表大会常务委员会会议一审前，常务委员会有关工作机构应当征求省人民代表大会常务委员会相关工作机构、省人民政府有关部门的意见。
阶段义务
-/
def check_ff11cf0aafc1_22 : Clause := .duty "法规草案在市人民代表大会常务委员会会议一审前" "常务委员会有关工作机构" "征求省人民代表大会常务委员会相关工作机构、省人民政府有关部门的意见"
theorem rule_ff11cf0aafc1_22 (f : Key → Fact) :
    evaluate check_ff11cf0aafc1_22 f = .opposed ↔ Opposed check_ff11cf0aafc1_22 f :=
  opposed_iff _ _
example : probes check_ff11cf0aafc1_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天水市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191db29f9411235
原文节选
第四十三条（节选）　地方性法规草案提请市人民代表大会及其常务委员会会议表决前，应当将法规草案文本和有关资料送省人民政府有关部门、省人民代表大会有关专门委员会和法制委员会、常务委员会有关工作机构和法制工作机构征求意见。
阶段义务
-/
def check_ff11cf0aafc1_43 : Clause := .duty "地方性法规草案提请市人民代表大会及其常务委员会会议表决前" "" "将法规草案文本和有关资料送省人民政府有关部门、省人民代表大会有关专门委员会和法制委员会、常务委员会有关工作机构和法制工作机构征求意见"
theorem rule_ff11cf0aafc1_43 (f : Key → Fact) :
    evaluate check_ff11cf0aafc1_43 f = .opposed ↔ Opposed check_ff11cf0aafc1_43 f :=
  opposed_iff _ _
example : probes check_ff11cf0aafc1_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天水市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016afc561ad5146a
原文节选
第十条（节选）　管护责任单位、责任人发生变更时，应当及时办理管护责任转移手续。
阶段义务
-/
def check_218e73942c8d_10 : Clause := .duty "管护责任单位、责任人发生变更时" "" "及时办理管护责任转移手续"
theorem rule_218e73942c8d_10 (f : Key → Fact) :
    evaluate check_218e73942c8d_10 f = .opposed ↔ Opposed check_218e73942c8d_10 f :=
  opposed_iff _ _
example : probes check_218e73942c8d_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天水市大地湾遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b5a449edd2d51
原文节选
第二十条（节选）　未经批准，任何单位和个人不得在遗址内从事调查、勘探、发掘和文物考古标本采集等活动。
批准或同意等前提
-/
def check_a1631e0166f2_20 : Clause := .ban "未经批准" "任何单位和个人" "在遗址内从事调查、勘探、发掘和文物考古标本采集等活动"
theorem rule_a1631e0166f2_20 (f : Key → Fact) :
    evaluate check_a1631e0166f2_20 f = .opposed ↔ Opposed check_a1631e0166f2_20 f :=
  opposed_iff _ _
example : probes check_a1631e0166f2_20 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
