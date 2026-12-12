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

/- 《莆田市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558751c72748
原文节选
第十九条（节选）　山体修复过程中，不得对修复治理区域周边的生态环境造成新的破坏。
阶段禁止
-/
def check_d4e72af1d765_19 : Clause := .ban "山体修复过程中" "" "对修复治理区域周边的生态环境造成新的破坏"
theorem rule_d4e72af1d765_19 (f : Key → Fact) :
    evaluate check_d4e72af1d765_19 f = .opposed ↔ Opposed check_d4e72af1d765_19 f :=
  opposed_iff _ _
example : probes check_d4e72af1d765_19 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
