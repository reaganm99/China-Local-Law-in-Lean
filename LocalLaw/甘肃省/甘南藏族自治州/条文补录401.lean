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

/- 《甘肃省甘南藏族自治州地方立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c41e4aa3436a3
原文节选
第十一条（节选）　规章实施满两年需要继续实施规章所规定的行政措施的，应当提请自治州人民代表大会或者其常务委员会制定地方性法规。
条件义务
-/
def check_e170ceb835b4_11 : Clause := .duty "规章实施满两年需要继续实施规章所规定的行政措施的" "" "提请自治州人民代表大会或者其常务委员会制定地方性法规"
theorem rule_e170ceb835b4_11 (f : Key → Fact) :
    evaluate check_e170ceb835b4_11 f = .opposed ↔ Opposed check_e170ceb835b4_11 f :=
  opposed_iff _ _
example : probes check_e170ceb835b4_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省甘南藏族自治州地方立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c41e4aa3436a3
原文节选
第三十五条（节选）　主任会议决定不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_e170ceb835b4_35 : Clause := .duty "主任会议决定不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_e170ceb835b4_35 (f : Key → Fact) :
    evaluate check_e170ceb835b4_35 f = .opposed ↔ Opposed check_e170ceb835b4_35 f :=
  opposed_iff _ _
example : probes check_e170ceb835b4_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省甘南藏族自治州地方立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c41e4aa3436a3
原文节选
第四十八条（节选）　未能在期限内作出配套的具体规定的，应当向自治州人民代表大会常务委员会说明情况。
条件义务
-/
def check_e170ceb835b4_48 : Clause := .duty "未能在期限内作出配套的具体规定的" "" "向自治州人民代表大会常务委员会说明情况"
theorem rule_e170ceb835b4_48 (f : Key → Fact) :
    evaluate check_e170ceb835b4_48 f = .opposed ↔ Opposed check_e170ceb835b4_48 f :=
  opposed_iff _ _
example : probes check_e170ceb835b4_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
