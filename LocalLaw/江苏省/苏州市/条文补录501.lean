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

/- 《苏州市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca9e950b17
原文节选
第二十二条（节选）　学生伤害事故发生后，学校应当及时成立事故处理小组或者指派专人负责事故处理工作。
阶段义务
-/
def check_a34320c337fa_22 : Clause := .duty "学生伤害事故发生后" "学校" "及时成立事故处理小组或者指派专人负责事故处理工作"
theorem rule_a34320c337fa_22 (f : Key → Fact) :
    evaluate check_a34320c337fa_22 f = .opposed ↔ Opposed check_a34320c337fa_22 f :=
  opposed_iff _ _
example : probes check_a34320c337fa_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市人民代表大会代表议案工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db8646f5e77f4
原文节选
第十九条（节选）　常务委员会在审议代表议案审议结果或者处理意见的报告时，应当邀请该议案领衔代表列席会议。
阶段义务
-/
def check_7041f0cb600a_19 : Clause := .duty "常务委员会在审议代表议案审议结果或者处理意见的报告时" "" "邀请该议案领衔代表列席会议"
theorem rule_7041f0cb600a_19 (f : Key → Fact) :
    evaluate check_7041f0cb600a_19 f = .opposed ↔ Opposed check_7041f0cb600a_19 f :=
  opposed_iff _ _
example : probes check_7041f0cb600a_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市低空经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f39fb7e5694f
原文节选
第二十九条（节选）　在保障国家重大活动以及其他大型活动期间，市人民政府应当按照有关法律、法规的规定发布临时管制空域信息。
阶段义务
-/
def check_5960372a926a_29 : Clause := .duty "在保障国家重大活动以及其他大型活动期间" "市人民政府" "按照有关法律、法规的规定发布临时管制空域信息"
theorem rule_5960372a926a_29 (f : Key → Fact) :
    evaluate check_5960372a926a_29 f = .opposed ↔ Opposed check_5960372a926a_29 f :=
  opposed_iff _ _
example : probes check_5960372a926a_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a87150e287d
原文节选
第二十七条（节选）　换届选举小组成立后至新一届业主委员会成立之前，业主委员会不得就解聘、选聘物业服务人组织召开业主大会会议。
阶段禁止
-/
def check_fe2ad679a073_27 : Clause := .ban "换届选举小组成立后至新一届业主委员会成立之前" "业主委员会" "就解聘、选聘物业服务人组织召开业主大会会议"
theorem rule_fe2ad679a073_27 (f : Key → Fact) :
    evaluate check_fe2ad679a073_27 f = .opposed ↔ Opposed check_fe2ad679a073_27 f :=
  opposed_iff _ _
example : probes check_fe2ad679a073_27 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a87150e287d
原文节选
第三十二条（节选）　自然资源和规划行政管理部门在审查住宅建设工程设计方案时，应当听取物业所在地的县级市（区）物业管理行政主管部门对物业管理区域划分的意见。
阶段义务
-/
def check_fe2ad679a073_32 : Clause := .duty "自然资源和规划行政管理部门在审查住宅建设工程设计方案时" "" "听取物业所在地的县级市（区）物业管理行政主管部门对物业管理区域划分的意见"
theorem rule_fe2ad679a073_32 (f : Key → Fact) :
    evaluate check_fe2ad679a073_32 f = .opposed ↔ Opposed check_fe2ad679a073_32 f :=
  opposed_iff _ _
example : probes check_fe2ad679a073_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a87150e287d
原文节选
第三十八条（节选）　自然资源和规划行政管理部门在核发建设工程规划许可证时，应当对规划图纸中标注的物业服务用房的位置和面积进行审核。
阶段义务
-/
def check_fe2ad679a073_38 : Clause := .duty "自然资源和规划行政管理部门在核发建设工程规划许可证时" "" "对规划图纸中标注的物业服务用房的位置和面积进行审核"
theorem rule_fe2ad679a073_38 (f : Key → Fact) :
    evaluate check_fe2ad679a073_38 f = .opposed ↔ Opposed check_fe2ad679a073_38 f :=
  opposed_iff _ _
example : probes check_fe2ad679a073_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a87150e287d
原文节选
第七十三条（节选）　业主、建设单位和物业服务人进行维修养护时，有关业主、物业使用人应当予以配合。
阶段义务
-/
def check_fe2ad679a073_73 : Clause := .duty "业主、建设单位和物业服务人进行维修养护时" "有关业主、物业使用人" "予以配合"
theorem rule_fe2ad679a073_73 (f : Key → Fact) :
    evaluate check_fe2ad679a073_73 f = .opposed ↔ Opposed check_fe2ad679a073_73 f :=
  opposed_iff _ _
example : probes check_fe2ad679a073_73 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a69fd79e4
原文节选
第二十条（节选）　新建、改建公路规划确定后，交通运输主管部门应当告知规划、国土、建设等行政管理部门。
阶段义务
-/
def check_730129860432_20 : Clause := .duty "新建、改建公路规划确定后" "交通运输主管部门" "告知规划、国土、建设等行政管理部门"
theorem rule_730129860432_20 (f : Key → Fact) :
    evaluate check_730129860432_20 f = .opposed ↔ Opposed check_730129860432_20 f :=
  opposed_iff _ _
example : probes check_730129860432_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a69fd79e4
原文节选
第二十五条（节选）　规划、建设县道、乡道、村道时，应当根据需要规划、建设公交站点。
阶段义务
-/
def check_730129860432_25 : Clause := .duty "规划、建设县道、乡道、村道时" "" "根据需要规划、建设公交站点"
theorem rule_730129860432_25 (f : Key → Fact) :
    evaluate check_730129860432_25 f = .opposed ↔ Opposed check_730129860432_25 f :=
  opposed_iff _ _
example : probes check_730129860432_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市内河交通安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c5d8c06805e2
原文节选
第十七条（节选）　经批准从事危险货物装卸作业的码头、泊位在使用前，应当书面告知地方海事管理机构。
阶段义务
-/
def check_633b3e8c3d07_17 : Clause := .duty "经批准从事危险货物装卸作业的码头、泊位在使用前" "" "书面告知地方海事管理机构"
theorem rule_633b3e8c3d07_17 (f : Key → Fact) :
    evaluate check_633b3e8c3d07_17 f = .opposed ↔ Opposed check_633b3e8c3d07_17 f :=
  opposed_iff _ _
example : probes check_633b3e8c3d07_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市出租房屋居住安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac3a4b140a6f
原文节选
第九条（节选）　有关部门受理投诉、举报后，应当按照规定进行查处。
阶段义务
-/
def check_04ff206d1311_9 : Clause := .duty "有关部门受理投诉、举报后" "" "按照规定进行查处"
theorem rule_04ff206d1311_9 (f : Key → Fact) :
    evaluate check_04ff206d1311_9 f = .opposed ↔ Opposed check_04ff206d1311_9 f :=
  opposed_iff _ _
example : probes check_04ff206d1311_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61c176012cb5
原文节选
第六十一条（节选）　地方性法规公布后，常务委员会应当根据需要向有关方面或者向社会公开通报立法意见和建议采纳情况。
阶段义务
-/
def check_7b2fa61a8f39_61 : Clause := .duty "地方性法规公布后" "常务委员会" "根据需要向有关方面或者向社会公开通报立法意见和建议采纳情况"
theorem rule_7b2fa61a8f39_61 (f : Key → Fact) :
    evaluate check_7b2fa61a8f39_61 f = .opposed ↔ Opposed check_7b2fa61a8f39_61 f :=
  opposed_iff _ _
example : probes check_7b2fa61a8f39_61 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市古城墙保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b01618cdc58f30310
原文节选
第十三条（节选）　市城乡规划主管部门在办理相关批准手续前，应当会同市文化（文物）主管部门和姑苏区人民政府组织论证。
阶段义务
-/
def check_1c723a84d3c9_13 : Clause := .duty "市城乡规划主管部门在办理相关批准手续前" "" "会同市文化（文物）主管部门和姑苏区人民政府组织论证"
theorem rule_1c723a84d3c9_13 (f : Key → Fact) :
    evaluate check_1c723a84d3c9_13 f = .opposed ↔ Opposed check_1c723a84d3c9_13 f :=
  opposed_iff _ _
example : probes check_1c723a84d3c9_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市古建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018435dc71fa1905
原文节选
第七条（节选）　保护管理责任人变更时，应当到文物行政主管部门办理保护管理责任转移手续。
阶段义务
-/
def check_f7da12695197_7 : Clause := .duty "保护管理责任人变更时" "" "到文物行政主管部门办理保护管理责任转移手续"
theorem rule_f7da12695197_7 (f : Key → Fact) :
    evaluate check_f7da12695197_7 f = .opposed ↔ Opposed check_f7da12695197_7 f :=
  opposed_iff _ _
example : probes check_f7da12695197_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc08030c54
原文节选
第七条（节选）　管护责任单位或者责任人变更时，应当到古树名木主管部门办理管护责任转移手续。
阶段义务
-/
def check_1df5fb211bee_7 : Clause := .duty "管护责任单位或者责任人变更时" "" "到古树名木主管部门办理管护责任转移手续"
theorem rule_1df5fb211bee_7 (f : Key → Fact) :
    evaluate check_1df5fb211bee_7 f = .opposed ↔ Opposed check_1df5fb211bee_7 f :=
  opposed_iff _ _
example : probes check_1df5fb211bee_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca420dd965682
原文节选
第十五条（节选）　未经城市管理行政主管部门或者其他有关部门批准，不得在建（构）筑物或者其他设施上张挂、张贴宣传品等。
批准或同意等前提
-/
def check_de15729894bf_15 : Clause := .ban "未经城市管理行政主管部门或者其他有关部门批准" "" "在建（构）筑物或者其他设施上张挂、张贴宣传品等"
theorem rule_de15729894bf_15 (f : Key → Fact) :
    evaluate check_de15729894bf_15 f = .opposed ↔ Opposed check_de15729894bf_15 f :=
  opposed_iff _ _
example : probes check_de15729894bf_15 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bbd20661b9c
原文节选
第十六条（节选）　城市更新项目列入年度实施计划前，应当确定实施主体。
阶段义务
-/
def check_58fa8103b34b_16 : Clause := .duty "城市更新项目列入年度实施计划前" "" "确定实施主体"
theorem rule_58fa8103b34b_16 (f : Key → Fact) :
    evaluate check_58fa8103b34b_16 f = .opposed ↔ Opposed check_58fa8103b34b_16 f :=
  opposed_iff _ _
example : probes check_58fa8103b34b_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584fc0e94141e
原文节选
第十五条（节选）　自然资源和规划部门在土地出让或者划拨前，应当确定绿地率等规划条件。
阶段义务
-/
def check_9df9532956e3_15 : Clause := .duty "自然资源和规划部门在土地出让或者划拨前" "" "确定绿地率等规划条件"
theorem rule_9df9532956e3_15 (f : Key → Fact) :
    evaluate check_9df9532956e3_15 f = .opposed ↔ Opposed check_9df9532956e3_15 f :=
  opposed_iff _ _
example : probes check_9df9532956e3_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584fc0e94141e
原文节选
第十九条（节选）　居住区建设工程项目附属绿化工程竣工后，建设单位或者物业服务人应当在居住区的显著位置永久公示标明绿地率的平面图。
阶段义务
-/
def check_9df9532956e3_19 : Clause := .duty "居住区建设工程项目附属绿化工程竣工后" "建设单位或者物业服务人" "在居住区的显著位置永久公示标明绿地率的平面图"
theorem rule_9df9532956e3_19 (f : Key → Fact) :
    evaluate check_9df9532956e3_19 f = .opposed ↔ Opposed check_9df9532956e3_19 f :=
  opposed_iff _ _
example : probes check_9df9532956e3_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市基层法治建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bc331e64b75
原文节选
第二十六条（节选）　有关部门或者单位收到监察建议、司法建议、检察建议后，应当及时研究、处理和反馈。
阶段义务
-/
def check_e1b40d7d1d8a_26 : Clause := .duty "有关部门或者单位收到监察建议、司法建议、检察建议后" "" "及时研究、处理和反馈"
theorem rule_e1b40d7d1d8a_26 (f : Key → Fact) :
    evaluate check_e1b40d7d1d8a_26 f = .opposed ↔ Opposed check_e1b40d7d1d8a_26 f :=
  opposed_iff _ _
example : probes check_e1b40d7d1d8a_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0ca8d500150
原文节选
第十四条（节选）　国家机关、社会团体、企业事业单位在评选表彰各类先进时，应当重视符合条件的优秀女性。
阶段义务
-/
def check_d1d6580b7926_14 : Clause := .duty "国家机关、社会团体、企业事业单位在评选表彰各类先进时" "" "重视符合条件的优秀女性"
theorem rule_d1d6580b7926_14 (f : Key → Fact) :
    evaluate check_d1d6580b7926_14 f = .opposed ↔ Opposed check_d1d6580b7926_14 f :=
  opposed_iff _ _
example : probes check_d1d6580b7926_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0ca8d500150
原文节选
第三十条（节选）　公安机关办理女性未成年人遭受性侵害或者其他人身伤害案件时，应当根据法律规定通知其法定代理人或者其他人员到场。
阶段义务
-/
def check_d1d6580b7926_30 : Clause := .duty "公安机关办理女性未成年人遭受性侵害或者其他人身伤害案件时" "" "根据法律规定通知其法定代理人或者其他人员到场"
theorem rule_d1d6580b7926_30 (f : Key → Fact) :
    evaluate check_d1d6580b7926_30 f = .opposed ↔ Opposed check_d1d6580b7926_30 f :=
  opposed_iff _ _
example : probes check_d1d6580b7926_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195414601162524
原文节选
第四十三条（节选）　应急管理部门和其他有关负有安全生产监督管理职责的部门接到生产安全事故信息报告后，应当及时报告本级人民政府。
阶段义务
-/
def check_a9176b608e05_43 : Clause := .duty "应急管理部门和其他有关负有安全生产监督管理职责的部门接到生产安全事故信息报告后" "" "及时报告本级人民政府"
theorem rule_a9176b608e05_43 (f : Key → Fact) :
    evaluate check_a9176b608e05_43 f = .opposed ↔ Opposed check_a9176b608e05_43 f :=
  opposed_iff _ _
example : probes check_a9176b608e05_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283de2a97d60
原文节选
第十五条（节选）　文物行政主管部门接到报告后，应当在法定时间内到达现场并提出处理意见。
阶段义务
-/
def check_2e2051e25932_15 : Clause := .duty "文物行政主管部门接到报告后" "" "在法定时间内到达现场并提出处理意见"
theorem rule_2e2051e25932_15 (f : Key → Fact) :
    evaluate check_2e2051e25932_15 f = .opposed ↔ Opposed check_2e2051e25932_15 f :=
  opposed_iff _ _
example : probes check_2e2051e25932_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9410fdf0377d
原文节选
第三十一条（节选）　网约车经营者、网约车聚合平台确定、调整收入分配规则时，应当公开征求驾驶员以及工会组织、行业协会等有关方面的意见。
阶段义务
-/
def check_b777bb285ffe_31 : Clause := .duty "网约车经营者、网约车聚合平台确定、调整收入分配规则时" "" "公开征求驾驶员以及工会组织、行业协会等有关方面的意见"
theorem rule_b777bb285ffe_31 (f : Key → Fact) :
    evaluate check_b777bb285ffe_31 f = .opposed ↔ Opposed check_b777bb285ffe_31 f :=
  opposed_iff _ _
example : probes check_b777bb285ffe_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9410fdf0377d
原文节选
第三十六条（节选）　客运出租汽车驾驶员在火车站、汽车客运站、公共交通枢纽等客流集散地载客时，应当到指定区域载客并服从调度和管理。
阶段义务
-/
def check_b777bb285ffe_36 : Clause := .duty "客运出租汽车驾驶员在火车站、汽车客运站、公共交通枢纽等客流集散地载客时" "" "到指定区域载客并服从调度和管理"
theorem rule_b777bb285ffe_36 (f : Key → Fact) :
    evaluate check_b777bb285ffe_36 f = .opposed ↔ Opposed check_b777bb285ffe_36 f :=
  opposed_iff _ _
example : probes check_b777bb285ffe_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283def357d6d
原文节选
第十三条（节选）　市政设施行政主管部门和其他所有人或者管理人接到报修后，应当及时进行维修、补缺。
阶段义务
-/
def check_8cac99031325_13 : Clause := .duty "市政设施行政主管部门和其他所有人或者管理人接到报修后" "" "及时进行维修、补缺"
theorem rule_8cac99031325_13 (f : Key → Fact) :
    evaluate check_8cac99031325_13 f = .opposed ↔ Opposed check_8cac99031325_13 f :=
  opposed_iff _ _
example : probes check_8cac99031325_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283def357d6d
原文节选
第二十四条（节选）　挖掘工程结束后，挖掘城市道路的单位和个人应当报请市政设施行政主管部门注销《挖掘道路许可证》。
阶段义务
-/
def check_8cac99031325_24 : Clause := .duty "挖掘工程结束后" "挖掘城市道路的单位和个人" "报请市政设施行政主管部门注销《挖掘道路许可证》"
theorem rule_8cac99031325_24 (f : Key → Fact) :
    evaluate check_8cac99031325_24 f = .opposed ↔ Opposed check_8cac99031325_24 f :=
  opposed_iff _ _
example : probes check_8cac99031325_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601658a512b0b0e90
原文节选
第十九条（节选）　新建房屋交付使用时，建设单位应当将房屋质量保证书、使用说明书中的主要承重构件、抗震防火结构、设计使用年限、楼（屋）面最大荷载等事项和白蚁预防质量保证、建筑幕墙使用维护说明、外墙外保温系统保护说明等信息予以书面告知。
阶段义务
-/
def check_5d58f81c4c83_19 : Clause := .duty "新建房屋交付使用时" "建设单位" "将房屋质量保证书、使用说明书中的主要承重构件、抗震防火结构、设计使用年限、楼（屋）面最大荷载等事项和白蚁预防质量保证、建筑幕墙使用维护说明、外墙外保温系统保护说明等信息予以书面告知"
theorem rule_5d58f81c4c83_19 (f : Key → Fact) :
    evaluate check_5d58f81c4c83_19 f = .opposed ↔ Opposed check_5d58f81c4c83_19 f :=
  opposed_iff _ _
example : probes check_5d58f81c4c83_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601658a512b0b0e90
原文节选
第二十条（节选）　建设单位在办理建筑工程施工许可和新建商品房预（销）售时，应当向住房城乡建设部门出具该项目实施白蚁预防相应的证明文件。
阶段义务
-/
def check_5d58f81c4c83_20 : Clause := .duty "建设单位在办理建筑工程施工许可和新建商品房预（销）售时" "" "向住房城乡建设部门出具该项目实施白蚁预防相应的证明文件"
theorem rule_5d58f81c4c83_20 (f : Key → Fact) :
    evaluate check_5d58f81c4c83_20 f = .opposed ↔ Opposed check_5d58f81c4c83_20 f :=
  opposed_iff _ _
example : probes check_5d58f81c4c83_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c657b30728
原文节选
第十一条（节选）　环保部门在环境影响评价文件审批、规划部门在核发建设用地规划许可证时，应当就建设项目排水方案征求排水行政主管部门意见。
阶段义务
-/
def check_6104692c48a8_11 : Clause := .duty "环保部门在环境影响评价文件审批、规划部门在核发建设用地规划许可证时" "" "就建设项目排水方案征求排水行政主管部门意见"
theorem rule_6104692c48a8_11 (f : Key → Fact) :
    evaluate check_6104692c48a8_11 f = .opposed ↔ Opposed check_6104692c48a8_11 f :=
  opposed_iff _ _
example : probes check_6104692c48a8_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a251b1fac225b
原文节选
第十四条（节选）　教育督导机构在开展教育督导时，不得干扰被督导单位的正常工作或者教育教学秩序。
阶段禁止
-/
def check_841d0bc83b42_14 : Clause := .ban "教育督导机构在开展教育督导时" "" "干扰被督导单位的正常工作或者教育教学秩序"
theorem rule_841d0bc83b42_14 (f : Key → Fact) :
    evaluate check_841d0bc83b42_14 f = .opposed ↔ Opposed check_841d0bc83b42_14 f :=
  opposed_iff _ _
example : probes check_841d0bc83b42_14 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市档案条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c65f3dae05ff
原文节选
第十六条（节选）　进馆单位向综合档案馆、专门档案馆、部门档案馆移交档案时，应当同时报送电子文件和各种载体的检索工具以及与档案有关的参考材料。
阶段义务
-/
def check_3bcc3d766935_16 : Clause := .duty "进馆单位向综合档案馆、专门档案馆、部门档案馆移交档案时" "" "同时报送电子文件和各种载体的检索工具以及与档案有关的参考材料"
theorem rule_3bcc3d766935_16 (f : Key → Fact) :
    evaluate check_3bcc3d766935_16 f = .opposed ↔ Opposed check_3bcc3d766935_16 f :=
  opposed_iff _ _
example : probes check_3bcc3d766935_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834e46a74ef
原文节选
第三十一条（节选）　火灾发生后，公安机关应当负责火灾现场外围警戒、维护火灾现场秩序和通往火灾现场的交通秩序。
阶段义务
-/
def check_cc9c866624d6_31 : Clause := .duty "火灾发生后" "公安机关" "负责火灾现场外围警戒、维护火灾现场秩序和通往火灾现场的交通秩序"
theorem rule_cc9c866624d6_31 (f : Key → Fact) :
    evaluate check_cc9c866624d6_31 f = .opposed ↔ Opposed check_cc9c866624d6_31 f :=
  opposed_iff _ _
example : probes check_cc9c866624d6_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834e46a74ef
原文节选
第三十八条（节选）　教育、住房和城乡建设、文化广电新闻出版、安监、工商等部门在作出相关行政许可前，应当依法核查有关消防行政许可文件。
阶段义务
-/
def check_cc9c866624d6_38 : Clause := .duty "教育、住房和城乡建设、文化广电新闻出版、安监、工商等部门在作出相关行政许可前" "" "依法核查有关消防行政许可文件"
theorem rule_cc9c866624d6_38 (f : Key → Fact) :
    evaluate check_cc9c866624d6_38 f = .opposed ↔ Opposed check_cc9c866624d6_38 f :=
  opposed_iff _ _
example : probes check_cc9c866624d6_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市生态补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c66013072c
原文节选
第十一条（节选）　条件具备时，市人民政府应当建立全市生态补偿资金统筹制度。
阶段义务
-/
def check_e4caa582a66f_11 : Clause := .duty "条件具备时" "市人民政府" "建立全市生态补偿资金统筹制度"
theorem rule_e4caa582a66f_11 (f : Key → Fact) :
    evaluate check_e4caa582a66f_11 f = .opposed ↔ Opposed check_e4caa582a66f_11 f :=
  opposed_iff _ _
example : probes check_e4caa582a66f_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc618642139e0
原文节选
第十四条（节选）　电梯交付使用前，建设单位应当完成电梯轿厢和井道的移动通信信号覆盖。
阶段义务
-/
def check_e4260a4354b5_14 : Clause := .duty "电梯交付使用前" "建设单位" "完成电梯轿厢和井道的移动通信信号覆盖"
theorem rule_e4260a4354b5_14 (f : Key → Fact) :
    evaluate check_e4260a4354b5_14 f = .opposed ↔ Opposed check_e4260a4354b5_14 f :=
  opposed_iff _ _
example : probes check_e4260a4354b5_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018435dcdbde1907
原文节选
第十八条（节选）　轨道交通线网规划批准后，应当设立控制保护区。
阶段义务
-/
def check_b805f67a0e0e_18 : Clause := .duty "轨道交通线网规划批准后" "" "设立控制保护区"
theorem rule_b805f67a0e0e_18 (f : Key → Fact) :
    evaluate check_b805f67a0e0e_18 f = .opposed ↔ Opposed check_b805f67a0e0e_18 f :=
  opposed_iff _ _
example : probes check_b805f67a0e0e_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f1861af20604
原文节选
第十九条（节选）　机关、国有企事业单位、使用财政资金的其他组织在新建、改建、扩建停车场时，应当同步规划、建设向社会错时开放停车的设施。
阶段义务
-/
def check_8c99fac24514_19 : Clause := .duty "机关、国有企事业单位、使用财政资金的其他组织在新建、改建、扩建停车场时" "" "同步规划、建设向社会错时开放停车的设施"
theorem rule_8c99fac24514_19 (f : Key → Fact) :
    evaluate check_8c99fac24514_19 f = .opposed ↔ Opposed check_8c99fac24514_19 f :=
  opposed_iff _ _
example : probes check_8c99fac24514_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市道路运输条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c6564c4d05e9
原文节选
第三十条（节选）　实施上路检查时，不得妨碍道路畅通。
阶段禁止
-/
def check_03489d847355_30 : Clause := .ban "实施上路检查时" "" "妨碍道路畅通"
theorem rule_03489d847355_30 (f : Key → Fact) :
    evaluate check_03489d847355_30 f = .opposed ↔ Opposed check_03489d847355_30 f :=
  opposed_iff _ _
example : probes check_03489d847355_30 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市道路运输条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c6564c4d05e9
原文节选
第四十三条（节选）　道路运输机构依法暂扣车辆时，应当告知当事人在规定期限内到指定地点接受处理。
阶段义务
-/
def check_03489d847355_43 : Clause := .duty "道路运输机构依法暂扣车辆时" "" "告知当事人在规定期限内到指定地点接受处理"
theorem rule_03489d847355_43 (f : Key → Fact) :
    evaluate check_03489d847355_43 f = .opposed ↔ Opposed check_03489d847355_43 f :=
  opposed_iff _ _
example : probes check_03489d847355_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8c229099a
原文节选
第十一条（节选）　文化主管部门在作出编制保护规划、实施重大非物质文化遗产保护工程和确定非物质文化遗产保护专项资金项目等决策时，应当听取专家、公众的意见和建议。
阶段义务
-/
def check_188240b1d970_11 : Clause := .duty "文化主管部门在作出编制保护规划、实施重大非物质文化遗产保护工程和确定非物质文化遗产保护专项资金项目等决策时" "" "听取专家、公众的意见和建议"
theorem rule_188240b1d970_11 (f : Key → Fact) :
    evaluate check_188240b1d970_11 f = .opposed ↔ Opposed check_188240b1d970_11 f :=
  opposed_iff _ _
example : probes check_188240b1d970_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
