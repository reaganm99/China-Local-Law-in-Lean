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

/- 《玉树藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9bc1f81200b
原文节选
第三十五条（节选）　常务委员会会议审议地方性法规案时，应当邀请有关的自治州人民代表大会代表列席会议。
阶段义务
-/
def check_210033aa5c82_35 : Clause := .duty "常务委员会会议审议地方性法规案时" "" "邀请有关的自治州人民代表大会代表列席会议"
theorem rule_210033aa5c82_35 (f : Key → Fact) :
    evaluate check_210033aa5c82_35 f = .opposed ↔ Opposed check_210033aa5c82_35 f :=
  opposed_iff _ _
example : probes check_210033aa5c82_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
