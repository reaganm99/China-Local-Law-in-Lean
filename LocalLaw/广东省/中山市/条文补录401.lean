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

/- 《中山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce7247cee30d9
原文节选
第二十六条（节选）　市发展改革部门应当会同有关部门定期汇总、分析涉及营商环境投诉、举报的主要问题，并对问题及时制定解决方案。
并列义务
-/
def check_29b4573f3cc0_26 : Clause := .both "市发展改革部门" "会同有关部门定期汇总、分析涉及营商环境投诉、举报的主要问题" "对问题及时制定解决方案"
theorem rule_29b4573f3cc0_26 (f : Key → Fact) :
    evaluate check_29b4573f3cc0_26 f = .opposed ↔ Opposed check_29b4573f3cc0_26 f :=
  opposed_iff _ _
example : probes check_29b4573f3cc0_26 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《中山市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0a92b1f88
原文节选
第十五条（节选）　业主或者原管理单位将供水设施移交管理维护的，供水企业应当接收。
条件义务
-/
def check_16538e860a12_15 : Clause := .duty "业主或者原管理单位将供水设施移交管理维护的" "供水企业" "接收"
theorem rule_16538e860a12_15 (f : Key → Fact) :
    evaluate check_16538e860a12_15 f = .opposed ↔ Opposed check_16538e860a12_15 f :=
  opposed_iff _ _
example : probes check_16538e860a12_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《中山市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0a92b1f88
原文节选
第二十六条（节选）　不具备自行检测能力的，应当委托具有相应资质的水质检测机构检测。
条件义务
-/
def check_16538e860a12_26 : Clause := .duty "不具备自行检测能力的" "" "委托具有相应资质的水质检测机构检测"
theorem rule_16538e860a12_26 (f : Key → Fact) :
    evaluate check_16538e860a12_26 f = .opposed ↔ Opposed check_16538e860a12_26 f :=
  opposed_iff _ _
example : probes check_16538e860a12_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《中山市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0a92b1f88
原文节选
第三十四条（节选）　用户逾期不缴纳水费的，供水企业应当向用户发出催缴水费通知单。
条件义务
-/
def check_16538e860a12_34 : Clause := .duty "用户逾期不缴纳水费的" "供水企业" "向用户发出催缴水费通知单"
theorem rule_16538e860a12_34 (f : Key → Fact) :
    evaluate check_16538e860a12_34 f = .opposed ↔ Opposed check_16538e860a12_34 f :=
  opposed_iff _ _
example : probes check_16538e860a12_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《中山市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741ee8f55d6fdb
原文节选
第二十七条（节选）　未进行协商的，建设单位、停车场经营者不得制定、提高机动车停放服务收费标准。
条件禁止
-/
def check_f0c272dc9683_27 : Clause := .ban "未进行协商的" "建设单位、停车场经营者" "制定、提高机动车停放服务收费标准"
theorem rule_f0c272dc9683_27 (f : Key → Fact) :
    evaluate check_f0c272dc9683_27 f = .opposed ↔ Opposed check_f0c272dc9683_27 f :=
  opposed_iff _ _
example : probes check_f0c272dc9683_27 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《中山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce7672c53cc
原文节选
第八条（节选）　提出立法项目建议的，应当说明理由。
条件义务
-/
def check_b88b5d80b6ad_8 : Clause := .duty "提出立法项目建议的" "" "说明理由"
theorem rule_b88b5d80b6ad_8 (f : Key → Fact) :
    evaluate check_b88b5d80b6ad_8 f = .opposed ↔ Opposed check_b88b5d80b6ad_8 f :=
  opposed_iff _ _
example : probes check_b88b5d80b6ad_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《中山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce7672c53cc
原文节选
第三十三条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_b88b5d80b6ad_33 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_b88b5d80b6ad_33 (f : Key → Fact) :
    evaluate check_b88b5d80b6ad_33 f = .opposed ↔ Opposed check_b88b5d80b6ad_33 f :=
  opposed_iff _ _
example : probes check_b88b5d80b6ad_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《中山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce7672c53cc
原文节选
第四十二条（节选）　对市人民代表大会有关的专门委员会的审议意见或者常委会有关的工作机构的初步审查意见没有采纳的，应当向其反馈。
条件义务
-/
def check_b88b5d80b6ad_42 : Clause := .duty "对市人民代表大会有关的专门委员会的审议意见或者常委会有关的工作机构的初步审查意见没有采纳的" "" "向其反馈"
theorem rule_b88b5d80b6ad_42 (f : Key → Fact) :
    evaluate check_b88b5d80b6ad_42 f = .opposed ↔ Opposed check_b88b5d80b6ad_42 f :=
  opposed_iff _ _
example : probes check_b88b5d80b6ad_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《中山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce7672c53cc
原文节选
第五十八条（节选）　附修改意见批准的，应当依照修改意见进行修改后予以公布。
条件义务
-/
def check_b88b5d80b6ad_58 : Clause := .duty "附修改意见批准的" "" "依照修改意见进行修改后予以公布"
theorem rule_b88b5d80b6ad_58 (f : Key → Fact) :
    evaluate check_b88b5d80b6ad_58 f = .opposed ↔ Opposed check_b88b5d80b6ad_58 f :=
  opposed_iff _ _
example : probes check_b88b5d80b6ad_58 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《中山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce7672c53cc
原文节选
第六十七条（节选）　有关机关未能在期限内作出配套的具体规定的，应当向常务委员会说明情况。
条件义务
-/
def check_b88b5d80b6ad_67 : Clause := .duty "有关机关未能在期限内作出配套的具体规定的" "" "向常务委员会说明情况"
theorem rule_b88b5d80b6ad_67 (f : Key → Fact) :
    evaluate check_b88b5d80b6ad_67 f = .opposed ↔ Opposed check_b88b5d80b6ad_67 f :=
  opposed_iff _ _
example : probes check_b88b5d80b6ad_67 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《中山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105ca1605c88
原文节选
第十六条（节选）　在临街安装空调器的，应当符合相关市容标准。
条件义务
-/
def check_1efbe0267573_16 : Clause := .duty "在临街安装空调器的" "" "符合相关市容标准"
theorem rule_1efbe0267573_16 (f : Key → Fact) :
    evaluate check_1efbe0267573_16 f = .opposed ↔ Opposed check_1efbe0267573_16 f :=
  opposed_iff _ _
example : probes check_1efbe0267573_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《中山市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b83bbe26d4f
原文节选
第十七条（节选）　公路、轨道交通、地下空间等建设项目需配套建设排水设施的，应当与主体工程同时设计、同时施工、同时投入使用。
条件义务
-/
def check_90f6773ccffc_17 : Clause := .duty "公路、轨道交通、地下空间等建设项目需配套建设排水设施的" "" "与主体工程同时设计、同时施工、同时投入使用"
theorem rule_90f6773ccffc_17 (f : Key → Fact) :
    evaluate check_90f6773ccffc_17 f = .opposed ↔ Opposed check_90f6773ccffc_17 f :=
  opposed_iff _ _
example : probes check_90f6773ccffc_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《中山市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b83bbe26d4f
原文节选
第十八条（节选）　建设项目需要连接公共排水设施的，建设单位应当向排水管理机构办理接入公共排水设施手续。
条件义务
-/
def check_90f6773ccffc_18 : Clause := .duty "建设项目需要连接公共排水设施的" "建设单位" "向排水管理机构办理接入公共排水设施手续"
theorem rule_90f6773ccffc_18 (f : Key → Fact) :
    evaluate check_90f6773ccffc_18 f = .opposed ↔ Opposed check_90f6773ccffc_18 f :=
  opposed_iff _ _
example : probes check_90f6773ccffc_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《中山市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b83bbe26d4f
原文节选
第二十三条（节选）　竣工资料和设施符合公共排水设施相关国家标准的，相关接收单位应当接收。
条件义务
-/
def check_90f6773ccffc_23 : Clause := .duty "竣工资料和设施符合公共排水设施相关国家标准的" "相关接收单位" "接收"
theorem rule_90f6773ccffc_23 (f : Key → Fact) :
    evaluate check_90f6773ccffc_23 f = .opposed ↔ Opposed check_90f6773ccffc_23 f :=
  opposed_iff _ _
example : probes check_90f6773ccffc_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《中山市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b83bbe26d4f
原文节选
第二十七条（节选）　从事工业、建筑、餐饮、医疗等活动的排水户向公共排水设施排放污水的，应当向市排水主管部门申请领取排水许可证。
条件义务
-/
def check_90f6773ccffc_27 : Clause := .duty "从事工业、建筑、餐饮、医疗等活动的排水户向公共排水设施排放污水的" "" "向市排水主管部门申请领取排水许可证"
theorem rule_90f6773ccffc_27 (f : Key → Fact) :
    evaluate check_90f6773ccffc_27 f = .opposed ↔ Opposed check_90f6773ccffc_27 f :=
  opposed_iff _ _
example : probes check_90f6773ccffc_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《中山市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b83bbe26d4f
原文节选
第三十四条（节选）　因施工作业需要临时封堵公共排水设施的，建设单位应当将施工作业和相关应急方案报公共排水设施运营维护单位同意后方可实施。
条件义务
-/
def check_90f6773ccffc_34 : Clause := .duty "因施工作业需要临时封堵公共排水设施的" "建设单位" "将施工作业和相关应急方案报公共排水设施运营维护单位同意后方可实施"
theorem rule_90f6773ccffc_34 (f : Key → Fact) :
    evaluate check_90f6773ccffc_34 f = .opposed ↔ Opposed check_90f6773ccffc_34 f :=
  opposed_iff _ _
example : probes check_90f6773ccffc_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《中山市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b892c716968
原文节选
第十二条（节选）　建设项目的环境影响评价文件未依法经审批部门审查或者审查后未予批准的，建设单位不得开工建设。
条件禁止
-/
def check_a0789d8a85d8_12 : Clause := .ban "建设项目的环境影响评价文件未依法经审批部门审查或者审查后未予批准的" "建设单位" "开工建设"
theorem rule_a0789d8a85d8_12 (f : Key → Fact) :
    evaluate check_a0789d8a85d8_12 f = .opposed ↔ Opposed check_a0789d8a85d8_12 f :=
  opposed_iff _ _
example : probes check_a0789d8a85d8_12 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《中山市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b892c716968
原文节选
第十五条（节选）　从事工业、建筑、餐饮、医疗等活动的企业事业单位和其他经营者向城镇排水设施排放污水的，应当向市排水主管部门申请污水排入排水管网许可证。
条件义务
-/
def check_a0789d8a85d8_15 : Clause := .duty "从事工业、建筑、餐饮、医疗等活动的企业事业单位和其他经营者向城镇排水设施排放污水的" "" "向市排水主管部门申请污水排入排水管网许可证"
theorem rule_a0789d8a85d8_15 (f : Key → Fact) :
    evaluate check_a0789d8a85d8_15 f = .opposed ↔ Opposed check_a0789d8a85d8_15 f :=
  opposed_iff _ _
example : probes check_a0789d8a85d8_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《中山市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a78a06d63
原文节选
第十四条（节选）　铁路、公路、水利、电信、航运、城市道路、桥梁、涵道、管线等设施新建、改建的，不得危及电力设施安全。
条件禁止
-/
def check_67ee9cf28507_14 : Clause := .ban "铁路、公路、水利、电信、航运、城市道路、桥梁、涵道、管线等设施新建、改建的" "" "危及电力设施安全"
theorem rule_67ee9cf28507_14 (f : Key → Fact) :
    evaluate check_67ee9cf28507_14 f = .opposed ↔ Opposed check_67ee9cf28507_14 f :=
  opposed_iff _ _
example : probes check_67ee9cf28507_14 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
