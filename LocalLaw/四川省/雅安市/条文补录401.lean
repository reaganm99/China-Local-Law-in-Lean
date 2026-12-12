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

/- 《雅安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194070974ed266b
原文节选
第二十七条（节选）　不列入会议议程的，应当向提案人说明。
条件义务
-/
def check_6a796ffe9ec2_27 : Clause := .duty "不列入会议议程的" "" "向提案人说明"
theorem rule_6a796ffe9ec2_27 (f : Key → Fact) :
    evaluate check_6a796ffe9ec2_27 f = .opposed ↔ Opposed check_6a796ffe9ec2_27 f :=
  opposed_iff _ _
example : probes check_6a796ffe9ec2_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《雅安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194070974ed266b
原文节选
第三十八条（节选）　不列入常务委员会会议议程的，应当向提案人说明。
条件义务
-/
def check_6a796ffe9ec2_38 : Clause := .duty "不列入常务委员会会议议程的" "" "向提案人说明"
theorem rule_6a796ffe9ec2_38 (f : Key → Fact) :
    evaluate check_6a796ffe9ec2_38 f = .opposed ↔ Opposed check_6a796ffe9ec2_38 f :=
  opposed_iff _ _
example : probes check_6a796ffe9ec2_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《雅安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194070974ed266b
原文节选
第四十六条（节选）　对有关的专门委员会和常务委员会工作机构的重要意见没有采纳的，应当予以反馈。
条件义务
-/
def check_6a796ffe9ec2_46 : Clause := .duty "对有关的专门委员会和常务委员会工作机构的重要意见没有采纳的" "" "予以反馈"
theorem rule_6a796ffe9ec2_46 (f : Key → Fact) :
    evaluate check_6a796ffe9ec2_46 f = .opposed ↔ Opposed check_6a796ffe9ec2_46 f :=
  opposed_iff _ _
example : probes check_6a796ffe9ec2_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《雅安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194070974ed266b
原文节选
第五十九条（节选）　地方性法规被修改的，应当公布新的地方性法规文本。
条件义务
-/
def check_6a796ffe9ec2_59 : Clause := .duty "地方性法规被修改的" "" "公布新的地方性法规文本"
theorem rule_6a796ffe9ec2_59 (f : Key → Fact) :
    evaluate check_6a796ffe9ec2_59 f = .opposed ↔ Opposed check_6a796ffe9ec2_59 f :=
  opposed_iff _ _
example : probes check_6a796ffe9ec2_59 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《雅安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194070974ed266b
原文节选
第六十三条（节选）　有关机关未能在期限内作出配套规定的，应当向市人民代表大会常务委员说明情况。
条件义务
-/
def check_6a796ffe9ec2_63 : Clause := .duty "有关机关未能在期限内作出配套规定的" "" "向市人民代表大会常务委员说明情况"
theorem rule_6a796ffe9ec2_63 (f : Key → Fact) :
    evaluate check_6a796ffe9ec2_63 f = .opposed ↔ Opposed check_6a796ffe9ec2_63 f :=
  opposed_iff _ _
example : probes check_6a796ffe9ec2_63 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《雅安市青衣江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1570325674324
原文节选
第九条（节选）　市、县（区）人民政府应当将青衣江流域水环境保护投入纳入本级预算，并逐步加大投入力度。
并列义务
-/
def check_8eb83104e554_9 : Clause := .both "市、县（区）人民政府" "将青衣江流域水环境保护投入纳入本级预算" "逐步加大投入力度"
theorem rule_8eb83104e554_9 (f : Key → Fact) :
    evaluate check_8eb83104e554_9 f = .opposed ↔ Opposed check_8eb83104e554_9 f :=
  opposed_iff _ _
example : probes check_8eb83104e554_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《雅安市青衣江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1570325674324
原文节选
第二十七条（节选）　不按照要求建设施工的，不得通过竣工验收。
条件禁止
-/
def check_8eb83104e554_27 : Clause := .ban "不按照要求建设施工的" "" "通过竣工验收"
theorem rule_8eb83104e554_27 (f : Key → Fact) :
    evaluate check_8eb83104e554_27 f = .opposed ↔ Opposed check_8eb83104e554_27 f :=
  opposed_iff _ _
example : probes check_8eb83104e554_27 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《雅安市青衣江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1570325674324
原文节选
第四十七条（节选）　水电站取水审批权限在省人民政府水行政主管部门的，市水行政主管部门应当及时将核定后的水电站最小下泄生态流量情况书面报告省人民政府水行政主管部门。
条件义务
-/
def check_8eb83104e554_47 : Clause := .duty "水电站取水审批权限在省人民政府水行政主管部门的" "市水行政主管部门" "及时将核定后的水电站最小下泄生态流量情况书面报告省人民政府水行政主管部门"
theorem rule_8eb83104e554_47 (f : Key → Fact) :
    evaluate check_8eb83104e554_47 f = .opposed ↔ Opposed check_8eb83104e554_47 f :=
  opposed_iff _ _
example : probes check_8eb83104e554_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
