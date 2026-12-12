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

/- 《泰州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c4b5ea7e42c9
原文节选
第二十七条（节选）　建设单位应当通过公开招投标的方式选聘前期物业服务企业，并与其签订前期物业服务合同。
并列义务
-/
def check_c919c7221288_27 : Clause := .both "建设单位" "通过公开招投标的方式选聘前期物业服务企业" "与其签订前期物业服务合同"
theorem rule_c919c7221288_27 (f : Key → Fact) :
    evaluate check_c919c7221288_27 f = .opposed ↔ Opposed check_c919c7221288_27 f :=
  opposed_iff _ _
example : probes check_c919c7221288_27 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《泰州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c4b5ea7e42c9
原文节选
第三十条（节选）　物业服务用房设置在住宅楼内的，应当具有独立的通道。
条件义务
-/
def check_c919c7221288_30 : Clause := .duty "物业服务用房设置在住宅楼内的" "" "具有独立的通道"
theorem rule_c919c7221288_30 (f : Key → Fact) :
    evaluate check_c919c7221288_30 f = .opposed ↔ Opposed check_c919c7221288_30 f :=
  opposed_iff _ _
example : probes check_c919c7221288_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泰州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c4b5ea7e42c9
原文节选
第三十四条（节选）　物业服务人服务多个住宅小区的，应当依法对各住宅小区分别进行核算。
条件义务
-/
def check_c919c7221288_34 : Clause := .duty "物业服务人服务多个住宅小区的" "" "依法对各住宅小区分别进行核算"
theorem rule_c919c7221288_34 (f : Key → Fact) :
    evaluate check_c919c7221288_34 f = .opposed ↔ Opposed check_c919c7221288_34 f :=
  opposed_iff _ _
example : probes check_c919c7221288_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泰州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c4b5ea7e42c9
原文节选
第五十三条（节选）　委托住宅物业管理主管部门代管的，应当依法接受审计部门的审计监督。
条件义务
-/
def check_c919c7221288_53 : Clause := .duty "委托住宅物业管理主管部门代管的" "" "依法接受审计部门的审计监督"
theorem rule_c919c7221288_53 (f : Key → Fact) :
    evaluate check_c919c7221288_53 f = .opposed ↔ Opposed check_c919c7221288_53 f :=
  opposed_iff _ _
example : probes check_c919c7221288_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泰州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018585396669132e
原文节选
第十六条（节选）　经批准拆除公共体育场地设施或者改变其功能、用途的，应当依照有关法律、行政法规的规定先行择地重建。
条件义务
-/
def check_213cdfb1590b_16 : Clause := .duty "经批准拆除公共体育场地设施或者改变其功能、用途的" "" "依照有关法律、行政法规的规定先行择地重建"
theorem rule_213cdfb1590b_16 (f : Key → Fact) :
    evaluate check_213cdfb1590b_16 f = .opposed ↔ Opposed check_213cdfb1590b_16 f :=
  opposed_iff _ _
example : probes check_213cdfb1590b_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泰州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018585396669132e
原文节选
第二十一条（节选）　已建成的公办学校体育场地设施未与教学、生活区域隔离的，教育、体育、财政、公安等部门应当支持和指导学校进行隔离改造或者采取必要措施推动向公众开放。
条件义务
-/
def check_213cdfb1590b_21 : Clause := .duty "已建成的公办学校体育场地设施未与教学、生活区域隔离的" "教育、体育、财政、公安等部门" "支持和指导学校进行隔离改造或者采取必要措施推动向公众开放"
theorem rule_213cdfb1590b_21 (f : Key → Fact) :
    evaluate check_213cdfb1590b_21 f = .opposed ↔ Opposed check_213cdfb1590b_21 f :=
  opposed_iff _ _
example : probes check_213cdfb1590b_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泰州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61f1d4535e7c
原文节选
第三十六条（节选）　不列入会议议程的，应当在两个月内向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_d069e9d7b926_36 : Clause := .duty "不列入会议议程的" "" "在两个月内向常务委员会会议报告或者向提案人说明"
theorem rule_d069e9d7b926_36 (f : Key → Fact) :
    evaluate check_d069e9d7b926_36 f = .opposed ↔ Opposed check_d069e9d7b926_36 f :=
  opposed_iff _ _
example : probes check_d069e9d7b926_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泰州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61f1d4535e7c
原文节选
第四十五条（节选）　对有关专门委员会或者常务委员会工作机构的重要意见没有采纳的，应当向有关专门委员会或者常务委员会工作机构反馈。
条件义务
-/
def check_d069e9d7b926_45 : Clause := .duty "对有关专门委员会或者常务委员会工作机构的重要意见没有采纳的" "" "向有关专门委员会或者常务委员会工作机构反馈"
theorem rule_d069e9d7b926_45 (f : Key → Fact) :
    evaluate check_d069e9d7b926_45 f = .opposed ↔ Opposed check_d069e9d7b926_45 f :=
  opposed_iff _ _
example : probes check_d069e9d7b926_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泰州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61f1d4535e7c
原文节选
第七十三条（节选）　有关国家机关未能在期限内作出配套的具体规定的，应当向常务委员会说明情况。
条件义务
-/
def check_d069e9d7b926_73 : Clause := .duty "有关国家机关未能在期限内作出配套的具体规定的" "" "向常务委员会说明情况"
theorem rule_d069e9d7b926_73 (f : Key → Fact) :
    evaluate check_d069e9d7b926_73 f = .opposed ↔ Opposed check_d069e9d7b926_73 f :=
  opposed_iff _ _
example : probes check_d069e9d7b926_73 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泰州市历史文化名城名镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e01672444421
原文节选
第十五条（节选）　城乡规划主管部门应当将保护对象的历史文化信息、修缮信息录入历史文化地理信息管理系统，并向社会公开。
并列义务
-/
def check_906544868dc1_15 : Clause := .both "城乡规划主管部门" "将保护对象的历史文化信息、修缮信息录入历史文化地理信息管理系统" "向社会公开"
theorem rule_906544868dc1_15 (f : Key → Fact) :
    evaluate check_906544868dc1_15 f = .opposed ↔ Opposed check_906544868dc1_15 f :=
  opposed_iff _ _
example : probes check_906544868dc1_15 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《泰州市历史文化名城名镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e01672444421
原文节选
第三十条（节选）　整治方案涉及文物保护单位、登记的不可移动文物的，应当依法征得市文化（文物）主管部门同意。
条件义务
-/
def check_906544868dc1_30 : Clause := .duty "整治方案涉及文物保护单位、登记的不可移动文物的" "" "依法征得市文化（文物）主管部门同意"
theorem rule_906544868dc1_30 (f : Key → Fact) :
    evaluate check_906544868dc1_30 f = .opposed ↔ Opposed check_906544868dc1_30 f :=
  opposed_iff _ _
example : probes check_906544868dc1_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泰州市历史文化名城名镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e01672444421
原文节选
第三十六条（节选）　历史建筑、泰州传统民居有损毁危险的，保护责任人应当及时维护和修缮。
条件义务
-/
def check_906544868dc1_36 : Clause := .duty "历史建筑、泰州传统民居有损毁危险的" "保护责任人" "及时维护和修缮"
theorem rule_906544868dc1_36 (f : Key → Fact) :
    evaluate check_906544868dc1_36 f = .opposed ↔ Opposed check_906544868dc1_36 f :=
  opposed_iff _ _
example : probes check_906544868dc1_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泰州市历史文化名城名镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e01672444421
原文节选
第四十一条（节选）　单位、个人利用历史文化名城名镇保护范围内的建筑物、构筑物开展保护性利用活动的，应当符合保护规划和房屋安全、消防安全等要求。
条件义务
-/
def check_906544868dc1_41 : Clause := .duty "单位、个人利用历史文化名城名镇保护范围内的建筑物、构筑物开展保护性利用活动的" "" "符合保护规划和房屋安全、消防安全等要求"
theorem rule_906544868dc1_41 (f : Key → Fact) :
    evaluate check_906544868dc1_41 f = .opposed ↔ Opposed check_906544868dc1_41 f :=
  opposed_iff _ _
example : probes check_906544868dc1_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泰州市垛田保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19a98a5a27f00
原文节选
第十五条（节选）　垛田所在镇人民政府、街道办事处、村（居）民委员会应当做好垛田水域清淤疏浚、漂浮物清理等相关工作，并协助开展垛田资源调查、保护状况评估、日常巡查等工作。
并列义务
-/
def check_3da8cfe813da_15 : Clause := .both "垛田所在镇人民政府、街道办事处、村（居）民委员会" "做好垛田水域清淤疏浚、漂浮物清理等相关工作" "协助开展垛田资源调查、保护状况评估、日常巡查等工作"
theorem rule_3da8cfe813da_15 (f : Key → Fact) :
    evaluate check_3da8cfe813da_15 f = .opposed ↔ Opposed check_3da8cfe813da_15 f :=
  opposed_iff _ _
example : probes check_3da8cfe813da_15 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《泰州市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce81320e79
原文节选
第九条（节选）　房屋建有建筑幕墙的，房屋安全责任人应当按照国家有关规定对建筑幕墙进行安全维护。
条件义务
-/
def check_37e02e8eeca7_9 : Clause := .duty "房屋建有建筑幕墙的" "房屋安全责任人" "按照国家有关规定对建筑幕墙进行安全维护"
theorem rule_37e02e8eeca7_9 (f : Key → Fact) :
    evaluate check_37e02e8eeca7_9 f = .opposed ↔ Opposed check_37e02e8eeca7_9 f :=
  opposed_iff _ _
example : probes check_37e02e8eeca7_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泰州市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce81320e79
原文节选
第十二条（节选）　加层、拆改主体结构和改变使用功能的，应当依法办理审批手续。
条件义务
-/
def check_37e02e8eeca7_12 : Clause := .duty "加层、拆改主体结构和改变使用功能的" "" "依法办理审批手续"
theorem rule_37e02e8eeca7_12 (f : Key → Fact) :
    evaluate check_37e02e8eeca7_12 f = .opposed ↔ Opposed check_37e02e8eeca7_12 f :=
  opposed_iff _ _
example : probes check_37e02e8eeca7_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泰州市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce81320e79
原文节选
第二十六条（节选）　对危险房屋实施拆除的，房屋安全责任人应当委托具有相应资质的施工单位实施。
条件义务
-/
def check_37e02e8eeca7_26 : Clause := .duty "对危险房屋实施拆除的" "房屋安全责任人" "委托具有相应资质的施工单位实施"
theorem rule_37e02e8eeca7_26 (f : Key → Fact) :
    evaluate check_37e02e8eeca7_26 f = .opposed ↔ Opposed check_37e02e8eeca7_26 f :=
  opposed_iff _ _
example : probes check_37e02e8eeca7_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泰州市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce81320e79
原文节选
第二十八条（节选）　对鉴定属于危险房屋不能继续使用的，不得居住、转让、出租或者用作生产经营场所。
条件禁止
-/
def check_37e02e8eeca7_28 : Clause := .ban "对鉴定属于危险房屋不能继续使用的" "" "居住、转让、出租或者用作生产经营场所"
theorem rule_37e02e8eeca7_28 (f : Key → Fact) :
    evaluate check_37e02e8eeca7_28 f = .opposed ↔ Opposed check_37e02e8eeca7_28 f :=
  opposed_iff _ _
example : probes check_37e02e8eeca7_28 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《泰州市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce81320e79
原文节选
第三十一条（节选）　房屋出现突发性险情的，房屋所在地县级市（区）人民政府应当立即组织相关部门采取应急排险措施。
条件义务
-/
def check_37e02e8eeca7_31 : Clause := .duty "房屋出现突发性险情的" "房屋所在地县级市（区）人民政府" "立即组织相关部门采取应急排险措施"
theorem rule_37e02e8eeca7_31 (f : Key → Fact) :
    evaluate check_37e02e8eeca7_31 f = .opposed ↔ Opposed check_37e02e8eeca7_31 f :=
  opposed_iff _ _
example : probes check_37e02e8eeca7_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泰州市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce81320e79
原文节选
第三十三条（节选）　新建、改建、扩建房屋及其地下建筑物、构筑物或者装饰装修房屋的，应当委托白蚁防治单位实施白蚁预防处理。
条件义务
-/
def check_37e02e8eeca7_33 : Clause := .duty "新建、改建、扩建房屋及其地下建筑物、构筑物或者装饰装修房屋的" "" "委托白蚁防治单位实施白蚁预防处理"
theorem rule_37e02e8eeca7_33 (f : Key → Fact) :
    evaluate check_37e02e8eeca7_33 f = .opposed ↔ Opposed check_37e02e8eeca7_33 f :=
  opposed_iff _ _
example : probes check_37e02e8eeca7_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泰州市水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf52ff0f39
原文节选
第十四条（节选）　建设项目未依法进行环境影响评价或者环境影响评价文件未经批准的，不得开工建设。
条件禁止
-/
def check_91529792f64c_14 : Clause := .ban "建设项目未依法进行环境影响评价或者环境影响评价文件未经批准的" "" "开工建设"
theorem rule_91529792f64c_14 (f : Key → Fact) :
    evaluate check_91529792f64c_14 f = .opposed ↔ Opposed check_91529792f64c_14 f :=
  opposed_iff _ _
example : probes check_91529792f64c_14 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《泰州市水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf52ff0f39
原文节选
第二十五条（节选）　建设项目确需占用水域的，建设单位应当将工程建设方案报水行政主管部门审查同意。
条件义务
-/
def check_91529792f64c_25 : Clause := .duty "建设项目确需占用水域的" "建设单位" "将工程建设方案报水行政主管部门审查同意"
theorem rule_91529792f64c_25 (f : Key → Fact) :
    evaluate check_91529792f64c_25 f = .opposed ↔ Opposed check_91529792f64c_25 f :=
  opposed_iff _ _
example : probes check_91529792f64c_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泰州市河长制工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc62c90fa3c26
原文节选
第十七条（节选）　公示牌被损毁或者所载信息发生变化的，应当及时更新。
条件义务
-/
def check_4aee7ae41467_17 : Clause := .duty "公示牌被损毁或者所载信息发生变化的" "" "及时更新"
theorem rule_4aee7ae41467_17 (f : Key → Fact) :
    evaluate check_4aee7ae41467_17 f = .opposed ↔ Opposed check_4aee7ae41467_17 f :=
  opposed_iff _ _
example : probes check_4aee7ae41467_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泰州市河长制工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc62c90fa3c26
原文节选
第二十一条（节选）　相关单位应当及时办理，并将办理情况及时向河长反馈。
并列义务
-/
def check_4aee7ae41467_21 : Clause := .both "相关单位" "及时办理" "将办理情况及时向河长反馈"
theorem rule_4aee7ae41467_21 (f : Key → Fact) :
    evaluate check_4aee7ae41467_21 f = .opposed ↔ Opposed check_4aee7ae41467_21 f :=
  opposed_iff _ _
example : probes check_4aee7ae41467_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《泰州市河长制工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc62c90fa3c26
原文节选
第二十七条（节选）　被督查单位应当按照要求及时整改，并在规定时限内报送整改情况。
并列义务
-/
def check_4aee7ae41467_27 : Clause := .both "被督查单位" "按照要求及时整改" "在规定时限内报送整改情况"
theorem rule_4aee7ae41467_27 (f : Key → Fact) :
    evaluate check_4aee7ae41467_27 f = .opposed ↔ Opposed check_4aee7ae41467_27 f :=
  opposed_iff _ _
example : probes check_4aee7ae41467_27 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《泰州市河长制工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc62c90fa3c26
原文节选
第二十九条（节选）　市、县级市（区）人民政府应当建立完善公众参与信息平台，并聘请有关专业组织、新闻媒体、村（居）民代表等对河长履行责任河湖治理管护职责情况进行监督、评价。
并列义务
-/
def check_4aee7ae41467_29 : Clause := .both "市、县级市（区）人民政府" "建立完善公众参与信息平台" "聘请有关专业组织、新闻媒体、村（居）民代表等对河长履行责任河湖治理管护职责情况进行监督、评价"
theorem rule_4aee7ae41467_29 (f : Key → Fact) :
    evaluate check_4aee7ae41467_29 f = .opposed ↔ Opposed check_4aee7ae41467_29 f :=
  opposed_iff _ _
example : probes check_4aee7ae41467_29 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《泰州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb3df3b8439f
原文节选
第十六条（节选）　消防专项规划和国土空间规划中的消防内容不适应经济和社会发展需要的，应当及时修改。
条件义务
-/
def check_4aaa91f4290a_16 : Clause := .duty "消防专项规划和国土空间规划中的消防内容不适应经济和社会发展需要的" "" "及时修改"
theorem rule_4aaa91f4290a_16 (f : Key → Fact) :
    evaluate check_4aaa91f4290a_16 f = .opposed ↔ Opposed check_4aaa91f4290a_16 f :=
  opposed_iff _ _
example : probes check_4aaa91f4290a_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泰州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb3df3b8439f
原文节选
第二十三条（节选）　建（构）筑物设有火灾自动报警系统等自动消防设施的，应当按照规定接入消防设施联网监测系统。
条件义务
-/
def check_4aaa91f4290a_23 : Clause := .duty "建（构）筑物设有火灾自动报警系统等自动消防设施的" "" "按照规定接入消防设施联网监测系统"
theorem rule_4aaa91f4290a_23 (f : Key → Fact) :
    evaluate check_4aaa91f4290a_23 f = .opposed ↔ Opposed check_4aaa91f4290a_23 f :=
  opposed_iff _ _
example : probes check_4aaa91f4290a_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泰州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb3df3b8439f
原文节选
第二十六条（节选）　市、县级市（区）人民政府应当按照国家、省有关规定建立政府专职消防救援队，并加强其火灾扑救、应急救援能力建设。
并列义务
-/
def check_4aaa91f4290a_26 : Clause := .both "市、县级市（区）人民政府" "按照国家、省有关规定建立政府专职消防救援队" "加强其火灾扑救、应急救援能力建设"
theorem rule_4aaa91f4290a_26 (f : Key → Fact) :
    evaluate check_4aaa91f4290a_26 f = .opposed ↔ Opposed check_4aaa91f4290a_26 f :=
  opposed_iff _ _
example : probes check_4aaa91f4290a_26 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《泰州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb3df3b8439f
原文节选
第三十条（节选）　有关单位和个人应当配合、协助开展熟悉、演练活动，并提供相关资料。
并列义务
-/
def check_4aaa91f4290a_30 : Clause := .both "有关单位和个人" "配合、协助开展熟悉、演练活动" "提供相关资料"
theorem rule_4aaa91f4290a_30 (f : Key → Fact) :
    evaluate check_4aaa91f4290a_30 f = .opposed ↔ Opposed check_4aaa91f4290a_30 f :=
  opposed_iff _ _
example : probes check_4aaa91f4290a_30 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《泰州市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0ac244372932
原文节选
第二十七条（节选）　公民参加无偿献血的，所在单位应当予以支持。
条件义务
-/
def check_75d69d44958f_27 : Clause := .duty "公民参加无偿献血的" "所在单位" "予以支持"
theorem rule_75d69d44958f_27 (f : Key → Fact) :
    evaluate check_75d69d44958f_27 f = .opposed ↔ Opposed check_75d69d44958f_27 f :=
  opposed_iff _ _
example : probes check_75d69d44958f_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泰州市电力保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5708594131b0
原文节选
第二十七条（节选）　市、县级市（区）人民政府应当建立重要电力用户目录，并实行动态管理。
并列义务
-/
def check_60f694c8ea35_27 : Clause := .both "市、县级市（区）人民政府" "建立重要电力用户目录" "实行动态管理"
theorem rule_60f694c8ea35_27 (f : Key → Fact) :
    evaluate check_60f694c8ea35_27 f = .opposed ↔ Opposed check_60f694c8ea35_27 f :=
  opposed_iff _ _
example : probes check_60f694c8ea35_27 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
