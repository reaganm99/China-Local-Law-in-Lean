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

/- 《红河哈尼族彝族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965af428887d5b
原文节选
第十二条（节选）　立法规划草案和年度立法计划草案通过前，应当报送云南省人民代表大会及其常务委员会有关委员会征求意见。
阶段义务
-/
def check_9610556b394a_12 : Clause := .duty "立法规划草案和年度立法计划草案通过前" "" "报送云南省人民代表大会及其常务委员会有关委员会征求意见"
theorem rule_9610556b394a_12 (f : Key → Fact) :
    evaluate check_9610556b394a_12 f = .opposed ↔ Opposed check_9610556b394a_12 f :=
  opposed_iff _ _
example : probes check_9610556b394a_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《红河哈尼族彝族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965af428887d5b
原文节选
第三十三条（节选）　地方性法规案经常务委员会会议第一次审议后，有关委员会应当研究并整理常务委员会组成人员的审议意见。
阶段义务
-/
def check_9610556b394a_33 : Clause := .duty "地方性法规案经常务委员会会议第一次审议后" "有关委员会" "研究并整理常务委员会组成人员的审议意见"
theorem rule_9610556b394a_33 (f : Key → Fact) :
    evaluate check_9610556b394a_33 f = .opposed ↔ Opposed check_9610556b394a_33 f :=
  opposed_iff _ _
example : probes check_9610556b394a_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
