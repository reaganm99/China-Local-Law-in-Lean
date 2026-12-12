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

/- 《南宁市中小学校幼儿园用地保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bc1827de82eab
原文节选
第六条（节选）　确需更改的，应当按原审批程序报批。
条件义务
-/
def check_b0480dd66ff8_6 : Clause := .duty "确需更改的" "" "按原审批程序报批"
theorem rule_b0480dd66ff8_6 (f : Key → Fact) :
    evaluate check_b0480dd66ff8_6 f = .opposed ↔ Opposed check_b0480dd66ff8_6 f :=
  opposed_iff _ _
example : probes check_b0480dd66ff8_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市五象岭保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017baf022ca14fc0
原文节选
第八条（节选）　确需修改的，应当按照原审批程序办理。
条件义务
-/
def check_ae646ead47a4_8 : Clause := .duty "确需修改的" "" "按照原审批程序办理"
theorem rule_ae646ead47a4_8 (f : Key → Fact) :
    evaluate check_ae646ead47a4_8 f = .opposed ↔ Opposed check_ae646ead47a4_8 f :=
  opposed_iff _ _
example : probes check_ae646ead47a4_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市五象岭保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017baf022ca14fc0
原文节选
第十五条（节选）　确因生态保护和旅游基础设施配套需要进行建设的，应当符合详细规划并报市人民政府批准。
条件义务
-/
def check_ae646ead47a4_15 : Clause := .duty "确因生态保护和旅游基础设施配套需要进行建设的" "" "符合详细规划并报市人民政府批准"
theorem rule_ae646ead47a4_15 (f : Key → Fact) :
    evaluate check_ae646ead47a4_15 f = .opposed ↔ Opposed check_ae646ead47a4_15 f :=
  opposed_iff _ _
example : probes check_ae646ead47a4_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8aaffb017a8e632c1e03f9
原文节选
第二十二条（节选）　确需改变的，应当报原审批机关批准。
条件义务
-/
def check_22daafd5699d_22 : Clause := .duty "确需改变的" "" "报原审批机关批准"
theorem rule_22daafd5699d_22 (f : Key → Fact) :
    evaluate check_22daafd5699d_22 f = .opposed ↔ Opposed check_22daafd5699d_22 f :=
  opposed_iff _ _
example : probes check_22daafd5699d_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a886a6044a6
原文节选
第十一条（节选）　市、县（市、区）人民政府应当组织评估本级政府编制的全域旅游发展规划的执行情况，并向社会公布评估结果。
并列义务
-/
def check_3a54d505a63c_11 : Clause := .both "市、县（市、区）人民政府" "组织评估本级政府编制的全域旅游发展规划的执行情况" "向社会公布评估结果"
theorem rule_3a54d505a63c_11 (f : Key → Fact) :
    evaluate check_3a54d505a63c_11 f = .opposed ↔ Opposed check_3a54d505a63c_11 f :=
  opposed_iff _ _
example : probes check_3a54d505a63c_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee7c3310dcf
原文节选
第十三条（节选）　已建成公园的绿地面积比例不符合要求的，不得新建、扩建各类建（构）筑物。
条件禁止
-/
def check_53f630ee850d_13 : Clause := .ban "已建成公园的绿地面积比例不符合要求的" "" "新建、扩建各类建（构）筑物"
theorem rule_53f630ee850d_13 (f : Key → Fact) :
    evaluate check_53f630ee850d_13 f = .opposed ↔ Opposed check_53f630ee850d_13 f :=
  opposed_iff _ _
example : probes check_53f630ee850d_13 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee7c3310dcf
原文节选
第十七条（节选）　涉及调整城市总体规划或者控制性详细规划的，自然资源主管部门应当按照法定的条件和程序报批。
条件义务
-/
def check_53f630ee850d_17 : Clause := .duty "涉及调整城市总体规划或者控制性详细规划的" "自然资源主管部门" "按照法定的条件和程序报批"
theorem rule_53f630ee850d_17 (f : Key → Fact) :
    evaluate check_53f630ee850d_17 f = .opposed ↔ Opposed check_53f630ee850d_17 f :=
  opposed_iff _ _
example : probes check_53f630ee850d_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee7c3310dcf
原文节选
第十九条（节选）　因城市建设或者其他特殊需要临时占用公园用地的，建设单位应当按照相关规定办理临时占用绿地许可。
条件义务
-/
def check_53f630ee850d_19 : Clause := .duty "因城市建设或者其他特殊需要临时占用公园用地的" "建设单位" "按照相关规定办理临时占用绿地许可"
theorem rule_53f630ee850d_19 (f : Key → Fact) :
    evaluate check_53f630ee850d_19 f = .opposed ↔ Opposed check_53f630ee850d_19 f :=
  opposed_iff _ _
example : probes check_53f630ee850d_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee7c3310dcf
原文节选
第二十二条（节选）　政府管理的公园的配套商业设施、场地对外出租的，应当按照国有资产使用和管理的有关规定公开招标。
条件义务
-/
def check_53f630ee850d_22 : Clause := .duty "政府管理的公园的配套商业设施、场地对外出租的" "" "按照国有资产使用和管理的有关规定公开招标"
theorem rule_53f630ee850d_22 (f : Key → Fact) :
    evaluate check_53f630ee850d_22 f = .opposed ↔ Opposed check_53f630ee850d_22 f :=
  opposed_iff _ _
example : probes check_53f630ee850d_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee7c3310dcf
原文节选
第二十四条（节选）　因故不能开放的，应当提前公示。
条件义务
-/
def check_53f630ee850d_24 : Clause := .duty "因故不能开放的" "" "提前公示"
theorem rule_53f630ee850d_24 (f : Key → Fact) :
    evaluate check_53f630ee850d_24 f = .opposed ↔ Opposed check_53f630ee850d_24 f :=
  opposed_iff _ _
example : probes check_53f630ee850d_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市公益林条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daf50719d6
原文节选
第十条（节选）　林地纳入公益林区划范围的林权权利人不愿意界定为公益林的，市、县（区）人民政府应当采取限期绿化、限制采伐等措施。
条件义务
-/
def check_849f0217b32c_10 : Clause := .duty "林地纳入公益林区划范围的林权权利人不愿意界定为公益林的" "市、县（区）人民政府" "采取限期绿化、限制采伐等措施"
theorem rule_849f0217b32c_10 (f : Key → Fact) :
    evaluate check_849f0217b32c_10 f = .opposed ↔ Opposed check_849f0217b32c_10 f :=
  opposed_iff _ _
example : probes check_849f0217b32c_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市公益林条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daf50719d6
原文节选
第二十三条（节选）　市、县（区）人民政府应当安排公益林专项资金，并列入本级年度财政预算。
并列义务
-/
def check_849f0217b32c_23 : Clause := .both "市、县（区）人民政府" "安排公益林专项资金" "列入本级年度财政预算"
theorem rule_849f0217b32c_23 (f : Key → Fact) :
    evaluate check_849f0217b32c_23 f = .opposed ↔ Opposed check_849f0217b32c_23 f :=
  opposed_iff _ _
example : probes check_849f0217b32c_23 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baf06d09b352b
原文节选
第十三条（节选）　养犬期间存在违法养犬行为的，不得享受下一年度养犬管理服务费减免优惠。
条件禁止
-/
def check_858182c09009_13 : Clause := .ban "养犬期间存在违法养犬行为的" "" "享受下一年度养犬管理服务费减免优惠"
theorem rule_858182c09009_13 (f : Key → Fact) :
    evaluate check_858182c09009_13 f = .opposed ↔ Opposed check_858182c09009_13 f :=
  opposed_iff _ _
example : probes check_858182c09009_13 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baf06d09b352b
原文节选
第二十五条（节选）　犬只经营、诊疗机构发现犬只未登记的，应当向公安机关报告。
条件义务
-/
def check_858182c09009_25 : Clause := .duty "犬只经营、诊疗机构发现犬只未登记的" "" "向公安机关报告"
theorem rule_858182c09009_25 (f : Key → Fact) :
    evaluate check_858182c09009_25 f = .opposed ↔ Opposed check_858182c09009_25 f :=
  opposed_iff _ _
example : probes check_858182c09009_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baf06d09b352b
原文节选
第二十六条（节选）　犬只患传染性疾病死亡的，应当立即通知农业农村行政主管部门按照规定处理。
条件义务
-/
def check_858182c09009_26 : Clause := .duty "犬只患传染性疾病死亡的" "" "立即通知农业农村行政主管部门按照规定处理"
theorem rule_858182c09009_26 (f : Key → Fact) :
    evaluate check_858182c09009_26 f = .opposed ↔ Opposed check_858182c09009_26 f :=
  opposed_iff _ _
example : probes check_858182c09009_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929e1b8cba57f6
原文节选
第二十二条（节选）　车辆进入农贸市场装卸货物的，应当按照市场开办者指定的时间、路线、区域行驶和装卸。
条件义务
-/
def check_2a2244430007_22 : Clause := .duty "车辆进入农贸市场装卸货物的" "" "按照市场开办者指定的时间、路线、区域行驶和装卸"
theorem rule_2a2244430007_22 (f : Key → Fact) :
    evaluate check_2a2244430007_22 f = .opposed ↔ Opposed check_2a2244430007_22 f :=
  opposed_iff _ _
example : probes check_2a2244430007_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe9e8584135f
原文节选
第二十六条（节选）　实行承包经营或者定额任务的，出租汽车企业应当将承包经营费用标准或者定额任务报告交通运输主管部门。
条件义务
-/
def check_402b60b11e76_26 : Clause := .duty "实行承包经营或者定额任务的" "出租汽车企业" "将承包经营费用标准或者定额任务报告交通运输主管部门"
theorem rule_402b60b11e76_26 (f : Key → Fact) :
    evaluate check_402b60b11e76_26 f = .opposed ↔ Opposed check_402b60b11e76_26 f :=
  opposed_iff _ _
example : probes check_402b60b11e76_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe9e8584135f
原文节选
第二十九条（节选）　不符合车辆一级技术等级要求的，应当停止营运。
条件义务
-/
def check_402b60b11e76_29 : Clause := .duty "不符合车辆一级技术等级要求的" "" "停止营运"
theorem rule_402b60b11e76_29 (f : Key → Fact) :
    evaluate check_402b60b11e76_29 f = .opposed ↔ Opposed check_402b60b11e76_29 f :=
  opposed_iff _ _
example : probes check_402b60b11e76_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe9e8584135f
原文节选
第四十一条（节选）　网约车车辆行驶里程达到六十万公里或者行驶里程未达到六十万公里但使用年限达到八年的，应当停止营运。
条件义务
-/
def check_402b60b11e76_41 : Clause := .duty "网约车车辆行驶里程达到六十万公里或者行驶里程未达到六十万公里但使用年限达到八年的" "" "停止营运"
theorem rule_402b60b11e76_41 (f : Key → Fact) :
    evaluate check_402b60b11e76_41 f = .opposed ↔ Opposed check_402b60b11e76_41 f :=
  opposed_iff _ _
example : probes check_402b60b11e76_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b683013dd29a1
原文节选
第三十条（节选）　县（市、区）人民政府住房和城乡建设部门应当将保护责任书面告知历史建筑保护责任人，并为保护责任人提供维护修缮、应急处置等方面的信息和技术指导。
并列义务
-/
def check_341b2698eb44_30 : Clause := .both "县（市、区）人民政府住房和城乡建设部门" "将保护责任书面告知历史建筑保护责任人" "为保护责任人提供维护修缮、应急处置等方面的信息和技术指导"
theorem rule_341b2698eb44_30 (f : Key → Fact) :
    evaluate check_341b2698eb44_30 f = .opposed ↔ Opposed check_341b2698eb44_30 f :=
  opposed_iff _ _
example : probes check_341b2698eb44_30 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6d6750a4bd5
原文节选
第二十八条（节选）　管廊的档案和相关信息用于国家机关决策和社会公益事业的，管廊主管部门、城建档案管理机构及管廊运营单位应当无偿提供。
条件义务
-/
def check_a61a62e2ed06_28 : Clause := .duty "管廊的档案和相关信息用于国家机关决策和社会公益事业的" "管廊主管部门、城建档案管理机构及管廊运营单位" "无偿提供"
theorem rule_a61a62e2ed06_28 (f : Key → Fact) :
    evaluate check_a61a62e2ed06_28 f = .opposed ↔ Opposed check_a61a62e2ed06_28 f :=
  opposed_iff _ _
example : probes check_a61a62e2ed06_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea683821485
原文节选
第八条（节选）　地方性法规所依据的上位法已经修改、废止或者规范事项的实际情况发生重大变化的，应当及时予以修改或者废止。
条件义务
-/
def check_1cf7b48db569_8 : Clause := .duty "地方性法规所依据的上位法已经修改、废止或者规范事项的实际情况发生重大变化的" "" "及时予以修改或者废止"
theorem rule_1cf7b48db569_8 (f : Key → Fact) :
    evaluate check_1cf7b48db569_8 f = .opposed ↔ Opposed check_1cf7b48db569_8 f :=
  opposed_iff _ _
example : probes check_1cf7b48db569_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea683821485
原文节选
第五十三条（节选）　决定对市人民代表大会通过的地方性法规不再报请批准的，应当向市人民代表大会下一次会议报告。
条件义务
-/
def check_1cf7b48db569_53 : Clause := .duty "决定对市人民代表大会通过的地方性法规不再报请批准的" "" "向市人民代表大会下一次会议报告"
theorem rule_1cf7b48db569_53 (f : Key → Fact) :
    evaluate check_1cf7b48db569_53 f = .opposed ↔ Opposed check_1cf7b48db569_53 f :=
  opposed_iff _ _
example : probes check_1cf7b48db569_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea683821485
原文节选
第六十一条（节选）　地方性法规部分条文修改的，应当公布新的地方性法规文本。
条件义务
-/
def check_1cf7b48db569_61 : Clause := .duty "地方性法规部分条文修改的" "" "公布新的地方性法规文本"
theorem rule_1cf7b48db569_61 (f : Key → Fact) :
    evaluate check_1cf7b48db569_61 f = .opposed ↔ Opposed check_1cf7b48db569_61 f :=
  opposed_iff _ _
example : probes check_1cf7b48db569_61 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b28f478d1f3b
原文节选
第九条（节选）　新（改、扩）建的建筑物对水压要求超过城市公共供水水压标准的，建设单位应当配套建设二次供水设施。
条件义务
-/
def check_517714ca337b_9 : Clause := .duty "新（改、扩）建的建筑物对水压要求超过城市公共供水水压标准的" "建设单位" "配套建设二次供水设施"
theorem rule_517714ca337b_9 (f : Key → Fact) :
    evaluate check_517714ca337b_9 f = .opposed ↔ Opposed check_517714ca337b_9 f :=
  opposed_iff _ _
example : probes check_517714ca337b_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b28f478d1f3b
原文节选
第十一条（节选）　设计单位应当按照节水标准和规范进行节水设施设计，并单独成册。
并列义务
-/
def check_517714ca337b_11 : Clause := .both "设计单位" "按照节水标准和规范进行节水设施设计" "单独成册"
theorem rule_517714ca337b_11 (f : Key → Fact) :
    evaluate check_517714ca337b_11 f = .opposed ↔ Opposed check_517714ca337b_11 f :=
  opposed_iff _ _
example : probes check_517714ca337b_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b28f478d1f3b
原文节选
第十五条（节选）　二次供水设施管理单位因设施维修或者清洗消毒等原因确需中断供水的，应当提前二十四小时通知用户。
条件义务
-/
def check_517714ca337b_15 : Clause := .duty "二次供水设施管理单位因设施维修或者清洗消毒等原因确需中断供水的" "" "提前二十四小时通知用户"
theorem rule_517714ca337b_15 (f : Key → Fact) :
    evaluate check_517714ca337b_15 f = .opposed ↔ Opposed check_517714ca337b_15 f :=
  opposed_iff _ _
example : probes check_517714ca337b_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b28f478d1f3b
原文节选
第二十七条（节选）　现有项目使用的，应当逐步进行更换。
条件义务
-/
def check_517714ca337b_27 : Clause := .duty "现有项目使用的" "" "逐步进行更换"
theorem rule_517714ca337b_27 (f : Key → Fact) :
    evaluate check_517714ca337b_27 f = .opposed ↔ Opposed check_517714ca337b_27 f :=
  opposed_iff _ _
example : probes check_517714ca337b_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市城市桥梁管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189a98fc5ff4050
原文节选
第六条（节选）　涉嫌超重、超高、超长的载货车辆通过城市桥梁的，城市桥梁维护管理机构应当对其进行检测。
条件义务
-/
def check_3146eda80855_6 : Clause := .duty "涉嫌超重、超高、超长的载货车辆通过城市桥梁的" "城市桥梁维护管理机构" "对其进行检测"
theorem rule_3146eda80855_6 (f : Key → Fact) :
    evaluate check_3146eda80855_6 f = .opposed ↔ Opposed check_3146eda80855_6 f :=
  opposed_iff _ _
example : probes check_3146eda80855_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市城市桥梁管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189a98fc5ff4050
原文节选
第八条（节选）　因桥梁改建、扩建、维修需要拆除、迁移管线的，管线单位应当及时拆除、迁移。
条件义务
-/
def check_3146eda80855_8 : Clause := .duty "因桥梁改建、扩建、维修需要拆除、迁移管线的" "管线单位" "及时拆除、迁移"
theorem rule_3146eda80855_8 (f : Key → Fact) :
    evaluate check_3146eda80855_8 f = .opposed ↔ Opposed check_3146eda80855_8 f :=
  opposed_iff _ _
example : probes check_3146eda80855_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bab4dc4563be1
原文节选
第十五条（节选）　造成损害的，应当依法赔偿。
条件义务
-/
def check_809b243de5be_15 : Clause := .duty "造成损害的" "" "依法赔偿"
theorem rule_809b243de5be_15 (f : Key → Fact) :
    evaluate check_809b243de5be_15 f = .opposed ↔ Opposed check_809b243de5be_15 f :=
  opposed_iff _ _
example : probes check_809b243de5be_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bab4dc4563be1
原文节选
第二十三条（节选）　作业单位不采取补救措施的，应当及时报告有关行政主管部门依法处理。
条件义务
-/
def check_809b243de5be_23 : Clause := .duty "作业单位不采取补救措施的" "" "及时报告有关行政主管部门依法处理"
theorem rule_809b243de5be_23 (f : Key → Fact) :
    evaluate check_809b243de5be_23 f = .opposed ↔ Opposed check_809b243de5be_23 f :=
  opposed_iff _ _
example : probes check_809b243de5be_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bab4dc4563be1
原文节选
第二十四条（节选）　检查维护管廊（线）需要城市轨道交通建设、运营单位配合的，城市轨道交通建设、运营单位应当提供便利。
条件义务
-/
def check_809b243de5be_24 : Clause := .duty "检查维护管廊（线）需要城市轨道交通建设、运营单位配合的" "城市轨道交通建设、运营单位" "提供便利"
theorem rule_809b243de5be_24 (f : Key → Fact) :
    evaluate check_809b243de5be_24 f = .opposed ↔ Opposed check_809b243de5be_24 f :=
  opposed_iff _ _
example : probes check_809b243de5be_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bab4dc4563be1
原文节选
第二十五条（节选）　采取前述措施后仍不能排除危险的，应当依法按照土地和房屋征收的相关规定予以处理。
条件义务
-/
def check_809b243de5be_25 : Clause := .duty "采取前述措施后仍不能排除危险的" "" "依法按照土地和房屋征收的相关规定予以处理"
theorem rule_809b243de5be_25 (f : Key → Fact) :
    evaluate check_809b243de5be_25 f = .opposed ↔ Opposed check_809b243de5be_25 f :=
  opposed_iff _ _
example : probes check_809b243de5be_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bab4dc4563be1
原文节选
第三十条（节选）　对乘客实行优惠票价或者免票的，应当符合有关规定。
条件义务
-/
def check_809b243de5be_30 : Clause := .duty "对乘客实行优惠票价或者免票的" "" "符合有关规定"
theorem rule_809b243de5be_30 (f : Key → Fact) :
    evaluate check_809b243de5be_30 f = .opposed ↔ Opposed check_809b243de5be_30 f :=
  opposed_iff _ _
example : probes check_809b243de5be_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bab4dc4563be1
原文节选
第四十二条（节选）　因采取临时限制客流量等措施造成客流严重积压的，市交通运输行政主管部门应当会同公安等部门及时组织疏导。
条件义务
-/
def check_809b243de5be_42 : Clause := .duty "因采取临时限制客流量等措施造成客流严重积压的" "市交通运输行政主管部门" "会同公安等部门及时组织疏导"
theorem rule_809b243de5be_42 (f : Key → Fact) :
    evaluate check_809b243de5be_42 f = .opposed ↔ Opposed check_809b243de5be_42 f :=
  opposed_iff _ _
example : probes check_809b243de5be_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f5324aa3e135e
原文节选
第七条（节选）　建设项目配套建设的排水设施需要接入城镇排水与污水处理设施的，建设单位应当向城镇排水与污水处理设施维护运营单位提出申请。
条件义务
-/
def check_67da9d6cf326_7 : Clause := .duty "建设项目配套建设的排水设施需要接入城镇排水与污水处理设施的" "建设单位" "向城镇排水与污水处理设施维护运营单位提出申请"
theorem rule_67da9d6cf326_7 (f : Key → Fact) :
    evaluate check_67da9d6cf326_7 f = .opposed ↔ Opposed check_67da9d6cf326_7 f :=
  opposed_iff _ _
example : probes check_67da9d6cf326_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市大明山保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee480760968
原文节选
第十七条（节选）　大明山保护管理机构应当对大明山内的自然资源进行调查、建立档案，并组织开展环境监测。
并列义务
-/
def check_594d0714b7a3_17 : Clause := .both "大明山保护管理机构" "对大明山内的自然资源进行调查、建立档案" "组织开展环境监测"
theorem rule_594d0714b7a3_17 (f : Key → Fact) :
    evaluate check_594d0714b7a3_17 f = .opposed ↔ Opposed check_594d0714b7a3_17 f :=
  opposed_iff _ _
example : probes check_594d0714b7a3_17 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市大明山保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee480760968
原文节选
第二十九条（节选）　临时摆摊经营的，应当在指定时间、区域内经营。
条件义务
-/
def check_594d0714b7a3_29 : Clause := .duty "临时摆摊经营的" "" "在指定时间、区域内经营"
theorem rule_594d0714b7a3_29 (f : Key → Fact) :
    evaluate check_594d0714b7a3_29 f = .opposed ↔ Opposed check_594d0714b7a3_29 f :=
  opposed_iff _ _
example : probes check_594d0714b7a3_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市大王滩国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172cc53962f0c01
原文节选
第十条（节选）　确需修改的，应当按照法定程序报批。
条件义务
-/
def check_73f5c7c48a90_10 : Clause := .duty "确需修改的" "" "按照法定程序报批"
theorem rule_73f5c7c48a90_10 (f : Key → Fact) :
    evaluate check_73f5c7c48a90_10 f = .opposed ↔ Opposed check_73f5c7c48a90_10 f :=
  opposed_iff _ _
example : probes check_73f5c7c48a90_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市大王滩国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172cc53962f0c01
原文节选
第十四条（节选）　因施工建设造成自然资源和生态环境破坏的，施工单位应当及时恢复或者修复。
条件义务
-/
def check_73f5c7c48a90_14 : Clause := .duty "因施工建设造成自然资源和生态环境破坏的" "施工单位" "及时恢复或者修复"
theorem rule_73f5c7c48a90_14 (f : Key → Fact) :
    evaluate check_73f5c7c48a90_14 f = .opposed ↔ Opposed check_73f5c7c48a90_14 f :=
  opposed_iff _ _
example : probes check_73f5c7c48a90_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市居民生活用水二次供水管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cb1a9c443ef
原文节选
第六条（节选）　既有二次供水设施不符合法律、法规规定以及相关技术、卫生和安全防范要求的，应当予以改造。
条件义务
-/
def check_add27807f3fc_6 : Clause := .duty "既有二次供水设施不符合法律、法规规定以及相关技术、卫生和安全防范要求的" "" "予以改造"
theorem rule_add27807f3fc_6 (f : Key → Fact) :
    evaluate check_add27807f3fc_6 f = .opposed ↔ Opposed check_add27807f3fc_6 f :=
  opposed_iff _ _
example : probes check_add27807f3fc_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市居民生活用水二次供水管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cb1a9c443ef
原文节选
第九条（节选）　未经验收或者验收不合格的，不得投入使用。
条件禁止
-/
def check_add27807f3fc_9 : Clause := .ban "未经验收或者验收不合格的" "" "投入使用"
theorem rule_add27807f3fc_9 (f : Key → Fact) :
    evaluate check_add27807f3fc_9 f = .opposed ↔ Opposed check_add27807f3fc_9 f :=
  opposed_iff _ _
example : probes check_add27807f3fc_9 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市居民生活用水二次供水管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cb1a9c443ef
原文节选
第十五条（节选）　任何单位和个人发现二次供水设施、水质安全隐患或者安全事故的，应当立即告知二次供水设施管理单位、卫生健康部门或者二次供水管理部门。
条件义务
-/
def check_add27807f3fc_15 : Clause := .duty "任何单位和个人发现二次供水设施、水质安全隐患或者安全事故的" "" "立即告知二次供水设施管理单位、卫生健康部门或者二次供水管理部门"
theorem rule_add27807f3fc_15 (f : Key → Fact) :
    evaluate check_add27807f3fc_15 f = .opposed ↔ Opposed check_add27807f3fc_15 f :=
  opposed_iff _ _
example : probes check_add27807f3fc_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b07ebfb7c675b
原文节选
第十二条（节选）　体育赛事、文化交流和展会等大型活动招募志愿者的，主办单位或者承办单位应当为志愿者提供交通、餐饮、医疗、物资等必要保障。
条件义务
-/
def check_7f8e15064049_12 : Clause := .duty "体育赛事、文化交流和展会等大型活动招募志愿者的" "主办单位或者承办单位" "为志愿者提供交通、餐饮、医疗、物资等必要保障"
theorem rule_7f8e15064049_12 (f : Key → Fact) :
    evaluate check_7f8e15064049_12 f = .opposed ↔ Opposed check_7f8e15064049_12 f :=
  opposed_iff _ _
example : probes check_7f8e15064049_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市扬美古镇保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea0181482fc2173ab2
原文节选
第九条（节选）　古镇保护管理机构应当建立和完善保护对象档案，并统一制作、悬挂保护标识。
并列义务
-/
def check_7983f969d207_9 : Clause := .both "古镇保护管理机构" "建立和完善保护对象档案" "统一制作、悬挂保护标识"
theorem rule_7983f969d207_9 (f : Key → Fact) :
    evaluate check_7983f969d207_9 f = .opposed ↔ Opposed check_7983f969d207_9 f :=
  opposed_iff _ _
example : probes check_7983f969d207_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市昆仑关保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017baef2ca353c9b
原文节选
第十一条（节选）　任何单位和个人发现与昆仑关有关的文物和遗址、遗迹的，应当及时向当地文物行政部门或者昆仑关管理机构报告。
条件义务
-/
def check_7ffb79c0b015_11 : Clause := .duty "任何单位和个人发现与昆仑关有关的文物和遗址、遗迹的" "" "及时向当地文物行政部门或者昆仑关管理机构报告"
theorem rule_7ffb79c0b015_11 (f : Key → Fact) :
    evaluate check_7ffb79c0b015_11 f = .opposed ↔ Opposed check_7ffb79c0b015_11 f :=
  opposed_iff _ _
example : probes check_7ffb79c0b015_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市民族教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845942604d2
原文节选
第三十七条（节选）　社会组织和个人到民族地区兴办民办中小学校的，市、县人民政府应当按照公益事业用地及建设的有关规定给予优惠。
条件义务
-/
def check_e5cc2164df2d_37 : Clause := .duty "社会组织和个人到民族地区兴办民办中小学校的" "市、县人民政府" "按照公益事业用地及建设的有关规定给予优惠"
theorem rule_e5cc2164df2d_37 (f : Key → Fact) :
    evaluate check_e5cc2164df2d_37 f = .opposed ↔ Opposed check_e5cc2164df2d_37 f :=
  opposed_iff _ _
example : probes check_e5cc2164df2d_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市水土保持若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817a8aaffb017a8e5c5ee4039a
原文节选
第六条（节选）　监测单位应当按照经批准的水土保持方案和水土保持监测技术标准、规范开展水土保持监测工作，并按时向水行政主管部门报送监测成果。
并列义务
-/
def check_760497c8118b_6 : Clause := .both "监测单位" "按照经批准的水土保持方案和水土保持监测技术标准、规范开展水土保持监测工作" "按时向水行政主管部门报送监测成果"
theorem rule_760497c8118b_6 (f : Key → Fact) :
    evaluate check_760497c8118b_6 f = .opposed ↔ Opposed check_760497c8118b_6 f :=
  opposed_iff _ _
example : probes check_760497c8118b_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市水库管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baeffbcc32ca4
原文节选
第七条（节选）　现有水库尚未注册登记的，市、县（区）水行政主管部门应当督促其所有人或者管理机构申报注册登记。
条件义务
-/
def check_1577178cee66_7 : Clause := .duty "现有水库尚未注册登记的" "市、县（区）水行政主管部门" "督促其所有人或者管理机构申报注册登记"
theorem rule_1577178cee66_7 (f : Key → Fact) :
    evaluate check_1577178cee66_7 f = .opposed ↔ Opposed check_1577178cee66_7 f :=
  opposed_iff _ _
example : probes check_1577178cee66_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市水库管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baeffbcc32ca4
原文节选
第八条（节选）　市、县（区）人民政府应当按照自治区有关规定划定水库的管理范围和保护范围，并向社会公布。
并列义务
-/
def check_1577178cee66_8 : Clause := .both "市、县（区）人民政府" "按照自治区有关规定划定水库的管理范围和保护范围" "向社会公布"
theorem rule_1577178cee66_8 (f : Key → Fact) :
    evaluate check_1577178cee66_8 f = .opposed ↔ Opposed check_1577178cee66_8 f :=
  opposed_iff _ _
example : probes check_1577178cee66_8 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市水库管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baeffbcc32ca4
原文节选
第十七条（节选）　水库可能发生自溢泄洪的，水库管理机构或者水库所有人应当报告防汛抗旱指挥机构。
条件义务
-/
def check_1577178cee66_17 : Clause := .duty "水库可能发生自溢泄洪的" "水库管理机构或者水库所有人" "报告防汛抗旱指挥机构"
theorem rule_1577178cee66_17 (f : Key → Fact) :
    evaluate check_1577178cee66_17 f = .opposed ↔ Opposed check_1577178cee66_17 f :=
  opposed_iff _ _
example : probes check_1577178cee66_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市水库管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baeffbcc32ca4
原文节选
第三十条（节选）　水库因规模减小或者功能萎缩达不到设计要求等因素造成无法按照原等别使用的，应当降低至相应等别运行。
条件义务
-/
def check_1577178cee66_30 : Clause := .duty "水库因规模减小或者功能萎缩达不到设计要求等因素造成无法按照原等别使用的" "" "降低至相应等别运行"
theorem rule_1577178cee66_30 (f : Key → Fact) :
    evaluate check_1577178cee66_30 f = .opposed ↔ Opposed check_1577178cee66_30 f :=
  opposed_iff _ _
example : probes check_1577178cee66_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea31c61144d
原文节选
第十三条（节选）　依法通过消防安全检查的公众聚集场所改（扩）建、变更场地和用途以及进行室内装修的，应当向消防救援机构重新申请消防安全检查。
条件义务
-/
def check_4ce3e9d15f02_13 : Clause := .duty "依法通过消防安全检查的公众聚集场所改（扩）建、变更场地和用途以及进行室内装修的" "" "向消防救援机构重新申请消防安全检查"
theorem rule_4ce3e9d15f02_13 (f : Key → Fact) :
    evaluate check_4ce3e9d15f02_13 f = .opposed ↔ Opposed check_4ce3e9d15f02_13 f :=
  opposed_iff _ _
example : probes check_4ce3e9d15f02_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea31c61144d
原文节选
第二十七条（节选）　对存在重大火灾隐患的，应当在当地主要媒体上公布。
条件义务
-/
def check_4ce3e9d15f02_27 : Clause := .duty "对存在重大火灾隐患的" "" "在当地主要媒体上公布"
theorem rule_4ce3e9d15f02_27 (f : Key → Fact) :
    evaluate check_4ce3e9d15f02_27 f = .opposed ↔ Opposed check_4ce3e9d15f02_27 f :=
  opposed_iff _ _
example : probes check_4ce3e9d15f02_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市清真食品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baef7ce59231d
原文节选
第十八条（节选）　停止生产经营清真食品的，应当将清真标识牌交回市民族事务行政主管部门。
条件义务
-/
def check_5663b490f8fb_18 : Clause := .duty "停止生产经营清真食品的" "" "将清真标识牌交回市民族事务行政主管部门"
theorem rule_5663b490f8fb_18 (f : Key → Fact) :
    evaluate check_5663b490f8fb_18 f = .opposed ↔ Opposed check_5663b490f8fb_18 f :=
  opposed_iff _ _
example : probes check_5663b490f8fb_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe9aa876132b
原文节选
第七条（节选）　按照规划建设的燃气管道需要从单位或者居民区通过的，有关单位和个人应当予以配合。
条件义务
-/
def check_03e98c852a3e_7 : Clause := .duty "按照规划建设的燃气管道需要从单位或者居民区通过的" "有关单位和个人" "予以配合"
theorem rule_03e98c852a3e_7 (f : Key → Fact) :
    evaluate check_03e98c852a3e_7 f = .opposed ↔ Opposed check_03e98c852a3e_7 f :=
  opposed_iff _ _
example : probes check_03e98c852a3e_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018b07dd185c1697
原文节选
第三十九条（节选）　市疾病预防控制机构应当定期开展病媒生物抗药性监测，并将结果报告市爱卫会。
并列义务
-/
def check_5c3f6b84805c_39 : Clause := .both "市疾病预防控制机构" "定期开展病媒生物抗药性监测" "将结果报告市爱卫会"
theorem rule_5c3f6b84805c_39 (f : Key → Fact) :
    evaluate check_5c3f6b84805c_39 f = .opposed ↔ Opposed check_5c3f6b84805c_39 f :=
  opposed_iff _ _
example : probes check_5c3f6b84805c_39 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市特种行业治安管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929e1248c54ae6
原文节选
第七条（节选）　从事旅馆业、公章刻制业经营的，应当依法取得《特种行业许可证》。
条件义务
-/
def check_18dd069506f0_7 : Clause := .duty "从事旅馆业、公章刻制业经营的" "" "依法取得《特种行业许可证》"
theorem rule_18dd069506f0_7 (f : Key → Fact) :
    evaluate check_18dd069506f0_7 f = .opposed ↔ Opposed check_18dd069506f0_7 f :=
  opposed_iff _ _
example : probes check_18dd069506f0_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市特种行业治安管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929e1248c54ae6
原文节选
第十一条（节选）　使用虚假身份证件登记或者一人登记多人住宿的，旅馆业经营者不得提供住宿服务。
条件禁止
-/
def check_18dd069506f0_11 : Clause := .ban "使用虚假身份证件登记或者一人登记多人住宿的" "旅馆业经营者" "提供住宿服务"
theorem rule_18dd069506f0_11 (f : Key → Fact) :
    evaluate check_18dd069506f0_11 f = .opposed ↔ Opposed check_18dd069506f0_11 f :=
  opposed_iff _ _
example : probes check_18dd069506f0_11 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市特种行业治安管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929e1248c54ae6
原文节选
第十四条（节选）　机动车维修涉及更换发动机或者车身（架）、改装车型、改变车身颜色等项目的，机动车维修经营者应当按照规定如实记录机动车所有人、送修人、取车人基本情况和车辆变更、改装信息。
条件义务
-/
def check_18dd069506f0_14 : Clause := .duty "机动车维修涉及更换发动机或者车身（架）、改装车型、改变车身颜色等项目的" "机动车维修经营者" "按照规定如实记录机动车所有人、送修人、取车人基本情况和车辆变更、改装信息"
theorem rule_18dd069506f0_14 (f : Key → Fact) :
    evaluate check_18dd069506f0_14 f = .opposed ↔ Opposed check_18dd069506f0_14 f :=
  opposed_iff _ _
example : probes check_18dd069506f0_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市环境噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baeebb22b131e
原文节选
第十四条（节选）　工业生产活动中向周围环境排放噪声的，应当符合国家规定的工业企业厂界环境噪声排放标准。
条件义务
-/
def check_19822b9404c3_14 : Clause := .duty "工业生产活动中向周围环境排放噪声的" "" "符合国家规定的工业企业厂界环境噪声排放标准"
theorem rule_19822b9404c3_14 (f : Key → Fact) :
    evaluate check_19822b9404c3_14 f = .opposed ↔ Opposed check_19822b9404c3_14 f :=
  opposed_iff _ _
example : probes check_19822b9404c3_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b2017499abbff30357
原文节选
第十二条（节选）　已有的生活垃圾设施不符合有关标准、技术规范的，应当予以改造。
条件义务
-/
def check_6a263c1c4962_12 : Clause := .duty "已有的生活垃圾设施不符合有关标准、技术规范的" "" "予以改造"
theorem rule_6a263c1c4962_12 (f : Key → Fact) :
    evaluate check_6a263c1c4962_12 f = .opposed ↔ Opposed check_6a263c1c4962_12 f :=
  opposed_iff _ _
example : probes check_6a263c1c4962_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b2017499abbff30357
原文节选
第二十四条（节选）　国家机关、事业单位、社会团体、公共场所管理单位等公共机构的生活垃圾投放不符合分类标准的，生活垃圾收集、运输单位应当拒绝接收。
条件义务
-/
def check_6a263c1c4962_24 : Clause := .duty "国家机关、事业单位、社会团体、公共场所管理单位等公共机构的生活垃圾投放不符合分类标准的" "生活垃圾收集、运输单位" "拒绝接收"
theorem rule_6a263c1c4962_24 (f : Key → Fact) :
    evaluate check_6a263c1c4962_24 f = .opposed ↔ Opposed check_6a263c1c4962_24 f :=
  opposed_iff _ _
example : probes check_6a263c1c4962_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbeaa4f0f13e7
原文节选
第二十六条（节选）　在电动自行车踏板上装载货物的，不得影响正常的脚踏骑行。
条件禁止
-/
def check_35a80e532b79_26 : Clause := .ban "在电动自行车踏板上装载货物的" "" "影响正常的脚踏骑行"
theorem rule_35a80e532b79_26 (f : Key → Fact) :
    evaluate check_35a80e532b79_26 f = .opposed ↔ Opposed check_35a80e532b79_26 f :=
  opposed_iff _ _
example : probes check_35a80e532b79_26 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbeaa4f0f13e7
原文节选
第三十条（节选）　停放区域有停车方向指示的，应当按照停车方向指示停放。
条件义务
-/
def check_35a80e532b79_30 : Clause := .duty "停放区域有停车方向指示的" "" "按照停车方向指示停放"
theorem rule_35a80e532b79_30 (f : Key → Fact) :
    evaluate check_35a80e532b79_30 f = .opposed ↔ Opposed check_35a80e532b79_30 f :=
  opposed_iff _ _
example : probes check_35a80e532b79_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市科技创新促进规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929e1f6f385814
原文节选
第二十三条（节选）　自主知识产权项目首先在本市转化使用的，市、县（市、区）人民政府应当在项目立项、土地、场所等方面给予支持。
条件义务
-/
def check_2148dbf131d9_23 : Clause := .duty "自主知识产权项目首先在本市转化使用的" "市、县（市、区）人民政府" "在项目立项、土地、场所等方面给予支持"
theorem rule_2148dbf131d9_23 (f : Key → Fact) :
    evaluate check_2148dbf131d9_23 f = .opposed ↔ Opposed check_2148dbf131d9_23 f :=
  opposed_iff _ _
example : probes check_2148dbf131d9_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市西津国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baf04d26032cf
原文节选
第七条（节选）　市人民政府、横县人民政府应当将湿地公园保护和管理纳入市、县国民经济和社会发展规划，并将保护经费纳入财政预算。
并列义务
-/
def check_c5f3aacb4d97_7 : Clause := .both "市人民政府、横县人民政府" "将湿地公园保护和管理纳入市、县国民经济和社会发展规划" "将保护经费纳入财政预算"
theorem rule_c5f3aacb4d97_7 (f : Key → Fact) :
    evaluate check_c5f3aacb4d97_7 f = .opposed ↔ Opposed check_c5f3aacb4d97_7 f :=
  opposed_iff _ _
example : probes check_c5f3aacb4d97_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市西津国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baf04d26032cf
原文节选
第九条（节选）　确需变更的，应当按照原编制和批准程序进行。
条件义务
-/
def check_c5f3aacb4d97_9 : Clause := .duty "确需变更的" "" "按照原编制和批准程序进行"
theorem rule_c5f3aacb4d97_9 (f : Key → Fact) :
    evaluate check_c5f3aacb4d97_9 f = .opposed ↔ Opposed check_c5f3aacb4d97_9 f :=
  opposed_iff _ _
example : probes check_c5f3aacb4d97_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市西津国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baf04d26032cf
原文节选
第十七条（节选）　管理机构应当建立外来物种信息系统，并向社会公布危险的入侵物种名录。
并列义务
-/
def check_c5f3aacb4d97_17 : Clause := .both "管理机构" "建立外来物种信息系统" "向社会公布危险的入侵物种名录"
theorem rule_c5f3aacb4d97_17 (f : Key → Fact) :
    evaluate check_c5f3aacb4d97_17 f = .opposed ↔ Opposed check_c5f3aacb4d97_17 f :=
  opposed_iff _ _
example : probes check_c5f3aacb4d97_17 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市违法建设查处条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d632ae152f
原文节选
第七条（节选）　市城市管理综合执法机关应当制作统一的执法文书样式，并规范执法程序。
并列义务
-/
def check_c3eb31063bae_7 : Clause := .both "市城市管理综合执法机关" "制作统一的执法文书样式" "规范执法程序"
theorem rule_c3eb31063bae_7 (f : Key → Fact) :
    evaluate check_c3eb31063bae_7 f = .opposed ↔ Opposed check_c3eb31063bae_7 f :=
  opposed_iff _ _
example : probes check_c3eb31063bae_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市违法建设查处条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d632ae152f
原文节选
第十二条（节选）　对无规划许可证的，不得承建。
条件禁止
-/
def check_c3eb31063bae_12 : Clause := .ban "对无规划许可证的" "" "承建"
theorem rule_c3eb31063bae_12 (f : Key → Fact) :
    evaluate check_c3eb31063bae_12 f = .opposed ↔ Opposed check_c3eb31063bae_12 f :=
  opposed_iff _ _
example : probes check_c3eb31063bae_12 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市违法建设查处条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d632ae152f
原文节选
第十四条（节选）　未取得规划许可证或者未按照规划许可证的规定进行建设的，查处机关应当立即责令停止施工。
条件义务
-/
def check_c3eb31063bae_14 : Clause := .duty "未取得规划许可证或者未按照规划许可证的规定进行建设的" "查处机关" "立即责令停止施工"
theorem rule_c3eb31063bae_14 (f : Key → Fact) :
    evaluate check_c3eb31063bae_14 f = .opposed ↔ Opposed check_c3eb31063bae_14 f :=
  opposed_iff _ _
example : probes check_c3eb31063bae_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市违法建设查处条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d632ae152f
原文节选
第二十三条（节选）　违法建设存在安全隐患且危及公共安全的，应当立即组织拆除。
条件义务
-/
def check_c3eb31063bae_23 : Clause := .duty "违法建设存在安全隐患且危及公共安全的" "" "立即组织拆除"
theorem rule_c3eb31063bae_23 (f : Key → Fact) :
    evaluate check_c3eb31063bae_23 f = .opposed ↔ Opposed check_c3eb31063bae_23 f :=
  opposed_iff _ _
example : probes check_c3eb31063bae_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f0318f1c37752
原文节选
第十条（节选）　经评价对工程设计方案提出调整要求的，建设单位应当进行调整。
条件义务
-/
def check_c0ea741b3101_10 : Clause := .duty "经评价对工程设计方案提出调整要求的" "建设单位" "进行调整"
theorem rule_c0ea741b3101_10 (f : Key → Fact) :
    evaluate check_c0ea741b3101_10 f = .opposed ↔ Opposed check_c0ea741b3101_10 f :=
  opposed_iff _ _
example : probes check_c0ea741b3101_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f0318f1c37752
原文节选
第十五条（节选）　对车辆进行检查的，应当将被检查车辆引导至不妨碍交通的区域。
条件义务
-/
def check_c0ea741b3101_15 : Clause := .duty "对车辆进行检查的" "" "将被检查车辆引导至不妨碍交通的区域"
theorem rule_c0ea741b3101_15 (f : Key → Fact) :
    evaluate check_c0ea741b3101_15 f = .opposed ↔ Opposed check_c0ea741b3101_15 f :=
  opposed_iff _ _
example : probes check_c0ea741b3101_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市郁江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea1248297f
原文节选
第十六条（节选）　市、县（区）人民政府应当规划、建设和完善城镇污水集中处理设施及其配套管网，并将配套管网覆盖范围逐步扩大至城镇周边的村庄。
并列义务
-/
def check_04302eb74247_16 : Clause := .both "市、县（区）人民政府" "规划、建设和完善城镇污水集中处理设施及其配套管网" "将配套管网覆盖范围逐步扩大至城镇周边的村庄"
theorem rule_04302eb74247_16 (f : Key → Fact) :
    evaluate check_04302eb74247_16 f = .opposed ↔ Opposed check_04302eb74247_16 f :=
  opposed_iff _ _
example : probes check_04302eb74247_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市郁江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea1248297f
原文节选
第十七条（节选）　无法联网的，应当配套建设相应的污水处理设施并经环境保护行政主管部门验收合格。
条件义务
-/
def check_04302eb74247_17 : Clause := .duty "无法联网的" "" "配套建设相应的污水处理设施并经环境保护行政主管部门验收合格"
theorem rule_04302eb74247_17 (f : Key → Fact) :
    evaluate check_04302eb74247_17 f = .opposed ↔ Opposed check_04302eb74247_17 f :=
  opposed_iff _ _
example : probes check_04302eb74247_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市郁江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea1248297f
原文节选
第二十五条（节选）　从事畜禽规模养殖和定点屠宰活动的，应当配备相应的污水、污物、动物和动物产品的无害化处理设施设备和清洗消毒设施设备。
条件义务
-/
def check_04302eb74247_25 : Clause := .duty "从事畜禽规模养殖和定点屠宰活动的" "" "配备相应的污水、污物、动物和动物产品的无害化处理设施设备和清洗消毒设施设备"
theorem rule_04302eb74247_25 (f : Key → Fact) :
    evaluate check_04302eb74247_25 f = .opposed ↔ Opposed check_04302eb74247_25 f :=
  opposed_iff _ _
example : probes check_04302eb74247_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128431eb00297
原文节选
第七条（节选）　市、县人民政府应当确定本行政区域内的饮用水备用水源，并加强保护。
并列义务
-/
def check_0c6ee43ad832_7 : Clause := .both "市、县人民政府" "确定本行政区域内的饮用水备用水源" "加强保护"
theorem rule_0c6ee43ad832_7 (f : Key → Fact) :
    evaluate check_0c6ee43ad832_7 f = .opposed ↔ Opposed check_0c6ee43ad832_7 f :=
  opposed_iff _ _
example : probes check_0c6ee43ad832_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128431eb00297
原文节选
第十一条（节选）　本市饮用水水源的保护规划涉及自治区管辖的河流、水库等水源的，应当报经自治区水行政主管部门批准。
条件义务
-/
def check_0c6ee43ad832_11 : Clause := .duty "本市饮用水水源的保护规划涉及自治区管辖的河流、水库等水源的" "" "报经自治区水行政主管部门批准"
theorem rule_0c6ee43ad832_11 (f : Key → Fact) :
    evaluate check_0c6ee43ad832_11 f = .opposed ↔ Opposed check_0c6ee43ad832_11 f :=
  opposed_iff _ _
example : probes check_0c6ee43ad832_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128431eb00297
原文节选
第十三条（节选）　已设置的取水口不符合饮用水水源保护规划的，应当限期调整。
条件义务
-/
def check_0c6ee43ad832_13 : Clause := .duty "已设置的取水口不符合饮用水水源保护规划的" "" "限期调整"
theorem rule_0c6ee43ad832_13 (f : Key → Fact) :
    evaluate check_0c6ee43ad832_13 f = .opposed ↔ Opposed check_0c6ee43ad832_13 f :=
  opposed_iff _ _
example : probes check_0c6ee43ad832_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南宁市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128431eb00297
原文节选
第三十二条（节选）　因重大旱情造成水量不能满足取水要求的，应当优先保证饮用水取水。
条件义务
-/
def check_0c6ee43ad832_32 : Clause := .duty "因重大旱情造成水量不能满足取水要求的" "" "优先保证饮用水取水"
theorem rule_0c6ee43ad832_32 (f : Key → Fact) :
    evaluate check_0c6ee43ad832_32 f = .opposed ↔ Opposed check_0c6ee43ad832_32 f :=
  opposed_iff _ _
example : probes check_0c6ee43ad832_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南宁横州市茉莉花保护发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e03b3547d05bb
原文节选
第三十五条（节选）　对获得食品安全管理体系认证以及无公害农产品、绿色食品、有机产品认证的，横州市人民政府应当给予保护、奖励。
条件义务
-/
def check_849bde8cc364_35 : Clause := .duty "对获得食品安全管理体系认证以及无公害农产品、绿色食品、有机产品认证的" "横州市人民政府" "给予保护、奖励"
theorem rule_849bde8cc364_35 (f : Key → Fact) :
    evaluate check_849bde8cc364_35 f = .opposed ↔ Opposed check_849bde8cc364_35 f :=
  opposed_iff _ _
example : probes check_849bde8cc364_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
