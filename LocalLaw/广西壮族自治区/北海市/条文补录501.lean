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

/- 《北海市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cde4baef3110c
原文节选
第七条（节选）　农贸市场专项规划经批准后，任何单位或者个人不得擅自修改。
阶段禁止
-/
def check_1ceda34ac6d6_7 : Clause := .ban "农贸市场专项规划经批准后" "任何单位或者个人" "擅自修改"
theorem rule_1ceda34ac6d6_7 (f : Key → Fact) :
    evaluate check_1ceda34ac6d6_7 f = .opposed ↔ Opposed check_1ceda34ac6d6_7 f :=
  opposed_iff _ _
example : probes check_1ceda34ac6d6_7 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《北海市合浦汉墓群保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a788b24c1f4f
原文节选
第二十二条（节选）　工程设计方案在报城乡建设规划部门批准前，应当征得国务院文物行政部门同意。
阶段义务
-/
def check_8db319d20e08_22 : Clause := .duty "工程设计方案在报城乡建设规划部门批准前" "" "征得国务院文物行政部门同意"
theorem rule_8db319d20e08_22 (f : Key → Fact) :
    evaluate check_8db319d20e08_22 f = .opposed ↔ Opposed check_8db319d20e08_22 f :=
  opposed_iff _ _
example : probes check_8db319d20e08_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北海市合浦汉墓群保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a788b24c1f4f
原文节选
第二十四条（节选）　考古调查、勘探、发掘结束后，应当及时向市、县文物行政部门提供勘探和发掘情况、出土文物清单和保护意见。
阶段义务
-/
def check_8db319d20e08_24 : Clause := .duty "考古调查、勘探、发掘结束后" "" "及时向市、县文物行政部门提供勘探和发掘情况、出土文物清单和保护意见"
theorem rule_8db319d20e08_24 (f : Key → Fact) :
    evaluate check_8db319d20e08_24 f = .opposed ↔ Opposed check_8db319d20e08_24 f :=
  opposed_iff _ _
example : probes check_8db319d20e08_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北海市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0222c2a996722
原文节选
第十一条（节选）　责任区和责任人确定后，应当书面告知责任人。
阶段义务
-/
def check_1a2c3b94b74e_11 : Clause := .duty "责任区和责任人确定后" "" "书面告知责任人"
theorem rule_1a2c3b94b74e_11 (f : Key → Fact) :
    evaluate check_1a2c3b94b74e_11 f = .opposed ↔ Opposed check_1a2c3b94b74e_11 f :=
  opposed_iff _ _
example : probes check_1a2c3b94b74e_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北海市涠洲岛生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166533bd9fd0356
原文节选
第二十六条（节选）　未经批准，任何单位和个人不得进入斜阳岛建立机构和修筑设施。
批准或同意等前提
-/
def check_f3bf2095b7ad_26 : Clause := .ban "未经批准" "任何单位和个人" "进入斜阳岛建立机构和修筑设施"
theorem rule_f3bf2095b7ad_26 (f : Key → Fact) :
    evaluate check_f3bf2095b7ad_26 f = .opposed ↔ Opposed check_f3bf2095b7ad_26 f :=
  opposed_iff _ _
example : probes check_f3bf2095b7ad_26 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《北海市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2516bcde73ce
原文节选
第四十五条（节选）　专门委员会审议法规案时，应当召开全体会议审议。
阶段义务
-/
def check_321b9ca12ad7_45 : Clause := .duty "专门委员会审议法规案时" "" "召开全体会议审议"
theorem rule_321b9ca12ad7_45 (f : Key → Fact) :
    evaluate check_321b9ca12ad7_45 f = .opposed ↔ Opposed check_321b9ca12ad7_45 f :=
  opposed_iff _ _
example : probes check_321b9ca12ad7_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北海市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2516bcde73ce
原文节选
第四十六条（节选）　专门委员会之间对法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_321b9ca12ad7_46 : Clause := .duty "专门委员会之间对法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_321b9ca12ad7_46 (f : Key → Fact) :
    evaluate check_321b9ca12ad7_46 f = .opposed ↔ Opposed check_321b9ca12ad7_46 f :=
  opposed_iff _ _
example : probes check_321b9ca12ad7_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
