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

/- 《伊春市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467b64a8507d0
原文节选
第三十三条（节选）　主席团决定不列入会议议程的，应当向大会报告或者向提案人说明。
条件义务
-/
def check_b49fe23c210b_33 : Clause := .duty "主席团决定不列入会议议程的" "" "向大会报告或者向提案人说明"
theorem rule_b49fe23c210b_33 (f : Key → Fact) :
    evaluate check_b49fe23c210b_33 f = .opposed ↔ Opposed check_b49fe23c210b_33 f :=
  opposed_iff _ _
example : probes check_b49fe23c210b_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《伊春市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467b64a8507d0
原文节选
第四十三条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_b49fe23c210b_43 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_b49fe23c210b_43 (f : Key → Fact) :
    evaluate check_b49fe23c210b_43 f = .opposed ↔ Opposed check_b49fe23c210b_43 f :=
  opposed_iff _ _
example : probes check_b49fe23c210b_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《伊春市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467b64a8507d0
原文节选
第四十五条（节选）　有关专门委员会的审议意见和常务委员会组成人员的重要意见未被采纳的，应当给予反馈。
条件义务
-/
def check_b49fe23c210b_45 : Clause := .duty "有关专门委员会的审议意见和常务委员会组成人员的重要意见未被采纳的" "" "给予反馈"
theorem rule_b49fe23c210b_45 (f : Key → Fact) :
    evaluate check_b49fe23c210b_45 f = .opposed ↔ Opposed check_b49fe23c210b_45 f :=
  opposed_iff _ _
example : probes check_b49fe23c210b_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《伊春市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467b64a8507d0
原文节选
第四十七条（节选）　有关的专门委员会应当对立法的必要性、主要内容的可行性提出意见，并向常务委员会主任会议报告。
并列义务
-/
def check_b49fe23c210b_47 : Clause := .both "有关的专门委员会" "对立法的必要性、主要内容的可行性提出意见" "向常务委员会主任会议报告"
theorem rule_b49fe23c210b_47 (f : Key → Fact) :
    evaluate check_b49fe23c210b_47 f = .opposed ↔ Opposed check_b49fe23c210b_47 f :=
  opposed_iff _ _
example : probes check_b49fe23c210b_47 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《伊春市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467b64a8507d0
原文节选
第七十四条（节选）　市人民政府及其有关部门未能在期限内作出配套的具体规定的，应当向常务委员会书面说明情况。
条件义务
-/
def check_b49fe23c210b_74 : Clause := .duty "市人民政府及其有关部门未能在期限内作出配套的具体规定的" "" "向常务委员会书面说明情况"
theorem rule_b49fe23c210b_74 (f : Key → Fact) :
    evaluate check_b49fe23c210b_74 f = .opposed ↔ Opposed check_b49fe23c210b_74 f :=
  opposed_iff _ _
example : probes check_b49fe23c210b_74 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《伊春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91cba713703d
原文节选
第三十一条（节选）　擅自改变规划条件的，市、县（市）城乡规划主管部门不得核发建设用地规划许可证。
条件禁止
-/
def check_e661935c6fa3_31 : Clause := .ban "擅自改变规划条件的" "市、县（市）城乡规划主管部门" "核发建设用地规划许可证"
theorem rule_e661935c6fa3_31 (f : Key → Fact) :
    evaluate check_e661935c6fa3_31 f = .opposed ↔ Opposed check_e661935c6fa3_31 f :=
  opposed_iff _ _
example : probes check_e661935c6fa3_31 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《伊春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91cba713703d
原文节选
第三十五条（节选）　在集体土地上进行农村村民个人住房建设的，村民应当向村民委员会提出个人建房申请。
条件义务
-/
def check_e661935c6fa3_35 : Clause := .duty "在集体土地上进行农村村民个人住房建设的" "村民" "向村民委员会提出个人建房申请"
theorem rule_e661935c6fa3_35 (f : Key → Fact) :
    evaluate check_e661935c6fa3_35 f = .opposed ↔ Opposed check_e661935c6fa3_35 f :=
  opposed_iff _ _
example : probes check_e661935c6fa3_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《伊春市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143b23c3d6b85
原文节选
第九条（节选）　市、县（市）城乡规划行政主管部门应当会同城市绿化行政主管部门编制城市绿地系统规划，并纳入城市总体规划。
并列义务
-/
def check_e84057daca7b_9 : Clause := .both "市、县（市）城乡规划行政主管部门" "会同城市绿化行政主管部门编制城市绿地系统规划" "纳入城市总体规划"
theorem rule_e84057daca7b_9 (f : Key → Fact) :
    evaluate check_e84057daca7b_9 f = .opposed ↔ Opposed check_e84057daca7b_9 f :=
  opposed_iff _ _
example : probes check_e84057daca7b_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《伊春市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143b23c3d6b85
原文节选
第十条（节选）　确因公共利益需要调整的，应当按照原审批程序报批。
条件义务
-/
def check_e84057daca7b_10 : Clause := .duty "确因公共利益需要调整的" "" "按照原审批程序报批"
theorem rule_e84057daca7b_10 (f : Key → Fact) :
    evaluate check_e84057daca7b_10 f = .opposed ↔ Opposed check_e84057daca7b_10 f :=
  opposed_iff _ _
example : probes check_e84057daca7b_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《伊春市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143b23c3d6b85
原文节选
第二十六条（节选）　树木迁移后未成活的，申请人应当按照规定补植。
条件义务
-/
def check_e84057daca7b_26 : Clause := .duty "树木迁移后未成活的" "申请人" "按照规定补植"
theorem rule_e84057daca7b_26 (f : Key → Fact) :
    evaluate check_e84057daca7b_26 f = .opposed ↔ Opposed check_e84057daca7b_26 f :=
  opposed_iff _ _
example : probes check_e84057daca7b_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
