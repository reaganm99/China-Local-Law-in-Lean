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
第十二条（节选）　起草单位未能在年度立法计划安排的时限内完成立法工作任务的，应当向主任会议书面报告。
条件义务
-/
def check_8758a9f61eb9_12 : Clause := .duty "起草单位未能在年度立法计划安排的时限内完成立法工作任务的" "" "向主任会议书面报告"
theorem rule_8758a9f61eb9_12 (f : Key → Fact) :
    evaluate check_8758a9f61eb9_12 f = .opposed ↔ Opposed check_8758a9f61eb9_12 f :=
  opposed_iff _ _
example : probes check_8758a9f61eb9_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《楚雄彝族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196578894c46a3d
原文节选
第二十七条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_8758a9f61eb9_27 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_8758a9f61eb9_27 (f : Key → Fact) :
    evaluate check_8758a9f61eb9_27 f = .opposed ↔ Opposed check_8758a9f61eb9_27 f :=
  opposed_iff _ _
example : probes check_8758a9f61eb9_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《楚雄彝族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196578894c46a3d
原文节选
第三十六条（节选）　法制委员会与有关委员会之间对地方性法规草案的重要问题意见不一致的，应当向主任会议报告。
条件义务
-/
def check_8758a9f61eb9_36 : Clause := .duty "法制委员会与有关委员会之间对地方性法规草案的重要问题意见不一致的" "" "向主任会议报告"
theorem rule_8758a9f61eb9_36 (f : Key → Fact) :
    evaluate check_8758a9f61eb9_36 f = .opposed ↔ Opposed check_8758a9f61eb9_36 f :=
  opposed_iff _ _
example : probes check_8758a9f61eb9_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
