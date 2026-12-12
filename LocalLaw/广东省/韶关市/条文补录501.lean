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

/- 《韶关市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017692d816bc2265
原文节选
第二十三条（节选）　城镇开发边界内的农村村民住房竣工后，应当办理竣工验收手续。
阶段义务
-/
def check_3b9c2e28eaf3_23 : Clause := .duty "城镇开发边界内的农村村民住房竣工后" "" "办理竣工验收手续"
theorem rule_3b9c2e28eaf3_23 (f : Key → Fact) :
    evaluate check_3b9c2e28eaf3_23 f = .opposed ↔ Opposed check_3b9c2e28eaf3_23 f :=
  opposed_iff _ _
example : probes check_3b9c2e28eaf3_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《韶关市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193042791086d37
原文节选
第九条（节选）　立法建议项目列入市人民代表大会常务委员会立法规划和立法计划前，应当进行论证。
阶段义务
-/
def check_a8ca1805338b_9 : Clause := .duty "立法建议项目列入市人民代表大会常务委员会立法规划和立法计划前" "" "进行论证"
theorem rule_a8ca1805338b_9 (f : Key → Fact) :
    evaluate check_a8ca1805338b_9 f = .opposed ↔ Opposed check_a8ca1805338b_9 f :=
  opposed_iff _ _
example : probes check_a8ca1805338b_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《韶关市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193042791086d37
原文节选
第四十四条（节选）　专门委员会之间对地方性法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_a8ca1805338b_44 : Clause := .duty "专门委员会之间对地方性法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_a8ca1805338b_44 (f : Key → Fact) :
    evaluate check_a8ca1805338b_44 f = .opposed ↔ Opposed check_a8ca1805338b_44 f :=
  opposed_iff _ _
example : probes check_a8ca1805338b_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《韶关市烟花爆竹燃放安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801686069dd7715a8
原文节选
第五条（节选）　未经许可，任何单位和个人不得经营、运输烟花爆竹和举办大型焰火燃放活动。
批准或同意等前提
-/
def check_394524b89665_5 : Clause := .ban "未经许可" "任何单位和个人" "经营、运输烟花爆竹和举办大型焰火燃放活动"
theorem rule_394524b89665_5 (f : Key → Fact) :
    evaluate check_394524b89665_5 f = .opposed ↔ Opposed check_394524b89665_5 f :=
  opposed_iff _ _
example : probes check_394524b89665_5 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
