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

/- 《果洛藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2d4945bc42c6
原文节选
第二十一条（节选）　自治条例和单行条例对法律、行政法规和本省地方性法规作变通规定的，应当说明变通的情况。
条件义务
-/
def check_07667c5b673a_21 : Clause := .duty "自治条例和单行条例对法律、行政法规和本省地方性法规作变通规定的" "" "说明变通的情况"
theorem rule_07667c5b673a_21 (f : Key → Fact) :
    evaluate check_07667c5b673a_21 f = .opposed ↔ Opposed check_07667c5b673a_21 f :=
  opposed_iff _ _
example : probes check_07667c5b673a_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《果洛藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2d4945bc42c6
原文节选
第三十四条（节选）　主任会议决定不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_07667c5b673a_34 : Clause := .duty "主任会议决定不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_07667c5b673a_34 (f : Key → Fact) :
    evaluate check_07667c5b673a_34 f = .opposed ↔ Opposed check_07667c5b673a_34 f :=
  opposed_iff _ _
example : probes check_07667c5b673a_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《果洛藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2d4945bc42c6
原文节选
第四十二条（节选）　专门委员会之间对地方性法规草案的重要问题意见不一致的，应当向主任会议报告。
条件义务
-/
def check_07667c5b673a_42 : Clause := .duty "专门委员会之间对地方性法规草案的重要问题意见不一致的" "" "向主任会议报告"
theorem rule_07667c5b673a_42 (f : Key → Fact) :
    evaluate check_07667c5b673a_42 f = .opposed ↔ Opposed check_07667c5b673a_42 f :=
  opposed_iff _ _
example : probes check_07667c5b673a_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《果洛藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2d4945bc42c6
原文节选
第六十条（节选）　有关国家机关未能在期限内作出配套的具体规定的，应当向常务委员会说明情况。
条件义务
-/
def check_07667c5b673a_60 : Clause := .duty "有关国家机关未能在期限内作出配套的具体规定的" "" "向常务委员会说明情况"
theorem rule_07667c5b673a_60 (f : Key → Fact) :
    evaluate check_07667c5b673a_60 f = .opposed ↔ Opposed check_07667c5b673a_60 f :=
  opposed_iff _ _
example : probes check_07667c5b673a_60 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
