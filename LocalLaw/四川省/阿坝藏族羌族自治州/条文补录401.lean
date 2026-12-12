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

/- 《阿坝藏族羌族自治州立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016435fd957774ff
原文节选
第十三条（节选）　由自治州人民代表大会有关专门委员会或者常务委员会法制工作机构牵头起草法规草案的，自治州人民政府有关部门应当主动参与配合。
条件义务
-/
def check_73c48b1aaf1b_13 : Clause := .duty "由自治州人民代表大会有关专门委员会或者常务委员会法制工作机构牵头起草法规草案的" "自治州人民政府有关部门" "主动参与配合"
theorem rule_73c48b1aaf1b_13 (f : Key → Fact) :
    evaluate check_73c48b1aaf1b_13 f = .opposed ↔ Opposed check_73c48b1aaf1b_13 f :=
  opposed_iff _ _
example : probes check_73c48b1aaf1b_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《阿坝藏族羌族自治州立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016435fd957774ff
原文节选
第十八条（节选）　自治条例和单行条例对法律、行政法规和四川省地方性法规作变通规定或者补充规定的，应当说明变通或者补充的情况。
条件义务
-/
def check_73c48b1aaf1b_18 : Clause := .duty "自治条例和单行条例对法律、行政法规和四川省地方性法规作变通规定或者补充规定的" "" "说明变通或者补充的情况"
theorem rule_73c48b1aaf1b_18 (f : Key → Fact) :
    evaluate check_73c48b1aaf1b_18 f = .opposed ↔ Opposed check_73c48b1aaf1b_18 f :=
  opposed_iff _ _
example : probes check_73c48b1aaf1b_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《阿坝藏族羌族自治州立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016435fd957774ff
原文节选
第十九条（节选）　不列入会议议程的，应当向提案人说明。
条件义务
-/
def check_73c48b1aaf1b_19 : Clause := .duty "不列入会议议程的" "" "向提案人说明"
theorem rule_73c48b1aaf1b_19 (f : Key → Fact) :
    evaluate check_73c48b1aaf1b_19 f = .opposed ↔ Opposed check_73c48b1aaf1b_19 f :=
  opposed_iff _ _
example : probes check_73c48b1aaf1b_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《阿坝藏族羌族自治州立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016435fd957774ff
原文节选
第二十八条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_73c48b1aaf1b_28 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_73c48b1aaf1b_28 (f : Key → Fact) :
    evaluate check_73c48b1aaf1b_28 f = .opposed ↔ Opposed check_73c48b1aaf1b_28 f :=
  opposed_iff _ _
example : probes check_73c48b1aaf1b_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《阿坝藏族羌族自治州立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016435fd957774ff
原文节选
第三十六条（节选）　对有关专门委员会的重要审议意见没有采纳的，应当向有关专门委员会反馈。
条件义务
-/
def check_73c48b1aaf1b_36 : Clause := .duty "对有关专门委员会的重要审议意见没有采纳的" "" "向有关专门委员会反馈"
theorem rule_73c48b1aaf1b_36 (f : Key → Fact) :
    evaluate check_73c48b1aaf1b_36 f = .opposed ↔ Opposed check_73c48b1aaf1b_36 f :=
  opposed_iff _ _
example : probes check_73c48b1aaf1b_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《阿坝藏族羌族自治州立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016435fd957774ff
原文节选
第五十条（节选）　地方性法规、单行条例明确要求自治州人民政府制定配套规章的，自治州人民政府应当自地方性法规、单行条例施行之日起一年内制定规章。
条件义务
-/
def check_73c48b1aaf1b_50 : Clause := .duty "地方性法规、单行条例明确要求自治州人民政府制定配套规章的" "自治州人民政府" "自地方性法规、单行条例施行之日起一年内制定规章"
theorem rule_73c48b1aaf1b_50 (f : Key → Fact) :
    evaluate check_73c48b1aaf1b_50 f = .opposed ↔ Opposed check_73c48b1aaf1b_50 f :=
  opposed_iff _ _
example : probes check_73c48b1aaf1b_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
