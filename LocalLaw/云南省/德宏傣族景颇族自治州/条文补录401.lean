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

/- 《德宏傣族景颇族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196602a760f0a42
原文节选
第三十五条（节选）　法制和监察司法委员会和有关委员会之间对地方性法规草案的重要问题意见不一致的，应当向主任会议报告。
条件义务
-/
def check_888f755b0196_35 : Clause := .duty "法制和监察司法委员会和有关委员会之间对地方性法规草案的重要问题意见不一致的" "" "向主任会议报告"
theorem rule_888f755b0196_35 (f : Key → Fact) :
    evaluate check_888f755b0196_35 f = .opposed ↔ Opposed check_888f755b0196_35 f :=
  opposed_iff _ _
example : probes check_888f755b0196_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《德宏傣族景颇族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196602a760f0a42
原文节选
第五十条（节选）　法规明确要求有关机关对专门事项作出配套具体规定的，有关机关应当自法规施行之日起1年内作出规定。
条件义务
-/
def check_888f755b0196_50 : Clause := .duty "法规明确要求有关机关对专门事项作出配套具体规定的" "有关机关" "自法规施行之日起1年内作出规定"
theorem rule_888f755b0196_50 (f : Key → Fact) :
    evaluate check_888f755b0196_50 f = .opposed ↔ Opposed check_888f755b0196_50 f :=
  opposed_iff _ _
example : probes check_888f755b0196_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
