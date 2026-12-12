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

/- 《昭通市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f1313e96c7fa0
原文节选
第二十条（节选）　村（居）民在新建、改建、扩建住房时，应当配套建设卫生厕所以及粪污收集处理设施。
阶段义务
-/
def check_27e85ef42534_20 : Clause := .duty "村（居）民在新建、改建、扩建住房时" "" "配套建设卫生厕所以及粪污收集处理设施"
theorem rule_27e85ef42534_20 (f : Key → Fact) :
    evaluate check_27e85ef42534_20 f = .opposed ↔ Opposed check_27e85ef42534_20 f :=
  opposed_iff _ _
example : probes check_27e85ef42534_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昭通市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561425584c18
原文节选
第十条（节选）　立法规划草案和年度立法计划草案在通过前，法制工作委员会应当报送省人民代表大会常务委员会法制工作委员会征求意见。
阶段义务
-/
def check_c0867edde735_10 : Clause := .duty "立法规划草案和年度立法计划草案在通过前" "法制工作委员会" "报送省人民代表大会常务委员会法制工作委员会征求意见"
theorem rule_c0867edde735_10 (f : Key → Fact) :
    evaluate check_c0867edde735_10 f = .opposed ↔ Opposed check_c0867edde735_10 f :=
  opposed_iff _ _
example : probes check_c0867edde735_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昭通市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561425584c18
原文节选
第三十七条（节选）　常务委员会会议第一次审议地方性法规案后，有关委员会应当研究并整理常务委员会组成人员的审议意见。
阶段义务
-/
def check_c0867edde735_37 : Clause := .duty "常务委员会会议第一次审议地方性法规案后" "有关委员会" "研究并整理常务委员会组成人员的审议意见"
theorem rule_c0867edde735_37 (f : Key → Fact) :
    evaluate check_c0867edde735_37 f = .opposed ↔ Opposed check_c0867edde735_37 f :=
  opposed_iff _ _
example : probes check_c0867edde735_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
