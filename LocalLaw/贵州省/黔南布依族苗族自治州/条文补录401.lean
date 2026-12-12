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

/- 《黔南布依族苗族自治州立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db496c70334b5
原文节选
第七条（节选）　自治条例和单行条例对法律、行政法规和省人民代表大会及其常务委员会制定的地方性法规作变通规定的，应当说明变通的情况。
条件义务
-/
def check_e6983cc7edef_7 : Clause := .duty "自治条例和单行条例对法律、行政法规和省人民代表大会及其常务委员会制定的地方性法规作变通规定的" "" "说明变通的情况"
theorem rule_e6983cc7edef_7 (f : Key → Fact) :
    evaluate check_e6983cc7edef_7 f = .opposed ↔ Opposed check_e6983cc7edef_7 f :=
  opposed_iff _ _
example : probes check_e6983cc7edef_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黔南布依族苗族自治州立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db496c70334b5
原文节选
第十七条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_e6983cc7edef_17 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_e6983cc7edef_17 (f : Key → Fact) :
    evaluate check_e6983cc7edef_17 f = .opposed ↔ Opposed check_e6983cc7edef_17 f :=
  opposed_iff _ _
example : probes check_e6983cc7edef_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黔南布依族苗族自治州立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db496c70334b5
原文节选
第二十七条（节选）　专门委员会之间对地方性法规草案的重要问题意见不一致的，应当提请常务委员会主任会议决定。
条件义务
-/
def check_e6983cc7edef_27 : Clause := .duty "专门委员会之间对地方性法规草案的重要问题意见不一致的" "" "提请常务委员会主任会议决定"
theorem rule_e6983cc7edef_27 (f : Key → Fact) :
    evaluate check_e6983cc7edef_27 f = .opposed ↔ Opposed check_e6983cc7edef_27 f :=
  opposed_iff _ _
example : probes check_e6983cc7edef_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
