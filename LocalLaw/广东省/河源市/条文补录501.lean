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

/- 《河源市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199083cbef04f34
原文节选
第十四条（节选）　立法建议项目列入市人民代表大会常务委员会年度立法计划前，应当进行论证。
阶段义务
-/
def check_e7f25b64f67b_14 : Clause := .duty "立法建议项目列入市人民代表大会常务委员会年度立法计划前" "" "进行论证"
theorem rule_e7f25b64f67b_14 (f : Key → Fact) :
    evaluate check_e7f25b64f67b_14 f = .opposed ↔ Opposed check_e7f25b64f67b_14 f :=
  opposed_iff _ _
example : probes check_e7f25b64f67b_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河源市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199083cbef04f34
原文节选
第四十一条（节选）　常务委员会会议审议地方性法规案时，应当邀请有关的市人民代表大会代表列席会议。
阶段义务
-/
def check_e7f25b64f67b_41 : Clause := .duty "常务委员会会议审议地方性法规案时" "" "邀请有关的市人民代表大会代表列席会议"
theorem rule_e7f25b64f67b_41 (f : Key → Fact) :
    evaluate check_e7f25b64f67b_41 f = .opposed ↔ Opposed check_e7f25b64f67b_41 f :=
  opposed_iff _ _
example : probes check_e7f25b64f67b_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河源市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199083cbef04f34
原文节选
第五十二条（节选）　专门委员会审议地方性法规案时，应当召开全体会议。
阶段义务
-/
def check_e7f25b64f67b_52 : Clause := .duty "专门委员会审议地方性法规案时" "" "召开全体会议"
theorem rule_e7f25b64f67b_52 (f : Key → Fact) :
    evaluate check_e7f25b64f67b_52 f = .opposed ↔ Opposed check_e7f25b64f67b_52 f :=
  opposed_iff _ _
example : probes check_e7f25b64f67b_52 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
