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

/- 《朝阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c4331f308bd
原文节选
第三十七条（节选）　常务委员会会议审议法规案时，应当邀请有关的市人民代表大会代表列席会议。
阶段义务
-/
def check_a4c7a87c16d3_37 : Clause := .duty "常务委员会会议审议法规案时" "" "邀请有关的市人民代表大会代表列席会议"
theorem rule_a4c7a87c16d3_37 (f : Key → Fact) :
    evaluate check_a4c7a87c16d3_37 f = .opposed ↔ Opposed check_a4c7a87c16d3_37 f :=
  opposed_iff _ _
example : probes check_a4c7a87c16d3_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《朝阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c4331f308bd
原文节选
第四十五条（节选）　专门委员会之间对法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_a4c7a87c16d3_45 : Clause := .duty "专门委员会之间对法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_a4c7a87c16d3_45 (f : Key → Fact) :
    evaluate check_a4c7a87c16d3_45 f = .opposed ↔ Opposed check_a4c7a87c16d3_45 f :=
  opposed_iff _ _
example : probes check_a4c7a87c16d3_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《朝阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b45203c35d48
原文节选
第八条（节选）　有关部门接到举报、投诉后，应当及时核实、处理。
阶段义务
-/
def check_5a7a2972cd09_8 : Clause := .duty "有关部门接到举报、投诉后" "" "及时核实、处理"
theorem rule_5a7a2972cd09_8 (f : Key → Fact) :
    evaluate check_5a7a2972cd09_8 f = .opposed ↔ Opposed check_5a7a2972cd09_8 f :=
  opposed_iff _ _
example : probes check_5a7a2972cd09_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《朝阳市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943f7ab1384c68
原文节选
第十五条（节选）　未经市人民政府批准，供热单位不得推迟供热或者提前停止供热。
批准或同意等前提
-/
def check_61d3247671f5_15 : Clause := .ban "未经市人民政府批准" "供热单位" "推迟供热或者提前停止供热"
theorem rule_61d3247671f5_15 (f : Key → Fact) :
    evaluate check_61d3247671f5_15 f = .opposed ↔ Opposed check_61d3247671f5_15 f :=
  opposed_iff _ _
example : probes check_61d3247671f5_15 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《朝阳市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943f7ab1384c68
原文节选
第十八条（节选）　在作出定价决定后，应当通过政府网站、新闻媒体向社会公布定价决定和对听证会参加人主要意见采纳情况及理由。
阶段义务
-/
def check_61d3247671f5_18 : Clause := .duty "在作出定价决定后" "" "通过政府网站、新闻媒体向社会公布定价决定和对听证会参加人主要意见采纳情况及理由"
theorem rule_61d3247671f5_18 (f : Key → Fact) :
    evaluate check_61d3247671f5_18 f = .opposed ↔ Opposed check_61d3247671f5_18 f :=
  opposed_iff _ _
example : probes check_61d3247671f5_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《朝阳市矿山生态修复条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c61ee223629ca
原文节选
第十一条（节选）　市人民政府有关部门在编制矿山生态修复专项规划时，应当将矿山生态修复区域划分为重点修复区和一般修复区。
阶段义务
-/
def check_727bdd820ceb_11 : Clause := .duty "市人民政府有关部门在编制矿山生态修复专项规划时" "" "将矿山生态修复区域划分为重点修复区和一般修复区"
theorem rule_727bdd820ceb_11 (f : Key → Fact) :
    evaluate check_727bdd820ceb_11 f = .opposed ↔ Opposed check_727bdd820ceb_11 f :=
  opposed_iff _ _
example : probes check_727bdd820ceb_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《朝阳市矿山生态修复条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c61ee223629ca
原文节选
第二十条（节选）　矿山生态修复项目验收后，采矿权人、违法行为人、历史遗留矿山生态修复项目承担单位应当承担为期三年的后期管护责任。
阶段义务
-/
def check_727bdd820ceb_20 : Clause := .duty "矿山生态修复项目验收后" "采矿权人、违法行为人、历史遗留矿山生态修复项目承担单位" "承担为期三年的后期管护责任"
theorem rule_727bdd820ceb_20 (f : Key → Fact) :
    evaluate check_727bdd820ceb_20 f = .opposed ↔ Opposed check_727bdd820ceb_20 f :=
  opposed_iff _ _
example : probes check_727bdd820ceb_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
