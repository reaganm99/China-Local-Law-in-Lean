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

/- 《成都市《中华人民共和国渔业法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e5c7c6c381b
原文节选
第二十八条（节选）　未经县级以上渔业行政主管部门批准，任何单位和个人不得在天然水域进行人工增殖放流。
批准或同意等前提
-/
def check_10943c2a2fd2_28 : Clause := .ban "未经县级以上渔业行政主管部门批准" "任何单位和个人" "在天然水域进行人工增殖放流"
theorem rule_10943c2a2fd2_28 (f : Key → Fact) :
    evaluate check_10943c2a2fd2_28 f = .opposed ↔ Opposed check_10943c2a2fd2_28 f :=
  opposed_iff _ _
example : probes check_10943c2a2fd2_28 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《成都市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca3eb1f48530e
原文节选
第十七条（节选）　市人大常委会会议在审议任免案时，提请人或者提请人委托的有关负责人应当到会介绍情况、听取意见、回答询问。
阶段义务
-/
def check_fd803b1c39d5_17 : Clause := .duty "市人大常委会会议在审议任免案时" "提请人或者提请人委托的有关负责人" "到会介绍情况、听取意见、回答询问"
theorem rule_fd803b1c39d5_17 (f : Key → Fact) :
    evaluate check_fd803b1c39d5_17 f = .opposed ↔ Opposed check_fd803b1c39d5_17 f :=
  opposed_iff _ _
example : probes check_fd803b1c39d5_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965ccf64557e11
原文节选
第四十二条（节选）　市和县（市、区）规划和自然资源部门在编制有关详细规划以及开展公共体育场地设施规划设计审核时，应当征求本级体育主管部门意见。
阶段义务
-/
def check_96e70077625b_42 : Clause := .duty "市和县（市、区）规划和自然资源部门在编制有关详细规划以及开展公共体育场地设施规划设计审核时" "" "征求本级体育主管部门意见"
theorem rule_96e70077625b_42 (f : Key → Fact) :
    evaluate check_96e70077625b_42 f = .opposed ↔ Opposed check_96e70077625b_42 f :=
  opposed_iff _ _
example : probes check_96e70077625b_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市公共场所治安管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288035ee3a07
原文节选
第六条（节选）　公安人员对公共场所进行治安管理时，应当主动出示证件。
阶段义务
-/
def check_bad9d2312979_6 : Clause := .duty "公安人员对公共场所进行治安管理时" "" "主动出示证件"
theorem rule_bad9d2312979_6 (f : Key → Fact) :
    evaluate check_bad9d2312979_6 f = .opposed ↔ Opposed check_bad9d2312979_6 f :=
  opposed_iff _ _
example : probes check_bad9d2312979_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市兴隆湖区域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1393140b91bbd
原文节选
第八条（节选）　兴隆湖区域土地利用专项规划经市人民政府批准后，应当报市人民代表大会常务委员会备案。
阶段义务
-/
def check_4c9598dcd48e_8 : Clause := .duty "兴隆湖区域土地利用专项规划经市人民政府批准后" "" "报市人民代表大会常务委员会备案"
theorem rule_4c9598dcd48e_8 (f : Key → Fact) :
    evaluate check_4c9598dcd48e_8 f = .opposed ↔ Opposed check_4c9598dcd48e_8 f :=
  opposed_iff _ _
example : probes check_4c9598dcd48e_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9cb6e4c29bd
原文节选
第二十三条（节选）　犬只销售、运输以及参加展览、演出和比赛活动前，应当依法取得检疫合格证明。
阶段义务
-/
def check_ee8c05b55d4d_23 : Clause := .duty "犬只销售、运输以及参加展览、演出和比赛活动前" "" "依法取得检疫合格证明"
theorem rule_ee8c05b55d4d_23 (f : Key → Fact) :
    evaluate check_ee8c05b55d4d_23 f = .opposed ↔ Opposed check_ee8c05b55d4d_23 f :=
  opposed_iff _ _
example : probes check_ee8c05b55d4d_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9cb6e4c29bd
原文节选
第二十六条（节选）　养犬人认领犬只时，应当承担犬只在收容留检场所发生的饲养、免疫、医疗等费用。
阶段义务
-/
def check_ee8c05b55d4d_26 : Clause := .duty "养犬人认领犬只时" "" "承担犬只在收容留检场所发生的饲养、免疫、医疗等费用"
theorem rule_ee8c05b55d4d_26 (f : Key → Fact) :
    evaluate check_ee8c05b55d4d_26 f = .opposed ↔ Opposed check_ee8c05b55d4d_26 f :=
  opposed_iff _ _
example : probes check_ee8c05b55d4d_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9851065064
原文节选
第二十八条（节选）　古树名木移植后，所在地区（市）县古树名木主管部门应当及时更新古树名木档案、办理移植登记并变更日常养护责任人。
阶段义务
-/
def check_986f4c53a5f9_28 : Clause := .duty "古树名木移植后" "所在地区（市）县古树名木主管部门" "及时更新古树名木档案、办理移植登记并变更日常养护责任人"
theorem rule_986f4c53a5f9_28 (f : Key → Fact) :
    evaluate check_986f4c53a5f9_28 f = .opposed ↔ Opposed check_986f4c53a5f9_28 f :=
  opposed_iff _ _
example : probes check_986f4c53a5f9_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01c92c035362
原文节选
第十五条（节选）　规划和自然资源主管部门在核定建设项目用地位置和界线时，应当兼顾管线安全和树木生长需要。
阶段义务
-/
def check_09c8087cfe6e_15 : Clause := .duty "规划和自然资源主管部门在核定建设项目用地位置和界线时" "" "兼顾管线安全和树木生长需要"
theorem rule_09c8087cfe6e_15 (f : Key → Fact) :
    evaluate check_09c8087cfe6e_15 f = .opposed ↔ Opposed check_09c8087cfe6e_15 f :=
  opposed_iff _ _
example : probes check_09c8087cfe6e_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173513cb7911e4c
原文节选
第十八条（节选）　住建主管部门在住宅、商场、写字楼、宾馆等大型建筑物（群）竣工验收备案或者发放商品房预售许可时，应当使用经区（市）县民政部门备案的建筑物名称。
阶段义务
-/
def check_9d4a7a2729ee_18 : Clause := .duty "住建主管部门在住宅、商场、写字楼、宾馆等大型建筑物（群）竣工验收备案或者发放商品房预售许可时" "" "使用经区（市）县民政部门备案的建筑物名称"
theorem rule_9d4a7a2729ee_18 (f : Key → Fact) :
    evaluate check_9d4a7a2729ee_18 f = .opposed ↔ Opposed check_9d4a7a2729ee_18 f :=
  opposed_iff _ _
example : probes check_9d4a7a2729ee_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f290f35d62953
原文节选
第四十四条（节选）　有关专门委员会研究讨论法规案时，应当邀请法制委员会、常务委员会法制工作机构参加。
阶段义务
-/
def check_13842227fe27_44 : Clause := .duty "有关专门委员会研究讨论法规案时" "" "邀请法制委员会、常务委员会法制工作机构参加"
theorem rule_13842227fe27_44 (f : Key → Fact) :
    evaluate check_13842227fe27_44 f = .opposed ↔ Opposed check_13842227fe27_44 f :=
  opposed_iff _ _
example : probes check_13842227fe27_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf38976e4446
原文节选
第十六条（节选）　区（市）县人民政府审批前，应当书面征求市城乡规划主管部门的意见。
阶段义务
-/
def check_e8fa2328d344_16 : Clause := .duty "区（市）县人民政府审批前" "" "书面征求市城乡规划主管部门的意见"
theorem rule_e8fa2328d344_16 (f : Key → Fact) :
    evaluate check_e8fa2328d344_16 f = .opposed ↔ Opposed check_e8fa2328d344_16 f :=
  opposed_iff _ _
example : probes check_e8fa2328d344_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf38976e4446
原文节选
第十九条（节选）　专项规划方案编制完成后，城乡规划主管部门应当对专项规划方案是否符合总体规划进行审查。
阶段义务
-/
def check_e8fa2328d344_19 : Clause := .duty "专项规划方案编制完成后" "城乡规划主管部门" "对专项规划方案是否符合总体规划进行审查"
theorem rule_e8fa2328d344_19 (f : Key → Fact) :
    evaluate check_e8fa2328d344_19 f = .opposed ↔ Opposed check_e8fa2328d344_19 f :=
  opposed_iff _ _
example : probes check_e8fa2328d344_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf38976e4446
原文节选
第三十六条（节选）　建设单位在签订国有土地使用权出让合同后，应当及时向城乡规划主管部门申领建设用地规划许可证。
阶段义务
-/
def check_e8fa2328d344_36 : Clause := .duty "建设单位在签订国有土地使用权出让合同后" "" "及时向城乡规划主管部门申领建设用地规划许可证"
theorem rule_e8fa2328d344_36 (f : Key → Fact) :
    evaluate check_e8fa2328d344_36 f = .opposed ↔ Opposed check_e8fa2328d344_36 f :=
  opposed_iff _ _
example : probes check_e8fa2328d344_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b7d34b0792413
原文节选
第三十三条（节选）　在出让和划拨用地时，国土资源主管部门应当将规划、建设、园林、城市管理、文化、房产等主管部门提出的城市景观风貌要求纳入出让或者划拨文件。
阶段义务
-/
def check_9bd4cf5abcf3_33 : Clause := .duty "在出让和划拨用地时" "国土资源主管部门" "将规划、建设、园林、城市管理、文化、房产等主管部门提出的城市景观风貌要求纳入出让或者划拨文件"
theorem rule_9bd4cf5abcf3_33 (f : Key → Fact) :
    evaluate check_9bd4cf5abcf3_33 f = .opposed ↔ Opposed check_9bd4cf5abcf3_33 f :=
  opposed_iff _ _
example : probes check_9bd4cf5abcf3_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市城市照明管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a267315332e5d
原文节选
第二十条（节选）　建设单位收到城市照明工程竣工报告后，应当组织设计、施工、工程监理等有关单位进行竣工验收。
阶段义务
-/
def check_3c7f56a488ab_20 : Clause := .duty "建设单位收到城市照明工程竣工报告后" "" "组织设计、施工、工程监理等有关单位进行竣工验收"
theorem rule_3c7f56a488ab_20 (f : Key → Fact) :
    evaluate check_3c7f56a488ab_20 f = .opposed ↔ Opposed check_3c7f56a488ab_20 f :=
  opposed_iff _ _
example : probes check_3c7f56a488ab_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8f1456a9c
原文节选
第十一条（节选）　编制轨道交通车站所在地区域的控制性详细规划时，应当预留轨道交通与其他公共交通换乘空间、公共汽车和出租汽车站点等停车场点位。
阶段义务
-/
def check_41d7b33bcc53_11 : Clause := .duty "编制轨道交通车站所在地区域的控制性详细规划时" "" "预留轨道交通与其他公共交通换乘空间、公共汽车和出租汽车站点等停车场点位"
theorem rule_41d7b33bcc53_11 (f : Key → Fact) :
    evaluate check_41d7b33bcc53_11 f = .opposed ↔ Opposed check_41d7b33bcc53_11 f :=
  opposed_iff _ _
example : probes check_41d7b33bcc53_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8f1456a9c
原文节选
第十二条（节选）　各行业主管部门出具建设条件时，应当书面征求城市轨道交通建设、运营单位意见。
阶段义务
-/
def check_41d7b33bcc53_12 : Clause := .duty "各行业主管部门出具建设条件时" "" "书面征求城市轨道交通建设、运营单位意见"
theorem rule_41d7b33bcc53_12 (f : Key → Fact) :
    evaluate check_41d7b33bcc53_12 f = .opposed ↔ Opposed check_41d7b33bcc53_12 f :=
  opposed_iff _ _
example : probes check_41d7b33bcc53_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8f1456a9c
原文节选
第六十三条（节选）　在非专用车道行驶时，不得超过道路限制的最高时速。
阶段禁止
-/
def check_41d7b33bcc53_63 : Clause := .ban "在非专用车道行驶时" "" "超过道路限制的最高时速"
theorem rule_41d7b33bcc53_63 (f : Key → Fact) :
    evaluate check_41d7b33bcc53_63 f = .opposed ↔ Opposed check_41d7b33bcc53_63 f :=
  opposed_iff _ _
example : probes check_41d7b33bcc53_63 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《成都市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139ef24782530
原文节选
第十七条（节选）　城镇排水与污水处理设施建设工程竣工后，建设单位应当依法组织竣工验收。
阶段义务
-/
def check_c61c57343173_17 : Clause := .duty "城镇排水与污水处理设施建设工程竣工后" "建设单位" "依法组织竣工验收"
theorem rule_c61c57343173_17 (f : Key → Fact) :
    evaluate check_c61c57343173_17 f = .opposed ↔ Opposed check_c61c57343173_17 f :=
  opposed_iff _ _
example : probes check_c61c57343173_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821d39d63a8
原文节选
第二十六条（节选）　用人单位核实后，应当予以批准。
阶段义务
-/
def check_02a158a1f9fd_26 : Clause := .duty "用人单位核实后" "" "予以批准"
theorem rule_02a158a1f9fd_26 (f : Key → Fact) :
    evaluate check_02a158a1f9fd_26 f = .opposed ↔ Opposed check_02a158a1f9fd_26 f :=
  opposed_iff _ _
example : probes check_02a158a1f9fd_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b55e518d14c6
原文节选
第四十七条（节选）　城市排水设施发生故障或者遇到险情需要断水抢修时，排水单位和个人应当按照市政工程设施主管部门的要求配合抢修。
阶段义务
-/
def check_9d62371b0773_47 : Clause := .duty "城市排水设施发生故障或者遇到险情需要断水抢修时" "排水单位和个人" "按照市政工程设施主管部门的要求配合抢修"
theorem rule_9d62371b0773_47 (f : Key → Fact) :
    evaluate check_9d62371b0773_47 f = .opposed ↔ Opposed check_9d62371b0773_47 f :=
  opposed_iff _ _
example : probes check_9d62371b0773_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市建设施工现场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748f8fdcd60794
原文节选
第十七条（节选）　停工期间，建设单位应当保持施工现场围挡和出入口的整洁。
阶段义务
-/
def check_d299359a93b4_17 : Clause := .duty "停工期间" "建设单位" "保持施工现场围挡和出入口的整洁"
theorem rule_d299359a93b4_17 (f : Key → Fact) :
    evaluate check_d299359a93b4_17 f = .opposed ↔ Opposed check_d299359a93b4_17 f :=
  opposed_iff _ _
example : probes check_d299359a93b4_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128229ae26490
原文节选
第二十三条（节选）　在开展志愿服务活动中，应当使用本志愿者组织的标识。
阶段义务
-/
def check_f8cb3d6c8e7b_23 : Clause := .duty "在开展志愿服务活动中" "" "使用本志愿者组织的标识"
theorem rule_f8cb3d6c8e7b_23 (f : Key → Fact) :
    evaluate check_f8cb3d6c8e7b_23 f = .opposed ↔ Opposed check_f8cb3d6c8e7b_23 f :=
  opposed_iff _ _
example : probes check_f8cb3d6c8e7b_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf348a7e4344
原文节选
第九条（节选）　规划、城市管理和交通运输行政主管部门在编制户外广告设置规划、技术规范前，应当采取听证会、论证会、座谈会等形式听取专家和社会公众的意见。
阶段义务
-/
def check_1d3a7abe210d_9 : Clause := .duty "规划、城市管理和交通运输行政主管部门在编制户外广告设置规划、技术规范前" "" "采取听证会、论证会、座谈会等形式听取专家和社会公众的意见"
theorem rule_1d3a7abe210d_9 (f : Key → Fact) :
    evaluate check_1d3a7abe210d_9 f = .opposed ↔ Opposed check_1d3a7abe210d_9 f :=
  opposed_iff _ _
example : probes check_1d3a7abe210d_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf348a7e4344
原文节选
第二十六条（节选）　户外广告设施在建设、整修、更新或者拆除期间，应当采取安全保障措施并在施工现场的明显位置设置警示标志。
阶段义务
-/
def check_1d3a7abe210d_26 : Clause := .duty "户外广告设施在建设、整修、更新或者拆除期间" "" "采取安全保障措施并在施工现场的明显位置设置警示标志"
theorem rule_1d3a7abe210d_26 (f : Key → Fact) :
    evaluate check_1d3a7abe210d_26 f = .opposed ↔ Opposed check_1d3a7abe210d_26 f :=
  opposed_iff _ _
example : probes check_1d3a7abe210d_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d8a9f745ee
原文节选
第二十三条（节选）　新建、改建和扩建房屋在施工前，房屋使用安全管理部门应当组织实施白蚁预防处理。
阶段义务
-/
def check_fdf4e9e1e583_23 : Clause := .duty "新建、改建和扩建房屋在施工前" "房屋使用安全管理部门" "组织实施白蚁预防处理"
theorem rule_fdf4e9e1e583_23 (f : Key → Fact) :
    evaluate check_fdf4e9e1e583_23 f = .opposed ↔ Opposed check_fdf4e9e1e583_23 f :=
  opposed_iff _ _
example : probes check_fdf4e9e1e583_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d8a9f745ee
原文节选
第四十条（节选）　危险房屋在治理期间或者恢复正常使用前，不得出租或者作为周转用房。
阶段禁止
-/
def check_fdf4e9e1e583_40 : Clause := .ban "危险房屋在治理期间或者恢复正常使用前" "" "出租或者作为周转用房"
theorem rule_fdf4e9e1e583_40 (f : Key → Fact) :
    evaluate check_fdf4e9e1e583_40 f = .opposed ↔ Opposed check_fdf4e9e1e583_40 f :=
  opposed_iff _ _
example : probes check_fdf4e9e1e583_40 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《成都市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601735155aecb1e77
原文节选
第二十条（节选）　未经依法批准，不得在文物保护单位的保护范围或者建设控制地带内修建建筑物、构筑物。
批准或同意等前提
-/
def check_188a14e6b874_20 : Clause := .ban "未经依法批准" "" "在文物保护单位的保护范围或者建设控制地带内修建建筑物、构筑物"
theorem rule_188a14e6b874_20 (f : Key → Fact) :
    evaluate check_188a14e6b874_20 f = .opposed ↔ Opposed check_188a14e6b874_20 f :=
  opposed_iff _ _
example : probes check_188a14e6b874_20 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《成都市未成年人安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128238db065a9
原文节选
第十七条（节选）　学校在对学生进行教育和管理的过程中，不得实施体罚或者变相体罚。
阶段禁止
-/
def check_999769ae7558_17 : Clause := .ban "学校在对学生进行教育和管理的过程中" "" "实施体罚或者变相体罚"
theorem rule_999769ae7558_17 (f : Key → Fact) :
    evaluate check_999769ae7558_17 f = .opposed ↔ Opposed check_999769ae7558_17 f :=
  opposed_iff _ _
example : probes check_999769ae7558_17 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《成都市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748f892bc10737
原文节选
第三十二条（节选）　受援人经济状况或者援助事项发生变化时，应当及时告知法律援助人员或者法律援助机构。
阶段义务
-/
def check_05f22fa19209_32 : Clause := .duty "受援人经济状况或者援助事项发生变化时" "" "及时告知法律援助人员或者法律援助机构"
theorem rule_05f22fa19209_32 (f : Key → Fact) :
    evaluate check_05f22fa19209_32 f = .opposed ↔ Opposed check_05f22fa19209_32 f :=
  opposed_iff _ _
example : probes check_05f22fa19209_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881a7ed3ad9
原文节选
第十八条（节选）　连锁经营企业在申请烟草专卖零售许可证时，应当由各分支机构分别向所在地的区（市）县烟草专卖行政主管部门提出申请。
阶段义务
-/
def check_ccabcc784b16_18 : Clause := .duty "连锁经营企业在申请烟草专卖零售许可证时" "" "由各分支机构分别向所在地的区（市）县烟草专卖行政主管部门提出申请"
theorem rule_ccabcc784b16_18 (f : Key → Fact) :
    evaluate check_ccabcc784b16_18 f = .opposed ↔ Opposed check_ccabcc784b16_18 f :=
  opposed_iff _ _
example : probes check_ccabcc784b16_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d3e1b7074
原文节选
第三十二条（节选）　管道燃气经营者受理燃气用户的用气申请后，应当按照服务承诺的时限或者合同约定的时间开通管道燃气。
阶段义务
-/
def check_4188d2d5268c_32 : Clause := .duty "管道燃气经营者受理燃气用户的用气申请后" "" "按照服务承诺的时限或者合同约定的时间开通管道燃气"
theorem rule_4188d2d5268c_32 (f : Key → Fact) :
    evaluate check_4188d2d5268c_32 f = .opposed ↔ Opposed check_4188d2d5268c_32 f :=
  opposed_iff _ _
example : probes check_4188d2d5268c_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
原文节选
第十四条（节选）　物业管理区域调整后，区（市）县住建主管部门应当在相关物业管理区域内公告。
阶段义务
-/
def check_82d30cd49249_14 : Clause := .duty "物业管理区域调整后" "区（市）县住建主管部门" "在相关物业管理区域内公告"
theorem rule_82d30cd49249_14 (f : Key → Fact) :
    evaluate check_82d30cd49249_14 f = .opposed ↔ Opposed check_82d30cd49249_14 f :=
  opposed_iff _ _
example : probes check_82d30cd49249_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
原文节选
第二十条（节选）　业主大会成立后，业主委员会应当按照相关法律、法规、规章规定开设业主共有资金账户。
阶段义务
-/
def check_82d30cd49249_20 : Clause := .duty "业主大会成立后" "业主委员会" "按照相关法律、法规、规章规定开设业主共有资金账户"
theorem rule_82d30cd49249_20 (f : Key → Fact) :
    evaluate check_82d30cd49249_20 f = .opposed ↔ Opposed check_82d30cd49249_20 f :=
  opposed_iff _ _
example : probes check_82d30cd49249_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
原文节选
第三十五条（节选）　筹备组或者换届小组在确定业主委员会成员候选人名单时，应当征求物业所在地社区（村）党组织意见。
阶段义务
-/
def check_82d30cd49249_35 : Clause := .duty "筹备组或者换届小组在确定业主委员会成员候选人名单时" "" "征求物业所在地社区（村）党组织意见"
theorem rule_82d30cd49249_35 (f : Key → Fact) :
    evaluate check_82d30cd49249_35 f = .opposed ↔ Opposed check_82d30cd49249_35 f :=
  opposed_iff _ _
example : probes check_82d30cd49249_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
原文节选
第四十六条（节选）　业主决定自行管理前，应当向镇人民政府、街道办事处报告。
阶段义务
-/
def check_82d30cd49249_46 : Clause := .duty "业主决定自行管理前" "" "向镇人民政府、街道办事处报告"
theorem rule_82d30cd49249_46 (f : Key → Fact) :
    evaluate check_82d30cd49249_46 f = .opposed ↔ Opposed check_82d30cd49249_46 f :=
  opposed_iff _ _
example : probes check_82d30cd49249_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
原文节选
第八十三条（节选）　住建主管部门在办理房屋销售合同网签备案和新建住宅附属设施设备交付使用备案以及不动产登记机构进行不动产登记时，应当核验首期建筑物及其附属设施的维修资金的交存情况。
阶段义务
-/
def check_82d30cd49249_83 : Clause := .duty "住建主管部门在办理房屋销售合同网签备案和新建住宅附属设施设备交付使用备案以及不动产登记机构进行不动产登记时" "" "核验首期建筑物及其附属设施的维修资金的交存情况"
theorem rule_82d30cd49249_83 (f : Key → Fact) :
    evaluate check_82d30cd49249_83 f = .opposed ↔ Opposed check_82d30cd49249_83 f :=
  opposed_iff _ _
example : probes check_82d30cd49249_83 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570fd8d04d62
原文节选
第十四条（节选）　有关部门编制城乡规划年度实施计划、年度投资计划、土地利用年度计划时，应当统筹安排生活垃圾收集、转运、处理设施的建设。
阶段义务
-/
def check_2a90d6335968_14 : Clause := .duty "有关部门编制城乡规划年度实施计划、年度投资计划、土地利用年度计划时" "" "统筹安排生活垃圾收集、转运、处理设施的建设"
theorem rule_2a90d6335968_14 (f : Key → Fact) :
    evaluate check_2a90d6335968_14 f = .opposed ↔ Opposed check_2a90d6335968_14 f :=
  opposed_iff _ _
example : probes check_2a90d6335968_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市社区教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128206da46209
原文节选
第三十四条（节选）　社区教育活动周期间，教育主管部门应当会同其他部门开展社区教育宣传、社区教育学习成果展示等活动。
阶段义务
-/
def check_946588ca726c_34 : Clause := .duty "社区教育活动周期间" "教育主管部门" "会同其他部门开展社区教育宣传、社区教育学习成果展示等活动"
theorem rule_946588ca726c_34 (f : Key → Fact) :
    evaluate check_946588ca726c_34 f = .opposed ↔ Opposed check_946588ca726c_34 f :=
  opposed_iff _ _
example : probes check_946588ca726c_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市绿色建筑促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b3d4ff73fb7
原文节选
第二十六条（节选）　工程竣工验收后，建设单位应当及时向绿色建筑业主、使用权人或者其委托的物业服务人移交绿色建筑相关技术资料。
阶段义务
-/
def check_f0914e60044f_26 : Clause := .duty "工程竣工验收后" "建设单位" "及时向绿色建筑业主、使用权人或者其委托的物业服务人移交绿色建筑相关技术资料"
theorem rule_f0914e60044f_26 (f : Key → Fact) :
    evaluate check_f0914e60044f_26 f = .opposed ↔ Opposed check_f0914e60044f_26 f :=
  opposed_iff _ _
example : probes check_f0914e60044f_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市绿色建筑促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b3d4ff73fb7
原文节选
第二十七条（节选）　对建筑进行装修时，不得破坏原有的围护结构、能耗监测设备及系统、可再生能源利用系统等设施。
阶段禁止
-/
def check_f0914e60044f_27 : Clause := .ban "对建筑进行装修时" "" "破坏原有的围护结构、能耗监测设备及系统、可再生能源利用系统等设施"
theorem rule_f0914e60044f_27 (f : Key → Fact) :
    evaluate check_f0914e60044f_27 f = .opposed ↔ Opposed check_f0914e60044f_27 f :=
  opposed_iff _ _
example : probes check_f0914e60044f_27 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《成都市职业教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822a85e649e
原文节选
第十九条（节选）　未经批准，任何单位和个人不得设立职业学校。
批准或同意等前提
-/
def check_76cf1a8fa0d1_19 : Clause := .ban "未经批准" "任何单位和个人" "设立职业学校"
theorem rule_76cf1a8fa0d1_19 (f : Key → Fact) :
    evaluate check_76cf1a8fa0d1_19 f = .opposed ↔ Opposed check_76cf1a8fa0d1_19 f :=
  opposed_iff _ _
example : probes check_76cf1a8fa0d1_19 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《成都市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288457213c7f
原文节选
第十八条（节选）　行政执法机关实施具体行政行为时，应当确保主体资格合法、事实清楚、证据充分、严格遵守法定程序、依法作出处理。
阶段义务
-/
def check_007131cf00a5_18 : Clause := .duty "行政执法机关实施具体行政行为时" "" "确保主体资格合法、事实清楚、证据充分、严格遵守法定程序、依法作出处理"
theorem rule_007131cf00a5_18 (f : Key → Fact) :
    evaluate check_007131cf00a5_18 f = .opposed ↔ Opposed check_007131cf00a5_18 f :=
  opposed_iff _ _
example : probes check_007131cf00a5_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175640b4d892efb
原文节选
第二十一条（节选）　违法建设当事人收到限期自行拆除违法建设的决定后，应当在决定载明的期限内自行拆除违法建设、恢复原状。
阶段义务
-/
def check_f71d83d87f9e_21 : Clause := .duty "违法建设当事人收到限期自行拆除违法建设的决定后" "" "在决定载明的期限内自行拆除违法建设、恢复原状"
theorem rule_f71d83d87f9e_21 (f : Key → Fact) :
    evaluate check_f71d83d87f9e_21 f = .opposed ↔ Opposed check_f71d83d87f9e_21 f :=
  opposed_iff _ _
example : probes check_f71d83d87f9e_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175640b4d892efb
原文节选
第二十二条（节选）　组织实施强制拆除前，应当按照《中华人民共和国行政强制法》的规定进行催告、公告。
阶段义务
-/
def check_f71d83d87f9e_22 : Clause := .duty "组织实施强制拆除前" "" "按照《中华人民共和国行政强制法》的规定进行催告、公告"
theorem rule_f71d83d87f9e_22 (f : Key → Fact) :
    evaluate check_f71d83d87f9e_22 f = .opposed ↔ Opposed check_f71d83d87f9e_22 f :=
  opposed_iff _ _
example : probes check_f71d83d87f9e_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市都江堰灌区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15714662f43a0
原文节选
第十一条（节选）　市林业主管部门编制灌区湿地保护专项规划时，应当科学合理地规划分区或者分级保护范围。
阶段义务
-/
def check_54ccddac04ca_11 : Clause := .duty "市林业主管部门编制灌区湿地保护专项规划时" "" "科学合理地规划分区或者分级保护范围"
theorem rule_54ccddac04ca_11 (f : Key → Fact) :
    evaluate check_54ccddac04ca_11 f = .opposed ↔ Opposed check_54ccddac04ca_11 f :=
  opposed_iff _ _
example : probes check_54ccddac04ca_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
