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

/- 《哈尔滨市东北抗联文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0e9df5017d2257915c1b48
原文节选
第十五条（节选）　旅游经营者、旅游从业人员提供东北抗联文化介绍、讲解服务的，应当尊重史实。
条件义务
-/
def check_99afa30fb275_15 : Clause := .duty "旅游经营者、旅游从业人员提供东北抗联文化介绍、讲解服务的" "" "尊重史实"
theorem rule_99afa30fb275_15 (f : Key → Fact) :
    evaluate check_99afa30fb275_15 f = .opposed ↔ Opposed check_99afa30fb275_15 f :=
  opposed_iff _ _
example : probes check_99afa30fb275_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市东北抗联文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0e9df5017d2257915c1b48
原文节选
第二十一条（节选）　有关部门应当对举报依法及时处理，并向举报人进行反馈。
并列义务
-/
def check_99afa30fb275_21 : Clause := .both "有关部门" "对举报依法及时处理" "向举报人进行反馈"
theorem rule_99afa30fb275_21 (f : Key → Fact) :
    evaluate check_99afa30fb275_21 f = .opposed ↔ Opposed check_99afa30fb275_21 f :=
  opposed_iff _ _
example : probes check_99afa30fb275_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市中央大街步行街区条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185850cc14b11d7
原文节选
第二十四条（节选）　管护单位接到通知无正当理由未及时修复的，街区管理机构应当告知其主管单位依法处理。
条件义务
-/
def check_e068ee31c40a_24 : Clause := .duty "管护单位接到通知无正当理由未及时修复的" "街区管理机构" "告知其主管单位依法处理"
theorem rule_e068ee31c40a_24 (f : Key → Fact) :
    evaluate check_e068ee31c40a_24 f = .opposed ↔ Opposed check_e068ee31c40a_24 f :=
  opposed_iff _ _
example : probes check_e068ee31c40a_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市中小学校用地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be2c7a26c319c
原文节选
第七条（节选）　因公共利益确需变更的，应当按照原审批程序报批。
条件义务
-/
def check_88fd3e1c00e3_7 : Clause := .duty "因公共利益确需变更的" "" "按照原审批程序报批"
theorem rule_88fd3e1c00e3_7 (f : Key → Fact) :
    evaluate check_88fd3e1c00e3_7 f = .opposed ↔ Opposed check_88fd3e1c00e3_7 f :=
  opposed_iff _ _
example : probes check_88fd3e1c00e3_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市中小学校用地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be2c7a26c319c
原文节选
第八条（节选）　市、县（市）自然资源和规划主管部门拟调整规划使中小学校生源数量大幅增加的，应当会同教育主管部门对居住区周边的中小学校学位数量进行评估。
条件义务
-/
def check_88fd3e1c00e3_8 : Clause := .duty "市、县（市）自然资源和规划主管部门拟调整规划使中小学校生源数量大幅增加的" "" "会同教育主管部门对居住区周边的中小学校学位数量进行评估"
theorem rule_88fd3e1c00e3_8 (f : Key → Fact) :
    evaluate check_88fd3e1c00e3_8 f = .opposed ↔ Opposed check_88fd3e1c00e3_8 f :=
  opposed_iff _ _
example : probes check_88fd3e1c00e3_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762662951f4823
原文节选
第十五条（节选）　区、县（市）人工影响天气主管机构应当按照规定为作业人员配备必要的作业保护用品，并为作业人员办理作业期内的人身保险。
并列义务
-/
def check_b2d3751c88c0_15 : Clause := .both "区、县（市）人工影响天气主管机构" "按照规定为作业人员配备必要的作业保护用品" "为作业人员办理作业期内的人身保险"
theorem rule_b2d3751c88c0_15 (f : Key → Fact) :
    evaluate check_b2d3751c88c0_15 f = .opposed ↔ Opposed check_b2d3751c88c0_15 f :=
  opposed_iff _ _
example : probes check_b2d3751c88c0_15 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3398db025e3
原文节选
第三十一条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_bfd4409ecff7_31 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_bfd4409ecff7_31 (f : Key → Fact) :
    evaluate check_bfd4409ecff7_31 f = .opposed ↔ Opposed check_bfd4409ecff7_31 f :=
  opposed_iff _ _
example : probes check_bfd4409ecff7_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3398db025e3
原文节选
第四十二条（节选）　有关专门委员会应当将审议意见于常务委员会会议第一次审议地方性法规案后一个月内送法制委员会，并送交印发常务委员会第二次审议会议。
并列义务
-/
def check_bfd4409ecff7_42 : Clause := .both "有关专门委员会" "将审议意见于常务委员会会议第一次审议地方性法规案后一个月内送法制委员会" "送交印发常务委员会第二次审议会议"
theorem rule_bfd4409ecff7_42 (f : Key → Fact) :
    evaluate check_bfd4409ecff7_42 f = .opposed ↔ Opposed check_bfd4409ecff7_42 f :=
  opposed_iff _ _
example : probes check_bfd4409ecff7_42 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3398db025e3
原文节选
第七十一条（节选）　地方性法规被修改的，应当公布新的地方性法规文本。
条件义务
-/
def check_bfd4409ecff7_71 : Clause := .duty "地方性法规被修改的" "" "公布新的地方性法规文本"
theorem rule_bfd4409ecff7_71 (f : Key → Fact) :
    evaluate check_bfd4409ecff7_71 f = .opposed ↔ Opposed check_bfd4409ecff7_71 f :=
  opposed_iff _ _
example : probes check_bfd4409ecff7_71 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市全民体育健身条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9d40bc83597
原文节选
第七条（节选）　市、区、县（市）人民政府应当将公共体育设施建设资金列入基本建设投资计划，并随着国民经济的发展逐步增加投入。
并列义务
-/
def check_9caed8fef630_7 : Clause := .both "市、区、县（市）人民政府" "将公共体育设施建设资金列入基本建设投资计划" "随着国民经济的发展逐步增加投入"
theorem rule_9caed8fef630_7 (f : Key → Fact) :
    evaluate check_9caed8fef630_7 f = .opposed ↔ Opposed check_9caed8fef630_7 f :=
  opposed_iff _ _
example : probes check_9caed8fef630_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市全民体育健身条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9d40bc83597
原文节选
第二十条（节选）　因规划建设需要拆除公共体育设施的，应当先行择地新建偿还。
条件义务
-/
def check_9caed8fef630_20 : Clause := .duty "因规划建设需要拆除公共体育设施的" "" "先行择地新建偿还"
theorem rule_9caed8fef630_20 (f : Key → Fact) :
    evaluate check_9caed8fef630_20 f = .opposed ↔ Opposed check_9caed8fef630_20 f :=
  opposed_iff _ _
example : probes check_9caed8fef630_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca3dafc43815
原文节选
第四十七条（节选）　对养犬人放弃饲养的，应当向弃养人出具犬只收留证明。
条件义务
-/
def check_fe3a14d16910_47 : Clause := .duty "对养犬人放弃饲养的" "" "向弃养人出具犬只收留证明"
theorem rule_fe3a14d16910_47 (f : Key → Fact) :
    evaluate check_fe3a14d16910_47 f = .opposed ↔ Opposed check_fe3a14d16910_47 f :=
  opposed_iff _ _
example : probes check_fe3a14d16910_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市冰雪运动及冰雪运动产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85bce1ac3872
原文节选
第十二条（节选）　市、区县（市）冰雪类单项体育协会应当将普及推广冰雪运动和组织开展群众性冰雪运动列入年度工作计划，并提供技术指导和支持。
并列义务
-/
def check_f34730251f66_12 : Clause := .both "市、区县（市）冰雪类单项体育协会" "将普及推广冰雪运动和组织开展群众性冰雪运动列入年度工作计划" "提供技术指导和支持"
theorem rule_f34730251f66_12 (f : Key → Fact) :
    evaluate check_f34730251f66_12 f = .opposed ↔ Opposed check_f34730251f66_12 f :=
  opposed_iff _ _
example : probes check_f34730251f66_12 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市冰雪运动及冰雪运动产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85bce1ac3872
原文节选
第十五条（节选）　市教育行政部门应当对招收项目、招收标准、招生程序等事项进行统一规范，并进行动态评估调整。
并列义务
-/
def check_f34730251f66_15 : Clause := .both "市教育行政部门" "对招收项目、招收标准、招生程序等事项进行统一规范" "进行动态评估调整"
theorem rule_f34730251f66_15 (f : Key → Fact) :
    evaluate check_f34730251f66_15 f = .opposed ↔ Opposed check_f34730251f66_15 f :=
  opposed_iff _ _
example : probes check_f34730251f66_15 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市冰雪运动及冰雪运动产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85bce1ac3872
原文节选
第二十一条（节选）　市、区县（市）人民代表大会常务委员会应当将开展监督工作中发现的问题及时反馈本级人民政府，并督促本级人民政府落实整改。
并列义务
-/
def check_f34730251f66_21 : Clause := .both "市、区县（市）人民代表大会常务委员会" "将开展监督工作中发现的问题及时反馈本级人民政府" "督促本级人民政府落实整改"
theorem rule_f34730251f66_21 (f : Key → Fact) :
    evaluate check_f34730251f66_21 f = .opposed ↔ Opposed check_f34730251f66_21 f :=
  opposed_iff _ _
example : probes check_f34730251f66_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市城乡容貌和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b5eef1c4d05
原文节选
第二十四条（节选）　市交通运输主管部门对利用公共汽车、电车、轮渡船和出租汽车设置户外广告的，应当依法加强监督管理。
条件义务
-/
def check_3dc8d3147aba_24 : Clause := .duty "市交通运输主管部门对利用公共汽车、电车、轮渡船和出租汽车设置户外广告的" "" "依法加强监督管理"
theorem rule_3dc8d3147aba_24 (f : Key → Fact) :
    evaluate check_3dc8d3147aba_24 f = .opposed ↔ Opposed check_3dc8d3147aba_24 f :=
  opposed_iff _ _
example : probes check_3dc8d3147aba_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca4017433833
原文节选
第二十三条（节选）　具备条件的，应当规划建设管线共用沟。
条件义务
-/
def check_74a9f6ad62ef_23 : Clause := .duty "具备条件的" "" "规划建设管线共用沟"
theorem rule_74a9f6ad62ef_23 (f : Key → Fact) :
    evaluate check_74a9f6ad62ef_23 f = .opposed ↔ Opposed check_74a9f6ad62ef_23 f :=
  opposed_iff _ _
example : probes check_74a9f6ad62ef_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca4017433833
原文节选
第四十五条（节选）　变更内容涉及修改控制性详细规划强制内容的，应当按照法定程序先行修改控制性详细规划。
条件义务
-/
def check_74a9f6ad62ef_45 : Clause := .duty "变更内容涉及修改控制性详细规划强制内容的" "" "按照法定程序先行修改控制性详细规划"
theorem rule_74a9f6ad62ef_45 (f : Key → Fact) :
    evaluate check_74a9f6ad62ef_45 f = .opposed ↔ Opposed check_74a9f6ad62ef_45 f :=
  opposed_iff _ _
example : probes check_74a9f6ad62ef_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b72917b4df5
原文节选
第十六条（节选）　维护费用计入城市供水价格的，物业服务企业不得重复收取二次供水设施运行维护费用。
条件禁止
-/
def check_5631913bfe46_16 : Clause := .ban "维护费用计入城市供水价格的" "物业服务企业" "重复收取二次供水设施运行维护费用"
theorem rule_5631913bfe46_16 (f : Key → Fact) :
    evaluate check_5631913bfe46_16 f = .opposed ↔ Opposed check_5631913bfe46_16 f :=
  opposed_iff _ _
example : probes check_5631913bfe46_16 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b72917b4df5
原文节选
第二十六条（节选）　已占压城市公共供水设施的，应当退出占压。
条件义务
-/
def check_5631913bfe46_26 : Clause := .duty "已占压城市公共供水设施的" "" "退出占压"
theorem rule_5631913bfe46_26 (f : Key → Fact) :
    evaluate check_5631913bfe46_26 f = .opposed ↔ Opposed check_5631913bfe46_26 f :=
  opposed_iff _ _
example : probes check_5631913bfe46_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b72917b4df5
原文节选
第三十六条（节选）　临时用水期满后需要继续用水的，应当续签临时供用水合同。
条件义务
-/
def check_5631913bfe46_36 : Clause := .duty "临时用水期满后需要继续用水的" "" "续签临时供用水合同"
theorem rule_5631913bfe46_36 (f : Key → Fact) :
    evaluate check_5631913bfe46_36 f = .opposed ↔ Opposed check_5631913bfe46_36 f :=
  opposed_iff _ _
example : probes check_5631913bfe46_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b72917b4df5
原文节选
第四十一条（节选）　用户申请多类别用水的，供水单位应当分别安装计量器具计量收费。
条件义务
-/
def check_5631913bfe46_41 : Clause := .duty "用户申请多类别用水的" "供水单位" "分别安装计量器具计量收费"
theorem rule_5631913bfe46_41 (f : Key → Fact) :
    evaluate check_5631913bfe46_41 f = .opposed ↔ Opposed check_5631913bfe46_41 f :=
  opposed_iff _ _
example : probes check_5631913bfe46_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市城市公共汽车电车轮渡船客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762683bad05535
原文节选
第十一条（节选）　特殊需要占、挪用的，应当按照原审批程序报批。
条件义务
-/
def check_b5fb1aad4ce3_11 : Clause := .duty "特殊需要占、挪用的" "" "按照原审批程序报批"
theorem rule_b5fb1aad4ce3_11 (f : Key → Fact) :
    evaluate check_b5fb1aad4ce3_11 f = .opposed ↔ Opposed check_b5fb1aad4ce3_11 f :=
  opposed_iff _ _
example : probes check_b5fb1aad4ce3_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市城市居民居住环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287aa22b3731
原文节选
第七条（节选）　在居民居住区内开办餐饮、服务、文化娱乐等商业或者生产经营项目的，应当按照国家规定向环保部门申请办理环境影响评价文件审批手续。
条件义务
-/
def check_bc0254bd9d34_7 : Clause := .duty "在居民居住区内开办餐饮、服务、文化娱乐等商业或者生产经营项目的" "" "按照国家规定向环保部门申请办理环境影响评价文件审批手续"
theorem rule_bc0254bd9d34_7 (f : Key → Fact) :
    evaluate check_bc0254bd9d34_7 f = .opposed ↔ Opposed check_bc0254bd9d34_7 f :=
  opposed_iff _ _
example : probes check_bc0254bd9d34_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市城市居民居住环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287aa22b3731
原文节选
第十九条（节选）　已经开办的，应当由环保部门责令限期采取防治措施。
条件义务
-/
def check_bc0254bd9d34_19 : Clause := .duty "已经开办的" "" "由环保部门责令限期采取防治措施"
theorem rule_bc0254bd9d34_19 (f : Key → Fact) :
    evaluate check_bc0254bd9d34_19 f = .opposed ↔ Opposed check_bc0254bd9d34_19 f :=
  opposed_iff _ _
example : probes check_bc0254bd9d34_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6b4aa34d8a
原文节选
第十五条（节选）　自建排水设施接入公共排水管网设计方案经城市公共排水设施维护运营单位确认符合相关技术要求的，建设单位应当与城市公共排水设施维护运营单位签订接入公共排水管网协议。
条件义务
-/
def check_36aa82c3d685_15 : Clause := .duty "自建排水设施接入公共排水管网设计方案经城市公共排水设施维护运营单位确认符合相关技术要求的" "建设单位" "与城市公共排水设施维护运营单位签订接入公共排水管网协议"
theorem rule_36aa82c3d685_15 (f : Key → Fact) :
    evaluate check_36aa82c3d685_15 f = .opposed ↔ Opposed check_36aa82c3d685_15 f :=
  opposed_iff _ _
example : probes check_36aa82c3d685_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6693714d62
原文节选
第九条（节选）　市、区、县（市）人民政府应当建立全民义务监督制度，并对城市绿化做出显著成绩的单位和个人给予表彰、奖励。
并列义务
-/
def check_89070957948b_9 : Clause := .both "市、区、县（市）人民政府" "建立全民义务监督制度" "对城市绿化做出显著成绩的单位和个人给予表彰、奖励"
theorem rule_89070957948b_9 (f : Key → Fact) :
    evaluate check_89070957948b_9 f = .opposed ↔ Opposed check_89070957948b_9 f :=
  opposed_iff _ _
example : probes check_89070957948b_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6693714d62
原文节选
第十四条（节选）　经批准改变城市绿地性质的，自然资源和规划主管部门应当按照改变城市绿地的面积和性质在同等土地价格地段内就近规划新的城市绿地。
条件义务
-/
def check_89070957948b_14 : Clause := .duty "经批准改变城市绿地性质的" "自然资源和规划主管部门" "按照改变城市绿地的面积和性质在同等土地价格地段内就近规划新的城市绿地"
theorem rule_89070957948b_14 (f : Key → Fact) :
    evaluate check_89070957948b_14 f = .opposed ↔ Opposed check_89070957948b_14 f :=
  opposed_iff _ _
example : probes check_89070957948b_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189494c9758731e
原文节选
第十五条（节选）　因未采取专项防护措施造成损害的，城市轨道交通施工单位应当依法赔偿。
条件义务
-/
def check_8bb90a4ad258_15 : Clause := .duty "因未采取专项防护措施造成损害的" "城市轨道交通施工单位" "依法赔偿"
theorem rule_8bb90a4ad258_15 (f : Key → Fact) :
    evaluate check_8bb90a4ad258_15 f = .opposed ↔ Opposed check_8bb90a4ad258_15 f :=
  opposed_iff _ _
example : probes check_8bb90a4ad258_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189494c9758731e
原文节选
第二十九条（节选）　城市轨道交通因故障不能正常运行的，城市轨道交通经营单位应当按照原票价退还票款。
条件义务
-/
def check_8bb90a4ad258_29 : Clause := .duty "城市轨道交通因故障不能正常运行的" "城市轨道交通经营单位" "按照原票价退还票款"
theorem rule_8bb90a4ad258_29 (f : Key → Fact) :
    evaluate check_8bb90a4ad258_29 f = .opposed ↔ Opposed check_8bb90a4ad258_29 f :=
  opposed_iff _ _
example : probes check_8bb90a4ad258_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189494c9758731e
原文节选
第三十条（节选）　乘客越站乘车的，应当补交相应票款。
条件义务
-/
def check_8bb90a4ad258_30 : Clause := .duty "乘客越站乘车的" "" "补交相应票款"
theorem rule_8bb90a4ad258_30 (f : Key → Fact) :
    evaluate check_8bb90a4ad258_30 f = .opposed ↔ Opposed check_8bb90a4ad258_30 f :=
  opposed_iff _ _
example : probes check_8bb90a4ad258_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b3f4b224c81
原文节选
第八条（节选）　具备条件的，应当规划和建设公共交通专用道、港湾式公共交通停靠站台和公共停车场。
条件义务
-/
def check_764f5b15458f_8 : Clause := .duty "具备条件的" "" "规划和建设公共交通专用道、港湾式公共交通停靠站台和公共停车场"
theorem rule_764f5b15458f_8 (f : Key → Fact) :
    evaluate check_764f5b15458f_8 f = .opposed ↔ Opposed check_764f5b15458f_8 f :=
  opposed_iff _ _
example : probes check_764f5b15458f_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b3f4b224c81
原文节选
第三十二条（节选）　运载不可解体货物的超高、超宽船通过桥梁安全保护区域的，应当提前通知市城管部门。
条件义务
-/
def check_764f5b15458f_32 : Clause := .duty "运载不可解体货物的超高、超宽船通过桥梁安全保护区域的" "" "提前通知市城管部门"
theorem rule_764f5b15458f_32 (f : Key → Fact) :
    evaluate check_764f5b15458f_32 f = .opposed ↔ Opposed check_764f5b15458f_32 f :=
  opposed_iff _ _
example : probes check_764f5b15458f_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b3f4b224c81
原文节选
第三十四条（节选）　确需减免占、挖道费的，应当按照国家、省规定的程序报批。
条件义务
-/
def check_764f5b15458f_34 : Clause := .duty "确需减免占、挖道费的" "" "按照国家、省规定的程序报批"
theorem rule_764f5b15458f_34 (f : Key → Fact) :
    evaluate check_764f5b15458f_34 f = .opposed ↔ Opposed check_764f5b15458f_34 f :=
  opposed_iff _ _
example : probes check_764f5b15458f_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b3f4b224c81
原文节选
第三十五条（节选）　损坏城市道路设施的，责任人应当承担修复费用。
条件义务
-/
def check_764f5b15458f_35 : Clause := .duty "损坏城市道路设施的" "责任人" "承担修复费用"
theorem rule_764f5b15458f_35 (f : Key → Fact) :
    evaluate check_764f5b15458f_35 f = .opposed ↔ Opposed check_764f5b15458f_35 f :=
  opposed_iff _ _
example : probes check_764f5b15458f_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b3f4b224c81
原文节选
第四十条（节选）　经批准建筑工地施工需要临时封闭城市道路的，施工单位应当向社会进行公告。
条件义务
-/
def check_764f5b15458f_40 : Clause := .duty "经批准建筑工地施工需要临时封闭城市道路的" "施工单位" "向社会进行公告"
theorem rule_764f5b15458f_40 (f : Key → Fact) :
    evaluate check_764f5b15458f_40 f = .opposed ↔ Opposed check_764f5b15458f_40 f :=
  opposed_iff _ _
example : probes check_764f5b15458f_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市城市道路限制交通若干规定》
https://flk.npc.gov.cn/detail?id=ff80818189e35e490189f6eeae251efa
原文节选
第十条（节选）　作出限制交通决定时限在六个月以上的，市公安机关应当报市人民政府批准。
条件义务
-/
def check_1f4e67c5cacd_10 : Clause := .duty "作出限制交通决定时限在六个月以上的" "市公安机关" "报市人民政府批准"
theorem rule_1f4e67c5cacd_10 (f : Key → Fact) :
    evaluate check_1f4e67c5cacd_10 f = .opposed ↔ Opposed check_1f4e67c5cacd_10 f :=
  opposed_iff _ _
example : probes check_1f4e67c5cacd_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市城市道路限制交通若干规定》
https://flk.npc.gov.cn/detail?id=ff80818189e35e490189f6eeae251efa
原文节选
第十五条（节选）　市公安交通管理部门作出暂停执行、停止执行或者调整限制交通决定的，应当向社会告知。
条件义务
-/
def check_1f4e67c5cacd_15 : Clause := .duty "市公安交通管理部门作出暂停执行、停止执行或者调整限制交通决定的" "" "向社会告知"
theorem rule_1f4e67c5cacd_15 (f : Key → Fact) :
    evaluate check_1f4e67c5cacd_15 f = .opposed ↔ Opposed check_1f4e67c5cacd_15 f :=
  opposed_iff _ _
example : probes check_1f4e67c5cacd_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c8f585dbb
原文节选
第二十条（节选）　乡、镇人民政府或者街道办事处发现所辖行政区域内的村民自治章程、村规民约、农村集体经济组织章程、村民会议或者村民代表会议的决定有侵害妇女合法权益内容的，应当责令其改正。
条件义务
-/
def check_7cb2c352e524_20 : Clause := .duty "乡、镇人民政府或者街道办事处发现所辖行政区域内的村民自治章程、村规民约、农村集体经济组织章程、村民会议或者村民代表会议的决定有侵害妇女合法权益内容的" "" "责令其改正"
theorem rule_7cb2c352e524_20 (f : Key → Fact) :
    evaluate check_7cb2c352e524_20 f = .opposed ↔ Opposed check_7cb2c352e524_20 f :=
  opposed_iff _ _
example : probes check_7cb2c352e524_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c8f585dbb
原文节选
第二十一条（节选）　夫妻对双方共有的房产、农村土地承包经营权、林权以及其他共有财产申请共有登记的，登记机构应当依法办理。
条件义务
-/
def check_7cb2c352e524_21 : Clause := .duty "夫妻对双方共有的房产、农村土地承包经营权、林权以及其他共有财产申请共有登记的" "登记机构" "依法办理"
theorem rule_7cb2c352e524_21 (f : Key → Fact) :
    evaluate check_7cb2c352e524_21 f = .opposed ↔ Opposed check_7cb2c352e524_21 f :=
  opposed_iff _ _
example : probes check_7cb2c352e524_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市学校食品安全管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016be000ad663148
原文节选
第九条（节选）　学校应当保证食堂视频监控设施有效运行，并向家长公布视频监控二维码。
并列义务
-/
def check_1d5d10721ebf_9 : Clause := .both "学校" "保证食堂视频监控设施有效运行" "向家长公布视频监控二维码"
theorem rule_1d5d10721ebf_9 (f : Key → Fact) :
    evaluate check_1d5d10721ebf_9 f = .opposed ↔ Opposed check_1d5d10721ebf_9 f :=
  opposed_iff _ _
example : probes check_1d5d10721ebf_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市学生身心健康促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0050d9d64e76
原文节选
第四十一条（节选）　市、区县（市）人民政府应当组织教育、人力资源和社会保障等部门按照规定制定配足配齐学校体育教师和心理健康教育教师的工作计划，并确定完成时限。
并列义务
-/
def check_a8eb9c3d8121_41 : Clause := .both "市、区县（市）人民政府" "组织教育、人力资源和社会保障等部门按照规定制定配足配齐学校体育教师和心理健康教育教师的工作计划" "确定完成时限"
theorem rule_a8eb9c3d8121_41 (f : Key → Fact) :
    evaluate check_a8eb9c3d8121_41 f = .opposed ↔ Opposed check_a8eb9c3d8121_41 f :=
  opposed_iff _ _
example : probes check_a8eb9c3d8121_41 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193666df2401b1f
原文节选
第九条（节选）　从事客运出租汽车经营的，应当依法取得客运出租汽车经营许可（以下简称客运经营许可）、车辆道路运输许可和客运出租汽车驾驶员从业资格（以下简称驾驶员从业资格）。
条件义务
-/
def check_cde91cab2cd8_9 : Clause := .duty "从事客运出租汽车经营的" "" "依法取得客运出租汽车经营许可（以下简称客运经营许可）、车辆道路运输许可和客运出租汽车驾驶员从业资格（以下简称驾驶员从业资格）"
theorem rule_cde91cab2cd8_9 (f : Key → Fact) :
    evaluate check_cde91cab2cd8_9 f = .opposed ↔ Opposed check_cde91cab2cd8_9 f :=
  opposed_iff _ _
example : probes check_cde91cab2cd8_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193666df2401b1f
原文节选
第十三条（节选）　巡游车经营者继续从事客运经营活动的，应当向原发放车辆经营权证明的机关提出延续经营权期限申请。
条件义务
-/
def check_cde91cab2cd8_13 : Clause := .duty "巡游车经营者继续从事客运经营活动的" "" "向原发放车辆经营权证明的机关提出延续经营权期限申请"
theorem rule_cde91cab2cd8_13 (f : Key → Fact) :
    evaluate check_cde91cab2cd8_13 f = .opposed ↔ Opposed check_cde91cab2cd8_13 f :=
  opposed_iff _ _
example : probes check_cde91cab2cd8_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193666df2401b1f
原文节选
第十四条（节选）　巡游车个体经营者将车辆经营权转让给个人的，受让人应当先行取得驾驶员从业资格。
条件义务
-/
def check_cde91cab2cd8_14 : Clause := .duty "巡游车个体经营者将车辆经营权转让给个人的" "受让人" "先行取得驾驶员从业资格"
theorem rule_cde91cab2cd8_14 (f : Key → Fact) :
    evaluate check_cde91cab2cd8_14 f = .opposed ↔ Opposed check_cde91cab2cd8_14 f :=
  opposed_iff _ _
example : probes check_cde91cab2cd8_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193666df2401b1f
原文节选
第二十六条（节选）　客运出租汽车经营者暂停或者终止经营的，应当执行国家有关规定。
条件义务
-/
def check_cde91cab2cd8_26 : Clause := .duty "客运出租汽车经营者暂停或者终止经营的" "" "执行国家有关规定"
theorem rule_cde91cab2cd8_26 (f : Key → Fact) :
    evaluate check_cde91cab2cd8_26 f = .opposed ↔ Opposed check_cde91cab2cd8_26 f :=
  opposed_iff _ _
example : probes check_cde91cab2cd8_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193666df2401b1f
原文节选
第四十二条（节选）　被扣押的车辆属于拼装车或者达到报废标准的，交通运输部门应当移送公安机关交通管理部门依法处理。
条件义务
-/
def check_cde91cab2cd8_42 : Clause := .duty "被扣押的车辆属于拼装车或者达到报废标准的" "交通运输部门" "移送公安机关交通管理部门依法处理"
theorem rule_cde91cab2cd8_42 (f : Key → Fact) :
    evaluate check_cde91cab2cd8_42 f = .opposed ↔ Opposed check_cde91cab2cd8_42 f :=
  opposed_iff _ _
example : probes check_cde91cab2cd8_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市居家养老服务设施条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf09190d01aa4
原文节选
第九条（节选）　街道办事处、乡（镇）人民政府应当将设施接收情况及时报告区县（市）民政部门，并向区县（市）国有资产管理部门报备。
并列义务
-/
def check_4e8c88a4fc02_9 : Clause := .both "街道办事处、乡（镇）人民政府" "将设施接收情况及时报告区县（市）民政部门" "向区县（市）国有资产管理部门报备"
theorem rule_4e8c88a4fc02_9 (f : Key → Fact) :
    evaluate check_4e8c88a4fc02_9 f = .opposed ↔ Opposed check_4e8c88a4fc02_9 f :=
  opposed_iff _ _
example : probes check_4e8c88a4fc02_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市应用散装水泥和预拌混凝土管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176266df2bc54a1
原文节选
第十七条（节选）　工程设计单位应当依据设计规范和预拌混凝土标准进行设计，并在施工图设计文件中明确预拌混凝土的品种和性能指标。
并列义务
-/
def check_09fb2516b39b_17 : Clause := .both "工程设计单位" "依据设计规范和预拌混凝土标准进行设计" "在施工图设计文件中明确预拌混凝土的品种和性能指标"
theorem rule_09fb2516b39b_17 (f : Key → Fact) :
    evaluate check_09fb2516b39b_17 f = .opposed ↔ Opposed check_09fb2516b39b_17 f :=
  opposed_iff _ _
example : probes check_09fb2516b39b_17 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市建筑市场管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287596b2337c
原文节选
第十六条（节选）　增加工作量的，应当在合同中明确增加费用的承担方。
条件义务
-/
def check_8b7cb6ae18ec_16 : Clause := .duty "增加工作量的" "" "在合同中明确增加费用的承担方"
theorem rule_8b7cb6ae18ec_16 (f : Key → Fact) :
    evaluate check_8b7cb6ae18ec_16 f = .opposed ↔ Opposed check_8b7cb6ae18ec_16 f :=
  opposed_iff _ _
example : probes check_8b7cb6ae18ec_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市房地产经纪管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017df9656e0b3041
原文节选
第十六条（节选）　委托人要求查验房地产经纪从业人员服务工牌信息的，房地产经纪从业人员应当予以配合。
条件义务
-/
def check_149080b38a14_16 : Clause := .duty "委托人要求查验房地产经纪从业人员服务工牌信息的" "房地产经纪从业人员" "予以配合"
theorem rule_149080b38a14_16 (f : Key → Fact) :
    evaluate check_149080b38a14_16 f = .opposed ↔ Opposed check_149080b38a14_16 f :=
  opposed_iff _ _
example : probes check_149080b38a14_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2cbd7c3380b
原文节选
第九条（节选）　受委托管理人未履行房屋使用安全责任的，房屋使用安全责任人不得以与受委托管理人有约定为由拒绝承担房屋使用安全责任。
条件禁止
-/
def check_5c720787244a_9 : Clause := .ban "受委托管理人未履行房屋使用安全责任的" "房屋使用安全责任人" "以与受委托管理人有约定为由拒绝承担房屋使用安全责任"
theorem rule_5c720787244a_9 (f : Key → Fact) :
    evaluate check_5c720787244a_9 f = .opposed ↔ Opposed check_5c720787244a_9 f :=
  opposed_iff _ _
example : probes check_5c720787244a_9 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2cbd7c3380b
原文节选
第十六条（节选）　非住宅房屋装饰装修需要变动建筑主体或者承重结构且依法可不办理施工许可证的，房屋使用安全责任人应当在施工前将房屋权属证明、装饰装修设计方案、施工合同和施工方案报送区县（市）住房和城乡建设主管部门备案。
条件义务
-/
def check_5c720787244a_16 : Clause := .duty "非住宅房屋装饰装修需要变动建筑主体或者承重结构且依法可不办理施工许可证的" "房屋使用安全责任人" "在施工前将房屋权属证明、装饰装修设计方案、施工合同和施工方案报送区县（市）住房和城乡建设主管部门备案"
theorem rule_5c720787244a_16 (f : Key → Fact) :
    evaluate check_5c720787244a_16 f = .opposed ↔ Opposed check_5c720787244a_16 f :=
  opposed_iff _ _
example : probes check_5c720787244a_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2cbd7c3380b
原文节选
第三十一条（节选）　房屋安全应急抢险需要办理相关手续的，有关单位应当优先办理。
条件义务
-/
def check_5c720787244a_31 : Clause := .duty "房屋安全应急抢险需要办理相关手续的" "有关单位" "优先办理"
theorem rule_5c720787244a_31 (f : Key → Fact) :
    evaluate check_5c720787244a_31 f = .opposed ↔ Opposed check_5c720787244a_31 f :=
  opposed_iff _ _
example : probes check_5c720787244a_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市改造后老旧住宅小区物业管理规定》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a66b7115619
原文节选
第七条（节选）　验收不合格或者存在问题的，建设单位应当组织整改。
条件义务
-/
def check_335e4d9a679b_7 : Clause := .duty "验收不合格或者存在问题的" "建设单位" "组织整改"
theorem rule_335e4d9a679b_7 (f : Key → Fact) :
    evaluate check_335e4d9a679b_7 f = .opposed ↔ Opposed check_335e4d9a679b_7 f :=
  opposed_iff _ _
example : probes check_335e4d9a679b_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市改造后老旧住宅小区物业管理规定》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a66b7115619
原文节选
第十条（节选）　业主依法决定自行管理物业管理区域的，应当制定并表决通过自行管理方案。
条件义务
-/
def check_335e4d9a679b_10 : Clause := .duty "业主依法决定自行管理物业管理区域的" "" "制定并表决通过自行管理方案"
theorem rule_335e4d9a679b_10 (f : Key → Fact) :
    evaluate check_335e4d9a679b_10 f = .opposed ↔ Opposed check_335e4d9a679b_10 f :=
  opposed_iff _ _
example : probes check_335e4d9a679b_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市改造后老旧住宅小区物业管理规定》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a66b7115619
原文节选
第十四条（节选）　因相关业主、物业使用人阻挠维修养护造成其他业主、物业使用人财产损失的，应当承担赔偿责任。
条件义务
-/
def check_335e4d9a679b_14 : Clause := .duty "因相关业主、物业使用人阻挠维修养护造成其他业主、物业使用人财产损失的" "" "承担赔偿责任"
theorem rule_335e4d9a679b_14 (f : Key → Fact) :
    evaluate check_335e4d9a679b_14 f = .opposed ↔ Opposed check_335e4d9a679b_14 f :=
  opposed_iff _ _
example : probes check_335e4d9a679b_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01736f0d997d0189
原文节选
第三十条（节选）　有关单位应当及时受理，并将办理结果告知建议人、投诉人。
并列义务
-/
def check_0f638236db51_30 : Clause := .both "有关单位" "及时受理" "将办理结果告知建议人、投诉人"
theorem rule_0f638236db51_30 (f : Key → Fact) :
    evaluate check_0f638236db51_30 f = .opposed ↔ Opposed check_0f638236db51_30 f :=
  opposed_iff _ _
example : probes check_0f638236db51_30 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b647ebe5945
原文节选
第七条（节选）　对建设立体式停车场和利用地下空间建设停车场的，市、区人民政府应当予以扶持。
条件义务
-/
def check_5bb1250bb6e6_7 : Clause := .duty "对建设立体式停车场和利用地下空间建设停车场的" "市、区人民政府" "予以扶持"
theorem rule_5bb1250bb6e6_7 (f : Key → Fact) :
    evaluate check_5bb1250bb6e6_7 f = .opposed ↔ Opposed check_5bb1250bb6e6_7 f :=
  opposed_iff _ _
example : probes check_5bb1250bb6e6_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市松花江沿江旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019366728ee21b50
原文节选
第四十条（节选）　相关部门应当按照职责依法受理、处置投诉，并将处理结果告知投诉人。
并列义务
-/
def check_f97717d27600_40 : Clause := .both "相关部门" "按照职责依法受理、处置投诉" "将处理结果告知投诉人"
theorem rule_f97717d27600_40 (f : Key → Fact) :
    evaluate check_f97717d27600_40 f = .opposed ↔ Opposed check_f97717d27600_40 f :=
  opposed_iff _ _
example : probes check_f97717d27600_40 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9dec6f13645
原文节选
第二十条（节选）　机关、团体、企业事业单位和其他组织人事档案发生丢失、损毁的，有关单位应当及时采取补救措施。
条件义务
-/
def check_0dff670eab84_20 : Clause := .duty "机关、团体、企业事业单位和其他组织人事档案发生丢失、损毁的" "有关单位" "及时采取补救措施"
theorem rule_0dff670eab84_20 (f : Key → Fact) :
    evaluate check_0dff670eab84_20 f = .opposed ↔ Opposed check_0dff670eab84_20 f :=
  opposed_iff _ _
example : probes check_0dff670eab84_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市民营企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c20fa656a1797
原文节选
第十三条（节选）　民营企业达到规定条件的，应当给予补助等相关扶持政策。
条件义务
-/
def check_afde33c0db01_13 : Clause := .duty "民营企业达到规定条件的" "" "给予补助等相关扶持政策"
theorem rule_afde33c0db01_13 (f : Key → Fact) :
    evaluate check_afde33c0db01_13 f = .opposed ↔ Opposed check_afde33c0db01_13 f :=
  opposed_iff _ _
example : probes check_afde33c0db01_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市民营企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c20fa656a1797
原文节选
第三十六条（节选）　需要对涉案民营企业经营者、管理者或者涉案民营企业的账户、账册及财产采取措施的，应当严格履行法定程序。
条件义务
-/
def check_afde33c0db01_36 : Clause := .duty "需要对涉案民营企业经营者、管理者或者涉案民营企业的账户、账册及财产采取措施的" "" "严格履行法定程序"
theorem rule_afde33c0db01_36 (f : Key → Fact) :
    evaluate check_afde33c0db01_36 f = .opposed ↔ Opposed check_afde33c0db01_36 f :=
  opposed_iff _ _
example : probes check_afde33c0db01_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市水生态监测条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b49bbb158d3
原文节选
第十五条（节选）　从事水生态监测活动的单位和人员发现水生态异常的，应当立即向所在地水行政主管部门报告。
条件义务
-/
def check_06f057ae29d9_15 : Clause := .duty "从事水生态监测活动的单位和人员发现水生态异常的" "" "立即向所在地水行政主管部门报告"
theorem rule_06f057ae29d9_15 (f : Key → Fact) :
    evaluate check_06f057ae29d9_15 f = .opposed ↔ Opposed check_06f057ae29d9_15 f :=
  opposed_iff _ _
example : probes check_06f057ae29d9_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9e2f4113664
原文节选
第二十二条（节选）　单位或者个人需要临时占用河道管理范围内水域或者陆域进行经营活动的，应当按照河道管理权限办理审批手续。
条件义务
-/
def check_1011717703fe_22 : Clause := .duty "单位或者个人需要临时占用河道管理范围内水域或者陆域进行经营活动的" "" "按照河道管理权限办理审批手续"
theorem rule_1011717703fe_22 (f : Key → Fact) :
    evaluate check_1011717703fe_22 f = .opposed ↔ Opposed check_1011717703fe_22 f :=
  opposed_iff _ _
example : probes check_1011717703fe_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183d3f313d45bde
原文节选
第十八条（节选）　生活垃圾分类投放管理责任人按照规定履行管理职责的，有关单位和个人应当予以配合。
条件义务
-/
def check_c24cfc0948b1_18 : Clause := .duty "生活垃圾分类投放管理责任人按照规定履行管理职责的" "有关单位和个人" "予以配合"
theorem rule_c24cfc0948b1_18 (f : Key → Fact) :
    evaluate check_c24cfc0948b1_18 f = .opposed ↔ Opposed check_c24cfc0948b1_18 f :=
  opposed_iff _ _
example : probes check_c24cfc0948b1_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183d3f313d45bde
原文节选
第二十三条（节选）　市、区县（市）人民政府应当建立和完善生活垃圾分类管理的监督考核制度，并纳入政府考核指标。
并列义务
-/
def check_c24cfc0948b1_23 : Clause := .both "市、区县（市）人民政府" "建立和完善生活垃圾分类管理的监督考核制度" "纳入政府考核指标"
theorem rule_c24cfc0948b1_23 (f : Key → Fact) :
    evaluate check_c24cfc0948b1_23 f = .opposed ↔ Opposed check_c24cfc0948b1_23 f :=
  opposed_iff _ _
example : probes check_c24cfc0948b1_23 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b71dde759ab
原文节选
第十条（节选）　电梯制造单位委托其他单位进行电梯安装、改造、修理的，应当提供必要备件和技术支持。
条件义务
-/
def check_7772e4cc1411_10 : Clause := .duty "电梯制造单位委托其他单位进行电梯安装、改造、修理的" "" "提供必要备件和技术支持"
theorem rule_7772e4cc1411_10 (f : Key → Fact) :
    evaluate check_7772e4cc1411_10 f = .opposed ↔ Opposed check_7772e4cc1411_10 f :=
  opposed_iff _ _
example : probes check_7772e4cc1411_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b71dde759ab
原文节选
第二十二条（节选）　乘客发现电梯运行异常的，应当立即告知电梯使用管理单位。
条件义务
-/
def check_7772e4cc1411_22 : Clause := .duty "乘客发现电梯运行异常的" "" "立即告知电梯使用管理单位"
theorem rule_7772e4cc1411_22 (f : Key → Fact) :
    evaluate check_7772e4cc1411_22 f = .opposed ↔ Opposed check_7772e4cc1411_22 f :=
  opposed_iff _ _
example : probes check_7772e4cc1411_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b71dde759ab
原文节选
第二十三条（节选）　居民住宅小区电梯需要更新、改造、修理的，电梯使用管理单位和业主委员会应当及时组织实施。
条件义务
-/
def check_7772e4cc1411_23 : Clause := .duty "居民住宅小区电梯需要更新、改造、修理的" "电梯使用管理单位和业主委员会" "及时组织实施"
theorem rule_7772e4cc1411_23 (f : Key → Fact) :
    evaluate check_7772e4cc1411_23 f = .opposed ↔ Opposed check_7772e4cc1411_23 f :=
  opposed_iff _ _
example : probes check_7772e4cc1411_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市社会信用体系建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177050a262b1c64
原文节选
第十一条（节选）　因国家利益、社会公共利益需要改变承诺、合同约定的，应当依照法定权限和程序进行。
条件义务
-/
def check_94544702489d_11 : Clause := .duty "因国家利益、社会公共利益需要改变承诺、合同约定的" "" "依照法定权限和程序进行"
theorem rule_94544702489d_11 (f : Key → Fact) :
    evaluate check_94544702489d_11 f = .opposed ↔ Opposed check_94544702489d_11 f :=
  opposed_iff _ _
example : probes check_94544702489d_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市社会信用体系建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177050a262b1c64
原文节选
第三十一条（节选）　自然人被认定为失信惩戒对象的，应当实行事前告知。
条件义务
-/
def check_94544702489d_31 : Clause := .duty "自然人被认定为失信惩戒对象的" "" "实行事前告知"
theorem rule_94544702489d_31 (f : Key → Fact) :
    evaluate check_94544702489d_31 f = .opposed ↔ Opposed check_94544702489d_31 f :=
  opposed_iff _ _
example : probes check_94544702489d_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市立法听证规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aeef55bff
原文节选
第四十三条（节选）　市人民政府举行听证会的，应当在收到规章送审稿后举行。
条件义务
-/
def check_38db80434386_43 : Clause := .duty "市人民政府举行听证会的" "" "在收到规章送审稿后举行"
theorem rule_38db80434386_43 (f : Key → Fact) :
    evaluate check_38db80434386_43 f = .opposed ↔ Opposed check_38db80434386_43 f :=
  opposed_iff _ _
example : probes check_38db80434386_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977f78ee3350f
原文节选
第十八条（节选）　当事人拒不停止建设或者逾期不拆除、回填的，防控查处机关应当依法立即强制拆除、回填。
条件义务
-/
def check_348b32b5451e_18 : Clause := .duty "当事人拒不停止建设或者逾期不拆除、回填的" "防控查处机关" "依法立即强制拆除、回填"
theorem rule_348b32b5451e_18 (f : Key → Fact) :
    evaluate check_348b32b5451e_18 f = .opposed ↔ Opposed check_348b32b5451e_18 f :=
  opposed_iff _ _
example : probes check_348b32b5451e_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市金上京遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977fe569f3531
原文节选
第十八条（节选）　因组织搬迁、拆除建筑物和构筑物、移植树木等给相关单位和居民合法权益造成损失的，区人民政府应当依法给予补偿。
条件义务
-/
def check_0413cc6581f6_18 : Clause := .duty "因组织搬迁、拆除建筑物和构筑物、移植树木等给相关单位和居民合法权益造成损失的" "区人民政府" "依法给予补偿"
theorem rule_0413cc6581f6_18 (f : Key → Fact) :
    evaluate check_0413cc6581f6_18 f = .opposed ↔ Opposed check_0413cc6581f6_18 f :=
  opposed_iff _ _
example : probes check_0413cc6581f6_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a32afc6824fb
原文节选
第五条（节选）　社会力量参与院前医疗急救的，应当服从卫生健康主管部门的统一组织、管理。
条件义务
-/
def check_f83d7fcb1036_5 : Clause := .duty "社会力量参与院前医疗急救的" "" "服从卫生健康主管部门的统一组织、管理"
theorem rule_f83d7fcb1036_5 (f : Key → Fact) :
    evaluate check_f83d7fcb1036_5 f = .opposed ↔ Opposed check_f83d7fcb1036_5 f :=
  opposed_iff _ _
example : probes check_f83d7fcb1036_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a32afc6824fb
原文节选
第二十条（节选）　确需将患者转运至其他医疗机构进行救治的，应当由首诊院内医生判断转运安全性。
条件义务
-/
def check_f83d7fcb1036_20 : Clause := .duty "确需将患者转运至其他医疗机构进行救治的" "" "由首诊院内医生判断转运安全性"
theorem rule_f83d7fcb1036_20 (f : Key → Fact) :
    evaluate check_f83d7fcb1036_20 f = .opposed ↔ Opposed check_f83d7fcb1036_20 f :=
  opposed_iff _ _
example : probes check_f83d7fcb1036_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
