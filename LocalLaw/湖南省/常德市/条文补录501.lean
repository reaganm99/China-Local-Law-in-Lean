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

/- 《常德市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a962b063a5208
原文节选
第二十四条（节选）　专门委员会审议地方性法规案时，应当召开全体会议审议。
阶段义务
-/
def check_5754e60f6ea6_24 : Clause := .duty "专门委员会审议地方性法规案时" "" "召开全体会议审议"
theorem rule_5754e60f6ea6_24 (f : Key → Fact) :
    evaluate check_5754e60f6ea6_24 f = .opposed ↔ Opposed check_5754e60f6ea6_24 f :=
  opposed_iff _ _
example : probes check_5754e60f6ea6_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《常德市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a962b063a5208
原文节选
第二十五条（节选）　专门委员会之间对地方性法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_5754e60f6ea6_25 : Clause := .duty "专门委员会之间对地方性法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_5754e60f6ea6_25 (f : Key → Fact) :
    evaluate check_5754e60f6ea6_25 f = .opposed ↔ Opposed check_5754e60f6ea6_25 f :=
  opposed_iff _ _
example : probes check_5754e60f6ea6_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
