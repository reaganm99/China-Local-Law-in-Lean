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

/- 《鞍山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b3fa230b590a
原文节选
第十七条（节选）　年度立法计划正式确定前，应当与省人民代表大会有关专门委员会和常务委员会有关工作机构沟通并征求意见。
阶段义务
-/
def check_f9df89fcc933_17 : Clause := .duty "年度立法计划正式确定前" "" "与省人民代表大会有关专门委员会和常务委员会有关工作机构沟通并征求意见"
theorem rule_f9df89fcc933_17 (f : Key → Fact) :
    evaluate check_f9df89fcc933_17 f = .opposed ↔ Opposed check_f9df89fcc933_17 f :=
  opposed_iff _ _
example : probes check_f9df89fcc933_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鞍山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b3fa230b590a
原文节选
第四十一条（节选）　常务委员会会议审议地方性法规案时，应当邀请有关的市人民代表大会代表列席会议。
阶段义务
-/
def check_f9df89fcc933_41 : Clause := .duty "常务委员会会议审议地方性法规案时" "" "邀请有关的市人民代表大会代表列席会议"
theorem rule_f9df89fcc933_41 (f : Key → Fact) :
    evaluate check_f9df89fcc933_41 f = .opposed ↔ Opposed check_f9df89fcc933_41 f :=
  opposed_iff _ _
example : probes check_f9df89fcc933_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鞍山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b3fa230b590a
原文节选
第四十七条（节选）　专门委员会之间对地方性法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_f9df89fcc933_47 : Clause := .duty "专门委员会之间对地方性法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_f9df89fcc933_47 (f : Key → Fact) :
    evaluate check_f9df89fcc933_47 f = .opposed ↔ Opposed check_f9df89fcc933_47 f :=
  opposed_iff _ _
example : probes check_f9df89fcc933_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鞍山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3627c0cc33f3
原文节选
第三十一条（节选）　在办理政务服务、公用事业服务事项时，应当优先应用政务共享数据。
阶段义务
-/
def check_0935029951d5_31 : Clause := .duty "在办理政务服务、公用事业服务事项时" "" "优先应用政务共享数据"
theorem rule_0935029951d5_31 (f : Key → Fact) :
    evaluate check_0935029951d5_31 f = .opposed ↔ Opposed check_0935029951d5_31 f :=
  opposed_iff _ _
example : probes check_0935029951d5_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鞍山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3627c0cc33f3
原文节选
第四十一条（节选）　市场主体合法权益受到损害时，司法行政等有关部门、单位应当依法提供法律维权服务。
阶段义务
-/
def check_0935029951d5_41 : Clause := .duty "市场主体合法权益受到损害时" "司法行政等有关部门、单位" "依法提供法律维权服务"
theorem rule_0935029951d5_41 (f : Key → Fact) :
    evaluate check_0935029951d5_41 f = .opposed ↔ Opposed check_0935029951d5_41 f :=
  opposed_iff _ _
example : probes check_0935029951d5_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鞍山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3627c0cc33f3
原文节选
第五十二条（节选）　市、县人民政府及其有关部门在招商引资过程中，不得作出违背现行法律、法规、规章以及不能落实或者超出本级人民政府职权职能范围的政策承诺。
阶段禁止
-/
def check_0935029951d5_52 : Clause := .ban "市、县人民政府及其有关部门在招商引资过程中" "" "作出违背现行法律、法规、规章以及不能落实或者超出本级人民政府职权职能范围的政策承诺"
theorem rule_0935029951d5_52 (f : Key → Fact) :
    evaluate check_0935029951d5_52 f = .opposed ↔ Opposed check_0935029951d5_52 f :=
  opposed_iff _ _
example : probes check_0935029951d5_52 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《鞍山市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dff0c1b80c31
原文节选
第十八条（节选）　自然资源主管部门在组织编制城乡建设控制性详细规划时，应当保护古树名木的生长环境和风貌。
阶段义务
-/
def check_9f8125b16bc6_18 : Clause := .duty "自然资源主管部门在组织编制城乡建设控制性详细规划时" "" "保护古树名木的生长环境和风貌"
theorem rule_9f8125b16bc6_18 (f : Key → Fact) :
    evaluate check_9f8125b16bc6_18 f = .opposed ↔ Opposed check_9f8125b16bc6_18 f :=
  opposed_iff _ _
example : probes check_9f8125b16bc6_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鞍山市地方铁路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf85926d21f71
原文节选
第六条（节选）　新建、改建、扩建铁路专用线时，市交通运输主管部门和铁路运输部门应当参与设计方案的审定工作。
阶段义务
-/
def check_cb0a7a86f671_6 : Clause := .duty "新建、改建、扩建铁路专用线时" "市交通运输主管部门和铁路运输部门" "参与设计方案的审定工作"
theorem rule_cb0a7a86f671_6 (f : Key → Fact) :
    evaluate check_cb0a7a86f671_6 f = .opposed ↔ Opposed check_cb0a7a86f671_6 f :=
  opposed_iff _ _
example : probes check_cb0a7a86f671_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鞍山市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900a50b5f40f43
原文节选
第十一条（节选）　未经市人民政府批准，供热单位不得推迟供热或者提前停热。
批准或同意等前提
-/
def check_320040013689_11 : Clause := .ban "未经市人民政府批准" "供热单位" "推迟供热或者提前停热"
theorem rule_320040013689_11 (f : Key → Fact) :
    evaluate check_320040013689_11 f = .opposed ↔ Opposed check_320040013689_11 f :=
  opposed_iff _ _
example : probes check_320040013689_11 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《鞍山市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900a50b5f40f43
原文节选
第十三条（节选）　在作出定价决定后，应当通过政府网站、新闻媒体向社会公布定价决定和对听证会参加人主要意见采纳情况及理由。
阶段义务
-/
def check_320040013689_13 : Clause := .duty "在作出定价决定后" "" "通过政府网站、新闻媒体向社会公布定价决定和对听证会参加人主要意见采纳情况及理由"
theorem rule_320040013689_13 (f : Key → Fact) :
    evaluate check_320040013689_13 f = .opposed ↔ Opposed check_320040013689_13 f :=
  opposed_iff _ _
example : probes check_320040013689_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鞍山市城市道路挖掘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019baafd172609c2
原文节选
第六条（节选）　制定城市道路年度建设计划时，应当提前告知相关管线行业主管部门和管线单位。
阶段义务
-/
def check_b94fc1686d07_6 : Clause := .duty "制定城市道路年度建设计划时" "" "提前告知相关管线行业主管部门和管线单位"
theorem rule_b94fc1686d07_6 (f : Key → Fact) :
    evaluate check_b94fc1686d07_6 f = .opposed ↔ Opposed check_b94fc1686d07_6 f :=
  opposed_iff _ _
example : probes check_b94fc1686d07_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鞍山市城市道路挖掘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019baafd172609c2
原文节选
第十五条（节选）　市政管理部门在接到通知后，应当派人前往施工现场进行监督、指导。
阶段义务
-/
def check_b94fc1686d07_15 : Clause := .duty "市政管理部门在接到通知后" "" "派人前往施工现场进行监督、指导"
theorem rule_b94fc1686d07_15 (f : Key → Fact) :
    evaluate check_b94fc1686d07_15 f = .opposed ↔ Opposed check_b94fc1686d07_15 f :=
  opposed_iff _ _
example : probes check_b94fc1686d07_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鞍山市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179caf1c98c11b0
原文节选
第四十条（节选）　安全检查人员进行检查时，应当主动出示有效证件。
阶段义务
-/
def check_8474f0cee302_40 : Clause := .duty "安全检查人员进行检查时" "" "主动出示有效证件"
theorem rule_8474f0cee302_40 (f : Key → Fact) :
    evaluate check_8474f0cee302_40 f = .opposed ↔ Opposed check_8474f0cee302_40 f :=
  opposed_iff _ _
example : probes check_8474f0cee302_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鞍山市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168833c2caf18c9
原文节选
第十二条（节选）　城乡规划行政主管部门在核发相关规划许可时，应当按照绿地系统规划、控制性详细规划和国家、省有关规范标准确定建设项目附属绿化用地。
阶段义务
-/
def check_b6151985deb4_12 : Clause := .duty "城乡规划行政主管部门在核发相关规划许可时" "" "按照绿地系统规划、控制性详细规划和国家、省有关规范标准确定建设项目附属绿化用地"
theorem rule_b6151985deb4_12 (f : Key → Fact) :
    evaluate check_b6151985deb4_12 f = .opposed ↔ Opposed check_b6151985deb4_12 f :=
  opposed_iff _ _
example : probes check_b6151985deb4_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鞍山市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168833c2caf18c9
原文节选
第十四条（节选）　设计方案确需改变时，应当经原批准机关审批。
阶段义务
-/
def check_b6151985deb4_14 : Clause := .duty "设计方案确需改变时" "" "经原批准机关审批"
theorem rule_b6151985deb4_14 (f : Key → Fact) :
    evaluate check_b6151985deb4_14 f = .opposed ↔ Opposed check_b6151985deb4_14 f :=
  opposed_iff _ _
example : probes check_b6151985deb4_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鞍山市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c55214eb0488
原文节选
第二十六条（节选）　修缮、改造时，市、县（市）区工业和信息化主管部门、文物行政主管部门应当给予指导。
阶段义务
-/
def check_217b2e9e0490_26 : Clause := .duty "修缮、改造时" "市、县（市）区工业和信息化主管部门、文物行政主管部门" "给予指导"
theorem rule_217b2e9e0490_26 (f : Key → Fact) :
    evaluate check_217b2e9e0490_26 f = .opposed ↔ Opposed check_217b2e9e0490_26 f :=
  opposed_iff _ _
example : probes check_217b2e9e0490_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鞍山市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c55214eb0488
原文节选
第二十七条（节选）　工业和信息化主管部门和文物行政主管部门接到报告后，应当及时依法依规处理。
阶段义务
-/
def check_217b2e9e0490_27 : Clause := .duty "工业和信息化主管部门和文物行政主管部门接到报告后" "" "及时依法依规处理"
theorem rule_217b2e9e0490_27 (f : Key → Fact) :
    evaluate check_217b2e9e0490_27 f = .opposed ↔ Opposed check_217b2e9e0490_27 f :=
  opposed_iff _ _
example : probes check_217b2e9e0490_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鞍山市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172980eed381208
原文节选
第二十三条（节选）　志愿服务组织和志愿者在参加突发事件志愿服务活动时，应当接受当地人民政府或者其指定的志愿服务组织的统一指挥、安排和管理。
阶段义务
-/
def check_984b0df7da74_23 : Clause := .duty "志愿服务组织和志愿者在参加突发事件志愿服务活动时" "" "接受当地人民政府或者其指定的志愿服务组织的统一指挥、安排和管理"
theorem rule_984b0df7da74_23 (f : Key → Fact) :
    evaluate check_984b0df7da74_23 f = .opposed ↔ Opposed check_984b0df7da74_23 f :=
  opposed_iff _ _
example : probes check_984b0df7da74_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鞍山市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172980eed381208
原文节选
第二十五条（节选）　在志愿服务过程中，志愿服务组织应当为其指派的志愿者提供必要的物资、安全和卫生保障。
阶段义务
-/
def check_984b0df7da74_25 : Clause := .duty "在志愿服务过程中" "志愿服务组织" "为其指派的志愿者提供必要的物资、安全和卫生保障"
theorem rule_984b0df7da74_25 (f : Key → Fact) :
    evaluate check_984b0df7da74_25 f = .opposed ↔ Opposed check_984b0df7da74_25 f :=
  opposed_iff _ _
example : probes check_984b0df7da74_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鞍山市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0c2bb0fbc1759
原文节选
第二十条（节选）　重污染天气黄色预警等级以上期间，市、县（市）区人民政府应当采取责令有关企业停止工地土石方作业、建（构）筑物拆除施工作业等应对措施。
阶段义务
-/
def check_d40a66d9fc36_20 : Clause := .duty "重污染天气黄色预警等级以上期间" "市、县（市）区人民政府" "采取责令有关企业停止工地土石方作业、建（构）筑物拆除施工作业等应对措施"
theorem rule_d40a66d9fc36_20 (f : Key → Fact) :
    evaluate check_d40a66d9fc36_20 f = .opposed ↔ Opposed check_d40a66d9fc36_20 f :=
  opposed_iff _ _
example : probes check_d40a66d9fc36_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鞍山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8bb4d9c1212
原文节选
第三十四条（节选）　在物业服务合同解除或者终止前，原物业服务企业不得擅自撤离物业管理区域、停止物业服务。
阶段禁止
-/
def check_88c5a80c8c16_34 : Clause := .ban "在物业服务合同解除或者终止前" "原物业服务企业" "擅自撤离物业管理区域、停止物业服务"
theorem rule_88c5a80c8c16_34 (f : Key → Fact) :
    evaluate check_88c5a80c8c16_34 f = .opposed ↔ Opposed check_88c5a80c8c16_34 f :=
  opposed_iff _ _
example : probes check_88c5a80c8c16_34 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《鞍山高新技术产业开发区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128592929188b
原文节选
第十四条（节选）　市政府有关行政管理部门对高新区的企业和其他市场主体实施行政执法检查时，执法人员应当出具由本机关负责人签署的检查通知书。
阶段义务
-/
def check_6d29969ce931_14 : Clause := .duty "市政府有关行政管理部门对高新区的企业和其他市场主体实施行政执法检查时" "执法人员" "出具由本机关负责人签署的检查通知书"
theorem rule_6d29969ce931_14 (f : Key → Fact) :
    evaluate check_6d29969ce931_14 f = .opposed ↔ Opposed check_6d29969ce931_14 f :=
  opposed_iff _ _
example : probes check_6d29969ce931_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
