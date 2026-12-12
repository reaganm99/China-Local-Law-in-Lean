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

/- 《贵州省黔中水利枢纽工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad81f595e5c
原文节选
第二十七条（节选）　因抗旱、调水、防汛或者排涝使用黔中水利枢纽工程调水设施的，使用人应当依法给予适当补偿。
条件义务
-/
def check_707974229dac_27 : Clause := .duty "因抗旱、调水、防汛或者排涝使用黔中水利枢纽工程调水设施的" "使用人" "依法给予适当补偿"
theorem rule_707974229dac_27 (f : Key → Fact) :
    evaluate check_707974229dac_27 f = .opposed ↔ Opposed check_707974229dac_27 f :=
  opposed_iff _ _
example : probes check_707974229dac_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
