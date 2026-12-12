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

/- 《银川市荣誉市民称号授予办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128131272539d
原文节选
第八条（节选）　荣誉市民因受到刑事追究或者有其他与荣誉市民称号不相称的行为并造成严重后果的，市人民政府应当提请市人民代表大会常务委员会撤销其荣誉市民称号。
条件义务
-/
def check_a1a482f196f5_8 : Clause := .duty "荣誉市民因受到刑事追究或者有其他与荣誉市民称号不相称的行为并造成严重后果的" "市人民政府" "提请市人民代表大会常务委员会撤销其荣誉市民称号"
theorem rule_a1a482f196f5_8 (f : Key → Fact) :
    evaluate check_a1a482f196f5_8 f = .opposed ↔ Opposed check_a1a482f196f5_8 f :=
  opposed_iff _ _
example : probes check_a1a482f196f5_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《银川市中小学校幼儿园用地规划和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a2d7b28bc
原文节选
第十一条（节选）　因城乡建设等确需临时占用中小学校、幼儿园规划预留用地的，应当按照有关规定办理临时用地手续。
条件义务
-/
def check_913ff38b5243_11 : Clause := .duty "因城乡建设等确需临时占用中小学校、幼儿园规划预留用地的" "" "按照有关规定办理临时用地手续"
theorem rule_913ff38b5243_11 (f : Key → Fact) :
    evaluate check_913ff38b5243_11 f = .opposed ↔ Opposed check_913ff38b5243_11 f :=
  opposed_iff _ _
example : probes check_913ff38b5243_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《银川市中小学生人身伤害事故防范与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823a62c65c6
原文节选
第二十六条（节选）　因学生、学生父母或者其他监护人的过错造成事故的，学生、学生父母或者其他监护人应当承担相应的责任。
条件义务
-/
def check_77ce52110c66_26 : Clause := .duty "因学生、学生父母或者其他监护人的过错造成事故的" "学生、学生父母或者其他监护人" "承担相应的责任"
theorem rule_77ce52110c66_26 (f : Key → Fact) :
    evaluate check_77ce52110c66_26 f = .opposed ↔ Opposed check_77ce52110c66_26 f :=
  opposed_iff _ _
example : probes check_77ce52110c66_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《银川市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284fbea60f8e
原文节选
第十三条（节选）　不列入会议议程的，应当向提案人说明。
条件义务
-/
def check_008ac7551bd8_13 : Clause := .duty "不列入会议议程的" "" "向提案人说明"
theorem rule_008ac7551bd8_13 (f : Key → Fact) :
    evaluate check_008ac7551bd8_13 f = .opposed ↔ Opposed check_008ac7551bd8_13 f :=
  opposed_iff _ _
example : probes check_008ac7551bd8_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《银川市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284fbea60f8e
原文节选
第二十九条（节选）　有关国家机关未能在期限内作出配套的具体规定的，应当向常务委员会说明情况。
条件义务
-/
def check_008ac7551bd8_29 : Clause := .duty "有关国家机关未能在期限内作出配套的具体规定的" "" "向常务委员会说明情况"
theorem rule_008ac7551bd8_29 (f : Key → Fact) :
    evaluate check_008ac7551bd8_29 f = .opposed ↔ Opposed check_008ac7551bd8_29 f :=
  opposed_iff _ _
example : probes check_008ac7551bd8_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《银川市人民代表大会常务委员会讨论决定重大事项条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0162b79b3e8c3804
原文节选
第九条（节选）　决定不提请市人大常委会审议的，应当向提案人作出说明。
条件义务
-/
def check_65b9e3a65d68_9 : Clause := .duty "决定不提请市人大常委会审议的" "" "向提案人作出说明"
theorem rule_65b9e3a65d68_9 (f : Key → Fact) :
    evaluate check_65b9e3a65d68_9 f = .opposed ↔ Opposed check_65b9e3a65d68_9 f :=
  opposed_iff _ _
example : probes check_65b9e3a65d68_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《银川市促进非公有制经济发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821f01963c5
原文节选
第三十条（节选）　非公有制经济组织及其科技人员需要进行科技成果鉴定或者科研奖项评定的，科技行政管理部门应当及时组织有关专家予以评审。
条件义务
-/
def check_00995239f6f3_30 : Clause := .duty "非公有制经济组织及其科技人员需要进行科技成果鉴定或者科研奖项评定的" "科技行政管理部门" "及时组织有关专家予以评审"
theorem rule_00995239f6f3_30 (f : Key → Fact) :
    evaluate check_00995239f6f3_30 f = .opposed ↔ Opposed check_00995239f6f3_30 f :=
  opposed_iff _ _
example : probes check_00995239f6f3_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《银川市停车场规划建设和车辆停放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3b36f616b18
原文节选
第十七条（节选）　设立临时经营性停车场的，应当采用公开招标的方式进行。
条件义务
-/
def check_ed070bb04c60_17 : Clause := .duty "设立临时经营性停车场的" "" "采用公开招标的方式进行"
theorem rule_ed070bb04c60_17 (f : Key → Fact) :
    evaluate check_ed070bb04c60_17 f = .opposed ↔ Opposed check_ed070bb04c60_17 f :=
  opposed_iff _ _
example : probes check_ed070bb04c60_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《银川市停车场规划建设和车辆停放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3b36f616b18
原文节选
第二十九条（节选）　因车辆驾驶人的过错造成停车场设施或者其他车辆损毁的，应当依法承担相应的赔偿责任。
条件义务
-/
def check_ed070bb04c60_29 : Clause := .duty "因车辆驾驶人的过错造成停车场设施或者其他车辆损毁的" "" "依法承担相应的赔偿责任"
theorem rule_ed070bb04c60_29 (f : Key → Fact) :
    evaluate check_ed070bb04c60_29 f = .opposed ↔ Opposed check_ed070bb04c60_29 f :=
  opposed_iff _ _
example : probes check_ed070bb04c60_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《银川市停车场规划建设和车辆停放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3b36f616b18
原文节选
第三十五条（节选）　公安机关交通管理部门应当对道路临时停车泊位每年至少评估一次，并适时进行调整。
并列义务
-/
def check_ed070bb04c60_35 : Clause := .both "公安机关交通管理部门" "对道路临时停车泊位每年至少评估一次" "适时进行调整"
theorem rule_ed070bb04c60_35 (f : Key → Fact) :
    evaluate check_ed070bb04c60_35 f = .opposed ↔ Opposed check_ed070bb04c60_35 f :=
  opposed_iff _ _
example : probes check_ed070bb04c60_35 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《银川市停车场规划建设和车辆停放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3b36f616b18
原文节选
第三十六条（节选）　公安机关交通管理部门根据大型活动或者其他特殊情况的需要对道路临时停车泊位进行临时调整的，应当将调整情况以显著标志予以告知。
条件义务
-/
def check_ed070bb04c60_36 : Clause := .duty "公安机关交通管理部门根据大型活动或者其他特殊情况的需要对道路临时停车泊位进行临时调整的" "" "将调整情况以显著标志予以告知"
theorem rule_ed070bb04c60_36 (f : Key → Fact) :
    evaluate check_ed070bb04c60_36 f = .opposed ↔ Opposed check_ed070bb04c60_36 f :=
  opposed_iff _ _
example : probes check_ed070bb04c60_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《银川市停车场规划建设和车辆停放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3b36f616b18
原文节选
第三十九条（节选）　没有规定停放地点的，应当停放在不影响其他车辆、行人通行的地点。
条件义务
-/
def check_ed070bb04c60_39 : Clause := .duty "没有规定停放地点的" "" "停放在不影响其他车辆、行人通行的地点"
theorem rule_ed070bb04c60_39 (f : Key → Fact) :
    evaluate check_ed070bb04c60_39 f = .opposed ↔ Opposed check_ed070bb04c60_39 f :=
  opposed_iff _ _
example : probes check_ed070bb04c60_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《银川市全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c746d70c408eb
原文节选
第二十九条（节选）　市、县（市）区人民政府应当对所有向公众开放体育设施的大中专院校、中小学校提供经费保障，并为其办理有关责任保险。
并列义务
-/
def check_4e84499d2e10_29 : Clause := .both "市、县（市）区人民政府" "对所有向公众开放体育设施的大中专院校、中小学校提供经费保障" "为其办理有关责任保险"
theorem rule_4e84499d2e10_29 (f : Key → Fact) :
    evaluate check_4e84499d2e10_29 f = .opposed ↔ Opposed check_4e84499d2e10_29 f :=
  opposed_iff _ _
example : probes check_4e84499d2e10_29 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《银川市公共安全监控报警系统管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd0f56150
原文节选
第十条（节选）　其他单位或个人确需在上款规定的场所和区域建设监控报警系统的，应当经公安机关批准。
条件义务
-/
def check_e87cadd6622b_10 : Clause := .duty "其他单位或个人确需在上款规定的场所和区域建设监控报警系统的" "" "经公安机关批准"
theorem rule_e87cadd6622b_10 (f : Key → Fact) :
    evaluate check_e87cadd6622b_10 f = .opposed ↔ Opposed check_e87cadd6622b_10 f :=
  opposed_iff _ _
example : probes check_e87cadd6622b_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《银川市公共安全监控报警系统管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd0f56150
原文节选
第十八条（节选）　公共场所安装监控报警系统的，应当设置明显的标识。
条件义务
-/
def check_e87cadd6622b_18 : Clause := .duty "公共场所安装监控报警系统的" "" "设置明显的标识"
theorem rule_e87cadd6622b_18 (f : Key → Fact) :
    evaluate check_e87cadd6622b_18 f = .opposed ↔ Opposed check_e87cadd6622b_18 f :=
  opposed_iff _ _
example : probes check_e87cadd6622b_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《银川市公共安全监控报警系统管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd0f56150
原文节选
第二十三条（节选）　其他行政管理部门因执法工作需要查阅、复制或者调取监控报警系统的信息资料的，应当经监控报警系统所在地县级以上公安机关批准。
条件义务
-/
def check_e87cadd6622b_23 : Clause := .duty "其他行政管理部门因执法工作需要查阅、复制或者调取监控报警系统的信息资料的" "" "经监控报警系统所在地县级以上公安机关批准"
theorem rule_e87cadd6622b_23 (f : Key → Fact) :
    evaluate check_e87cadd6622b_23 f = .opposed ↔ Opposed check_e87cadd6622b_23 f :=
  opposed_iff _ _
example : probes check_e87cadd6622b_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《银川市公共消火栓建设维护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282033f161c4
原文节选
第十四条（节选）　公安机关消防机构在消防监督检查或者灭火救援中发现公共消火栓、消防车取水设施不符合灭火救援使用要求的，应当书面报告本级人民政府。
条件义务
-/
def check_4396f13557cf_14 : Clause := .duty "公安机关消防机构在消防监督检查或者灭火救援中发现公共消火栓、消防车取水设施不符合灭火救援使用要求的" "" "书面报告本级人民政府"
theorem rule_4396f13557cf_14 (f : Key → Fact) :
    evaluate check_4396f13557cf_14 f = .opposed ↔ Opposed check_4396f13557cf_14 f :=
  opposed_iff _ _
example : probes check_4396f13557cf_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《银川市公共消火栓建设维护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282033f161c4
原文节选
第十五条（节选）　公共供水管网因故障或维修需要停水的，供水企业应当事先告知当地公安机关消防机构。
条件义务
-/
def check_4396f13557cf_15 : Clause := .duty "公共供水管网因故障或维修需要停水的" "供水企业" "事先告知当地公安机关消防机构"
theorem rule_4396f13557cf_15 (f : Key → Fact) :
    evaluate check_4396f13557cf_15 f = .opposed ↔ Opposed check_4396f13557cf_15 f :=
  opposed_iff _ _
example : probes check_4396f13557cf_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《银川市公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825de06684e
原文节选
第十五条（节选）　未经验收或者验收不合格的，不得交付使用。
条件禁止
-/
def check_136b1c01fea5_15 : Clause := .ban "未经验收或者验收不合格的" "" "交付使用"
theorem rule_136b1c01fea5_15 (f : Key → Fact) :
    evaluate check_136b1c01fea5_15 f = .opposed ↔ Opposed check_136b1c01fea5_15 f :=
  opposed_iff _ _
example : probes check_136b1c01fea5_15 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《银川市公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825de06684e
原文节选
第十八条（节选）　市政公用工程涉及公园用地的，应当采取避让措施。
条件义务
-/
def check_136b1c01fea5_18 : Clause := .duty "市政公用工程涉及公园用地的" "" "采取避让措施"
theorem rule_136b1c01fea5_18 (f : Key → Fact) :
    evaluate check_136b1c01fea5_18 f = .opposed ↔ Opposed check_136b1c01fea5_18 f :=
  opposed_iff _ _
example : probes check_136b1c01fea5_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《银川市公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825de06684e
原文节选
第三十二条（节选）　对发生地震等重大灾害需要进入公园避险的，公园管理机构应当引导。
条件义务
-/
def check_136b1c01fea5_32 : Clause := .duty "对发生地震等重大灾害需要进入公园避险的" "公园管理机构" "引导"
theorem rule_136b1c01fea5_32 (f : Key → Fact) :
    evaluate check_136b1c01fea5_32 f = .opposed ↔ Opposed check_136b1c01fea5_32 f :=
  opposed_iff _ _
example : probes check_136b1c01fea5_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《银川市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df017236bb6c40101d
原文节选
第六条（节选）　社区居（村）民委员会、住宅小区业主委员会应当召集居（村）民会议、业主大会就养犬的有关事项依法制定公约，并监督实施。
并列义务
-/
def check_16373920787c_6 : Clause := .both "社区居（村）民委员会、住宅小区业主委员会" "召集居（村）民会议、业主大会就养犬的有关事项依法制定公约" "监督实施"
theorem rule_16373920787c_6 (f : Key → Fact) :
    evaluate check_16373920787c_6 f = .opposed ↔ Opposed check_16373920787c_6 f :=
  opposed_iff _ _
example : probes check_16373920787c_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《银川市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885c91b3d89
原文节选
第二十五条（节选）　人力资源和社会保障主管部门发现本级或者下级人力资源和社会保障主管部门处罚决定不当的，应当予以纠正或者责令下级人力资源和社会保障主管部门改正。
条件义务
-/
def check_c4e0bfa237bb_25 : Clause := .duty "人力资源和社会保障主管部门发现本级或者下级人力资源和社会保障主管部门处罚决定不当的" "" "予以纠正或者责令下级人力资源和社会保障主管部门改正"
theorem rule_c4e0bfa237bb_25 (f : Key → Fact) :
    evaluate check_c4e0bfa237bb_25 f = .opposed ↔ Opposed check_c4e0bfa237bb_25 f :=
  opposed_iff _ _
example : probes check_c4e0bfa237bb_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《银川市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c814c7f18300d
原文节选
第三十条（节选）　单位和个人利用历史建筑的，应当符合相关保护要求。
条件义务
-/
def check_c0619fd4103b_30 : Clause := .duty "单位和个人利用历史建筑的" "" "符合相关保护要求"
theorem rule_c0619fd4103b_30 (f : Key → Fact) :
    evaluate check_c0619fd4103b_30 f = .opposed ↔ Opposed check_c0619fd4103b_30 f :=
  opposed_iff _ _
example : probes check_c0619fd4103b_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《银川市古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2c0fa21b7
原文节选
第八条（节选）　古树名木的养护单位或者个人变更的，应当到古树名木的管理部门办理养护责任转移手续。
条件义务
-/
def check_43ae04c9d50b_8 : Clause := .duty "古树名木的养护单位或者个人变更的" "" "到古树名木的管理部门办理养护责任转移手续"
theorem rule_43ae04c9d50b_8 (f : Key → Fact) :
    evaluate check_43ae04c9d50b_8 f = .opposed ↔ Opposed check_43ae04c9d50b_8 f :=
  opposed_iff _ _
example : probes check_43ae04c9d50b_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《银川市古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2c0fa21b7
原文节选
第十四条（节选）　征用土地或新建、改建、扩建的建设工程影响古树名木生长的，建设单位应当事先提出避让和保护措施并报市古树名木管理部门备案。
条件义务
-/
def check_43ae04c9d50b_14 : Clause := .duty "征用土地或新建、改建、扩建的建设工程影响古树名木生长的" "建设单位" "事先提出避让和保护措施并报市古树名木管理部门备案"
theorem rule_43ae04c9d50b_14 (f : Key → Fact) :
    evaluate check_43ae04c9d50b_14 f = .opposed ↔ Opposed check_43ae04c9d50b_14 f :=
  opposed_iff _ _
example : probes check_43ae04c9d50b_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《银川市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037c251812d4a
原文节选
第二十六条（节选）　在噪声敏感建筑物集中区域施工作业或者因施工作业可能造成严重污染的，应当优先使用低噪声施工工艺和设备。
条件义务
-/
def check_7ce56fcc2d7c_26 : Clause := .duty "在噪声敏感建筑物集中区域施工作业或者因施工作业可能造成严重污染的" "" "优先使用低噪声施工工艺和设备"
theorem rule_7ce56fcc2d7c_26 (f : Key → Fact) :
    evaluate check_7ce56fcc2d7c_26 f = .opposed ↔ Opposed check_7ce56fcc2d7c_26 f :=
  opposed_iff _ _
example : probes check_7ce56fcc2d7c_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《银川市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815eaf556b5
原文节选
第八条（节选）　涉及占用临时用地的，应当符合临时用地规划相关规定。
条件义务
-/
def check_42b2fb308f78_8 : Clause := .duty "涉及占用临时用地的" "" "符合临时用地规划相关规定"
theorem rule_42b2fb308f78_8 (f : Key → Fact) :
    evaluate check_42b2fb308f78_8 f = .opposed ↔ Opposed check_42b2fb308f78_8 f :=
  opposed_iff _ _
example : probes check_42b2fb308f78_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《银川市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815eaf556b5
原文节选
第十七条（节选）　确需变更的，应当办理规划变更手续。
条件义务
-/
def check_42b2fb308f78_17 : Clause := .duty "确需变更的" "" "办理规划变更手续"
theorem rule_42b2fb308f78_17 (f : Key → Fact) :
    evaluate check_42b2fb308f78_17 f = .opposed ↔ Opposed check_42b2fb308f78_17 f :=
  opposed_iff _ _
example : probes check_42b2fb308f78_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《银川市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815eaf556b5
原文节选
第二十一条（节选）　地下管线破损、缺失、老化的，应当及时修复、更新。
条件义务
-/
def check_42b2fb308f78_21 : Clause := .duty "地下管线破损、缺失、老化的" "" "及时修复、更新"
theorem rule_42b2fb308f78_21 (f : Key → Fact) :
    evaluate check_42b2fb308f78_21 f = .opposed ↔ Opposed check_42b2fb308f78_21 f :=
  opposed_iff _ _
example : probes check_42b2fb308f78_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《银川市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6e2ef3426f2c
原文节选
第二十三条（节选）　经初审认为需要修改的，应当组织由专家、利害关系人和有关部门参加的听证或者评估、论证会。
条件义务
-/
def check_1b8f1ea5abd0_23 : Clause := .duty "经初审认为需要修改的" "" "组织由专家、利害关系人和有关部门参加的听证或者评估、论证会"
theorem rule_1b8f1ea5abd0_23 (f : Key → Fact) :
    evaluate check_1b8f1ea5abd0_23 f = .opposed ↔ Opposed check_1b8f1ea5abd0_23 f :=
  opposed_iff _ _
example : probes check_1b8f1ea5abd0_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《银川市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6e2ef3426f2c
原文节选
第三十二条（节选）　在城市、镇规划区内进行临时建设的，应当经自然资源主管部门批准。
条件义务
-/
def check_1b8f1ea5abd0_32 : Clause := .duty "在城市、镇规划区内进行临时建设的" "" "经自然资源主管部门批准"
theorem rule_1b8f1ea5abd0_32 (f : Key → Fact) :
    evaluate check_1b8f1ea5abd0_32 f = .opposed ↔ Opposed check_1b8f1ea5abd0_32 f :=
  opposed_iff _ _
example : probes check_1b8f1ea5abd0_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《银川市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6e2ef3426f2c
原文节选
第三十四条（节选）　派驻地人民政府拒不纠正城乡规划违法行为的，市人民政府应当责令其改正。
条件义务
-/
def check_1b8f1ea5abd0_34 : Clause := .duty "派驻地人民政府拒不纠正城乡规划违法行为的" "市人民政府" "责令其改正"
theorem rule_1b8f1ea5abd0_34 (f : Key → Fact) :
    evaluate check_1b8f1ea5abd0_34 f = .opposed ↔ Opposed check_1b8f1ea5abd0_34 f :=
  opposed_iff _ _
example : probes check_1b8f1ea5abd0_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《银川市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d7339cb1354c
原文节选
第十二条（节选）　城市供水工程未经验收或者验收不合格的，不得投入使用。
条件禁止
-/
def check_148f56f02fb0_12 : Clause := .ban "城市供水工程未经验收或者验收不合格的" "" "投入使用"
theorem rule_148f56f02fb0_12 (f : Key → Fact) :
    evaluate check_148f56f02fb0_12 f = .opposed ↔ Opposed check_148f56f02fb0_12 f :=
  opposed_iff _ _
example : probes check_148f56f02fb0_12 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《银川市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d7339cb1354c
原文节选
第十四条（节选）　在城市供水管道上接管用水、改装、复装供水设施的，应当经城市供水企业同意。
条件义务
-/
def check_148f56f02fb0_14 : Clause := .duty "在城市供水管道上接管用水、改装、复装供水设施的" "" "经城市供水企业同意"
theorem rule_148f56f02fb0_14 (f : Key → Fact) :
    evaluate check_148f56f02fb0_14 f = .opposed ↔ Opposed check_148f56f02fb0_14 f :=
  opposed_iff _ _
example : probes check_148f56f02fb0_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《银川市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d7339cb1354c
原文节选
第二十条（节选）　因城市建设需要拆除城市供水设施的，建设单位应当予以重建或者补偿。
条件义务
-/
def check_148f56f02fb0_20 : Clause := .duty "因城市建设需要拆除城市供水设施的" "建设单位" "予以重建或者补偿"
theorem rule_148f56f02fb0_20 (f : Key → Fact) :
    evaluate check_148f56f02fb0_20 f = .opposed ↔ Opposed check_148f56f02fb0_20 f :=
  opposed_iff _ _
example : probes check_148f56f02fb0_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《银川市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d7339cb1354c
原文节选
第二十二条（节选）　城市供水企业应当建立健全供水水质检测制度，并向相关部门报送水质报表和检测资料。
并列义务
-/
def check_148f56f02fb0_22 : Clause := .both "城市供水企业" "建立健全供水水质检测制度" "向相关部门报送水质报表和检测资料"
theorem rule_148f56f02fb0_22 (f : Key → Fact) :
    evaluate check_148f56f02fb0_22 f = .opposed ↔ Opposed check_148f56f02fb0_22 f :=
  opposed_iff _ _
example : probes check_148f56f02fb0_22 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《银川市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d7339cb1354c
原文节选
第三十一条（节选）　因注册水表发生故障或者由于其他原因无法抄表计量的，应当根据用户前三个月平均用水量计算水费。
条件义务
-/
def check_148f56f02fb0_31 : Clause := .duty "因注册水表发生故障或者由于其他原因无法抄表计量的" "" "根据用户前三个月平均用水量计算水费"
theorem rule_148f56f02fb0_31 (f : Key → Fact) :
    evaluate check_148f56f02fb0_31 f = .opposed ↔ Opposed check_148f56f02fb0_31 f :=
  opposed_iff _ _
example : probes check_148f56f02fb0_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《银川市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d7339cb1354c
原文节选
第四十五条（节选）　在城市节约用水工作中成绩显著的，市、县（市）人民政府应当予以表彰和奖励。
条件义务
-/
def check_148f56f02fb0_45 : Clause := .duty "在城市节约用水工作中成绩显著的" "市、县（市）人民政府" "予以表彰和奖励"
theorem rule_148f56f02fb0_45 (f : Key → Fact) :
    evaluate check_148f56f02fb0_45 f = .opposed ↔ Opposed check_148f56f02fb0_45 f :=
  opposed_iff _ _
example : probes check_148f56f02fb0_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《银川市城市供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101638fe39e3b3ae3
原文节选
第八条（节选）　既有建筑未实行建筑节能和分户控制的，应当对供热系统进行分户计量、温度调控改造。
条件义务
-/
def check_7643bc850a98_8 : Clause := .duty "既有建筑未实行建筑节能和分户控制的" "" "对供热系统进行分户计量、温度调控改造"
theorem rule_7643bc850a98_8 (f : Key → Fact) :
    evaluate check_7643bc850a98_8 f = .opposed ↔ Opposed check_7643bc850a98_8 f :=
  opposed_iff _ _
example : probes check_7643bc850a98_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《银川市城市供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101638fe39e3b3ae3
原文节选
第十条（节选）　按照规划建设的供热工程需要穿越某一地段、空间或者建筑物的，产权单位或产权人应当予以配合。
条件义务
-/
def check_7643bc850a98_10 : Clause := .duty "按照规划建设的供热工程需要穿越某一地段、空间或者建筑物的" "产权单位或产权人" "予以配合"
theorem rule_7643bc850a98_10 (f : Key → Fact) :
    evaluate check_7643bc850a98_10 f = .opposed ↔ Opposed check_7643bc850a98_10 f :=
  opposed_iff _ _
example : probes check_7643bc850a98_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《银川市城市供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101638fe39e3b3ae3
原文节选
第三十二条（节选）　因抢修供热设施给单位或个人造成损失的，应当给予补偿。
条件义务
-/
def check_7643bc850a98_32 : Clause := .duty "因抢修供热设施给单位或个人造成损失的" "" "给予补偿"
theorem rule_7643bc850a98_32 (f : Key → Fact) :
    evaluate check_7643bc850a98_32 f = .opposed ↔ Opposed check_7643bc850a98_32 f :=
  opposed_iff _ _
example : probes check_7643bc850a98_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《银川市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dd02ec0212d36
原文节选
第二十二条（节选）　需暂扣道路运输证或者车辆的，应当向当事人出具凭证。
条件义务
-/
def check_c8cff48f3701_22 : Clause := .duty "需暂扣道路运输证或者车辆的" "" "向当事人出具凭证"
theorem rule_c8cff48f3701_22 (f : Key → Fact) :
    evaluate check_c8cff48f3701_22 f = .opposed ↔ Opposed check_c8cff48f3701_22 f :=
  opposed_iff _ _
example : probes check_c8cff48f3701_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《银川市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194072170bc25be
原文节选
第二十四条（节选）　房地产经纪机构销售商品房的，应当向商品房购买人出具商品房的有关证明文件和商品房销售委托书。
条件义务
-/
def check_1b968d79ad37_24 : Clause := .duty "房地产经纪机构销售商品房的" "" "向商品房购买人出具商品房的有关证明文件和商品房销售委托书"
theorem rule_1b968d79ad37_24 (f : Key → Fact) :
    evaluate check_1b968d79ad37_24 f = .opposed ↔ Opposed check_1b968d79ad37_24 f :=
  opposed_iff _ _
example : probes check_1b968d79ad37_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《银川市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f3af5b241062
原文节选
第二十三条（节选）　市、县（市）区人民政府应当推进城市更新专项规划实施，并保障土地、财政、投融资等政策的落实。
并列义务
-/
def check_919a965d6b6f_23 : Clause := .both "市、县（市）区人民政府" "推进城市更新专项规划实施" "保障土地、财政、投融资等政策的落实"
theorem rule_919a965d6b6f_23 (f : Key → Fact) :
    evaluate check_919a965d6b6f_23 f = .opposed ↔ Opposed check_919a965d6b6f_23 f :=
  opposed_iff _ _
example : probes check_919a965d6b6f_23 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《银川市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d5dc2ca4af6
原文节选
第十六条（节选）　经批准或者备案临时占用、挖掘城市道路的，不得擅自移动位置、扩大面积或者延长时限。
条件禁止
-/
def check_bf4c1a855f11_16 : Clause := .ban "经批准或者备案临时占用、挖掘城市道路的" "" "擅自移动位置、扩大面积或者延长时限"
theorem rule_bf4c1a855f11_16 (f : Key → Fact) :
    evaluate check_bf4c1a855f11_16 f = .opposed ↔ Opposed check_bf4c1a855f11_16 f :=
  opposed_iff _ _
example : probes check_bf4c1a855f11_16 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《银川市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d5dc2ca4af6
原文节选
第四十一条（节选）　经批准的，应当承担变动、拆除、迁移的费用。
条件义务
-/
def check_bf4c1a855f11_41 : Clause := .duty "经批准的" "" "承担变动、拆除、迁移的费用"
theorem rule_bf4c1a855f11_41 (f : Key → Fact) :
    evaluate check_bf4c1a855f11_41 f = .opposed ↔ Opposed check_bf4c1a855f11_41 f :=
  opposed_iff _ _
example : probes check_bf4c1a855f11_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《银川市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037e0822225a5
原文节选
第七条（节选）　建筑垃圾违法处置投诉属其他部门管理的，应当及时转交相关部门查处。
条件义务
-/
def check_254ddd4837d0_7 : Clause := .duty "建筑垃圾违法处置投诉属其他部门管理的" "" "及时转交相关部门查处"
theorem rule_254ddd4837d0_7 (f : Key → Fact) :
    evaluate check_254ddd4837d0_7 f = .opposed ↔ Opposed check_254ddd4837d0_7 f :=
  opposed_iff _ _
example : probes check_254ddd4837d0_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《银川市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037e0822225a5
原文节选
第十二条（节选）　建设工程项目需要排放建筑垃圾的，施工单位应当向县（市、区）城市管理部门进行建筑垃圾处理方案备案并办理城市建筑垃圾排放核准。
条件义务
-/
def check_254ddd4837d0_12 : Clause := .duty "建设工程项目需要排放建筑垃圾的" "施工单位" "向县（市、区）城市管理部门进行建筑垃圾处理方案备案并办理城市建筑垃圾排放核准"
theorem rule_254ddd4837d0_12 (f : Key → Fact) :
    evaluate check_254ddd4837d0_12 f = .opposed ↔ Opposed check_254ddd4837d0_12 f :=
  opposed_iff _ _
example : probes check_254ddd4837d0_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《银川市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037e0822225a5
原文节选
第二十三条（节选）　消纳场达到原设计容量或者因其他原因导致无法继续消纳的，应当书面告知城市管理部门。
条件义务
-/
def check_254ddd4837d0_23 : Clause := .duty "消纳场达到原设计容量或者因其他原因导致无法继续消纳的" "" "书面告知城市管理部门"
theorem rule_254ddd4837d0_23 (f : Key → Fact) :
    evaluate check_254ddd4837d0_23 f = .opposed ↔ Opposed check_254ddd4837d0_23 f :=
  opposed_iff _ _
example : probes check_254ddd4837d0_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《银川市建筑节能管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128152b5a55d8
原文节选
第十一条（节选）　既有建筑未实行建筑节能和分户控制的，应当对供热系统进行分户计量、温度调控改造。
条件义务
-/
def check_7a9044e63150_11 : Clause := .duty "既有建筑未实行建筑节能和分户控制的" "" "对供热系统进行分户计量、温度调控改造"
theorem rule_7a9044e63150_11 (f : Key → Fact) :
    evaluate check_7a9044e63150_11 f = .opposed ↔ Opposed check_7a9044e63150_11 f :=
  opposed_iff _ _
example : probes check_7a9044e63150_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《银川市建筑节能管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128152b5a55d8
原文节选
第十四条（节选）　按照合同约定由建设单位采购墙体材料、保温材料、门窗、采暖制冷系统和照明设备的，建设单位应当保证其符合施工图设计文件要求。
条件义务
-/
def check_7a9044e63150_14 : Clause := .duty "按照合同约定由建设单位采购墙体材料、保温材料、门窗、采暖制冷系统和照明设备的" "建设单位" "保证其符合施工图设计文件要求"
theorem rule_7a9044e63150_14 (f : Key → Fact) :
    evaluate check_7a9044e63150_14 f = .opposed ↔ Opposed check_7a9044e63150_14 f :=
  opposed_iff _ _
example : probes check_7a9044e63150_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《银川市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d9f14bf76bc
原文节选
第十三条（节选）　志愿服务组织安排志愿者参与的志愿服务活动需要专门知识、专业技能的，应当对志愿者开展相关培训。
条件义务
-/
def check_ce6b0e3ee5d8_13 : Clause := .duty "志愿服务组织安排志愿者参与的志愿服务活动需要专门知识、专业技能的" "" "对志愿者开展相关培训"
theorem rule_ce6b0e3ee5d8_13 (f : Key → Fact) :
    evaluate check_ce6b0e3ee5d8_13 f = .opposed ↔ Opposed check_ce6b0e3ee5d8_13 f :=
  opposed_iff _ _
example : probes check_ce6b0e3ee5d8_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《银川市户外广告设施设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef416f6ce27be
原文节选
第十六条（节选）　取得户外广告设施设置许可的设置者发布户外广告的，应当依法向工商行政管理部门申请办理户外广告登记。
条件义务
-/
def check_eb1a1ed4a351_16 : Clause := .duty "取得户外广告设施设置许可的设置者发布户外广告的" "" "依法向工商行政管理部门申请办理户外广告登记"
theorem rule_eb1a1ed4a351_16 (f : Key → Fact) :
    evaluate check_eb1a1ed4a351_16 f = .opposed ↔ Opposed check_eb1a1ed4a351_16 f :=
  opposed_iff _ _
example : probes check_eb1a1ed4a351_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《银川市房地产经纪管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820f21b629c
原文节选
第十一条（节选）　房地产经纪机构开展经纪业务的，应当签订书面的经纪合同。
条件义务
-/
def check_8ceb8cde86d1_11 : Clause := .duty "房地产经纪机构开展经纪业务的" "" "签订书面的经纪合同"
theorem rule_8ceb8cde86d1_11 (f : Key → Fact) :
    evaluate check_8ceb8cde86d1_11 f = .opposed ↔ Opposed check_8ceb8cde86d1_11 f :=
  opposed_iff _ _
example : probes check_8ceb8cde86d1_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《银川市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3ed8300d084f
原文节选
第十六条（节选）　意见、建议被采纳的，应当给予表扬、奖励。
条件义务
-/
def check_c8cd96b0ebe2_16 : Clause := .duty "意见、建议被采纳的" "" "给予表扬、奖励"
theorem rule_c8cd96b0ebe2_16 (f : Key → Fact) :
    evaluate check_c8cd96b0ebe2_16 f = .opposed ↔ Opposed check_c8cd96b0ebe2_16 f :=
  opposed_iff _ _
example : probes check_c8cd96b0ebe2_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《银川市智慧城市建设促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816a76a574f
原文节选
第十五条（节选）　新建、改动或者迁移智慧城市信息基础设施的，应当符合智慧城市发展总体规划。
条件义务
-/
def check_92b08fe211a7_15 : Clause := .duty "新建、改动或者迁移智慧城市信息基础设施的" "" "符合智慧城市发展总体规划"
theorem rule_92b08fe211a7_15 (f : Key → Fact) :
    evaluate check_92b08fe211a7_15 f = .opposed ↔ Opposed check_92b08fe211a7_15 f :=
  opposed_iff _ _
example : probes check_92b08fe211a7_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《银川市机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a037cb1c2a474b
原文节选
第十一条（节选）　未经检验合格的，公安机关交通管理部门不得核发安全技术检验合格标志。
条件禁止
-/
def check_ea280a278b33_11 : Clause := .ban "未经检验合格的" "公安机关交通管理部门" "核发安全技术检验合格标志"
theorem rule_ea280a278b33_11 (f : Key → Fact) :
    evaluate check_ea280a278b33_11 f = .opposed ↔ Opposed check_ea280a278b33_11 f :=
  opposed_iff _ _
example : probes check_ea280a278b33_11 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《银川市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037fc261826b3
原文节选
第四条（节选）　市、县（市、区）人民政府应当将水资源开发、利用、节约、保护和管理的主要指标纳入经济社会发展综合评价体系，并建立水资源管理责任和考核制度。
并列义务
-/
def check_7a952116babf_4 : Clause := .both "市、县（市、区）人民政府" "将水资源开发、利用、节约、保护和管理的主要指标纳入经济社会发展综合评价体系" "建立水资源管理责任和考核制度"
theorem rule_7a952116babf_4 (f : Key → Fact) :
    evaluate check_7a952116babf_4 f = .opposed ↔ Opposed check_7a952116babf_4 f :=
  opposed_iff _ _
example : probes check_7a952116babf_4 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《银川市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037fc261826b3
原文节选
第三十四条（节选）　单位和个人利用取水工程或者设施直接从河流、湖泊或者地下取用水资源的，应当按照法律、法规申请领取取水许可证。
条件义务
-/
def check_7a952116babf_34 : Clause := .duty "单位和个人利用取水工程或者设施直接从河流、湖泊或者地下取用水资源的" "" "按照法律、法规申请领取取水许可证"
theorem rule_7a952116babf_34 (f : Key → Fact) :
    evaluate check_7a952116babf_34 f = .opposed ↔ Opposed check_7a952116babf_34 f :=
  opposed_iff _ _
example : probes check_7a952116babf_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《银川市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194071e20c9373e
原文节选
第十五条（节选）　建设项目的海绵城市设施未经验收或者验收不合格的，不得交付使用。
条件禁止
-/
def check_3d73bede9706_15 : Clause := .ban "建设项目的海绵城市设施未经验收或者验收不合格的" "" "交付使用"
theorem rule_3d73bede9706_15 (f : Key → Fact) :
    evaluate check_3d73bede9706_15 f = .opposed ↔ Opposed check_3d73bede9706_15 f :=
  opposed_iff _ _
example : probes check_3d73bede9706_15 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《银川市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5ab01e0781
原文节选
第十六条（节选）　采取限制用气措施的，应当优先保障居民生活用气、集中供热用气以及医院、学校、公交车等民生用气。
条件义务
-/
def check_874ad26f884a_16 : Clause := .duty "采取限制用气措施的" "" "优先保障居民生活用气、集中供热用气以及医院、学校、公交车等民生用气"
theorem rule_874ad26f884a_16 (f : Key → Fact) :
    evaluate check_874ad26f884a_16 f = .opposed ↔ Opposed check_874ad26f884a_16 f :=
  opposed_iff _ _
example : probes check_874ad26f884a_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《银川市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5ab01e0781
原文节选
第三十四条（节选）　在检查中发现燃气安全事故隐患的，应当责令立即排除。
条件义务
-/
def check_874ad26f884a_34 : Clause := .duty "在检查中发现燃气安全事故隐患的" "" "责令立即排除"
theorem rule_874ad26f884a_34 (f : Key → Fact) :
    evaluate check_874ad26f884a_34 f = .opposed ↔ Opposed check_874ad26f884a_34 f :=
  opposed_iff _ _
example : probes check_874ad26f884a_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《银川市牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820fa2d62a4
原文节选
第十二条（节选）　因设置单位维护管理不善导致牌匾标识造成他人人身财产损害的，设置单位应当依法承担法律责任。
条件义务
-/
def check_246ce45bf2fa_12 : Clause := .duty "因设置单位维护管理不善导致牌匾标识造成他人人身财产损害的" "设置单位" "依法承担法律责任"
theorem rule_246ce45bf2fa_12 (f : Key → Fact) :
    evaluate check_246ce45bf2fa_12 f = .opposed ↔ Opposed check_246ce45bf2fa_12 f :=
  opposed_iff _ _
example : probes check_246ce45bf2fa_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《银川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a037de5aef4984
原文节选
第十四条（节选）　现有的生活垃圾分类收集设施不符合国家、自治区有关环境卫生规定的，应当按照规定逐步改造。
条件义务
-/
def check_2ca310dfe2c6_14 : Clause := .duty "现有的生活垃圾分类收集设施不符合国家、自治区有关环境卫生规定的" "" "按照规定逐步改造"
theorem rule_2ca310dfe2c6_14 (f : Key → Fact) :
    evaluate check_2ca310dfe2c6_14 f = .opposed ↔ Opposed check_2ca310dfe2c6_14 f :=
  opposed_iff _ _
example : probes check_2ca310dfe2c6_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《银川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a037de5aef4984
原文节选
第十七条（节选）　电子商务经营者在本市销售商品需要使用快递服务的，应当选择使用环保包装材料的快递企业。
条件义务
-/
def check_2ca310dfe2c6_17 : Clause := .duty "电子商务经营者在本市销售商品需要使用快递服务的" "" "选择使用环保包装材料的快递企业"
theorem rule_2ca310dfe2c6_17 (f : Key → Fact) :
    evaluate check_2ca310dfe2c6_17 f = .opposed ↔ Opposed check_2ca310dfe2c6_17 f :=
  opposed_iff _ _
example : probes check_2ca310dfe2c6_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《银川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a037de5aef4984
原文节选
第三十五条（节选）　生活垃圾主管部门应当对生活垃圾经营性收集、运输、处置企业报告的情况进行分析，并会同街道办事处、乡（镇）人民政府加强对相关住宅区、农村集中居住区和单位的指导督促。
并列义务
-/
def check_2ca310dfe2c6_35 : Clause := .both "生活垃圾主管部门" "对生活垃圾经营性收集、运输、处置企业报告的情况进行分析" "会同街道办事处、乡（镇）人民政府加强对相关住宅区、农村集中居住区和单位的指导督促"
theorem rule_2ca310dfe2c6_35 (f : Key → Fact) :
    evaluate check_2ca310dfe2c6_35 f = .opposed ↔ Opposed check_2ca310dfe2c6_35 f :=
  opposed_iff _ _
example : probes check_2ca310dfe2c6_35 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《银川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a037de5aef4984
原文节选
第三十七条（节选）　对厨余垃圾实行就地就近无害化处置或者资源化利用的，应当符合环境污染防治相关规定。
条件义务
-/
def check_2ca310dfe2c6_37 : Clause := .duty "对厨余垃圾实行就地就近无害化处置或者资源化利用的" "" "符合环境污染防治相关规定"
theorem rule_2ca310dfe2c6_37 (f : Key → Fact) :
    evaluate check_2ca310dfe2c6_37 f = .opposed ↔ Opposed check_2ca310dfe2c6_37 f :=
  opposed_iff _ _
example : probes check_2ca310dfe2c6_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《银川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a037de5aef4984
原文节选
第三十八条（节选）　市、县（市、区）人民政府应当安排专项经费用于生活垃圾源头减量、分类管理、循环利用的技术创新、科学研究以及有关设施的建设和维护，并纳入本级政府财政预算。
并列义务
-/
def check_2ca310dfe2c6_38 : Clause := .both "市、县（市、区）人民政府" "安排专项经费用于生活垃圾源头减量、分类管理、循环利用的技术创新、科学研究以及有关设施的建设和维护" "纳入本级政府财政预算"
theorem rule_2ca310dfe2c6_38 (f : Key → Fact) :
    evaluate check_2ca310dfe2c6_38 f = .opposed ↔ Opposed check_2ca310dfe2c6_38 f :=
  opposed_iff _ _
example : probes check_2ca310dfe2c6_38 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《银川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a037de5aef4984
原文节选
第三十九条（节选）　市、县（市、区）人民政府应当建立健全生活垃圾源头减量和分类的综合考核制度，并将考核结果纳入政府绩效考核体系。
并列义务
-/
def check_2ca310dfe2c6_39 : Clause := .both "市、县（市、区）人民政府" "建立健全生活垃圾源头减量和分类的综合考核制度" "将考核结果纳入政府绩效考核体系"
theorem rule_2ca310dfe2c6_39 (f : Key → Fact) :
    evaluate check_2ca310dfe2c6_39 f = .opposed ↔ Opposed check_2ca310dfe2c6_39 f :=
  opposed_iff _ _
example : probes check_2ca310dfe2c6_39 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《银川市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ec7c86028
原文节选
第八条（节选）　涉及行政审批、许可、登记的，应当公布办理的条件、程序、期限、收费等事项。
条件义务
-/
def check_2ce60144cea6_8 : Clause := .duty "涉及行政审批、许可、登记的" "" "公布办理的条件、程序、期限、收费等事项"
theorem rule_2ce60144cea6_8 (f : Key → Fact) :
    evaluate check_2ce60144cea6_8 f = .opposed ↔ Opposed check_2ce60144cea6_8 f :=
  opposed_iff _ _
example : probes check_2ce60144cea6_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《银川市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ec7c86028
原文节选
第二十一条（节选）　行政执法主体实行行政执法责任制成绩显著的，本级人民政府应当给予表彰和奖励。
条件义务
-/
def check_2ce60144cea6_21 : Clause := .duty "行政执法主体实行行政执法责任制成绩显著的" "本级人民政府" "给予表彰和奖励"
theorem rule_2ce60144cea6_21 (f : Key → Fact) :
    evaluate check_2ce60144cea6_21 f = .opposed ↔ Opposed check_2ce60144cea6_21 f :=
  opposed_iff _ _
example : probes check_2ce60144cea6_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《银川市西夏陵世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9f62ac3533f
原文节选
第二十七条（节选）　依托西夏陵开展相关经营活动的，应当符合西夏陵保护管理规划要求。
条件义务
-/
def check_0214f6837fd9_27 : Clause := .duty "依托西夏陵开展相关经营活动的" "" "符合西夏陵保护管理规划要求"
theorem rule_0214f6837fd9_27 (f : Key → Fact) :
    evaluate check_0214f6837fd9_27 f = .opposed ↔ Opposed check_0214f6837fd9_27 f :=
  opposed_iff _ _
example : probes check_0214f6837fd9_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《银川市贺兰山岩画保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288395e23c02
原文节选
第十五条（节选）　经批准在贺兰山岩画保护范围内进行考古调查、发掘勘探等活动的，应当由市文物行政部门和岩画管理机构派专业人员参与。
条件义务
-/
def check_00cc04e32c86_15 : Clause := .duty "经批准在贺兰山岩画保护范围内进行考古调查、发掘勘探等活动的" "" "由市文物行政部门和岩画管理机构派专业人员参与"
theorem rule_00cc04e32c86_15 (f : Key → Fact) :
    evaluate check_00cc04e32c86_15 f = .opposed ↔ Opposed check_00cc04e32c86_15 f :=
  opposed_iff _ _
example : probes check_00cc04e32c86_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《银川市防空地下室建设和管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd02dc0153a36
原文节选
第二十三条（节选）　单位和个人在防空地下室进行经营活动的，应当报经市人防主管部门审查批准。
条件义务
-/
def check_2057fc132fb9_23 : Clause := .duty "单位和个人在防空地下室进行经营活动的" "" "报经市人防主管部门审查批准"
theorem rule_2057fc132fb9_23 (f : Key → Fact) :
    evaluate check_2057fc132fb9_23 f = .opposed ↔ Opposed check_2057fc132fb9_23 f :=
  opposed_iff _ _
example : probes check_2057fc132fb9_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
