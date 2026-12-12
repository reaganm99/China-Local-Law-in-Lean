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

/- 《伊犁哈萨克自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce67e1fa1908
原文节选
第三十三条（节选）　对重要意见没有采纳的，应当予以反馈。
条件义务
-/
def check_de809fdb6188_33 : Clause := .duty "对重要意见没有采纳的" "" "予以反馈"
theorem rule_de809fdb6188_33 (f : Key → Fact) :
    evaluate check_de809fdb6188_33 f = .opposed ↔ Opposed check_de809fdb6188_33 f :=
  opposed_iff _ _
example : probes check_de809fdb6188_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《伊犁哈萨克自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914bb5fafe7eb3
原文节选
第二十三条（节选）　在会议举行前提出的，应当交由自治州人民代表大会常务委员会代表工作机构提出处理意见。
条件义务
-/
def check_e565cc57b887_23 : Clause := .duty "在会议举行前提出的" "" "交由自治州人民代表大会常务委员会代表工作机构提出处理意见"
theorem rule_e565cc57b887_23 (f : Key → Fact) :
    evaluate check_e565cc57b887_23 f = .opposed ↔ Opposed check_e565cc57b887_23 f :=
  opposed_iff _ _
example : probes check_e565cc57b887_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《伊犁哈萨克自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914bb5fafe7eb3
原文节选
第四十六条（节选）　决定接受辞职的，应当报自治州人民代表大会下次会议备案。
条件义务
-/
def check_e565cc57b887_46 : Clause := .duty "决定接受辞职的" "" "报自治州人民代表大会下次会议备案"
theorem rule_e565cc57b887_46 (f : Key → Fact) :
    evaluate check_e565cc57b887_46 f = .opposed ↔ Opposed check_e565cc57b887_46 f :=
  opposed_iff _ _
example : probes check_e565cc57b887_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《伊犁哈萨克自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914bb5fafe7eb3
原文节选
第五十二条（节选）　质询案以书面答复的，应当由受质询机关的主要负责人签署。
条件义务
-/
def check_e565cc57b887_52 : Clause := .duty "质询案以书面答复的" "" "由受质询机关的主要负责人签署"
theorem rule_e565cc57b887_52 (f : Key → Fact) :
    evaluate check_e565cc57b887_52 f = .opposed ↔ Opposed check_e565cc57b887_52 f :=
  opposed_iff _ _
example : probes check_e565cc57b887_52 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《伊犁哈萨克自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914bb5fafe7eb3
原文节选
第五十五条（节选）　提供材料的单位和个人要求调查委员会对材料来源保密的，调查委员会应当予以保密。
条件义务
-/
def check_e565cc57b887_55 : Clause := .duty "提供材料的单位和个人要求调查委员会对材料来源保密的" "调查委员会" "予以保密"
theorem rule_e565cc57b887_55 (f : Key → Fact) :
    evaluate check_e565cc57b887_55 f = .opposed ↔ Opposed check_e565cc57b887_55 f :=
  opposed_iff _ _
example : probes check_e565cc57b887_55 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
