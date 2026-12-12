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

/- 《楚雄彝族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196578894c46a3d
原文节选
第十一条（节选）　立法规划草案和年度立法计划草案在提交主任会议审议通过前，应当报送省人民代表大会及其常务委员会有关委员会征求意见。
阶段义务
-/
def check_8758a9f61eb9_11 : Clause := .duty "立法规划草案和年度立法计划草案在提交主任会议审议通过前" "" "报送省人民代表大会及其常务委员会有关委员会征求意见"
theorem rule_8758a9f61eb9_11 (f : Key → Fact) :
    evaluate check_8758a9f61eb9_11 f = .opposed ↔ Opposed check_8758a9f61eb9_11 f :=
  opposed_iff _ _
example : probes check_8758a9f61eb9_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《楚雄彝族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196578894c46a3d
原文节选
第三十五条（节选）　常务委员会会议第一次审议地方性法规案后，有关委员会应当研究并整理常务委员会组成人员的审议意见。
阶段义务
-/
def check_8758a9f61eb9_35 : Clause := .duty "常务委员会会议第一次审议地方性法规案后" "有关委员会" "研究并整理常务委员会组成人员的审议意见"
theorem rule_8758a9f61eb9_35 (f : Key → Fact) :
    evaluate check_8758a9f61eb9_35 f = .opposed ↔ Opposed check_8758a9f61eb9_35 f :=
  opposed_iff _ _
example : probes check_8758a9f61eb9_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《楚雄彝族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196578894c46a3d
原文节选
第五十六条（节选）　研究答复时，应当征求自治州人民政府和有关部门的意见。
阶段义务
-/
def check_8758a9f61eb9_56 : Clause := .duty "研究答复时" "" "征求自治州人民政府和有关部门的意见"
theorem rule_8758a9f61eb9_56 (f : Key → Fact) :
    evaluate check_8758a9f61eb9_56 f = .opposed ↔ Opposed check_8758a9f61eb9_56 f :=
  opposed_iff _ _
example : probes check_8758a9f61eb9_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
