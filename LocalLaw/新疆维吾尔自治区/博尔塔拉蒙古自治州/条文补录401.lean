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

/- 《博尔塔拉蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce7c2f191952
原文节选
第十七条（节选）　法规案设定行政许可、行政处罚、行政强制以及涉及社会公众切身利益等内容的，应当具体说明依法举行听证会、论证会或者其他公开方式征求意见和意见采纳情况。
条件义务
-/
def check_1d541eeecafa_17 : Clause := .duty "法规案设定行政许可、行政处罚、行政强制以及涉及社会公众切身利益等内容的" "" "具体说明依法举行听证会、论证会或者其他公开方式征求意见和意见采纳情况"
theorem rule_1d541eeecafa_17 (f : Key → Fact) :
    evaluate check_1d541eeecafa_17 f = .opposed ↔ Opposed check_1d541eeecafa_17 f :=
  opposed_iff _ _
example : probes check_1d541eeecafa_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《博尔塔拉蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce7c2f191952
原文节选
第三十五条（节选）　对重要意见没有采纳的，应当予以反馈。
条件义务
-/
def check_1d541eeecafa_35 : Clause := .duty "对重要意见没有采纳的" "" "予以反馈"
theorem rule_1d541eeecafa_35 (f : Key → Fact) :
    evaluate check_1d541eeecafa_35 f = .opposed ↔ Opposed check_1d541eeecafa_35 f :=
  opposed_iff _ _
example : probes check_1d541eeecafa_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《博尔塔拉蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce7c2f191952
原文节选
第五十条（节选）　未能在期限内作出配套具体规定的，应当向自治州人民代表大会常务委员会说明情况。
条件义务
-/
def check_1d541eeecafa_50 : Clause := .duty "未能在期限内作出配套具体规定的" "" "向自治州人民代表大会常务委员会说明情况"
theorem rule_1d541eeecafa_50 (f : Key → Fact) :
    evaluate check_1d541eeecafa_50 f = .opposed ↔ Opposed check_1d541eeecafa_50 f :=
  opposed_iff _ _
example : probes check_1d541eeecafa_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《博尔塔拉蒙古自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd405e5060806
原文节选
第三十五条（节选）　接到投诉、举报的部门应当及时核实处理，并将处理结果及时反馈投诉人、举报人。
并列义务
-/
def check_2c428dda46f2_35 : Clause := .both "接到投诉、举报的部门" "及时核实处理" "将处理结果及时反馈投诉人、举报人"
theorem rule_2c428dda46f2_35 (f : Key → Fact) :
    evaluate check_2c428dda46f2_35 f = .opposed ↔ Opposed check_2c428dda46f2_35 f :=
  opposed_iff _ _
example : probes check_2c428dda46f2_35 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
