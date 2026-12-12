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

/- 《日喀则市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018904c9477a353f
原文节选
第二十二条（节选）　提请常务委员会审议的重大事项属于人民代表大会职权范围内的，应当依法提请人民代表大会讨论、决定。
条件义务
-/
def check_f515d6b96ae2_22 : Clause := .duty "提请常务委员会审议的重大事项属于人民代表大会职权范围内的" "" "依法提请人民代表大会讨论、决定"
theorem rule_f515d6b96ae2_22 (f : Key → Fact) :
    evaluate check_f515d6b96ae2_22 f = .opposed ↔ Opposed check_f515d6b96ae2_22 f :=
  opposed_iff _ _
example : probes check_f515d6b96ae2_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《日喀则市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018904c9477a353f
原文节选
第三十一条（节选）　质询案以书面答复的，应当由受质询机关负责人签署。
条件义务
-/
def check_f515d6b96ae2_31 : Clause := .duty "质询案以书面答复的" "" "由受质询机关负责人签署"
theorem rule_f515d6b96ae2_31 (f : Key → Fact) :
    evaluate check_f515d6b96ae2_31 f = .opposed ↔ Opposed check_f515d6b96ae2_31 f :=
  opposed_iff _ _
example : probes check_f515d6b96ae2_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《日喀则市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecbba8bc93053
原文节选
第二十二条（节选）　因病或者其他特殊原因不能列席会议的，应当书面请假。
条件义务
-/
def check_64f67de40245_22 : Clause := .duty "因病或者其他特殊原因不能列席会议的" "" "书面请假"
theorem rule_64f67de40245_22 (f : Key → Fact) :
    evaluate check_64f67de40245_22 f = .opposed ↔ Opposed check_64f67de40245_22 f :=
  opposed_iff _ _
example : probes check_64f67de40245_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《日喀则市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecbba8bc93053
原文节选
第五十三条（节选）　提供材料的公民要求对材料来源保密的，调查委员会应当保密。
条件义务
-/
def check_64f67de40245_53 : Clause := .duty "提供材料的公民要求对材料来源保密的" "调查委员会" "保密"
theorem rule_64f67de40245_53 (f : Key → Fact) :
    evaluate check_64f67de40245_53 f = .opposed ↔ Opposed check_64f67de40245_53 f :=
  opposed_iff _ _
example : probes check_64f67de40245_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《日喀则市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168400f23f30a3e
原文节选
第十条（节选）　城乡规划主管部门应当将各类城乡规划、专项规划、规划方案和地块规划条件变更等相关内容依法依规进行公示，并且将规划行政许可事项和违反城乡规划违法建设行为的查处结果向社会公开。
并列义务
-/
def check_0ad143170747_10 : Clause := .both "城乡规划主管部门" "将各类城乡规划、专项规划、规划方案和地块规划条件变更等相关内容依法依规进行公示" "将规划行政许可事项和违反城乡规划违法建设行为的查处结果向社会公开"
theorem rule_0ad143170747_10 (f : Key → Fact) :
    evaluate check_0ad143170747_10 f = .opposed ↔ Opposed check_0ad143170747_10 f :=
  opposed_iff _ _
example : probes check_0ad143170747_10 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《日喀则市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168400f23f30a3e
原文节选
第三十条（节选）　已取得土地使用权或者原有住宅需要改造的，应当符合城乡规划以及相关规范要求。
条件义务
-/
def check_0ad143170747_30 : Clause := .duty "已取得土地使用权或者原有住宅需要改造的" "" "符合城乡规划以及相关规范要求"
theorem rule_0ad143170747_30 (f : Key → Fact) :
    evaluate check_0ad143170747_30 f = .opposed ↔ Opposed check_0ad143170747_30 f :=
  opposed_iff _ _
example : probes check_0ad143170747_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《日喀则市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168400f23f30a3e
原文节选
第四十三条（节选）　城乡规划需要修改的，应当按照有关法律、法规规定的情形、权限和程序执行。
条件义务
-/
def check_0ad143170747_43 : Clause := .duty "城乡规划需要修改的" "" "按照有关法律、法规规定的情形、权限和程序执行"
theorem rule_0ad143170747_43 (f : Key → Fact) :
    evaluate check_0ad143170747_43 f = .opposed ↔ Opposed check_0ad143170747_43 f :=
  opposed_iff _ _
example : probes check_0ad143170747_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《日喀则市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168400f23f30a3e
原文节选
第五十条（节选）　因撤销行政许可给当事人合法权益造成损失的，作出行政许可的机关应当给予赔偿。
条件义务
-/
def check_0ad143170747_50 : Clause := .duty "因撤销行政许可给当事人合法权益造成损失的" "作出行政许可的机关" "给予赔偿"
theorem rule_0ad143170747_50 (f : Key → Fact) :
    evaluate check_0ad143170747_50 f = .opposed ↔ Opposed check_0ad143170747_50 f :=
  opposed_iff _ _
example : probes check_0ad143170747_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《日喀则市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a94b24a66d8
原文节选
第四条（节选）　市、县（区）人民政府应当将城市管理工作所需经费列入本级财政预算，并与城市发展速度和规模相适应。
并列义务
-/
def check_1dd3474418d0_4 : Clause := .both "市、县（区）人民政府" "将城市管理工作所需经费列入本级财政预算" "与城市发展速度和规模相适应"
theorem rule_1dd3474418d0_4 (f : Key → Fact) :
    evaluate check_1dd3474418d0_4 f = .opposed ↔ Opposed check_1dd3474418d0_4 f :=
  opposed_iff _ _
example : probes check_1dd3474418d0_4 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《日喀则市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a94b24a66d8
原文节选
第十二条（节选）　机动车在道路上临时停车的，不得妨碍其他车辆和行人通行。
条件禁止
-/
def check_1dd3474418d0_12 : Clause := .ban "机动车在道路上临时停车的" "" "妨碍其他车辆和行人通行"
theorem rule_1dd3474418d0_12 (f : Key → Fact) :
    evaluate check_1dd3474418d0_12 f = .opposed ↔ Opposed check_1dd3474418d0_12 f :=
  opposed_iff _ _
example : probes check_1dd3474418d0_12 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《日喀则市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a94b24a66d8
原文节选
第十五条（节选）　现有公共厕所不符合建设标准的，所在地人民政府应当制定改造方案。
条件义务
-/
def check_1dd3474418d0_15 : Clause := .duty "现有公共厕所不符合建设标准的" "所在地人民政府" "制定改造方案"
theorem rule_1dd3474418d0_15 (f : Key → Fact) :
    evaluate check_1dd3474418d0_15 f = .opposed ↔ Opposed check_1dd3474418d0_15 f :=
  opposed_iff _ _
example : probes check_1dd3474418d0_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《日喀则市城镇供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7a9348b07be
原文节选
第十二条（节选）　城镇供水工程需要破路或者处理障碍物影响其他公共设施正常运行的，应当向有关部门申请办理手续。
条件义务
-/
def check_ce05725505c1_12 : Clause := .duty "城镇供水工程需要破路或者处理障碍物影响其他公共设施正常运行的" "" "向有关部门申请办理手续"
theorem rule_ce05725505c1_12 (f : Key → Fact) :
    evaluate check_ce05725505c1_12 f = .opposed ↔ Opposed check_ce05725505c1_12 f :=
  opposed_iff _ _
example : probes check_ce05725505c1_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《日喀则市城镇供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7a9348b07be
原文节选
第十八条（节选）　供水主管部门应当加强对二次供水设施清洗、消毒的监管，并会同卫生健康主管部门对二次供水水质进行定期抽检。
并列义务
-/
def check_ce05725505c1_18 : Clause := .both "供水主管部门" "加强对二次供水设施清洗、消毒的监管" "会同卫生健康主管部门对二次供水水质进行定期抽检"
theorem rule_ce05725505c1_18 (f : Key → Fact) :
    evaluate check_ce05725505c1_18 f = .opposed ↔ Opposed check_ce05725505c1_18 f :=
  opposed_iff _ _
example : probes check_ce05725505c1_18 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《日喀则市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a6829a810b5a
原文节选
第十条（节选）　因经济社会发展确需修改的，应当按照原审批程序报送审批。
条件义务
-/
def check_923ae85274b8_10 : Clause := .duty "因经济社会发展确需修改的" "" "按照原审批程序报送审批"
theorem rule_923ae85274b8_10 (f : Key → Fact) :
    evaluate check_923ae85274b8_10 f = .opposed ↔ Opposed check_923ae85274b8_10 f :=
  opposed_iff _ _
example : probes check_923ae85274b8_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《日喀则市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a6829a810b5a
原文节选
第十一条（节选）　市、县（区）住房和城乡建设部门应当依据城镇排水与污水处理规划制定城镇排水与污水处理设施的年度建设改造计划，并报同级人民政府批准后组织实施。
并列义务
-/
def check_923ae85274b8_11 : Clause := .both "市、县（区）住房和城乡建设部门" "依据城镇排水与污水处理规划制定城镇排水与污水处理设施的年度建设改造计划" "报同级人民政府批准后组织实施"
theorem rule_923ae85274b8_11 (f : Key → Fact) :
    evaluate check_923ae85274b8_11 f = .opposed ↔ Opposed check_923ae85274b8_11 f :=
  opposed_iff _ _
example : probes check_923ae85274b8_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《日喀则市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a6829a810b5a
原文节选
第十八条（节选）　城镇排水设施覆盖范围内从事工业、建筑、餐饮、医疗等活动的企业事业单位、个体工商户（以下简称排水户）向城镇排水设施排放污水的，应当取得城市管理部门颁发的污水排入排水管网许可证。
条件义务
-/
def check_923ae85274b8_18 : Clause := .duty "城镇排水设施覆盖范围内从事工业、建筑、餐饮、医疗等活动的企业事业单位、个体工商户（以下简称排水户）向城镇排水设施排放污水的" "" "取得城市管理部门颁发的污水排入排水管网许可证"
theorem rule_923ae85274b8_18 (f : Key → Fact) :
    evaluate check_923ae85274b8_18 f = .opposed ↔ Opposed check_923ae85274b8_18 f :=
  opposed_iff _ _
example : probes check_923ae85274b8_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《日喀则市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a6829a810b5a
原文节选
第二十七条（节选）　生态环境部门应当依法对公共排水与污水处理设施的出水水质、水量进行监督检查，并向维护运营单位反馈相关情况。
并列义务
-/
def check_923ae85274b8_27 : Clause := .both "生态环境部门" "依法对公共排水与污水处理设施的出水水质、水量进行监督检查" "向维护运营单位反馈相关情况"
theorem rule_923ae85274b8_27 (f : Key → Fact) :
    evaluate check_923ae85274b8_27 f = .opposed ↔ Opposed check_923ae85274b8_27 f :=
  opposed_iff _ _
example : probes check_923ae85274b8_27 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《日喀则市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193c8b6678a1f78
原文节选
第十条（节选）　确需修改调整的，应当依照原批准程序报批。
条件义务
-/
def check_014df20eb905_10 : Clause := .duty "确需修改调整的" "" "依照原批准程序报批"
theorem rule_014df20eb905_10 (f : Key → Fact) :
    evaluate check_014df20eb905_10 f = .opposed ↔ Opposed check_014df20eb905_10 f :=
  opposed_iff _ _
example : probes check_014df20eb905_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《日喀则市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193c8b6678a1f78
原文节选
第十八条（节选）　未取得河道采砂许可证的，不得从事河道采砂活动。
条件禁止
-/
def check_014df20eb905_18 : Clause := .ban "未取得河道采砂许可证的" "" "从事河道采砂活动"
theorem rule_014df20eb905_18 (f : Key → Fact) :
    evaluate check_014df20eb905_18 f = .opposed ↔ Opposed check_014df20eb905_18 f :=
  opposed_iff _ _
example : probes check_014df20eb905_18 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《日喀则市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193c8b6678a1f78
原文节选
第三十五条（节选）　河道采砂造成堤岸、水工程、水文、桥梁、管线等设施损毁的，市、县（区）人民政府水行政主管部门应当责令限期修复。
条件义务
-/
def check_014df20eb905_35 : Clause := .duty "河道采砂造成堤岸、水工程、水文、桥梁、管线等设施损毁的" "市、县（区）人民政府水行政主管部门" "责令限期修复"
theorem rule_014df20eb905_35 (f : Key → Fact) :
    evaluate check_014df20eb905_35 f = .opposed ↔ Opposed check_014df20eb905_35 f :=
  opposed_iff _ _
example : probes check_014df20eb905_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《日喀则市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193c8bd314f1daf
原文节选
第二十五条（节选）　业主对公示内容提出异议的，物业服务人应当予以答复。
条件义务
-/
def check_b6f896f333dd_25 : Clause := .duty "业主对公示内容提出异议的" "物业服务人" "予以答复"
theorem rule_b6f896f333dd_25 (f : Key → Fact) :
    evaluate check_b6f896f333dd_25 f = .opposed ↔ Opposed check_b6f896f333dd_25 f :=
  opposed_iff _ _
example : probes check_b6f896f333dd_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《日喀则市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193c8bd314f1daf
原文节选
第三十一条（节选）　物业服务人雇请保安人员的，应当遵守国家有关规定。
条件义务
-/
def check_b6f896f333dd_31 : Clause := .duty "物业服务人雇请保安人员的" "" "遵守国家有关规定"
theorem rule_b6f896f333dd_31 (f : Key → Fact) :
    evaluate check_b6f896f333dd_31 f = .opposed ↔ Opposed check_b6f896f333dd_31 f :=
  opposed_iff _ _
example : probes check_b6f896f333dd_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《日喀则市犬只管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a679092d0b31
原文节选
第二十二条（节选）　登记期满需要继续养犬的，应当在有效期届满前30日内进行年检。
条件义务
-/
def check_9595ac088bfd_22 : Clause := .duty "登记期满需要继续养犬的" "" "在有效期届满前30日内进行年检"
theorem rule_9595ac088bfd_22 (f : Key → Fact) :
    evaluate check_9595ac088bfd_22 f = .opposed ↔ Opposed check_9595ac088bfd_22 f :=
  opposed_iff _ _
example : probes check_9595ac088bfd_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《日喀则市犬只管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a679092d0b31
原文节选
第二十七条（节选）　其他单位或者个人发现犬只疑似感染包虫病、狂犬病的，应当立即向农业农村（畜牧兽医）部门报告。
条件义务
-/
def check_9595ac088bfd_27 : Clause := .duty "其他单位或者个人发现犬只疑似感染包虫病、狂犬病的" "" "立即向农业农村（畜牧兽医）部门报告"
theorem rule_9595ac088bfd_27 (f : Key → Fact) :
    evaluate check_9595ac088bfd_27 f = .opposed ↔ Opposed check_9595ac088bfd_27 f :=
  opposed_iff _ _
example : probes check_9595ac088bfd_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《日喀则市犬只管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a679092d0b31
原文节选
第三十八条（节选）　养犬人放弃饲养的，应当将犬只送往收容中心。
条件义务
-/
def check_9595ac088bfd_38 : Clause := .duty "养犬人放弃饲养的" "" "将犬只送往收容中心"
theorem rule_9595ac088bfd_38 (f : Key → Fact) :
    evaluate check_9595ac088bfd_38 f = .opposed ↔ Opposed check_9595ac088bfd_38 f :=
  opposed_iff _ _
example : probes check_9595ac088bfd_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《日喀则市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d017765b781060f2e
原文节选
第七条（节选）　市、县（区）人民政府应当将非物质文化遗产保护、保存和管理所需经费列入本级财政预算，并逐步增加。
并列义务
-/
def check_42c965811658_7 : Clause := .both "市、县（区）人民政府" "将非物质文化遗产保护、保存和管理所需经费列入本级财政预算" "逐步增加"
theorem rule_42c965811658_7 (f : Key → Fact) :
    evaluate check_42c965811658_7 f = .opposed ↔ Opposed check_42c965811658_7 f :=
  opposed_iff _ _
example : probes check_42c965811658_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《日喀则市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d017765b781060f2e
原文节选
第十一条（节选）　境外组织或者个人在本市行政区域内进行非物质文化遗产调查的，应当按照国家和自治区有关规定执行。
条件义务
-/
def check_42c965811658_11 : Clause := .duty "境外组织或者个人在本市行政区域内进行非物质文化遗产调查的" "" "按照国家和自治区有关规定执行"
theorem rule_42c965811658_11 (f : Key → Fact) :
    evaluate check_42c965811658_11 f = .opposed ↔ Opposed check_42c965811658_11 f :=
  opposed_iff _ _
example : probes check_42c965811658_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《日喀则市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d017765b781060f2e
原文节选
第十四条（节选）　申报市级非物质文化遗产代表性项目的代表性传承人的，应当提供县级非物质文化遗产代表性项目的代表性传承人命名文件。
条件义务
-/
def check_42c965811658_14 : Clause := .duty "申报市级非物质文化遗产代表性项目的代表性传承人的" "" "提供县级非物质文化遗产代表性项目的代表性传承人命名文件"
theorem rule_42c965811658_14 (f : Key → Fact) :
    evaluate check_42c965811658_14 f = .opposed ↔ Opposed check_42c965811658_14 f :=
  opposed_iff _ _
example : probes check_42c965811658_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《日喀则市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d017765b781060f2e
原文节选
第十五条（节选）　市、县（区）人民政府文化主管部门应当制定本行政区域内非物质文化遗产代表性项目保护规划，并报本级人民政府批准后组织实施。
并列义务
-/
def check_42c965811658_15 : Clause := .both "市、县（区）人民政府文化主管部门" "制定本行政区域内非物质文化遗产代表性项目保护规划" "报本级人民政府批准后组织实施"
theorem rule_42c965811658_15 (f : Key → Fact) :
    evaluate check_42c965811658_15 f = .opposed ↔ Opposed check_42c965811658_15 f :=
  opposed_iff _ _
example : probes check_42c965811658_15 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《日喀则市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d017765b781060f2e
原文节选
第十八条（节选）　市、县（区）人民政府应当重点加强对濒临消失的非物质文化遗产代表性项目的保护，并建立濒临消失的非物质文化遗产代表性项目名录。
并列义务
-/
def check_42c965811658_18 : Clause := .both "市、县（区）人民政府" "重点加强对濒临消失的非物质文化遗产代表性项目的保护" "建立濒临消失的非物质文化遗产代表性项目名录"
theorem rule_42c965811658_18 (f : Key → Fact) :
    evaluate check_42c965811658_18 f = .opposed ↔ Opposed check_42c965811658_18 f :=
  opposed_iff _ _
example : probes check_42c965811658_18 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
