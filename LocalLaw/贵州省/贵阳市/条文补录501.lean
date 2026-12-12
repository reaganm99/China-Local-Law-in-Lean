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

/- 《贵阳市促进旅游业发展办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d20e047661
原文节选
第九条（节选）　县级以上人民政府有关主管部门在确定、实施项目时，应当兼顾旅游功能和相关基础设施建设。
阶段义务
-/
def check_fbcf66140d21_9 : Clause := .duty "县级以上人民政府有关主管部门在确定、实施项目时" "" "兼顾旅游功能和相关基础设施建设"
theorem rule_fbcf66140d21_9 (f : Key → Fact) :
    evaluate check_fbcf66140d21_9 f = .opposed ↔ Opposed check_fbcf66140d21_9 f :=
  opposed_iff _ _
example : probes check_fbcf66140d21_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市保护中学小学教育用地规定》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d122e0797a
原文节选
第八条（节选）　企业事业单位分离自办中学、小学时，应当将原有教育用地使用权完整无偿移交同级教育行政主管部门。
阶段义务
-/
def check_787828abf0e3_8 : Clause := .duty "企业事业单位分离自办中学、小学时" "" "将原有教育用地使用权完整无偿移交同级教育行政主管部门"
theorem rule_787828abf0e3_8 (f : Key → Fact) :
    evaluate check_787828abf0e3_8 f = .opposed ↔ Opposed check_787828abf0e3_8 f :=
  opposed_iff _ _
example : probes check_787828abf0e3_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b871f65c75c0d
原文节选
第十五条（节选）　农村公路养护施工影响车辆、行人通行时，养护作业单位应当在施工路段两端设置明显的施工标志。
阶段义务
-/
def check_a64842f22181_15 : Clause := .duty "农村公路养护施工影响车辆、行人通行时" "养护作业单位" "在施工路段两端设置明显的施工标志"
theorem rule_a64842f22181_15 (f : Key → Fact) :
    evaluate check_a64842f22181_15 f = .opposed ↔ Opposed check_a64842f22181_15 f :=
  opposed_iff _ _
example : probes check_a64842f22181_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06560c71f0f0d
原文节选
第二十一条（节选）　各级人民政府、有关部门开展农村文明单位、文明村寨、文明家庭等评选活动时，应当将农村生活垃圾治理实施情况纳入评选条件。
阶段义务
-/
def check_5d5472d2cef0_21 : Clause := .duty "各级人民政府、有关部门开展农村文明单位、文明村寨、文明家庭等评选活动时" "" "将农村生活垃圾治理实施情况纳入评选条件"
theorem rule_5d5472d2cef0_21 (f : Key → Fact) :
    evaluate check_5d5472d2cef0_21 f = .opposed ↔ Opposed check_5d5472d2cef0_21 f :=
  opposed_iff _ _
example : probes check_5d5472d2cef0_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d277db766c
原文节选
第二十五条（节选）　用人单位接受劳动保障主管部门调查拖欠工资案件时，应当在规定期限内提供工资支付凭证等证据。
阶段义务
-/
def check_5978dd261ea6_25 : Clause := .duty "用人单位接受劳动保障主管部门调查拖欠工资案件时" "" "在规定期限内提供工资支付凭证等证据"
theorem rule_5978dd261ea6_25 (f : Key → Fact) :
    evaluate check_5978dd261ea6_25 f = .opposed ↔ Opposed check_5978dd261ea6_25 f :=
  opposed_iff _ _
example : probes check_5978dd261ea6_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784451609e6320
原文节选
第十八条（节选）　急救网络医疗机构接到调度指令后，应当在3分钟内派出急救车辆和医疗急救人员执行急救任务。
阶段义务
-/
def check_6f5108229b78_18 : Clause := .duty "急救网络医疗机构接到调度指令后" "" "在3分钟内派出急救车辆和医疗急救人员执行急救任务"
theorem rule_6f5108229b78_18 (f : Key → Fact) :
    evaluate check_6f5108229b78_18 f = .opposed ↔ Opposed check_6f5108229b78_18 f :=
  opposed_iff _ _
example : probes check_6f5108229b78_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784451609e6320
原文节选
第二十一条（节选）　急救网络医疗机构接到抢救患者相关信息后，应当立即做好救治准备。
阶段义务
-/
def check_6f5108229b78_21 : Clause := .duty "急救网络医疗机构接到抢救患者相关信息后" "" "立即做好救治准备"
theorem rule_6f5108229b78_21 (f : Key → Fact) :
    evaluate check_6f5108229b78_21 f = .opposed ↔ Opposed check_6f5108229b78_21 f :=
  opposed_iff _ _
example : probes check_6f5108229b78_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市南明河保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a8dd278ae29ee
原文节选
第二十八条（节选）　县级以上人民政府每年向本级人民代表大会或者其常务委员会报告环境状况和环境保护目标完成情况时，应当包含南明河流域保护管理工作情况。
阶段义务
-/
def check_2ff558437581_28 : Clause := .duty "县级以上人民政府每年向本级人民代表大会或者其常务委员会报告环境状况和环境保护目标完成情况时" "" "包含南明河流域保护管理工作情况"
theorem rule_2ff558437581_28 (f : Key → Fact) :
    evaluate check_2ff558437581_28 f = .opposed ↔ Opposed check_2ff558437581_28 f :=
  opposed_iff _ _
example : probes check_2ff558437581_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市地下空间开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017eee6c98f937d4
原文节选
第二十一条（节选）　地下建设项目竣工验收后，建设单位应当按时将符合规定的档案移交城建档案管理机构。
阶段义务
-/
def check_6af9e89ced0c_21 : Clause := .duty "地下建设项目竣工验收后" "建设单位" "按时将符合规定的档案移交城建档案管理机构"
theorem rule_6af9e89ced0c_21 (f : Key → Fact) :
    evaluate check_6af9e89ced0c_21 f = .opposed ↔ Opposed check_6af9e89ced0c_21 f :=
  opposed_iff _ _
example : probes check_6af9e89ced0c_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b36f2891279
原文节选
第四十二条（节选）　常务委员会会议审议法规案时，应当邀请市人大代表列席会议。
阶段义务
-/
def check_01f462d4213f_42 : Clause := .duty "常务委员会会议审议法规案时" "" "邀请市人大代表列席会议"
theorem rule_01f462d4213f_42 (f : Key → Fact) :
    evaluate check_01f462d4213f_42 f = .opposed ↔ Opposed check_01f462d4213f_42 f :=
  opposed_iff _ _
example : probes check_01f462d4213f_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282040f761d2
原文节选
第三十条（节选）　在划拨、出让或者实施土地储备前，土地主管部门、土地储备机构应当向规划主管部门核实用地的规划条件。
阶段义务
-/
def check_134f0ac6503e_30 : Clause := .duty "在划拨、出让或者实施土地储备前" "土地主管部门、土地储备机构" "向规划主管部门核实用地的规划条件"
theorem rule_134f0ac6503e_30 (f : Key → Fact) :
    evaluate check_134f0ac6503e_30 f = .opposed ↔ Opposed check_134f0ac6503e_30 f :=
  opposed_iff _ _
example : probes check_134f0ac6503e_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市城市供水用水规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d3100b7166
原文节选
第十五条（节选）　建设单位在领取建设工程规划许可证前，应当向城市供水企业、城建档案管理机构查明建设工程范围内地下供水管网的相关情况。
阶段义务
-/
def check_22bbf3183a68_15 : Clause := .duty "建设单位在领取建设工程规划许可证前" "" "向城市供水企业、城建档案管理机构查明建设工程范围内地下供水管网的相关情况"
theorem rule_22bbf3183a68_15 (f : Key → Fact) :
    evaluate check_22bbf3183a68_15 f = .opposed ↔ Opposed check_22bbf3183a68_15 f :=
  opposed_iff _ _
example : probes check_22bbf3183a68_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655b69f31d64
原文节选
第二十三条（节选）　责任单位接到供水管道、阀门等漏水的报告后，应当在24小时内抢修完毕。
阶段义务
-/
def check_09ed195d39de_23 : Clause := .duty "责任单位接到供水管道、阀门等漏水的报告后" "" "在24小时内抢修完毕"
theorem rule_09ed195d39de_23 (f : Key → Fact) :
    evaluate check_09ed195d39de_23 f = .opposed ↔ Opposed check_09ed195d39de_23 f :=
  opposed_iff _ _
example : probes check_09ed195d39de_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市城镇养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019077e192171a01
原文节选
第十九条（节选）　养犬人为犬只实施强制免疫时，应当在动物疫病预防控制机构或者动物诊疗机构一并为犬只植入电子标识。
阶段义务
-/
def check_36189ff49cb2_19 : Clause := .duty "养犬人为犬只实施强制免疫时" "" "在动物疫病预防控制机构或者动物诊疗机构一并为犬只植入电子标识"
theorem rule_36189ff49cb2_19 (f : Key → Fact) :
    evaluate check_36189ff49cb2_19 f = .opposed ↔ Opposed check_36189ff49cb2_19 f :=
  opposed_iff _ _
example : probes check_36189ff49cb2_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市城镇居住区配套养老服务设施建设管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ee4db93d90b75
原文节选
第六条（节选）　建设单位在编制居住区建设项目设计方案（以下简称设计方案）时，应当在规划设计图纸中标注配套建设养老服务设施的具体位置和建设面积。
阶段义务
-/
def check_f8a46b64dcfa_6 : Clause := .duty "建设单位在编制居住区建设项目设计方案（以下简称设计方案）时" "" "在规划设计图纸中标注配套建设养老服务设施的具体位置和建设面积"
theorem rule_f8a46b64dcfa_6 (f : Key → Fact) :
    evaluate check_f8a46b64dcfa_6 f = .opposed ↔ Opposed check_f8a46b64dcfa_6 f :=
  opposed_iff _ _
example : probes check_f8a46b64dcfa_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a065602dfa6626
原文节选
第十二条（节选）　发展改革、自然资源和规划、住房城乡建设等主管部门在依法审查审批涉及生活垃圾分类设施建设和办理竣工验收备案手续时，应当将相关情况通报市容环境卫生和商务主管部门。
阶段义务
-/
def check_2e9920133357_12 : Clause := .duty "发展改革、自然资源和规划、住房城乡建设等主管部门在依法审查审批涉及生活垃圾分类设施建设和办理竣工验收备案手续时" "" "将相关情况通报市容环境卫生和商务主管部门"
theorem rule_2e9920133357_12 (f : Key → Fact) :
    evaluate check_2e9920133357_12 f = .opposed ↔ Opposed check_2e9920133357_12 f :=
  opposed_iff _ _
example : probes check_2e9920133357_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a065602dfa6626
原文节选
第四十条（节选）　各级人民政府、有关主管部门开展文明单位、文明街道、文明社区、文明家庭等评选活动时，应当将生活垃圾分类实施情况纳入评选条件。
阶段义务
-/
def check_2e9920133357_40 : Clause := .duty "各级人民政府、有关主管部门开展文明单位、文明街道、文明社区、文明家庭等评选活动时" "" "将生活垃圾分类实施情况纳入评选条件"
theorem rule_2e9920133357_40 (f : Key → Fact) :
    evaluate check_2e9920133357_40 f = .opposed ↔ Opposed check_2e9920133357_40 f :=
  opposed_iff _ _
example : probes check_2e9920133357_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市大数据安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d46ced7a0a
原文节选
第二十一条（节选）　有关部门处理后，应当按照规定时限反馈市级公安机关。
阶段义务
-/
def check_ff4c707c008f_21 : Clause := .duty "有关部门处理后" "" "按照规定时限反馈市级公安机关"
theorem rule_ff4c707c008f_21 (f : Key → Fact) :
    evaluate check_ff4c707c008f_21 f = .opposed ↔ Opposed check_ff4c707c008f_21 f :=
  opposed_iff _ _
example : probes check_ff4c707c008f_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市市政设施管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d109d07103
原文节选
第三十二条（节选）　新设的地下管线与现有排水设施平面相交时，不得破截排水管渠。
阶段禁止
-/
def check_4af20b95db40_32 : Clause := .ban "新设的地下管线与现有排水设施平面相交时" "" "破截排水管渠"
theorem rule_4af20b95db40_32 (f : Key → Fact) :
    evaluate check_4af20b95db40_32 f = .opposed ↔ Opposed check_4af20b95db40_32 f :=
  opposed_iff _ _
example : probes check_4af20b95db40_32 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市建设工程抗震管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d377cf7178
原文节选
第十一条（节选）　在基本建设管理活动中，应当将抗震设防要求和抗震技术标准作为项目立项、可行性研究、选址、勘察、设计、施工、监理、竣工验收备案的依据和必备内容。
阶段义务
-/
def check_d8e6ea65a6e3_11 : Clause := .duty "在基本建设管理活动中" "" "将抗震设防要求和抗震技术标准作为项目立项、可行性研究、选址、勘察、设计、施工、监理、竣工验收备案的依据和必备内容"
theorem rule_d8e6ea65a6e3_11 (f : Key → Fact) :
    evaluate check_d8e6ea65a6e3_11 f = .opposed ↔ Opposed check_d8e6ea65a6e3_11 f :=
  opposed_iff _ _
example : probes check_d8e6ea65a6e3_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市捐献遗体和角膜办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d130b27642
原文节选
第九条（节选）　接受单位收到执行人通知后，应当及时接受。
阶段义务
-/
def check_9ac3a00d9317_9 : Clause := .duty "接受单位收到执行人通知后" "" "及时接受"
theorem rule_9ac3a00d9317_9 (f : Key → Fact) :
    evaluate check_9ac3a00d9317_9 f = .opposed ↔ Opposed check_9ac3a00d9317_9 f :=
  opposed_iff _ _
example : probes check_9ac3a00d9317_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市档案管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d13fdd797c
原文节选
第七条（节选）　档案工作人员工作变动时，应当按照规定及时办理档案移交手续。
阶段义务
-/
def check_aeb66d2ed47f_7 : Clause := .duty "档案工作人员工作变动时" "" "按照规定及时办理档案移交手续"
theorem rule_aeb66d2ed47f_7 (f : Key → Fact) :
    evaluate check_aeb66d2ed47f_7 f = .opposed ↔ Opposed check_aeb66d2ed47f_7 f :=
  opposed_iff _ _
example : probes check_aeb66d2ed47f_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d35b3a716f
原文节选
第十八条（节选）　自然资源和规划主管部门对民用建筑进行规划审查时，应当就设计方案是否符合民用建筑节能强制性标准征求同级住房城乡建设主管部门的意见。
阶段义务
-/
def check_83ead596ad44_18 : Clause := .duty "自然资源和规划主管部门对民用建筑进行规划审查时" "" "就设计方案是否符合民用建筑节能强制性标准征求同级住房城乡建设主管部门的意见"
theorem rule_83ead596ad44_18 (f : Key → Fact) :
    evaluate check_83ead596ad44_18 f = .opposed ↔ Opposed check_83ead596ad44_18 f :=
  opposed_iff _ _
example : probes check_83ead596ad44_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d35b3a716f
原文节选
第三十二条（节选）　既有民用建筑进行采暖制冷等节能改造时，应当将围护结构保温节能改造同时进行。
阶段义务
-/
def check_83ead596ad44_32 : Clause := .duty "既有民用建筑进行采暖制冷等节能改造时" "" "将围护结构保温节能改造同时进行"
theorem rule_83ead596ad44_32 (f : Key → Fact) :
    evaluate check_83ead596ad44_32 f = .opposed ↔ Opposed check_83ead596ad44_32 f :=
  opposed_iff _ _
example : probes check_83ead596ad44_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市水库管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08fae330273
原文节选
第十八条（节选）　水库保护范围划定后，水库管理单位应当竖立告示牌、界碑、界桩等标志。
阶段义务
-/
def check_b13b2f2ff1ec_18 : Clause := .duty "水库保护范围划定后" "水库管理单位" "竖立告示牌、界碑、界桩等标志"
theorem rule_b13b2f2ff1ec_18 (f : Key → Fact) :
    evaluate check_b13b2f2ff1ec_18 f = .opposed ↔ Opposed check_b13b2f2ff1ec_18 f :=
  opposed_iff _ _
example : probes check_b13b2f2ff1ec_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d2b63a79c2
原文节选
第十三条（节选）　建设单位在领取施工许可证前，应当向城建档案管理部门、管道燃气企业查明建设工程范围内地下燃气管道的相关情况。
阶段义务
-/
def check_2daf069caf0e_13 : Clause := .duty "建设单位在领取施工许可证前" "" "向城建档案管理部门、管道燃气企业查明建设工程范围内地下燃气管道的相关情况"
theorem rule_2daf069caf0e_13 (f : Key → Fact) :
    evaluate check_2daf069caf0e_13 f = .opposed ↔ Opposed check_2daf069caf0e_13 f :=
  opposed_iff _ _
example : probes check_2daf069caf0e_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市物业管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128892bcc4020
原文节选
第十四条（节选）　建设单位在物业预售、销售过程中，不得将物业管理服务作为广告宣传的内容。
阶段禁止
-/
def check_749d199b07f2_14 : Clause := .ban "建设单位在物业预售、销售过程中" "" "将物业管理服务作为广告宣传的内容"
theorem rule_749d199b07f2_14 (f : Key → Fact) :
    evaluate check_749d199b07f2_14 f = .opposed ↔ Opposed check_749d199b07f2_14 f :=
  opposed_iff _ _
example : probes check_749d199b07f2_14 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市算力产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197b0b0941c54e0
原文节选
第十九条（节选）　算力企业为应对突发事件提供算力服务时，县级以上人民政府及其有关部门应当为其提供便利条件。
阶段义务
-/
def check_3df7a14eb5b1_19 : Clause := .duty "算力企业为应对突发事件提供算力服务时" "县级以上人民政府及其有关部门" "为其提供便利条件"
theorem rule_3df7a14eb5b1_19 (f : Key → Fact) :
    evaluate check_3df7a14eb5b1_19 f = .opposed ↔ Opposed check_3df7a14eb5b1_19 f :=
  opposed_iff _ _
example : probes check_3df7a14eb5b1_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市统计监督管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3ae6d7692
原文节选
第七条（节选）　县级以上人民政府有关部门完成地方统计调查项目后，应当及时向同级人民政府统计机构提供所获取的统计资料。
阶段义务
-/
def check_92c84456dc13_7 : Clause := .duty "县级以上人民政府有关部门完成地方统计调查项目后" "" "及时向同级人民政府统计机构提供所获取的统计资料"
theorem rule_92c84456dc13_7 (f : Key → Fact) :
    evaluate check_92c84456dc13_7 f = .opposed ↔ Opposed check_92c84456dc13_7 f :=
  opposed_iff _ _
example : probes check_92c84456dc13_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b6c3981f0ce1
原文节选
第九条（节选）　未经县级人民政府审核同意，有关职能部门不得以分解下达指标、签订责任状、考核验收、设置一票否决事项等方式交办清单以外的工作事项。
批准或同意等前提
-/
def check_84d00649208b_9 : Clause := .ban "未经县级人民政府审核同意" "有关职能部门" "以分解下达指标、签订责任状、考核验收、设置一票否决事项等方式交办清单以外的工作事项"
theorem rule_84d00649208b_9 (f : Key → Fact) :
    evaluate check_84d00649208b_9 f = .opposed ↔ Opposed check_84d00649208b_9 f :=
  opposed_iff _ _
example : probes check_84d00649208b_9 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市违法建设查处规定》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188f01454d04fed
原文节选
第七条（节选）　乡镇人民政府、街道办事处或者县级人民政府综合行政执法部门接到报告后，应当立即派员到现场处理。
阶段义务
-/
def check_00a22f5ba829_7 : Clause := .duty "乡镇人民政府、街道办事处或者县级人民政府综合行政执法部门接到报告后" "" "立即派员到现场处理"
theorem rule_00a22f5ba829_7 (f : Key → Fact) :
    evaluate check_00a22f5ba829_7 f = .opposed ↔ Opposed check_00a22f5ba829_7 f :=
  opposed_iff _ _
example : probes check_00a22f5ba829_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017eee64fd7a7f4f
原文节选
第十条（节选）　竣工验收时，应当通知公安交通等主管部门参加。
阶段义务
-/
def check_ff29260a9f8b_10 : Clause := .duty "竣工验收时" "" "通知公安交通等主管部门参加"
theorem rule_ff29260a9f8b_10 (f : Key → Fact) :
    evaluate check_ff29260a9f8b_10 f = .opposed ↔ Opposed check_ff29260a9f8b_10 f :=
  opposed_iff _ _
example : probes check_ff29260a9f8b_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017eee64fd7a7f4f
原文节选
第三十五条（节选）　高速公路维护施工作业前，施工作业单位应当将相关信息提前告知所在地公安交通主管部门。
阶段义务
-/
def check_ff29260a9f8b_35 : Clause := .duty "高速公路维护施工作业前" "施工作业单位" "将相关信息提前告知所在地公安交通主管部门"
theorem rule_ff29260a9f8b_35 (f : Key → Fact) :
    evaluate check_ff29260a9f8b_35 f = .opposed ↔ Opposed check_ff29260a9f8b_35 f :=
  opposed_iff _ _
example : probes check_ff29260a9f8b_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
