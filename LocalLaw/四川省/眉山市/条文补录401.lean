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

/- 《眉山市三苏遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d0445ae7054f5
原文节选
第十三条（节选）　市、区县文物行政主管部门应当根据保护规划制定保护措施，并公告施行。
并列义务
-/
def check_75ab04cb9e41_13 : Clause := .both "市、区县文物行政主管部门" "根据保护规划制定保护措施" "公告施行"
theorem rule_75ab04cb9e41_13 (f : Key → Fact) :
    evaluate check_75ab04cb9e41_13 f = .opposed ↔ Opposed check_75ab04cb9e41_13 f :=
  opposed_iff _ _
example : probes check_75ab04cb9e41_13 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《眉山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191defea8f72260
原文节选
第二十九条（节选）　市、县（区）人民政府及其有关部门应当及时向社会公布行政许可事项清单，并进行动态调整。
并列义务
-/
def check_3d593e3ad18e_29 : Clause := .both "市、县（区）人民政府及其有关部门" "及时向社会公布行政许可事项清单" "进行动态调整"
theorem rule_3d593e3ad18e_29 (f : Key → Fact) :
    evaluate check_3d593e3ad18e_29 f = .opposed ↔ Opposed check_3d593e3ad18e_29 f :=
  opposed_iff _ _
example : probes check_3d593e3ad18e_29 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《眉山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191defea8f72260
原文节选
第三十四条（节选）　市人民政府及其有关部门应当确定低风险工程建设项目的具体范围，并向社会公布。
并列义务
-/
def check_3d593e3ad18e_34 : Clause := .both "市人民政府及其有关部门" "确定低风险工程建设项目的具体范围" "向社会公布"
theorem rule_3d593e3ad18e_34 (f : Key → Fact) :
    evaluate check_3d593e3ad18e_34 f = .opposed ↔ Opposed check_3d593e3ad18e_34 f :=
  opposed_iff _ _
example : probes check_3d593e3ad18e_34 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《眉山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191defea8f72260
原文节选
第三十五条（节选）　市、县（区）人民政府及其有关部门应当定期开展惠企政策执行情况评估，并根据评估结果及时调整政策、改进工作。
并列义务
-/
def check_3d593e3ad18e_35 : Clause := .both "市、县（区）人民政府及其有关部门" "定期开展惠企政策执行情况评估" "根据评估结果及时调整政策、改进工作"
theorem rule_3d593e3ad18e_35 (f : Key → Fact) :
    evaluate check_3d593e3ad18e_35 f = .opposed ↔ Opposed check_3d593e3ad18e_35 f :=
  opposed_iff _ _
example : probes check_3d593e3ad18e_35 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《眉山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191defea8f72260
原文节选
第四十三条（节选）　依法对涉案财物采取查封、扣押、冻结等强制措施的，不得超权限、超范围、超时限。
条件禁止
-/
def check_3d593e3ad18e_43 : Clause := .ban "依法对涉案财物采取查封、扣押、冻结等强制措施的" "" "超权限、超范围、超时限"
theorem rule_3d593e3ad18e_43 (f : Key → Fact) :
    evaluate check_3d593e3ad18e_43 f = .opposed ↔ Opposed check_3d593e3ad18e_43 f :=
  opposed_iff _ _
example : probes check_3d593e3ad18e_43 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《眉山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047879abc789a
原文节选
第十四条（节选）　市、区县人民政府农业农村主管部门应当推动农村人居环境信息化、数字化建设，并会同有关部门开展环境指标、设施设备、生产经营、卫生保洁、便民服务、社会治安、人员流动等要素的智能化管理。
并列义务
-/
def check_e94d9ca5beb4_14 : Clause := .both "市、区县人民政府农业农村主管部门" "推动农村人居环境信息化、数字化建设" "会同有关部门开展环境指标、设施设备、生产经营、卫生保洁、便民服务、社会治安、人员流动等要素的智能化管理"
theorem rule_e94d9ca5beb4_14 (f : Key → Fact) :
    evaluate check_e94d9ca5beb4_14 f = .opposed ↔ Opposed check_e94d9ca5beb4_14 f :=
  opposed_iff _ _
example : probes check_e94d9ca5beb4_14 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《眉山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047879abc789a
原文节选
第三十八条（节选）　清运单位应当建立完善垃圾运输处理台账，并定时收集、清运生活垃圾。
并列义务
-/
def check_e94d9ca5beb4_38 : Clause := .both "清运单位" "建立完善垃圾运输处理台账" "定时收集、清运生活垃圾"
theorem rule_e94d9ca5beb4_38 (f : Key → Fact) :
    evaluate check_e94d9ca5beb4_38 f = .opposed ↔ Opposed check_e94d9ca5beb4_38 f :=
  opposed_iff _ _
example : probes check_e94d9ca5beb4_38 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《眉山市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820a6be624c
原文节选
第十七条（节选）　新设行政许可、行政收费、行政处罚、行政强制措施和其他涉及行政管理部门与管理相对人之间重大利害关系的，应当依法组织听证会。
条件义务
-/
def check_6fd0924362eb_17 : Clause := .duty "新设行政许可、行政收费、行政处罚、行政强制措施和其他涉及行政管理部门与管理相对人之间重大利害关系的" "" "依法组织听证会"
theorem rule_6fd0924362eb_17 (f : Key → Fact) :
    evaluate check_6fd0924362eb_17 f = .opposed ↔ Opposed check_6fd0924362eb_17 f :=
  opposed_iff _ _
example : probes check_6fd0924362eb_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《眉山市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820a6be624c
原文节选
第二十条（节选）　不列入会议议程的，应当向提案人说明。
条件义务
-/
def check_6fd0924362eb_20 : Clause := .duty "不列入会议议程的" "" "向提案人说明"
theorem rule_6fd0924362eb_20 (f : Key → Fact) :
    evaluate check_6fd0924362eb_20 f = .opposed ↔ Opposed check_6fd0924362eb_20 f :=
  opposed_iff _ _
example : probes check_6fd0924362eb_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《眉山市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820a6be624c
原文节选
第三十条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_6fd0924362eb_30 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_6fd0924362eb_30 (f : Key → Fact) :
    evaluate check_6fd0924362eb_30 f = .opposed ↔ Opposed check_6fd0924362eb_30 f :=
  opposed_iff _ _
example : probes check_6fd0924362eb_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《眉山市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820a6be624c
原文节选
第三十九条（节选）　对有关的专门委员会的重要审议意见没有采纳的，应当向有关的专门委员会反馈。
条件义务
-/
def check_6fd0924362eb_39 : Clause := .duty "对有关的专门委员会的重要审议意见没有采纳的" "" "向有关的专门委员会反馈"
theorem rule_6fd0924362eb_39 (f : Key → Fact) :
    evaluate check_6fd0924362eb_39 f = .opposed ↔ Opposed check_6fd0924362eb_39 f :=
  opposed_iff _ _
example : probes check_6fd0924362eb_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《眉山市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04787aa5506e1
原文节选
第四条（节选）　发现存在大气污染问题的，应当及时向负有大气污染防治监督管理职责的有关部门报告。
条件义务
-/
def check_5ab7482024a3_4 : Clause := .duty "发现存在大气污染问题的" "" "及时向负有大气污染防治监督管理职责的有关部门报告"
theorem rule_5ab7482024a3_4 (f : Key → Fact) :
    evaluate check_5ab7482024a3_4 f = .opposed ↔ Opposed check_5ab7482024a3_4 f :=
  opposed_iff _ _
example : probes check_5ab7482024a3_4 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《眉山市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04787aa5506e1
原文节选
第十八条（节选）　城市建成区内既有但不符合大气环境治理要求的，市、县（区）人民政府应当依法督促其提升改造或者逐步外迁。
条件义务
-/
def check_5ab7482024a3_18 : Clause := .duty "城市建成区内既有但不符合大气环境治理要求的" "市、县（区）人民政府" "依法督促其提升改造或者逐步外迁"
theorem rule_5ab7482024a3_18 (f : Key → Fact) :
    evaluate check_5ab7482024a3_18 f = .opposed ↔ Opposed check_5ab7482024a3_18 f :=
  opposed_iff _ _
example : probes check_5ab7482024a3_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《眉山市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04787aa5506e1
原文节选
第二十一条（节选）　市、县（区）人民政府生态环境主管部门在检查中发现机动车排放检验不合格、排放黑烟或者其他明显可视污染物等违法行为的，应当及时将相关监测数据资料移送公安机关交通管理部门依法处理。
条件义务
-/
def check_5ab7482024a3_21 : Clause := .duty "市、县（区）人民政府生态环境主管部门在检查中发现机动车排放检验不合格、排放黑烟或者其他明显可视污染物等违法行为的" "" "及时将相关监测数据资料移送公安机关交通管理部门依法处理"
theorem rule_5ab7482024a3_21 (f : Key → Fact) :
    evaluate check_5ab7482024a3_21 f = .opposed ↔ Opposed check_5ab7482024a3_21 f :=
  opposed_iff _ _
example : probes check_5ab7482024a3_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《眉山市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04787aa5506e1
原文节选
第二十八条（节选）　既有但不符合大气环境治理要求的，应当按照市、县（区）人民政府规定逐步外迁。
条件义务
-/
def check_5ab7482024a3_28 : Clause := .duty "既有但不符合大气环境治理要求的" "" "按照市、县（区）人民政府规定逐步外迁"
theorem rule_5ab7482024a3_28 (f : Key → Fact) :
    evaluate check_5ab7482024a3_28 f = .opposed ↔ Opposed check_5ab7482024a3_28 f :=
  opposed_iff _ _
example : probes check_5ab7482024a3_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《眉山市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04787aa5506e1
原文节选
第三十四条（节选）　新建、改建、扩建洗染店的，应当使用具有净化回收干洗溶剂功能的全封闭式干洗机。
条件义务
-/
def check_5ab7482024a3_34 : Clause := .duty "新建、改建、扩建洗染店的" "" "使用具有净化回收干洗溶剂功能的全封闭式干洗机"
theorem rule_5ab7482024a3_34 (f : Key → Fact) :
    evaluate check_5ab7482024a3_34 f = .opposed ↔ Opposed check_5ab7482024a3_34 f :=
  opposed_iff _ _
example : probes check_5ab7482024a3_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《眉山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee6caec44a98
原文节选
第八条（节选）　对实名投诉、举报或者提供有效联系方式的，应当及时反馈办理情况。
条件义务
-/
def check_97d3876da6a5_8 : Clause := .duty "对实名投诉、举报或者提供有效联系方式的" "" "及时反馈办理情况"
theorem rule_97d3876da6a5_8 (f : Key → Fact) :
    evaluate check_97d3876da6a5_8 f = .opposed ↔ Opposed check_97d3876da6a5_8 f :=
  opposed_iff _ _
example : probes check_97d3876da6a5_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《眉山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee6caec44a98
原文节选
第四十一条（节选）　携宠物出户的，应当及时清除宠物排泄物。
条件义务
-/
def check_97d3876da6a5_41 : Clause := .duty "携宠物出户的" "" "及时清除宠物排泄物"
theorem rule_97d3876da6a5_41 (f : Key → Fact) :
    evaluate check_97d3876da6a5_41 f = .opposed ↔ Opposed check_97d3876da6a5_41 f :=
  opposed_iff _ _
example : probes check_97d3876da6a5_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《眉山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dabcf51a05ea
原文节选
第二十条（节选）　国家机关、企事业单位、社会团体、其他组织应当制定文明行为规范引导措施和行业文明行为标准，并将文明行为培训纳入任职培训、岗位培训内容。
并列义务
-/
def check_35ace803d647_20 : Clause := .both "国家机关、企事业单位、社会团体、其他组织" "制定文明行为规范引导措施和行业文明行为标准" "将文明行为培训纳入任职培训、岗位培训内容"
theorem rule_35ace803d647_20 (f : Key → Fact) :
    evaluate check_35ace803d647_20 f = .opposed ↔ Opposed check_35ace803d647_20 f :=
  opposed_iff _ _
example : probes check_35ace803d647_20 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《眉山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401904355877a3096
原文节选
第三十五条（节选）　区县人民政府价格主管部门应当每三年进行政府指导价评估，并会同住房和城乡建设主管部门根据评估结果适时调整。
并列义务
-/
def check_f8d46ccd85fa_35 : Clause := .both "区县人民政府价格主管部门" "每三年进行政府指导价评估" "会同住房和城乡建设主管部门根据评估结果适时调整"
theorem rule_f8d46ccd85fa_35 (f : Key → Fact) :
    evaluate check_f8d46ccd85fa_35 f = .opposed ↔ Opposed check_f8d46ccd85fa_35 f :=
  opposed_iff _ _
example : probes check_f8d46ccd85fa_35 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《眉山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401904355877a3096
原文节选
第四十三条（节选）　物业服务人未履行退出交接手续的，不得擅自退出物业服务区域或者停止物业服务。
条件禁止
-/
def check_f8d46ccd85fa_43 : Clause := .ban "物业服务人未履行退出交接手续的" "" "擅自退出物业服务区域或者停止物业服务"
theorem rule_f8d46ccd85fa_43 (f : Key → Fact) :
    evaluate check_f8d46ccd85fa_43 f = .opposed ↔ Opposed check_f8d46ccd85fa_43 f :=
  opposed_iff _ _
example : probes check_f8d46ccd85fa_43 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《眉山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401904355877a3096
原文节选
第五十六条（节选）　业主委员会应当单独列账，并定期公布共有部分的经营与收益情况。
并列义务
-/
def check_f8d46ccd85fa_56 : Clause := .both "业主委员会" "单独列账" "定期公布共有部分的经营与收益情况"
theorem rule_f8d46ccd85fa_56 (f : Key → Fact) :
    evaluate check_f8d46ccd85fa_56 f = .opposed ↔ Opposed check_f8d46ccd85fa_56 f :=
  opposed_iff _ _
example : probes check_f8d46ccd85fa_56 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《眉山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401904355877a3096
原文节选
第六十一条（节选）　业主分户账面维修资金余额不足首次交存金额的百分之三十的，业主应当及时补交。
条件义务
-/
def check_f8d46ccd85fa_61 : Clause := .duty "业主分户账面维修资金余额不足首次交存金额的百分之三十的" "业主" "及时补交"
theorem rule_f8d46ccd85fa_61 (f : Key → Fact) :
    evaluate check_f8d46ccd85fa_61 f = .opposed ↔ Opposed check_f8d46ccd85fa_61 f :=
  opposed_iff _ _
example : probes check_f8d46ccd85fa_61 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《眉山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401904355877a3096
原文节选
第六十二条（节选）　市、区县人民政府住房和城乡建设主管部门应当每季度与专户管理银行核对住宅专项维修资金账目，并每年向业主公布。
并列义务
-/
def check_f8d46ccd85fa_62 : Clause := .both "市、区县人民政府住房和城乡建设主管部门" "每季度与专户管理银行核对住宅专项维修资金账目" "每年向业主公布"
theorem rule_f8d46ccd85fa_62 (f : Key → Fact) :
    evaluate check_f8d46ccd85fa_62 f = .opposed ↔ Opposed check_f8d46ccd85fa_62 f :=
  opposed_iff _ _
example : probes check_f8d46ccd85fa_62 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《眉山市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047876ad67897
原文节选
第十五条（节选）　市、区县人民政府应当在集中式饮用水水源保护区的边界设立明确的地理界标和明显的警示标志，并公布保护区平面图。
并列义务
-/
def check_004236776583_15 : Clause := .both "市、区县人民政府" "在集中式饮用水水源保护区的边界设立明确的地理界标和明显的警示标志" "公布保护区平面图"
theorem rule_004236776583_15 (f : Key → Fact) :
    evaluate check_004236776583_15 f = .opposed ↔ Opposed check_004236776583_15 f :=
  opposed_iff _ _
example : probes check_004236776583_15 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《眉山市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047876ad67897
原文节选
第十七条（节选）　市、区县人民政府应当组织编制集中式饮用水水源地保护规划及年度实施方案，并向本级人民代表大会及其常务委员会报告。
并列义务
-/
def check_004236776583_17 : Clause := .both "市、区县人民政府" "组织编制集中式饮用水水源地保护规划及年度实施方案" "向本级人民代表大会及其常务委员会报告"
theorem rule_004236776583_17 (f : Key → Fact) :
    evaluate check_004236776583_17 f = .opposed ↔ Opposed check_004236776583_17 f :=
  opposed_iff _ _
example : probes check_004236776583_17 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《眉山市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047876ad67897
原文节选
第二十七条（节选）　在集中式饮用水水源二级保护区和准保护区内家庭分散养殖畜禽的，应当实施畜禽粪便还田或者综合利用。
条件义务
-/
def check_004236776583_27 : Clause := .duty "在集中式饮用水水源二级保护区和准保护区内家庭分散养殖畜禽的" "" "实施畜禽粪便还田或者综合利用"
theorem rule_004236776583_27 (f : Key → Fact) :
    evaluate check_004236776583_27 f = .opposed ↔ Opposed check_004236776583_27 f :=
  opposed_iff _ _
example : probes check_004236776583_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《眉山市黑龙滩水库保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890ba85fd65fdd
原文节选
第十一条（节选）　建设单位、施工单位应当制定污染防治和水土保持方案，并采取有效措施保护周边生态环境。
并列义务
-/
def check_1b8df62c3d2f_11 : Clause := .both "建设单位、施工单位" "制定污染防治和水土保持方案" "采取有效措施保护周边生态环境"
theorem rule_1b8df62c3d2f_11 (f : Key → Fact) :
    evaluate check_1b8df62c3d2f_11 f = .opposed ↔ Opposed check_1b8df62c3d2f_11 f :=
  opposed_iff _ _
example : probes check_1b8df62c3d2f_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《眉山市黑龙滩水库保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890ba85fd65fdd
原文节选
第十五条（节选）　黑龙滩风景名胜区管理机构应当加强对黑龙滩风景名胜区范围内餐饮、住宿等服务业的管理，并制定相应的管理办法。
并列义务
-/
def check_1b8df62c3d2f_15 : Clause := .both "黑龙滩风景名胜区管理机构" "加强对黑龙滩风景名胜区范围内餐饮、住宿等服务业的管理" "制定相应的管理办法"
theorem rule_1b8df62c3d2f_15 (f : Key → Fact) :
    evaluate check_1b8df62c3d2f_15 f = .opposed ↔ Opposed check_1b8df62c3d2f_15 f :=
  opposed_iff _ _
example : probes check_1b8df62c3d2f_15 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
