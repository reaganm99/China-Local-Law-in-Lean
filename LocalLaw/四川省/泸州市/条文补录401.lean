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

/- 《泸州市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04244f0b95e6d
原文节选
第十九条（节选）　市、区人民政府应当每年向同级人民代表大会常务委员会报告山体保护专项规划的实施及监督检查情况，并向社会公开。
并列义务
-/
def check_351d3dfb8959_19 : Clause := .both "市、区人民政府" "每年向同级人民代表大会常务委员会报告山体保护专项规划的实施及监督检查情况" "向社会公开"
theorem rule_351d3dfb8959_19 (f : Key → Fact) :
    evaluate check_351d3dfb8959_19 f = .opposed ↔ Opposed check_351d3dfb8959_19 f :=
  opposed_iff _ _
example : probes check_351d3dfb8959_19 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《泸州市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04244f0b95e6d
原文节选
第二十九条（节选）　山体保护范围内耕地、林地、荒山等实行承包经营的，应当在依法签订的合同中明确山体保护责任。
条件义务
-/
def check_351d3dfb8959_29 : Clause := .duty "山体保护范围内耕地、林地、荒山等实行承包经营的" "" "在依法签订的合同中明确山体保护责任"
theorem rule_351d3dfb8959_29 (f : Key → Fact) :
    evaluate check_351d3dfb8959_29 f = .opposed ↔ Opposed check_351d3dfb8959_29 f :=
  opposed_iff _ _
example : probes check_351d3dfb8959_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泸州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf531237f6d
原文节选
第二十五条（节选）　市人民代表大会有关的专门委员会或者常务委员会工作机构牵头起草地方性法规草案的，市人民政府有关部门应当参与配合。
条件义务
-/
def check_27c17fb32b75_25 : Clause := .duty "市人民代表大会有关的专门委员会或者常务委员会工作机构牵头起草地方性法规草案的" "市人民政府有关部门" "参与配合"
theorem rule_27c17fb32b75_25 (f : Key → Fact) :
    evaluate check_27c17fb32b75_25 f = .opposed ↔ Opposed check_27c17fb32b75_25 f :=
  opposed_iff _ _
example : probes check_27c17fb32b75_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泸州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf531237f6d
原文节选
第二十八条（节选）　地方性法规草案涉及改革发展稳定大局、关系人民群众切身利益且拟减损其权利或者增加其义务的，应当开展社会稳定风险评估。
条件义务
-/
def check_27c17fb32b75_28 : Clause := .duty "地方性法规草案涉及改革发展稳定大局、关系人民群众切身利益且拟减损其权利或者增加其义务的" "" "开展社会稳定风险评估"
theorem rule_27c17fb32b75_28 (f : Key → Fact) :
    evaluate check_27c17fb32b75_28 f = .opposed ↔ Opposed check_27c17fb32b75_28 f :=
  opposed_iff _ _
example : probes check_27c17fb32b75_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泸州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf531237f6d
原文节选
第三十一条（节选）　不列入会议议程的，应当向提案人说明。
条件义务
-/
def check_27c17fb32b75_31 : Clause := .duty "不列入会议议程的" "" "向提案人说明"
theorem rule_27c17fb32b75_31 (f : Key → Fact) :
    evaluate check_27c17fb32b75_31 f = .opposed ↔ Opposed check_27c17fb32b75_31 f :=
  opposed_iff _ _
example : probes check_27c17fb32b75_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泸州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf531237f6d
原文节选
第四十一条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_27c17fb32b75_41 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_27c17fb32b75_41 (f : Key → Fact) :
    evaluate check_27c17fb32b75_41 f = .opposed ↔ Opposed check_27c17fb32b75_41 f :=
  opposed_iff _ _
example : probes check_27c17fb32b75_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泸州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf531237f6d
原文节选
第五十条（节选）　对有关的专门委员会的重要审议意见没有采纳的，应当向有关的专门委员会反馈。
条件义务
-/
def check_27c17fb32b75_50 : Clause := .duty "对有关的专门委员会的重要审议意见没有采纳的" "" "向有关的专门委员会反馈"
theorem rule_27c17fb32b75_50 (f : Key → Fact) :
    evaluate check_27c17fb32b75_50 f = .opposed ↔ Opposed check_27c17fb32b75_50 f :=
  opposed_iff _ _
example : probes check_27c17fb32b75_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泸州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf531237f6d
原文节选
第八十条（节选）　本市有关国家机关未能在期限内作出配套的具体规定的，应当向市人民代表大会常务委员会说明情况。
条件义务
-/
def check_27c17fb32b75_80 : Clause := .duty "本市有关国家机关未能在期限内作出配套的具体规定的" "" "向市人民代表大会常务委员会说明情况"
theorem rule_27c17fb32b75_80 (f : Key → Fact) :
    evaluate check_27c17fb32b75_80 f = .opposed ↔ Opposed check_27c17fb32b75_80 f :=
  opposed_iff _ _
example : probes check_27c17fb32b75_80 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泸州市加强基层社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191dee5c95a1b64
原文节选
第十六条（节选）　情况紧急的，应当立即向相关主管部门（单位）报告。
条件义务
-/
def check_d6dd2227706e_16 : Clause := .duty "情况紧急的" "" "立即向相关主管部门（单位）报告"
theorem rule_d6dd2227706e_16 (f : Key → Fact) :
    evaluate check_d6dd2227706e_16 f = .opposed ↔ Opposed check_d6dd2227706e_16 f :=
  opposed_iff _ _
example : probes check_d6dd2227706e_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泸州市历史风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dda8a324c1dd8
原文节选
第二十三条（节选）　因预先保护对有关单位或者个人的合法权益造成损失的，县（区）人民政府应当依法给予补偿。
条件义务
-/
def check_05671ee0ffd9_23 : Clause := .duty "因预先保护对有关单位或者个人的合法权益造成损失的" "县（区）人民政府" "依法给予补偿"
theorem rule_05671ee0ffd9_23 (f : Key → Fact) :
    evaluate check_05671ee0ffd9_23 f = .opposed ↔ Opposed check_05671ee0ffd9_23 f :=
  opposed_iff _ _
example : probes check_05671ee0ffd9_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泸州市历史风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dda8a324c1dd8
原文节选
第二十四条（节选）　调查未完成的，不得拆除征收范围内的建（构）筑物。
条件禁止
-/
def check_05671ee0ffd9_24 : Clause := .ban "调查未完成的" "" "拆除征收范围内的建（构）筑物"
theorem rule_05671ee0ffd9_24 (f : Key → Fact) :
    evaluate check_05671ee0ffd9_24 f = .opposed ↔ Opposed check_05671ee0ffd9_24 f :=
  opposed_iff _ _
example : probes check_05671ee0ffd9_24 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《泸州市历史风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dda8a324c1dd8
原文节选
第三十九条（节选）　对历史风貌建筑进行外部修缮装饰、添加设施以及改变建筑的结构或者使用性质的，保护责任人应当按照保护图则向县（区）人民政府相关主管部门申请办理手续。
条件义务
-/
def check_05671ee0ffd9_39 : Clause := .duty "对历史风貌建筑进行外部修缮装饰、添加设施以及改变建筑的结构或者使用性质的" "保护责任人" "按照保护图则向县（区）人民政府相关主管部门申请办理手续"
theorem rule_05671ee0ffd9_39 (f : Key → Fact) :
    evaluate check_05671ee0ffd9_39 f = .opposed ↔ Opposed check_05671ee0ffd9_39 f :=
  opposed_iff _ _
example : probes check_05671ee0ffd9_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泸州市历史风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dda8a324c1dd8
原文节选
第五十条（节选）　市、县（区）人民政府应当根据保护规划编制历史风貌建筑年度综合整修和保护利用计划，并组织实施。
并列义务
-/
def check_05671ee0ffd9_50 : Clause := .both "市、县（区）人民政府" "根据保护规划编制历史风貌建筑年度综合整修和保护利用计划" "组织实施"
theorem rule_05671ee0ffd9_50 (f : Key → Fact) :
    evaluate check_05671ee0ffd9_50 f = .opposed ↔ Opposed check_05671ee0ffd9_50 f :=
  opposed_iff _ _
example : probes check_05671ee0ffd9_50 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《泸州市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24c488437bbf
原文节选
第八条（节选）　确需修改的，应当按原审批程序报批。
条件义务
-/
def check_1ad7fd2212c1_8 : Clause := .duty "确需修改的" "" "按原审批程序报批"
theorem rule_1ad7fd2212c1_8 (f : Key → Fact) :
    evaluate check_1ad7fd2212c1_8 f = .opposed ↔ Opposed check_1ad7fd2212c1_8 f :=
  opposed_iff _ _
example : probes check_1ad7fd2212c1_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泸州市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24c488437bbf
原文节选
第十条（节选）　农贸市场未按照专项规划和建设规范进行竣工验收或者验收不合格的，不得投入使用。
条件禁止
-/
def check_1ad7fd2212c1_10 : Clause := .ban "农贸市场未按照专项规划和建设规范进行竣工验收或者验收不合格的" "" "投入使用"
theorem rule_1ad7fd2212c1_10 (f : Key → Fact) :
    evaluate check_1ad7fd2212c1_10 f = .opposed ↔ Opposed check_1ad7fd2212c1_10 f :=
  opposed_iff _ _
example : probes check_1ad7fd2212c1_10 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《泸州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0e1646339c
原文节选
第十六条（节选）　设施出现污渍、腐蚀、陈旧、破损的，设置单位应当及时清洗、修复、拆除或者更换。
条件义务
-/
def check_e4c724de63d9_16 : Clause := .duty "设施出现污渍、腐蚀、陈旧、破损的" "设置单位" "及时清洗、修复、拆除或者更换"
theorem rule_e4c724de63d9_16 (f : Key → Fact) :
    evaluate check_e4c724de63d9_16 f = .opposed ↔ Opposed check_e4c724de63d9_16 f :=
  opposed_iff _ _
example : probes check_e4c724de63d9_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泸州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba789a2920aeb
原文节选
第二十三条（节选）　物业服务人未按照规定维护、保养或者故意损坏物业服务区域设施设备的，应当承担修复责任及费用。
条件义务
-/
def check_a28ed77b1bf1_23 : Clause := .duty "物业服务人未按照规定维护、保养或者故意损坏物业服务区域设施设备的" "" "承担修复责任及费用"
theorem rule_a28ed77b1bf1_23 (f : Key → Fact) :
    evaluate check_a28ed77b1bf1_23 f = .opposed ↔ Opposed check_a28ed77b1bf1_23 f :=
  opposed_iff _ _
example : probes check_a28ed77b1bf1_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泸州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba789a2920aeb
原文节选
第二十八条（节选）　业主对公示有异议的，物业服务人或者业主委员会应当及时答复。
条件义务
-/
def check_a28ed77b1bf1_28 : Clause := .duty "业主对公示有异议的" "物业服务人或者业主委员会" "及时答复"
theorem rule_a28ed77b1bf1_28 (f : Key → Fact) :
    evaluate check_a28ed77b1bf1_28 f = .opposed ↔ Opposed check_a28ed77b1bf1_28 f :=
  opposed_iff _ _
example : probes check_a28ed77b1bf1_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泸州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba789a2920aeb
原文节选
第三十条（节选）　县（区）人民政府应当建立健全物业管理违法行为投诉、举报处理制度，并在本行政区域内各物业服务区域显著位置公布相关行政主管部门负责执法事项、联系单位、举报电话。
并列义务
-/
def check_a28ed77b1bf1_30 : Clause := .both "县（区）人民政府" "建立健全物业管理违法行为投诉、举报处理制度" "在本行政区域内各物业服务区域显著位置公布相关行政主管部门负责执法事项、联系单位、举报电话"
theorem rule_a28ed77b1bf1_30 (f : Key → Fact) :
    evaluate check_a28ed77b1bf1_30 f = .opposed ↔ Opposed check_a28ed77b1bf1_30 f :=
  opposed_iff _ _
example : probes check_a28ed77b1bf1_30 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《泸州市白酒历史文化遗产保护和发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166bf01cd9c0a37
原文节选
第十六条（节选）　市、县（区）人民政府文化主管部门应当会同城乡规划管理部门制定具体保护措施，并公告施行。
并列义务
-/
def check_98c468a8704c_16 : Clause := .both "市、县（区）人民政府文化主管部门" "会同城乡规划管理部门制定具体保护措施" "公告施行"
theorem rule_98c468a8704c_16 (f : Key → Fact) :
    evaluate check_98c468a8704c_16 f = .opposed ↔ Opposed check_98c468a8704c_16 f :=
  opposed_iff _ _
example : probes check_98c468a8704c_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《泸州市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15395eb373a38
原文节选
第十二条（节选）　由红色资源使用人申请认定的，应当征得其所有人同意。
条件义务
-/
def check_4236045c0ac9_12 : Clause := .duty "由红色资源使用人申请认定的" "" "征得其所有人同意"
theorem rule_4236045c0ac9_12 (f : Key → Fact) :
    evaluate check_4236045c0ac9_12 f = .opposed ↔ Opposed check_4236045c0ac9_12 f :=
  opposed_iff _ _
example : probes check_4236045c0ac9_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
