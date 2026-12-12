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

/- 《海南藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b849ce1fe9
原文节选
第三十九条（节选）　常务委员会会议审议地方性法规案时，应当邀请有关的州人民代表大会代表列席会议。
阶段义务
-/
def check_ce90999cf0a1_39 : Clause := .duty "常务委员会会议审议地方性法规案时" "" "邀请有关的州人民代表大会代表列席会议"
theorem rule_ce90999cf0a1_39 (f : Key → Fact) :
    evaluate check_ce90999cf0a1_39 f = .opposed ↔ Opposed check_ce90999cf0a1_39 f :=
  opposed_iff _ _
example : probes check_ce90999cf0a1_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b849ce1fe9
原文节选
第四十条（节选）　专门委员会之间对地方性法规案中的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_ce90999cf0a1_40 : Clause := .duty "专门委员会之间对地方性法规案中的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_ce90999cf0a1_40 (f : Key → Fact) :
    evaluate check_ce90999cf0a1_40 f = .opposed ↔ Opposed check_ce90999cf0a1_40 f :=
  opposed_iff _ _
example : probes check_ce90999cf0a1_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南藏族自治州水库库区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0476db642357f
原文节选
第二十三条（节选）　自治州、县人民政府及其有关部门在库区发生地震、地质灾害等自然灾害以及安全事故后，应当及时启动应急预案。
阶段义务
-/
def check_cc3f7da3c0f6_23 : Clause := .duty "自治州、县人民政府及其有关部门在库区发生地震、地质灾害等自然灾害以及安全事故后" "" "及时启动应急预案"
theorem rule_cc3f7da3c0f6_23 (f : Key → Fact) :
    evaluate check_cc3f7da3c0f6_23 f = .opposed ↔ Opposed check_cc3f7da3c0f6_23 f :=
  opposed_iff _ _
example : probes check_cc3f7da3c0f6_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
