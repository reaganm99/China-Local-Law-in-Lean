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

/- 《钦州市中心城区绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa0ec0017dfb08c3d204e4
原文节选
第十七条（节选）　建设单位向自然资源主管部门报审建设工程设计方案时，应当同时报送附属绿化工程设计方案。
阶段义务
-/
def check_e36e2f459f74_17 : Clause := .duty "建设单位向自然资源主管部门报审建设工程设计方案时" "" "同时报送附属绿化工程设计方案"
theorem rule_e36e2f459f74_17 (f : Key → Fact) :
    evaluate check_e36e2f459f74_17 f = .opposed ↔ Opposed check_e36e2f459f74_17 f :=
  opposed_iff _ _
example : probes check_e36e2f459f74_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《钦州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01847a78233f3683
原文节选
第十条（节选）　自然资源部门审批农贸市场（含基建工程项目配套建设的农贸市场）设计方案前，应当征求市场监督管理、商务等部门的意见。
阶段义务
-/
def check_9e8259f8f749_10 : Clause := .duty "自然资源部门审批农贸市场（含基建工程项目配套建设的农贸市场）设计方案前" "" "征求市场监督管理、商务等部门的意见"
theorem rule_9e8259f8f749_10 (f : Key → Fact) :
    evaluate check_9e8259f8f749_10 f = .opposed ↔ Opposed check_9e8259f8f749_10 f :=
  opposed_iff _ _
example : probes check_9e8259f8f749_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《钦州市坭兴陶土资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824dc52672c
原文节选
第十八条（节选）　市、县（区）人民政府国土资源主管部门在核发坭兴陶土资源采矿许可证时，应当明确开采地点、范围、期限及年度开采量。
阶段义务
-/
def check_5dae1cc927b7_18 : Clause := .duty "市、县（区）人民政府国土资源主管部门在核发坭兴陶土资源采矿许可证时" "" "明确开采地点、范围、期限及年度开采量"
theorem rule_5dae1cc927b7_18 (f : Key → Fact) :
    evaluate check_5dae1cc927b7_18 f = .opposed ↔ Opposed check_5dae1cc927b7_18 f :=
  opposed_iff _ _
example : probes check_5dae1cc927b7_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《钦州市坭兴陶土资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824dc52672c
原文节选
第二十二条（节选）　未经依法批准，不得压覆坭兴陶土资源矿床。
批准或同意等前提
-/
def check_5dae1cc927b7_22 : Clause := .ban "未经依法批准" "" "压覆坭兴陶土资源矿床"
theorem rule_5dae1cc927b7_22 (f : Key → Fact) :
    evaluate check_5dae1cc927b7_22 f = .opposed ↔ Opposed check_5dae1cc927b7_22 f :=
  opposed_iff _ _
example : probes check_5dae1cc927b7_22 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《钦州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbdb700850c5b
原文节选
第二十条（节选）　调研结束后，组织调研的专门委员会、常务委员会有关工作机构、办事机构应当及时向主任会议提交书面调研报告。
阶段义务
-/
def check_43791976b6d3_20 : Clause := .duty "调研结束后" "组织调研的专门委员会、常务委员会有关工作机构、办事机构" "及时向主任会议提交书面调研报告"
theorem rule_43791976b6d3_20 (f : Key → Fact) :
    evaluate check_43791976b6d3_20 f = .opposed ↔ Opposed check_43791976b6d3_20 f :=
  opposed_iff _ _
example : probes check_43791976b6d3_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《钦州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbdb700850c5b
原文节选
第四十四条（节选）　专门委员会审议法规案时，应当召开全体会议审议。
阶段义务
-/
def check_43791976b6d3_44 : Clause := .duty "专门委员会审议法规案时" "" "召开全体会议审议"
theorem rule_43791976b6d3_44 (f : Key → Fact) :
    evaluate check_43791976b6d3_44 f = .opposed ↔ Opposed check_43791976b6d3_44 f :=
  opposed_iff _ _
example : probes check_43791976b6d3_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《钦州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbdb700850c5b
原文节选
第四十五条（节选）　专门委员会之间对法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_43791976b6d3_45 : Clause := .duty "专门委员会之间对法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_43791976b6d3_45 (f : Key → Fact) :
    evaluate check_43791976b6d3_45 f = .opposed ↔ Opposed check_43791976b6d3_45 f :=
  opposed_iff _ _
example : probes check_43791976b6d3_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
