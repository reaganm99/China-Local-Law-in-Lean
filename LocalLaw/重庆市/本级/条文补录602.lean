import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《重庆市散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128762272340a
原文节选
第三十条（节选）　未设立的，应当按照本市有关规定对有清真饮食习惯的公民给予清真伙食补贴。
分句条件义务
-/
def check_e64bb3ae9cd4_30 : Branch := ⟨.d, "未设立的", "", "按照本市有关规定对有清真饮食习惯的公民给予清真伙食补贴", ""⟩
theorem rule_e64bb3ae9cd4_30 (e) :
    evaluate check_e64bb3ae9cd4_30 e = .opposed ↔ Violated check_e64bb3ae9cd4_30 e :=
  conflict_iff _ _
example : tests check_e64bb3ae9cd4_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市数据安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019fff226fd740f4
原文节选
第十二条（节选）　不同级别数据同时被处理且难以分别采取保护措施的，应当按照级别最高的管理要求实施保护，确保数据持续处于有效保护和合法利用的状态。
分句条件义务
-/
def check_6bd4072b5580_12 : Branch := ⟨.d, "不同级别数据同时被处理且难以分别采取保护措施的", "", "按照级别最高的管理要求实施保护，确保数据持续处于有效保护和合法利用的状态", ""⟩
theorem rule_6bd4072b5580_12 (e) :
    evaluate check_6bd4072b5580_12 e = .opposed ↔ Violated check_6bd4072b5580_12 e :=
  conflict_iff _ _
example : tests check_6bd4072b5580_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市数据安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019fff226fd740f4
原文节选
第十三条（节选）　国家机关、人民团体编制数字化应用建设方案时，应当对数据安全作出专门规定，落实数据分类分级保护措施。
分句条件义务
-/
def check_6bd4072b5580_13 : Branch := ⟨.d, "国家机关、人民团体编制数字化应用建设方案时", "", "对数据安全作出专门规定，落实数据分类分级保护措施", ""⟩
theorem rule_6bd4072b5580_13 (e) :
    evaluate check_6bd4072b5580_13 e = .opposed ↔ Violated check_6bd4072b5580_13 e :=
  conflict_iff _ _
example : tests check_6bd4072b5580_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市数据安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019fff226fd740f4
原文节选
第二十二条（节选）　处理重要数据的，应当按照相关标准，落实第三级以上的网络安全等级保护要求。
分句条件义务
-/
def check_6bd4072b5580_22 : Branch := ⟨.d, "处理重要数据的", "", "按照相关标准，落实第三级以上的网络安全等级保护要求", ""⟩
theorem rule_6bd4072b5580_22 (e) :
    evaluate check_6bd4072b5580_22 e = .opposed ↔ Violated check_6bd4072b5580_22 e :=
  conflict_iff _ _
example : tests check_6bd4072b5580_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市数据安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019fff226fd740f4
原文节选
第三十三条（节选）　可能造成重大数据安全风险事件的，应当按照有关规定及时向行业主管部门报告。
分句条件义务
-/
def check_6bd4072b5580_33 : Branch := ⟨.d, "可能造成重大数据安全风险事件的", "", "按照有关规定及时向行业主管部门报告", ""⟩
theorem rule_6bd4072b5580_33 (e) :
    evaluate check_6bd4072b5580_33 e = .opposed ↔ Violated check_6bd4072b5580_33 e :=
  conflict_iff _ _
example : tests check_6bd4072b5580_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d59f6580576
原文节选
第二十二条（节选）　确需修改的，应当按照原编制程序进行。
分句条件义务
-/
def check_f9de6045d20c_22 : Branch := ⟨.d, "确需修改的", "", "按照原编制程序进行", ""⟩
theorem rule_f9de6045d20c_22 (e) :
    evaluate check_f9de6045d20c_22 e = .opposed ↔ Violated check_f9de6045d20c_22 e :=
  conflict_iff _ _
example : tests check_f9de6045d20c_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d59f6580576
原文节选
第三十三条（节选）　法律、法规规定需经旅游主管部门或者有关部门许可的，应当取得相应的经营许可。
分句条件义务
-/
def check_f9de6045d20c_33 : Branch := ⟨.d, "法律、法规规定需经旅游主管部门或者有关部门许可的", "", "取得相应的经营许可", ""⟩
theorem rule_f9de6045d20c_33 (e) :
    evaluate check_f9de6045d20c_33 e = .opposed ↔ Violated check_f9de6045d20c_33 e :=
  conflict_iff _ _
example : tests check_f9de6045d20c_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d59f6580576
原文节选
第三十八条（节选）　旅行社将已经订立的旅游合同委托其他旅行社履行的，应当征得旅游者的书面同意；
分句条件义务
-/
def check_f9de6045d20c_38 : Branch := ⟨.d, "旅行社将已经订立的旅游合同委托其他旅行社履行的", "", "征得旅游者的书面同意", ""⟩
theorem rule_f9de6045d20c_38 (e) :
    evaluate check_f9de6045d20c_38 e = .opposed ↔ Violated check_f9de6045d20c_38 e :=
  conflict_iff _ _
example : tests check_f9de6045d20c_38 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d59f6580576
原文节选
第四十二条（节选）　通过网络经营包价旅游、代理销售包价旅游产品等旅行社业务的，应当依法取得旅行社业务经营许可，并在其网站主页的显著位置标明其业务经营许可证信息。
条件下的两项义务
-/
def check_f9de6045d20c_42 : Branch := ⟨.dd, "通过网络经营包价旅游、代理销售包价旅游产品等旅行社业务的", "", "依法取得旅行社业务经营许可", "在其网站主页的显著位置标明其业务经营许可证信息"⟩
theorem rule_f9de6045d20c_42 (e) :
    evaluate check_f9de6045d20c_42 e = .opposed ↔ Violated check_f9de6045d20c_42 e :=
  conflict_iff _ _
example : tests check_f9de6045d20c_42 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d59f6580576
原文节选
第四十九条（节选）　未取得等级的，不得使用相应等级的标识和称谓。
分句条件禁止
-/
def check_f9de6045d20c_49 : Branch := ⟨.b, "未取得等级的", "", "使用相应等级的标识和称谓", ""⟩
theorem rule_f9de6045d20c_49 (e) :
    evaluate check_f9de6045d20c_49 e = .opposed ↔ Violated check_f9de6045d20c_49 e :=
  conflict_iff _ _
example : tests check_f9de6045d20c_49 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d59f6580576
原文节选
第五十六条（节选）　发生自然灾害、流行疾病或者其他可能危及旅游者人身财产安全的，市或者区县（自治县）人民政府及其有关部门应当及时发布旅游安全预警信息；
分句条件义务
-/
def check_f9de6045d20c_56 : Branch := ⟨.d, "发生自然灾害、流行疾病或者其他可能危及旅游者人身财产安全的", "市或者区县（自治县）人民政府及其有关部门", "及时发布旅游安全预警信息", ""⟩
theorem rule_f9de6045d20c_56 (e) :
    evaluate check_f9de6045d20c_56 e = .opposed ↔ Violated check_f9de6045d20c_56 e :=
  conflict_iff _ _
example : tests check_f9de6045d20c_56 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d59f6580576
原文节选
第六十条（节选）　旅游者投保的，高风险旅游项目经营者应当为其及时办理。
分句条件义务
-/
def check_f9de6045d20c_60 : Branch := ⟨.d, "旅游者投保的", "高风险旅游项目经营者", "为其及时办理", ""⟩
theorem rule_f9de6045d20c_60 (e) :
    evaluate check_f9de6045d20c_60 e = .opposed ↔ Violated check_f9de6045d20c_60 e :=
  conflict_iff _ _
example : tests check_f9de6045d20c_60 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a14368a6bf5df7
原文节选
第二十三条（节选）　申请开展智能网联汽车道路测试、示范应用的，智能网联汽车相关企业应当向市经济信息部门提交符合规定的申请材料；
分句条件义务
-/
def check_9b47cd5a9146_23 : Branch := ⟨.d, "申请开展智能网联汽车道路测试、示范应用的", "智能网联汽车相关企业", "向市经济信息部门提交符合规定的申请材料", ""⟩
theorem rule_9b47cd5a9146_23 (e) :
    evaluate check_9b47cd5a9146_23 e = .opposed ↔ Violated check_9b47cd5a9146_23 e :=
  conflict_iff _ _
example : tests check_9b47cd5a9146_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128761d993405
原文节选
第二十三条（节选）　学校应当确保课业量与未成年学生身心发展相适应，不得违反国家规定增加学生的课业负担。
义务与禁止
-/
def check_3319b6f498f7_23 : Branch := ⟨.db, "", "学校", "确保课业量与未成年学生身心发展相适应", "违反国家规定增加学生的课业负担"⟩
theorem rule_3319b6f498f7_23 (e) :
    evaluate check_3319b6f498f7_23 e = .opposed ↔ Violated check_3319b6f498f7_23 e :=
  conflict_iff _ _
example : tests check_3319b6f498f7_23 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《重庆市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128761d993405
原文节选
第三十七条（节选）　如需要标明注意事项的，应当在显著位置用中文标明。
分句条件义务
-/
def check_3319b6f498f7_37 : Branch := ⟨.d, "如需要标明注意事项的", "", "在显著位置用中文标明", ""⟩
theorem rule_3319b6f498f7_37 (e) :
    evaluate check_3319b6f498f7_37 e = .opposed ↔ Violated check_3319b6f498f7_37 e :=
  conflict_iff _ _
example : tests check_3319b6f498f7_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11c7aec901ce
原文节选
第四十条（节选）　当选人数不足应选名额的，应当就不足的名额另行选举。
分句条件义务
-/
def check_8932e57a0540_40 : Branch := ⟨.d, "当选人数不足应选名额的", "", "就不足的名额另行选举", ""⟩
theorem rule_8932e57a0540_40 (e) :
    evaluate check_8932e57a0540_40 e = .opposed ↔ Violated check_8932e57a0540_40 e :=
  conflict_iff _ _
example : tests check_8932e57a0540_40 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f44bb2d6b
原文节选
第十三条（节选）　需要进行人居环境整治的，应当制定整治规划；
分句条件义务
-/
def check_1130839cb8ba_13 : Branch := ⟨.d, "需要进行人居环境整治的", "", "制定整治规划", ""⟩
theorem rule_1130839cb8ba_13 (e) :
    evaluate check_1130839cb8ba_13 e = .opposed ↔ Violated check_1130839cb8ba_13 e :=
  conflict_iff _ _
example : tests check_1130839cb8ba_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f44bb2d6b
原文节选
第四十二条（节选）　未经批准，不得擅自改造、维修、拆除历史建筑，不得新建建（构）筑物。
条件下的两项禁止
-/
def check_1130839cb8ba_42 : Branch := ⟨.bb, "未经批准", "", "擅自改造、维修、拆除历史建筑", "新建建（构）筑物"⟩
theorem rule_1130839cb8ba_42 (e) :
    evaluate check_1130839cb8ba_42 e = .opposed ↔ Violated check_1130839cb8ba_42 e :=
  conflict_iff _ _
example : tests check_1130839cb8ba_42 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de117b05b2b21
原文节选
第十四条（节选）　未组成专业标准化技术委员会的，应当组织相关领域的专业技术人员、具有标准化专业知识的人员成立专家组承担地方标准的起草工作。
分句条件义务
-/
def check_3439c55e06f6_14 : Branch := ⟨.d, "未组成专业标准化技术委员会的", "", "组织相关领域的专业技术人员、具有标准化专业知识的人员成立专家组承担地方标准的起草工作", ""⟩
theorem rule_3439c55e06f6_14 (e) :
    evaluate check_3439c55e06f6_14 e = .opposed ↔ Violated check_3439c55e06f6_14 e :=
  conflict_iff _ _
example : tests check_3439c55e06f6_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de117b05b2b21
原文节选
第十五条（节选）　涉及人身安全、生态环境安全、消费者权益保护等社会公共利益的，应当向社会公开征求意见。
分句条件义务
-/
def check_3439c55e06f6_15 : Branch := ⟨.d, "涉及人身安全、生态环境安全、消费者权益保护等社会公共利益的", "", "向社会公开征求意见", ""⟩
theorem rule_3439c55e06f6_15 (e) :
    evaluate check_3439c55e06f6_15 e = .opposed ↔ Violated check_3439c55e06f6_15 e :=
  conflict_iff _ _
example : tests check_3439c55e06f6_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197435eace90ee9
原文节选
第二十六条（节选）　档案馆以及机关、团体、企业事业单位和其他组织委托档案服务时，应当对档案服务企业开展档案整理、开发利用、数字化加工等进行全程监督和指导，确保档案安全和服务质量。
分句条件义务
-/
def check_c2fc4ef72123_26 : Branch := ⟨.d, "档案馆以及机关、团体、企业事业单位和其他组织委托档案服务时", "", "对档案服务企业开展档案整理、开发利用、数字化加工等进行全程监督和指导，确保档案安全和服务质量", ""⟩
theorem rule_c2fc4ef72123_26 (e) :
    evaluate check_c2fc4ef72123_26 e = .opposed ↔ Violated check_c2fc4ef72123_26 e :=
  conflict_iff _ _
example : tests check_c2fc4ef72123_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb72cee30f00
原文节选
第三十八条（节选）　森林火灾扑灭后，应当及时返还被征用的物资、设备和交通工具，并依照有关规定给予补偿。
条件下的两项义务
-/
def check_d4537728a74d_38 : Branch := ⟨.dd, "森林火灾扑灭后", "", "及时返还被征用的物资、设备和交通工具", "依照有关规定给予补偿"⟩
theorem rule_d4537728a74d_38 (e) :
    evaluate check_d4537728a74d_38 e = .opposed ↔ Violated check_d4537728a74d_38 e :=
  conflict_iff _ _
example : tests check_d4537728a74d_38 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb72cee30f00
原文节选
第三十九条（节选）　组织群众扑救森林火灾时，不得动员未成年人、孕妇、残疾人、年龄在60周岁以上的老年人以及其他不适宜参加森林火灾扑救的人员参加。
分句条件禁止
-/
def check_d4537728a74d_39 : Branch := ⟨.b, "组织群众扑救森林火灾时", "", "动员未成年人、孕妇、残疾人、年龄在60周岁以上的老年人以及其他不适宜参加森林火灾扑救的人员参加", ""⟩
theorem rule_d4537728a74d_39 (e) :
    evaluate check_d4537728a74d_39 e = .opposed ↔ Violated check_d4537728a74d_39 e :=
  conflict_iff _ _
example : tests check_d4537728a74d_39 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb72cee30f00
原文节选
第四十条（节选）　森林火灾扑灭后，林业主管部门应当会同公安、监察等部门对森林火灾发生原因、肇事者、事故责任和损失情况等进行调查和评估，并在十五个工作日内向本级人民政府提交调查报告。
条件下的两项义务
-/
def check_d4537728a74d_40 : Branch := ⟨.dd, "森林火灾扑灭后", "林业主管部门", "会同公安、监察等部门对森林火灾发生原因、肇事者、事故责任和损失情况等进行调查和评估", "在十五个工作日内向本级人民政府提交调查报告"⟩
theorem rule_d4537728a74d_40 (e) :
    evaluate check_d4537728a74d_40 e = .opposed ↔ Violated check_d4537728a74d_40 e :=
  conflict_iff _ _
example : tests check_d4537728a74d_40 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128277c076a3a
原文节选
第三十三条（节选）　对符合迁移条件的残疾人及其配偶、子女申请户口迁移的，公安机关应当优先办理，并免收工本费。
条件下的两项义务
-/
def check_f2bf49c1e2d0_33 : Branch := ⟨.dd, "对符合迁移条件的残疾人及其配偶、子女申请户口迁移的", "公安机关", "优先办理", "免收工本费"⟩
theorem rule_f2bf49c1e2d0_33 (e) :
    evaluate check_f2bf49c1e2d0_33 e = .opposed ↔ Violated check_f2bf49c1e2d0_33 e :=
  conflict_iff _ _
example : tests check_f2bf49c1e2d0_33 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市民用航空条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a6d5f1ea1f26
原文节选
第三十六条（节选）　由此造成损失的，应当给予补偿或者依法采取其他补救措施。
分句条件义务
-/
def check_aeaff8dfa986_36 : Branch := ⟨.d, "由此造成损失的", "", "给予补偿或者依法采取其他补救措施", ""⟩
theorem rule_aeaff8dfa986_36 (e) :
    evaluate check_aeaff8dfa986_36 e = .opposed ↔ Violated check_aeaff8dfa986_36 e :=
  conflict_iff _ _
example : tests check_aeaff8dfa986_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d902d8d0b4857
原文节选
第五十五条（节选）　造成损失的，应当依法承担赔偿责任。
分句条件义务
-/
def check_b9136bcbbbc2_55 : Branch := ⟨.d, "造成损失的", "", "依法承担赔偿责任", ""⟩
theorem rule_b9136bcbbbc2_55 (e) :
    evaluate check_b9136bcbbbc2_55 e = .opposed ↔ Violated check_b9136bcbbbc2_55 e :=
  conflict_iff _ _
example : tests check_b9136bcbbbc2_55 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d902d8d0b4857
原文节选
第五十八条（节选）　市、区县（自治县）人民政府及其有关部门应当履行依法作出的政策承诺和依法签订的合同，不得以行政区划调整、政府换届、机构或者职能调整以及相关责任人更替等为由不履行承诺或者违反合同约定。
义务与禁止
-/
def check_b9136bcbbbc2_58 : Branch := ⟨.db, "", "市、区县（自治县）人民政府及其有关部门", "履行依法作出的政策承诺和依法签订的合同", "以行政区划调整、政府换届、机构或者职能调整以及相关责任人更替等为由不履行承诺或者违反合同约定"⟩
theorem rule_b9136bcbbbc2_58 (e) :
    evaluate check_b9136bcbbbc2_58 e = .opposed ↔ Violated check_b9136bcbbbc2_58 e :=
  conflict_iff _ _
example : tests check_b9136bcbbbc2_58 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《重庆市水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d54bac4053e
原文节选
第十一条（节选）　租赁或者承包船舶、浮动设施的，应当签订书面合同，并在合同中明确双方水上交通安全管理职责和义务。
条件下的两项义务
-/
def check_9ab1719119f5_11 : Branch := ⟨.dd, "租赁或者承包船舶、浮动设施的", "", "签订书面合同", "在合同中明确双方水上交通安全管理职责和义务"⟩
theorem rule_9ab1719119f5_11 (e) :
    evaluate check_9ab1719119f5_11 e = .opposed ↔ Violated check_9ab1719119f5_11 e :=
  conflict_iff _ _
example : tests check_9ab1719119f5_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d54bac4053e
原文节选
第三十六条（节选）　实施技术监控的，应当设立标识。
分句条件义务
-/
def check_9ab1719119f5_36 : Branch := ⟨.d, "实施技术监控的", "", "设立标识", ""⟩
theorem rule_9ab1719119f5_36 (e) :
    evaluate check_9ab1719119f5_36 e = .opposed ↔ Violated check_9ab1719119f5_36 e :=
  conflict_iff _ _
example : tests check_9ab1719119f5_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市水域治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcd012b83157
原文节选
第三十三条（节选）　船舶上发生治安案件时，有关船舶从业人员应当立即向公安机关报案，并协助公安机关进行调查。
条件下的两项义务
-/
def check_52985f94780a_33 : Branch := ⟨.dd, "船舶上发生治安案件时", "有关船舶从业人员", "立即向公安机关报案", "协助公安机关进行调查"⟩
theorem rule_52985f94780a_33 (e) :
    evaluate check_52985f94780a_33 e = .opposed ↔ Violated check_52985f94780a_33 e :=
  conflict_iff _ _
example : tests check_52985f94780a_33 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市水文条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3f0b670056
原文节选
第二十七条（节选）　未经水文机构同意，任何单位和个人不得擅自转让、转借、出版或者用于其他营利性活动。
分句条件禁止
-/
def check_0a720ed8e961_27 : Branch := ⟨.b, "未经水文机构同意", "任何单位和个人", "擅自转让、转借、出版或者用于其他营利性活动", ""⟩
theorem rule_0a720ed8e961_27 (e) :
    evaluate check_0a720ed8e961_27 e = .opposed ↔ Violated check_0a720ed8e961_27 e :=
  conflict_iff _ _
example : tests check_0a720ed8e961_27 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市水文条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3f0b670056
原文节选
第二十八条（节选）　任何单位和个人不得侵占、毁坏、擅自移动或者擅自使用水文监测设施，不得干扰水文监测。
两项禁止
-/
def check_0a720ed8e961_28 : Branch := ⟨.bb, "", "任何单位和个人", "侵占、毁坏、擅自移动或者擅自使用水文监测设施", "干扰水文监测"⟩
theorem rule_0a720ed8e961_28 (e) :
    evaluate check_0a720ed8e961_28 e = .opposed ↔ Violated check_0a720ed8e961_28 e :=
  conflict_iff _ _
example : tests check_0a720ed8e961_28 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《重庆市水文条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3f0b670056
原文节选
第二十九条（节选）　未经批准，任何单位和个人不得迁移国家基本水文测站；
分句条件禁止
-/
def check_0a720ed8e961_29 : Branch := ⟨.b, "未经批准", "任何单位和个人", "迁移国家基本水文测站", ""⟩
theorem rule_0a720ed8e961_29 (e) :
    evaluate check_0a720ed8e961_29 e = .opposed ↔ Violated check_0a720ed8e961_29 e :=
  conflict_iff _ _
example : tests check_0a720ed8e961_29 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad4cadc5d4e
原文节选
第二十三条（节选）　区县（自治县）生态环境主管部门发现本行政区域内出（入）境水体断面重点污染物超标时，应当及时向市生态环境主管部门和本级人民政府报告，并同时向该断面的上（下）游区县（自治县）生态环境主管部门通报。
条件下的两项义务
-/
def check_a2ce1adef102_23 : Branch := ⟨.dd, "区县（自治县）生态环境主管部门发现本行政区域内出（入）境水体断面重点污染物超标时", "", "及时向市生态环境主管部门和本级人民政府报告", "同时向该断面的上（下）游区县（自治县）生态环境主管部门通报"⟩
theorem rule_a2ce1adef102_23 (e) :
    evaluate check_a2ce1adef102_23 e = .opposed ↔ Violated check_a2ce1adef102_23 e :=
  conflict_iff _ _
example : tests check_a2ce1adef102_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187976d360f1b78
原文节选
第十五条（节选）　在水功能区内从事工程建设或者旅游、养殖、水上运动等开发利用活动的，不得影响本水功能区及相邻水功能区的使用功能，不得降低水功能区的水质标准。
条件下的两项禁止
-/
def check_53a67d8c3adb_15 : Branch := ⟨.bb, "在水功能区内从事工程建设或者旅游、养殖、水上运动等开发利用活动的", "", "影响本水功能区及相邻水功能区的使用功能", "降低水功能区的水质标准"⟩
theorem rule_53a67d8c3adb_15 (e) :
    evaluate check_53a67d8c3adb_15 e = .opposed ↔ Violated check_53a67d8c3adb_15 e :=
  conflict_iff _ _
example : tests check_53a67d8c3adb_15 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市水路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199e0c3a7e40e77
原文节选
第三十一条（节选）　水路旅客运输业务经营者、水路旅客运输代理业务经营者应当以水路旅客运输业务经营者公布的票价销售客票，不得超过船舶核定载客定额销售客票。
义务与禁止
-/
def check_fe14586dbbc0_31 : Branch := ⟨.db, "", "水路旅客运输业务经营者、水路旅客运输代理业务经营者", "以水路旅客运输业务经营者公布的票价销售客票", "超过船舶核定载客定额销售客票"⟩
theorem rule_fe14586dbbc0_31 (e) :
    evaluate check_fe14586dbbc0_31 e = .opposed ↔ Violated check_fe14586dbbc0_31 e :=
  conflict_iff _ _
example : tests check_fe14586dbbc0_31 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《重庆市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d635b7c0681
原文节选
第十九条（节选）　确需占用河道的，应当采取措施恢复河道行洪能力。
分句条件义务
-/
def check_d67616795869_19 : Branch := ⟨.d, "确需占用河道的", "", "采取措施恢复河道行洪能力", ""⟩
theorem rule_d67616795869_19 (e) :
    evaluate check_d67616795869_19 e = .opposed ↔ Violated check_d67616795869_19 e :=
  conflict_iff _ _
example : tests check_d67616795869_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d635b7c0681
原文节选
第二十五条（节选）　对河道工程设施造成损害的，建设单位应当及时修复或者赔偿。
分句条件义务
-/
def check_d67616795869_25 : Branch := ⟨.d, "对河道工程设施造成损害的", "建设单位", "及时修复或者赔偿", ""⟩
theorem rule_d67616795869_25 (e) :
    evaluate check_d67616795869_25 e = .opposed ↔ Violated check_d67616795869_25 e :=
  conflict_iff _ _
example : tests check_d67616795869_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d635b7c0681
原文节选
第三十二条（节选）　因紧急抗旱需要在河道管理范围内临时修筑拦水坝的，应当经区县（自治县）水行政主管部门批准；
分句条件义务
-/
def check_d67616795869_32 : Branch := ⟨.d, "因紧急抗旱需要在河道管理范围内临时修筑拦水坝的", "", "经区县（自治县）水行政主管部门批准", ""⟩
theorem rule_d67616795869_32 (e) :
    evaluate check_d67616795869_32 e = .opposed ↔ Violated check_d67616795869_32 e :=
  conflict_iff _ _
example : tests check_d67616795869_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市河长制条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017674285dae7a57
原文节选
第二十七条（节选）　河长、河长办公室或者有关部门接到投诉、举报的，应当如实记录和登记；
分句条件义务
-/
def check_f39c581669da_27 : Branch := ⟨.d, "河长、河长办公室或者有关部门接到投诉、举报的", "", "如实记录和登记", ""⟩
theorem rule_f39c581669da_27 (e) :
    evaluate check_f39c581669da_27 e = .opposed ↔ Violated check_f39c581669da_27 e :=
  conflict_iff _ _
example : tests check_f39c581669da_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b20616af124e
原文节选
第十二条（节选）　因经济困难申请法律援助的，申请人应当如实说明经济困难状况，并提交经济状况信息核对授权文书。
条件下的两项义务
-/
def check_f6e3715d753a_12 : Branch := ⟨.dd, "因经济困难申请法律援助的", "申请人", "如实说明经济困难状况", "提交经济状况信息核对授权文书"⟩
theorem rule_f6e3715d753a_12 (e) :
    evaluate check_f6e3715d753a_12 e = .opposed ↔ Violated check_f6e3715d753a_12 e :=
  conflict_iff _ _
example : tests check_f6e3715d753a_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee5031602480
原文节选
第八条（节选）　确需建立相对独立平面坐标系统的，应当经依法批准，并与2000国家大地坐标系相联系。
条件下的两项义务
-/
def check_df27ece25c7e_8 : Branch := ⟨.dd, "确需建立相对独立平面坐标系统的", "", "经依法批准", "与2000国家大地坐标系相联系"⟩
theorem rule_df27ece25c7e_8 (e) :
    evaluate check_df27ece25c7e_8 e = .opposed ↔ Violated check_df27ece25c7e_8 e :=
  conflict_iff _ _
example : tests check_df27ece25c7e_8 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee5031602480
原文节选
第三十二条（节选）　使用其他资金的，应当汇交测绘地理信息成果目录。
分句条件义务
-/
def check_df27ece25c7e_32 : Branch := ⟨.d, "使用其他资金的", "", "汇交测绘地理信息成果目录", ""⟩
theorem rule_df27ece25c7e_32 (e) :
    evaluate check_df27ece25c7e_32 e = .opposed ↔ Violated check_df27ece25c7e_32 e :=
  conflict_iff _ _
example : tests check_df27ece25c7e_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128174be657e0
原文节选
第三十四条（节选）　消费者协会和其他消费者组织不得从事商品经营和营利性服务，不得以牟利为目的向社会推荐商品和服务。
两项禁止
-/
def check_04601ef9c3f2_34 : Branch := ⟨.bb, "", "消费者协会和其他消费者组织", "从事商品经营和营利性服务", "以牟利为目的向社会推荐商品和服务"⟩
theorem rule_04601ef9c3f2_34 (e) :
    evaluate check_04601ef9c3f2_34 e = .opposed ↔ Violated check_04601ef9c3f2_34 e :=
  conflict_iff _ _
example : tests check_04601ef9c3f2_34 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《重庆市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128174be657e0
原文节选
第四十三条（节选）　不能提供无责任证据的，应当承担相应的民事责任。
分句条件义务
-/
def check_04601ef9c3f2_43 : Branch := ⟨.d, "不能提供无责任证据的", "", "承担相应的民事责任", ""⟩
theorem rule_04601ef9c3f2_43 (e) :
    evaluate check_04601ef9c3f2_43 e = .opposed ↔ Violated check_04601ef9c3f2_43 e :=
  conflict_iff _ _
example : tests check_04601ef9c3f2_43 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4c662602f52
原文节选
第三十四条（节选）　设有消防设施的建设工程投入使用后，业主、使用人或者管理人应当对消防设施进行日常维护，每年至少进行一次全面检测。
分句条件义务
-/
def check_e044c29a15fc_34 : Branch := ⟨.d, "设有消防设施的建设工程投入使用后", "业主、使用人或者管理人", "对消防设施进行日常维护，每年至少进行一次全面检测", ""⟩
theorem rule_e044c29a15fc_34 (e) :
    evaluate check_e044c29a15fc_34 e = .opposed ↔ Violated check_e044c29a15fc_34 e :=
  conflict_iff _ _
example : tests check_e044c29a15fc_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4c662602f52
原文节选
第六十二条（节选）　不及时消除隐患可能严重威胁公共安全的，消防救援机构应当依照规定对危险部位或者场所采取临时查封措施。
分句条件义务
-/
def check_e044c29a15fc_62 : Branch := ⟨.d, "不及时消除隐患可能严重威胁公共安全的", "消防救援机构", "依照规定对危险部位或者场所采取临时查封措施", ""⟩
theorem rule_e044c29a15fc_62 (e) :
    evaluate check_e044c29a15fc_62 e = .opposed ↔ Violated check_e044c29a15fc_62 e :=
  conflict_iff _ _
example : tests check_e044c29a15fc_62 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad2c1d54f24
原文节选
第十五条（节选）　价格认定机构受理后，应当指定两名以上价格认定人员进行价格认定，并告知提出机关；
条件下的两项义务
-/
def check_8bf2674a0b5d_15 : Branch := ⟨.dd, "价格认定机构受理后", "", "指定两名以上价格认定人员进行价格认定", "告知提出机关"⟩
theorem rule_8bf2674a0b5d_15 (e) :
    evaluate check_8bf2674a0b5d_15 e = .opposed ↔ Violated check_8bf2674a0b5d_15 e :=
  conflict_iff _ _
example : tests check_8bf2674a0b5d_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad2c1d54f24
原文节选
第十九条（节选）　价格认定机构受理后，应当在七个工作日内作出价格认定结论，制作价格认定结论书并送达提出机关。
分句条件义务
-/
def check_8bf2674a0b5d_19 : Branch := ⟨.d, "价格认定机构受理后", "", "在七个工作日内作出价格认定结论，制作价格认定结论书并送达提出机关", ""⟩
theorem rule_8bf2674a0b5d_19 (e) :
    evaluate check_8bf2674a0b5d_19 e = .opposed ↔ Violated check_8bf2674a0b5d_19 e :=
  conflict_iff _ _
example : tests check_8bf2674a0b5d_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad2c1d54f24
原文节选
第二十一条（节选）　提出机关认为理由不成立的，应当告知当事人。
分句条件义务
-/
def check_8bf2674a0b5d_21 : Branch := ⟨.d, "提出机关认为理由不成立的", "", "告知当事人", ""⟩
theorem rule_8bf2674a0b5d_21 (e) :
    evaluate check_8bf2674a0b5d_21 e = .opposed ↔ Violated check_8bf2674a0b5d_21 e :=
  conflict_iff _ _
example : tests check_8bf2674a0b5d_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad3ff074f40
原文节选
第十七条（节选）　涉及一般湿地的，应当按照管理权限，征求区县（自治县）人民政府有关主管部门的意见。
分句条件义务
-/
def check_9640681e89ec_17 : Branch := ⟨.d, "涉及一般湿地的", "", "按照管理权限，征求区县（自治县）人民政府有关主管部门的意见", ""⟩
theorem rule_9640681e89ec_17 (e) :
    evaluate check_9640681e89ec_17 e = .opposed ↔ Violated check_9640681e89ec_17 e :=
  conflict_iff _ _
example : tests check_9640681e89ec_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad3ff074f40
原文节选
第十九条（节选）　没有条件恢复、重建的，应当按照国家有关规定缴纳湿地恢复费。
分句条件义务
-/
def check_9640681e89ec_19 : Branch := ⟨.d, "没有条件恢复、重建的", "", "按照国家有关规定缴纳湿地恢复费", ""⟩
theorem rule_9640681e89ec_19 (e) :
    evaluate check_9640681e89ec_19 e = .opposed ↔ Violated check_9640681e89ec_19 e :=
  conflict_iff _ _
example : tests check_9640681e89ec_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d53a870061d
原文节选
第六条（节选）　各级人民政府不得要求烟叶种植者超出合同约定面积种植烟叶，不得要求烟草公司超出合同约定收购烟叶。
两项禁止
-/
def check_a833291cc530_6 : Branch := ⟨.bb, "", "各级人民政府", "要求烟叶种植者超出合同约定面积种植烟叶", "要求烟草公司超出合同约定收购烟叶"⟩
theorem rule_a833291cc530_6 (e) :
    evaluate check_a833291cc530_6 e = .opposed ↔ Violated check_a833291cc530_6 e :=
  conflict_iff _ _
example : tests check_a833291cc530_6 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文节选
第二十八条（节选）　业主委员会需要刻制印章的，应当持备案证明到公安机关批准的单位刻制业主委员会印章，并按照管理规约、业主大会议事规则和有关规定使用印章。
条件下的两项义务
-/
def check_53b44a05d5c7_28 : Branch := ⟨.dd, "业主委员会需要刻制印章的", "", "持备案证明到公安机关批准的单位刻制业主委员会印章", "按照管理规约、业主大会议事规则和有关规定使用印章"⟩
theorem rule_53b44a05d5c7_28 (e) :
    evaluate check_53b44a05d5c7_28 e = .opposed ↔ Violated check_53b44a05d5c7_28 e :=
  conflict_iff _ _
example : tests check_53b44a05d5c7_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文节选
第四十条（节选）　因物业管理区域发生变更等原因导致业主大会或者业主委员会解散的，业主大会、业主委员会应当在物业所在地街道办事处、乡（镇）人民政府的指导监督下，做好业主共有财产清算工作。
分句条件义务
-/
def check_53b44a05d5c7_40 : Branch := ⟨.d, "因物业管理区域发生变更等原因导致业主大会或者业主委员会解散的", "业主大会、业主委员会", "在物业所在地街道办事处、乡（镇）人民政府的指导监督下，做好业主共有财产清算工作", ""⟩
theorem rule_53b44a05d5c7_40 (e) :
    evaluate check_53b44a05d5c7_40 e = .opposed ↔ Violated check_53b44a05d5c7_40 e :=
  conflict_iff _ _
example : tests check_53b44a05d5c7_40 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文节选
第四十九条（节选）　承接新建物业前，物业服务企业和建设单位应当按照国家有关规定和前期物业服务合同的约定，共同对物业共有部位、共有设施设备进行查验。
分句条件义务
-/
def check_53b44a05d5c7_49 : Branch := ⟨.d, "承接新建物业前", "物业服务企业和建设单位", "按照国家有关规定和前期物业服务合同的约定，共同对物业共有部位、共有设施设备进行查验", ""⟩
theorem rule_53b44a05d5c7_49 (e) :
    evaluate check_53b44a05d5c7_49 e = .opposed ↔ Violated check_53b44a05d5c7_49 e :=
  conflict_iff _ _
example : tests check_53b44a05d5c7_49 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文节选
第七十一条（节选）　物业服务企业退出物业管理区域时已代收费用但未向专业单位交纳的，专业单位应当按照相关约定要求物业服务企业交纳，不得因未交纳费用而停止向用户提供服务。
条件下的义务与禁止
-/
def check_53b44a05d5c7_71 : Branch := ⟨.db, "物业服务企业退出物业管理区域时已代收费用但未向专业单位交纳的", "专业单位", "按照相关约定要求物业服务企业交纳", "因未交纳费用而停止向用户提供服务"⟩
theorem rule_53b44a05d5c7_71 (e) :
    evaluate check_53b44a05d5c7_71 e = .opposed ↔ Violated check_53b44a05d5c7_71 e :=
  conflict_iff _ _
example : tests check_53b44a05d5c7_71 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a235994f76b52
原文节选
第三十四条（节选）　未经监督检验或者监督检验不合格的，不得交付使用。
分句条件禁止
-/
def check_27101f8a98b3_34 : Branch := ⟨.b, "未经监督检验或者监督检验不合格的", "", "交付使用", ""⟩
theorem rule_27101f8a98b3_34 (e) :
    evaluate check_27101f8a98b3_34 e = .opposed ↔ Violated check_27101f8a98b3_34 e :=
  conflict_iff _ _
example : tests check_27101f8a98b3_34 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a235994f76b52
原文节选
第三十六条（节选）　电梯机房设置在顶层或者屋顶的，应当在机房安装满足电梯安全运行需要的空气调节器。
分句条件义务
-/
def check_27101f8a98b3_36 : Branch := ⟨.d, "电梯机房设置在顶层或者屋顶的", "", "在机房安装满足电梯安全运行需要的空气调节器", ""⟩
theorem rule_27101f8a98b3_36 (e) :
    evaluate check_27101f8a98b3_36 e = .opposed ↔ Violated check_27101f8a98b3_36 e :=
  conflict_iff _ _
example : tests check_27101f8a98b3_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac7e19e123d
原文节选
第十八条（节选）　审批规划时未采纳生态环境影响评价结论及其审查意见的，规划审批机关应当书面说明理由并存档备查。
分句条件义务
-/
def check_35b3ceb95a12_18 : Branch := ⟨.d, "审批规划时未采纳生态环境影响评价结论及其审查意见的", "规划审批机关", "书面说明理由并存档备查", ""⟩
theorem rule_35b3ceb95a12_18 (e) :
    evaluate check_35b3ceb95a12_18 e = .opposed ↔ Violated check_35b3ceb95a12_18 e :=
  conflict_iff _ _
example : tests check_35b3ceb95a12_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac7e19e123d
原文节选
第四十六条（节选）　生态环境主管部门或者其他负有生态环境保护监督管理职责的部门接到对生态环境违法行为的举报后，应当按照规定进行登记、核实和处理；
分句条件义务
-/
def check_35b3ceb95a12_46 : Branch := ⟨.d, "生态环境主管部门或者其他负有生态环境保护监督管理职责的部门接到对生态环境违法行为的举报后", "", "按照规定进行登记、核实和处理", ""⟩
theorem rule_35b3ceb95a12_46 (e) :
    evaluate check_35b3ceb95a12_46 e = .opposed ↔ Violated check_35b3ceb95a12_46 e :=
  conflict_iff _ _
example : tests check_35b3ceb95a12_46 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac7e19e123d
原文节选
第七十九条（节选）　对已经侵入的，应当采取措施进行清除。
分句条件义务
-/
def check_35b3ceb95a12_79 : Branch := ⟨.d, "对已经侵入的", "", "采取措施进行清除", ""⟩
theorem rule_35b3ceb95a12_79 (e) :
    evaluate check_35b3ceb95a12_79 e = .opposed ↔ Violated check_35b3ceb95a12_79 e :=
  conflict_iff _ _
example : tests check_35b3ceb95a12_79 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad397eb5d2d
原文节选
第十五条（节选）　没有生活垃圾分类收集设施或者已有设施不符合生活垃圾分类标准的，应当予以补建、改造，并达到标准。
条件下的两项义务
-/
def check_087a2ec4ec71_15 : Branch := ⟨.dd, "没有生活垃圾分类收集设施或者已有设施不符合生活垃圾分类标准的", "", "予以补建、改造", "达到标准"⟩
theorem rule_087a2ec4ec71_15 (e) :
    evaluate check_087a2ec4ec71_15 e = .opposed ↔ Violated check_087a2ec4ec71_15 e :=
  conflict_iff _ _
example : tests check_087a2ec4ec71_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad397eb5d2d
原文节选
第十七条（节选）　生活垃圾卫生填埋场停止使用的，运行管理单位应当按照国家相关标准及规定实施封场工程，并做好封场后的维护管理工作。
条件下的两项义务
-/
def check_087a2ec4ec71_17 : Branch := ⟨.dd, "生活垃圾卫生填埋场停止使用的", "运行管理单位", "按照国家相关标准及规定实施封场工程", "做好封场后的维护管理工作"⟩
theorem rule_087a2ec4ec71_17 (e) :
    evaluate check_087a2ec4ec71_17 e = .opposed ↔ Violated check_087a2ec4ec71_17 e :=
  conflict_iff _ _
example : tests check_087a2ec4ec71_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad397eb5d2d
原文节选
第二十八条（节选）　厨余垃圾产生量较多的，应当增加厨余垃圾收集容器数量。
分句条件义务
-/
def check_087a2ec4ec71_28 : Branch := ⟨.d, "厨余垃圾产生量较多的", "", "增加厨余垃圾收集容器数量", ""⟩
theorem rule_087a2ec4ec71_28 (e) :
    evaluate check_087a2ec4ec71_28 e = .opposed ↔ Violated check_087a2ec4ec71_28 e :=
  conflict_iff _ _
example : tests check_087a2ec4ec71_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市电信条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb7a92d91215
原文节选
第十二条（节选）　涉及需要变更规划的，应当经规划部门批准。
分句条件义务
-/
def check_e02e0e62e5fa_12 : Branch := ⟨.d, "涉及需要变更规划的", "", "经规划部门批准", ""⟩
theorem rule_e02e0e62e5fa_12 (e) :
    evaluate check_e02e0e62e5fa_12 e = .opposed ↔ Violated check_e02e0e62e5fa_12 e :=
  conflict_iff _ _
example : tests check_e02e0e62e5fa_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市矛盾纠纷多元化解促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee5c812d3652a
原文节选
第二十三条（节选）　当事人拒绝调解或者调解不成的，应当及时告知当事人选择其他合法途径解决。
分句条件义务
-/
def check_1200e13e8daf_23 : Branch := ⟨.d, "当事人拒绝调解或者调解不成的", "", "及时告知当事人选择其他合法途径解决", ""⟩
theorem rule_1200e13e8daf_23 (e) :
    evaluate check_1200e13e8daf_23 e = .opposed ↔ Violated check_1200e13e8daf_23 e :=
  conflict_iff _ _
example : tests check_1200e13e8daf_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019938a83e260c51
原文节选
第三十九条（节选）　发现场内经营者有知识产权侵权、假冒等违法行为的，应当及时制止，并立即报告所在地负有知识产权管理职责的部门。
条件下的两项义务
-/
def check_cadb0a146849_39 : Branch := ⟨.dd, "发现场内经营者有知识产权侵权、假冒等违法行为的", "", "及时制止", "立即报告所在地负有知识产权管理职责的部门"⟩
theorem rule_cadb0a146849_39 (e) :
    evaluate check_cadb0a146849_39 e = .opposed ↔ Violated check_cadb0a146849_39 e :=
  conflict_iff _ _
example : tests check_cadb0a146849_39 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c116454706c3
原文节选
第四十一条（节选）　采矿权人扩大开采规模、变更矿区范围、开采方式或者开采矿种等改变开发利用方案的，应当重新编制矿山地质环境保护与土地复垦方案，并报原审批机关审批。
条件下的两项义务
-/
def check_6a8481b08d26_41 : Branch := ⟨.dd, "采矿权人扩大开采规模、变更矿区范围、开采方式或者开采矿种等改变开发利用方案的", "", "重新编制矿山地质环境保护与土地复垦方案", "报原审批机关审批"⟩
theorem rule_6a8481b08d26_41 (e) :
    evaluate check_6a8481b08d26_41 e = .opposed ↔ Violated check_6a8481b08d26_41 e :=
  conflict_iff _ _
example : tests check_6a8481b08d26_41 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c116454706c3
原文节选
第五十条（节选）　开采矿产资源等活动造成矿山地质环境突发事件的，有关责任人应当采取应急措施，并立即向矿山所在地乡镇人民政府、街道办事处以及有关主管部门报告。
条件下的两项义务
-/
def check_6a8481b08d26_50 : Branch := ⟨.dd, "开采矿产资源等活动造成矿山地质环境突发事件的", "有关责任人", "采取应急措施", "立即向矿山所在地乡镇人民政府、街道办事处以及有关主管部门报告"⟩
theorem rule_6a8481b08d26_50 (e) :
    evaluate check_6a8481b08d26_50 e = .opposed ↔ Violated check_6a8481b08d26_50 e :=
  conflict_iff _ _
example : tests check_6a8481b08d26_50 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a40c76662085b
原文节选
第九条（节选）　确因国家利益、公共利益或者其他法定事由需要改变政府承诺或者合同约定的，应当依照法定权限和程序进行，并依法对相关市场主体的财产损失予以补偿。
条件下的两项义务
-/
def check_380fb232551f_9 : Branch := ⟨.dd, "确因国家利益、公共利益或者其他法定事由需要改变政府承诺或者合同约定的", "", "依照法定权限和程序进行", "依法对相关市场主体的财产损失予以补偿"⟩
theorem rule_380fb232551f_9 (e) :
    evaluate check_380fb232551f_9 e = .opposed ↔ Violated check_380fb232551f_9 e :=
  conflict_iff _ _
example : tests check_380fb232551f_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a40c76662085b
原文节选
第二十四条（节选）　公共信用信息属于主动公开的政府信息的，各级行政机关应当依照国家和本市规定，通过政府公报、新闻发布会、互联网以及报刊、广播和电视等方式发布；
分句条件义务
-/
def check_380fb232551f_24 : Branch := ⟨.d, "公共信用信息属于主动公开的政府信息的", "各级行政机关", "依照国家和本市规定，通过政府公报、新闻发布会、互联网以及报刊、广播和电视等方式发布", ""⟩
theorem rule_380fb232551f_24 (e) :
    evaluate check_380fb232551f_24 e = .opposed ↔ Violated check_380fb232551f_24 e :=
  conflict_iff _ _
example : tests check_380fb232551f_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a40c76662085b
原文节选
第三十二条（节选）　市、区县（自治县）有关部门和单位在作出认定严重失信主体决定前，应当告知当事人作出决定的事实、理由、依据和依法享有的权利；
分句条件义务
-/
def check_380fb232551f_32 : Branch := ⟨.d, "市、区县（自治县）有关部门和单位在作出认定严重失信主体决定前", "", "告知当事人作出决定的事实、理由、依据和依法享有的权利", ""⟩
theorem rule_380fb232551f_32 (e) :
    evaluate check_380fb232551f_32 e = .opposed ↔ Violated check_380fb232551f_32 e :=
  conflict_iff _ _
example : tests check_380fb232551f_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a40c76662085b
原文节选
第四十四条（节选）　认定失信行为的文书被依法撤销或者变更的，原公共信用信息提供单位或者公共信用服务机构应当按照国家规定的方式、程序和时限，及时进行处理。
分句条件义务
-/
def check_380fb232551f_44 : Branch := ⟨.d, "认定失信行为的文书被依法撤销或者变更的", "原公共信用信息提供单位或者公共信用服务机构", "按照国家规定的方式、程序和时限，及时进行处理", ""⟩
theorem rule_380fb232551f_44 (e) :
    evaluate check_380fb232551f_44 e = .opposed ↔ Violated check_380fb232551f_44 e :=
  conflict_iff _ _
example : tests check_380fb232551f_44 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d751ed49d5ad5
原文节选
第九条（节选）　种质资源保护单位具备提供条件的，应当按照规定提供，并与申请者签订共享利用协议。
条件下的两项义务
-/
def check_a6e075c21a58_9 : Branch := ⟨.dd, "种质资源保护单位具备提供条件的", "", "按照规定提供", "与申请者签订共享利用协议"⟩
theorem rule_a6e075c21a58_9 (e) :
    evaluate check_a6e075c21a58_9 e = .opposed ↔ Violated check_a6e075c21a58_9 e :=
  conflict_iff _ _
example : tests check_a6e075c21a58_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d751ed49d5ad5
原文节选
第十九条（节选）　农作物种子生产基地内的三分之二以上村民自愿生产种子的，村民委员会应当向其他不愿生产种子的村民做好解释、协调工作，引导共同生产种子或者种植不影响种子质量的其他农作物。
分句条件义务
-/
def check_a6e075c21a58_19 : Branch := ⟨.d, "农作物种子生产基地内的三分之二以上村民自愿生产种子的", "村民委员会", "向其他不愿生产种子的村民做好解释、协调工作，引导共同生产种子或者种植不影响种子质量的其他农作物", ""⟩
theorem rule_a6e075c21a58_19 (e) :
    evaluate check_a6e075c21a58_19 e = .opposed ↔ Violated check_a6e075c21a58_19 e :=
  conflict_iff _ _
example : tests check_a6e075c21a58_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14364fa7e6627
原文节选
第四十七条（节选）　市、区县（自治县）人民政府及其有关部门接到预警信息后，应当按照职责分工，确保信息在本辖区、本行业、本领域准确、及时流转和传播。
分句条件义务
-/
def check_423c1931157d_47 : Branch := ⟨.d, "市、区县（自治县）人民政府及其有关部门接到预警信息后", "", "按照职责分工，确保信息在本辖区、本行业、本领域准确、及时流转和传播", ""⟩
theorem rule_423c1931157d_47 (e) :
    evaluate check_423c1931157d_47 e = .opposed ↔ Violated check_423c1931157d_47 e :=
  conflict_iff _ _
example : tests check_423c1931157d_47 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ce6725550a38
原文节选
第十六条（节选）　发现就诊者可能患有精神障碍的，应当建议其到精神卫生医疗机构就诊。
分句条件义务
-/
def check_a2c7177e9fd0_16 : Branch := ⟨.d, "发现就诊者可能患有精神障碍的", "", "建议其到精神卫生医疗机构就诊", ""⟩
theorem rule_a2c7177e9fd0_16 (e) :
    evaluate check_a2c7177e9fd0_16 e = .opposed ↔ Violated check_a2c7177e9fd0_16 e :=
  conflict_iff _ _
example : tests check_a2c7177e9fd0_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ce6725550a38
原文节选
第二十三条（节选）　义务教育普通学校不得拒收具有接受普通教育能力的精神障碍未成年人入读，不得擅自以其患有精神障碍为由拒绝复课复学。
两项禁止
-/
def check_a2c7177e9fd0_23 : Branch := ⟨.bb, "", "义务教育普通学校", "拒收具有接受普通教育能力的精神障碍未成年人入读", "擅自以其患有精神障碍为由拒绝复课复学"⟩
theorem rule_a2c7177e9fd0_23 (e) :
    evaluate check_a2c7177e9fd0_23 e = .opposed ↔ Violated check_a2c7177e9fd0_23 e :=
  conflict_iff _ _
example : tests check_a2c7177e9fd0_23 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《重庆市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ce6725550a38
原文节选
第二十八条（节选）　无法立刻作出诊断结论的，应当将其留院观察，并在七十二小时内作出诊断结论。
条件下的两项义务
-/
def check_a2c7177e9fd0_28 : Branch := ⟨.dd, "无法立刻作出诊断结论的", "", "将其留院观察", "在七十二小时内作出诊断结论"⟩
theorem rule_a2c7177e9fd0_28 (e) :
    evaluate check_a2c7177e9fd0_28 e = .opposed ↔ Violated check_a2c7177e9fd0_28 e :=
  conflict_iff _ _
example : tests check_a2c7177e9fd0_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f0d16a7e4151
原文节选
第三十六条（节选）　老城区、已建成居住区的养老服务设施未达到规划要求或者建设标准的，应当予以补充和完善。
分句条件义务
-/
def check_829fc067c267_36 : Branch := ⟨.d, "老城区、已建成居住区的养老服务设施未达到规划要求或者建设标准的", "", "予以补充和完善", ""⟩
theorem rule_829fc067c267_36 (e) :
    evaluate check_829fc067c267_36 e = .opposed ↔ Violated check_829fc067c267_36 e :=
  conflict_iff _ _
example : tests check_829fc067c267_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市自然灾害避险人员转移条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019ff46b646e51e2
原文节选
第十七条（节选）　乡镇人民政府、街道办事处、村（居）民委员会接到自然灾害预警信息后，应当通过基层智治平台、手机通信、应急广播、报警器、鸣锣吹哨、上门告知等方式，及时叫应受自然灾害威胁的人员。
分句条件义务
-/
def check_7204e72cd1df_17 : Branch := ⟨.d, "乡镇人民政府、街道办事处、村（居）民委员会接到自然灾害预警信息后", "", "通过基层智治平台、手机通信、应急广播、报警器、鸣锣吹哨、上门告知等方式，及时叫应受自然灾害威胁的人员", ""⟩
theorem rule_7204e72cd1df_17 (e) :
    evaluate check_7204e72cd1df_17 e = .opposed ↔ Violated check_7204e72cd1df_17 e :=
  conflict_iff _ _
example : tests check_7204e72cd1df_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市自然灾害避险人员转移条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019ff46b646e51e2
原文节选
第十八条（节选）　任何单位和个人不得擅自发布自然灾害预警信息，不得谎报灾情或者故意散布灾情谣言。
两项禁止
-/
def check_7204e72cd1df_18 : Branch := ⟨.bb, "", "任何单位和个人", "擅自发布自然灾害预警信息", "谎报灾情或者故意散布灾情谣言"⟩
theorem rule_7204e72cd1df_18 (e) :
    evaluate check_7204e72cd1df_18 e = .opposed ↔ Violated check_7204e72cd1df_18 e :=
  conflict_iff _ _
example : tests check_7204e72cd1df_18 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《重庆市艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dada51c0e54
原文节选
第七条（节选）　公民应当尊重他人的健康权益，不得损害他人健康和社会公共利益。
义务与禁止
-/
def check_bf2be12d91e4_7 : Branch := ⟨.db, "", "公民", "尊重他人的健康权益", "损害他人健康和社会公共利益"⟩
theorem rule_bf2be12d91e4_7 (e) :
    evaluate check_bf2be12d91e4_7 e = .opposed ↔ Violated check_bf2be12d91e4_7 e :=
  conflict_iff _ _
example : tests check_bf2be12d91e4_7 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《重庆市艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dada51c0e54
原文节选
第三十七条（节选）　不具备诊断、治疗服务条件的，应当及时为就诊者提供转介服务。
分句条件义务
-/
def check_bf2be12d91e4_37 : Branch := ⟨.d, "不具备诊断、治疗服务条件的", "", "及时为就诊者提供转介服务", ""⟩
theorem rule_bf2be12d91e4_37 (e) :
    evaluate check_bf2be12d91e4_37 e = .opposed ↔ Violated check_bf2be12d91e4_37 e :=
  conflict_iff _ _
example : tests check_bf2be12d91e4_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市节约能源条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa8bb57330ed
原文节选
第二十一条（节选）　工业园区、产业基地等在编制发展规划时，应当按照能源高效循环利用的生产模式，制定能源利用规划或者整体节能方案。
分句条件义务
-/
def check_e23e4cd68bef_21 : Branch := ⟨.d, "工业园区、产业基地等在编制发展规划时", "", "按照能源高效循环利用的生产模式，制定能源利用规划或者整体节能方案", ""⟩
theorem rule_e23e4cd68bef_21 (e) :
    evaluate check_e23e4cd68bef_21 e = .opposed ↔ Violated check_e23e4cd68bef_21 e :=
  conflict_iff _ _
example : tests check_e23e4cd68bef_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a229811302
原文节选
第二十七条（节选）　未经批准，收费单位不得自行缓、减、免。
分句条件禁止
-/
def check_c7cd60342733_27 : Branch := ⟨.b, "未经批准", "收费单位", "自行缓、减、免", ""⟩
theorem rule_c7cd60342733_27 (e) :
    evaluate check_c7cd60342733_27 e = .opposed ↔ Violated check_c7cd60342733_27 e :=
  conflict_iff _ _
example : tests check_c7cd60342733_27 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875e49733c7
原文节选
第二十条（节选）　接受机关依法处理后，应当将处理情况在十个工作日内书面告知行政执法监督机构。
分句条件义务
-/
def check_aef139b56dc8_20 : Branch := ⟨.d, "接受机关依法处理后", "", "将处理情况在十个工作日内书面告知行政执法监督机构", ""⟩
theorem rule_aef139b56dc8_20 (e) :
    evaluate check_aef139b56dc8_20 e = .opposed ↔ Violated check_aef139b56dc8_20 e :=
  conflict_iff _ _
example : tests check_aef139b56dc8_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178e92a539f2f61
原文节选
第三十条（节选）　见义勇为人员及其家庭符合城乡居民最低生活保障条件的，应当按照有关规定纳入城乡居民最低生活保障范围，因见义勇为享受的奖金、补助金、抚恤金、抚慰金和奖品在申请时不计入家庭收入；
分句条件义务
-/
def check_96d0ed89e8f3_30 : Branch := ⟨.d, "见义勇为人员及其家庭符合城乡居民最低生活保障条件的", "", "按照有关规定纳入城乡居民最低生活保障范围，因见义勇为享受的奖金、补助金、抚恤金、抚慰金和奖品在申请时不计入家庭收入", ""⟩
theorem rule_96d0ed89e8f3_30 (e) :
    evaluate check_96d0ed89e8f3_30 e = .opposed ↔ Violated check_96d0ed89e8f3_30 e :=
  conflict_iff _ _
example : tests check_96d0ed89e8f3_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d5fc4f80570
原文节选
第七条（节选）　任何单位和个人不得利用计算机信息系统从事危害国家利益、集体利益和公民合法权益的活动，不得危害计算机信息系统的安全。
两项禁止
-/
def check_8424cf1e4166_7 : Branch := ⟨.bb, "", "任何单位和个人", "利用计算机信息系统从事危害国家利益、集体利益和公民合法权益的活动", "危害计算机信息系统的安全"⟩
theorem rule_8424cf1e4166_7 (e) :
    evaluate check_8424cf1e4166_7 e = .opposed ↔ Violated check_8424cf1e4166_7 e :=
  conflict_iff _ _
example : tests check_8424cf1e4166_7 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《重庆市计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6354020aab
原文节选
第八条（节选）　合同未约定计量单位的，应当使用法定计量单位。
分句条件义务
-/
def check_450c84cac489_8 : Branch := ⟨.d, "合同未约定计量单位的", "", "使用法定计量单位", ""⟩
theorem rule_450c84cac489_8 (e) :
    evaluate check_450c84cac489_8 e = .opposed ↔ Violated check_450c84cac489_8 e :=
  conflict_iff _ _
example : tests check_450c84cac489_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6354020aab
原文节选
第二十六条（节选）　对方有异议时，应当重新操作和显示量值。
分句条件义务
-/
def check_450c84cac489_26 : Branch := ⟨.d, "对方有异议时", "", "重新操作和显示量值", ""⟩
theorem rule_450c84cac489_26 (e) :
    evaluate check_450c84cac489_26 e = .opposed ↔ Violated check_450c84cac489_26 e :=
  conflict_iff _ _
example : tests check_450c84cac489_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac09f1f1192
原文节选
第十条（节选）　确需改变的，市规划自然资源部门应当按照法定程序办理，并征得市住房城乡建设主管部门的书面同意。
条件下的两项义务
-/
def check_ffbbccced29c_10 : Branch := ⟨.dd, "确需改变的", "市规划自然资源部门", "按照法定程序办理", "征得市住房城乡建设主管部门的书面同意"⟩
theorem rule_ffbbccced29c_10 (e) :
    evaluate check_ffbbccced29c_10 e = .opposed ↔ Violated check_ffbbccced29c_10 e :=
  conflict_iff _ _
example : tests check_ffbbccced29c_10 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac09f1f1192
原文节选
第十九条（节选）　轨道交通建设发生质量安全事故的，建设、施工、监理等单位应当立即按照应急预案采取措施防止事故危害扩大，并向事故发生地区县（自治县）人民政府、市住房城乡建设和应急管理部门报告。
条件下的两项义务
-/
def check_ffbbccced29c_19 : Branch := ⟨.dd, "轨道交通建设发生质量安全事故的", "建设、施工、监理等单位", "立即按照应急预案采取措施防止事故危害扩大", "向事故发生地区县（自治县）人民政府、市住房城乡建设和应急管理部门报告"⟩
theorem rule_ffbbccced29c_19 (e) :
    evaluate check_ffbbccced29c_19 e = .opposed ↔ Violated check_ffbbccced29c_19 e :=
  conflict_iff _ _
example : tests check_ffbbccced29c_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac09f1f1192
原文节选
第六十一条（节选）　无法制止的，应当及时向市住房城乡建设等监督管理部门报告，并依法作出处理。
条件下的两项义务
-/
def check_ffbbccced29c_61 : Branch := ⟨.dd, "无法制止的", "", "及时向市住房城乡建设等监督管理部门报告", "依法作出处理"⟩
theorem rule_ffbbccced29c_61 (e) :
    evaluate check_ffbbccced29c_61 e = .opposed ↔ Violated check_ffbbccced29c_61 e :=
  conflict_iff _ _
example : tests check_ffbbccced29c_61 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128670ced25d0
原文节选
第二十三条（节选）　遗失、损坏的，应当到公安机关交通管理部门补领或者换领。
分句条件义务
-/
def check_01e10a361e8c_23 : Branch := ⟨.d, "遗失、损坏的", "", "到公安机关交通管理部门补领或者换领", ""⟩
theorem rule_01e10a361e8c_23 (e) :
    evaluate check_01e10a361e8c_23 e = .opposed ↔ Violated check_01e10a361e8c_23 e :=
  conflict_iff _ _
example : tests check_01e10a361e8c_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128670ced25d0
原文节选
第三十四条（节选）　移动作业时，应当在路段上设置可移动的作业标志。
分句条件义务
-/
def check_01e10a361e8c_34 : Branch := ⟨.d, "移动作业时", "", "在路段上设置可移动的作业标志", ""⟩
theorem rule_01e10a361e8c_34 (e) :
    evaluate check_01e10a361e8c_34 e = .opposed ↔ Violated check_01e10a361e8c_34 e :=
  conflict_iff _ _
example : tests check_01e10a361e8c_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128670ced25d0
原文节选
第四十八条（节选）　机动车行经人行横道时，应当减速行驶；
分句条件义务
-/
def check_01e10a361e8c_48 : Branch := ⟨.d, "机动车行经人行横道时", "", "减速行驶", ""⟩
theorem rule_01e10a361e8c_48 (e) :
    evaluate check_01e10a361e8c_48 e = .opposed ↔ Violated check_01e10a361e8c_48 e :=
  conflict_iff _ _
example : tests check_01e10a361e8c_48 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128670ced25d0
原文节选
第五十五条（节选）　没有人行道的，应当在距道路边缘一点五米的范围内行走。
分句条件义务
-/
def check_01e10a361e8c_55 : Branch := ⟨.d, "没有人行道的", "", "在距道路边缘一点五米的范围内行走", ""⟩
theorem rule_01e10a361e8c_55 (e) :
    evaluate check_01e10a361e8c_55 e = .opposed ↔ Violated check_01e10a361e8c_55 e :=
  conflict_iff _ _
example : tests check_01e10a361e8c_55 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128670ced25d0
原文节选
第六十八条（节选）　对造成损坏的，应当修复或者赔偿。
分句条件义务
-/
def check_01e10a361e8c_68 : Branch := ⟨.d, "对造成损坏的", "", "修复或者赔偿", ""⟩
theorem rule_01e10a361e8c_68 (e) :
    evaluate check_01e10a361e8c_68 e = .opposed ↔ Violated check_01e10a361e8c_68 e :=
  conflict_iff _ _
example : tests check_01e10a361e8c_68 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128670ced25d0
原文节选
第七十一条（节选）　公安机关交通管理部门及其交通警察、交通协管组织应当公正、严格、文明执法，不得滥用职权。
义务与禁止
-/
def check_01e10a361e8c_71 : Branch := ⟨.db, "", "公安机关交通管理部门及其交通警察、交通协管组织", "公正、严格、文明执法", "滥用职权"⟩
theorem rule_01e10a361e8c_71 (e) :
    evaluate check_01e10a361e8c_71 e = .opposed ↔ Violated check_01e10a361e8c_71 e :=
  conflict_iff _ _
example : tests check_01e10a361e8c_71 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《重庆市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abc89b1115b
原文节选
第二十四条（节选）　车载智能终端具备在线支付功能的，不得拒绝乘客使用终端支付运费。
分句条件禁止
-/
def check_054a00526d21_24 : Branch := ⟨.b, "车载智能终端具备在线支付功能的", "", "拒绝乘客使用终端支付运费", ""⟩
theorem rule_054a00526d21_24 (e) :
    evaluate check_054a00526d21_24 e = .opposed ↔ Violated check_054a00526d21_24 e :=
  conflict_iff _ _
example : tests check_054a00526d21_24 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abc89b1115b
原文节选
第三十七条（节选）　货运配载服务经营者应当及时、真实、准确地向货主或者车主双方提供货源、运力信息，不得违规为无营运证件的车辆配载货物。
义务与禁止
-/
def check_054a00526d21_37 : Branch := ⟨.db, "", "货运配载服务经营者", "及时、真实、准确地向货主或者车主双方提供货源、运力信息", "违规为无营运证件的车辆配载货物"⟩
theorem rule_054a00526d21_37 (e) :
    evaluate check_054a00526d21_37 e = .opposed ↔ Violated check_054a00526d21_37 e :=
  conflict_iff _ _
example : tests check_054a00526d21_37 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《重庆市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abc89b1115b
原文节选
第六十七条（节选）　交通运输综合行政执法人员在道路及道路运输站（场）等地实施监督检查时，应当有二名以上人员参加，并出示统一的行政执法证件。
条件下的两项义务
-/
def check_054a00526d21_67 : Branch := ⟨.dd, "交通运输综合行政执法人员在道路及道路运输站（场）等地实施监督检查时", "", "有二名以上人员参加", "出示统一的行政执法证件"⟩
theorem rule_054a00526d21_67 (e) :
    evaluate check_054a00526d21_67 e = .opposed ↔ Violated check_054a00526d21_67 e :=
  conflict_iff _ _
example : tests check_054a00526d21_67 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abc89b1115b
原文节选
第九十一条（节选）　无法联系车辆所有人的，应当通过公共媒体公告认领。
分句条件义务
-/
def check_054a00526d21_91 : Branch := ⟨.d, "无法联系车辆所有人的", "", "通过公共媒体公告认领", ""⟩
theorem rule_054a00526d21_91 (e) :
    evaluate check_054a00526d21_91 e = .opposed ↔ Violated check_054a00526d21_91 e :=
  conflict_iff _ _
example : tests check_054a00526d21_91 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dcd599484874
原文节选
第四十二条（节选）　快递运单填写内容不完整的，不得收寄。
分句条件禁止
-/
def check_579a902cfc87_42 : Branch := ⟨.b, "快递运单填写内容不完整的", "", "收寄", ""⟩
theorem rule_579a902cfc87_42 (e) :
    evaluate check_579a902cfc87_42 e = .opposed ↔ Violated check_579a902cfc87_42 e :=
  conflict_iff _ _
example : tests check_579a902cfc87_42 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffddfc0a0325d
原文节选
第二十条（节选）　给铁路运输企业造成损失的，应当依法给予赔偿。
分句条件义务
-/
def check_a86ce9b2de09_20 : Branch := ⟨.d, "给铁路运输企业造成损失的", "", "依法给予赔偿", ""⟩
theorem rule_a86ce9b2de09_20 (e) :
    evaluate check_a86ce9b2de09_20 e = .opposed ↔ Violated check_a86ce9b2de09_20 e :=
  conflict_iff _ _
example : tests check_a86ce9b2de09_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffddfc0a0325d
原文节选
第二十九条（节选）　丧失使用价值或者危害铁路安全的，应当依法予以拆除或者填堵。
分句条件义务
-/
def check_a86ce9b2de09_29 : Branch := ⟨.d, "丧失使用价值或者危害铁路安全的", "", "依法予以拆除或者填堵", ""⟩
theorem rule_a86ce9b2de09_29 (e) :
    evaluate check_a86ce9b2de09_29 e = .opposed ↔ Violated check_a86ce9b2de09_29 e :=
  conflict_iff _ _
example : tests check_a86ce9b2de09_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffddfc0a0325d
原文节选
第三十七条（节选）　铁路运输企业依法使用的无线电频率受到有害干扰的，应当立即采取排查措施并报告无线电管理机构、铁路安全监管部门；
分句条件义务
-/
def check_a86ce9b2de09_37 : Branch := ⟨.d, "铁路运输企业依法使用的无线电频率受到有害干扰的", "", "立即采取排查措施并报告无线电管理机构、铁路安全监管部门", ""⟩
theorem rule_a86ce9b2de09_37 (e) :
    evaluate check_a86ce9b2de09_37 e = .opposed ↔ Violated check_a86ce9b2de09_37 e :=
  conflict_iff _ _
example : tests check_a86ce9b2de09_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffddfc0a0325d
原文节选
第三十九条（节选）　不属于职责范围内的，应当及时通报铁路运输企业和铁路安全监管部门处理。
分句条件义务
-/
def check_a86ce9b2de09_39 : Branch := ⟨.d, "不属于职责范围内的", "", "及时通报铁路运输企业和铁路安全监管部门处理", ""⟩
theorem rule_a86ce9b2de09_39 (e) :
    evaluate check_a86ce9b2de09_39 e = .opposed ↔ Violated check_a86ce9b2de09_39 e :=
  conflict_iff _ _
example : tests check_a86ce9b2de09_39 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市防汛抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3ad8247fbb
原文节选
第二十三条（节选）　旱情缓解后，市、区县（自治县）人民政府防汛抗旱指挥机构应当宣布结束紧急抗旱期，并及时报告上一级人民政府防汛抗旱指挥机构。
条件下的两项义务
-/
def check_fc6ab9ce9327_23 : Branch := ⟨.dd, "旱情缓解后", "市、区县（自治县）人民政府防汛抗旱指挥机构", "宣布结束紧急抗旱期", "及时报告上一级人民政府防汛抗旱指挥机构"⟩
theorem rule_fc6ab9ce9327_23 (e) :
    evaluate check_fc6ab9ce9327_23 e = .opposed ↔ Violated check_fc6ab9ce9327_23 e :=
  conflict_iff _ _
example : tests check_fc6ab9ce9327_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市防汛抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3ad8247fbb
原文节选
第三十二条（节选）　旱情解除后，应当立即停止临时应急供水措施。
分句条件义务
-/
def check_fc6ab9ce9327_32 : Branch := ⟨.d, "旱情解除后", "", "立即停止临时应急供水措施", ""⟩
theorem rule_fc6ab9ce9327_32 (e) :
    evaluate check_fc6ab9ce9327_32 e = .opposed ↔ Violated check_fc6ab9ce9327_32 e :=
  conflict_iff _ _
example : tests check_fc6ab9ce9327_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128552fd01498
原文节选
第二十三条（节选）　在进行集体协商期间，用人单位及其职工应当维护本用人单位正常的生产、经营秩序，不得采取任何影响生产、工作秩序或者社会稳定的行为。
条件下的义务与禁止
-/
def check_eb6d09f35f2d_23 : Branch := ⟨.db, "在进行集体协商期间", "用人单位及其职工", "维护本用人单位正常的生产、经营秩序", "采取任何影响生产、工作秩序或者社会稳定的行为"⟩
theorem rule_eb6d09f35f2d_23 (e) :
    evaluate check_eb6d09f35f2d_23 e = .opposed ↔ Violated check_eb6d09f35f2d_23 e :=
  conflict_iff _ _
example : tests check_eb6d09f35f2d_23 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市青年创业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9acb5e92831
原文节选
第二十七条（节选）　对有再创业意愿的，应当提供创业培训、创业指导等帮扶服务。
分句条件义务
-/
def check_ea51b41c1ea1_27 : Branch := ⟨.d, "对有再创业意愿的", "", "提供创业培训、创业指导等帮扶服务", ""⟩
theorem rule_ea51b41c1ea1_27 (e) :
    evaluate check_ea51b41c1ea1_27 e = .opposed ↔ Violated check_ea51b41c1ea1_27 e :=
  conflict_iff _ _
example : tests check_ea51b41c1ea1_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128085d234a52
原文节选
第二十条（节选）　发现未能有效实施的，应当及时纠正、处理。
分句条件义务
-/
def check_004e049e1fa0_20 : Branch := ⟨.d, "发现未能有效实施的", "", "及时纠正、处理", ""⟩
theorem rule_004e049e1fa0_20 (e) :
    evaluate check_004e049e1fa0_20 e = .opposed ↔ Violated check_004e049e1fa0_20 e :=
  conflict_iff _ _
example : tests check_004e049e1fa0_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1df4431ad
原文节选
第三十六条（节选）　市、区县（自治县）人大常委会审议审计工作报告时，有关被审计单位主要负责人应当到会听取意见，并接受人大常委会组成人员的询问。
条件下的两项义务
-/
def check_cba3fcc5f6a4_36 : Branch := ⟨.dd, "市、区县（自治县）人大常委会审议审计工作报告时", "有关被审计单位主要负责人", "到会听取意见", "接受人大常委会组成人员的询问"⟩
theorem rule_cba3fcc5f6a4_36 (e) :
    evaluate check_cba3fcc5f6a4_36 e = .opposed ↔ Violated check_cba3fcc5f6a4_36 e :=
  conflict_iff _ _
example : tests check_cba3fcc5f6a4_36 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1df4431ad
原文节选
第三十七条（节选）　市、区县（自治县）人大常委会在审议审计查出问题整改情况报告时，有关被审计单位和政府审计部门有关负责人应当到会听取意见，并接受人大常委会组成人员的询问。
条件下的两项义务
-/
def check_cba3fcc5f6a4_37 : Branch := ⟨.dd, "市、区县（自治县）人大常委会在审议审计查出问题整改情况报告时", "有关被审计单位和政府审计部门有关负责人", "到会听取意见", "接受人大常委会组成人员的询问"⟩
theorem rule_cba3fcc5f6a4_37 (e) :
    evaluate check_cba3fcc5f6a4_37 e = .opposed ↔ Violated check_cba3fcc5f6a4_37 e :=
  conflict_iff _ _
example : tests check_cba3fcc5f6a4_37 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1df4431ad
原文节选
第三十八条（节选）　决算草案未获本级人大常委会通过的，政府应当对决算草案进行修改，重新提请下一次人大常委会会议审查批准。
分句条件义务
-/
def check_cba3fcc5f6a4_38 : Branch := ⟨.d, "决算草案未获本级人大常委会通过的", "政府", "对决算草案进行修改，重新提请下一次人大常委会会议审查批准", ""⟩
theorem rule_cba3fcc5f6a4_38 (e) :
    evaluate check_cba3fcc5f6a4_38 e = .opposed ↔ Violated check_cba3fcc5f6a4_38 e :=
  conflict_iff _ _
example : tests check_cba3fcc5f6a4_38 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019ff47326b03423
原文节选
第二十五条（节选）　学校决定对未成年学生采取管理教育措施的，应当及时告知其父母或者其他监护人；
分句条件义务
-/
def check_da9d7d22325c_25 : Branch := ⟨.d, "学校决定对未成年学生采取管理教育措施的", "", "及时告知其父母或者其他监护人", ""⟩
theorem rule_da9d7d22325c_25 (e) :
    evaluate check_da9d7d22325c_25 e = .opposed ↔ Violated check_da9d7d22325c_25 e :=
  conflict_iff _ _
example : tests check_da9d7d22325c_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019ff47326b03423
原文节选
第二十七条（节选）　无正当理由的，学校和未成年学生的父母或者其他监护人应当督促其返校学习。
分句条件义务
-/
def check_da9d7d22325c_27 : Branch := ⟨.d, "无正当理由的", "学校和未成年学生的父母或者其他监护人", "督促其返校学习", ""⟩
theorem rule_da9d7d22325c_27 (e) :
    evaluate check_da9d7d22325c_27 e = .opposed ↔ Violated check_da9d7d22325c_27 e :=
  conflict_iff _ _
example : tests check_da9d7d22325c_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019ff47326b03423
原文节选
第二十八条（节选）　无法与其父母或者其他监护人、学校取得联系的，应当护送未成年人到未成年人救助保护机构接受救助。
分句条件义务
-/
def check_da9d7d22325c_28 : Branch := ⟨.d, "无法与其父母或者其他监护人、学校取得联系的", "", "护送未成年人到未成年人救助保护机构接受救助", ""⟩
theorem rule_da9d7d22325c_28 (e) :
    evaluate check_da9d7d22325c_28 e = .opposed ↔ Violated check_da9d7d22325c_28 e :=
  conflict_iff _ _
example : tests check_da9d7d22325c_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019ff47326b03423
原文节选
第三十条（节选）　发现该团伙有违法犯罪嫌疑的，应当立即向公安机关报告。
分句条件义务
-/
def check_da9d7d22325c_30 : Branch := ⟨.d, "发现该团伙有违法犯罪嫌疑的", "", "立即向公安机关报告", ""⟩
theorem rule_da9d7d22325c_30 (e) :
    evaluate check_da9d7d22325c_30 e = .opposed ↔ Violated check_da9d7d22325c_30 e :=
  conflict_iff _ _
example : tests check_da9d7d22325c_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019ff47326b03423
原文节选
第三十二条（节选）　学校发现未成年学生有严重不良行为的，应当及时制止，并向公安机关报告。
条件下的两项义务
-/
def check_da9d7d22325c_32 : Branch := ⟨.dd, "学校发现未成年学生有严重不良行为的", "", "及时制止", "向公安机关报告"⟩
theorem rule_da9d7d22325c_32 (e) :
    evaluate check_da9d7d22325c_32 e = .opposed ↔ Violated check_da9d7d22325c_32 e :=
  conflict_iff _ _
example : tests check_da9d7d22325c_32 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d64279f059a
原文节选
第二十七条（节选）　已经建设的，应当按照风景名胜区规划，逐步迁出。
分句条件义务
-/
def check_582f013a7e63_27 : Branch := ⟨.d, "已经建设的", "", "按照风景名胜区规划，逐步迁出", ""⟩
theorem rule_582f013a7e63_27 (e) :
    evaluate check_582f013a7e63_27 e = .opposed ↔ Violated check_582f013a7e63_27 e :=
  conflict_iff _ _
example : tests check_582f013a7e63_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d64279f059a
原文节选
第四十条（节选）　风景名胜区管理机构不得从事以营利为目的的经营活动，不得将规划、管理和监督等职能委托给企业或者个人行使。
两项禁止
-/
def check_582f013a7e63_40 : Branch := ⟨.bb, "", "风景名胜区管理机构", "从事以营利为目的的经营活动", "将规划、管理和监督等职能委托给企业或者个人行使"⟩
theorem rule_582f013a7e63_40 (e) :
    evaluate check_582f013a7e63_40 e = .opposed ↔ Violated check_582f013a7e63_40 e :=
  conflict_iff _ _
example : tests check_582f013a7e63_40 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《重庆市食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb49cf3c37
原文节选
第十九条（节选）　食品小作坊生产加工散装食品的，应当在盛放该食品的容器上采用贴标或者挂牌等方式标识生产者名称、产品名称、生产日期、保质期、贮存条件等信息；
分句条件义务
-/
def check_979be1d2888f_19 : Branch := ⟨.d, "食品小作坊生产加工散装食品的", "", "在盛放该食品的容器上采用贴标或者挂牌等方式标识生产者名称、产品名称、生产日期、保质期、贮存条件等信息", ""⟩
theorem rule_979be1d2888f_19 (e) :
    evaluate check_979be1d2888f_19 e = .opposed ↔ Violated check_979be1d2888f_19 e :=
  conflict_iff _ _
example : tests check_979be1d2888f_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb49cf3c37
原文节选
第三十二条（节选）　在学校、医院、建筑工地、居民住宅区、旅游景区等特定区域内从事食品经营活动的，应当征得特定区域管理者同意，并遵守管理者的相关要求。
条件下的两项义务
-/
def check_979be1d2888f_32 : Branch := ⟨.dd, "在学校、医院、建筑工地、居民住宅区、旅游景区等特定区域内从事食品经营活动的", "", "征得特定区域管理者同意", "遵守管理者的相关要求"⟩
theorem rule_979be1d2888f_32 (e) :
    evaluate check_979be1d2888f_32 e = .opposed ↔ Violated check_979be1d2888f_32 e :=
  conflict_iff _ _
example : tests check_979be1d2888f_32 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆火锅产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d9027e98647ce
原文节选
第十四条（节选）　火锅餐饮经营者应当严格执行餐饮服务食品安全标准，不得使用不符合法律、法规或者食品安全标准的食品、食品添加剂以及食品相关产品。
义务与禁止
-/
def check_e17ec1af8ed5_14 : Branch := ⟨.db, "", "火锅餐饮经营者", "严格执行餐饮服务食品安全标准", "使用不符合法律、法规或者食品安全标准的食品、食品添加剂以及食品相关产品"⟩
theorem rule_e17ec1af8ed5_14 (e) :
    evaluate check_e17ec1af8ed5_14 e = .opposed ↔ Violated check_e17ec1af8ed5_14 e :=
  conflict_iff _ _
example : tests check_e17ec1af8ed5_14 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

end LocalLaw.Supplement
