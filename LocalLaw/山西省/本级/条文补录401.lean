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

/- 《山西省一枚印章管审批条例》
https://flk.npc.gov.cn/detail?id=ff808181799def980179ad29b81c14b5
原文节选
第十七条（节选）　行政审批事项的制式证照和样本由监督管理部门的上级部门提供的，监督管理部门应当协助申领。
条件义务
-/
def check_674456536423_17 : Clause := .duty "行政审批事项的制式证照和样本由监督管理部门的上级部门提供的" "监督管理部门" "协助申领"
theorem rule_674456536423_17 (f : Key → Fact) :
    evaluate check_674456536423_17 f = .opposed ↔ Opposed check_674456536423_17 f :=
  opposed_iff _ _
example : probes check_674456536423_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省一枚印章管审批条例》
https://flk.npc.gov.cn/detail?id=ff808181799def980179ad29b81c14b5
原文节选
第十九条（节选）　省人民政府有关部门制发、转发与行政审批业务有关文件的，应当将集中审批部门纳入主送或者抄送范围。
条件义务
-/
def check_674456536423_19 : Clause := .duty "省人民政府有关部门制发、转发与行政审批业务有关文件的" "" "将集中审批部门纳入主送或者抄送范围"
theorem rule_674456536423_19 (f : Key → Fact) :
    evaluate check_674456536423_19 f = .opposed ↔ Opposed check_674456536423_19 f :=
  opposed_iff _ _
example : probes check_674456536423_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省一枚印章管审批条例》
https://flk.npc.gov.cn/detail?id=ff808181799def980179ad29b81c14b5
原文节选
第二十三条（节选）　监督管理部门应当指定专人接收推送信息和资料，并及时启动事中事后监督管理程序。
并列义务
-/
def check_674456536423_23 : Clause := .both "监督管理部门" "指定专人接收推送信息和资料" "及时启动事中事后监督管理程序"
theorem rule_674456536423_23 (f : Key → Fact) :
    evaluate check_674456536423_23 f = .opposed ↔ Opposed check_674456536423_23 f :=
  opposed_iff _ _
example : probes check_674456536423_23 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山西省专利实施和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192f4f98b3b38e7
原文节选
第十六条（节选）　企业发生重组、清算等涉及专利的，应当按照国家规定进行专利资产评估。
条件义务
-/
def check_917fbf72c0e2_16 : Clause := .duty "企业发生重组、清算等涉及专利的" "" "按照国家规定进行专利资产评估"
theorem rule_917fbf72c0e2_16 (f : Key → Fact) :
    evaluate check_917fbf72c0e2_16 f = .opposed ↔ Opposed check_917fbf72c0e2_16 f :=
  opposed_iff _ _
example : probes check_917fbf72c0e2_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省五台山文化景观保护条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a64c1a3556b3
原文节选
第五条（节选）　省人民政府、忻州市人民政府、五台县人民政府、繁峙县人民政府应当将五台山文化景观保护工作纳入本级国民经济和社会发展规划、国土空间规划，并将五台山文化景观保护和管理所需经费纳入本级财政预算。
并列义务
-/
def check_92055c2e7f47_5 : Clause := .both "省人民政府、忻州市人民政府、五台县人民政府、繁峙县人民政府" "将五台山文化景观保护工作纳入本级国民经济和社会发展规划、国土空间规划" "将五台山文化景观保护和管理所需经费纳入本级财政预算"
theorem rule_92055c2e7f47_5 (f : Key → Fact) :
    evaluate check_92055c2e7f47_5 f = .opposed ↔ Opposed check_92055c2e7f47_5 f :=
  opposed_iff _ _
example : probes check_92055c2e7f47_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山西省人才市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee2af22df7
原文节选
第十二条（节选）　未取得人才中介服务许可证的，有关部门不得为其办理登记、注册手续。
条件禁止
-/
def check_e0cc60f4ad96_12 : Clause := .ban "未取得人才中介服务许可证的" "有关部门" "为其办理登记、注册手续"
theorem rule_e0cc60f4ad96_12 (f : Key → Fact) :
    evaluate check_e0cc60f4ad96_12 f = .opposed ↔ Opposed check_e0cc60f4ad96_12 f :=
  opposed_iff _ _
example : probes check_e0cc60f4ad96_12 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山西省人才市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee2af22df7
原文节选
第十六条（节选）　人才中介服务机构改变名称、住所、业务范围、法定代表人以及停业、终止的，应当到原审批、登记机关办理变更或者注销登记手续。
条件义务
-/
def check_e0cc60f4ad96_16 : Clause := .duty "人才中介服务机构改变名称、住所、业务范围、法定代表人以及停业、终止的" "" "到原审批、登记机关办理变更或者注销登记手续"
theorem rule_e0cc60f4ad96_16 (f : Key → Fact) :
    evaluate check_e0cc60f4ad96_16 f = .opposed ↔ Opposed check_e0cc60f4ad96_16 f :=
  opposed_iff _ _
example : probes check_e0cc60f4ad96_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省人才市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee2af22df7
原文节选
第三十七条（节选）　普通高等学校和中等专业学校毕业生通过人才市场被用人单位聘用的，公安机关应当按照国家有关规定为其办理户口迁移手续。
条件义务
-/
def check_e0cc60f4ad96_37 : Clause := .duty "普通高等学校和中等专业学校毕业生通过人才市场被用人单位聘用的" "公安机关" "按照国家有关规定为其办理户口迁移手续"
theorem rule_e0cc60f4ad96_37 (f : Key → Fact) :
    evaluate check_e0cc60f4ad96_37 f = .opposed ↔ Opposed check_e0cc60f4ad96_37 f :=
  opposed_iff _ _
example : probes check_e0cc60f4ad96_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省人才市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee2af22df7
原文节选
第三十八条（节选）　应聘人员通过人才市场被用人单位聘用的，用人单位和社会保险经办机构应当为其办理社会保险手续。
条件义务
-/
def check_e0cc60f4ad96_38 : Clause := .duty "应聘人员通过人才市场被用人单位聘用的" "用人单位和社会保险经办机构" "为其办理社会保险手续"
theorem rule_e0cc60f4ad96_38 (f : Key → Fact) :
    evaluate check_e0cc60f4ad96_38 f = .opposed ↔ Opposed check_e0cc60f4ad96_38 f :=
  opposed_iff _ _
example : probes check_e0cc60f4ad96_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省人民代表大会代表建议、批评和意见的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b338e72017b37db7c1f083a
原文节选
第四条（节选）　有关机关、组织应当认真研究处理代表的建议、批评和意见，并负责答复。
并列义务
-/
def check_3cdd77cc9c63_4 : Clause := .both "有关机关、组织" "认真研究处理代表的建议、批评和意见" "负责答复"
theorem rule_3cdd77cc9c63_4 (f : Key → Fact) :
    evaluate check_3cdd77cc9c63_4 f = .opposed ↔ Opposed check_3cdd77cc9c63_4 f :=
  opposed_iff _ _
example : probes check_3cdd77cc9c63_4 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山西省人民代表大会代表建议、批评和意见的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b338e72017b37db7c1f083a
原文节选
第十六条（节选）　代表要求撤回提出的建议、批评和意见的，应当由本人书面提出。
条件义务
-/
def check_3cdd77cc9c63_16 : Clause := .duty "代表要求撤回提出的建议、批评和意见的" "" "由本人书面提出"
theorem rule_3cdd77cc9c63_16 (f : Key → Fact) :
    evaluate check_3cdd77cc9c63_16 f = .opposed ↔ Opposed check_3cdd77cc9c63_16 f :=
  opposed_iff _ _
example : probes check_3cdd77cc9c63_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省人民代表大会代表建议、批评和意见的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b338e72017b37db7c1f083a
原文节选
第二十六条（节选）　两个以上单位分别办理同一件代表建议、批评和意见的，承办单位应当按照各自的职责分别办理并答复代表。
条件义务
-/
def check_3cdd77cc9c63_26 : Clause := .duty "两个以上单位分别办理同一件代表建议、批评和意见的" "承办单位" "按照各自的职责分别办理并答复代表"
theorem rule_3cdd77cc9c63_26 (f : Key → Fact) :
    evaluate check_3cdd77cc9c63_26 f = .opposed ↔ Opposed check_3cdd77cc9c63_26 f :=
  opposed_iff _ _
example : probes check_3cdd77cc9c63_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省人民代表大会代表建议、批评和意见的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b338e72017b37db7c1f083a
原文节选
第三十二条（节选）　承办单位答复代表所提问题已经列入工作计划或者工作规划的，应当建立答复承诺解决事项台账。
条件义务
-/
def check_3cdd77cc9c63_32 : Clause := .duty "承办单位答复代表所提问题已经列入工作计划或者工作规划的" "" "建立答复承诺解决事项台账"
theorem rule_3cdd77cc9c63_32 (f : Key → Fact) :
    evaluate check_3cdd77cc9c63_32 f = .opposed ↔ Opposed check_3cdd77cc9c63_32 f :=
  opposed_iff _ _
example : probes check_3cdd77cc9c63_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff80818189611b810189967719ac6396
原文节选
第二十九条（节选）　常务委员会组成人员拟担任行政机关、监察机关、审判机关、检察机关职务的，应当向常务委员会辞去所担任的常务委员会的职务。
条件义务
-/
def check_8e9e37f1adf5_29 : Clause := .duty "常务委员会组成人员拟担任行政机关、监察机关、审判机关、检察机关职务的" "" "向常务委员会辞去所担任的常务委员会的职务"
theorem rule_8e9e37f1adf5_29 (f : Key → Fact) :
    evaluate check_8e9e37f1adf5_29 f = .opposed ↔ Opposed check_8e9e37f1adf5_29 f :=
  opposed_iff _ _
example : probes check_8e9e37f1adf5_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec56893d6295b
原文节选
第九条（节选）　常委会组成人员因第八条所列情形不能出席常委会会议的，应当履行书面请假手续。
条件义务
-/
def check_a752b9a72230_9 : Clause := .duty "常委会组成人员因第八条所列情形不能出席常委会会议的" "" "履行书面请假手续"
theorem rule_a752b9a72230_9 (f : Key → Fact) :
    evaluate check_a752b9a72230_9 f = .opposed ↔ Opposed check_a752b9a72230_9 f :=
  opposed_iff _ _
example : probes check_a752b9a72230_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec56893d6295b
原文节选
第十一条（节选）　出席常委会会议的常委会组成人员必须参加对议案的表决，并服从依法表决的结果。
并列义务
-/
def check_a752b9a72230_11 : Clause := .both "出席常委会会议的常委会组成人员" "参加对议案的表决" "服从依法表决的结果"
theorem rule_a752b9a72230_11 (f : Key → Fact) :
    evaluate check_a752b9a72230_11 f = .opposed ↔ Opposed check_a752b9a72230_11 f :=
  opposed_iff _ _
example : probes check_a752b9a72230_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e2c7b60683e6b
原文节选
第五十条（节选）　常务委员会接受辞职的，应当报代表大会备案。
条件义务
-/
def check_0e2a86c0d302_50 : Clause := .duty "常务委员会接受辞职的" "" "报代表大会备案"
theorem rule_0e2a86c0d302_50 (f : Key → Fact) :
    evaluate check_0e2a86c0d302_50 f = .opposed ↔ Opposed check_0e2a86c0d302_50 f :=
  opposed_iff _ _
example : probes check_0e2a86c0d302_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e2c7b60683e6b
原文节选
第五十五条（节选）　在代表团会议或者专门委员会会议上答复的，有关代表团或者专门委员会应当将答复质询案的情况向主席团报告。
条件义务
-/
def check_0e2a86c0d302_55 : Clause := .duty "在代表团会议或者专门委员会会议上答复的" "有关代表团或者专门委员会" "将答复质询案的情况向主席团报告"
theorem rule_0e2a86c0d302_55 (f : Key → Fact) :
    evaluate check_0e2a86c0d302_55 f = .opposed ↔ Opposed check_0e2a86c0d302_55 f :=
  opposed_iff _ _
example : probes check_0e2a86c0d302_55 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e2c7b60683e6b
原文节选
第五十六条（节选）　在专门委员会会议上答复的，有关专门委员会应当将答复质询案的情况向常务委员会报告。
条件义务
-/
def check_0e2a86c0d302_56 : Clause := .duty "在专门委员会会议上答复的" "有关专门委员会" "将答复质询案的情况向常务委员会报告"
theorem rule_0e2a86c0d302_56 (f : Key → Fact) :
    evaluate check_0e2a86c0d302_56 f = .opposed ↔ Opposed check_0e2a86c0d302_56 f :=
  opposed_iff _ _
example : probes check_0e2a86c0d302_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省企业投资项目承诺制规定》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b6f2f8bb011f
原文节选
第十八条（节选）　县级以上人民政府有关部门在行政审批中需要中介机构提供技术服务的，应当采取竞争性方式选择中介机构。
条件义务
-/
def check_b55ef44ffe1b_18 : Clause := .duty "县级以上人民政府有关部门在行政审批中需要中介机构提供技术服务的" "" "采取竞争性方式选择中介机构"
theorem rule_b55ef44ffe1b_18 (f : Key → Fact) :
    evaluate check_b55ef44ffe1b_18 f = .opposed ↔ Opposed check_b55ef44ffe1b_18 f :=
  opposed_iff _ _
example : probes check_b55ef44ffe1b_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017336bdaff81232
原文节选
第十九条（节选）　涉企行政事业性收费、政府性基金、涉企保证金等有上下限标准的，应当按照下限标准收取。
条件义务
-/
def check_1d01b2bea735_19 : Clause := .duty "涉企行政事业性收费、政府性基金、涉企保证金等有上下限标准的" "" "按照下限标准收取"
theorem rule_1d01b2bea735_19 (f : Key → Fact) :
    evaluate check_1d01b2bea735_19 f = .opposed ↔ Opposed check_1d01b2bea735_19 f :=
  opposed_iff _ _
example : probes check_1d01b2bea735_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017336bdaff81232
原文节选
第二十八条（节选）　市场主体申请的政务服务事项依法需要现场踏勘、专业技术审查、专家论证、听证、集体讨论的，有关部门应当依法明确时限。
条件义务
-/
def check_1d01b2bea735_28 : Clause := .duty "市场主体申请的政务服务事项依法需要现场踏勘、专业技术审查、专家论证、听证、集体讨论的" "有关部门" "依法明确时限"
theorem rule_1d01b2bea735_28 (f : Key → Fact) :
    evaluate check_1d01b2bea735_28 f = .opposed ↔ Opposed check_1d01b2bea735_28 f :=
  opposed_iff _ _
example : probes check_1d01b2bea735_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4d978cad2f0f
原文节选
第二十二条（节选）　因国家安全、重大工程、自然灾害、采煤沉陷、行政区划调整等原因确需撤销或者合并的，应当经原认定部门同意。
条件义务
-/
def check_21c924dc56f4_22 : Clause := .duty "因国家安全、重大工程、自然灾害、采煤沉陷、行政区划调整等原因确需撤销或者合并的" "" "经原认定部门同意"
theorem rule_21c924dc56f4_22 (f : Key → Fact) :
    evaluate check_21c924dc56f4_22 f = .opposed ↔ Opposed check_21c924dc56f4_22 f :=
  opposed_iff _ _
example : probes check_21c924dc56f4_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4d978cad2f0f
原文节选
第二十七条（节选）　利用传统村落进行旅游和商业项目开发的，传统村落所在地县（市、区）人民政府应当对开发类项目进行可行性论证。
条件义务
-/
def check_21c924dc56f4_27 : Clause := .duty "利用传统村落进行旅游和商业项目开发的" "传统村落所在地县（市、区）人民政府" "对开发类项目进行可行性论证"
theorem rule_21c924dc56f4_27 (f : Key → Fact) :
    evaluate check_21c924dc56f4_27 f = .opposed ↔ Opposed check_21c924dc56f4_27 f :=
  opposed_iff _ _
example : probes check_21c924dc56f4_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192e1c5839b0bbf
原文节选
第五十六条（节选）　对不属于本部门主管事项的，应当及时书面通知并移交相关部门查处。
条件义务
-/
def check_87760d182a8a_56 : Clause := .duty "对不属于本部门主管事项的" "" "及时书面通知并移交相关部门查处"
theorem rule_87760d182a8a_56 (f : Key → Fact) :
    evaluate check_87760d182a8a_56 f = .opposed ↔ Opposed check_87760d182a8a_56 f :=
  opposed_iff _ _
example : probes check_87760d182a8a_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e814e6586141e
原文节选
第十二条（节选）　建设项目竣工验收合格且具备并网供热条件的，建设单位与供热单位应当签订供用热合同。
条件义务
-/
def check_e238e6cd1021_12 : Clause := .duty "建设项目竣工验收合格且具备并网供热条件的" "建设单位与供热单位" "签订供用热合同"
theorem rule_e238e6cd1021_12 (f : Key → Fact) :
    evaluate check_e238e6cd1021_12 f = .opposed ↔ Opposed check_e238e6cd1021_12 f :=
  opposed_iff _ _
example : probes check_e238e6cd1021_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e814e6586141e
原文节选
第三十四条（节选）　共有供热设施在质量保修期内的，建设单位和施工单位应当依法承担保修义务。
条件义务
-/
def check_e238e6cd1021_34 : Clause := .duty "共有供热设施在质量保修期内的" "建设单位和施工单位" "依法承担保修义务"
theorem rule_e238e6cd1021_34 (f : Key → Fact) :
    evaluate check_e238e6cd1021_34 f = .opposed ↔ Opposed check_e238e6cd1021_34 f :=
  opposed_iff _ _
example : probes check_e238e6cd1021_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e814e6586141e
原文节选
第四十二条（节选）　热源单位和供热单位应当制定供热应急预案，并定期进行演练。
并列义务
-/
def check_e238e6cd1021_42 : Clause := .both "热源单位和供热单位" "制定供热应急预案" "定期进行演练"
theorem rule_e238e6cd1021_42 (f : Key → Fact) :
    evaluate check_e238e6cd1021_42 f = .opposed ↔ Opposed check_e238e6cd1021_42 f :=
  opposed_iff _ _
example : probes check_e238e6cd1021_42 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山西省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017669446f2370e2
原文节选
第十五条（节选）　县级以上人民政府对小型微型工业企业升级为规模以上企业的，应当给予奖励。
条件义务
-/
def check_a42e4ce8b814_15 : Clause := .duty "县级以上人民政府对小型微型工业企业升级为规模以上企业的" "" "给予奖励"
theorem rule_a42e4ce8b814_15 (f : Key → Fact) :
    evaluate check_a42e4ce8b814_15 f = .opposed ↔ Opposed check_a42e4ce8b814_15 f :=
  opposed_iff _ _
example : probes check_a42e4ce8b814_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172df131a031337
原文节选
第十九条（节选）　采取协议定价的，应当在本单位公示拟交易价格等信息。
条件义务
-/
def check_fdba6997c789_19 : Clause := .duty "采取协议定价的" "" "在本单位公示拟交易价格等信息"
theorem rule_fdba6997c789_19 (f : Key → Fact) :
    evaluate check_fdba6997c789_19 f = .opposed ↔ Opposed check_fdba6997c789_19 f :=
  opposed_iff _ _
example : probes check_fdba6997c789_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c8edcfdfb4f9a
原文节选
第十二条（节选）　建设拆除同时进行的，应当安排过渡馆舍。
条件义务
-/
def check_64d1420e8d2b_12 : Clause := .duty "建设拆除同时进行的" "" "安排过渡馆舍"
theorem rule_64d1420e8d2b_12 (f : Key → Fact) :
    evaluate check_64d1420e8d2b_12 f = .opposed ↔ Opposed check_64d1420e8d2b_12 f :=
  opposed_iff _ _
example : probes check_64d1420e8d2b_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a62da219f4b0c
原文节选
第九条（节选）　建设拆除同时进行的，应当安排过渡的公共文化设施。
条件义务
-/
def check_e37694a748cb_9 : Clause := .duty "建设拆除同时进行的" "" "安排过渡的公共文化设施"
theorem rule_e37694a748cb_9 (f : Key → Fact) :
    evaluate check_e37694a748cb_9 f = .opposed ↔ Opposed check_e37694a748cb_9 f :=
  opposed_iff _ _
example : probes check_e37694a748cb_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe404c3f61
原文节选
第十四条（节选）　任何单位和个人在公路用地范围内设置照明、通信、标志、管线、信号灯等设施的，应当依法经公路管理机构批准。
条件义务
-/
def check_42190a381f1e_14 : Clause := .duty "任何单位和个人在公路用地范围内设置照明、通信、标志、管线、信号灯等设施的" "" "依法经公路管理机构批准"
theorem rule_42190a381f1e_14 (f : Key → Fact) :
    evaluate check_42190a381f1e_14 f = .opposed ↔ Opposed check_42190a381f1e_14 f :=
  opposed_iff _ _
example : probes check_42190a381f1e_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe404c3f61
原文节选
第二十五条（节选）　经许可跨越、穿越公路修建桥梁、渡槽或者架设、埋设管线等设施的，应当符合公路工程技术标准。
条件义务
-/
def check_42190a381f1e_25 : Clause := .duty "经许可跨越、穿越公路修建桥梁、渡槽或者架设、埋设管线等设施的" "" "符合公路工程技术标准"
theorem rule_42190a381f1e_25 (f : Key → Fact) :
    evaluate check_42190a381f1e_25 f = .opposed ↔ Opposed check_42190a381f1e_25 f :=
  opposed_iff _ _
example : probes check_42190a381f1e_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe404c3f61
原文节选
第三十条（节选）　造成公路损坏的责任人应当报告公路管理机构，并接受公路管理机构的调查处理。
并列义务
-/
def check_42190a381f1e_30 : Clause := .both "造成公路损坏的责任人" "报告公路管理机构" "接受公路管理机构的调查处理"
theorem rule_42190a381f1e_30 (f : Key → Fact) :
    evaluate check_42190a381f1e_30 f = .opposed ↔ Opposed check_42190a381f1e_30 f :=
  opposed_iff _ _
example : probes check_42190a381f1e_30 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山西省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe404c3f61
原文节选
第四十条（节选）　公路管理机构经检测发现非法超限运输易燃、易爆危险化学品的，应当通知当地公安、安监部门和道路运输管理机构处理。
条件义务
-/
def check_42190a381f1e_40 : Clause := .duty "公路管理机构经检测发现非法超限运输易燃、易爆危险化学品的" "" "通知当地公安、安监部门和道路运输管理机构处理"
theorem rule_42190a381f1e_40 (f : Key → Fact) :
    evaluate check_42190a381f1e_40 f = .opposed ↔ Opposed check_42190a381f1e_40 f :=
  opposed_iff _ _
example : probes check_42190a381f1e_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe404c3f61
原文节选
第四十六条（节选）　收费公路经营者单独转让收费公路广告经营权、服务设施经营权的，应当按照国家和省有关规定执行。
条件义务
-/
def check_42190a381f1e_46 : Clause := .duty "收费公路经营者单独转让收费公路广告经营权、服务设施经营权的" "" "按照国家和省有关规定执行"
theorem rule_42190a381f1e_46 (f : Key → Fact) :
    evaluate check_42190a381f1e_46 f = .opposed ↔ Opposed check_42190a381f1e_46 f :=
  opposed_iff _ _
example : probes check_42190a381f1e_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe404c3f61
原文节选
第四十八条（节选）　县级以上人民政府应当逐步增加对乡道、村道建设的资金投入，并对贫困地区、偏远山区给予倾斜。
并列义务
-/
def check_42190a381f1e_48 : Clause := .both "县级以上人民政府" "逐步增加对乡道、村道建设的资金投入" "对贫困地区、偏远山区给予倾斜"
theorem rule_42190a381f1e_48 (f : Key → Fact) :
    evaluate check_42190a381f1e_48 f = .opposed ↔ Opposed check_42190a381f1e_48 f :=
  opposed_iff _ _
example : probes check_42190a381f1e_48 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山西省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe404c3f61
原文节选
第四十九条（节选）　县（市、区）人民政府应当将乡道、村道的养护资金纳入本级财政预算，并随着财政收入的增长逐步增加。
并列义务
-/
def check_42190a381f1e_49 : Clause := .both "县（市、区）人民政府" "将乡道、村道的养护资金纳入本级财政预算" "随着财政收入的增长逐步增加"
theorem rule_42190a381f1e_49 (f : Key → Fact) :
    evaluate check_42190a381f1e_49 f = .opposed ↔ Opposed check_42190a381f1e_49 f :=
  opposed_iff _ _
example : probes check_42190a381f1e_49 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山西省农业机械化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807802e4955
原文节选
第十条（节选）　省主管农业机械化工作的部门应当支持农业机械化培训学校的建设，并依法对拖拉机驾驶培训学校实行资格管理。
并列义务
-/
def check_b56e1dea9421_10 : Clause := .both "省主管农业机械化工作的部门" "支持农业机械化培训学校的建设" "依法对拖拉机驾驶培训学校实行资格管理"
theorem rule_b56e1dea9421_10 (f : Key → Fact) :
    evaluate check_b56e1dea9421_10 f = .opposed ↔ Opposed check_b56e1dea9421_10 f :=
  opposed_iff _ _
example : probes check_b56e1dea9421_10 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山西省农业机械化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807802e4955
原文节选
第三十八条（节选）　未经检验或者检验不合格的，不得使用。
条件禁止
-/
def check_b56e1dea9421_38 : Clause := .ban "未经检验或者检验不合格的" "" "使用"
theorem rule_b56e1dea9421_38 (f : Key → Fact) :
    evaluate check_b56e1dea9421_38 f = .opposed ↔ Opposed check_b56e1dea9421_38 f :=
  opposed_iff _ _
example : probes check_b56e1dea9421_38 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山西省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdca351ab4430
原文节选
第二十六条（节选）　法律、行政法规对畜禽产品的质量安全合格证明有特别规定的，应当遵守其规定。
条件义务
-/
def check_9d0126ff3feb_26 : Clause := .duty "法律、行政法规对畜禽产品的质量安全合格证明有特别规定的" "" "遵守其规定"
theorem rule_9d0126ff3feb_26 (f : Key → Fact) :
    evaluate check_9d0126ff3feb_26 f = .opposed ↔ Opposed check_9d0126ff3feb_26 f :=
  opposed_iff _ _
example : probes check_9d0126ff3feb_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdca351ab4430
原文节选
第三十九条（节选）　举报经查证属实的，应当依法对举报人给予奖励。
条件义务
-/
def check_9d0126ff3feb_39 : Clause := .duty "举报经查证属实的" "" "依法对举报人给予奖励"
theorem rule_9d0126ff3feb_39 (f : Key → Fact) :
    evaluate check_9d0126ff3feb_39 f = .opposed ↔ Opposed check_9d0126ff3feb_39 f :=
  opposed_iff _ _
example : probes check_9d0126ff3feb_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a32e18cc244da
原文节选
第七条（节选）　因科研等特殊情况需要采集或者采伐的，应当按照国家有关规定批准。
条件义务
-/
def check_9b896986ddf7_7 : Clause := .duty "因科研等特殊情况需要采集或者采伐的" "" "按照国家有关规定批准"
theorem rule_9b896986ddf7_7 (f : Key → Fact) :
    evaluate check_9b896986ddf7_7 f = .opposed ↔ Opposed check_9b896986ddf7_7 f :=
  opposed_iff _ _
example : probes check_9b896986ddf7_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d017765d47c2f0fac
原文节选
第八条（节选）　农民专业合作社法定登记事项变更或者解散、破产的，应当依法向原登记机关申请变更或者注销登记。
条件义务
-/
def check_ea300d78147b_8 : Clause := .duty "农民专业合作社法定登记事项变更或者解散、破产的" "" "依法向原登记机关申请变更或者注销登记"
theorem rule_ea300d78147b_8 (f : Key → Fact) :
    evaluate check_ea300d78147b_8 f = .opposed ↔ Opposed check_ea300d78147b_8 f :=
  opposed_iff _ _
example : probes check_ea300d78147b_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省农民工权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e9b3a1dd0
原文节选
第十三条（节选）　用人单位应当研究工会的意见，并将处理结果书面通知工会。
并列义务
-/
def check_18d161dd8ce5_13 : Clause := .both "用人单位" "研究工会的意见" "将处理结果书面通知工会"
theorem rule_18d161dd8ce5_13 (f : Key → Fact) :
    evaluate check_18d161dd8ce5_13 f = .opposed ↔ Opposed check_18d161dd8ce5_13 f :=
  opposed_iff _ _
example : probes check_18d161dd8ce5_13 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山西省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f49e821b57940
原文节选
第十一条（节选）　动物实施布鲁氏菌病免疫的，不得作为种畜使用。
条件禁止
-/
def check_3a8f10ad27ae_11 : Clause := .ban "动物实施布鲁氏菌病免疫的" "" "作为种畜使用"
theorem rule_3a8f10ad27ae_11 (f : Key → Fact) :
    evaluate check_3a8f10ad27ae_11 f = .opposed ↔ Opposed check_3a8f10ad27ae_11 f :=
  opposed_iff _ _
example : probes check_3a8f10ad27ae_11 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山西省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd1c383e21
原文节选
第十七条（节选）　用人单位与劳动者建立、解除或者终止劳动关系的，应当按照国家有关规定报县级以上人民政府人力资源和社会保障部门备案。
条件义务
-/
def check_7eb5d47f2ead_17 : Clause := .duty "用人单位与劳动者建立、解除或者终止劳动关系的" "" "按照国家有关规定报县级以上人民政府人力资源和社会保障部门备案"
theorem rule_7eb5d47f2ead_17 (f : Key → Fact) :
    evaluate check_7eb5d47f2ead_17 f = .opposed ↔ Opposed check_7eb5d47f2ead_17 f :=
  opposed_iff _ _
example : probes check_7eb5d47f2ead_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ddf437130
原文节选
第三十九条（节选）　因国家安全、重大工程、自然灾害、行政区划调整等原因确需撤销或者合并的，应当经省人民政府批准。
条件义务
-/
def check_19d203796cb7_39 : Clause := .duty "因国家安全、重大工程、自然灾害、行政区划调整等原因确需撤销或者合并的" "" "经省人民政府批准"
theorem rule_19d203796cb7_39 (f : Key → Fact) :
    evaluate check_19d203796cb7_39 f = .opposed ↔ Opposed check_19d203796cb7_39 f :=
  opposed_iff _ _
example : probes check_19d203796cb7_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f63cbc5f4e82
原文节选
第十条（节选）　对实名举报并提供相关事实和证据的，应当将处理结果告知举报人。
条件义务
-/
def check_a8b22c7b0bf9_10 : Clause := .duty "对实名举报并提供相关事实和证据的" "" "将处理结果告知举报人"
theorem rule_a8b22c7b0bf9_10 (f : Key → Fact) :
    evaluate check_a8b22c7b0bf9_10 f = .opposed ↔ Opposed check_a8b22c7b0bf9_10 f :=
  opposed_iff _ _
example : probes check_a8b22c7b0bf9_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f63cbc5f4e82
原文节选
第十二条（节选）　监督检查部门发现所查处的案件属于其他部门管辖的，应当依法移送。
条件义务
-/
def check_a8b22c7b0bf9_12 : Clause := .duty "监督检查部门发现所查处的案件属于其他部门管辖的" "" "依法移送"
theorem rule_a8b22c7b0bf9_12 (f : Key → Fact) :
    evaluate check_a8b22c7b0bf9_12 f = .opposed ↔ Opposed check_a8b22c7b0bf9_12 f :=
  opposed_iff _ _
example : probes check_a8b22c7b0bf9_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f63cbc5f4e82
原文节选
第十三条（节选）　商业秘密权利人请求监督检查部门查处涉嫌侵犯商业秘密行为的，应当提供商业秘密的具体内容、已采取的保密措施以及被侵权事实等初步材料。
条件义务
-/
def check_a8b22c7b0bf9_13 : Clause := .duty "商业秘密权利人请求监督检查部门查处涉嫌侵犯商业秘密行为的" "" "提供商业秘密的具体内容、已采取的保密措施以及被侵权事实等初步材料"
theorem rule_a8b22c7b0bf9_13 (f : Key → Fact) :
    evaluate check_a8b22c7b0bf9_13 f = .opposed ↔ Opposed check_a8b22c7b0bf9_13 f :=
  opposed_iff _ _
example : probes check_a8b22c7b0bf9_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f63cbc5f4e82
原文节选
第十六条（节选）　监督检查部门发现不正当竞争行为涉嫌犯罪的，应当按照有关规定移送相关司法机关。
条件义务
-/
def check_a8b22c7b0bf9_16 : Clause := .duty "监督检查部门发现不正当竞争行为涉嫌犯罪的" "" "按照有关规定移送相关司法机关"
theorem rule_a8b22c7b0bf9_16 (f : Key → Fact) :
    evaluate check_a8b22c7b0bf9_16 f = .opposed ↔ Opposed check_a8b22c7b0bf9_16 f :=
  opposed_iff _ _
example : probes check_a8b22c7b0bf9_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193662a60bd180d
原文节选
第四十条（节选）　对移送的规范性文件开展审查的，备案审查工作机构应当及时将审查结果书面反馈移送机关。
条件义务
-/
def check_53cb005f1437_40 : Clause := .duty "对移送的规范性文件开展审查的" "备案审查工作机构" "及时将审查结果书面反馈移送机关"
theorem rule_53cb005f1437_40 (f : Key → Fact) :
    evaluate check_53cb005f1437_40 f = .opposed ↔ Opposed check_53cb005f1437_40 f :=
  opposed_iff _ _
example : probes check_53cb005f1437_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818197ef4d950197f843f3292346
原文节选
第七条（节选）　选举委员会的组成人员为代表候选人的，应当辞去选举委员会的职务。
条件义务
-/
def check_4d4f4eb0ccae_7 : Clause := .duty "选举委员会的组成人员为代表候选人的" "" "辞去选举委员会的职务"
theorem rule_4d4f4eb0ccae_7 (f : Key → Fact) :
    evaluate check_4d4f4eb0ccae_7 f = .opposed ↔ Opposed check_4d4f4eb0ccae_7 f :=
  opposed_iff _ _
example : probes check_4d4f4eb0ccae_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818197ef4d950197f843f3292346
原文节选
第五十九条（节选）　接受辞职的，应当予以公告。
条件义务
-/
def check_4d4f4eb0ccae_59 : Clause := .duty "接受辞职的" "" "予以公告"
theorem rule_4d4f4eb0ccae_59 (f : Key → Fact) :
    evaluate check_4d4f4eb0ccae_59 f = .opposed ↔ Opposed check_4d4f4eb0ccae_59 f :=
  opposed_iff _ _
example : probes check_4d4f4eb0ccae_59 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2a1392193
原文节选
第十八条（节选）　实行货币补偿的，应当明确房屋价值补偿金额、停产停业损失补偿、搬迁补助费、支付期限、搬迁期限、违约责任、解决争议的办法等。
条件义务
-/
def check_26b4a3b2de48_18 : Clause := .duty "实行货币补偿的" "" "明确房屋价值补偿金额、停产停业损失补偿、搬迁补助费、支付期限、搬迁期限、违约责任、解决争议的办法等"
theorem rule_26b4a3b2de48_18 (f : Key → Fact) :
    evaluate check_26b4a3b2de48_18 f = .opposed ↔ Opposed check_26b4a3b2de48_18 f :=
  opposed_iff _ _
example : probes check_26b4a3b2de48_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2a1392193
原文节选
第二十三条（节选）　被征收人符合住房保障条件的，设区的市、县（市、区）人民政府应当优先给予住房保障。
条件义务
-/
def check_26b4a3b2de48_23 : Clause := .duty "被征收人符合住房保障条件的" "设区的市、县（市、区）人民政府" "优先给予住房保障"
theorem rule_26b4a3b2de48_23 (f : Key → Fact) :
    evaluate check_26b4a3b2de48_23 f = .opposed ↔ Opposed check_26b4a3b2de48_23 f :=
  opposed_iff _ _
example : probes check_26b4a3b2de48_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2a1392193
原文节选
第三十六条（节选）　房地产价格评估机构、房地产估价师、房地产价格评估专家委员会应当独立、客观、公正地开展房屋征收评估、鉴定工作，并分别对出具的评估结果、鉴定结论负责。
并列义务
-/
def check_26b4a3b2de48_36 : Clause := .both "房地产价格评估机构、房地产估价师、房地产价格评估专家委员会" "独立、客观、公正地开展房屋征收评估、鉴定工作" "分别对出具的评估结果、鉴定结论负责"
theorem rule_26b4a3b2de48_36 (f : Key → Fact) :
    evaluate check_26b4a3b2de48_36 f = .opposed ↔ Opposed check_26b4a3b2de48_36 f :=
  opposed_iff _ _
example : probes check_26b4a3b2de48_36 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山西省土地整治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff393c4076
原文节选
第二十条（节选）　土地整治项目竣工验收合格的，项目法人应当将整治后的土地及形成的田间道路、农业基础设施、林木等在六十日内交付土地权利人。
条件义务
-/
def check_eda67111f45a_20 : Clause := .duty "土地整治项目竣工验收合格的" "项目法人" "将整治后的土地及形成的田间道路、农业基础设施、林木等在六十日内交付土地权利人"
theorem rule_eda67111f45a_20 (f : Key → Fact) :
    evaluate check_eda67111f45a_20 f = .opposed ↔ Opposed check_eda67111f45a_20 f :=
  opposed_iff _ _
example : probes check_eda67111f45a_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省土地整治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff393c4076
原文节选
第二十八条（节选）　使用自筹资金参与土地整治的，县（市、区）人民政府应当予以补贴。
条件义务
-/
def check_eda67111f45a_28 : Clause := .duty "使用自筹资金参与土地整治的" "县（市、区）人民政府" "予以补贴"
theorem rule_eda67111f45a_28 (f : Key → Fact) :
    evaluate check_eda67111f45a_28 f = .opposed ↔ Opposed check_eda67111f45a_28 f :=
  opposed_iff _ _
example : probes check_eda67111f45a_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172df2c1a661385
原文节选
第二十五条（节选）　土壤污染责任人和土地使用权人都无法认定的，县级以上人民政府应当组织实施土壤污染风险管控和修复。
条件义务
-/
def check_a3f3f8843a0e_25 : Clause := .duty "土壤污染责任人和土地使用权人都无法认定的" "县级以上人民政府" "组织实施土壤污染风险管控和修复"
theorem rule_a3f3f8843a0e_25 (f : Key → Fact) :
    evaluate check_a3f3f8843a0e_25 f = .opposed ↔ Opposed check_a3f3f8843a0e_25 f :=
  opposed_iff _ _
example : probes check_a3f3f8843a0e_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文节选
第十条（节选）　省人民政府、设区的市人民政府应当将立法经费列入本级财政预算，并予以保障。
并列义务
-/
def check_5801dd930fe3_10 : Clause := .both "省人民政府、设区的市人民政府" "将立法经费列入本级财政预算" "予以保障"
theorem rule_5801dd930fe3_10 (f : Key → Fact) :
    evaluate check_5801dd930fe3_10 f = .opposed ↔ Opposed check_5801dd930fe3_10 f :=
  opposed_iff _ _
example : probes check_5801dd930fe3_10 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文节选
第四十三条（节选）　对有关专门委员会、常务委员会有关工作机构的重要意见没有采纳的，应当予以反馈。
条件义务
-/
def check_5801dd930fe3_43 : Clause := .duty "对有关专门委员会、常务委员会有关工作机构的重要意见没有采纳的" "" "予以反馈"
theorem rule_5801dd930fe3_43 (f : Key → Fact) :
    evaluate check_5801dd930fe3_43 f = .opposed ↔ Opposed check_5801dd930fe3_43 f :=
  opposed_iff _ _
example : probes check_5801dd930fe3_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文节选
第五十一条（节选）　举行听证会的，应当在听证会举行的十日前将听证会的内容、时间、地点、参加听证会的组织和人员等在媒体上予以公告。
条件义务
-/
def check_5801dd930fe3_51 : Clause := .duty "举行听证会的" "" "在听证会举行的十日前将听证会的内容、时间、地点、参加听证会的组织和人员等在媒体上予以公告"
theorem rule_5801dd930fe3_51 (f : Key → Fact) :
    evaluate check_5801dd930fe3_51 f = .opposed ↔ Opposed check_5801dd930fe3_51 f :=
  opposed_iff _ _
example : probes check_5801dd930fe3_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文节选
第八十三条（节选）　没有出现具体应用问题的，不得解释。
条件禁止
-/
def check_5801dd930fe3_83 : Clause := .ban "没有出现具体应用问题的" "" "解释"
theorem rule_5801dd930fe3_83 (f : Key → Fact) :
    evaluate check_5801dd930fe3_83 f = .opposed ↔ Opposed check_5801dd930fe3_83 f :=
  opposed_iff _ _
example : probes check_5801dd930fe3_83 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文节选
第九十七条（节选）　法规部分条文被修改或者法规被废止的，应当公布新的法规文本或者废止决定。
条件义务
-/
def check_5801dd930fe3_97 : Clause := .duty "法规部分条文被修改或者法规被废止的" "" "公布新的法规文本或者废止决定"
theorem rule_5801dd930fe3_97 (f : Key → Fact) :
    evaluate check_5801dd930fe3_97 f = .opposed ↔ Opposed check_5801dd930fe3_97 f :=
  opposed_iff _ _
example : probes check_5801dd930fe3_97 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省城乡垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd42158b0587
原文节选
第十五条（节选）　生活垃圾卫生填埋场库容已满的，应当按照国家有关规定封场并进行生态修复。
条件义务
-/
def check_87fdbc05e6f0_15 : Clause := .duty "生活垃圾卫生填埋场库容已满的" "" "按照国家有关规定封场并进行生态修复"
theorem rule_87fdbc05e6f0_15 (f : Key → Fact) :
    evaluate check_87fdbc05e6f0_15 f = .opposed ↔ Opposed check_87fdbc05e6f0_15 f :=
  opposed_iff _ _
example : probes check_87fdbc05e6f0_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省城乡垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd42158b0587
原文节选
第二十八条（节选）　跨行政区转移处理生活垃圾的，移出方和接收方所在地人民政府应当协商一致。
条件义务
-/
def check_87fdbc05e6f0_28 : Clause := .duty "跨行政区转移处理生活垃圾的" "移出方和接收方所在地人民政府" "协商一致"
theorem rule_87fdbc05e6f0_28 (f : Key → Fact) :
    evaluate check_87fdbc05e6f0_28 f = .opposed ↔ Opposed check_87fdbc05e6f0_28 f :=
  opposed_iff _ _
example : probes check_87fdbc05e6f0_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省城乡垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd42158b0587
原文节选
第四十六条（节选）　设区的市、县（市、区）人民政府应当将建筑垃圾消纳场建设纳入城市市容环境卫生专项规划，并保障建筑垃圾消纳场的建设用地。
并列义务
-/
def check_87fdbc05e6f0_46 : Clause := .both "设区的市、县（市、区）人民政府" "将建筑垃圾消纳场建设纳入城市市容环境卫生专项规划" "保障建筑垃圾消纳场的建设用地"
theorem rule_87fdbc05e6f0_46 (f : Key → Fact) :
    evaluate check_87fdbc05e6f0_46 f = .opposed ↔ Opposed check_87fdbc05e6f0_46 f :=
  opposed_iff _ _
example : probes check_87fdbc05e6f0_46 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山西省城乡居民补充养老保险条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177cdb8638d4ff6
原文节选
第五条（节选）　低保对象、特困人员以及重度残疾人等困难群体参加城乡居民补充养老保险的，县（市、区）人民政府应当按照最低缴费标准代其缴纳补充养老保险费。
条件义务
-/
def check_215eb8c8f34a_5 : Clause := .duty "低保对象、特困人员以及重度残疾人等困难群体参加城乡居民补充养老保险的" "县（市、区）人民政府" "按照最低缴费标准代其缴纳补充养老保险费"
theorem rule_215eb8c8f34a_5 (f : Key → Fact) :
    evaluate check_215eb8c8f34a_5 f = .opposed ↔ Opposed check_215eb8c8f34a_5 f :=
  opposed_iff _ _
example : probes check_215eb8c8f34a_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省城乡居民补充养老保险条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177cdb8638d4ff6
原文节选
第十九条（节选）　县级以上人民政府社会保险行政主管部门应当会同财政、审计等部门对城乡居民补充养老保险基金的管理运营进行监督，并定期向社会公布。
并列义务
-/
def check_215eb8c8f34a_19 : Clause := .both "县级以上人民政府社会保险行政主管部门" "会同财政、审计等部门对城乡居民补充养老保险基金的管理运营进行监督" "定期向社会公布"
theorem rule_215eb8c8f34a_19 (f : Key → Fact) :
    evaluate check_215eb8c8f34a_19 f = .opposed ↔ Opposed check_215eb8c8f34a_19 f :=
  opposed_iff _ _
example : probes check_215eb8c8f34a_19 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山西省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748ab5805703b7
原文节选
第二十四条（节选）　城镇居民饲养宠物的，不得影响环境卫生和周围居民正常生活。
条件禁止
-/
def check_6a364033d690_24 : Clause := .ban "城镇居民饲养宠物的" "" "影响环境卫生和周围居民正常生活"
theorem rule_6a364033d690_24 (f : Key → Fact) :
    evaluate check_6a364033d690_24 f = .opposed ↔ Opposed check_6a364033d690_24 f :=
  opposed_iff _ _
example : probes check_6a364033d690_24 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山西省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748ab5805703b7
原文节选
第四十五条（节选）　城乡环境卫生基础设施确需拆除的，应当经城乡环境卫生主管部门同意。
条件义务
-/
def check_6a364033d690_45 : Clause := .duty "城乡环境卫生基础设施确需拆除的" "" "经城乡环境卫生主管部门同意"
theorem rule_6a364033d690_45 (f : Key → Fact) :
    evaluate check_6a364033d690_45 f = .opposed ↔ Opposed check_6a364033d690_45 f :=
  opposed_iff _ _
example : probes check_6a364033d690_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9b0543a6e
原文节选
第十九条（节选）　造成损失的，房地产开发企业应当依法承担赔偿责任。
条件义务
-/
def check_f9c337ff9d6b_19 : Clause := .duty "造成损失的" "房地产开发企业" "依法承担赔偿责任"
theorem rule_f9c337ff9d6b_19 (f : Key → Fact) :
    evaluate check_f9c337ff9d6b_19 f = .opposed ↔ Opposed check_f9c337ff9d6b_19 f :=
  opposed_iff _ _
example : probes check_f9c337ff9d6b_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9b0543a6e
原文节选
第三十八条（节选）　房屋出租人明知其出租的房屋是危险房屋或者经具有鉴定资质的机构鉴定为危险房屋的，不得出租。
条件禁止
-/
def check_f9c337ff9d6b_38 : Clause := .ban "房屋出租人明知其出租的房屋是危险房屋或者经具有鉴定资质的机构鉴定为危险房屋的" "" "出租"
theorem rule_f9c337ff9d6b_38 (f : Key → Fact) :
    evaluate check_f9c337ff9d6b_38 f = .opposed ↔ Opposed check_f9c337ff9d6b_38 f :=
  opposed_iff _ _
example : probes check_f9c337ff9d6b_38 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山西省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9b0543a6e
原文节选
第三十九条（节选）　因承租人的过错造成房屋损坏的，承租人应当负责修复或者依法赔偿。
条件义务
-/
def check_f9c337ff9d6b_39 : Clause := .duty "因承租人的过错造成房屋损坏的" "承租人" "负责修复或者依法赔偿"
theorem rule_f9c337ff9d6b_39 (f : Key → Fact) :
    evaluate check_f9c337ff9d6b_39 f = .opposed ↔ Opposed check_f9c337ff9d6b_39 f :=
  opposed_iff _ _
example : probes check_f9c337ff9d6b_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9b0543a6e
原文节选
第四十二条（节选）　委托人提供的资料不符合规定的，中介机构应当拒绝委托。
条件义务
-/
def check_f9c337ff9d6b_42 : Clause := .duty "委托人提供的资料不符合规定的" "中介机构" "拒绝委托"
theorem rule_f9c337ff9d6b_42 (f : Key → Fact) :
    evaluate check_f9c337ff9d6b_42 f = .opposed ↔ Opposed check_f9c337ff9d6b_42 f :=
  opposed_iff _ _
example : probes check_f9c337ff9d6b_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e81095bb2116c
原文节选
第十一条（节选）　城市更新项目申请各级财政资金和城市更新项目贷款的，应当符合城市更新专项规划。
条件义务
-/
def check_4f5332f62436_11 : Clause := .duty "城市更新项目申请各级财政资金和城市更新项目贷款的" "" "符合城市更新专项规划"
theorem rule_4f5332f62436_11 (f : Key → Fact) :
    evaluate check_4f5332f62436_11 f = .opposed ↔ Opposed check_4f5332f62436_11 f :=
  opposed_iff _ _
example : probes check_4f5332f62436_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e81095bb2116c
原文节选
第二十五条（节选）　涉及既有建筑结构改造或者功能改变的，应当按照有关规定开展质量安全检测。
条件义务
-/
def check_4f5332f62436_25 : Clause := .duty "涉及既有建筑结构改造或者功能改变的" "" "按照有关规定开展质量安全检测"
theorem rule_4f5332f62436_25 (f : Key → Fact) :
    evaluate check_4f5332f62436_25 f = .opposed ↔ Opposed check_4f5332f62436_25 f :=
  opposed_iff _ _
example : probes check_4f5332f62436_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e81095bb2116c
原文节选
第二十七条（节选）　符合开展特殊消防设计情形的，应当按照有关规定开展特殊消防设计专家评审。
条件义务
-/
def check_4f5332f62436_27 : Clause := .duty "符合开展特殊消防设计情形的" "" "按照有关规定开展特殊消防设计专家评审"
theorem rule_4f5332f62436_27 (f : Key → Fact) :
    evaluate check_4f5332f62436_27 f = .opposed ↔ Opposed check_4f5332f62436_27 f :=
  opposed_iff _ _
example : probes check_4f5332f62436_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e81095bb2116c
原文节选
第二十八条（节选）　对于需要无偿移交基础设施和公共服务设施的，有关部门和单位应当做好移交接收工作。
条件义务
-/
def check_4f5332f62436_28 : Clause := .duty "对于需要无偿移交基础设施和公共服务设施的" "有关部门和单位" "做好移交接收工作"
theorem rule_4f5332f62436_28 (f : Key → Fact) :
    evaluate check_4f5332f62436_28 f = .opposed ↔ Opposed check_4f5332f62436_28 f :=
  opposed_iff _ _
example : probes check_4f5332f62436_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省外来投资促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4da6fdb73659
原文节选
第十八条（节选）　县级以上人民政府及其有关部门实施政府资金安排、土地供应、项目申报、职称评定、人力资源等支持企业发展政策措施的，应当依法平等对待外来投资者。
条件义务
-/
def check_830139da6ce9_18 : Clause := .duty "县级以上人民政府及其有关部门实施政府资金安排、土地供应、项目申报、职称评定、人力资源等支持企业发展政策措施的" "" "依法平等对待外来投资者"
theorem rule_830139da6ce9_18 (f : Key → Fact) :
    evaluate check_830139da6ce9_18 f = .opposed ↔ Opposed check_830139da6ce9_18 f :=
  opposed_iff _ _
example : probes check_830139da6ce9_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f01d85a83e67
原文节选
第十三条（节选）　未取得排污许可证的，不得排放大气污染物。
条件禁止
-/
def check_224eedd27f0b_13 : Clause := .ban "未取得排污许可证的" "" "排放大气污染物"
theorem rule_224eedd27f0b_13 (f : Key → Fact) :
    evaluate check_224eedd27f0b_13 f = .opposed ↔ Opposed check_224eedd27f0b_13 f :=
  opposed_iff _ _
example : probes check_224eedd27f0b_13 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f01d85a83e67
原文节选
第十九条（节选）　排污单位应当向社会公开单位基本信息、主要大气污染物排放情况、大气污染防治设施的建设和运行、突发大气环境事件应急预案和环境行政许可等信息，并对公开信息的真实性、准确性和完整性负责。
并列义务
-/
def check_224eedd27f0b_19 : Clause := .both "排污单位" "向社会公开单位基本信息、主要大气污染物排放情况、大气污染防治设施的建设和运行、突发大气环境事件应急预案和环境行政许可等信息" "对公开信息的真实性、准确性和完整性负责"
theorem rule_224eedd27f0b_19 (f : Key → Fact) :
    evaluate check_224eedd27f0b_19 f = .opposed ↔ Opposed check_224eedd27f0b_19 f :=
  opposed_iff _ _
example : probes check_224eedd27f0b_19 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f01d85a83e67
原文节选
第二十九条（节选）　已建成的，应当限期搬迁。
条件义务
-/
def check_224eedd27f0b_29 : Clause := .duty "已建成的" "" "限期搬迁"
theorem rule_224eedd27f0b_29 (f : Key → Fact) :
    evaluate check_224eedd27f0b_29 f = .opposed ↔ Opposed check_224eedd27f0b_29 f :=
  opposed_iff _ _
example : probes check_224eedd27f0b_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997eee35b85ac5
原文节选
第二十四条（节选）　未通过验收的，不得投入使用。
条件禁止
-/
def check_e27fb7a7b4a1_24 : Clause := .ban "未通过验收的" "" "投入使用"
theorem rule_e27fb7a7b4a1_24 (f : Key → Fact) :
    evaluate check_e27fb7a7b4a1_24 f = .opposed ↔ Opposed check_e27fb7a7b4a1_24 f :=
  opposed_iff _ _
example : probes check_e27fb7a7b4a1_24 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山西省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997eee35b85ac5
原文节选
第二十六条（节选）　学校应当告知参加人员安全注意事项，并采取必要的安全措施。
并列义务
-/
def check_e27fb7a7b4a1_26 : Clause := .both "学校" "告知参加人员安全注意事项" "采取必要的安全措施"
theorem rule_e27fb7a7b4a1_26 (f : Key → Fact) :
    evaluate check_e27fb7a7b4a1_26 f = .opposed ↔ Opposed check_e27fb7a7b4a1_26 f :=
  opposed_iff _ _
example : probes check_e27fb7a7b4a1_26 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fc1742e412c
原文节选
第二十九条（节选）　承揽煤矿建设项目的施工单位应当具备建筑业企业资质，并符合国家有关标准。
并列义务
-/
def check_d5ea0dcba52e_29 : Clause := .both "承揽煤矿建设项目的施工单位" "具备建筑业企业资质" "符合国家有关标准"
theorem rule_d5ea0dcba52e_29 (f : Key → Fact) :
    evaluate check_d5ea0dcba52e_29 f = .opposed ↔ Opposed check_d5ea0dcba52e_29 f :=
  opposed_iff _ _
example : probes check_d5ea0dcba52e_29 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017409d2494450c3
原文节选
第十八条（节选）　宗教教职人员担任或者离任宗教活动场所主要教职的，应当按照主要教职任职备案程序办理相关手续。
条件义务
-/
def check_3db002981768_18 : Clause := .duty "宗教教职人员担任或者离任宗教活动场所主要教职的" "" "按照主要教职任职备案程序办理相关手续"
theorem rule_3db002981768_18 (f : Key → Fact) :
    evaluate check_3db002981768_18 f = .opposed ↔ Opposed check_3db002981768_18 f :=
  opposed_iff _ _
example : probes check_3db002981768_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aacf0944a5ede
原文节选
第八条（节选）　会议期间因健康等特殊原因不能出席本级人民代表大会会议的，应当书面提出请假并经本级人民代表大会秘书处批准。
条件义务
-/
def check_7c3410b654ad_8 : Clause := .duty "会议期间因健康等特殊原因不能出席本级人民代表大会会议的" "" "书面提出请假并经本级人民代表大会秘书处批准"
theorem rule_7c3410b654ad_8 (f : Key → Fact) :
    evaluate check_7c3410b654ad_8 f = .opposed ↔ Opposed check_7c3410b654ad_8 f :=
  opposed_iff _ _
example : probes check_7c3410b654ad_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aacf0944a5ede
原文节选
第四十七条（节选）　代表迁出或者调离本行政区域的，应当及时书面告知代表所在代表团、本级人民代表大会常务委员会或者乡、镇的人民代表大会主席团。
条件义务
-/
def check_7c3410b654ad_47 : Clause := .duty "代表迁出或者调离本行政区域的" "" "及时书面告知代表所在代表团、本级人民代表大会常务委员会或者乡、镇的人民代表大会主席团"
theorem rule_7c3410b654ad_47 (f : Key → Fact) :
    evaluate check_7c3410b654ad_47 f = .opposed ↔ Opposed check_7c3410b654ad_47 f :=
  opposed_iff _ _
example : probes check_7c3410b654ad_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aacf0944a5ede
原文节选
第四十八条（节选）　接受辞职的，应当予以公告。
条件义务
-/
def check_7c3410b654ad_48 : Clause := .duty "接受辞职的" "" "予以公告"
theorem rule_7c3410b654ad_48 (f : Key → Fact) :
    evaluate check_7c3410b654ad_48 f = .opposed ↔ Opposed check_7c3410b654ad_48 f :=
  opposed_iff _ _
example : probes check_7c3410b654ad_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997e829f585561
原文节选
第九条（节选）　农村集体经济组织成员结婚后在迁入地取得承包土地的，迁入地的农村集体经济组织应当将相关情况书面告知迁出地的农村集体经济组织。
条件义务
-/
def check_75338733373c_9 : Clause := .duty "农村集体经济组织成员结婚后在迁入地取得承包土地的" "迁入地的农村集体经济组织" "将相关情况书面告知迁出地的农村集体经济组织"
theorem rule_75338733373c_9 (f : Key → Fact) :
    evaluate check_75338733373c_9 f = .opposed ↔ Opposed check_75338733373c_9 f :=
  opposed_iff _ _
example : probes check_75338733373c_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997e829f585561
原文节选
第十四条（节选）　土地承包经营权互换的，应当及时向发包方备案。
条件义务
-/
def check_75338733373c_14 : Clause := .duty "土地承包经营权互换的" "" "及时向发包方备案"
theorem rule_75338733373c_14 (f : Key → Fact) :
    evaluate check_75338733373c_14 f = .opposed ↔ Opposed check_75338733373c_14 f :=
  opposed_iff _ _
example : probes check_75338733373c_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997e829f585561
原文节选
第二十条（节选）　承包方委托发包方、中介组织或者他人流转其土地经营权的，应当由承包方出具流转委托书。
条件义务
-/
def check_75338733373c_20 : Clause := .duty "承包方委托发包方、中介组织或者他人流转其土地经营权的" "" "由承包方出具流转委托书"
theorem rule_75338733373c_20 (f : Key → Fact) :
    evaluate check_75338733373c_20 f = .opposed ↔ Opposed check_75338733373c_20 f :=
  opposed_iff _ _
example : probes check_75338733373c_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128079dc04976
原文节选
第十九条（节选）　人民政府需要对预算超收收入作出支出安排的，应当将超收收入使用方案提请本级人民代表大会常务委员会审查、批准。
条件义务
-/
def check_3b4db355cb08_19 : Clause := .duty "人民政府需要对预算超收收入作出支出安排的" "" "将超收收入使用方案提请本级人民代表大会常务委员会审查、批准"
theorem rule_3b4db355cb08_19 (f : Key → Fact) :
    evaluate check_3b4db355cb08_19 f = .opposed ↔ Opposed check_3b4db355cb08_19 f :=
  opposed_iff _ _
example : probes check_3b4db355cb08_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128079dc04976
原文节选
第二十条（节选）　规划经中期评估需要进行调整的，人民政府应当将调整方案提请常务委员会审查和批准。
条件义务
-/
def check_3b4db355cb08_20 : Clause := .duty "规划经中期评估需要进行调整的" "人民政府" "将调整方案提请常务委员会审查和批准"
theorem rule_3b4db355cb08_20 (f : Key → Fact) :
    evaluate check_3b4db355cb08_20 f = .opposed ↔ Opposed check_3b4db355cb08_20 f :=
  opposed_iff _ _
example : probes check_3b4db355cb08_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128079dc04976
原文节选
第三十四条（节选）　调查委员会成员对调查结论、处理意见有不同意见的，应当在调查报告中写明。
条件义务
-/
def check_3b4db355cb08_34 : Clause := .duty "调查委员会成员对调查结论、处理意见有不同意见的" "" "在调查报告中写明"
theorem rule_3b4db355cb08_34 (f : Key → Fact) :
    evaluate check_3b4db355cb08_34 f = .opposed ↔ Opposed check_3b4db355cb08_34 f :=
  opposed_iff _ _
example : probes check_3b4db355cb08_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f847252957562
原文节选
第二十三条（节选）　临时使用土地的，应当向批准建设项目所在地的县（市、区）人民政府自然资源主管部门提出申请。
条件义务
-/
def check_d2a70db78af1_23 : Clause := .duty "临时使用土地的" "" "向批准建设项目所在地的县（市、区）人民政府自然资源主管部门提出申请"
theorem rule_d2a70db78af1_23 (f : Key → Fact) :
    evaluate check_d2a70db78af1_23 f = .opposed ↔ Opposed check_d2a70db78af1_23 f :=
  opposed_iff _ _
example : probes check_d2a70db78af1_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f847252957562
原文节选
第二十九条（节选）　对个别确实难以达成征地补偿安置协议的，设区的市、县（市、区）人民政府应当在申请征收土地时如实说明。
条件义务
-/
def check_d2a70db78af1_29 : Clause := .duty "对个别确实难以达成征地补偿安置协议的" "设区的市、县（市、区）人民政府" "在申请征收土地时如实说明"
theorem rule_d2a70db78af1_29 (f : Key → Fact) :
    evaluate check_d2a70db78af1_29 f = .opposed ↔ Opposed check_d2a70db78af1_29 f :=
  opposed_iff _ _
example : probes check_d2a70db78af1_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d350909a4a16
原文节选
第二十四条（节选）　新就业形态行业工会组织职工代表主动提出集体协商要约的，企业及其合作方、企业方面代表应当响应。
条件义务
-/
def check_d71271ee31c6_24 : Clause := .duty "新就业形态行业工会组织职工代表主动提出集体协商要约的" "企业及其合作方、企业方面代表" "响应"
theorem rule_d71271ee31c6_24 (f : Key → Fact) :
    evaluate check_d71271ee31c6_24 f = .opposed ↔ Opposed check_d71271ee31c6_24 f :=
  opposed_iff _ _
example : probes check_d71271ee31c6_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d350909a4a16
原文节选
第三十一条（节选）　经有关部门和工会共同审查、验收不合格的，不得施工、投产和使用。
条件禁止
-/
def check_d71271ee31c6_31 : Clause := .ban "经有关部门和工会共同审查、验收不合格的" "" "施工、投产和使用"
theorem rule_d71271ee31c6_31 (f : Key → Fact) :
    evaluate check_d71271ee31c6_31 f = .opposed ↔ Opposed check_d71271ee31c6_31 f :=
  opposed_iff _ _
example : probes check_d71271ee31c6_31 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山西省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa4dc33b11
原文节选
第七条（节选）　归侨、侨眷依法投资开发荒山、荒地、滩涂或者从事农业、林业、牧业、渔业生产的，政府应当给予支持。
条件义务
-/
def check_17149e0ce26b_7 : Clause := .duty "归侨、侨眷依法投资开发荒山、荒地、滩涂或者从事农业、林业、牧业、渔业生产的" "政府" "给予支持"
theorem rule_17149e0ce26b_7 (f : Key → Fact) :
    evaluate check_17149e0ce26b_7 f = .opposed ↔ Opposed check_17149e0ce26b_7 f :=
  opposed_iff _ _
example : probes check_17149e0ce26b_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa4dc33b11
原文节选
第十二条（节选）　归侨、侨眷获准出境定居的，任何组织或者个人不得损害其合法权益。
条件禁止
-/
def check_17149e0ce26b_12 : Clause := .ban "归侨、侨眷获准出境定居的" "任何组织或者个人" "损害其合法权益"
theorem rule_17149e0ce26b_12 (f : Key → Fact) :
    evaluate check_17149e0ce26b_12 f = .opposed ↔ Opposed check_17149e0ce26b_12 f :=
  opposed_iff _ _
example : probes check_17149e0ce26b_12 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山西省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927552761f4504
原文节选
第九条（节选）　利用已经确定使用权的库区水域、湖泊、工业余热水发展网箱、围栏或者流水养鱼的，应当经享有使用权的单位同意。
条件义务
-/
def check_5926530a6f55_9 : Clause := .duty "利用已经确定使用权的库区水域、湖泊、工业余热水发展网箱、围栏或者流水养鱼的" "" "经享有使用权的单位同意"
theorem rule_5926530a6f55_9 (f : Key → Fact) :
    evaluate check_5926530a6f55_9 f = .opposed ↔ Opposed check_5926530a6f55_9 f :=
  opposed_iff _ _
example : probes check_5926530a6f55_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927552761f4504
原文节选
第十六条（节选）　未领取捕捞许可证的，不得从事渔业捕捞。
条件禁止
-/
def check_5926530a6f55_16 : Clause := .ban "未领取捕捞许可证的" "" "从事渔业捕捞"
theorem rule_5926530a6f55_16 (f : Key → Fact) :
    evaluate check_5926530a6f55_16 f = .opposed ↔ Opposed check_5926530a6f55_16 f :=
  opposed_iff _ _
example : probes check_5926530a6f55_16 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山西省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927552761f4504
原文节选
第十九条（节选）　因特殊情况确需在最低水位线以下取水的，应当经同级人民政府批准。
条件义务
-/
def check_5926530a6f55_19 : Clause := .duty "因特殊情况确需在最低水位线以下取水的" "" "经同级人民政府批准"
theorem rule_5926530a6f55_19 (f : Key → Fact) :
    evaluate check_5926530a6f55_19 f = .opposed ↔ Opposed check_5926530a6f55_19 f :=
  opposed_iff _ _
example : probes check_5926530a6f55_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927552761f4504
原文节选
第二十一条（节选）　因养殖或者其他特殊原因确需捕捞的，应当经省人民政府渔业行政主管部门批准。
条件义务
-/
def check_5926530a6f55_21 : Clause := .duty "因养殖或者其他特殊原因确需捕捞的" "" "经省人民政府渔业行政主管部门批准"
theorem rule_5926530a6f55_21 (f : Key → Fact) :
    evaluate check_5926530a6f55_21 f = .opposed ↔ Opposed check_5926530a6f55_21 f :=
  opposed_iff _ _
example : probes check_5926530a6f55_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b643237a1
原文节选
第二十六条（节选）　增设、调换、更新限制性道路交通信号设施的，应当在30日前向社会公告。
条件义务
-/
def check_4729a5747ba5_26 : Clause := .duty "增设、调换、更新限制性道路交通信号设施的" "" "在30日前向社会公告"
theorem rule_4729a5747ba5_26 (f : Key → Fact) :
    evaluate check_4729a5747ba5_26 f = .opposed ↔ Opposed check_4729a5747ba5_26 f :=
  opposed_iff _ _
example : probes check_4729a5747ba5_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b643237a1
原文节选
第三十一条（节选）　占用道路施工作业的，应当事先征得公安机关交通管理部门的同意。
条件义务
-/
def check_4729a5747ba5_31 : Clause := .duty "占用道路施工作业的" "" "事先征得公安机关交通管理部门的同意"
theorem rule_4729a5747ba5_31 (f : Key → Fact) :
    evaluate check_4729a5747ba5_31 f = .opposed ↔ Opposed check_4729a5747ba5_31 f :=
  opposed_iff _ _
example : probes check_4729a5747ba5_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b643237a1
原文节选
第三十五条（节选）　机动车行经没有交通信号的道路或者转弯时借用非机动车道行驶的，应当避让非机动车和行人。
条件义务
-/
def check_4729a5747ba5_35 : Clause := .duty "机动车行经没有交通信号的道路或者转弯时借用非机动车道行驶的" "" "避让非机动车和行人"
theorem rule_4729a5747ba5_35 (f : Key → Fact) :
    evaluate check_4729a5747ba5_35 f = .opposed ↔ Opposed check_4729a5747ba5_35 f :=
  opposed_iff _ _
example : probes check_4729a5747ba5_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ad771cb52d1
原文节选
第三条（节选）　省人民政府应当根据国家有关规定调整本省重点保护野生动物名录，并向社会公布。
并列义务
-/
def check_d9f667b498b0_3 : Clause := .both "省人民政府" "根据国家有关规定调整本省重点保护野生动物名录" "向社会公布"
theorem rule_d9f667b498b0_3 (f : Key → Fact) :
    evaluate check_d9f667b498b0_3 f = .opposed ↔ Opposed check_d9f667b498b0_3 f :=
  opposed_iff _ _
example : probes check_d9f667b498b0_3 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ad771cb52d1
原文节选
第十二条（节选）　禁猎期内因野生动物造成危害需猎捕野生动物的，应当经县级以上野生动物保护主管部门报请省野生动物保护主管部门批准。
条件义务
-/
def check_d9f667b498b0_12 : Clause := .duty "禁猎期内因野生动物造成危害需猎捕野生动物的" "" "经县级以上野生动物保护主管部门报请省野生动物保护主管部门批准"
theorem rule_d9f667b498b0_12 (f : Key → Fact) :
    evaluate check_d9f667b498b0_12 f = .opposed ↔ Opposed check_d9f667b498b0_12 f :=
  opposed_iff _ _
example : probes check_d9f667b498b0_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ad771cb52d1
原文节选
第十七条（节选）　需要猎捕省重点保护野生动物的，应当向设区的市人民政府野生动物保护主管部门申请狩猎证。
条件义务
-/
def check_d9f667b498b0_17 : Clause := .duty "需要猎捕省重点保护野生动物的" "" "向设区的市人民政府野生动物保护主管部门申请狩猎证"
theorem rule_d9f667b498b0_17 (f : Key → Fact) :
    evaluate check_d9f667b498b0_17 f = .opposed ↔ Opposed check_d9f667b498b0_17 f :=
  opposed_iff _ _
example : probes check_d9f667b498b0_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ad771cb52d1
原文节选
第二十二条（节选）　运输有重要生态、科学、社会价值的野生动物出县境的，应当持有狩猎、进出口等合法来源证明以及检疫证明。
条件义务
-/
def check_d9f667b498b0_22 : Clause := .duty "运输有重要生态、科学、社会价值的野生动物出县境的" "" "持有狩猎、进出口等合法来源证明以及检疫证明"
theorem rule_d9f667b498b0_22 (f : Key → Fact) :
    evaluate check_d9f667b498b0_22 f = .opposed ↔ Opposed check_d9f667b498b0_22 f :=
  opposed_iff _ _
example : probes check_d9f667b498b0_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802b0f84450
原文节选
第九条（节选）　不许可的，应当说明理由。
条件义务
-/
def check_0e4272cdcfeb_9 : Clause := .duty "不许可的" "" "说明理由"
theorem rule_0e4272cdcfeb_9 (f : Key → Fact) :
    evaluate check_0e4272cdcfeb_9 f = .opposed ↔ Opposed check_0e4272cdcfeb_9 f :=
  opposed_iff _ _
example : probes check_0e4272cdcfeb_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802b0f84450
原文节选
第二十条（节选）　乘机动车辆游行、示威的，不得并列行驶。
条件禁止
-/
def check_0e4272cdcfeb_20 : Clause := .ban "乘机动车辆游行、示威的" "" "并列行驶"
theorem rule_0e4272cdcfeb_20 (f : Key → Fact) :
    evaluate check_0e4272cdcfeb_20 f = .opposed ↔ Opposed check_0e4272cdcfeb_20 f :=
  opposed_iff _ _
example : probes check_0e4272cdcfeb_20 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山西省工程建设项目招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128076f2e4941
原文节选
第八条（节选）　招标人委托招标的，应当委托具备法定资质条件的招标代理机构代理。
条件义务
-/
def check_18b91f7b3923_8 : Clause := .duty "招标人委托招标的" "" "委托具备法定资质条件的招标代理机构代理"
theorem rule_18b91f7b3923_8 (f : Key → Fact) :
    evaluate check_18b91f7b3923_8 f = .opposed ↔ Opposed check_18b91f7b3923_8 f :=
  opposed_iff _ _
example : probes check_18b91f7b3923_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省工程建设项目招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128076f2e4941
原文节选
第十一条（节选）　招标人要求投标人提供投标保证金、履约保证金或者其他形式履约担保的，应当在招标文件中明确。
条件义务
-/
def check_18b91f7b3923_11 : Clause := .duty "招标人要求投标人提供投标保证金、履约保证金或者其他形式履约担保的" "" "在招标文件中明确"
theorem rule_18b91f7b3923_11 (f : Key → Fact) :
    evaluate check_18b91f7b3923_11 f = .opposed ↔ Opposed check_18b91f7b3923_11 f :=
  opposed_iff _ _
example : probes check_18b91f7b3923_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省工程建设项目招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128076f2e4941
原文节选
第二十一条（节选）　评标委员会决定否决所有投标的，应当在评标报告中说明理由。
条件义务
-/
def check_18b91f7b3923_21 : Clause := .duty "评标委员会决定否决所有投标的" "" "在评标报告中说明理由"
theorem rule_18b91f7b3923_21 (f : Key → Fact) :
    evaluate check_18b91f7b3923_21 f = .opposed ↔ Opposed check_18b91f7b3923_21 f :=
  opposed_iff _ _
example : probes check_18b91f7b3923_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省平遥古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ad82b6ef50de6
原文节选
第十二条（节选）　古城区内修缮历史建筑的，县人民政府应当给予资金补助和技术支持。
条件义务
-/
def check_5b7b12dccc7e_12 : Clause := .duty "古城区内修缮历史建筑的" "县人民政府" "给予资金补助和技术支持"
theorem rule_5b7b12dccc7e_12 (f : Key → Fact) :
    evaluate check_5b7b12dccc7e_12 f = .opposed ↔ Opposed check_5b7b12dccc7e_12 f :=
  opposed_iff _ _
example : probes check_5b7b12dccc7e_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省平遥古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ad82b6ef50de6
原文节选
第四十一条（节选）　古城区内设立景区、景点的，应当征得古城保护管理机构的同意。
条件义务
-/
def check_5b7b12dccc7e_41 : Clause := .duty "古城区内设立景区、景点的" "" "征得古城保护管理机构的同意"
theorem rule_5b7b12dccc7e_41 (f : Key → Fact) :
    evaluate check_5b7b12dccc7e_41 f = .opposed ↔ Opposed check_5b7b12dccc7e_41 f :=
  opposed_iff _ _
example : probes check_5b7b12dccc7e_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920413fa5007d9
原文节选
第二十一条（节选）　施工单位应当接受监理单位的监理，并按照要求提供技术、经济资料。
并列义务
-/
def check_b7b396a2af4b_21 : Clause := .both "施工单位" "接受监理单位的监理" "按照要求提供技术、经济资料"
theorem rule_b7b396a2af4b_21 (f : Key → Fact) :
    evaluate check_b7b396a2af4b_21 f = .opposed ↔ Opposed check_b7b396a2af4b_21 f :=
  opposed_iff _ _
example : probes check_b7b396a2af4b_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山西省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920413fa5007d9
原文节选
第二十二条（节选）　进入施工现场的建筑材料、建筑构配件、设备和工程实体依法需要检测的，应当委托具有相应资质的检测机构进行质量检测。
条件义务
-/
def check_b7b396a2af4b_22 : Clause := .duty "进入施工现场的建筑材料、建筑构配件、设备和工程实体依法需要检测的" "" "委托具有相应资质的检测机构进行质量检测"
theorem rule_b7b396a2af4b_22 (f : Key → Fact) :
    evaluate check_b7b396a2af4b_22 f = .opposed ↔ Opposed check_b7b396a2af4b_22 f :=
  opposed_iff _ _
example : probes check_b7b396a2af4b_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920413fa5007d9
原文节选
第二十九条（节选）　勘察、设计、监理、专业分包、劳务分包等单位应当配合施工总承包单位完成实名制信息化登记工作，并对本单位实名制管理工作负责。
并列义务
-/
def check_b7b396a2af4b_29 : Clause := .both "勘察、设计、监理、专业分包、劳务分包等单位" "配合施工总承包单位完成实名制信息化登记工作" "对本单位实名制管理工作负责"
theorem rule_b7b396a2af4b_29 (f : Key → Fact) :
    evaluate check_b7b396a2af4b_29 f = .opposed ↔ Opposed check_b7b396a2af4b_29 f :=
  opposed_iff _ _
example : probes check_b7b396a2af4b_29 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山西省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920413fa5007d9
原文节选
第四十二条（节选）　建筑市场主体被列为严重失信主体的，应当按照国家和本省有关规定对其实施惩戒。
条件义务
-/
def check_b7b396a2af4b_42 : Clause := .duty "建筑市场主体被列为严重失信主体的" "" "按照国家和本省有关规定对其实施惩戒"
theorem rule_b7b396a2af4b_42 (f : Key → Fact) :
    evaluate check_b7b396a2af4b_42 f = .opposed ↔ Opposed check_b7b396a2af4b_42 f :=
  opposed_iff _ _
example : probes check_b7b396a2af4b_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bff0cb2805a0
原文节选
第十一条（节选）　招标人采用公开招标方式的，应当发布招标公告。
条件义务
-/
def check_b38087747f40_11 : Clause := .duty "招标人采用公开招标方式的" "" "发布招标公告"
theorem rule_b38087747f40_11 (f : Key → Fact) :
    evaluate check_b38087747f40_11 f = .opposed ↔ Opposed check_b38087747f40_11 f :=
  opposed_iff _ _
example : probes check_b38087747f40_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bff0cb2805a0
原文节选
第十五条（节选）　发包给两个以上建设工程勘察、设计单位的，必须确定其中一个单位负责总体协调。
条件义务
-/
def check_b38087747f40_15 : Clause := .duty "发包给两个以上建设工程勘察、设计单位的" "" "确定其中一个单位负责总体协调"
theorem rule_b38087747f40_15 (f : Key → Fact) :
    evaluate check_b38087747f40_15 f = .opposed ↔ Opposed check_b38087747f40_15 f :=
  opposed_iff _ _
example : probes check_b38087747f40_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bff0cb2805a0
原文节选
第二十四条（节选）　按照国家和省有关规定需要履行初步设计审批手续的，应当履行审批手续。
条件义务
-/
def check_b38087747f40_24 : Clause := .duty "按照国家和省有关规定需要履行初步设计审批手续的" "" "履行审批手续"
theorem rule_b38087747f40_24 (f : Key → Fact) :
    evaluate check_b38087747f40_24 f = .opposed ↔ Opposed check_b38087747f40_24 f :=
  opposed_iff _ _
example : probes check_b38087747f40_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bff0cb2805a0
原文节选
第二十七条（节选）　建设工程勘察、设计单位应当就审查合格的施工图设计文件向施工单位、监理单位作出详细说明，并参加建设工程主要阶段的验收和试运行考核。
并列义务
-/
def check_b38087747f40_27 : Clause := .both "建设工程勘察、设计单位" "就审查合格的施工图设计文件向施工单位、监理单位作出详细说明" "参加建设工程主要阶段的验收和试运行考核"
theorem rule_b38087747f40_27 (f : Key → Fact) :
    evaluate check_b38087747f40_27 f = .opposed ↔ Opposed check_b38087747f40_27 f :=
  opposed_iff _ _
example : probes check_b38087747f40_27 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山西省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bff0cb2805a0
原文节选
第二十八条（节选）　建设工程勘察、设计文件的变更涉及工程功能、规模、结构体系等内容的，应当经原施工图审查机构进行审查。
条件义务
-/
def check_b38087747f40_28 : Clause := .duty "建设工程勘察、设计文件的变更涉及工程功能、规模、结构体系等内容的" "" "经原施工图审查机构进行审查"
theorem rule_b38087747f40_28 (f : Key → Fact) :
    evaluate check_b38087747f40_28 f = .opposed ↔ Opposed check_b38087747f40_28 f :=
  opposed_iff _ _
example : probes check_b38087747f40_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bff0cb2805a0
原文节选
第二十九条（节选）　装修工程涉及建设工程主体和承重结构变动的，建设单位应当在施工前委托原建设工程设计单位或者其他具有相应资质的建设工程设计单位编制施工图设计文件。
条件义务
-/
def check_b38087747f40_29 : Clause := .duty "装修工程涉及建设工程主体和承重结构变动的" "建设单位" "在施工前委托原建设工程设计单位或者其他具有相应资质的建设工程设计单位编制施工图设计文件"
theorem rule_b38087747f40_29 (f : Key → Fact) :
    evaluate check_b38087747f40_29 f = .opposed ↔ Opposed check_b38087747f40_29 f :=
  opposed_iff _ _
example : probes check_b38087747f40_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f89169091b6a
原文节选
第八条（节选）　通过志愿服务组织进行注册的，志愿服务组织应当及时将相关信息录入志愿服务信息系统。
条件义务
-/
def check_ff656b7e3f30_8 : Clause := .duty "通过志愿服务组织进行注册的" "志愿服务组织" "及时将相关信息录入志愿服务信息系统"
theorem rule_ff656b7e3f30_8 (f : Key → Fact) :
    evaluate check_ff656b7e3f30_8 f = .opposed ↔ Opposed check_ff656b7e3f30_8 f :=
  opposed_iff _ _
example : probes check_ff656b7e3f30_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f89169091b6a
原文节选
第二十条（节选）　志愿者参加有职业资格要求的志愿服务的，应当具有相应的职业资格证书或者执业许可证书。
条件义务
-/
def check_ff656b7e3f30_20 : Clause := .duty "志愿者参加有职业资格要求的志愿服务的" "" "具有相应的职业资格证书或者执业许可证书"
theorem rule_ff656b7e3f30_20 (f : Key → Fact) :
    evaluate check_ff656b7e3f30_20 f = .opposed ↔ Opposed check_ff656b7e3f30_20 f :=
  opposed_iff _ _
example : probes check_ff656b7e3f30_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省政务数据管理与应用办法》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177d7ffd3a45f54
原文节选
第八条（节选）　省人民政府政务信息管理部门应当归集、形成全省政务数据目录，并建立目录维护机制。
并列义务
-/
def check_85f02f3fc469_8 : Clause := .both "省人民政府政务信息管理部门" "归集、形成全省政务数据目录" "建立目录维护机制"
theorem rule_85f02f3fc469_8 (f : Key → Fact) :
    evaluate check_85f02f3fc469_8 f = .opposed ↔ Opposed check_85f02f3fc469_8 f :=
  opposed_iff _ _
example : probes check_85f02f3fc469_8 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山西省政务数据管理与应用办法》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177d7ffd3a45f54
原文节选
第二十一条（节选）　政务服务实施机构应当采取身份认证、权限管理、数据加密等安全措施保障政务数据安全，并建立安全保障和应急处置工作机制。
并列义务
-/
def check_85f02f3fc469_21 : Clause := .both "政务服务实施机构" "采取身份认证、权限管理、数据加密等安全措施保障政务数据安全" "建立安全保障和应急处置工作机制"
theorem rule_85f02f3fc469_21 (f : Key → Fact) :
    evaluate check_85f02f3fc469_21 f = .opposed ↔ Opposed check_85f02f3fc469_21 f :=
  opposed_iff _ _
example : probes check_85f02f3fc469_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山西省整沟治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df30186154d87de7e59
原文节选
第十六条（节选）　沟域地区村庄已经实施异地搬迁的，应当依法对退出使用的宅基地进行土地复垦或者生态修复。
条件义务
-/
def check_7fc4d16f0a1f_16 : Clause := .duty "沟域地区村庄已经实施异地搬迁的" "" "依法对退出使用的宅基地进行土地复垦或者生态修复"
theorem rule_7fc4d16f0a1f_16 (f : Key → Fact) :
    evaluate check_7fc4d16f0a1f_16 f = .opposed ↔ Opposed check_7fc4d16f0a1f_16 f :=
  opposed_iff _ _
example : probes check_7fc4d16f0a1f_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f890bb952553
原文节选
第二十五条（节选）　非国有不可移动文物转让、抵押或者改变用途的，应当报相应的文物行政部门备案。
条件义务
-/
def check_b8ccdbd0218a_25 : Clause := .duty "非国有不可移动文物转让、抵押或者改变用途的" "" "报相应的文物行政部门备案"
theorem rule_b8ccdbd0218a_25 (f : Key → Fact) :
    evaluate check_b8ccdbd0218a_25 f = .opposed ↔ Opposed check_b8ccdbd0218a_25 f :=
  opposed_iff _ _
example : probes check_b8ccdbd0218a_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f890bb952553
原文节选
第三十四条（节选）　国有文物收藏单位不具备收藏馆藏一级、二级、三级文物条件的，省人民政府文物行政部门应当指定具备条件的国有文物收藏单位代为保管。
条件义务
-/
def check_b8ccdbd0218a_34 : Clause := .duty "国有文物收藏单位不具备收藏馆藏一级、二级、三级文物条件的" "省人民政府文物行政部门" "指定具备条件的国有文物收藏单位代为保管"
theorem rule_b8ccdbd0218a_34 (f : Key → Fact) :
    evaluate check_b8ccdbd0218a_34 f = .opposed ↔ Opposed check_b8ccdbd0218a_34 f :=
  opposed_iff _ _
example : probes check_b8ccdbd0218a_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
