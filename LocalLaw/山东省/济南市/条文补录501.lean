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

/- 《济南市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f9ab30be
原文节选
第五十七条（节选）　市、县（市、区）总工会依法对企业实行民主管理情况进行监督时，企业应当如实提供相关资料和说明。
阶段义务
-/
def check_441b8cf717e2_57 : Clause := .duty "市、县（市、区）总工会依法对企业实行民主管理情况进行监督时" "企业" "如实提供相关资料和说明"
theorem rule_441b8cf717e2_57 (f : Key → Fact) :
    evaluate check_441b8cf717e2_57 f = .opposed ↔ Opposed check_441b8cf717e2_57 f :=
  opposed_iff _ _
example : probes check_441b8cf717e2_57 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df937b4303588
原文节选
第九条（节选）　规划城市绿地、广场、道路时，应当充分利用地下空间同步规划地下停车场。
阶段义务
-/
def check_097c51d32d21_9 : Clause := .duty "规划城市绿地、广场、道路时" "" "充分利用地下空间同步规划地下停车场"
theorem rule_097c51d32d21_9 (f : Key → Fact) :
    evaluate check_097c51d32d21_9 f = .opposed ↔ Opposed check_097c51d32d21_9 f :=
  opposed_iff _ _
example : probes check_097c51d32d21_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175788f6b5b46b7
原文节选
第二十条（节选）　专项规划组织编制部门在将专项规划上报审批前，应当征求同级发展改革、自然资源和规划、住房和城乡建设主管部门的意见。
阶段义务
-/
def check_bf198918c95b_20 : Clause := .duty "专项规划组织编制部门在将专项规划上报审批前" "" "征求同级发展改革、自然资源和规划、住房和城乡建设主管部门的意见"
theorem rule_bf198918c95b_20 (f : Key → Fact) :
    evaluate check_bf198918c95b_20 f = .opposed ↔ Opposed check_bf198918c95b_20 f :=
  opposed_iff _ _
example : probes check_bf198918c95b_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市名泉保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a917c26c20
原文节选
第十三条（节选）　名泉保护规划公布后，任何单位和个人不得擅自变更。
阶段禁止
-/
def check_c423a8a4710f_13 : Clause := .ban "名泉保护规划公布后" "任何单位和个人" "擅自变更"
theorem rule_c423a8a4710f_13 (f : Key → Fact) :
    evaluate check_c423a8a4710f_13 f = .opposed ↔ Opposed check_c423a8a4710f_13 f :=
  opposed_iff _ _
example : probes check_c423a8a4710f_13 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《济南市名泉保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a917c26c20
原文节选
第二十七条（节选）　自然资源和规划、生态环境部门在作出规划审批和环境影响评价时，应当将名泉保护书面审查意见作为规划审批和环境影响评价的依据。
阶段义务
-/
def check_c423a8a4710f_27 : Clause := .duty "自然资源和规划、生态环境部门在作出规划审批和环境影响评价时" "" "将名泉保护书面审查意见作为规划审批和环境影响评价的依据"
theorem rule_c423a8a4710f_27 (f : Key → Fact) :
    evaluate check_c423a8a4710f_27 f = .opposed ↔ Opposed check_c423a8a4710f_27 f :=
  opposed_iff _ _
example : probes check_c423a8a4710f_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648167112235e
原文节选
第三十七条（节选）　专门委员会之间对地方性法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_c6e29f0666d5_37 : Clause := .duty "专门委员会之间对地方性法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_c6e29f0666d5_37 (f : Key → Fact) :
    evaluate check_c6e29f0666d5_37 f = .opposed ↔ Opposed check_c6e29f0666d5_37 f :=
  opposed_iff _ _
example : probes check_c6e29f0666d5_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648167112235e
原文节选
第四十六条（节选）　报请省人民代表大会常务委员会批准时，应当提交报请批准地方性法规的书面报告、地方性法规文本和草案的说明、审议结果报告等有关资料。
阶段义务
-/
def check_c6e29f0666d5_46 : Clause := .duty "报请省人民代表大会常务委员会批准时" "" "提交报请批准地方性法规的书面报告、地方性法规文本和草案的说明、审议结果报告等有关资料"
theorem rule_c6e29f0666d5_46 (f : Key → Fact) :
    evaluate check_c6e29f0666d5_46 f = .opposed ↔ Opposed check_c6e29f0666d5_46 f :=
  opposed_iff _ _
example : probes check_c6e29f0666d5_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648167112235e
原文节选
第五十条（节选）　地方性法规公布后，市人民代表大会常务委员会法制工作机构应当按照规定做好地方性法规备案的有关工作。
阶段义务
-/
def check_c6e29f0666d5_50 : Clause := .duty "地方性法规公布后" "市人民代表大会常务委员会法制工作机构" "按照规定做好地方性法规备案的有关工作"
theorem rule_c6e29f0666d5_50 (f : Key → Fact) :
    evaluate check_c6e29f0666d5_50 f = .opposed ↔ Opposed check_c6e29f0666d5_50 f :=
  opposed_iff _ _
example : probes check_c6e29f0666d5_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648167112235e
原文节选
第五十八条（节选）　立法规划和年度立法计划通过前，应当征求省人民代表大会常务委员会法制工作机构的意见。
阶段义务
-/
def check_c6e29f0666d5_58 : Clause := .duty "立法规划和年度立法计划通过前" "" "征求省人民代表大会常务委员会法制工作机构的意见"
theorem rule_c6e29f0666d5_58 (f : Key → Fact) :
    evaluate check_c6e29f0666d5_58 f = .opposed ↔ Opposed check_c6e29f0666d5_58 f :=
  opposed_iff _ _
example : probes check_c6e29f0666d5_58 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
原文节选
第十五条（节选）　村庄规划在报送审查前，应当经村民会议或者村民代表会议讨论同意。
阶段义务
-/
def check_e171b07aa5df_15 : Clause := .duty "村庄规划在报送审查前" "" "经村民会议或者村民代表会议讨论同意"
theorem rule_e171b07aa5df_15 (f : Key → Fact) :
    evaluate check_e171b07aa5df_15 f = .opposed ↔ Opposed check_e171b07aa5df_15 f :=
  opposed_iff _ _
example : probes check_e171b07aa5df_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
原文节选
第六十四条（节选）　在建设工程竣工规划核实前，建设单位应当保持公示内容的完整。
阶段义务
-/
def check_e171b07aa5df_64 : Clause := .duty "在建设工程竣工规划核实前" "建设单位" "保持公示内容的完整"
theorem rule_e171b07aa5df_64 (f : Key → Fact) :
    evaluate check_e171b07aa5df_64 f = .opposed ↔ Opposed check_e171b07aa5df_64 f :=
  opposed_iff _ _
example : probes check_e171b07aa5df_64 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a3a1f34ee3
原文节选
第十一条（节选）　城市供水设施工程竣工后，建设单位应当依法组织验收。
阶段义务
-/
def check_9af1d8333214_11 : Clause := .duty "城市供水设施工程竣工后" "建设单位" "依法组织验收"
theorem rule_9af1d8333214_11 (f : Key → Fact) :
    evaluate check_9af1d8333214_11 f = .opposed ↔ Opposed check_9af1d8333214_11 f :=
  opposed_iff _ _
example : probes check_9af1d8333214_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2431a3212
原文节选
第十三条（节选）　城市公共交通设施竣工后，交通运输主管部门应当参加验收。
阶段义务
-/
def check_480ef3e46de0_13 : Clause := .duty "城市公共交通设施竣工后" "交通运输主管部门" "参加验收"
theorem rule_480ef3e46de0_13 (f : Key → Fact) :
    evaluate check_480ef3e46de0_13 f = .opposed ↔ Opposed check_480ef3e46de0_13 f :=
  opposed_iff _ _
example : probes check_480ef3e46de0_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2431a3212
原文节选
第三十四条（节选）　遇有重大社会活动、突发事件、恶劣天气或者抢险救灾时，公交经营者应当承担人民政府的指令性任务。
阶段义务
-/
def check_480ef3e46de0_34 : Clause := .duty "遇有重大社会活动、突发事件、恶劣天气或者抢险救灾时" "公交经营者" "承担人民政府的指令性任务"
theorem rule_480ef3e46de0_34 (f : Key → Fact) :
    evaluate check_480ef3e46de0_34 f = .opposed ↔ Opposed check_480ef3e46de0_34 f :=
  opposed_iff _ _
example : probes check_480ef3e46de0_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851ead511a3
原文节选
第十六条（节选）　城市集中供热管线按照城市集中供热规划需要穿越单位、厂区或宅、院时，单位和个人应当予以配合。
阶段义务
-/
def check_85792f03d51e_16 : Clause := .duty "城市集中供热管线按照城市集中供热规划需要穿越单位、厂区或宅、院时" "单位和个人" "予以配合"
theorem rule_85792f03d51e_16 (f : Key → Fact) :
    evaluate check_85792f03d51e_16 f = .opposed ↔ Opposed check_85792f03d51e_16 f :=
  opposed_iff _ _
example : probes check_85792f03d51e_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851ead511a3
原文节选
第三十八条（节选）　规划行政主管部门在审批涉及城市集中供热设施安全的项目时，应当事先征求供热主管部门的意见。
阶段义务
-/
def check_85792f03d51e_38 : Clause := .duty "规划行政主管部门在审批涉及城市集中供热设施安全的项目时" "" "事先征求供热主管部门的意见"
theorem rule_85792f03d51e_38 (f : Key → Fact) :
    evaluate check_85792f03d51e_38 f = .opposed ↔ Opposed check_85792f03d51e_38 f :=
  opposed_iff _ _
example : probes check_85792f03d51e_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851ead511a3
原文节选
第三十九条（节选）　未经供热单位同意，任何单位和个人不得将用热管网与供热管网连接。
批准或同意等前提
-/
def check_85792f03d51e_39 : Clause := .ban "未经供热单位同意" "任何单位和个人" "将用热管网与供热管网连接"
theorem rule_85792f03d51e_39 (f : Key → Fact) :
    evaluate check_85792f03d51e_39 f = .opposed ↔ Opposed check_85792f03d51e_39 f :=
  opposed_iff _ _
example : probes check_85792f03d51e_39 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《济南市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a5c3b74ef7
原文节选
第十一条（节选）　生态环境主管部门在审批建设项目的生态环境影响报告书、生态环境影响报告表时，应当将重点大气污染物排放量控制在该建设项目所在地的重点大气污染物排放总量控制指标内。
阶段义务
-/
def check_c779bbecc27a_11 : Clause := .duty "生态环境主管部门在审批建设项目的生态环境影响报告书、生态环境影响报告表时" "" "将重点大气污染物排放量控制在该建设项目所在地的重点大气污染物排放总量控制指标内"
theorem rule_c779bbecc27a_11 (f : Key → Fact) :
    evaluate check_c779bbecc27a_11 f = .opposed ↔ Opposed check_c779bbecc27a_11 f :=
  opposed_iff _ _
example : probes check_c779bbecc27a_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市妇女权益保障若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6bab425de
原文节选
第七条（节选）　市、县（市、区）人民代表大会及其常务委员会、人民政府制定涉及妇女权益的地方性法规、规章、公共政策、经济和社会发展规划时，应当听取同级妇女联合会的意见。
阶段义务
-/
def check_579dbfe4c4c3_7 : Clause := .duty "市、县（市、区）人民代表大会及其常务委员会、人民政府制定涉及妇女权益的地方性法规、规章、公共政策、经济和社会发展规划时" "" "听取同级妇女联合会的意见"
theorem rule_579dbfe4c4c3_7 (f : Key → Fact) :
    evaluate check_579dbfe4c4c3_7 f = .opposed ↔ Opposed check_579dbfe4c4c3_7 f :=
  opposed_iff _ _
example : probes check_579dbfe4c4c3_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市妇女权益保障若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6bab425de
原文节选
第十一条（节选）　国家机关、社会团体、企业事业单位表彰各类先进时，应当重视表彰符合条件的优秀女性。
阶段义务
-/
def check_579dbfe4c4c3_11 : Clause := .duty "国家机关、社会团体、企业事业单位表彰各类先进时" "" "重视表彰符合条件的优秀女性"
theorem rule_579dbfe4c4c3_11 (f : Key → Fact) :
    evaluate check_579dbfe4c4c3_11 f = .opposed ↔ Opposed check_579dbfe4c4c3_11 f :=
  opposed_iff _ _
example : probes check_579dbfe4c4c3_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市妇女权益保障若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6bab425de
原文节选
第二十八条（节选）　有关单位或者部门在查清事实后，应当依法对实施骚扰者进行处理。
阶段义务
-/
def check_579dbfe4c4c3_28 : Clause := .duty "有关单位或者部门在查清事实后" "" "依法对实施骚扰者进行处理"
theorem rule_579dbfe4c4c3_28 (f : Key → Fact) :
    evaluate check_579dbfe4c4c3_28 f = .opposed ↔ Opposed check_579dbfe4c4c3_28 f :=
  opposed_iff _ _
example : probes check_579dbfe4c4c3_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb12472aa2
原文节选
第十三条（节选）　工会主席、副主席缺额时，应当在三个月内进行补选。
阶段义务
-/
def check_8565113714bb_13 : Clause := .duty "工会主席、副主席缺额时" "" "在三个月内进行补选"
theorem rule_8565113714bb_13 (f : Key → Fact) :
    evaluate check_8565113714bb_13 f = .opposed ↔ Opposed check_8565113714bb_13 f :=
  opposed_iff _ _
example : probes check_8565113714bb_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb12472aa2
原文节选
第十五条（节选）　工会主席、副主席任期未满时，不得随意调动其工作。
阶段禁止
-/
def check_8565113714bb_15 : Clause := .ban "工会主席、副主席任期未满时" "" "随意调动其工作"
theorem rule_8565113714bb_15 (f : Key → Fact) :
    evaluate check_8565113714bb_15 f = .opposed ↔ Opposed check_8565113714bb_15 f :=
  opposed_iff _ _
example : probes check_8565113714bb_15 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《济南市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb12472aa2
原文节选
第十九条（节选）　用人单位在拟定劳动合同条款或者制订劳动人事管理规定时，应当听取工会意见。
阶段义务
-/
def check_8565113714bb_19 : Clause := .duty "用人单位在拟定劳动合同条款或者制订劳动人事管理规定时" "" "听取工会意见"
theorem rule_8565113714bb_19 (f : Key → Fact) :
    evaluate check_8565113714bb_19 f = .opposed ↔ Opposed check_8565113714bb_19 f :=
  opposed_iff _ _
example : probes check_8565113714bb_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e1d922ea
原文节选
第十五条（节选）　新建、改建、扩建市政设施建设项目竣工验收合格后，建设单位应当向市政设施主管部门备案。
阶段义务
-/
def check_1d68ba7b3e30_15 : Clause := .duty "新建、改建、扩建市政设施建设项目竣工验收合格后" "建设单位" "向市政设施主管部门备案"
theorem rule_1d68ba7b3e30_15 (f : Key → Fact) :
    evaluate check_1d68ba7b3e30_15 f = .opposed ↔ Opposed check_1d68ba7b3e30_15 f :=
  opposed_iff _ _
example : probes check_1d68ba7b3e30_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e1d922ea
原文节选
第十八条（节选）　市政设施建设项目验收合格后，应当向市政设施主管部门办理移交手续。
阶段义务
-/
def check_1d68ba7b3e30_18 : Clause := .duty "市政设施建设项目验收合格后" "" "向市政设施主管部门办理移交手续"
theorem rule_1d68ba7b3e30_18 (f : Key → Fact) :
    evaluate check_1d68ba7b3e30_18 f = .opposed ↔ Opposed check_1d68ba7b3e30_18 f :=
  opposed_iff _ _
example : probes check_1d68ba7b3e30_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e1d922ea
原文节选
第二十一条（节选）　对市政设施以及依附于市政设施的管道（沟）、杆线、监控设备、指示标识等设施进行维修时，应当设置警示标志和施工公示牌。
阶段义务
-/
def check_1d68ba7b3e30_21 : Clause := .duty "对市政设施以及依附于市政设施的管道（沟）、杆线、监控设备、指示标识等设施进行维修时" "" "设置警示标志和施工公示牌"
theorem rule_1d68ba7b3e30_21 (f : Key → Fact) :
    evaluate check_1d68ba7b3e30_21 f = .opposed ↔ Opposed check_1d68ba7b3e30_21 f :=
  opposed_iff _ _
example : probes check_1d68ba7b3e30_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df9ef91e7d
原文节选
第二十一条（节选）　志愿者在从事志愿服务活动时，应当佩带志愿者标志。
阶段义务
-/
def check_11dc18d790f9_21 : Clause := .duty "志愿者在从事志愿服务活动时" "" "佩带志愿者标志"
theorem rule_11dc18d790f9_21 (f : Key → Fact) :
    evaluate check_11dc18d790f9_21 f = .opposed ↔ Opposed check_11dc18d790f9_21 f :=
  opposed_iff _ _
example : probes check_11dc18d790f9_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f79253265156
原文节选
第四十二条（节选）　网信、公安等部门发现数据安全缺陷、漏洞等风险时，应当督促其立即采取补救措施。
阶段义务
-/
def check_bc4d8377eac5_42 : Clause := .duty "网信、公安等部门发现数据安全缺陷、漏洞等风险时" "" "督促其立即采取补救措施"
theorem rule_bc4d8377eac5_42 (f : Key → Fact) :
    evaluate check_bc4d8377eac5_42 f = .opposed ↔ Opposed check_bc4d8377eac5_42 f :=
  opposed_iff _ _
example : probes check_bc4d8377eac5_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016975d9fdb75c6c
原文节选
第十四条（节选）　在帮助人与受助人产生纠纷时，有关单位应当为帮助人提供法律服务。
阶段义务
-/
def check_4a785150e67e_14 : Clause := .duty "在帮助人与受助人产生纠纷时" "有关单位" "为帮助人提供法律服务"
theorem rule_4a785150e67e_14 (f : Key → Fact) :
    evaluate check_4a785150e67e_14 f = .opposed ↔ Opposed check_4a785150e67e_14 f :=
  opposed_iff _ _
example : probes check_4a785150e67e_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0ffcf9ff4f7d
原文节选
第十四条（节选）　有关部门在审批或者核准旅游资源开发项目时，应当征求同级文化和旅游主管部门的意见。
阶段义务
-/
def check_ea6bed7598ef_14 : Clause := .duty "有关部门在审批或者核准旅游资源开发项目时" "" "征求同级文化和旅游主管部门的意见"
theorem rule_ea6bed7598ef_14 (f : Key → Fact) :
    evaluate check_ea6bed7598ef_14 f = .opposed ↔ Opposed check_ea6bed7598ef_14 f :=
  opposed_iff _ _
example : probes check_ea6bed7598ef_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a78a2a4f03
原文节选
第二十一条（节选）　生态环境主管部门进行监督抽测时，任何单位和个人不得拒绝、阻挠。
阶段禁止
-/
def check_e93ddb2ef599_21 : Clause := .ban "生态环境主管部门进行监督抽测时" "任何单位和个人" "拒绝、阻挠"
theorem rule_e93ddb2ef599_21 (f : Key → Fact) :
    evaluate check_e93ddb2ef599_21 f = .opposed ↔ Opposed check_e93ddb2ef599_21 f :=
  opposed_iff _ _
example : probes check_e93ddb2ef599_21 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《济南市村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea5a6129d4
原文节选
第三十六条（节选）　财会人员离任时，应当在民主理财小组的监督下办理交接手续。
阶段义务
-/
def check_d3bbc6e4d1fc_36 : Clause := .duty "财会人员离任时" "" "在民主理财小组的监督下办理交接手续"
theorem rule_d3bbc6e4d1fc_36 (f : Key → Fact) :
    evaluate check_d3bbc6e4d1fc_36 f = .opposed ↔ Opposed check_d3bbc6e4d1fc_36 f :=
  opposed_iff _ _
example : probes check_d3bbc6e4d1fc_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市档案管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3a9a433a9
原文节选
第五条（节选）　档案工作人员工作变动时，应当对所保管的档案按照规定办理移交手续。
阶段义务
-/
def check_ccc88742b8a6_5 : Clause := .duty "档案工作人员工作变动时" "" "对所保管的档案按照规定办理移交手续"
theorem rule_ccc88742b8a6_5 (f : Key → Fact) :
    evaluate check_ccc88742b8a6_5 f = .opposed ↔ Opposed check_ccc88742b8a6_5 f :=
  opposed_iff _ _
example : probes check_ccc88742b8a6_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市档案管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3a9a433a9
原文节选
第七条（节选）　建设工程竣工验收时，验收主管单位应当通知市档案行政管理部门和城市建设档案机构共同参与对建设项目档案的验收。
阶段义务
-/
def check_ccc88742b8a6_7 : Clause := .duty "建设工程竣工验收时" "验收主管单位" "通知市档案行政管理部门和城市建设档案机构共同参与对建设项目档案的验收"
theorem rule_ccc88742b8a6_7 (f : Key → Fact) :
    evaluate check_ccc88742b8a6_7 f = .opposed ↔ Opposed check_ccc88742b8a6_7 f :=
  opposed_iff _ _
example : probes check_ccc88742b8a6_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市森林资源保护管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612856892015df
原文节选
第三十一条（节选）　采伐更新造林任务完成后，林业主管部门应当对更新造林面积和质量进行检查验收。
阶段义务
-/
def check_600cb1eb0c98_31 : Clause := .duty "采伐更新造林任务完成后" "林业主管部门" "对更新造林面积和质量进行检查验收"
theorem rule_600cb1eb0c98_31 (f : Key → Fact) :
    evaluate check_600cb1eb0c98_31 f = .opposed ↔ Opposed check_600cb1eb0c98_31 f :=
  opposed_iff _ _
example : probes check_600cb1eb0c98_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02342f6b77467
原文节选
第三十一条（节选）　镇人民政府、街道办事处、居民委员会、村民委员会在收到当地气象台站发布的气象灾害预警信息后，应当利用微信、短信、广播、高音喇叭、鸣锣吹哨、上门告知等多种方式及时传播。
阶段义务
-/
def check_556720ee47d8_31 : Clause := .duty "镇人民政府、街道办事处、居民委员会、村民委员会在收到当地气象台站发布的气象灾害预警信息后" "" "利用微信、短信、广播、高音喇叭、鸣锣吹哨、上门告知等多种方式及时传播"
theorem rule_556720ee47d8_31 (f : Key → Fact) :
    evaluate check_556720ee47d8_31 f = .opposed ↔ Opposed check_556720ee47d8_31 f :=
  opposed_iff _ _
example : probes check_556720ee47d8_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市水土保持条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163c8bdcdfe6c77
原文节选
第三十条（节选）　水行政执法人员依法履行监督检查职责时，应当出示执法证件。
阶段义务
-/
def check_3c9b7394c1ce_30 : Clause := .duty "水行政执法人员依法履行监督检查职责时" "" "出示执法证件"
theorem rule_3c9b7394c1ce_30 (f : Key → Fact) :
    evaluate check_3c9b7394c1ce_30 f = .opposed ↔ Opposed check_3c9b7394c1ce_30 f :=
  opposed_iff _ _
example : probes check_3c9b7394c1ce_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市水土保持管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f227cac580694
原文节选
第十八条（节选）　工程竣工验收时，必须有水行政主管部门参加验收水土保持设施。
阶段义务
-/
def check_6dd2040e348e_18 : Clause := .duty "工程竣工验收时" "" "有水行政主管部门参加验收水土保持设施"
theorem rule_6dd2040e348e_18 (f : Key → Fact) :
    evaluate check_6dd2040e348e_18 f = .opposed ↔ Opposed check_6dd2040e348e_18 f :=
  opposed_iff _ _
example : probes check_6dd2040e348e_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d545ab1448
原文节选
第九条（节选）　规划建设城市道路时，应当按照国家有关技术规范同步设计市政燃气管网管位。
阶段义务
-/
def check_828f9557fba9_9 : Clause := .duty "规划建设城市道路时" "" "按照国家有关技术规范同步设计市政燃气管网管位"
theorem rule_828f9557fba9_9 (f : Key → Fact) :
    evaluate check_828f9557fba9_9 f = .opposed ↔ Opposed check_828f9557fba9_9 f :=
  opposed_iff _ _
example : probes check_828f9557fba9_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d545ab1448
原文节选
第二十七条（节选）　用户支付所欠费用后，燃气经营企业应当及时恢复供气。
阶段义务
-/
def check_828f9557fba9_27 : Clause := .duty "用户支付所欠费用后" "燃气经营企业" "及时恢复供气"
theorem rule_828f9557fba9_27 (f : Key → Fact) :
    evaluate check_828f9557fba9_27 f = .opposed ↔ Opposed check_828f9557fba9_27 f :=
  opposed_iff _ _
example : probes check_828f9557fba9_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d545ab1448
原文节选
第四十一条（节选）　城管执法部门依法查处违法行为时，燃气主管部门应当为其提供技术支持。
阶段义务
-/
def check_828f9557fba9_41 : Clause := .duty "城管执法部门依法查处违法行为时" "燃气主管部门" "为其提供技术支持"
theorem rule_828f9557fba9_41 (f : Key → Fact) :
    evaluate check_828f9557fba9_41 f = .opposed ↔ Opposed check_828f9557fba9_41 f :=
  opposed_iff _ _
example : probes check_828f9557fba9_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市电力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a3883091f
原文节选
第六十条（节选）　电力突发事件发生后，电力企业应当按照国家有关规定立即向县（市、区）人民政府和电力监管机构及其他有关部门报告。
阶段义务
-/
def check_65a54c721f6f_60 : Clause := .duty "电力突发事件发生后" "电力企业" "按照国家有关规定立即向县（市、区）人民政府和电力监管机构及其他有关部门报告"
theorem rule_65a54c721f6f_60 (f : Key → Fact) :
    evaluate check_65a54c721f6f_60 f = .opposed ↔ Opposed check_65a54c721f6f_60 f :=
  opposed_iff _ _
example : probes check_65a54c721f6f_60 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市电动自行车消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f5093f237c45
原文节选
第九条（节选）　在核算服务费价格时，应当从生产经营成本中扣除财政补贴建设资金。
阶段义务
-/
def check_34e99ad760b3_9 : Clause := .duty "在核算服务费价格时" "" "从生产经营成本中扣除财政补贴建设资金"
theorem rule_34e99ad760b3_9 (f : Key → Fact) :
    evaluate check_34e99ad760b3_9 f = .opposed ↔ Opposed check_34e99ad760b3_9 f :=
  opposed_iff _ _
example : probes check_34e99ad760b3_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019513084da4681f
原文节选
第三十五条（节选）　公安机关办理治安案件、道路交通事故损害赔偿等案件时，应当加强与人民调解的衔接联动。
阶段义务
-/
def check_dab875d950e5_35 : Clause := .duty "公安机关办理治安案件、道路交通事故损害赔偿等案件时" "" "加强与人民调解的衔接联动"
theorem rule_dab875d950e5_35 (f : Key → Fact) :
    evaluate check_dab875d950e5_35 f = .opposed ↔ Opposed check_dab875d950e5_35 f :=
  opposed_iff _ _
example : probes check_dab875d950e5_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市禁止燃放烟花爆竹的规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169760bec805e96
原文节选
第八条（节选）　重污染天气期间，本市行政区域内任何单位和个人不得燃放烟花爆竹、举办焰火晚会以及其他大型焰火燃放活动。
阶段禁止
-/
def check_ce7f697be9e7_8 : Clause := .ban "重污染天气期间" "本市行政区域内任何单位和个人" "燃放烟花爆竹、举办焰火晚会以及其他大型焰火燃放活动"
theorem rule_ce7f697be9e7_8 (f : Key → Fact) :
    evaluate check_ce7f697be9e7_8 f = .opposed ↔ Opposed check_ce7f697be9e7_8 f :=
  opposed_iff _ _
example : probes check_ce7f697be9e7_8 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《济南市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a3f2d5f242b
原文节选
第二十六条（节选）　镇人民政府在编制村庄规划时，应当科学布局乡村绿化用地。
阶段义务
-/
def check_d875caf8823f_26 : Clause := .duty "镇人民政府在编制村庄规划时" "" "科学布局乡村绿化用地"
theorem rule_d875caf8823f_26 (f : Key → Fact) :
    evaluate check_d875caf8823f_26 f = .opposed ↔ Opposed check_d875caf8823f_26 f :=
  opposed_iff _ _
example : probes check_d875caf8823f_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市职业技能鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284001357f7d
原文节选
第二十九条（节选）　劳动行政部门进行行政处罚时，应当按照《中华人民共和国行政处罚法》的有关规定执行。
阶段义务
-/
def check_55e8a2cee520_29 : Clause := .duty "劳动行政部门进行行政处罚时" "" "按照《中华人民共和国行政处罚法》的有关规定执行"
theorem rule_55e8a2cee520_29 (f : Key → Fact) :
    evaluate check_55e8a2cee520_29 f = .opposed ↔ Opposed check_55e8a2cee520_29 f :=
  opposed_iff _ _
example : probes check_55e8a2cee520_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市行政审批与监督管理协同联动规定》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f48aacb1113
原文节选
第九条（节选）　行政审批服务部门、监督管理部门以及上级主管部门进行工作安排、业务培训等涉及行政审批、监督管理职责时，应当通知相关方参加。
阶段义务
-/
def check_a9954c042f91_9 : Clause := .duty "行政审批服务部门、监督管理部门以及上级主管部门进行工作安排、业务培训等涉及行政审批、监督管理职责时" "" "通知相关方参加"
theorem rule_a9954c042f91_9 (f : Key → Fact) :
    evaluate check_a9954c042f91_9 f = .opposed ↔ Opposed check_a9954c042f91_9 f :=
  opposed_iff _ _
example : probes check_a9954c042f91_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1f7fa20e7
原文节选
第二十六条（节选）　遇有交通警察及依法协助指挥交通的人员现场指挥时，应当按照指挥通行。
阶段义务
-/
def check_4e3e1f2a03cc_26 : Clause := .duty "遇有交通警察及依法协助指挥交通的人员现场指挥时" "" "按照指挥通行"
theorem rule_4e3e1f2a03cc_26 (f : Key → Fact) :
    evaluate check_4e3e1f2a03cc_26 f = .opposed ↔ Opposed check_4e3e1f2a03cc_26 f :=
  opposed_iff _ _
example : probes check_4e3e1f2a03cc_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1f7fa20e7
原文节选
第三十条（节选）　机动车行经学校、医院、车站等公共场所出入口时，应当减速慢行、避让行人。
阶段义务
-/
def check_4e3e1f2a03cc_30 : Clause := .duty "机动车行经学校、医院、车站等公共场所出入口时" "" "减速慢行、避让行人"
theorem rule_4e3e1f2a03cc_30 (f : Key → Fact) :
    evaluate check_4e3e1f2a03cc_30 f = .opposed ↔ Opposed check_4e3e1f2a03cc_30 f :=
  opposed_iff _ _
example : probes check_4e3e1f2a03cc_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1f7fa20e7
原文节选
第五十六条（节选）　公安机关交通管理部门及其交通警察执行职务时，应当加强道路交通安全法律、法规的宣传。
阶段义务
-/
def check_4e3e1f2a03cc_56 : Clause := .duty "公安机关交通管理部门及其交通警察执行职务时" "" "加强道路交通安全法律、法规的宣传"
theorem rule_4e3e1f2a03cc_56 (f : Key → Fact) :
    evaluate check_4e3e1f2a03cc_56 f = .opposed ↔ Opposed check_4e3e1f2a03cc_56 f :=
  opposed_iff _ _
example : probes check_4e3e1f2a03cc_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e65c70257e
原文节选
第四十四条（节选）　地震灾害发生后，市、县（市、区）人民政府应当依法立即启动地震应急预案。
阶段义务
-/
def check_6130f85cc416_44 : Clause := .duty "地震灾害发生后" "市、县（市、区）人民政府" "依法立即启动地震应急预案"
theorem rule_6130f85cc416_44 (f : Key → Fact) :
    evaluate check_6130f85cc416_44 f = .opposed ↔ Opposed check_6130f85cc416_44 f :=
  opposed_iff _ _
example : probes check_6130f85cc416_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b6bc0ca0458d
原文节选
第十四条（节选）　市卫生健康行政部门接到报告后，应当采取必要措施确保该区域的院前医疗急救服务不受影响。
阶段义务
-/
def check_cbf5d8cc7190_14 : Clause := .duty "市卫生健康行政部门接到报告后" "" "采取必要措施确保该区域的院前医疗急救服务不受影响"
theorem rule_cbf5d8cc7190_14 (f : Key → Fact) :
    evaluate check_cbf5d8cc7190_14 f = .opposed ↔ Opposed check_cbf5d8cc7190_14 f :=
  opposed_iff _ _
example : probes check_cbf5d8cc7190_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b6bc0ca0458d
原文节选
第二十八条（节选）　急救站接到市急救中心调度指令后，应当在三分钟内按照调度指令派出急救车。
阶段义务
-/
def check_cbf5d8cc7190_28 : Clause := .duty "急救站接到市急救中心调度指令后" "" "在三分钟内按照调度指令派出急救车"
theorem rule_cbf5d8cc7190_28 (f : Key → Fact) :
    evaluate check_cbf5d8cc7190_28 f = .opposed ↔ Opposed check_cbf5d8cc7190_28 f :=
  opposed_iff _ _
example : probes check_cbf5d8cc7190_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济南高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e6a922ee
原文节选
第五十六条（节选）　对高新区的企业和其他市场主体实施行政执法检查时，执法人员应当出具由本机关主要负责人签署的检查通知书。
阶段义务
-/
def check_83f3af86cb9d_56 : Clause := .duty "对高新区的企业和其他市场主体实施行政执法检查时" "执法人员" "出具由本机关主要负责人签署的检查通知书"
theorem rule_83f3af86cb9d_56 (f : Key → Fact) :
    evaluate check_83f3af86cb9d_56 f = .opposed ↔ Opposed check_83f3af86cb9d_56 f :=
  opposed_iff _ _
example : probes check_83f3af86cb9d_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
