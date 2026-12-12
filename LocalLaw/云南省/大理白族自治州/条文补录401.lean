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

/- 《大理白族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c81d2031a06
原文节选
第四十三条（节选）　法规明确要求有关机关对专门事项作出配套具体规定的，有关机关应当自法规施行之日起1年内作出规定。
条件义务
-/
def check_0a63a0d2974e_43 : Clause := .duty "法规明确要求有关机关对专门事项作出配套具体规定的" "有关机关" "自法规施行之日起1年内作出规定"
theorem rule_0a63a0d2974e_43 (f : Key → Fact) :
    evaluate check_0a63a0d2974e_43 f = .opposed ↔ Opposed check_0a63a0d2974e_43 f :=
  opposed_iff _ _
example : probes check_0a63a0d2974e_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
