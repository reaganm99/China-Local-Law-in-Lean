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

/- 《阜新市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540197113b7e780900
原文节选
第十八条（节选）　拟订年度立法计划时，应当确定一定数量的立法论证项目。
阶段义务
-/
def check_d7aad9c26b2b_18 : Clause := .duty "拟订年度立法计划时" "" "确定一定数量的立法论证项目"
theorem rule_d7aad9c26b2b_18 (f : Key → Fact) :
    evaluate check_d7aad9c26b2b_18 f = .opposed ↔ Opposed check_d7aad9c26b2b_18 f :=
  opposed_iff _ _
example : probes check_d7aad9c26b2b_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《阜新市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540197113b7e780900
原文节选
第十九条（节选）　年度立法计划通过后，应当报送省人民代表大会常务委员会法制工作机构。
阶段义务
-/
def check_d7aad9c26b2b_19 : Clause := .duty "年度立法计划通过后" "" "报送省人民代表大会常务委员会法制工作机构"
theorem rule_d7aad9c26b2b_19 (f : Key → Fact) :
    evaluate check_d7aad9c26b2b_19 f = .opposed ↔ Opposed check_d7aad9c26b2b_19 f :=
  opposed_iff _ _
example : probes check_d7aad9c26b2b_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《阜新市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540197113b7e780900
原文节选
第四十四条（节选）　常务委员会会议审议地方性法规案时，应当邀请有关的市人民代表大会代表列席会议。
阶段义务
-/
def check_d7aad9c26b2b_44 : Clause := .duty "常务委员会会议审议地方性法规案时" "" "邀请有关的市人民代表大会代表列席会议"
theorem rule_d7aad9c26b2b_44 (f : Key → Fact) :
    evaluate check_d7aad9c26b2b_44 f = .opposed ↔ Opposed check_d7aad9c26b2b_44 f :=
  opposed_iff _ _
example : probes check_d7aad9c26b2b_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《阜新市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540197113b7e780900
原文节选
第五十条（节选）　专门委员会之间对地方性法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_d7aad9c26b2b_50 : Clause := .duty "专门委员会之间对地方性法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_d7aad9c26b2b_50 (f : Key → Fact) :
    evaluate check_d7aad9c26b2b_50 f = .opposed ↔ Opposed check_d7aad9c26b2b_50 f :=
  opposed_iff _ _
example : probes check_d7aad9c26b2b_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《阜新市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b4ab87395ef1
原文节选
第二十三条（节选）　对企业法定代表人、主要管理人员采取限制人身自由的强制措施时，应当严格依照法定权限、条件和程序进行。
阶段义务
-/
def check_be9b4bb2d1ff_23 : Clause := .duty "对企业法定代表人、主要管理人员采取限制人身自由的强制措施时" "" "严格依照法定权限、条件和程序进行"
theorem rule_be9b4bb2d1ff_23 (f : Key → Fact) :
    evaluate check_be9b4bb2d1ff_23 f = .opposed ↔ Opposed check_be9b4bb2d1ff_23 f :=
  opposed_iff _ _
example : probes check_be9b4bb2d1ff_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《阜新市气象灾害防御与气候资源利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193524121326241
原文节选
第八条（节选）　未经上级气象主管机构批准，不得中止气象探测。
批准或同意等前提
-/
def check_8191661c3847_8 : Clause := .ban "未经上级气象主管机构批准" "" "中止气象探测"
theorem rule_8191661c3847_8 (f : Key → Fact) :
    evaluate check_8191661c3847_8 f = .opposed ↔ Opposed check_8191661c3847_8 f :=
  opposed_iff _ _
example : probes check_8191661c3847_8 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《阜新市细河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926636464f580e
原文节选
第二十七条（节选）　在新建、改建或者扩建项目时，应当建设雨污分流排水系统。
阶段义务
-/
def check_99b2301e1739_27 : Clause := .duty "在新建、改建或者扩建项目时" "" "建设雨污分流排水系统"
theorem rule_99b2301e1739_27 (f : Key → Fact) :
    evaluate check_99b2301e1739_27 f = .opposed ↔ Opposed check_99b2301e1739_27 f :=
  opposed_iff _ _
example : probes check_99b2301e1739_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《阜新市草原保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172984c1457141f
原文节选
第六条（节选）　经批准的草原保护、建设、利用规划确需调整或者修改时，应当经原批准机关批准。
阶段义务
-/
def check_bdeef2c0502c_6 : Clause := .duty "经批准的草原保护、建设、利用规划确需调整或者修改时" "" "经原批准机关批准"
theorem rule_bdeef2c0502c_6 (f : Key → Fact) :
    evaluate check_bdeef2c0502c_6 f = .opposed ↔ Opposed check_bdeef2c0502c_6 f :=
  opposed_iff _ _
example : probes check_bdeef2c0502c_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《阜新市防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172984819d913c0
原文节选
第二十七条（节选）　乡镇人民政府或者有关行政主管部门和单位接到报告后，应当及时处理。
阶段义务
-/
def check_b8d03d69c54a_27 : Clause := .duty "乡镇人民政府或者有关行政主管部门和单位接到报告后" "" "及时处理"
theorem rule_b8d03d69c54a_27 (f : Key → Fact) :
    evaluate check_b8d03d69c54a_27 f = .opposed ↔ Opposed check_b8d03d69c54a_27 f :=
  opposed_iff _ _
example : probes check_b8d03d69c54a_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
