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

/- 《菏泽市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192bc77d2465502
原文节选
第十六条（节选）　诉求事项办理涉及其他单位的，承办单位应当牵头协调办理。
条件义务
-/
def check_53de64e33115_16 : Clause := .duty "诉求事项办理涉及其他单位的" "承办单位" "牵头协调办理"
theorem rule_53de64e33115_16 (f : Key → Fact) :
    evaluate check_53de64e33115_16 f = .opposed ↔ Opposed check_53de64e33115_16 f :=
  opposed_iff _ _
example : probes check_53de64e33115_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《菏泽市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f052fd1fd2a9f
原文节选
第三十六条（节选）　部门之间职责不清或者有争议的，行政审批部门应当及时提请机构编制机关予以协调明确。
条件义务
-/
def check_0a599f01b7f1_36 : Clause := .duty "部门之间职责不清或者有争议的" "行政审批部门" "及时提请机构编制机关予以协调明确"
theorem rule_0a599f01b7f1_36 (f : Key → Fact) :
    evaluate check_0a599f01b7f1_36 f = .opposed ↔ Opposed check_0a599f01b7f1_36 f :=
  opposed_iff _ _
example : probes check_0a599f01b7f1_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《菏泽市供热条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d336c7068
原文节选
第七条（节选）　利用地热能供热的，应当经水行政主管部门和国土资源部门按照有关规定批准。
条件义务
-/
def check_bc7809cddabc_7 : Clause := .duty "利用地热能供热的" "" "经水行政主管部门和国土资源部门按照有关规定批准"
theorem rule_bc7809cddabc_7 (f : Key → Fact) :
    evaluate check_bc7809cddabc_7 f = .opposed ↔ Opposed check_bc7809cddabc_7 f :=
  opposed_iff _ _
example : probes check_bc7809cddabc_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《菏泽市供热条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d336c7068
原文节选
第十条（节选）　房地产开发企业应当配合供热经营设施的施工，并承担相关管沟、设备用房等土建工程的配套建设。
并列义务
-/
def check_bc7809cddabc_10 : Clause := .both "房地产开发企业" "配合供热经营设施的施工" "承担相关管沟、设备用房等土建工程的配套建设"
theorem rule_bc7809cddabc_10 (f : Key → Fact) :
    evaluate check_bc7809cddabc_10 f = .opposed ↔ Opposed check_bc7809cddabc_10 f :=
  opposed_iff _ _
example : probes check_bc7809cddabc_10 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《菏泽市供热条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d336c7068
原文节选
第十二条（节选）　按照规划建设的城市集中供热管线需要穿越单位、厂区、宅院等区域的，有关单位和个人应当配合。
条件义务
-/
def check_bc7809cddabc_12 : Clause := .duty "按照规划建设的城市集中供热管线需要穿越单位、厂区、宅院等区域的" "有关单位和个人" "配合"
theorem rule_bc7809cddabc_12 (f : Key → Fact) :
    evaluate check_bc7809cddabc_12 f = .opposed ↔ Opposed check_bc7809cddabc_12 f :=
  opposed_iff _ _
example : probes check_bc7809cddabc_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《菏泽市供热条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d336c7068
原文节选
第十六条（节选）　供热主管部门应当会同工商行政管理(市场监督管理)部门向社会广泛征求意见后制定供用热合同示范文本，并向社会公布。
并列义务
-/
def check_bc7809cddabc_16 : Clause := .both "供热主管部门" "会同工商行政管理(市场监督管理)部门向社会广泛征求意见后制定供用热合同示范文本" "向社会公布"
theorem rule_bc7809cddabc_16 (f : Key → Fact) :
    evaluate check_bc7809cddabc_16 f = .opposed ↔ Opposed check_bc7809cddabc_16 f :=
  opposed_iff _ _
example : probes check_bc7809cddabc_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《菏泽市供热条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d336c7068
原文节选
第四十五条（节选）　对采暖期内连续超过二十四小时或者累计超过七日以上未供热的，供热企业应当按照连续或者累计未供天数按日全额向热用户退还热费。
条件义务
-/
def check_bc7809cddabc_45 : Clause := .duty "对采暖期内连续超过二十四小时或者累计超过七日以上未供热的" "供热企业" "按照连续或者累计未供天数按日全额向热用户退还热费"
theorem rule_bc7809cddabc_45 (f : Key → Fact) :
    evaluate check_bc7809cddabc_45 f = .opposed ↔ Opposed check_bc7809cddabc_45 f :=
  opposed_iff _ _
example : probes check_bc7809cddabc_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《菏泽市供热条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d336c7068
原文节选
第四十六条（节选）　供热企业向热用户退还热费的，应当在每年采暖期结束后至5月31日前告知热用户并办理退费。
条件义务
-/
def check_bc7809cddabc_46 : Clause := .duty "供热企业向热用户退还热费的" "" "在每年采暖期结束后至5月31日前告知热用户并办理退费"
theorem rule_bc7809cddabc_46 (f : Key → Fact) :
    evaluate check_bc7809cddabc_46 f = .opposed ↔ Opposed check_bc7809cddabc_46 f :=
  opposed_iff _ _
example : probes check_bc7809cddabc_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《菏泽市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc8207434bee
原文节选
第三十二条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_fa0e2ee84748_32 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_fa0e2ee84748_32 (f : Key → Fact) :
    evaluate check_fa0e2ee84748_32 f = .opposed ↔ Opposed check_fa0e2ee84748_32 f :=
  opposed_iff _ _
example : probes check_fa0e2ee84748_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《菏泽市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc8207434bee
原文节选
第三十六条（节选）　对有关的专门委员会的重要审议意见没有采纳的，应当向有关的专门委员会反馈。
条件义务
-/
def check_fa0e2ee84748_36 : Clause := .duty "对有关的专门委员会的重要审议意见没有采纳的" "" "向有关的专门委员会反馈"
theorem rule_fa0e2ee84748_36 (f : Key → Fact) :
    evaluate check_fa0e2ee84748_36 f = .opposed ↔ Opposed check_fa0e2ee84748_36 f :=
  opposed_iff _ _
example : probes check_fa0e2ee84748_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《菏泽市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc8207434bee
原文节选
第四十四条（节选）　举行听证会的，听证机构应当公告听证会的时间、地点、听证内容以及陈述人报名方法等有关事项。
条件义务
-/
def check_fa0e2ee84748_44 : Clause := .duty "举行听证会的" "听证机构" "公告听证会的时间、地点、听证内容以及陈述人报名方法等有关事项"
theorem rule_fa0e2ee84748_44 (f : Key → Fact) :
    evaluate check_fa0e2ee84748_44 f = .opposed ↔ Opposed check_fa0e2ee84748_44 f :=
  opposed_iff _ _
example : probes check_fa0e2ee84748_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《菏泽市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc8207434bee
原文节选
第六十二条（节选）　地方性法规被修改的，应当公布新的法规文本。
条件义务
-/
def check_fa0e2ee84748_62 : Clause := .duty "地方性法规被修改的" "" "公布新的法规文本"
theorem rule_fa0e2ee84748_62 (f : Key → Fact) :
    evaluate check_fa0e2ee84748_62 f = .opposed ↔ Opposed check_fa0e2ee84748_62 f :=
  opposed_iff _ _
example : probes check_fa0e2ee84748_62 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《菏泽市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf7c03692f5c
原文节选
第十二条（节选）　新建、改建、扩建地下管线工程的，地下管线建设单位应当依法取得建设工程规划许可证。
条件义务
-/
def check_8097b877f607_12 : Clause := .duty "新建、改建、扩建地下管线工程的" "地下管线建设单位" "依法取得建设工程规划许可证"
theorem rule_8097b877f607_12 (f : Key → Fact) :
    evaluate check_8097b877f607_12 f = .opposed ↔ Opposed check_8097b877f607_12 f :=
  opposed_iff _ _
example : probes check_8097b877f607_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《菏泽市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf7c03692f5c
原文节选
第十八条（节选）　不能同步建设的，地下管线权属单位应当书面告知主体工程建设单位、自然资源和规划主管部门。
条件义务
-/
def check_8097b877f607_18 : Clause := .duty "不能同步建设的" "地下管线权属单位" "书面告知主体工程建设单位、自然资源和规划主管部门"
theorem rule_8097b877f607_18 (f : Key → Fact) :
    evaluate check_8097b877f607_18 f = .opposed ↔ Opposed check_8097b877f607_18 f :=
  opposed_iff _ _
example : probes check_8097b877f607_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《菏泽市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf7c03692f5c
原文节选
第二十一条（节选）　严重影响交通出行的，公安交通管理部门应当及时向社会发布交通管制、绕行公告。
条件义务
-/
def check_8097b877f607_21 : Clause := .duty "严重影响交通出行的" "公安交通管理部门" "及时向社会发布交通管制、绕行公告"
theorem rule_8097b877f607_21 (f : Key → Fact) :
    evaluate check_8097b877f607_21 f = .opposed ↔ Opposed check_8097b877f607_21 f :=
  opposed_iff _ _
example : probes check_8097b877f607_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《菏泽市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf7c03692f5c
原文节选
第二十三条（节选）　地下管线工程施工中发生路径、埋深、长度等规划指标变更事项的，地下管线建设单位应当按照有关规定申请办理变更手续。
条件义务
-/
def check_8097b877f607_23 : Clause := .duty "地下管线工程施工中发生路径、埋深、长度等规划指标变更事项的" "地下管线建设单位" "按照有关规定申请办理变更手续"
theorem rule_8097b877f607_23 (f : Key → Fact) :
    evaluate check_8097b877f607_23 f = .opposed ↔ Opposed check_8097b877f607_23 f :=
  opposed_iff _ _
example : probes check_8097b877f607_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《菏泽市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016860090429131e
原文节选
第七条（节选）　市、县区、镇（乡）人民政府应当将城乡规划的编制和管理经费纳入本级财政预算，并根据财政收入的增长情况和规划事业的发展需要逐步增加。
并列义务
-/
def check_9565b474d907_7 : Clause := .both "市、县区、镇（乡）人民政府" "将城乡规划的编制和管理经费纳入本级财政预算" "根据财政收入的增长情况和规划事业的发展需要逐步增加"
theorem rule_9565b474d907_7 (f : Key → Fact) :
    evaluate check_9565b474d907_7 f = .opposed ↔ Opposed check_9565b474d907_7 f :=
  opposed_iff _ _
example : probes check_9565b474d907_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《菏泽市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016860090429131e
原文节选
第三十二条（节选）　以划拨方式取得土地使用权的，不得调整规划用地性质。
条件禁止
-/
def check_9565b474d907_32 : Clause := .ban "以划拨方式取得土地使用权的" "" "调整规划用地性质"
theorem rule_9565b474d907_32 (f : Key → Fact) :
    evaluate check_9565b474d907_32 f = .opposed ↔ Opposed check_9565b474d907_32 f :=
  opposed_iff _ _
example : probes check_9565b474d907_32 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《菏泽市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016860090429131e
原文节选
第三十六条（节选）　有效期内未开工建设的，建设单位和个人应当向城乡规划主管部门申请重新核定建设工程设计方案。
条件义务
-/
def check_9565b474d907_36 : Clause := .duty "有效期内未开工建设的" "建设单位和个人" "向城乡规划主管部门申请重新核定建设工程设计方案"
theorem rule_9565b474d907_36 (f : Key → Fact) :
    evaluate check_9565b474d907_36 f = .opposed ↔ Opposed check_9565b474d907_36 f :=
  opposed_iff _ _
example : probes check_9565b474d907_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《菏泽市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016860090429131e
原文节选
第四十条（节选）　确需变更建设内容的，建设单位和个人应当向城乡规划主管部门提出申请。
条件义务
-/
def check_9565b474d907_40 : Clause := .duty "确需变更建设内容的" "建设单位和个人" "向城乡规划主管部门提出申请"
theorem rule_9565b474d907_40 (f : Key → Fact) :
    evaluate check_9565b474d907_40 f = .opposed ↔ Opposed check_9565b474d907_40 f :=
  opposed_iff _ _
example : probes check_9565b474d907_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《菏泽市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c54a5a21c591a
原文节选
第十条（节选）　确需改变、调整的，应当按照法定条件和程序重新审批。
条件义务
-/
def check_599dd72c644a_10 : Clause := .duty "确需改变、调整的" "" "按照法定条件和程序重新审批"
theorem rule_599dd72c644a_10 (f : Key → Fact) :
    evaluate check_599dd72c644a_10 f = .opposed ↔ Opposed check_599dd72c644a_10 f :=
  opposed_iff _ _
example : probes check_599dd72c644a_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《菏泽市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246b3d076b67
原文节选
第十五条（节选）　可能发生重污染天气的，应当及时向本级人民政府报告。
条件义务
-/
def check_27cc98f88101_15 : Clause := .duty "可能发生重污染天气的" "" "及时向本级人民政府报告"
theorem rule_27cc98f88101_15 (f : Key → Fact) :
    evaluate check_27cc98f88101_15 f = .opposed ↔ Opposed check_27cc98f88101_15 f :=
  opposed_iff _ _
example : probes check_27cc98f88101_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《菏泽市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246b3d076b67
原文节选
第三十二条（节选）　造成物料泄漏的，应当及时收集处理。
条件义务
-/
def check_27cc98f88101_32 : Clause := .duty "造成物料泄漏的" "" "及时收集处理"
theorem rule_27cc98f88101_32 (f : Key → Fact) :
    evaluate check_27cc98f88101_32 f = .opposed ↔ Opposed check_27cc98f88101_32 f :=
  opposed_iff _ _
example : probes check_27cc98f88101_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《菏泽市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246b3d076b67
原文节选
第三十八条（节选）　未经检验合格的，公安机关交通管理部门不得核发安全技术检验合格标志。
条件禁止
-/
def check_27cc98f88101_38 : Clause := .ban "未经检验合格的" "公安机关交通管理部门" "核发安全技术检验合格标志"
theorem rule_27cc98f88101_38 (f : Key → Fact) :
    evaluate check_27cc98f88101_38 f = .opposed ↔ Opposed check_27cc98f88101_38 f :=
  opposed_iff _ _
example : probes check_27cc98f88101_38 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《菏泽市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246bf2106b69
原文节选
第十一条（节选）　排放水污染物的，不得超过国家、省规定的污染物排放标准和重点水污染物排放总量控制指标。
条件禁止
-/
def check_0556c9396557_11 : Clause := .ban "排放水污染物的" "" "超过国家、省规定的污染物排放标准和重点水污染物排放总量控制指标"
theorem rule_0556c9396557_11 (f : Key → Fact) :
    evaluate check_0556c9396557_11 f = .opposed ↔ Opposed check_0556c9396557_11 f :=
  opposed_iff _ _
example : probes check_0556c9396557_11 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《菏泽市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246bf2106b69
原文节选
第十六条（节选）　建设单位在河流、湖泊、湿地新建、改建、扩建排污口的，应当按照规定报经有管辖权的生态环境主管部门同意。
条件义务
-/
def check_0556c9396557_16 : Clause := .duty "建设单位在河流、湖泊、湿地新建、改建、扩建排污口的" "" "按照规定报经有管辖权的生态环境主管部门同意"
theorem rule_0556c9396557_16 (f : Key → Fact) :
    evaluate check_0556c9396557_16 f = .opposed ↔ Opposed check_0556c9396557_16 f :=
  opposed_iff _ _
example : probes check_0556c9396557_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《菏泽市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246bf2106b69
原文节选
第二十三条（节选）　城镇排水主管部门应当将编制的城市、镇（乡）污水处理规划报本级人民政府批准后组织实施，并报上一级人民政府城镇排水主管部门备案。
并列义务
-/
def check_0556c9396557_23 : Clause := .both "城镇排水主管部门" "将编制的城市、镇（乡）污水处理规划报本级人民政府批准后组织实施" "报上一级人民政府城镇排水主管部门备案"
theorem rule_0556c9396557_23 (f : Key → Fact) :
    evaluate check_0556c9396557_23 f = .opposed ↔ Opposed check_0556c9396557_23 f :=
  opposed_iff _ _
example : probes check_0556c9396557_23 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《菏泽市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166c7bcc9600c00
原文节选
第九条（节选）　市、县区人民政府应当按照有关法律、法规规定建立本级非物质文化遗产代表性项目名录，并向上一级文化主管部门推荐非物质文化遗产代表性项目。
并列义务
-/
def check_051a3892848a_9 : Clause := .both "市、县区人民政府" "按照有关法律、法规规定建立本级非物质文化遗产代表性项目名录" "向上一级文化主管部门推荐非物质文化遗产代表性项目"
theorem rule_051a3892848a_9 (f : Key → Fact) :
    evaluate check_051a3892848a_9 f = .opposed ↔ Opposed check_051a3892848a_9 f :=
  opposed_iff _ _
example : probes check_051a3892848a_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《菏泽市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166c7bcc9600c00
原文节选
第十二条（节选）　未取得代表性项目保护单位资格、代表性传承人资格的，不得以保护单位、代表性传承人的名义开展传承、传播和利用活动。
条件禁止
-/
def check_051a3892848a_12 : Clause := .ban "未取得代表性项目保护单位资格、代表性传承人资格的" "" "以保护单位、代表性传承人的名义开展传承、传播和利用活动"
theorem rule_051a3892848a_12 (f : Key → Fact) :
    evaluate check_051a3892848a_12 f = .opposed ↔ Opposed check_051a3892848a_12 f :=
  opposed_iff _ _
example : probes check_051a3892848a_12 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《菏泽市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166c7bcc9600c00
原文节选
第十三条（节选）　对列入国家级、省级、市级、县级非物质文化遗产代表性项目名录的，应当分别按照相应项目级别保护的要求实行分级保护。
条件义务
-/
def check_051a3892848a_13 : Clause := .duty "对列入国家级、省级、市级、县级非物质文化遗产代表性项目名录的" "" "分别按照相应项目级别保护的要求实行分级保护"
theorem rule_051a3892848a_13 (f : Key → Fact) :
    evaluate check_051a3892848a_13 f = .opposed ↔ Opposed check_051a3892848a_13 f :=
  opposed_iff _ _
example : probes check_051a3892848a_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《菏泽市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166c7bcc9600c00
原文节选
第十七条（节选）　改变其核心技艺、文化内涵的，不得以非物质文化遗产项目的名义进行宣传、推广和销售。
条件禁止
-/
def check_051a3892848a_17 : Clause := .ban "改变其核心技艺、文化内涵的" "" "以非物质文化遗产项目的名义进行宣传、推广和销售"
theorem rule_051a3892848a_17 (f : Key → Fact) :
    evaluate check_051a3892848a_17 f = .opposed ↔ Opposed check_051a3892848a_17 f :=
  opposed_iff _ _
example : probes check_051a3892848a_17 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《菏泽市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301757887f5734a6f
原文节选
第二十条（节选）　发生突发事件造成无法正常收集运输、处置餐厨废弃物的，城市管理行政主管部门应当立即启动应急预案。
条件义务
-/
def check_e7f621587c86_20 : Clause := .duty "发生突发事件造成无法正常收集运输、处置餐厨废弃物的" "城市管理行政主管部门" "立即启动应急预案"
theorem rule_e7f621587c86_20 (f : Key → Fact) :
    evaluate check_e7f621587c86_20 f = .opposed ↔ Opposed check_e7f621587c86_20 f :=
  opposed_iff _ _
example : probes check_e7f621587c86_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《菏泽市黄河水资源节约集约利用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11904934fd5
原文节选
第十条（节选）　已建成的农业用水设施不符合节水灌溉标准的，应当进行更新改造。
条件义务
-/
def check_dcde4a77fc55_10 : Clause := .duty "已建成的农业用水设施不符合节水灌溉标准的" "" "进行更新改造"
theorem rule_dcde4a77fc55_10 (f : Key → Fact) :
    evaluate check_dcde4a77fc55_10 f = .opposed ↔ Opposed check_dcde4a77fc55_10 f :=
  opposed_iff _ _
example : probes check_dcde4a77fc55_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
