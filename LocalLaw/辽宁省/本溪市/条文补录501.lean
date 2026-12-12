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

/- 《本溪市中小企业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee16512dde
原文节选
第二十八条（节选）　市、自治县（区）人民政府以及有关部门的重大决策涉及企业利益时，应当召开听证会或者以其他形式听取有关中小企业以及行业协会、商会等社会组织的意见和建议。
阶段义务
-/
def check_3f46e00aabba_28 : Clause := .duty "市、自治县（区）人民政府以及有关部门的重大决策涉及企业利益时" "" "召开听证会或者以其他形式听取有关中小企业以及行业协会、商会等社会组织的意见和建议"
theorem rule_3f46e00aabba_28 (f : Key → Fact) :
    evaluate check_3f46e00aabba_28 f = .opposed ↔ Opposed check_3f46e00aabba_28 f :=
  opposed_iff _ _
example : probes check_3f46e00aabba_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《本溪市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c8e59b4f08db
原文节选
第十九条（节选）　市人大常委会关于重大事项的决定、决议通过后，应当及时向社会公布。
阶段义务
-/
def check_e38eebb4a9e8_19 : Clause := .duty "市人大常委会关于重大事项的决定、决议通过后" "" "及时向社会公布"
theorem rule_e38eebb4a9e8_19 (f : Key → Fact) :
    evaluate check_e38eebb4a9e8_19 f = .opposed ↔ Opposed check_e38eebb4a9e8_19 f :=
  opposed_iff _ _
example : probes check_e38eebb4a9e8_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《本溪市制定地方性法规程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801648d42de
原文节选
第二十五条（节选）　专门委员会之间对法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_d80fd827f5dc_25 : Clause := .duty "专门委员会之间对法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_d80fd827f5dc_25 (f : Key → Fact) :
    evaluate check_d80fd827f5dc_25 f = .opposed ↔ Opposed check_d80fd827f5dc_25 f :=
  opposed_iff _ _
example : probes check_d80fd827f5dc_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《本溪市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdb0883ebc
原文节选
第十二条（节选）　进行城市建设开发和旧区改造时，应当按照城市总体规划和城市供水发展规划同步建设城市供水设施。
阶段义务
-/
def check_2e50890532d3_12 : Clause := .duty "进行城市建设开发和旧区改造时" "" "按照城市总体规划和城市供水发展规划同步建设城市供水设施"
theorem rule_2e50890532d3_12 (f : Key → Fact) :
    evaluate check_2e50890532d3_12 f = .opposed ↔ Opposed check_2e50890532d3_12 f :=
  opposed_iff _ _
example : probes check_2e50890532d3_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《本溪市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdb0883ebc
原文节选
第十八条（节选）　城市供水设施竣工后，建设单位应当按照国家有关规定组织竣工验收。
阶段义务
-/
def check_2e50890532d3_18 : Clause := .duty "城市供水设施竣工后" "建设单位" "按照国家有关规定组织竣工验收"
theorem rule_2e50890532d3_18 (f : Key → Fact) :
    evaluate check_2e50890532d3_18 f = .opposed ↔ Opposed check_2e50890532d3_18 f :=
  opposed_iff _ _
example : probes check_2e50890532d3_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《本溪市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168833dbcd1197b
原文节选
第十条（节选）　未经市人民政府批准，供热单位不得擅自推迟、中断或者提前停止供热。
批准或同意等前提
-/
def check_d01c37a854c2_10 : Clause := .ban "未经市人民政府批准" "供热单位" "擅自推迟、中断或者提前停止供热"
theorem rule_d01c37a854c2_10 (f : Key → Fact) :
    evaluate check_d01c37a854c2_10 f = .opposed ↔ Opposed check_d01c37a854c2_10 f :=
  opposed_iff _ _
example : probes check_d01c37a854c2_10 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《本溪市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f1518f494491
原文节选
第二十九条（节选）　抢险救灾、突发事件等特殊情况需要调用公共交通车辆时，城市公共交通经营者应当服从市交通运输行政主管部门的统一调动和指挥。
阶段义务
-/
def check_85417078c8b3_29 : Clause := .duty "抢险救灾、突发事件等特殊情况需要调用公共交通车辆时" "城市公共交通经营者" "服从市交通运输行政主管部门的统一调动和指挥"
theorem rule_85417078c8b3_29 (f : Key → Fact) :
    evaluate check_85417078c8b3_29 f = .opposed ↔ Opposed check_85417078c8b3_29 f :=
  opposed_iff _ _
example : probes check_85417078c8b3_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《本溪市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101886fce57eb1946
原文节选
第十九条（节选）　灯光设施残缺或者损坏时，产权单位或者经营单位应当及时修复。
阶段义务
-/
def check_706c2240a204_19 : Clause := .duty "灯光设施残缺或者损坏时" "产权单位或者经营单位" "及时修复"
theorem rule_706c2240a204_19 (f : Key → Fact) :
    evaluate check_706c2240a204_19 f = .opposed ↔ Opposed check_706c2240a204_19 f :=
  opposed_iff _ _
example : probes check_706c2240a204_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《本溪市城市机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2da2821d1
原文节选
第九条（节选）　未经市规划建设行政主管部门批准，任何单位和个人不得擅自改变停车场使用性质或者减少停车位数量。
批准或同意等前提
-/
def check_e342a16ff523_9 : Clause := .ban "未经市规划建设行政主管部门批准" "任何单位和个人" "擅自改变停车场使用性质或者减少停车位数量"
theorem rule_e342a16ff523_9 (f : Key → Fact) :
    evaluate check_e342a16ff523_9 f = .opposed ↔ Opposed check_e342a16ff523_9 f :=
  opposed_iff _ _
example : probes check_e342a16ff523_9 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《本溪市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b22753b421a0b
原文节选
第十二条（节选）　设计方案确需改变时，应当经原批准机关审批。
阶段义务
-/
def check_ccc165c7283c_12 : Clause := .duty "设计方案确需改变时" "" "经原批准机关审批"
theorem rule_ccc165c7283c_12 (f : Key → Fact) :
    evaluate check_ccc165c7283c_12 f = .opposed ↔ Opposed check_ccc165c7283c_12 f :=
  opposed_iff _ _
example : probes check_ccc165c7283c_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《本溪市城市规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732b963124
原文节选
第二十七条（节选）　未经城市规划行政主管部门同意，不得征用、划拨和占用土地。
批准或同意等前提
-/
def check_2665932de1b0_27 : Clause := .ban "未经城市规划行政主管部门同意" "" "征用、划拨和占用土地"
theorem rule_2665932de1b0_27 (f : Key → Fact) :
    evaluate check_2665932de1b0_27 f = .opposed ↔ Opposed check_2665932de1b0_27 f :=
  opposed_iff _ _
example : probes check_2665932de1b0_27 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《本溪市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01933e1a0b8b2b69
原文节选
第二十八条（节选）　生产经营单位发生生产安全事故后，事故现场有关人员应当立即报告本单位负责人。
阶段义务
-/
def check_65ffe5cd980a_28 : Clause := .duty "生产经营单位发生生产安全事故后" "事故现场有关人员" "立即报告本单位负责人"
theorem rule_65ffe5cd980a_28 (f : Key → Fact) :
    evaluate check_65ffe5cd980a_28 f = .opposed ↔ Opposed check_65ffe5cd980a_28 f :=
  opposed_iff _ _
example : probes check_65ffe5cd980a_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《本溪市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01933e1a0b8b2b69
原文节选
第二十九条（节选）　应急救援队伍接到有关人民政府及其部门的救援命令或者签有应急救援协议的生产经营单位的救援请求后，应当立即参加生产安全事故应急救援。
阶段义务
-/
def check_65ffe5cd980a_29 : Clause := .duty "应急救援队伍接到有关人民政府及其部门的救援命令或者签有应急救援协议的生产经营单位的救援请求后" "" "立即参加生产安全事故应急救援"
theorem rule_65ffe5cd980a_29 (f : Key → Fact) :
    evaluate check_65ffe5cd980a_29 f = .opposed ↔ Opposed check_65ffe5cd980a_29 f :=
  opposed_iff _ _
example : probes check_65ffe5cd980a_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《本溪市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f7a07e772240e
原文节选
第十一条（节选）　在安排政府投资和确定重大建设项目时，发展改革、规划建设等有关部门应当将增加就业岗位作为评价项目的重要指标。
阶段义务
-/
def check_95bc22e31300_11 : Clause := .duty "在安排政府投资和确定重大建设项目时" "发展改革、规划建设等有关部门" "将增加就业岗位作为评价项目的重要指标"
theorem rule_95bc22e31300_11 (f : Key → Fact) :
    evaluate check_95bc22e31300_11 f = .opposed ↔ Opposed check_95bc22e31300_11 f :=
  opposed_iff _ _
example : probes check_95bc22e31300_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《本溪市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280319db44c0
原文节选
第十四条（节选）　未经市政设施行政主管部门同意，任何单位和个人不得利用市政设施设置各类管线、杆线或者广告架、灯箱等设施。
批准或同意等前提
-/
def check_e302e78354fc_14 : Clause := .ban "未经市政设施行政主管部门同意" "任何单位和个人" "利用市政设施设置各类管线、杆线或者广告架、灯箱等设施"
theorem rule_e302e78354fc_14 (f : Key → Fact) :
    evaluate check_e302e78354fc_14 f = .opposed ↔ Opposed check_e302e78354fc_14 f :=
  opposed_iff _ _
example : probes check_e302e78354fc_14 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《本溪市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280319db44c0
原文节选
第三十一条（节选）　因交通肇事损坏城市道路照明设施时，公安交通管理部门应当协助市政设施管理机构调查处理。
阶段义务
-/
def check_e302e78354fc_31 : Clause := .duty "因交通肇事损坏城市道路照明设施时" "公安交通管理部门" "协助市政设施管理机构调查处理"
theorem rule_e302e78354fc_31 (f : Key → Fact) :
    evaluate check_e302e78354fc_31 f = .opposed ↔ Opposed check_e302e78354fc_31 f :=
  opposed_iff _ _
example : probes check_e302e78354fc_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《本溪市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280319db44c0
原文节选
第三十五条（节选）　新建或者改建的排水管道接入城市公共排水管网前，必须按照有关规定设置沉淀井、化粪池等设施。
阶段义务
-/
def check_e302e78354fc_35 : Clause := .duty "新建或者改建的排水管道接入城市公共排水管网前" "" "按照有关规定设置沉淀井、化粪池等设施"
theorem rule_e302e78354fc_35 (f : Key → Fact) :
    evaluate check_e302e78354fc_35 f = .opposed ↔ Opposed check_e302e78354fc_35 f :=
  opposed_iff _ _
example : probes check_e302e78354fc_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《本溪市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb2eab3c1d
原文节选
第九条（节选）　未经批准，任何单位和个人不得建设殡葬设施。
批准或同意等前提
-/
def check_8e4aec44149c_9 : Clause := .ban "未经批准" "任何单位和个人" "建设殡葬设施"
theorem rule_8e4aec44149c_9 (f : Key → Fact) :
    evaluate check_8e4aec44149c_9 f = .opposed ↔ Opposed check_8e4aec44149c_9 f :=
  opposed_iff _ _
example : probes check_8e4aec44149c_9 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《本溪市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e4d7f1b7011cd
原文节选
第六条（节选）　水行政主管部门等接到举报后，应当及时依法调查处理并将处理结果告知举报人。
阶段义务
-/
def check_7c9f19a6f197_6 : Clause := .duty "水行政主管部门等接到举报后" "" "及时依法调查处理并将处理结果告知举报人"
theorem rule_7c9f19a6f197_6 (f : Key → Fact) :
    evaluate check_7c9f19a6f197_6 f = .opposed ↔ Opposed check_7c9f19a6f197_6 f :=
  opposed_iff _ _
example : probes check_7c9f19a6f197_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《本溪市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e4d7f1b7011cd
原文节选
第十二条（节选）　工程开工后，项目法人应当在工程施工现场明显部位设立质量责任公示牌。
阶段义务
-/
def check_7c9f19a6f197_12 : Clause := .duty "工程开工后" "项目法人" "在工程施工现场明显部位设立质量责任公示牌"
theorem rule_7c9f19a6f197_12 (f : Key → Fact) :
    evaluate check_7c9f19a6f197_12 f = .opposed ↔ Opposed check_7c9f19a6f197_12 f :=
  opposed_iff _ _
example : probes check_7c9f19a6f197_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《本溪市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e4d7f1b7011cd
原文节选
第十五条（节选）　因救灾避险抢险或者防汛抗旱需要水利工程蓄、排水时，水利工程所有者、经营者、管理者应当服从应急救援指挥机构或防汛抗旱指挥机构调度指挥。
阶段义务
-/
def check_7c9f19a6f197_15 : Clause := .duty "因救灾避险抢险或者防汛抗旱需要水利工程蓄、排水时" "水利工程所有者、经营者、管理者" "服从应急救援指挥机构或防汛抗旱指挥机构调度指挥"
theorem rule_7c9f19a6f197_15 (f : Key → Fact) :
    evaluate check_7c9f19a6f197_15 f = .opposed ↔ Opposed check_7c9f19a6f197_15 f :=
  opposed_iff _ _
example : probes check_7c9f19a6f197_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《本溪市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859090b1868
原文节选
第十条（节选）　专业公共服务配套设施竣工验收时，各专业经营单位应当出具现场验收报告。
阶段义务
-/
def check_aebbb4524b01_10 : Clause := .duty "专业公共服务配套设施竣工验收时" "各专业经营单位" "出具现场验收报告"
theorem rule_aebbb4524b01_10 (f : Key → Fact) :
    evaluate check_aebbb4524b01_10 f = .opposed ↔ Opposed check_aebbb4524b01_10 f :=
  opposed_iff _ _
example : probes check_aebbb4524b01_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《本溪市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859090b1868
原文节选
第三十六条（节选）　物业服务企业承接项目时，应当向自治县、区物业行政主管部门交纳物业服务保证金。
阶段义务
-/
def check_aebbb4524b01_36 : Clause := .duty "物业服务企业承接项目时" "" "向自治县、区物业行政主管部门交纳物业服务保证金"
theorem rule_aebbb4524b01_36 (f : Key → Fact) :
    evaluate check_aebbb4524b01_36 f = .opposed ↔ Opposed check_aebbb4524b01_36 f :=
  opposed_iff _ _
example : probes check_aebbb4524b01_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《本溪市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859090b1868
原文节选
第四十九条（节选）　物业服务企业维修物业设施、设备需要相关专业经营单位配合时，专业经营单位应当予以配合。
阶段义务
-/
def check_aebbb4524b01_49 : Clause := .duty "物业服务企业维修物业设施、设备需要相关专业经营单位配合时" "专业经营单位" "予以配合"
theorem rule_aebbb4524b01_49 (f : Key → Fact) :
    evaluate check_aebbb4524b01_49 f = .opposed ↔ Opposed check_aebbb4524b01_49 f :=
  opposed_iff _ _
example : probes check_aebbb4524b01_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《本溪市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301759756dc0e67a8
原文节选
第二十条（节选）　相关规划调整涉及电力设施时，应当征求电力管理部门意见。
阶段义务
-/
def check_fd4160b97f50_20 : Clause := .duty "相关规划调整涉及电力设施时" "" "征求电力管理部门意见"
theorem rule_fd4160b97f50_20 (f : Key → Fact) :
    evaluate check_fd4160b97f50_20 f = .opposed ↔ Opposed check_fd4160b97f50_20 f :=
  opposed_iff _ _
example : probes check_fd4160b97f50_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《本溪市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301759756dc0e67a8
原文节选
第二十二条（节选）　未经电力管理部门批准，任何单位和个人不得收购废旧电力设施器材。
批准或同意等前提
-/
def check_fd4160b97f50_22 : Clause := .ban "未经电力管理部门批准" "任何单位和个人" "收购废旧电力设施器材"
theorem rule_fd4160b97f50_22 (f : Key → Fact) :
    evaluate check_fd4160b97f50_22 f = .opposed ↔ Opposed check_fd4160b97f50_22 f :=
  opposed_iff _ _
example : probes check_fd4160b97f50_22 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《本溪环城国家森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fa19d1ecf
原文节选
第十一条（节选）　规划建设行政主管部门在审批涉及环城森林公园的建设项目时，应当书面征求市环城森林公园行政主管部门的意见。
阶段义务
-/
def check_98ce71ba8d75_11 : Clause := .duty "规划建设行政主管部门在审批涉及环城森林公园的建设项目时" "" "书面征求市环城森林公园行政主管部门的意见"
theorem rule_98ce71ba8d75_11 (f : Key → Fact) :
    evaluate check_98ce71ba8d75_11 f = .opposed ↔ Opposed check_98ce71ba8d75_11 f :=
  opposed_iff _ _
example : probes check_98ce71ba8d75_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
