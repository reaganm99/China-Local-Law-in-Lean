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

/- 《泉州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7ff153f6357
原文节选
第三十二条（节选）　常务委员会会议审议法规案时，应当邀请有关的市人民代表大会代表列席会议。
阶段义务
-/
def check_b81f696610d8_32 : Clause := .duty "常务委员会会议审议法规案时" "" "邀请有关的市人民代表大会代表列席会议"
theorem rule_b81f696610d8_32 (f : Key → Fact) :
    evaluate check_b81f696610d8_32 f = .opposed ↔ Opposed check_b81f696610d8_32 f :=
  opposed_iff _ _
example : probes check_b81f696610d8_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泉州市市区内沟河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a185529f1c304a
原文节选
第十三条（节选）　修建涉内沟河建设项目时，建设单位应当依法将工程建设方案报送市内沟河行政主管部门审查同意。
阶段义务
-/
def check_e0bd56d29013_13 : Clause := .duty "修建涉内沟河建设项目时" "建设单位" "依法将工程建设方案报送市内沟河行政主管部门审查同意"
theorem rule_e0bd56d29013_13 (f : Key → Fact) :
    evaluate check_e0bd56d29013_13 f = .opposed ↔ Opposed check_e0bd56d29013_13 f :=
  opposed_iff _ _
example : probes check_e0bd56d29013_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
