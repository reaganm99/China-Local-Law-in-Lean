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

/- 《克孜勒苏柯尔克孜自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24f6ec07758
原文节选
第四十三条（节选）　修改地方性法规、自治条例和单行条例的，应当提交修改前后的对照文本。
条件义务
-/
def check_f8464127ec6a_43 : Clause := .duty "修改地方性法规、自治条例和单行条例的" "" "提交修改前后的对照文本"
theorem rule_f8464127ec6a_43 (f : Key → Fact) :
    evaluate check_f8464127ec6a_43 f = .opposed ↔ Opposed check_f8464127ec6a_43 f :=
  opposed_iff _ _
example : probes check_f8464127ec6a_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《克孜勒苏柯尔克孜自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24f6ec07758
原文节选
第六十二条（节选）　制定或者修改的地方性法规、自治条例和单行条例实施满两年的，实施法规的主管机关应当向常务委员会书面报告法规的实施情况。
条件义务
-/
def check_f8464127ec6a_62 : Clause := .duty "制定或者修改的地方性法规、自治条例和单行条例实施满两年的" "实施法规的主管机关" "向常务委员会书面报告法规的实施情况"
theorem rule_f8464127ec6a_62 (f : Key → Fact) :
    evaluate check_f8464127ec6a_62 f = .opposed ↔ Opposed check_f8464127ec6a_62 f :=
  opposed_iff _ _
example : probes check_f8464127ec6a_62 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《克孜勒苏柯尔克孜自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181968021090196d256f30e25c5
原文节选
第二十四条（节选）　会议期间提出的，应当在会议规定的议案截止时间之前提出。
条件义务
-/
def check_073362df1073_24 : Clause := .duty "会议期间提出的" "" "在会议规定的议案截止时间之前提出"
theorem rule_073362df1073_24 (f : Key → Fact) :
    evaluate check_073362df1073_24 f = .opposed ↔ Opposed check_073362df1073_24 f :=
  opposed_iff _ _
example : probes check_073362df1073_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《克孜勒苏柯尔克孜自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181968021090196d256f30e25c5
原文节选
第四十四条（节选）　自治州人民代表大会常务委员会接受辞职的，应当报自治州人民代表大会下次会议备案。
条件义务
-/
def check_073362df1073_44 : Clause := .duty "自治州人民代表大会常务委员会接受辞职的" "" "报自治州人民代表大会下次会议备案"
theorem rule_073362df1073_44 (f : Key → Fact) :
    evaluate check_073362df1073_44 f = .opposed ↔ Opposed check_073362df1073_44 f :=
  opposed_iff _ _
example : probes check_073362df1073_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《克孜勒苏柯尔克孜自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181968021090196d256f30e25c5
原文节选
第四十九条（节选）　在专门委员会会议上答复的，有关专门委员会应当将答复质询案的情况向主席团报告。
条件义务
-/
def check_073362df1073_49 : Clause := .duty "在专门委员会会议上答复的" "有关专门委员会" "将答复质询案的情况向主席团报告"
theorem rule_073362df1073_49 (f : Key → Fact) :
    evaluate check_073362df1073_49 f = .opposed ↔ Opposed check_073362df1073_49 f :=
  opposed_iff _ _
example : probes check_073362df1073_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《克孜勒苏柯尔克孜自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181968021090196d256f30e25c5
原文节选
第五十二条（节选）　提供材料的单位和个人要求调查委员会对材料来源保密的，调查委员会应当予以保密。
条件义务
-/
def check_073362df1073_52 : Clause := .duty "提供材料的单位和个人要求调查委员会对材料来源保密的" "调查委员会" "予以保密"
theorem rule_073362df1073_52 (f : Key → Fact) :
    evaluate check_073362df1073_52 f = .opposed ↔ Opposed check_073362df1073_52 f :=
  opposed_iff _ _
example : probes check_073362df1073_52 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
