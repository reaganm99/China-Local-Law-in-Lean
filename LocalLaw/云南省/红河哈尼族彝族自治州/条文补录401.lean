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
第三十四条（节选）　法制委员会和有关委员会之间对地方性法规草案的重要问题意见不一致的，应当向主任会议报告。
条件义务
-/
def check_9610556b394a_34 : Clause := .duty "法制委员会和有关委员会之间对地方性法规草案的重要问题意见不一致的" "" "向主任会议报告"
theorem rule_9610556b394a_34 (f : Key → Fact) :
    evaluate check_9610556b394a_34 f = .opposed ↔ Opposed check_9610556b394a_34 f :=
  opposed_iff _ _
example : probes check_9610556b394a_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《红河哈尼族彝族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965af428887d5b
原文节选
第四十九条（节选）　有关机关未能在期限内作出配套具体规定的，应当向常务委员会说明情况。
条件义务
-/
def check_9610556b394a_49 : Clause := .duty "有关机关未能在期限内作出配套具体规定的" "" "向常务委员会说明情况"
theorem rule_9610556b394a_49 (f : Key → Fact) :
    evaluate check_9610556b394a_49 f = .opposed ↔ Opposed check_9610556b394a_49 f :=
  opposed_iff _ _
example : probes check_9610556b394a_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
