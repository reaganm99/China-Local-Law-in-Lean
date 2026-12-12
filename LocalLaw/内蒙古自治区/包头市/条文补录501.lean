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

/- 《包头市义务植树条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cbbd46215c12
原文节选
第十九条（节选）　义务植树任务完成后，市和旗县区人民政府林业和草原行政主管部门应当对义务植树任务完成情况进行检查验收。
阶段义务
-/
def check_f22c9cd98c73_19 : Clause := .duty "义务植树任务完成后" "市和旗县区人民政府林业和草原行政主管部门" "对义务植树任务完成情况进行检查验收"
theorem rule_f22c9cd98c73_19 (f : Key → Fact) :
    evaluate check_f22c9cd98c73_19 f = .opposed ↔ Opposed check_f22c9cd98c73_19 f :=
  opposed_iff _ _
example : probes check_f22c9cd98c73_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《包头市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b964cfe23a9
原文节选
第四十二条（节选）　市人民代表大会财政经济委员会进行初步审查时，应当邀请市人民代表大会有关代表参加。
阶段义务
-/
def check_d46332588422_42 : Clause := .duty "市人民代表大会财政经济委员会进行初步审查时" "" "邀请市人民代表大会有关代表参加"
theorem rule_d46332588422_42 (f : Key → Fact) :
    evaluate check_d46332588422_42 f = .opposed ↔ Opposed check_d46332588422_42 f :=
  opposed_iff _ _
example : probes check_d46332588422_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《包头市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056db4adc76bf
原文节选
第十一条（节选）　建设项目实施时，应当配套建设公共输（配）水主干管线及相关设施。
阶段义务
-/
def check_dd076b7da067_11 : Clause := .duty "建设项目实施时" "" "配套建设公共输（配）水主干管线及相关设施"
theorem rule_dd076b7da067_11 (f : Key → Fact) :
    evaluate check_dd076b7da067_11 f = .opposed ↔ Opposed check_dd076b7da067_11 f :=
  opposed_iff _ _
example : probes check_dd076b7da067_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《包头市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056db4adc76bf
原文节选
第三十四条（节选）　用水户因抢修供水设施需要关闭相关闸阀时，供水单位应当给予配合。
阶段义务
-/
def check_dd076b7da067_34 : Clause := .duty "用水户因抢修供水设施需要关闭相关闸阀时" "供水单位" "给予配合"
theorem rule_dd076b7da067_34 (f : Key → Fact) :
    evaluate check_dd076b7da067_34 f = .opposed ↔ Opposed check_dd076b7da067_34 f :=
  opposed_iff _ _
example : probes check_dd076b7da067_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《包头市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056db4adc76bf
原文节选
第四十二条（节选）　供水水质可能对人体健康造成损害时，应当立即停止供水。
阶段义务
-/
def check_dd076b7da067_42 : Clause := .duty "供水水质可能对人体健康造成损害时" "" "立即停止供水"
theorem rule_dd076b7da067_42 (f : Key → Fact) :
    evaluate check_dd076b7da067_42 f = .opposed ↔ Opposed check_dd076b7da067_42 f :=
  opposed_iff _ _
example : probes check_dd076b7da067_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《包头市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056db4adc76bf
原文节选
第五十六条（节选）　水表发生故障无法抄收时，应当及时排除故障。
阶段义务
-/
def check_dd076b7da067_56 : Clause := .duty "水表发生故障无法抄收时" "" "及时排除故障"
theorem rule_dd076b7da067_56 (f : Key → Fact) :
    evaluate check_dd076b7da067_56 f = .opposed ↔ Opposed check_dd076b7da067_56 f :=
  opposed_iff _ _
example : probes check_dd076b7da067_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《包头市商业网点规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7a90f16a1
原文节选
第十四条（节选）　在新建和改建的居民住宅小区时，规划行政主管部门应当按照国家有关规定和需要规划配套商业网点。
阶段义务
-/
def check_16cacf10d39e_14 : Clause := .duty "在新建和改建的居民住宅小区时" "规划行政主管部门" "按照国家有关规定和需要规划配套商业网点"
theorem rule_16cacf10d39e_14 (f : Key → Fact) :
    evaluate check_16cacf10d39e_14 f = .opposed ↔ Opposed check_16cacf10d39e_14 f :=
  opposed_iff _ _
example : probes check_16cacf10d39e_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《包头市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dd5d3c76ff
原文节选
第四条（节选）　未经批准，任何单位和个人不得擅自决定对地名进行命名、更名。
批准或同意等前提
-/
def check_be39493878b4_4 : Clause := .ban "未经批准" "任何单位和个人" "擅自决定对地名进行命名、更名"
theorem rule_be39493878b4_4 (f : Key → Fact) :
    evaluate check_be39493878b4_4 f = .opposed ↔ Opposed check_be39493878b4_4 f :=
  opposed_iff _ _
example : probes check_be39493878b4_4 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《包头市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917dc863061f
原文节选
第五十五条（节选）　新建、扩建和改建城市道路、桥梁、地下通道时，应当将有关市政管线以及其他各类管线进行同步设计和同时敷设。
阶段义务
-/
def check_4bcc27febdad_55 : Clause := .duty "新建、扩建和改建城市道路、桥梁、地下通道时" "" "将有关市政管线以及其他各类管线进行同步设计和同时敷设"
theorem rule_4bcc27febdad_55 (f : Key → Fact) :
    evaluate check_4bcc27febdad_55 f = .opposed ↔ Opposed check_4bcc27febdad_55 f :=
  opposed_iff _ _
example : probes check_4bcc27febdad_55 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《包头市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917dc863061f
原文节选
第五十六条（节选）　建设单位在建设项目的工程放线前，应当在施工现场醒目位置设置工程公示牌。
阶段义务
-/
def check_4bcc27febdad_56 : Clause := .duty "建设单位在建设项目的工程放线前" "" "在施工现场醒目位置设置工程公示牌"
theorem rule_4bcc27febdad_56 (f : Key → Fact) :
    evaluate check_4bcc27febdad_56 f = .opposed ↔ Opposed check_4bcc27febdad_56 f :=
  opposed_iff _ _
example : probes check_4bcc27febdad_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《包头市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740efe257d5513
原文节选
第二十六条（节选）　房地产开发企业作商品房预售广告及其他形式的宣传时，应当载明《商品房预售许可证》批准文号。
阶段义务
-/
def check_8b7e46a3ca14_26 : Clause := .duty "房地产开发企业作商品房预售广告及其他形式的宣传时" "" "载明《商品房预售许可证》批准文号"
theorem rule_8b7e46a3ca14_26 (f : Key → Fact) :
    evaluate check_8b7e46a3ca14_26 f = .opposed ↔ Opposed check_8b7e46a3ca14_26 f :=
  opposed_iff _ _
example : probes check_8b7e46a3ca14_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《包头市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48e6d31d1100
原文节选
第十三条（节选）　市人民政府自然资源主管部门在审查各类建设项目时，应当审查是否符合国家、自治区和本市规定的城市绿地指标。
阶段义务
-/
def check_fb6ea4ccd338_13 : Clause := .duty "市人民政府自然资源主管部门在审查各类建设项目时" "" "审查是否符合国家、自治区和本市规定的城市绿地指标"
theorem rule_fb6ea4ccd338_13 (f : Key → Fact) :
    evaluate check_fb6ea4ccd338_13 f = .opposed ↔ Opposed check_fb6ea4ccd338_13 f :=
  opposed_iff _ _
example : probes check_fb6ea4ccd338_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《包头市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48e6d31d1100
原文节选
第二十二条（节选）　单位附属绿地在单位土地使用权转让、租赁或者抵押时，不得改变绿地性质或者减少绿地面积。
阶段禁止
-/
def check_fb6ea4ccd338_22 : Clause := .ban "单位附属绿地在单位土地使用权转让、租赁或者抵押时" "" "改变绿地性质或者减少绿地面积"
theorem rule_fb6ea4ccd338_22 (f : Key → Fact) :
    evaluate check_fb6ea4ccd338_22 f = .opposed ↔ Opposed check_fb6ea4ccd338_22 f :=
  opposed_iff _ _
example : probes check_fb6ea4ccd338_22 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《包头市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917f1f880626
原文节选
第十四条（节选）　制定涉及妇女权益的地方性法规、规章、政策、经济和社会发展规划时，应当征求同级人民代表大会女代表、政治协商会议女委员和妇女联合会的意见。
阶段义务
-/
def check_a0e9d924ed5c_14 : Clause := .duty "制定涉及妇女权益的地方性法规、规章、政策、经济和社会发展规划时" "" "征求同级人民代表大会女代表、政治协商会议女委员和妇女联合会的意见"
theorem rule_a0e9d924ed5c_14 (f : Key → Fact) :
    evaluate check_a0e9d924ed5c_14 f = .opposed ↔ Opposed check_a0e9d924ed5c_14 f :=
  opposed_iff _ _
example : probes check_a0e9d924ed5c_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《包头市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917f1f880626
原文节选
第二十六条（节选）　用人单位在执行国家退休、退职有关规定时，不得以性别为由歧视女职工。
阶段禁止
-/
def check_a0e9d924ed5c_26 : Clause := .ban "用人单位在执行国家退休、退职有关规定时" "" "以性别为由歧视女职工"
theorem rule_a0e9d924ed5c_26 (f : Key → Fact) :
    evaluate check_a0e9d924ed5c_26 f = .opposed ↔ Opposed check_a0e9d924ed5c_26 f :=
  opposed_iff _ _
example : probes check_a0e9d924ed5c_26 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《包头市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917f1f880626
原文节选
第二十八条（节选）　男女双方在登记结婚前，婚姻登记机关应当鼓励双方接受政府提供的免费婚前医学健康检查服务。
阶段义务
-/
def check_a0e9d924ed5c_28 : Clause := .duty "男女双方在登记结婚前" "婚姻登记机关" "鼓励双方接受政府提供的免费婚前医学健康检查服务"
theorem rule_a0e9d924ed5c_28 (f : Key → Fact) :
    evaluate check_a0e9d924ed5c_28 f = .opposed ↔ Opposed check_a0e9d924ed5c_28 f :=
  opposed_iff _ _
example : probes check_a0e9d924ed5c_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《包头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad9a3964171f
原文节选
第三十六条（节选）　在建有地下综合管廊的城市道路地下建设相关设施时，应当使用地下综合管廊。
阶段义务
-/
def check_2adbdcce9b70_36 : Clause := .duty "在建有地下综合管廊的城市道路地下建设相关设施时" "" "使用地下综合管廊"
theorem rule_2adbdcce9b70_36 (f : Key → Fact) :
    evaluate check_2adbdcce9b70_36 f = .opposed ↔ Opposed check_2adbdcce9b70_36 f :=
  opposed_iff _ _
example : probes check_2adbdcce9b70_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《包头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad9a3964171f
原文节选
第三十八条（节选）　相关设施竣工后，应当在三个月内按照职责管理权限向市或者旗县区人民政府市政设施主管部门报送工程基础资料。
阶段义务
-/
def check_2adbdcce9b70_38 : Clause := .duty "相关设施竣工后" "" "在三个月内按照职责管理权限向市或者旗县区人民政府市政设施主管部门报送工程基础资料"
theorem rule_2adbdcce9b70_38 (f : Key → Fact) :
    evaluate check_2adbdcce9b70_38 f = .opposed ↔ Opposed check_2adbdcce9b70_38 f :=
  opposed_iff _ _
example : probes check_2adbdcce9b70_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《包头市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814467454e6
原文节选
第十四条（节选）　志愿者要求出具志愿服务证明时，志愿服务组织应当如实出具证明。
阶段义务
-/
def check_194f17f0e88d_14 : Clause := .duty "志愿者要求出具志愿服务证明时" "志愿服务组织" "如实出具证明"
theorem rule_194f17f0e88d_14 (f : Key → Fact) :
    evaluate check_194f17f0e88d_14 f = .opposed ↔ Opposed check_194f17f0e88d_14 f :=
  opposed_iff _ _
example : probes check_194f17f0e88d_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《包头市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814467454e6
原文节选
第二十六条（节选）　参加具有高风险志愿服务活动时，志愿服务组织应当为志愿者办理必要的人身保险。
阶段义务
-/
def check_194f17f0e88d_26 : Clause := .duty "参加具有高风险志愿服务活动时" "志愿服务组织" "为志愿者办理必要的人身保险"
theorem rule_194f17f0e88d_26 (f : Key → Fact) :
    evaluate check_194f17f0e88d_26 f = .opposed ↔ Opposed check_194f17f0e88d_26 f :=
  opposed_iff _ _
example : probes check_194f17f0e88d_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《包头市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a118e651b20e1b
原文节选
第三十一条（节选）　有关部门、苏木乡镇人民政府、街道办事处在收到气象主管机构所属气象台站发布的气象灾害预警信息后，应当及时在本行业、本系统、本辖区广泛传播。
阶段义务
-/
def check_fbcaefad7311_31 : Clause := .duty "有关部门、苏木乡镇人民政府、街道办事处在收到气象主管机构所属气象台站发布的气象灾害预警信息后" "" "及时在本行业、本系统、本辖区广泛传播"
theorem rule_fbcaefad7311_31 (f : Key → Fact) :
    evaluate check_fbcaefad7311_31 f = .opposed ↔ Opposed check_fbcaefad7311_31 f :=
  opposed_iff _ _
example : probes check_fbcaefad7311_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《包头市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192c9ada11888
原文节选
第二十条（节选）　编制和审查沿河城镇（村）规划时，应当征求河道主管部门的意见。
阶段义务
-/
def check_882f73f9d970_20 : Clause := .duty "编制和审查沿河城镇（村）规划时" "" "征求河道主管部门的意见"
theorem rule_882f73f9d970_20 (f : Key → Fact) :
    evaluate check_882f73f9d970_20 f = .opposed ↔ Opposed check_882f73f9d970_20 f :=
  opposed_iff _ _
example : probes check_882f73f9d970_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《包头市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbbdc4bb4360
原文节选
第二十一条（节选）　各级人民政府及有关部门在实施住房保障制度或者进行危旧房改造时，应当优先照顾符合条件的老年人。
阶段义务
-/
def check_a54a85d9a01c_21 : Clause := .duty "各级人民政府及有关部门在实施住房保障制度或者进行危旧房改造时" "" "优先照顾符合条件的老年人"
theorem rule_a54a85d9a01c_21 (f : Key → Fact) :
    evaluate check_a54a85d9a01c_21 f = .opposed ↔ Opposed check_a54a85d9a01c_21 f :=
  opposed_iff _ _
example : probes check_a54a85d9a01c_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
