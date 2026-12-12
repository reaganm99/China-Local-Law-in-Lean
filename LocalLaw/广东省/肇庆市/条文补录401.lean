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

/- 《肇庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965c91b766785e
原文节选
第十条（节选）　相关主管部门应当依市场主体申请及时办理涉企经营许可事项，并将办理结果及时反馈市场监管部门。
并列义务
-/
def check_6712f5221ae7_10 : Clause := .both "相关主管部门" "依市场主体申请及时办理涉企经营许可事项" "将办理结果及时反馈市场监管部门"
theorem rule_6712f5221ae7_10 (f : Key → Fact) :
    evaluate check_6712f5221ae7_10 f = .opposed ↔ Opposed check_6712f5221ae7_10 f :=
  opposed_iff _ _
example : probes check_6712f5221ae7_10 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《肇庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965c91b766785e
原文节选
第十七条（节选）　申请人申请容缺受理的，应当提交《申请容缺受理承诺书》。
条件义务
-/
def check_6712f5221ae7_17 : Clause := .duty "申请人申请容缺受理的" "" "提交《申请容缺受理承诺书》"
theorem rule_6712f5221ae7_17 (f : Key → Fact) :
    evaluate check_6712f5221ae7_17 f = .opposed ↔ Opposed check_6712f5221ae7_17 f :=
  opposed_iff _ _
example : probes check_6712f5221ae7_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《肇庆市供电设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2c2042c0e5c
原文节选
第七条（节选）　因调整详细规划导致供电设施用地发生变化的，所在地人民政府自然资源行政主管部门应当征求电力管理部门和供电企业的意见。
条件义务
-/
def check_0ce5bdf6fc37_7 : Clause := .duty "因调整详细规划导致供电设施用地发生变化的" "所在地人民政府自然资源行政主管部门" "征求电力管理部门和供电企业的意见"
theorem rule_0ce5bdf6fc37_7 (f : Key → Fact) :
    evaluate check_0ce5bdf6fc37_7 f = .opposed ↔ Opposed check_0ce5bdf6fc37_7 f :=
  opposed_iff _ _
example : probes check_0ce5bdf6fc37_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《肇庆市供电设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2c2042c0e5c
原文节选
第十二条（节选）　市、县（市、区）人民政府应当将供电设施建设项目纳入城市建设重点工程，并列入市、县（市、区）重点项目绿色审批通道。
并列义务
-/
def check_0ce5bdf6fc37_12 : Clause := .both "市、县（市、区）人民政府" "将供电设施建设项目纳入城市建设重点工程" "列入市、县（市、区）重点项目绿色审批通道"
theorem rule_0ce5bdf6fc37_12 (f : Key → Fact) :
    evaluate check_0ce5bdf6fc37_12 f = .opposed ↔ Opposed check_0ce5bdf6fc37_12 f :=
  opposed_iff _ _
example : probes check_0ce5bdf6fc37_12 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《肇庆市农业水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a206826a914bfb
原文节选
第六条（节选）　采取公司与农户合作模式进行养殖的，公司应当指导和帮助农户对废弃物进行资源化利用和无害化处理。
条件义务
-/
def check_9a6424013e15_6 : Clause := .duty "采取公司与农户合作模式进行养殖的" "公司" "指导和帮助农户对废弃物进行资源化利用和无害化处理"
theorem rule_9a6424013e15_6 (f : Key → Fact) :
    evaluate check_9a6424013e15_6 f = .opposed ↔ Opposed check_9a6424013e15_6 f :=
  opposed_iff _ _
example : probes check_9a6424013e15_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《肇庆市农业水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a206826a914bfb
原文节选
第十二条（节选）　水产养殖者投喂饲料、饲料添加剂或者投注药物的，应当符合规范、标准。
条件义务
-/
def check_9a6424013e15_12 : Clause := .duty "水产养殖者投喂饲料、饲料添加剂或者投注药物的" "" "符合规范、标准"
theorem rule_9a6424013e15_12 (f : Key → Fact) :
    evaluate check_9a6424013e15_12 f = .opposed ↔ Opposed check_9a6424013e15_12 f :=
  opposed_iff _ _
example : probes check_9a6424013e15_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《肇庆市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7604ab9f1027
原文节选
第九条（节选）　传统村落所在地的乡镇人民政府应当在传统村落名录公布后一年内组织编制完成传统村落保护发展规划，并将其纳入村庄规划。
并列义务
-/
def check_2049b3595901_9 : Clause := .both "传统村落所在地的乡镇人民政府" "在传统村落名录公布后一年内组织编制完成传统村落保护发展规划" "将其纳入村庄规划"
theorem rule_2049b3595901_9 (f : Key → Fact) :
    evaluate check_2049b3595901_9 f = .opposed ↔ Opposed check_2049b3595901_9 f :=
  opposed_iff _ _
example : probes check_2049b3595901_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《肇庆市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7604ab9f1027
原文节选
第十三条（节选）　县（市、区）人民政府住房和城乡建设主管部门应当向村民无偿提供适合本地实际的村民住房建设通用图集，并给予技术指导。
并列义务
-/
def check_2049b3595901_13 : Clause := .both "县（市、区）人民政府住房和城乡建设主管部门" "向村民无偿提供适合本地实际的村民住房建设通用图集" "给予技术指导"
theorem rule_2049b3595901_13 (f : Key → Fact) :
    evaluate check_2049b3595901_13 f = .opposed ↔ Opposed check_2049b3595901_13 f :=
  opposed_iff _ _
example : probes check_2049b3595901_13 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《肇庆市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7604ab9f1027
原文节选
第三十二条（节选）　农村生活污水集中处理的，应当保证出水水质符合国家和地方的排放标准。
条件义务
-/
def check_2049b3595901_32 : Clause := .duty "农村生活污水集中处理的" "" "保证出水水质符合国家和地方的排放标准"
theorem rule_2049b3595901_32 (f : Key → Fact) :
    evaluate check_2049b3595901_32 f = .opposed ↔ Opposed check_2049b3595901_32 f :=
  opposed_iff _ _
example : probes check_2049b3595901_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《肇庆市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7604ab9f1027
原文节选
第三十三条（节选）　县（市、区）人民政府应当建立本级人民政府负责、乡镇人民政府（街道办事处）实施、村级组织配合、运行维护单位提供服务的农村生活污水处理设施管理体系，并保障其正常运行。
并列义务
-/
def check_2049b3595901_33 : Clause := .both "县（市、区）人民政府" "建立本级人民政府负责、乡镇人民政府（街道办事处）实施、村级组织配合、运行维护单位提供服务的农村生活污水处理设施管理体系" "保障其正常运行"
theorem rule_2049b3595901_33 (f : Key → Fact) :
    evaluate check_2049b3595901_33 f = .opposed ↔ Opposed check_2049b3595901_33 f :=
  opposed_iff _ _
example : probes check_2049b3595901_33 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《肇庆市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c810def493f
原文节选
第三十七条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_b2c79f8cedf7_37 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_b2c79f8cedf7_37 (f : Key → Fact) :
    evaluate check_b2c79f8cedf7_37 f = .opposed ↔ Opposed check_b2c79f8cedf7_37 f :=
  opposed_iff _ _
example : probes check_b2c79f8cedf7_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《肇庆市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c810def493f
原文节选
第四十四条（节选）　对有关的专门委员会的审议意见或者常务委员会有关的工作机构的审查意见没有采纳的，应当向其反馈。
条件义务
-/
def check_b2c79f8cedf7_44 : Clause := .duty "对有关的专门委员会的审议意见或者常务委员会有关的工作机构的审查意见没有采纳的" "" "向其反馈"
theorem rule_b2c79f8cedf7_44 (f : Key → Fact) :
    evaluate check_b2c79f8cedf7_44 f = .opposed ↔ Opposed check_b2c79f8cedf7_44 f :=
  opposed_iff _ _
example : probes check_b2c79f8cedf7_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《肇庆市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c810def493f
原文节选
第六十二条（节选）　地方性法规被修改的，应当公布新的法规文本。
条件义务
-/
def check_b2c79f8cedf7_62 : Clause := .duty "地方性法规被修改的" "" "公布新的法规文本"
theorem rule_b2c79f8cedf7_62 (f : Key → Fact) :
    evaluate check_b2c79f8cedf7_62 f = .opposed ↔ Opposed check_b2c79f8cedf7_62 f :=
  opposed_iff _ _
example : probes check_b2c79f8cedf7_62 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《肇庆市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c810def493f
原文节选
第七十二条（节选）　有关国家机关未能在期限内作出配套规定的，应当向常务委员会说明情况。
条件义务
-/
def check_b2c79f8cedf7_72 : Clause := .duty "有关国家机关未能在期限内作出配套规定的" "" "向常务委员会说明情况"
theorem rule_b2c79f8cedf7_72 (f : Key → Fact) :
    evaluate check_b2c79f8cedf7_72 f = .opposed ↔ Opposed check_b2c79f8cedf7_72 f :=
  opposed_iff _ _
example : probes check_b2c79f8cedf7_72 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《肇庆市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd839b292543f
原文节选
第九条（节选）　保护范围内设置户外广告、招牌、雨棚、空调、连廊、雕塑、环境卫生设施等外部设施或者进行装饰的，应当与历史风貌相协调。
条件义务
-/
def check_89a2459f3a48_9 : Clause := .duty "保护范围内设置户外广告、招牌、雨棚、空调、连廊、雕塑、环境卫生设施等外部设施或者进行装饰的" "" "与历史风貌相协调"
theorem rule_89a2459f3a48_9 (f : Key → Fact) :
    evaluate check_89a2459f3a48_9 f = .opposed ↔ Opposed check_89a2459f3a48_9 f :=
  opposed_iff _ _
example : probes check_89a2459f3a48_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《肇庆市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd839b292543f
原文节选
第十二条（节选）　市、所在地县（市、区）人民政府作为保护责任人的，应当明确专门人员负责保护工作。
条件义务
-/
def check_89a2459f3a48_12 : Clause := .duty "市、所在地县（市、区）人民政府作为保护责任人的" "" "明确专门人员负责保护工作"
theorem rule_89a2459f3a48_12 (f : Key → Fact) :
    evaluate check_89a2459f3a48_12 f = .opposed ↔ Opposed check_89a2459f3a48_12 f :=
  opposed_iff _ _
example : probes check_89a2459f3a48_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《肇庆市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd839b292543f
原文节选
第十四条（节选）　县（市、区）人民政府住房和城乡建设部门应当将保护责任书面告知历史建筑保护责任人，并为保护责任人提供维护修缮、应急处置等方面的信息和技术指导。
并列义务
-/
def check_89a2459f3a48_14 : Clause := .both "县（市、区）人民政府住房和城乡建设部门" "将保护责任书面告知历史建筑保护责任人" "为保护责任人提供维护修缮、应急处置等方面的信息和技术指导"
theorem rule_89a2459f3a48_14 (f : Key → Fact) :
    evaluate check_89a2459f3a48_14 f = .opposed ↔ Opposed check_89a2459f3a48_14 f :=
  opposed_iff _ _
example : probes check_89a2459f3a48_14 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《肇庆市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2067d7e6e4966
原文节选
第二十一条（节选）　生活垃圾分类收集、运输、处理单位应当编制突发事件生活垃圾污染防范的应急方案，并报所在地的县（市、区）人民政府环境卫生主管部门。
并列义务
-/
def check_6b16d6615c3e_21 : Clause := .both "生活垃圾分类收集、运输、处理单位" "编制突发事件生活垃圾污染防范的应急方案" "报所在地的县（市、区）人民政府环境卫生主管部门"
theorem rule_6b16d6615c3e_21 (f : Key → Fact) :
    evaluate check_6b16d6615c3e_21 f = .opposed ↔ Opposed check_6b16d6615c3e_21 f :=
  opposed_iff _ _
example : probes check_6b16d6615c3e_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《肇庆市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2067d7e6e4966
原文节选
第二十五条（节选）　市、县（市、区）人民政府应当统筹生活垃圾收集、转运、处理设施的有效衔接，并加强生活垃圾分类收运体系和再生资源回收体系在规划、建设、运营等方面的融合。
并列义务
-/
def check_6b16d6615c3e_25 : Clause := .both "市、县（市、区）人民政府" "统筹生活垃圾收集、转运、处理设施的有效衔接" "加强生活垃圾分类收运体系和再生资源回收体系在规划、建设、运营等方面的融合"
theorem rule_6b16d6615c3e_25 (f : Key → Fact) :
    evaluate check_6b16d6615c3e_25 f = .opposed ↔ Opposed check_6b16d6615c3e_25 f :=
  opposed_iff _ _
example : probes check_6b16d6615c3e_25 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《肇庆市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2067d7e6e4966
原文节选
第三十四条（节选）　市、县（市、区）人民政府应当建立和完善城市生活垃圾分类管理工作的综合考评制度，并将城市生活垃圾分类管理综合考核结果纳入所属政府部门、下级人民政府的绩效考核指标。
并列义务
-/
def check_6b16d6615c3e_34 : Clause := .both "市、县（市、区）人民政府" "建立和完善城市生活垃圾分类管理工作的综合考评制度" "将城市生活垃圾分类管理综合考核结果纳入所属政府部门、下级人民政府的绩效考核指标"
theorem rule_6b16d6615c3e_34 (f : Key → Fact) :
    evaluate check_6b16d6615c3e_34 f = .opposed ↔ Opposed check_6b16d6615c3e_34 f :=
  opposed_iff _ _
example : probes check_6b16d6615c3e_34 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《肇庆市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20687a1d77a42
原文节选
第二十二条（节选）　不能及时清运的，应当采取密闭式防尘网遮盖、定期喷洒抑尘剂或者洒水等措施。
条件义务
-/
def check_7915c59f7f4d_22 : Clause := .duty "不能及时清运的" "" "采取密闭式防尘网遮盖、定期喷洒抑尘剂或者洒水等措施"
theorem rule_7915c59f7f4d_22 (f : Key → Fact) :
    evaluate check_7915c59f7f4d_22 f = .opposed ↔ Opposed check_7915c59f7f4d_22 f :=
  opposed_iff _ _
example : probes check_7915c59f7f4d_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《肇庆市暴雨灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75fcc6447af6
原文节选
第三十四条（节选）　财产被征用或者征用后毁损、灭失的，实施征用的人民政府及其有关部门应当按照规定给予补偿。
条件义务
-/
def check_05738ec084b0_34 : Clause := .duty "财产被征用或者征用后毁损、灭失的" "实施征用的人民政府及其有关部门" "按照规定给予补偿"
theorem rule_05738ec084b0_34 (f : Key → Fact) :
    evaluate check_05738ec084b0_34 f = .opposed ↔ Opposed check_05738ec084b0_34 f :=
  opposed_iff _ _
example : probes check_05738ec084b0_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《肇庆市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed376773c7323
原文节选
第六条（节选）　物业管理区域内新建、改建、扩建或者拆除公用设施可能影响燃气设施安全的，建设单位或者物业服务人应当在开工前将施工情况告知燃气经营者。
条件义务
-/
def check_bffdb70d1a41_6 : Clause := .duty "物业管理区域内新建、改建、扩建或者拆除公用设施可能影响燃气设施安全的" "建设单位或者物业服务人" "在开工前将施工情况告知燃气经营者"
theorem rule_bffdb70d1a41_6 (f : Key → Fact) :
    evaluate check_bffdb70d1a41_6 f = .opposed ↔ Opposed check_bffdb70d1a41_6 f :=
  opposed_iff _ _
example : probes check_bffdb70d1a41_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《肇庆市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed376773c7323
原文节选
第十二条（节选）　市、县（市、区）燃气主管部门应当根据燃气发展规划制定燃气管网年度建设计划，并督促燃气经营企业按照特许经营协议落实建设计划。
并列义务
-/
def check_bffdb70d1a41_12 : Clause := .both "市、县（市、区）燃气主管部门" "根据燃气发展规划制定燃气管网年度建设计划" "督促燃气经营企业按照特许经营协议落实建设计划"
theorem rule_bffdb70d1a41_12 (f : Key → Fact) :
    evaluate check_bffdb70d1a41_12 f = .opposed ↔ Opposed check_bffdb70d1a41_12 f :=
  opposed_iff _ _
example : probes check_bffdb70d1a41_12 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《肇庆市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed376773c7323
原文节选
第二十九条（节选）　燃气经营企业发现燃气安全事故隐患的，应当及时采取措施消除隐患。
条件义务
-/
def check_bffdb70d1a41_29 : Clause := .duty "燃气经营企业发现燃气安全事故隐患的" "" "及时采取措施消除隐患"
theorem rule_bffdb70d1a41_29 (f : Key → Fact) :
    evaluate check_bffdb70d1a41_29 f = .opposed ↔ Opposed check_bffdb70d1a41_29 f :=
  opposed_iff _ _
example : probes check_bffdb70d1a41_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《肇庆市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed376773c7323
原文节选
第四十七条（节选）　燃气经营企业应当制定本单位燃气安全事故应急预案，并报所在地燃气主管部门备案。
并列义务
-/
def check_bffdb70d1a41_47 : Clause := .both "燃气经营企业" "制定本单位燃气安全事故应急预案" "报所在地燃气主管部门备案"
theorem rule_bffdb70d1a41_47 (f : Key → Fact) :
    evaluate check_bffdb70d1a41_47 f = .opposed ↔ Opposed check_bffdb70d1a41_47 f :=
  opposed_iff _ _
example : probes check_bffdb70d1a41_47 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《肇庆市端砚石资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2067536a04928
原文节选
第十九条（节选）　端砚石开采坑洞具有历史文物保护价值的，应当依照文物保护法律法规有关规定申请核定为文物保护单位。
条件义务
-/
def check_a743344a668c_19 : Clause := .duty "端砚石开采坑洞具有历史文物保护价值的" "" "依照文物保护法律法规有关规定申请核定为文物保护单位"
theorem rule_a743344a668c_19 (f : Key → Fact) :
    evaluate check_a743344a668c_19 f = .opposed ↔ Opposed check_a743344a668c_19 f :=
  opposed_iff _ _
example : probes check_a743344a668c_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
