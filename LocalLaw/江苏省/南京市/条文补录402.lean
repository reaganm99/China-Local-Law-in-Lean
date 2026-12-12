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

/- 《南京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0b3aa23007d
原文节选
第三十九条（节选）　城市管理行政主管部门应当对生活垃圾收集、运输、处置单位报告的情况进行分析，并会同镇人民政府、街道办事处加强对相关住宅区、农村居住区和单位的指导督促。
并列义务
-/
def check_ed9d801dc2e4_39 : Clause := .both "城市管理行政主管部门" "对生活垃圾收集、运输、处置单位报告的情况进行分析" "会同镇人民政府、街道办事处加强对相关住宅区、农村居住区和单位的指导督促"
theorem rule_ed9d801dc2e4_39 (f : Key → Fact) :
    evaluate check_ed9d801dc2e4_39 f = .opposed ↔ Opposed check_ed9d801dc2e4_39 f :=
  opposed_iff _ _
example : probes check_ed9d801dc2e4_39 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南京市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5d46020369c
原文节选
第二十四条（节选）　增设电梯的既有住宅房屋出售、出租的，应当对增设电梯相关事项作出明确约定。
条件义务
-/
def check_f55a0c3ff2b0_24 : Clause := .duty "增设电梯的既有住宅房屋出售、出租的" "" "对增设电梯相关事项作出明确约定"
theorem rule_f55a0c3ff2b0_24 (f : Key → Fact) :
    evaluate check_f55a0c3ff2b0_24 f = .opposed ↔ Opposed check_f55a0c3ff2b0_24 f :=
  opposed_iff _ _
example : probes check_f55a0c3ff2b0_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f38646956767
原文节选
第二十九条（节选）　市场监督管理（知识产权）部门应当会同有关部门推动建立全市统一的技术调查官人员库，并实施动态调整。
并列义务
-/
def check_719bc0378481_29 : Clause := .both "市场监督管理（知识产权）部门" "会同有关部门推动建立全市统一的技术调查官人员库" "实施动态调整"
theorem rule_719bc0378481_29 (f : Key → Fact) :
    evaluate check_719bc0378481_29 f = .opposed ↔ Opposed check_719bc0378481_29 f :=
  opposed_iff _ _
example : probes check_719bc0378481_29 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南京市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c7b4eaf5424
原文节选
第十六条（节选）　相关行业主管部门应当对社会中介服务、寄递运输、家政服务、慈善捐助、新闻媒体、科研教育等行业从业人员建立社会信用档案，并及时归集到市公共信用信息归集和服务平台。
并列义务
-/
def check_515e0fb155dc_16 : Clause := .both "相关行业主管部门" "对社会中介服务、寄递运输、家政服务、慈善捐助、新闻媒体、科研教育等行业从业人员建立社会信用档案" "及时归集到市公共信用信息归集和服务平台"
theorem rule_515e0fb155dc_16 (f : Key → Fact) :
    evaluate check_515e0fb155dc_16 f = .opposed ↔ Opposed check_515e0fb155dc_16 f :=
  opposed_iff _ _
example : probes check_515e0fb155dc_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南京市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c7b4eaf5424
原文节选
第二十七条（节选）　公共信用信息属于依法主动公开的，市社会信用行政主管部门、市公共信用信息管理机构应当通过信用门户网站等信息化平台或者服务窗口及时予以公开。
条件义务
-/
def check_515e0fb155dc_27 : Clause := .duty "公共信用信息属于依法主动公开的" "市社会信用行政主管部门、市公共信用信息管理机构" "通过信用门户网站等信息化平台或者服务窗口及时予以公开"
theorem rule_515e0fb155dc_27 (f : Key → Fact) :
    evaluate check_515e0fb155dc_27 f = .opposed ↔ Opposed check_515e0fb155dc_27 f :=
  opposed_iff _ _
example : probes check_515e0fb155dc_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c7b4eaf5424
原文节选
第三十条（节选）　市场信用信息提供单位应当对信息的合法性、真实性、准确性、完整性负责，并明确告知共享和应用方式。
并列义务
-/
def check_515e0fb155dc_30 : Clause := .both "市场信用信息提供单位" "对信息的合法性、真实性、准确性、完整性负责" "明确告知共享和应用方式"
theorem rule_515e0fb155dc_30 (f : Key → Fact) :
    evaluate check_515e0fb155dc_30 f = .opposed ↔ Opposed check_515e0fb155dc_30 f :=
  opposed_iff _ _
example : probes check_515e0fb155dc_30 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南京市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c7b4eaf5424
原文节选
第三十四条（节选）　不实施联合奖惩的，应当书面说明理由。
条件义务
-/
def check_515e0fb155dc_34 : Clause := .duty "不实施联合奖惩的" "" "书面说明理由"
theorem rule_515e0fb155dc_34 (f : Key → Fact) :
    evaluate check_515e0fb155dc_34 f = .opposed ↔ Opposed check_515e0fb155dc_34 f :=
  opposed_iff _ _
example : probes check_515e0fb155dc_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f7c8d6e02db
原文节选
第二十一条（节选）　调解不成的，人民法院应当依法受理。
条件义务
-/
def check_5567adcc145b_21 : Clause := .duty "调解不成的" "人民法院" "依法受理"
theorem rule_5567adcc145b_21 (f : Key → Fact) :
    evaluate check_5567adcc145b_21 f = .opposed ↔ Opposed check_5567adcc145b_21 f :=
  opposed_iff _ _
example : probes check_5567adcc145b_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f7c8d6e02db
原文节选
第六十条（节选）　未经过社会工作岗前培训的，不得担任专职网格员。
条件禁止
-/
def check_5567adcc145b_60 : Clause := .ban "未经过社会工作岗前培训的" "" "担任专职网格员"
theorem rule_5567adcc145b_60 (f : Key → Fact) :
    evaluate check_5567adcc145b_60 f = .opposed ↔ Opposed check_5567adcc145b_60 f :=
  opposed_iff _ _
example : probes check_5567adcc145b_60 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南京市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2ce81120c
原文节选
第二十六条（节选）　市、区、县人民政府应当将科技馆、青少年科技活动中心等科普设施建设纳入城乡规划和基本建设计划，并合理安排科普设施建设用地。
并列义务
-/
def check_f49981c16bb1_26 : Clause := .both "市、区、县人民政府" "将科技馆、青少年科技活动中心等科普设施建设纳入城乡规划和基本建设计划" "合理安排科普设施建设用地"
theorem rule_f49981c16bb1_26 (f : Key → Fact) :
    evaluate check_f49981c16bb1_26 f = .opposed ↔ Opposed check_f49981c16bb1_26 f :=
  opposed_iff _ _
example : probes check_f49981c16bb1_26 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南京市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2ce81120c
原文节选
第三十二条（节选）　市、区、县人民政府应当将科普经费列入本级财政预算，并随着地方财政收入增长逐步增加科普经费投入。
并列义务
-/
def check_f49981c16bb1_32 : Clause := .both "市、区、县人民政府" "将科普经费列入本级财政预算" "随着地方财政收入增长逐步增加科普经费投入"
theorem rule_f49981c16bb1_32 (f : Key → Fact) :
    evaluate check_f49981c16bb1_32 f = .opposed ↔ Opposed check_f49981c16bb1_32 f :=
  opposed_iff _ _
example : probes check_f49981c16bb1_32 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南京市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2ce81120c
原文节选
第三十七条（节选）　对在科普工作中做出显著成绩的，市、区、县人民政府和有关单位应当给予表彰、奖励。
条件义务
-/
def check_f49981c16bb1_37 : Clause := .duty "对在科普工作中做出显著成绩的" "市、区、县人民政府和有关单位" "给予表彰、奖励"
theorem rule_f49981c16bb1_37 (f : Key → Fact) :
    evaluate check_f49981c16bb1_37 f = .opposed ↔ Opposed check_f49981c16bb1_37 f :=
  opposed_iff _ _
example : probes check_f49981c16bb1_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市管线管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167cea4cdc33a83
原文节选
第十八条（节选）　两类以上管线同步建设的，应当编制管线综合设计方案。
条件义务
-/
def check_6713cf1183f8_18 : Clause := .duty "两类以上管线同步建设的" "" "编制管线综合设计方案"
theorem rule_6713cf1183f8_18 (f : Key → Fact) :
    evaluate check_6713cf1183f8_18 f = .opposed ↔ Opposed check_6713cf1183f8_18 f :=
  opposed_iff _ _
example : probes check_6713cf1183f8_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市管线管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167cea4cdc33a83
原文节选
第二十二条（节选）　未经规划核实或者经核实不符合规划的，建设单位不得组织竣工验收。
条件禁止
-/
def check_6713cf1183f8_22 : Clause := .ban "未经规划核实或者经核实不符合规划的" "建设单位" "组织竣工验收"
theorem rule_6713cf1183f8_22 (f : Key → Fact) :
    evaluate check_6713cf1183f8_22 f = .opposed ↔ Opposed check_6713cf1183f8_22 f :=
  opposed_iff _ _
example : probes check_6713cf1183f8_22 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南京市管线管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167cea4cdc33a83
原文节选
第四十七条（节选）　工业开发区、化工产业园区、化工企业应当制定本区域、本企业的管线安全管理制度和应急预案，并定期组织演练。
并列义务
-/
def check_6713cf1183f8_47 : Clause := .both "工业开发区、化工产业园区、化工企业" "制定本区域、本企业的管线安全管理制度和应急预案" "定期组织演练"
theorem rule_6713cf1183f8_47 (f : Key → Fact) :
    evaluate check_6713cf1183f8_47 f = .opposed ↔ Opposed check_6713cf1183f8_47 f :=
  opposed_iff _ _
example : probes check_6713cf1183f8_47 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南京市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a37b5f57c0590
原文节选
第二十一条（节选）　因特殊情况无法原址保护确需迁移、拆除的，应当依法履行报批程序。
条件义务
-/
def check_95c5d8b0a110_21 : Clause := .duty "因特殊情况无法原址保护确需迁移、拆除的" "" "依法履行报批程序"
theorem rule_95c5d8b0a110_21 (f : Key → Fact) :
    evaluate check_95c5d8b0a110_21 f = .opposed ↔ Opposed check_95c5d8b0a110_21 f :=
  opposed_iff _ _
example : probes check_95c5d8b0a110_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市老山景区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b0660333f153b
原文节选
第三十一条（节选）　机动货车、工程车等重型车辆因建设需要进入景区的，应当达到密闭化运输要求。
条件义务
-/
def check_f727755933b9_31 : Clause := .duty "机动货车、工程车等重型车辆因建设需要进入景区的" "" "达到密闭化运输要求"
theorem rule_f727755933b9_31 (f : Key → Fact) :
    evaluate check_f727755933b9_31 f = .opposed ↔ Opposed check_f727755933b9_31 f :=
  opposed_iff _ _
example : probes check_f727755933b9_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市航道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c78cd00866
原文节选
第七条（节选）　有关单位编制专项规划涉及航道的，应当与航道规划相衔接。
条件义务
-/
def check_24d951f38b16_7 : Clause := .duty "有关单位编制专项规划涉及航道的" "" "与航道规划相衔接"
theorem rule_24d951f38b16_7 (f : Key → Fact) :
    evaluate check_24d951f38b16_7 f = .opposed ↔ Opposed check_24d951f38b16_7 f :=
  opposed_iff _ _
example : probes check_24d951f38b16_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市航道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c78cd00866
原文节选
第十五条（节选）　因上述活动给他人合法权益造成损失的，应当依法补偿。
条件义务
-/
def check_24d951f38b16_15 : Clause := .duty "因上述活动给他人合法权益造成损失的" "" "依法补偿"
theorem rule_24d951f38b16_15 (f : Key → Fact) :
    evaluate check_24d951f38b16_15 f = .opposed ↔ Opposed check_24d951f38b16_15 f :=
  opposed_iff _ _
example : probes check_24d951f38b16_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市航道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c78cd00866
原文节选
第二十六条（节选）　未达到通航技术标准的，不得通过竣工验收。
条件禁止
-/
def check_24d951f38b16_26 : Clause := .ban "未达到通航技术标准的" "" "通过竣工验收"
theorem rule_24d951f38b16_26 (f : Key → Fact) :
    evaluate check_24d951f38b16_26 f = .opposed ↔ Opposed check_24d951f38b16_26 f :=
  opposed_iff _ _
example : probes check_24d951f38b16_26 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南京市航道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c78cd00866
原文节选
第三十六条（节选）　涉及航道的，有关部门应当在审批前征求航道管理机构的意见。
条件义务
-/
def check_24d951f38b16_36 : Clause := .duty "涉及航道的" "有关部门" "在审批前征求航道管理机构的意见"
theorem rule_24d951f38b16_36 (f : Key → Fact) :
    evaluate check_24d951f38b16_36 f = .opposed ↔ Opposed check_24d951f38b16_36 f :=
  opposed_iff _ _
example : probes check_24d951f38b16_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ac0a22b60abc
原文节选
第八条（节选）　市、区人民政府和江北新区管理机构应当每五年组织编制道路交通安全管理规划，并制定年度实施计划。
并列义务
-/
def check_e3b6f3942ad4_8 : Clause := .both "市、区人民政府和江北新区管理机构" "每五年组织编制道路交通安全管理规划" "制定年度实施计划"
theorem rule_e3b6f3942ad4_8 (f : Key → Fact) :
    evaluate check_e3b6f3942ad4_8 f = .opposed ↔ Opposed check_e3b6f3942ad4_8 f :=
  opposed_iff _ _
example : probes check_e3b6f3942ad4_8 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南京市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ac0a22b60abc
原文节选
第十一条（节选）　确需调整的，应当经市交通运输行政主管部门同意。
条件义务
-/
def check_e3b6f3942ad4_11 : Clause := .duty "确需调整的" "" "经市交通运输行政主管部门同意"
theorem rule_e3b6f3942ad4_11 (f : Key → Fact) :
    evaluate check_e3b6f3942ad4_11 f = .opposed ↔ Opposed check_e3b6f3942ad4_11 f :=
  opposed_iff _ _
example : probes check_e3b6f3942ad4_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ac0a22b60abc
原文节选
第三十五条（节选）　确需停止或者改变的，应当经规划和自然资源行政主管部门按照原程序重新批准。
条件义务
-/
def check_e3b6f3942ad4_35 : Clause := .duty "确需停止或者改变的" "" "经规划和自然资源行政主管部门按照原程序重新批准"
theorem rule_e3b6f3942ad4_35 (f : Key → Fact) :
    evaluate check_e3b6f3942ad4_35 f = .opposed ↔ Opposed check_e3b6f3942ad4_35 f :=
  opposed_iff _ _
example : probes check_e3b6f3942ad4_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ac0a22b60abc
原文节选
第四十七条（节选）　当事人对道路交通事故事实及成因有争议的，应当在报警后按照公安机关交通管理部门的指令处理。
条件义务
-/
def check_e3b6f3942ad4_47 : Clause := .duty "当事人对道路交通事故事实及成因有争议的" "" "在报警后按照公安机关交通管理部门的指令处理"
theorem rule_e3b6f3942ad4_47 (f : Key → Fact) :
    evaluate check_e3b6f3942ad4_47 f = .opposed ↔ Opposed check_e3b6f3942ad4_47 f :=
  opposed_iff _ _
example : probes check_e3b6f3942ad4_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ac0a22b60abc
原文节选
第六十七条（节选）　机动车未悬挂机动车号牌在道路上行驶的，应当扣留该机动车。
条件义务
-/
def check_e3b6f3942ad4_67 : Clause := .duty "机动车未悬挂机动车号牌在道路上行驶的" "" "扣留该机动车"
theorem rule_e3b6f3942ad4_67 (f : Key → Fact) :
    evaluate check_e3b6f3942ad4_67 f = .opposed ↔ Opposed check_e3b6f3942ad4_67 f :=
  opposed_iff _ _
example : probes check_e3b6f3942ad4_67 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市遗体和器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4b0560587
原文节选
第十一条（节选）　限制民事行为能力人自愿在身故后捐献遗体的，应当征得其监护人的书面同意。
条件义务
-/
def check_54df3155a453_11 : Clause := .duty "限制民事行为能力人自愿在身故后捐献遗体的" "" "征得其监护人的书面同意"
theorem rule_54df3155a453_11 (f : Key → Fact) :
    evaluate check_54df3155a453_11 f = .opposed ↔ Opposed check_54df3155a453_11 f :=
  opposed_iff _ _
example : probes check_54df3155a453_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b761ea7281b95
原文节选
第九条（节选）　未对邮政设施作出妥善安排的，不得征收。
条件禁止
-/
def check_263f170233a2_9 : Clause := .ban "未对邮政设施作出妥善安排的" "" "征收"
theorem rule_263f170233a2_9 (f : Key → Fact) :
    evaluate check_263f170233a2_9 f = .opposed ↔ Opposed check_263f170233a2_9 f :=
  opposed_iff _ _
example : probes check_263f170233a2_9 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南京市邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b761ea7281b95
原文节选
第十六条（节选）　邮政企业应当加强对代办网点服务质量的管理，并对委托范围内的邮政普遍服务质量负责。
并列义务
-/
def check_263f170233a2_16 : Clause := .both "邮政企业" "加强对代办网点服务质量的管理" "对委托范围内的邮政普遍服务质量负责"
theorem rule_263f170233a2_16 (f : Key → Fact) :
    evaluate check_263f170233a2_16 f = .opposed ↔ Opposed check_263f170233a2_16 f :=
  opposed_iff _ _
example : probes check_263f170233a2_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南京市邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b761ea7281b95
原文节选
第三十四条（节选）　邮政企业、快递企业对寄件人委托他人代寄或者通过互联网下单使用邮件、快件寄递服务的，应当按照国家有关规定查验、核对身份信息。
条件义务
-/
def check_263f170233a2_34 : Clause := .duty "邮政企业、快递企业对寄件人委托他人代寄或者通过互联网下单使用邮件、快件寄递服务的" "" "按照国家有关规定查验、核对身份信息"
theorem rule_263f170233a2_34 (f : Key → Fact) :
    evaluate check_263f170233a2_34 f = .opposed ↔ Opposed check_263f170233a2_34 f :=
  opposed_iff _ _
example : probes check_263f170233a2_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b761ea7281b95
原文节选
第三十五条（节选）　邮政企业、快递企业应当依法建立邮件、快件的收寄验视制度，并配置相关设备进行安全检查。
并列义务
-/
def check_263f170233a2_35 : Clause := .both "邮政企业、快递企业" "依法建立邮件、快件的收寄验视制度" "配置相关设备进行安全检查"
theorem rule_263f170233a2_35 (f : Key → Fact) :
    evaluate check_263f170233a2_35 f = .opposed ↔ Opposed check_263f170233a2_35 f :=
  opposed_iff _ _
example : probes check_263f170233a2_35 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南京市长江岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018431fb83b31226
原文节选
第三十一条（节选）　农业农村行政主管部门应当依法制定长江水生生物增殖放流方案，并采取措施加强增殖资源保护、跟踪监测和效果评估。
并列义务
-/
def check_44474dc3f795_31 : Clause := .both "农业农村行政主管部门" "依法制定长江水生生物增殖放流方案" "采取措施加强增殖资源保护、跟踪监测和效果评估"
theorem rule_44474dc3f795_31 (f : Key → Fact) :
    evaluate check_44474dc3f795_31 f = .opposed ↔ Opposed check_44474dc3f795_31 f :=
  opposed_iff _ _
example : probes check_44474dc3f795_31 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南京市长江桥梁隧道条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ecf5d8208ec
原文节选
第十六条（节选）　长江桥梁隧道建设工程未经交工验收或者交工验收不合格的，不得交付使用。
条件禁止
-/
def check_0bd80b8b2bd0_16 : Clause := .ban "长江桥梁隧道建设工程未经交工验收或者交工验收不合格的" "" "交付使用"
theorem rule_0bd80b8b2bd0_16 (f : Key → Fact) :
    evaluate check_0bd80b8b2bd0_16 f = .opposed ↔ Opposed check_0bd80b8b2bd0_16 f :=
  opposed_iff _ _
example : probes check_0bd80b8b2bd0_16 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南京市长江桥梁隧道条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ecf5d8208ec
原文节选
第二十七条（节选）　采取限制通行措施的，交通运输行政主管部门应当会同公安机关交通管理部门提前向社会公告。
条件义务
-/
def check_0bd80b8b2bd0_27 : Clause := .duty "采取限制通行措施的" "交通运输行政主管部门" "会同公安机关交通管理部门提前向社会公告"
theorem rule_0bd80b8b2bd0_27 (f : Key → Fact) :
    evaluate check_0bd80b8b2bd0_27 f = .opposed ↔ Opposed check_0bd80b8b2bd0_27 f :=
  opposed_iff _ _
example : probes check_0bd80b8b2bd0_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市长江桥梁隧道条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ecf5d8208ec
原文节选
第三十条（节选）　可能影响交通安全的，应当征得公安机关交通管理部门同意。
条件义务
-/
def check_0bd80b8b2bd0_30 : Clause := .duty "可能影响交通安全的" "" "征得公安机关交通管理部门同意"
theorem rule_0bd80b8b2bd0_30 (f : Key → Fact) :
    evaluate check_0bd80b8b2bd0_30 f = .opposed ↔ Opposed check_0bd80b8b2bd0_30 f :=
  opposed_iff _ _
example : probes check_0bd80b8b2bd0_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市长江桥梁隧道条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ecf5d8208ec
原文节选
第三十七条（节选）　新建长江桥梁隧道确需穿越锚地的，应当由市交通运输行政主管部门组织开展可行性评审。
条件义务
-/
def check_0bd80b8b2bd0_37 : Clause := .duty "新建长江桥梁隧道确需穿越锚地的" "" "由市交通运输行政主管部门组织开展可行性评审"
theorem rule_0bd80b8b2bd0_37 (f : Key → Fact) :
    evaluate check_0bd80b8b2bd0_37 f = .opposed ↔ Opposed check_0bd80b8b2bd0_37 f :=
  opposed_iff _ _
example : probes check_0bd80b8b2bd0_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市长江桥梁隧道条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ecf5d8208ec
原文节选
第三十九条（节选）　因长江桥梁隧道改扩建需要拆除或者迁移的，上述管线设施的产权单位应当按照市交通运输行政主管部门确定的时间及时拆除或者迁移。
条件义务
-/
def check_0bd80b8b2bd0_39 : Clause := .duty "因长江桥梁隧道改扩建需要拆除或者迁移的" "上述管线设施的产权单位" "按照市交通运输行政主管部门确定的时间及时拆除或者迁移"
theorem rule_0bd80b8b2bd0_39 (f : Key → Fact) :
    evaluate check_0bd80b8b2bd0_39 f = .opposed ↔ Opposed check_0bd80b8b2bd0_39 f :=
  opposed_iff _ _
example : probes check_0bd80b8b2bd0_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市长江桥梁隧道条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ecf5d8208ec
原文节选
第四十一条（节选）　涉及道路交通安全的，区人民政府、江北新区管理机构应当事先征求公安机关交通管理部门的意见。
条件义务
-/
def check_0bd80b8b2bd0_41 : Clause := .duty "涉及道路交通安全的" "区人民政府、江北新区管理机构" "事先征求公安机关交通管理部门的意见"
theorem rule_0bd80b8b2bd0_41 (f : Key → Fact) :
    evaluate check_0bd80b8b2bd0_41 f = .opposed ↔ Opposed check_0bd80b8b2bd0_41 f :=
  opposed_iff _ _
example : probes check_0bd80b8b2bd0_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市防洪堤保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff294906465
原文节选
第二十三条（节选）　通行船舶因超速行驶造成堤防损坏的，应当赔偿损失。
条件义务
-/
def check_4a06e3ccb353_23 : Clause := .duty "通行船舶因超速行驶造成堤防损坏的" "" "赔偿损失"
theorem rule_4a06e3ccb353_23 (f : Key → Fact) :
    evaluate check_4a06e3ccb353_23 f = .opposed ↔ Opposed check_4a06e3ccb353_23 f :=
  opposed_iff _ _
example : probes check_4a06e3ccb353_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db37e21a19
原文节选
第十三条（节选）　未取得代表性项目保护单位资格、代表性传承人资格的，不得以保护单位、代表性传承人的名义开展传承、传播活动。
条件禁止
-/
def check_d17ffa001aa2_13 : Clause := .ban "未取得代表性项目保护单位资格、代表性传承人资格的" "" "以保护单位、代表性传承人的名义开展传承、传播活动"
theorem rule_d17ffa001aa2_13 (f : Key → Fact) :
    evaluate check_d17ffa001aa2_13 f = .opposed ↔ Opposed check_d17ffa001aa2_13 f :=
  opposed_iff _ _
example : probes check_d17ffa001aa2_13 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南京市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db37e21a19
原文节选
第二十八条（节选）　改变传统文化内涵、传统工艺流程和核心技艺的，不得以非物质文化遗产项目的名义进行宣传、推广和销售。
条件禁止
-/
def check_d17ffa001aa2_28 : Clause := .ban "改变传统文化内涵、传统工艺流程和核心技艺的" "" "以非物质文化遗产项目的名义进行宣传、推广和销售"
theorem rule_d17ffa001aa2_28 (f : Key → Fact) :
    evaluate check_d17ffa001aa2_28 f = .opposed ↔ Opposed check_d17ffa001aa2_28 f :=
  opposed_iff _ _
example : probes check_d17ffa001aa2_28 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南京市鼓励和保护台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df0b4a1de0
原文节选
第十六条（节选）　台湾同胞投资企业实际经营期不满10年的，应当补缴已免缴、减缴的企业所得税税款。
条件义务
-/
def check_d2c817345546_16 : Clause := .duty "台湾同胞投资企业实际经营期不满10年的" "" "补缴已免缴、减缴的企业所得税税款"
theorem rule_d2c817345546_16 (f : Key → Fact) :
    evaluate check_d2c817345546_16 f = .opposed ↔ Opposed check_d2c817345546_16 f :=
  opposed_iff _ _
example : probes check_d2c817345546_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
