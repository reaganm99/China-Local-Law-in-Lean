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

/- 《克孜勒苏柯尔克孜自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24f6ec07758
原文节选
第五十一条（节选）　立法规划和年度立法计划草案通过前，应当征求自治区人民代表大会常务委员会法制工作机构的意见。
阶段义务
-/
def check_f8464127ec6a_51 : Clause := .duty "立法规划和年度立法计划草案通过前" "" "征求自治区人民代表大会常务委员会法制工作机构的意见"
theorem rule_f8464127ec6a_51 (f : Key → Fact) :
    evaluate check_f8464127ec6a_51 f = .opposed ↔ Opposed check_f8464127ec6a_51 f :=
  opposed_iff _ _
example : probes check_f8464127ec6a_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《克孜勒苏柯尔克孜自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181968021090196d256f30e25c5
原文节选
第十八条（节选）　自治州人民代表大会举行会议时，自治州人民代表大会代表应当出席。
阶段义务
-/
def check_073362df1073_18 : Clause := .duty "自治州人民代表大会举行会议时" "自治州人民代表大会代表" "出席"
theorem rule_073362df1073_18 (f : Key → Fact) :
    evaluate check_073362df1073_18 f = .opposed ↔ Opposed check_073362df1073_18 f :=
  opposed_iff _ _
example : probes check_073362df1073_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《克孜勒苏柯尔克孜自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181968021090196d256f30e25c5
原文节选
第四十条（节选）　自治州人民代表大会全体会议选举时，应当设秘密写票处。
阶段义务
-/
def check_073362df1073_40 : Clause := .duty "自治州人民代表大会全体会议选举时" "" "设秘密写票处"
theorem rule_073362df1073_40 (f : Key → Fact) :
    evaluate check_073362df1073_40 f = .opposed ↔ Opposed check_073362df1073_40 f :=
  opposed_iff _ _
example : probes check_073362df1073_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
