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

/- 《河池市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01dfc5d2f14
原文节选
第二十五条（节选）　违法建设处置部门或者乡（镇）人民政府作出强制拆除违法建设决定前，应当事先书面催告建设单位或者个人履行限期拆除义务。
阶段义务
-/
def check_1160d2022599_25 : Clause := .duty "违法建设处置部门或者乡（镇）人民政府作出强制拆除违法建设决定前" "" "事先书面催告建设单位或者个人履行限期拆除义务"
theorem rule_1160d2022599_25 (f : Key → Fact) :
    evaluate check_1160d2022599_25 f = .opposed ↔ Opposed check_1160d2022599_25 f :=
  opposed_iff _ _
example : probes check_1160d2022599_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
