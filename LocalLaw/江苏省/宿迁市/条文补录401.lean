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

/- 《宿迁市产业工人服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc5663eda3b3d
原文节选
第十八条（节选）　产业工人参加区域性、行业性职业技能竞赛和劳动竞赛的，企业应当提供便利条件。
条件义务
-/
def check_9dd47e6b6c41_18 : Clause := .duty "产业工人参加区域性、行业性职业技能竞赛和劳动竞赛的" "企业" "提供便利条件"
theorem rule_9dd47e6b6c41_18 (f : Key → Fact) :
    evaluate check_9dd47e6b6c41_18 f = .opposed ↔ Opposed check_9dd47e6b6c41_18 f :=
  opposed_iff _ _
example : probes check_9dd47e6b6c41_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宿迁市产业工人服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc5663eda3b3d
原文节选
第二十三条（节选）　产业工人参加列入紧缺型职业（工种）目录的高级工、技师、高级技师培训并取得职业资格证书或者技能等级证书的，市、县（区）人民政府应当按照规定标准给予补贴。
条件义务
-/
def check_9dd47e6b6c41_23 : Clause := .duty "产业工人参加列入紧缺型职业（工种）目录的高级工、技师、高级技师培训并取得职业资格证书或者技能等级证书的" "市、县（区）人民政府" "按照规定标准给予补贴"
theorem rule_9dd47e6b6c41_23 (f : Key → Fact) :
    evaluate check_9dd47e6b6c41_23 f = .opposed ↔ Opposed check_9dd47e6b6c41_23 f :=
  opposed_iff _ _
example : probes check_9dd47e6b6c41_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宿迁市产业工人服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc5663eda3b3d
原文节选
第二十四条（节选）　市、县（区）人民政府、开发区管理机构应当将高技能产业工人住房需求纳入人才安居工程，并通过配建、租赁、出售、补贴等相结合的方式为高技能产业工人提供住房保障。
并列义务
-/
def check_9dd47e6b6c41_24 : Clause := .both "市、县（区）人民政府、开发区管理机构" "将高技能产业工人住房需求纳入人才安居工程" "通过配建、租赁、出售、补贴等相结合的方式为高技能产业工人提供住房保障"
theorem rule_9dd47e6b6c41_24 (f : Key → Fact) :
    evaluate check_9dd47e6b6c41_24 f = .opposed ↔ Opposed check_9dd47e6b6c41_24 f :=
  opposed_iff _ _
example : probes check_9dd47e6b6c41_24 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宿迁市产业工人服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc5663eda3b3d
原文节选
第二十六条（节选）　企业推广应用其创新成果的，应当依法向产业工人支付报酬。
条件义务
-/
def check_9dd47e6b6c41_26 : Clause := .duty "企业推广应用其创新成果的" "" "依法向产业工人支付报酬"
theorem rule_9dd47e6b6c41_26 (f : Key → Fact) :
    evaluate check_9dd47e6b6c41_26 f = .opposed ↔ Opposed check_9dd47e6b6c41_26 f :=
  opposed_iff _ _
example : probes check_9dd47e6b6c41_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宿迁市产业工人服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc5663eda3b3d
原文节选
第三十六条（节选）　产业工人属于劳务派遣的，劳务派遣单位应当依法保障其合法权益。
条件义务
-/
def check_9dd47e6b6c41_36 : Clause := .duty "产业工人属于劳务派遣的" "劳务派遣单位" "依法保障其合法权益"
theorem rule_9dd47e6b6c41_36 (f : Key → Fact) :
    evaluate check_9dd47e6b6c41_36 f = .opposed ↔ Opposed check_9dd47e6b6c41_36 f :=
  opposed_iff _ _
example : probes check_9dd47e6b6c41_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宿迁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a571755613266
原文节选
第四十二条（节选）　分期开发的新建物业尚未建设物业服务用房的，应当在本期商品房交付使用前提供不低于规划用于物业服务用房面积的房屋作为物业服务临时用房。
条件义务
-/
def check_9df7081475d8_42 : Clause := .duty "分期开发的新建物业尚未建设物业服务用房的" "" "在本期商品房交付使用前提供不低于规划用于物业服务用房面积的房屋作为物业服务临时用房"
theorem rule_9df7081475d8_42 (f : Key → Fact) :
    evaluate check_9df7081475d8_42 f = .opposed ↔ Opposed check_9df7081475d8_42 f :=
  opposed_iff _ _
example : probes check_9df7081475d8_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宿迁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954150da2226ea
原文节选
第六条（节选）　接到举报、投诉的部门和单位应当及时处理，并对举报、投诉人的信息予以保密。
并列义务
-/
def check_c80d78761488_6 : Clause := .both "接到举报、投诉的部门和单位" "及时处理" "对举报、投诉人的信息予以保密"
theorem rule_c80d78761488_6 (f : Key → Fact) :
    evaluate check_c80d78761488_6 f = .opposed ↔ Opposed check_c80d78761488_6 f :=
  opposed_iff _ _
example : probes check_c80d78761488_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宿迁市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185853d09c6179c
原文节选
第三十四条（节选）　造成农村公路损害或者使农村公路改线的，应当按照不低于该段公路原有技术标准予以修复、改建或者给予相应经济补偿。
条件义务
-/
def check_0bdce701464a_34 : Clause := .duty "造成农村公路损害或者使农村公路改线的" "" "按照不低于该段公路原有技术标准予以修复、改建或者给予相应经济补偿"
theorem rule_0bdce701464a_34 (f : Key → Fact) :
    evaluate check_0bdce701464a_34 f = .opposed ↔ Opposed check_0bdce701464a_34 f :=
  opposed_iff _ _
example : probes check_0bdce701464a_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宿迁市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185853d09c6179c
原文节选
第四十五条（节选）　交通运输、财政、审计等部门应当依法对农村公路资金的使用情况进行监督检查，并按照规定向社会公示。
并列义务
-/
def check_0bdce701464a_45 : Clause := .both "交通运输、财政、审计等部门" "依法对农村公路资金的使用情况进行监督检查" "按照规定向社会公示"
theorem rule_0bdce701464a_45 (f : Key → Fact) :
    evaluate check_0bdce701464a_45 f = .opposed ↔ Opposed check_0bdce701464a_45 f :=
  opposed_iff _ _
example : probes check_0bdce701464a_45 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宿迁市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bab2a8e7cdc
原文节选
第十四条（节选）　已建成的农贸市场不符合农贸市场建设规范的，应当按照建设规范进行升级改造。
条件义务
-/
def check_713f456be461_14 : Clause := .duty "已建成的农贸市场不符合农贸市场建设规范的" "" "按照建设规范进行升级改造"
theorem rule_713f456be461_14 (f : Key → Fact) :
    evaluate check_713f456be461_14 f = .opposed ↔ Opposed check_713f456be461_14 f :=
  opposed_iff _ _
example : probes check_713f456be461_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宿迁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61f6bfea5ad9
原文节选
第三十六条（节选）　不列入会议议程的，应当在两个月内向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_293e5007a7be_36 : Clause := .duty "不列入会议议程的" "" "在两个月内向常务委员会会议报告或者向提案人说明"
theorem rule_293e5007a7be_36 (f : Key → Fact) :
    evaluate check_293e5007a7be_36 f = .opposed ↔ Opposed check_293e5007a7be_36 f :=
  opposed_iff _ _
example : probes check_293e5007a7be_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宿迁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61f6bfea5ad9
原文节选
第四十五条（节选）　对有关专门委员会或者常务委员会工作机构的重要意见没有采纳的，应当及时反馈。
条件义务
-/
def check_293e5007a7be_45 : Clause := .duty "对有关专门委员会或者常务委员会工作机构的重要意见没有采纳的" "" "及时反馈"
theorem rule_293e5007a7be_45 (f : Key → Fact) :
    evaluate check_293e5007a7be_45 f = .opposed ↔ Opposed check_293e5007a7be_45 f :=
  opposed_iff _ _
example : probes check_293e5007a7be_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宿迁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61f6bfea5ad9
原文节选
第七十二条（节选）　有关国家机关未在期限内作出规定的，应当向常务委员会说明情况。
条件义务
-/
def check_293e5007a7be_72 : Clause := .duty "有关国家机关未在期限内作出规定的" "" "向常务委员会说明情况"
theorem rule_293e5007a7be_72 (f : Key → Fact) :
    evaluate check_293e5007a7be_72 f = .opposed ↔ Opposed check_293e5007a7be_72 f :=
  opposed_iff _ _
example : probes check_293e5007a7be_72 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宿迁市古黄河马陵河西民便河水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08509cbd61121
原文节选
第十五条（节选）　从事工业、建筑、餐饮、医疗等活动的企业事业单位和其他生产经营者向城镇污水管网排放污水的，应当依法申请领取污水排入排水管网许可证。
条件义务
-/
def check_5dc8c9ed18b2_15 : Clause := .duty "从事工业、建筑、餐饮、医疗等活动的企业事业单位和其他生产经营者向城镇污水管网排放污水的" "" "依法申请领取污水排入排水管网许可证"
theorem rule_5dc8c9ed18b2_15 (f : Key → Fact) :
    evaluate check_5dc8c9ed18b2_15 f = .opposed ↔ Opposed check_5dc8c9ed18b2_15 f :=
  opposed_iff _ _
example : probes check_5dc8c9ed18b2_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宿迁市城市管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0ac6e9242abb
原文节选
第十三条（节选）　依附既有桥梁规划建设管线的，管线工程建设单位应当征询桥梁主管单位意见。
条件义务
-/
def check_2321b96cf4fd_13 : Clause := .duty "依附既有桥梁规划建设管线的" "管线工程建设单位" "征询桥梁主管单位意见"
theorem rule_2321b96cf4fd_13 (f : Key → Fact) :
    evaluate check_2321b96cf4fd_13 f = .opposed ↔ Opposed check_2321b96cf4fd_13 f :=
  opposed_iff _ _
example : probes check_2321b96cf4fd_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宿迁市城市管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0ac6e9242abb
原文节选
第二十三条（节选）　因管线工程建设需要占用、挖掘城市道路的，应当严格控制城市道路占用、挖掘的总量、规模和施工时间。
条件义务
-/
def check_2321b96cf4fd_23 : Clause := .duty "因管线工程建设需要占用、挖掘城市道路的" "" "严格控制城市道路占用、挖掘的总量、规模和施工时间"
theorem rule_2321b96cf4fd_23 (f : Key → Fact) :
    evaluate check_2321b96cf4fd_23 f = .opposed ↔ Opposed check_2321b96cf4fd_23 f :=
  opposed_iff _ _
example : probes check_2321b96cf4fd_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宿迁市城市绿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4be650593
原文节选
第十三条（节选）　市、县人民政府应当编列永久保护绿地和重点保护绿地名录，并向社会公布。
并列义务
-/
def check_bd5ad874cf01_13 : Clause := .both "市、县人民政府" "编列永久保护绿地和重点保护绿地名录" "向社会公布"
theorem rule_bd5ad874cf01_13 (f : Key → Fact) :
    evaluate check_bd5ad874cf01_13 f = .opposed ↔ Opposed check_bd5ad874cf01_13 f :=
  opposed_iff _ _
example : probes check_bd5ad874cf01_13 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宿迁市城市绿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4be650593
原文节选
第十七条（节选）　因城市规划调整减少绿地的，应当规划增补同等面积的绿地。
条件义务
-/
def check_bd5ad874cf01_17 : Clause := .duty "因城市规划调整减少绿地的" "" "规划增补同等面积的绿地"
theorem rule_bd5ad874cf01_17 (f : Key → Fact) :
    evaluate check_bd5ad874cf01_17 f = .opposed ↔ Opposed check_bd5ad874cf01_17 f :=
  opposed_iff _ _
example : probes check_bd5ad874cf01_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宿迁市城市绿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4be650593
原文节选
第二十条（节选）　养护主体发生变更的，应当办理变更移交手续。
条件义务
-/
def check_bd5ad874cf01_20 : Clause := .duty "养护主体发生变更的" "" "办理变更移交手续"
theorem rule_bd5ad874cf01_20 (f : Key → Fact) :
    evaluate check_bd5ad874cf01_20 f = .opposed ↔ Opposed check_bd5ad874cf01_20 f :=
  opposed_iff _ _
example : probes check_bd5ad874cf01_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宿迁市城市绿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4be650593
原文节选
第三十五条（节选）　建设工程项目用地范围内有树木的，征收部门应当在土地使用权出让或者划拨前会同绿化行政主管部门制定和落实对树木的保护措施。
条件义务
-/
def check_bd5ad874cf01_35 : Clause := .duty "建设工程项目用地范围内有树木的" "征收部门" "在土地使用权出让或者划拨前会同绿化行政主管部门制定和落实对树木的保护措施"
theorem rule_bd5ad874cf01_35 (f : Key → Fact) :
    evaluate check_bd5ad874cf01_35 f = .opposed ↔ Opposed check_bd5ad874cf01_35 f :=
  opposed_iff _ _
example : probes check_bd5ad874cf01_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宿迁市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4d2928a4f3f
原文节选
第十六条（节选）　发现有文物遗存的，应当依法采取措施进行保护和处理。
条件义务
-/
def check_d5a0f0e57234_16 : Clause := .duty "发现有文物遗存的" "" "依法采取措施进行保护和处理"
theorem rule_d5a0f0e57234_16 (f : Key → Fact) :
    evaluate check_d5a0f0e57234_16 f = .opposed ↔ Opposed check_d5a0f0e57234_16 f :=
  opposed_iff _ _
example : probes check_d5a0f0e57234_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宿迁市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801892a1869575318
原文节选
第十七条（节选）　生产经营单位使用劳务派遣等人员从事作业的，应当计入从业人员人数。
条件义务
-/
def check_e7605cb52c4c_17 : Clause := .duty "生产经营单位使用劳务派遣等人员从事作业的" "" "计入从业人员人数"
theorem rule_e7605cb52c4c_17 (f : Key → Fact) :
    evaluate check_e7605cb52c4c_17 f = .opposed ↔ Opposed check_e7605cb52c4c_17 f :=
  opposed_iff _ _
example : probes check_e7605cb52c4c_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宿迁市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801892a1869575318
原文节选
第二十五条（节选）　应急管理部门和有关部门应当通过相关信息系统实现信息共享，并进行监管检查。
并列义务
-/
def check_e7605cb52c4c_25 : Clause := .both "应急管理部门和有关部门" "通过相关信息系统实现信息共享" "进行监管检查"
theorem rule_e7605cb52c4c_25 (f : Key → Fact) :
    evaluate check_e7605cb52c4c_25 f = .opposed ↔ Opposed check_e7605cb52c4c_25 f :=
  opposed_iff _ _
example : probes check_e7605cb52c4c_25 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宿迁市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801892a1869575318
原文节选
第五十二条（节选）　因特殊情况不能及时垫付的，医疗机构不得拒绝救治。
条件禁止
-/
def check_e7605cb52c4c_52 : Clause := .ban "因特殊情况不能及时垫付的" "医疗机构" "拒绝救治"
theorem rule_e7605cb52c4c_52 (f : Key → Fact) :
    evaluate check_e7605cb52c4c_52 f = .opposed ↔ Opposed check_e7605cb52c4c_52 f :=
  opposed_iff _ _
example : probes check_e7605cb52c4c_52 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宿迁市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850a389837c5
原文节选
第十五条（节选）　运输工业危险废物的，应当执行危险废物电子转移联单制度。
条件义务
-/
def check_ba91a7143633_15 : Clause := .duty "运输工业危险废物的" "" "执行危险废物电子转移联单制度"
theorem rule_ba91a7143633_15 (f : Key → Fact) :
    evaluate check_ba91a7143633_15 f = .opposed ↔ Opposed check_ba91a7143633_15 f :=
  opposed_iff _ _
example : probes check_ba91a7143633_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宿迁市旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a68eb341a0771
原文节选
第十四条（节选）　旅游发展规划需要修改的，应当依法报请原批准机关批准。
条件义务
-/
def check_7bd1d74e24e6_14 : Clause := .duty "旅游发展规划需要修改的" "" "依法报请原批准机关批准"
theorem rule_7bd1d74e24e6_14 (f : Key → Fact) :
    evaluate check_7bd1d74e24e6_14 f = .opposed ↔ Opposed check_7bd1d74e24e6_14 f :=
  opposed_iff _ _
example : probes check_7bd1d74e24e6_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宿迁市旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a68eb341a0771
原文节选
第二十五条（节选）　市、县（区）人民政府应当确定本地的旅游形象及其形象标志，并统筹组织宣传推广工作。
并列义务
-/
def check_7bd1d74e24e6_25 : Clause := .both "市、县（区）人民政府" "确定本地的旅游形象及其形象标志" "统筹组织宣传推广工作"
theorem rule_7bd1d74e24e6_25 (f : Key → Fact) :
    evaluate check_7bd1d74e24e6_25 f = .opposed ↔ Opposed check_7bd1d74e24e6_25 f :=
  opposed_iff _ _
example : probes check_7bd1d74e24e6_25 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宿迁市洋河双沟酒产区地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08508c9761103
原文节选
第九条（节选）　酒产区地下水保护规划涉及地下水储备和应急饮用水水源建设的，应当符合国家和省相关规定。
条件义务
-/
def check_ec398fad8ef5_9 : Clause := .duty "酒产区地下水保护规划涉及地下水储备和应急饮用水水源建设的" "" "符合国家和省相关规定"
theorem rule_ec398fad8ef5_9 (f : Key → Fact) :
    evaluate check_ec398fad8ef5_9 f = .opposed ↔ Opposed check_ec398fad8ef5_9 f :=
  opposed_iff _ _
example : probes check_ec398fad8ef5_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宿迁市洋河双沟酒产区地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08508c9761103
原文节选
第十二条（节选）　确需变更的，应当按照规划编制程序报市人民政府批准。
条件义务
-/
def check_ec398fad8ef5_12 : Clause := .duty "确需变更的" "" "按照规划编制程序报市人民政府批准"
theorem rule_ec398fad8ef5_12 (f : Key → Fact) :
    evaluate check_ec398fad8ef5_12 f = .opposed ↔ Opposed check_ec398fad8ef5_12 f :=
  opposed_iff _ _
example : probes check_ec398fad8ef5_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宿迁市洋河双沟酒产区地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08508c9761103
原文节选
第十五条（节选）　未依法取得取水许可证的，不得取用地下水。
条件禁止
-/
def check_ec398fad8ef5_15 : Clause := .ban "未依法取得取水许可证的" "" "取用地下水"
theorem rule_ec398fad8ef5_15 (f : Key → Fact) :
    evaluate check_ec398fad8ef5_15 f = .opposed ↔ Opposed check_ec398fad8ef5_15 f :=
  opposed_iff _ _
example : probes check_ec398fad8ef5_15 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宿迁市海绵城市条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01843632dbe02979
原文节选
第十五条（节选）　设计单位应当按照海绵城市建设技术标准和规范编制海绵城市设计专篇，并对设计质量负责。
并列义务
-/
def check_2e2b94654fd9_15 : Clause := .both "设计单位" "按照海绵城市建设技术标准和规范编制海绵城市设计专篇" "对设计质量负责"
theorem rule_2e2b94654fd9_15 (f : Key → Fact) :
    evaluate check_2e2b94654fd9_15 f = .opposed ↔ Opposed check_2e2b94654fd9_15 f :=
  opposed_iff _ _
example : probes check_2e2b94654fd9_15 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宿迁市海绵城市条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01843632dbe02979
原文节选
第十九条（节选）　建设项目的海绵城市设施未经验收或者验收不合格的，不得交付使用。
条件禁止
-/
def check_2e2b94654fd9_19 : Clause := .ban "建设项目的海绵城市设施未经验收或者验收不合格的" "" "交付使用"
theorem rule_2e2b94654fd9_19 (f : Key → Fact) :
    evaluate check_2e2b94654fd9_19 f = .opposed ↔ Opposed check_2e2b94654fd9_19 f :=
  opposed_iff _ _
example : probes check_2e2b94654fd9_19 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宿迁市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739ad4d70456
原文节选
第十三条（节选）　微型消防站的建设管理单位应当为队员购买人身意外伤害保险，并为其履行消防工作职责提供必要保障。
并列义务
-/
def check_f98c956b8467_13 : Clause := .both "微型消防站的建设管理单位" "为队员购买人身意外伤害保险" "为其履行消防工作职责提供必要保障"
theorem rule_f98c956b8467_13 (f : Key → Fact) :
    evaluate check_f98c956b8467_13 f = .opposed ↔ Opposed check_f98c956b8467_13 f :=
  opposed_iff _ _
example : probes check_f98c956b8467_13 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宿迁市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739ad4d70456
原文节选
第四十条（节选）　火灾扑救和应急救援工作需要机关、团体、企业、事业等单位协助的，相关单位应当予以协助。
条件义务
-/
def check_f98c956b8467_40 : Clause := .duty "火灾扑救和应急救援工作需要机关、团体、企业、事业等单位协助的" "相关单位" "予以协助"
theorem rule_f98c956b8467_40 (f : Key → Fact) :
    evaluate check_f98c956b8467_40 f = .opposed ↔ Opposed check_f98c956b8467_40 f :=
  opposed_iff _ _
example : probes check_f98c956b8467_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宿迁市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739ad4d70456
原文节选
第四十三条（节选）　消防监管部门以及乡镇人民政府、街道办事处发现火灾隐患的，应当及时通知相关单位和个人采取措施消除隐患。
条件义务
-/
def check_f98c956b8467_43 : Clause := .duty "消防监管部门以及乡镇人民政府、街道办事处发现火灾隐患的" "" "及时通知相关单位和个人采取措施消除隐患"
theorem rule_f98c956b8467_43 (f : Key → Fact) :
    evaluate check_f98c956b8467_43 f = .opposed ↔ Opposed check_f98c956b8467_43 f :=
  opposed_iff _ _
example : probes check_f98c956b8467_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宿迁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0850aa9302b27
原文节选
第十三条（节选）　自然资源和规划部门应当将需要配套建设的生活垃圾分类收集设施纳入建设工程设计方案审查内容，并征求城市管理部门意见。
并列义务
-/
def check_3d363891cc18_13 : Clause := .both "自然资源和规划部门" "将需要配套建设的生活垃圾分类收集设施纳入建设工程设计方案审查内容" "征求城市管理部门意见"
theorem rule_3d363891cc18_13 (f : Key → Fact) :
    evaluate check_3d363891cc18_13 f = .opposed ↔ Opposed check_3d363891cc18_13 f :=
  opposed_iff _ _
example : probes check_3d363891cc18_13 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宿迁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0850aa9302b27
原文节选
第三十条（节选）　管理责任人发现收集、运输单位作业不符合分类收集、运输要求的，应当及时报告城市管理部门处理。
条件义务
-/
def check_3d363891cc18_30 : Clause := .duty "管理责任人发现收集、运输单位作业不符合分类收集、运输要求的" "" "及时报告城市管理部门处理"
theorem rule_3d363891cc18_30 (f : Key → Fact) :
    evaluate check_3d363891cc18_30 f = .opposed ↔ Opposed check_3d363891cc18_30 f :=
  opposed_iff _ _
example : probes check_3d363891cc18_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宿迁市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0acaf98929ad
原文节选
第十四条（节选）　对具体事项是否纳入目录管理存在较大分歧意见的，市社会信用综合管理部门应当会同行业领域信用管理部门组织评估、听取意见。
条件义务
-/
def check_5079ded6f420_14 : Clause := .duty "对具体事项是否纳入目录管理存在较大分歧意见的" "市社会信用综合管理部门" "会同行业领域信用管理部门组织评估、听取意见"
theorem rule_5079ded6f420_14 (f : Key → Fact) :
    evaluate check_5079ded6f420_14 f = .opposed ↔ Opposed check_5079ded6f420_14 f :=
  opposed_iff _ _
example : probes check_5079ded6f420_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宿迁市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0acaf98929ad
原文节选
第三十一条（节选）　法人和非法人组织被列入严重失信主体名单的，行业领域信用管理部门应当在负有责任的法定代表人、主要负责人、实际控制人和其他直接责任人的个人信用档案中同步标注。
条件义务
-/
def check_5079ded6f420_31 : Clause := .duty "法人和非法人组织被列入严重失信主体名单的" "行业领域信用管理部门" "在负有责任的法定代表人、主要负责人、实际控制人和其他直接责任人的个人信用档案中同步标注"
theorem rule_5079ded6f420_31 (f : Key → Fact) :
    evaluate check_5079ded6f420_31 f = .opposed ↔ Opposed check_5079ded6f420_31 f :=
  opposed_iff _ _
example : probes check_5079ded6f420_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宿迁市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0acaf98929ad
原文节选
第四十二条（节选）　公共信用信息存在错误、遗漏或者侵犯信用主体商业秘密、个人隐私等合法权益的，应当及时予以更正、删除。
条件义务
-/
def check_5079ded6f420_42 : Clause := .duty "公共信用信息存在错误、遗漏或者侵犯信用主体商业秘密、个人隐私等合法权益的" "" "及时予以更正、删除"
theorem rule_5079ded6f420_42 (f : Key → Fact) :
    evaluate check_5079ded6f420_42 f = .opposed ↔ Opposed check_5079ded6f420_42 f :=
  opposed_iff _ _
example : probes check_5079ded6f420_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宿迁市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0acaf98929ad
原文节选
第四十四条（节选）　公共信用信息超过披露期限仍继续披露的或者不符合严重失信主体名单的认定条件而被列入或者未被移出的，应当按照国家和省有关规定及时处理。
条件义务
-/
def check_5079ded6f420_44 : Clause := .duty "公共信用信息超过披露期限仍继续披露的或者不符合严重失信主体名单的认定条件而被列入或者未被移出的" "" "按照国家和省有关规定及时处理"
theorem rule_5079ded6f420_44 (f : Key → Fact) :
    evaluate check_5079ded6f420_44 f = .opposed ↔ Opposed check_5079ded6f420_44 f :=
  opposed_iff _ _
example : probes check_5079ded6f420_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宿迁市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0acaf98929ad
原文节选
第四十六条（节选）　符合信用修复相关规定的，行业领域信用管理部门应当作出修复决定并将修复决定文件推送到公共信用信息工作机构。
条件义务
-/
def check_5079ded6f420_46 : Clause := .duty "符合信用修复相关规定的" "行业领域信用管理部门" "作出修复决定并将修复决定文件推送到公共信用信息工作机构"
theorem rule_5079ded6f420_46 (f : Key → Fact) :
    evaluate check_5079ded6f420_46 f = .opposed ↔ Opposed check_5079ded6f420_46 f :=
  opposed_iff _ _
example : probes check_5079ded6f420_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宿迁市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0acaf98929ad
原文节选
第四十八条（节选）　社会信用主体向公共信用信息工作机构、行业领域信用管理部门申请删除其受到表彰奖励、参加志愿服务和进行慈善捐赠等信息的，公共信用信息工作机构、行业领域信用管理部门应当删除该信息。
条件义务
-/
def check_5079ded6f420_48 : Clause := .duty "社会信用主体向公共信用信息工作机构、行业领域信用管理部门申请删除其受到表彰奖励、参加志愿服务和进行慈善捐赠等信息的" "公共信用信息工作机构、行业领域信用管理部门" "删除该信息"
theorem rule_5079ded6f420_48 (f : Key → Fact) :
    evaluate check_5079ded6f420_48 f = .opposed ↔ Opposed check_5079ded6f420_48 f :=
  opposed_iff _ _
example : probes check_5079ded6f420_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宿迁市窨井盖安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a571236992287
原文节选
第十一条（节选）　已建成的窨井盖不符合前两款规定的，相关行业主管部门应当督促窨井盖维护管理责任主体纳入更新、改造计划。
条件义务
-/
def check_80136d626bf8_11 : Clause := .duty "已建成的窨井盖不符合前两款规定的" "相关行业主管部门" "督促窨井盖维护管理责任主体纳入更新、改造计划"
theorem rule_80136d626bf8_11 (f : Key → Fact) :
    evaluate check_80136d626bf8_11 f = .opposed ↔ Opposed check_80136d626bf8_11 f :=
  opposed_iff _ _
example : probes check_80136d626bf8_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
