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

/- 《七台河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193667ab1a2461d
原文节选
第五十二条（节选）　常务委员会会议审议地方性法规案时，常务委员会组成人员应当围绕地方性法规案提出审议意见。
阶段义务
-/
def check_d623301e6458_52 : Clause := .duty "常务委员会会议审议地方性法规案时" "常务委员会组成人员" "围绕地方性法规案提出审议意见"
theorem rule_d623301e6458_52 (f : Key → Fact) :
    evaluate check_d623301e6458_52 f = .opposed ↔ Opposed check_d623301e6458_52 f :=
  opposed_iff _ _
example : probes check_d623301e6458_52 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《七台河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193667ab1a2461d
原文节选
第六十三条（节选）　法制委员会、有关专门委员会对地方性法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_d623301e6458_63 : Clause := .duty "法制委员会、有关专门委员会对地方性法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_d623301e6458_63 (f : Key → Fact) :
    evaluate check_d623301e6458_63 f = .opposed ↔ Opposed check_d623301e6458_63 f :=
  opposed_iff _ _
example : probes check_d623301e6458_63 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《七台河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193667ab1a2461d
原文节选
第七十条（节选）　地方性法规草案经常务委员会会议第一次审议后，常务委员会法制工作机构应当向省人民代表大会常务委员会法制工作机构及时通报情况。
阶段义务
-/
def check_d623301e6458_70 : Clause := .duty "地方性法规草案经常务委员会会议第一次审议后" "常务委员会法制工作机构" "向省人民代表大会常务委员会法制工作机构及时通报情况"
theorem rule_d623301e6458_70 (f : Key → Fact) :
    evaluate check_d623301e6458_70 f = .opposed ↔ Opposed check_d623301e6458_70 f :=
  opposed_iff _ _
example : probes check_d623301e6458_70 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《七台河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193667ab1a2461d
原文节选
第七十一条（节选）　报请批准时，应当按照格式和数量要求提交报请批准地方性法规的书面报告、地方性法规文本及其说明、必要的参阅资料。
阶段义务
-/
def check_d623301e6458_71 : Clause := .duty "报请批准时" "" "按照格式和数量要求提交报请批准地方性法规的书面报告、地方性法规文本及其说明、必要的参阅资料"
theorem rule_d623301e6458_71 (f : Key → Fact) :
    evaluate check_d623301e6458_71 f = .opposed ↔ Opposed check_d623301e6458_71 f :=
  opposed_iff _ _
example : probes check_d623301e6458_71 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《七台河市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894cbbf3432742
原文节选
第二十五条（节选）　为保证管线的安全使用需要修剪树木时，应当按照兼顾管线安全使用和树木正常生长的原则进行修剪。
阶段义务
-/
def check_3394170469fc_25 : Clause := .duty "为保证管线的安全使用需要修剪树木时" "" "按照兼顾管线安全使用和树木正常生长的原则进行修剪"
theorem rule_3394170469fc_25 (f : Key → Fact) :
    evaluate check_3394170469fc_25 f = .opposed ↔ Opposed check_3394170469fc_25 f :=
  opposed_iff _ _
example : probes check_3394170469fc_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
