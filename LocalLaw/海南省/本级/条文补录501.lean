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

/- 《海南热带雨林国家公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c46d9a78b6aa6
原文节选
第十一条（节选）　施工结束后，建设单位、施工单位应当及时清理场地。
阶段义务
-/
def check_498efbd5e64d_11 : Clause := .duty "施工结束后" "建设单位、施工单位" "及时清理场地"
theorem rule_498efbd5e64d_11 (f : Key → Fact) :
    evaluate check_498efbd5e64d_11 f = .opposed ↔ Opposed check_498efbd5e64d_11 f :=
  opposed_iff _ _
example : probes check_498efbd5e64d_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806eaab48a8
原文节选
第十九条（节选）　主办单位答复代表时，应当向代表说明协办单位的处理意见。
阶段义务
-/
def check_a51730f02f87_19 : Clause := .duty "主办单位答复代表时" "" "向代表说明协办单位的处理意见"
theorem rule_a51730f02f87_19 (f : Key → Fact) :
    evaluate check_a51730f02f87_19 f = .opposed ↔ Opposed check_a51730f02f87_19 f :=
  opposed_iff _ _
example : probes check_a51730f02f87_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省人民代表大会常务委员会人事任免规定》
https://flk.npc.gov.cn/detail?id=ff80818182258144018272bdd3a571e9
原文节选
第二十条（节选）　省人大常委会通过国家机关工作人员的任免后，应当予以公布并发文通知有关机关。
阶段义务
-/
def check_172da9795a45_20 : Clause := .duty "省人大常委会通过国家机关工作人员的任免后" "" "予以公布并发文通知有关机关"
theorem rule_172da9795a45_20 (f : Key → Fact) :
    evaluate check_172da9795a45_20 f = .opposed ↔ Opposed check_172da9795a45_20 f :=
  opposed_iff _ _
example : probes check_172da9795a45_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865ae9f2488
原文节选
第十条（节选）　在依法表决后，应当自觉服从表决结果。
阶段义务
-/
def check_b046d4df3410_10 : Clause := .duty "在依法表决后" "" "自觉服从表决结果"
theorem rule_b046d4df3410_10 (f : Key → Fact) :
    evaluate check_b046d4df3410_10 f = .opposed ↔ Opposed check_b046d4df3410_10 f :=
  opposed_iff _ _
example : probes check_b046d4df3410_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018272b5cc045921
原文节选
第七条（节选）　有关国家机关制定涉及企业和企业经营者重大权益的地方性法规、政府规章和其他规范性文件时，应当征求工商业联合会（总商会）、企业联合会（企业家协会）和其他行业协会的意见和建议。
阶段义务
-/
def check_a1b660aa61e4_7 : Clause := .duty "有关国家机关制定涉及企业和企业经营者重大权益的地方性法规、政府规章和其他规范性文件时" "" "征求工商业联合会（总商会）、企业联合会（企业家协会）和其他行业协会的意见和建议"
theorem rule_a1b660aa61e4_7 (f : Key → Fact) :
    evaluate check_a1b660aa61e4_7 f = .opposed ↔ Opposed check_a1b660aa61e4_7 f :=
  opposed_iff _ _
example : probes check_a1b660aa61e4_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280510c446b9
原文节选
第二十一条（节选）　职工代表出现缺额时，原选举单位应当按照规定的条件和程序及时补选。
阶段义务
-/
def check_3d9a3046d31d_21 : Clause := .duty "职工代表出现缺额时" "原选举单位" "按照规定的条件和程序及时补选"
theorem rule_3d9a3046d31d_21 (f : Key → Fact) :
    evaluate check_3d9a3046d31d_21 f = .opposed ↔ Opposed check_3d9a3046d31d_21 f :=
  opposed_iff _ _
example : probes check_3d9a3046d31d_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280081b941d9
原文节选
第四十条（节选）　公路管理机构在巡查中发现交通事故时，应当及时向公安机关交通管理部门通报。
阶段义务
-/
def check_d41770e9370c_40 : Clause := .duty "公路管理机构在巡查中发现交通事故时" "" "及时向公安机关交通管理部门通报"
theorem rule_d41770e9370c_40 (f : Key → Fact) :
    evaluate check_d41770e9370c_40 f = .opposed ↔ Opposed check_d41770e9370c_40 f :=
  opposed_iff _ _
example : probes check_d41770e9370c_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc60ad8354ea1
原文节选
第十八条（节选）　抢险救灾结束后，调集农业机械的人民政府应当给予机主适当补偿。
阶段义务
-/
def check_3f7d5215997a_18 : Clause := .duty "抢险救灾结束后" "调集农业机械的人民政府" "给予机主适当补偿"
theorem rule_3f7d5215997a_18 (f : Key → Fact) :
    evaluate check_3f7d5215997a_18 f = .opposed ↔ Opposed check_3f7d5215997a_18 f :=
  opposed_iff _ _
example : probes check_3f7d5215997a_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc60ad8354ea1
原文节选
第二十三条（节选）　未取得驾驶证或者驾驶证被依法吊销、暂扣期间，不得驾驶操作拖拉机、联合收割机。
阶段禁止
-/
def check_3f7d5215997a_23 : Clause := .ban "未取得驾驶证或者驾驶证被依法吊销、暂扣期间" "" "驾驶操作拖拉机、联合收割机"
theorem rule_3f7d5215997a_23 (f : Key → Fact) :
    evaluate check_3f7d5215997a_23 f = .opposed ↔ Opposed check_3f7d5215997a_23 f :=
  opposed_iff _ _
example : probes check_3f7d5215997a_23 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《海南省制定与批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d58101d6259b7
原文节选
第四十二条（节选）　法制委员会、有关专门委员会和常委会工作机构审议、审查地方性法规案时，应当听取各方面的意见。
阶段义务
-/
def check_f96c7ddec92d_42 : Clause := .duty "法制委员会、有关专门委员会和常委会工作机构审议、审查地方性法规案时" "" "听取各方面的意见"
theorem rule_f96c7ddec92d_42 (f : Key → Fact) :
    evaluate check_f96c7ddec92d_42 f = .opposed ↔ Opposed check_f96c7ddec92d_42 f :=
  opposed_iff _ _
example : probes check_f96c7ddec92d_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省制定与批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d58101d6259b7
原文节选
第五十三条（节选）　提出海南经济特区法规案、海南自由贸易港法规案时，应当对变通法律、行政法规的情况以及制度创新的情况作出说明。
阶段义务
-/
def check_f96c7ddec92d_53 : Clause := .duty "提出海南经济特区法规案、海南自由贸易港法规案时" "" "对变通法律、行政法规的情况以及制度创新的情况作出说明"
theorem rule_f96c7ddec92d_53 (f : Key → Fact) :
    evaluate check_f96c7ddec92d_53 f = .opposed ↔ Opposed check_f96c7ddec92d_53 f :=
  opposed_iff _ _
example : probes check_f96c7ddec92d_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省制定与批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d58101d6259b7
原文节选
第五十六条（节选）　设区的市和民族自治地方的人民代表大会常务委员会编制立法规划、立法计划时，应当征求省人大常委会法制工作机构的意见。
阶段义务
-/
def check_f96c7ddec92d_56 : Clause := .duty "设区的市和民族自治地方的人民代表大会常务委员会编制立法规划、立法计划时" "" "征求省人大常委会法制工作机构的意见"
theorem rule_f96c7ddec92d_56 (f : Key → Fact) :
    evaluate check_f96c7ddec92d_56 f = .opposed ↔ Opposed check_f96c7ddec92d_56 f :=
  opposed_iff _ _
example : probes check_f96c7ddec92d_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省华侨捐赠公益事业若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f623cb3674
原文节选
第八条（节选）　受赠人与捐赠人就工程项目的有关事项作出约定后，不得强求捐赠人追加捐赠款项。
阶段禁止
-/
def check_cd9f468901c0_8 : Clause := .ban "受赠人与捐赠人就工程项目的有关事项作出约定后" "" "强求捐赠人追加捐赠款项"
theorem rule_cd9f468901c0_8 (f : Key → Fact) :
    evaluate check_cd9f468901c0_8 f = .opposed ↔ Opposed check_cd9f468901c0_8 f :=
  opposed_iff _ _
example : probes check_cd9f468901c0_8 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《海南省各级人民代表大会及其常务委员会审查监督预算条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0085418054a5
原文节选
第六条（节选）　县级以上人民政府在出台事关本行政区域内经济社会发展全局、涉及人民群众切身利益的重大财税政策前，应当向本级人大常委会报告。
阶段义务
-/
def check_3becb9c2f46d_6 : Clause := .duty "县级以上人民政府在出台事关本行政区域内经济社会发展全局、涉及人民群众切身利益的重大财税政策前" "" "向本级人大常委会报告"
theorem rule_3becb9c2f46d_6 (f : Key → Fact) :
    evaluate check_3becb9c2f46d_6 f = .opposed ↔ Opposed check_3becb9c2f46d_6 f :=
  opposed_iff _ _
example : probes check_3becb9c2f46d_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省土地权属确定与争议处理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a405aac23712
原文节选
第三十条（节选）　对未颁发过权属证书的土地进行确权时，自然资源和规划主管部门应当实地核定土地权属界线。
阶段义务
-/
def check_21ef2179a007_30 : Clause := .duty "对未颁发过权属证书的土地进行确权时" "自然资源和规划主管部门" "实地核定土地权属界线"
theorem rule_21ef2179a007_30 (f : Key → Fact) :
    evaluate check_21ef2179a007_30 f = .opposed ↔ Opposed check_21ef2179a007_30 f :=
  opposed_iff _ _
example : probes check_21ef2179a007_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d35fb439b
原文节选
第十一条（节选）　城市主要道路两侧的建筑物前，应当选用透景围墙、栅栏或者绿篱、花坛、草坪等作为分界。
阶段义务
-/
def check_062b51c15ee9_11 : Clause := .duty "城市主要道路两侧的建筑物前" "" "选用透景围墙、栅栏或者绿篱、花坛、草坪等作为分界"
theorem rule_062b51c15ee9_11 (f : Key → Fact) :
    evaluate check_062b51c15ee9_11 f = .opposed ↔ Opposed check_062b51c15ee9_11 f :=
  opposed_iff _ _
example : probes check_062b51c15ee9_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e7ef3c73b34a4
原文节选
第十二条（节选）　规划行政主管部门在编制控制性详细规划时，应当会同同级园林绿化主管部门在公园绿地周边划定一定范围的控制区。
阶段义务
-/
def check_aeadc4615c3a_12 : Clause := .duty "规划行政主管部门在编制控制性详细规划时" "" "会同同级园林绿化主管部门在公园绿地周边划定一定范围的控制区"
theorem rule_aeadc4615c3a_12 (f : Key → Fact) :
    evaluate check_aeadc4615c3a_12 f = .opposed ↔ Opposed check_aeadc4615c3a_12 f :=
  opposed_iff _ _
example : probes check_aeadc4615c3a_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e7ef3c73b34a4
原文节选
第十五条（节选）　建设工程项目竣工验收时，应当不低于确定的绿地率。
阶段义务
-/
def check_aeadc4615c3a_15 : Clause := .duty "建设工程项目竣工验收时" "" "不低于确定的绿地率"
theorem rule_aeadc4615c3a_15 (f : Key → Fact) :
    evaluate check_aeadc4615c3a_15 f = .opposed ↔ Opposed check_aeadc4615c3a_15 f :=
  opposed_iff _ _
example : probes check_aeadc4615c3a_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e7ef3c73b34a4
原文节选
第二十五条（节选）　临时占用期满后，占用单位应当及时清场退地并恢复原状。
阶段义务
-/
def check_aeadc4615c3a_25 : Clause := .duty "临时占用期满后" "占用单位" "及时清场退地并恢复原状"
theorem rule_aeadc4615c3a_25 (f : Key → Fact) :
    evaluate check_aeadc4615c3a_25 f = .opposed ↔ Opposed check_aeadc4615c3a_25 f :=
  opposed_iff _ _
example : probes check_aeadc4615c3a_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017330f6deb00ba9
原文节选
第三十三条（节选）　和解、调解过程中，化解纠纷单位和组织应当为残疾当事人提供手语、盲文等辅助服务。
阶段义务
-/
def check_efdd6ec6e3bf_33 : Clause := .duty "和解、调解过程中" "化解纠纷单位和组织" "为残疾当事人提供手语、盲文等辅助服务"
theorem rule_efdd6ec6e3bf_33 (f : Key → Fact) :
    evaluate check_efdd6ec6e3bf_33 f = .opposed ↔ Opposed check_efdd6ec6e3bf_33 f :=
  opposed_iff _ _
example : probes check_efdd6ec6e3bf_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f6dbf72e6
原文节选
第二十条（节选）　人民调解委员会确定调解时间和调解场所后，应当提前通知各方当事人及其代理人。
阶段义务
-/
def check_78e0ec4873ab_20 : Clause := .duty "人民调解委员会确定调解时间和调解场所后" "" "提前通知各方当事人及其代理人"
theorem rule_78e0ec4873ab_20 (f : Key → Fact) :
    evaluate check_78e0ec4873ab_20 f = .opposed ↔ Opposed check_78e0ec4873ab_20 f :=
  opposed_iff _ _
example : probes check_78e0ec4873ab_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd05fd3e07
原文节选
第三十三条（节选）　开展专题询问时，人大常委会办事机构应当将询问的内容和要求事先通知有关机关。
阶段义务
-/
def check_2bb9efee1002_33 : Clause := .duty "开展专题询问时" "人大常委会办事机构" "将询问的内容和要求事先通知有关机关"
theorem rule_2bb9efee1002_33 (f : Key → Fact) :
    evaluate check_2bb9efee1002_33 f = .opposed ↔ Opposed check_2bb9efee1002_33 f :=
  opposed_iff _ _
example : probes check_2bb9efee1002_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be8b748454259
原文节选
第二十七条（节选）　劳动者进行失业登记时，应当如实提供身份证件、就业经历等相关信息。
阶段义务
-/
def check_b63f335a2243_27 : Clause := .duty "劳动者进行失业登记时" "" "如实提供身份证件、就业经历等相关信息"
theorem rule_b63f335a2243_27 (f : Key → Fact) :
    evaluate check_b63f335a2243_27 f = .opposed ↔ Opposed check_b63f335a2243_27 f :=
  opposed_iff _ _
example : probes check_b63f335a2243_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省实施《中华人民共和国政府采购法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efbb4b2f8b
原文节选
第十三条（节选）　负有编制部门预算职责的部门在编制年度部门财政预算时，应当在预算中列出该财政年度政府采购的项目及资金。
阶段义务
-/
def check_fcd4a79e07d1_13 : Clause := .duty "负有编制部门预算职责的部门在编制年度部门财政预算时" "" "在预算中列出该财政年度政府采购的项目及资金"
theorem rule_fcd4a79e07d1_13 (f : Key → Fact) :
    evaluate check_fcd4a79e07d1_13 f = .opposed ↔ Opposed check_fcd4a79e07d1_13 f :=
  opposed_iff _ _
example : probes check_fcd4a79e07d1_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181841ce5d401841de4fa56039f
原文节选
第九条（节选）　准备结婚的男女双方在结婚登记前，应当到当地婚前医学检查单位进行婚前医学检查。
阶段义务
-/
def check_f3c812443516_9 : Clause := .duty "准备结婚的男女双方在结婚登记前" "" "到当地婚前医学检查单位进行婚前医学检查"
theorem rule_f3c812443516_9 (f : Key → Fact) :
    evaluate check_f3c812443516_9 f = .opposed ↔ Opposed check_f3c812443516_9 f :=
  opposed_iff _ _
example : probes check_f3c812443516_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1ec962acc114e
原文节选
第四条（节选）　民族自治地方各级国家机关在配备领导干部时，应当划定一定的比例从实行区域自治的民族和其他少数民族的干部中选拔任用。
阶段义务
-/
def check_682abff5c0bc_4 : Clause := .duty "民族自治地方各级国家机关在配备领导干部时" "" "划定一定的比例从实行区域自治的民族和其他少数民族的干部中选拔任用"
theorem rule_682abff5c0bc_4 (f : Key → Fact) :
    evaluate check_682abff5c0bc_4 f = .opposed ↔ Opposed check_682abff5c0bc_4 f :=
  opposed_iff _ _
example : probes check_682abff5c0bc_4 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1ec962acc114e
原文节选
第二十条（节选）　省人民政府制定国民经济和社会发展规划时，应当对民族自治地方给予照顾。
阶段义务
-/
def check_682abff5c0bc_20 : Clause := .duty "省人民政府制定国民经济和社会发展规划时" "" "对民族自治地方给予照顾"
theorem rule_682abff5c0bc_20 (f : Key → Fact) :
    evaluate check_682abff5c0bc_20 f = .opposed ↔ Opposed check_682abff5c0bc_20 f :=
  opposed_iff _ _
example : probes check_682abff5c0bc_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee20c92dea
原文节选
第二十四条（节选）　经营者按照规定或者约定履行义务时，不得故意拖延或者无理拒绝。
阶段禁止
-/
def check_f748abf5ed92_24 : Clause := .ban "经营者按照规定或者约定履行义务时" "" "故意拖延或者无理拒绝"
theorem rule_f748abf5ed92_24 (f : Key → Fact) :
    evaluate check_f748abf5ed92_24 f = .opposed ↔ Opposed check_f748abf5ed92_24 f :=
  opposed_iff _ _
example : probes check_f748abf5ed92_24 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《海南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44a5f3461
原文节选
第三十六条（节选）　未经批准，任何单位和个人不得组织、参与道路赛车。
批准或同意等前提
-/
def check_e83476478a4d_36 : Clause := .ban "未经批准" "任何单位和个人" "组织、参与道路赛车"
theorem rule_e83476478a4d_36 (f : Key → Fact) :
    evaluate check_e83476478a4d_36 f = .opposed ↔ Opposed check_e83476478a4d_36 f :=
  opposed_iff _ _
example : probes check_e83476478a4d_36 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《海南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811c69d5249
原文节选
第二十七条（节选）　征兵工作人员向有关单位或者个人了解应征公民情况时，有关单位、个人必须如实提供。
阶段义务
-/
def check_01ae8465a5f7_27 : Clause := .duty "征兵工作人员向有关单位或者个人了解应征公民情况时" "有关单位、个人" "如实提供"
theorem rule_01ae8465a5f7_27 (f : Key → Fact) :
    evaluate check_01ae8465a5f7_27 f = .opposed ↔ Opposed check_01ae8465a5f7_27 f :=
  opposed_iff _ _
example : probes check_01ae8465a5f7_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa57d63b1e
原文节选
第二十条（节选）　志愿服务活动的组织者安排志愿者从事有安全风险的志愿服务活动时，应当为志愿者办理相应的保险。
阶段义务
-/
def check_6f1dcee04ca7_20 : Clause := .duty "志愿服务活动的组织者安排志愿者从事有安全风险的志愿服务活动时" "" "为志愿者办理相应的保险"
theorem rule_6f1dcee04ca7_20 (f : Key → Fact) :
    evaluate check_6f1dcee04ca7_20 f = .opposed ↔ Opposed check_6f1dcee04ca7_20 f :=
  opposed_iff _ _
example : probes check_6f1dcee04ca7_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省散居少数民族权益保障规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6e2873750
原文节选
第二十条（节选）　国家机关、企事业单位、社会团体在录用、聘用工作人员时，不得以宗教信仰、风俗习惯等理由拒绝录用、聘用少数民族公民。
阶段禁止
-/
def check_3922394558f4_20 : Clause := .ban "国家机关、企事业单位、社会团体在录用、聘用工作人员时" "" "以宗教信仰、风俗习惯等理由拒绝录用、聘用少数民族公民"
theorem rule_3922394558f4_20 (f : Key → Fact) :
    evaluate check_3922394558f4_20 f = .opposed ↔ Opposed check_3922394558f4_20 f :=
  opposed_iff _ _
example : probes check_3922394558f4_20 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《海南省旅游景区管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f424633435
原文节选
第三十三条（节选）　旅游景区出售门票时，不得收取法律、法规明确规定之外的其他任何费用。
阶段禁止
-/
def check_1b2cdf90fd3b_33 : Clause := .ban "旅游景区出售门票时" "" "收取法律、法规明确规定之外的其他任何费用"
theorem rule_1b2cdf90fd3b_33 (f : Key → Fact) :
    evaluate check_1b2cdf90fd3b_33 f = .opposed ↔ Opposed check_1b2cdf90fd3b_33 f :=
  opposed_iff _ _
example : probes check_1b2cdf90fd3b_33 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《海南省查处违法建筑若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805e6604794
原文节选
第十二条（节选）　实施查封施工现场时，应当通知当事人清理有关工具、物品。
阶段义务
-/
def check_6d3e15d1f6f2_12 : Clause := .duty "实施查封施工现场时" "" "通知当事人清理有关工具、物品"
theorem rule_6d3e15d1f6f2_12 (f : Key → Fact) :
    evaluate check_6d3e15d1f6f2_12 f = .opposed ↔ Opposed check_6d3e15d1f6f2_12 f :=
  opposed_iff _ _
example : probes check_6d3e15d1f6f2_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d56e2c927a1
原文节选
第四十一条（节选）　气象主管机构所属气象台站发布其他气象灾害预警信号时，有关部门及相关人员应当根据实际情况采取必要的应急处置措施。
阶段义务
-/
def check_8dff7c4621df_41 : Clause := .duty "气象主管机构所属气象台站发布其他气象灾害预警信号时" "有关部门及相关人员" "根据实际情况采取必要的应急处置措施"
theorem rule_8dff7c4621df_41 (f : Key → Fact) :
    evaluate check_8dff7c4621df_41 f = .opposed ↔ Opposed check_8dff7c4621df_41 f :=
  opposed_iff _ _
example : probes check_8dff7c4621df_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省沿海边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286909d027af
原文节选
第二十条（节选）　船舶在港、岸停泊期间，应当按照有关规定安排值班人员。
阶段义务
-/
def check_6ac0902661c9_20 : Clause := .duty "船舶在港、岸停泊期间" "" "按照有关规定安排值班人员"
theorem rule_6ac0902661c9_20 (f : Key → Fact) :
    evaluate check_6ac0902661c9_20 f = .opposed ↔ Opposed check_6ac0902661c9_20 f :=
  opposed_iff _ _
example : probes check_6ac0902661c9_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省沿海边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286909d027af
原文节选
第二十四条（节选）　未经有关部门批准，任何单位和个人不得将外国籍（含无国籍）和香港、澳门特别行政区以及台湾地区的船舶引航到非指定的或者未对上述船舶开放的港口、锚地停靠。
批准或同意等前提
-/
def check_6ac0902661c9_24 : Clause := .ban "未经有关部门批准" "任何单位和个人" "将外国籍（含无国籍）和香港、澳门特别行政区以及台湾地区的船舶引航到非指定的或者未对上述船舶开放的港口、锚地停靠"
theorem rule_6ac0902661c9_24 (f : Key → Fact) :
    evaluate check_6ac0902661c9_24 f = .opposed ↔ Opposed check_6ac0902661c9_24 f :=
  opposed_iff _ _
example : probes check_6ac0902661c9_24 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《海南省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128007add41cf
原文节选
第十条（节选）　负责国家工作人员选任工作的机关对拟提拔任用的人员进行考察时，应当将其法律知识水平和执法实绩纳入考察内容。
阶段义务
-/
def check_5f1c1849c1ef_10 : Clause := .duty "负责国家工作人员选任工作的机关对拟提拔任用的人员进行考察时" "" "将其法律知识水平和执法实绩纳入考察内容"
theorem rule_5f1c1849c1ef_10 (f : Key → Fact) :
    evaluate check_5f1c1849c1ef_10 f = .opposed ↔ Opposed check_5f1c1849c1ef_10 f :=
  opposed_iff _ _
example : probes check_5f1c1849c1ef_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c83652a403ea2
原文节选
第七条（节选）　测绘成果提供使用时，提供单位应当对所采用的测绘基准和测绘系统予以说明。
阶段义务
-/
def check_259d9aa9d1dc_7 : Clause := .duty "测绘成果提供使用时" "提供单位" "对所采用的测绘基准和测绘系统予以说明"
theorem rule_259d9aa9d1dc_7 (f : Key → Fact) :
    evaluate check_259d9aa9d1dc_7 f = .opposed ↔ Opposed check_259d9aa9d1dc_7 f :=
  opposed_iff _ _
example : probes check_259d9aa9d1dc_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee30802dff
原文节选
第十三条（节选）　任何单位和个人发现或者获悉船舶、设施、航空器及人员在海上遇险时，应当立即向海上搜救机构或者海事管理机构报告。
阶段义务
-/
def check_40a5c8f5e54a_13 : Clause := .duty "任何单位和个人发现或者获悉船舶、设施、航空器及人员在海上遇险时" "" "立即向海上搜救机构或者海事管理机构报告"
theorem rule_40a5c8f5e54a_13 (f : Key → Fact) :
    evaluate check_40a5c8f5e54a_13 f = .opposed ↔ Opposed check_40a5c8f5e54a_13 f :=
  opposed_iff _ _
example : probes check_40a5c8f5e54a_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee30802dff
原文节选
第十七条（节选）　海上搜救机构收到险情报告后，应当立即对险情进行核实。
阶段义务
-/
def check_40a5c8f5e54a_17 : Clause := .duty "海上搜救机构收到险情报告后" "" "立即对险情进行核实"
theorem rule_40a5c8f5e54a_17 (f : Key → Fact) :
    evaluate check_40a5c8f5e54a_17 f = .opposed ↔ Opposed check_40a5c8f5e54a_17 f :=
  opposed_iff _ _
example : probes check_40a5c8f5e54a_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee30802dff
原文节选
第十九条（节选）　参加搜救行动的船舶、设施、航空器及有关单位、人员抵达现场实施搜救过程中，应当实时报告搜救进展情况、搜救结果和其他有关信息。
阶段义务
-/
def check_40a5c8f5e54a_19 : Clause := .duty "参加搜救行动的船舶、设施、航空器及有关单位、人员抵达现场实施搜救过程中" "" "实时报告搜救进展情况、搜救结果和其他有关信息"
theorem rule_40a5c8f5e54a_19 (f : Key → Fact) :
    evaluate check_40a5c8f5e54a_19 f = .opposed ↔ Opposed check_40a5c8f5e54a_19 f :=
  opposed_iff _ _
example : probes check_40a5c8f5e54a_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee30802dff
原文节选
第二十三条（节选）　未经海上搜救机构同意，参加搜救行动的船舶、设施、航空器及有关单位、人员不得擅自退出搜救行动。
批准或同意等前提
-/
def check_40a5c8f5e54a_23 : Clause := .ban "未经海上搜救机构同意" "参加搜救行动的船舶、设施、航空器及有关单位、人员" "擅自退出搜救行动"
theorem rule_40a5c8f5e54a_23 (f : Key → Fact) :
    evaluate check_40a5c8f5e54a_23 f = .opposed ↔ Opposed check_40a5c8f5e54a_23 f :=
  opposed_iff _ _
example : probes check_40a5c8f5e54a_23 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《海南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193af6a146456ea
原文节选
第二十七条（节选）　燃气燃烧器具安装、维修企业在接到燃气用户报修后，应当在二十四小时内或者在与燃气用户约定的时间内派人维修。
阶段义务
-/
def check_1f668803a248_27 : Clause := .duty "燃气燃烧器具安装、维修企业在接到燃气用户报修后" "" "在二十四小时内或者在与燃气用户约定的时间内派人维修"
theorem rule_1f668803a248_27 (f : Key → Fact) :
    evaluate check_1f668803a248_27 f = .opposed ↔ Opposed check_1f668803a248_27 f :=
  opposed_iff _ _
example : probes check_1f668803a248_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省生态保护红线管理规定》
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a8bc79664369
原文节选
第十二条（节选）　省人民政府自然资源和规划主管部门在具体划定生态保护红线时，应当采取向社会公布划定方案、论证会或者听证会等多种形式听取各方面意见。
阶段义务
-/
def check_5b94af03ea2b_12 : Clause := .duty "省人民政府自然资源和规划主管部门在具体划定生态保护红线时" "" "采取向社会公布划定方案、论证会或者听证会等多种形式听取各方面意见"
theorem rule_5b94af03ea2b_12 (f : Key → Fact) :
    evaluate check_5b94af03ea2b_12 f = .opposed ↔ Opposed check_5b94af03ea2b_12 f :=
  opposed_iff _ _
example : probes check_5b94af03ea2b_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017673bd55e40747
原文节选
第二十条（节选）　水、电、气等管线需要与电信管线交越、平行建设时，应当保持规定的间隔距离。
阶段义务
-/
def check_9cae984094d0_20 : Clause := .duty "水、电、气等管线需要与电信管线交越、平行建设时" "" "保持规定的间隔距离"
theorem rule_9cae984094d0_20 (f : Key → Fact) :
    evaluate check_9cae984094d0_20 f = .opposed ↔ Opposed check_9cae984094d0_20 f :=
  opposed_iff _ _
example : probes check_9cae984094d0_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省电力建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a15328b294c8b
原文节选
第十六条（节选）　施工单位在取得批准后，应当及时将保护方案通知电力设施所有人或者管理人。
阶段义务
-/
def check_b939f600d908_16 : Clause := .duty "施工单位在取得批准后" "" "及时将保护方案通知电力设施所有人或者管理人"
theorem rule_b939f600d908_16 (f : Key → Fact) :
    evaluate check_b939f600d908_16 f = .opposed ↔ Opposed check_b939f600d908_16 f :=
  opposed_iff _ _
example : probes check_b939f600d908_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省电力建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a15328b294c8b
原文节选
第二十五条（节选）　海底电缆所有人对海底电缆进行维修、改造、拆除、废弃时，应当依法办理相关手续并向社会公告。
阶段义务
-/
def check_b939f600d908_25 : Clause := .duty "海底电缆所有人对海底电缆进行维修、改造、拆除、废弃时" "" "依法办理相关手续并向社会公告"
theorem rule_b939f600d908_25 (f : Key → Fact) :
    evaluate check_b939f600d908_25 f = .opposed ↔ Opposed check_b939f600d908_25 f :=
  opposed_iff _ _
example : probes check_b939f600d908_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省电力建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a15328b294c8b
原文节选
第三十三条（节选）　中止供电后，供电企业应当在二十四小时内制作书面窃电处理通知书送达对方。
阶段义务
-/
def check_b939f600d908_33 : Clause := .duty "中止供电后" "供电企业" "在二十四小时内制作书面窃电处理通知书送达对方"
theorem rule_b939f600d908_33 (f : Key → Fact) :
    evaluate check_b939f600d908_33 f = .opposed ↔ Opposed check_b939f600d908_33 f :=
  opposed_iff _ _
example : probes check_b939f600d908_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccc1716115782
原文节选
第十八条（节选）　探矿权人实施勘查前，应当按照有关要求编制勘查工作计划和勘查工作实施方案。
阶段义务
-/
def check_06c0be1e6aae_18 : Clause := .duty "探矿权人实施勘查前" "" "按照有关要求编制勘查工作计划和勘查工作实施方案"
theorem rule_06c0be1e6aae_18 (f : Key → Fact) :
    evaluate check_06c0be1e6aae_18 f = .opposed ↔ Opposed check_06c0be1e6aae_18 f :=
  opposed_iff _ _
example : probes check_06c0be1e6aae_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省税收保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdea0d1276e9b
原文节选
第十四条（节选）　银行及其他金融机构在税务机关依法对纳税人、扣缴义务人实施开立账户情况查询、存款查询、冻结存款或者扣缴税款时，应当予以协助。
阶段义务
-/
def check_4aad6caace83_14 : Clause := .duty "银行及其他金融机构在税务机关依法对纳税人、扣缴义务人实施开立账户情况查询、存款查询、冻结存款或者扣缴税款时" "" "予以协助"
theorem rule_4aad6caace83_14 (f : Key → Fact) :
    evaluate check_4aad6caace83_14 f = .opposed ↔ Opposed check_4aad6caace83_14 f :=
  opposed_iff _ _
example : probes check_4aad6caace83_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省税收保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdea0d1276e9b
原文节选
第十七条（节选）　不动产登记机构在税务机关依法查封不动产、需要其协助执行时，应当按照税务机关的生效法律文书和协助执行通知书办理协助执行事项。
阶段义务
-/
def check_4aad6caace83_17 : Clause := .duty "不动产登记机构在税务机关依法查封不动产、需要其协助执行时" "" "按照税务机关的生效法律文书和协助执行通知书办理协助执行事项"
theorem rule_4aad6caace83_17 (f : Key → Fact) :
    evaluate check_4aad6caace83_17 f = .opposed ↔ Opposed check_4aad6caace83_17 f :=
  opposed_iff _ _
example : probes check_4aad6caace83_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840e18fcf2044c
原文节选
第十三条（节选）　建设单位在项目设计、施工、监理时，应当在招标文件和合同中载明建设项目的绿色建筑等级及相关要求。
阶段义务
-/
def check_6f95e019e52d_13 : Clause := .duty "建设单位在项目设计、施工、监理时" "" "在招标文件和合同中载明建设项目的绿色建筑等级及相关要求"
theorem rule_6f95e019e52d_13 (f : Key → Fact) :
    evaluate check_6f95e019e52d_13 f = .opposed ↔ Opposed check_6f95e019e52d_13 f :=
  opposed_iff _ _
example : probes check_6f95e019e52d_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840e18fcf2044c
原文节选
第二十一条（节选）　市、县、自治县人民政府在推进城市更新和城镇老旧小区改造时，应当因地制宜同步实施既有建筑绿色化改造。
阶段义务
-/
def check_6f95e019e52d_21 : Clause := .duty "市、县、自治县人民政府在推进城市更新和城镇老旧小区改造时" "" "因地制宜同步实施既有建筑绿色化改造"
theorem rule_6f95e019e52d_21 (f : Key → Fact) :
    evaluate check_6f95e019e52d_21 f = .opposed ↔ Opposed check_6f95e019e52d_21 f :=
  opposed_iff _ _
example : probes check_6f95e019e52d_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128592ed01890
原文节选
第三十七条（节选）　快递企业收取快件时，应当当面向用户告知运递时限、保价及赔偿等内容。
阶段义务
-/
def check_54f7ec134c97_37 : Clause := .duty "快递企业收取快件时" "" "当面向用户告知运递时限、保价及赔偿等内容"
theorem rule_54f7ec134c97_37 (f : Key → Fact) :
    evaluate check_54f7ec134c97_37 f = .opposed ↔ Opposed check_54f7ec134c97_37 f :=
  opposed_iff _ _
example : probes check_54f7ec134c97_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省院前医疗急救管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a30788e9028e8
原文节选
第十条（节选）　急救人员开展院前医疗急救工作时，现场相关人员应当配合。
阶段义务
-/
def check_8e86b1c274aa_10 : Clause := .duty "急救人员开展院前医疗急救工作时" "现场相关人员" "配合"
theorem rule_8e86b1c274aa_10 (f : Key → Fact) :
    evaluate check_8e86b1c274aa_10 f = .opposed ↔ Opposed check_8e86b1c274aa_10 f :=
  opposed_iff _ _
example : probes check_8e86b1c274aa_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba87a760680e
原文节选
第十五条（节选）　市、县、自治县人民政府向省人民政府报请批准饮用水水源保护区及准保护区划定方案前，应当公开征求所在地相关单位和居民的意见。
阶段义务
-/
def check_b5843ebd5bd0_15 : Clause := .duty "市、县、自治县人民政府向省人民政府报请批准饮用水水源保护区及准保护区划定方案前" "" "公开征求所在地相关单位和居民的意见"
theorem rule_b5843ebd5bd0_15 (f : Key → Fact) :
    evaluate check_b5843ebd5bd0_15 f = .opposed ↔ Opposed check_b5843ebd5bd0_15 f :=
  opposed_iff _ _
example : probes check_b5843ebd5bd0_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
