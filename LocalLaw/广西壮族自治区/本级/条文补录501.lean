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

/- 《广西壮族自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec144a45ae8
原文节选
第五十九条（节选）　自治县的自治条例、单行条例在提请本级人民代表大会审议前，自治县人民代表大会常务委员会应当将条例草案及说明送自治区人民代表大会民族委员会征求意见。
阶段义务
-/
def check_0c4bde179be1_59 : Clause := .duty "自治县的自治条例、单行条例在提请本级人民代表大会审议前" "自治县人民代表大会常务委员会" "将条例草案及说明送自治区人民代表大会民族委员会征求意见"
theorem rule_0c4bde179be1_59 (f : Key → Fact) :
    evaluate check_0c4bde179be1_59 f = .opposed ↔ Opposed check_0c4bde179be1_59 f :=
  opposed_iff _ _
example : probes check_0c4bde179be1_59 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
