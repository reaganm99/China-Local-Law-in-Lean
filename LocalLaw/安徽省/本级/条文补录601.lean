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

/- 《安徽创新型省份建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa27bec2d25a9
原文节选
第四十三条（节选）　面向社会设立科学技术奖的，应当坚持依法办奖、公益为本、诚实守信原则，并及时向科学技术行政部门书面报告。
条件下的两项义务
-/
def check_409956503a72_43 : Branch := ⟨.dd, "面向社会设立科学技术奖的", "", "坚持依法办奖、公益为本、诚实守信原则", "及时向科学技术行政部门书面报告"⟩
theorem rule_409956503a72_43 (e) :
    evaluate check_409956503a72_43 e = .opposed ↔ Violated check_409956503a72_43 e :=
  conflict_iff _ _
example : tests check_409956503a72_43 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de6ba41d31
原文节选
第十八条（节选）　对可能形成战略性新兴产业的，应当优先扶持或者组织实施。
分句条件义务
-/
def check_f5980266d9bc_18 : Branch := ⟨.d, "对可能形成战略性新兴产业的", "", "优先扶持或者组织实施", ""⟩
theorem rule_f5980266d9bc_18 (e) :
    evaluate check_f5980266d9bc_18 e = .opposed ↔ Violated check_f5980266d9bc_18 e :=
  conflict_iff _ _
example : tests check_f5980266d9bc_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de6ba41d31
原文节选
第三十条（节选）　经调解达成协议的，管理专利工作的部门应当制作调解书；
分句条件义务
-/
def check_f5980266d9bc_30 : Branch := ⟨.d, "经调解达成协议的", "管理专利工作的部门", "制作调解书", ""⟩
theorem rule_f5980266d9bc_30 (e) :
    evaluate check_f5980266d9bc_30 e = .opposed ↔ Violated check_f5980266d9bc_30 e :=
  conflict_iff _ _
example : tests check_f5980266d9bc_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de6ba41d31
原文节选
第四十条（节选）　中介机构从事专利代理等专利服务的，应当具备国家规定的资质，并依法办理登记注册手续。
条件下的两项义务
-/
def check_f5980266d9bc_40 : Branch := ⟨.dd, "中介机构从事专利代理等专利服务的", "", "具备国家规定的资质", "依法办理登记注册手续"⟩
theorem rule_f5980266d9bc_40 (e) :
    evaluate check_f5980266d9bc_40 e = .opposed ↔ Violated check_f5980266d9bc_40 e :=
  conflict_iff _ _
example : tests check_f5980266d9bc_40 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e4bdb76126
原文节选
第二十五条（节选）　未经审查批准，不得发布。
分句条件禁止
-/
def check_bf5cddcf6d71_25 : Branch := ⟨.b, "未经审查批准", "", "发布", ""⟩
theorem rule_bf5cddcf6d71_25 (e) :
    evaluate check_bf5cddcf6d71_25 e = .opposed ↔ Violated check_bf5cddcf6d71_25 e :=
  conflict_iff _ _
example : tests check_bf5cddcf6d71_25 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省人民代表大会常务委员会立法征求意见工作规定》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c308c5451c0
原文节选
第四条（节选）　编制立法规划、年度立法计划草案时，省人民代表大会常务委员会（以下简称省人大常委会）法制工作委员会应当通过安徽人大网站或者其他媒体向社会公开征求意见建议；
分句条件义务
-/
def check_b4219dd11694_4 : Branch := ⟨.d, "编制立法规划、年度立法计划草案时", "省人民代表大会常务委员会（以下简称省人大常委会）法制工作委员会", "通过安徽人大网站或者其他媒体向社会公开征求意见建议", ""⟩
theorem rule_b4219dd11694_4 (e) :
    evaluate check_b4219dd11694_4 e = .opposed ↔ Violated check_b4219dd11694_4 e :=
  conflict_iff _ _
example : tests check_b4219dd11694_4 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dce578ea3239
原文节选
第十二条（节选）　未获得批准的，不得缺席会议。
分句条件禁止
-/
def check_31e115af7719_12 : Branch := ⟨.b, "未获得批准的", "", "缺席会议", ""⟩
theorem rule_31e115af7719_12 (e) :
    evaluate check_31e115af7719_12 e = .opposed ↔ Violated check_31e115af7719_12 e :=
  conflict_iff _ _
example : tests check_31e115af7719_12 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975214eb6b3a11
原文节选
第二十五条（节选）　需要作出答复的，有关机关应当在两个月内将办理结果书面报告常务委员会。
分句条件义务
-/
def check_2ae63ddb6c9a_25 : Branch := ⟨.d, "需要作出答复的", "有关机关", "在两个月内将办理结果书面报告常务委员会", ""⟩
theorem rule_2ae63ddb6c9a_25 (e) :
    evaluate check_2ae63ddb6c9a_25 e = .opposed ↔ Violated check_2ae63ddb6c9a_25 e :=
  conflict_iff _ _
example : tests check_2ae63ddb6c9a_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省价格条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941afdb9f67646
原文节选
第十九条（节选）　制定、调整专业技术性较强的商品和服务价格时，应当聘请专家进行论证。
分句条件义务
-/
def check_a3d6ad48f021_19 : Branch := ⟨.d, "制定、调整专业技术性较强的商品和服务价格时", "", "聘请专家进行论证", ""⟩
theorem rule_a3d6ad48f021_19 (e) :
    evaluate check_a3d6ad48f021_19 e = .opposed ↔ Violated check_a3d6ad48f021_19 e :=
  conflict_iff _ _
example : tests check_a3d6ad48f021_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df31ed1e0b
原文节选
第三十六条（节选）　需要整改的，应当采取措施整改，并在三十日内将整改情况予以公开。
条件下的两项义务
-/
def check_a57eea822575_36 : Branch := ⟨.dd, "需要整改的", "", "采取措施整改", "在三十日内将整改情况予以公开"⟩
theorem rule_a57eea822575_36 (e) :
    evaluate check_a57eea822575_36 e = .opposed ↔ Violated check_a57eea822575_36 e :=
  conflict_iff _ _
example : tests check_a57eea822575_36 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df31ed1e0b
原文节选
第五十一条（节选）　造成损失的，应当依法承担赔偿责任；
分句条件义务
-/
def check_a57eea822575_51 : Branch := ⟨.d, "造成损失的", "", "依法承担赔偿责任", ""⟩
theorem rule_a57eea822575_51 (e) :
    evaluate check_a57eea822575_51 e = .opposed ↔ Violated check_a57eea822575_51 e :=
  conflict_iff _ _
example : tests check_a57eea822575_51 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941afee0d77653
原文节选
第五十四条（节选）　确需采取普遍停产、停业措施的，应当合理确定实施范围和期限。
分句条件义务
-/
def check_7582db11e014_54 : Branch := ⟨.d, "确需采取普遍停产、停业措施的", "", "合理确定实施范围和期限", ""⟩
theorem rule_7582db11e014_54 (e) :
    evaluate check_7582db11e014_54 e = .opposed ↔ Violated check_7582db11e014_54 e :=
  conflict_iff _ _
example : tests check_7582db11e014_54 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941afee0d77653
原文节选
第五十八条（节选）　因国家利益、社会公共利益需要改变政策承诺、合同约定的，应当依照法定权限和程序进行，并依法对市场主体因此受到的损失予以补偿；
条件下的两项义务
-/
def check_7582db11e014_58 : Branch := ⟨.dd, "因国家利益、社会公共利益需要改变政策承诺、合同约定的", "", "依照法定权限和程序进行", "依法对市场主体因此受到的损失予以补偿"⟩
theorem rule_7582db11e014_58 (e) :
    evaluate check_7582db11e014_58 e = .opposed ↔ Violated check_7582db11e014_58 e :=
  conflict_iff _ _
example : tests check_7582db11e014_58 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省传统村落保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966169c98d1985
原文节选
第十四条（节选）　申报前，应当经村（居）民会议或者村民代表会议讨论同意。
分句条件义务
-/
def check_83b51928d353_14 : Branch := ⟨.d, "申报前", "", "经村（居）民会议或者村民代表会议讨论同意", ""⟩
theorem rule_83b51928d353_14 (e) :
    evaluate check_83b51928d353_14 e = .opposed ↔ Violated check_83b51928d353_14 e :=
  conflict_iff _ _
example : tests check_83b51928d353_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省传统村落保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966169c98d1985
原文节选
第十八条（节选）　传统村落的村庄规划在报送审批前，组织编制机关应当就传统村落保护传承利用专篇内容征求住房城乡建设、文化和旅游等相关领域专家的意见，并在报送审批的材料中附具专家意见采纳情况。
条件下的两项义务
-/
def check_83b51928d353_18 : Branch := ⟨.dd, "传统村落的村庄规划在报送审批前", "组织编制机关", "就传统村落保护传承利用专篇内容征求住房城乡建设、文化和旅游等相关领域专家的意见", "在报送审批的材料中附具专家意见采纳情况"⟩
theorem rule_83b51928d353_18 (e) :
    evaluate check_83b51928d353_18 e = .opposed ↔ Violated check_83b51928d353_18 e :=
  conflict_iff _ _
example : tests check_83b51928d353_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省促进战略性新兴产业集聚发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b4dab6e48
原文节选
第五十七条（节选）　超出职权范围的，应当及时提请上级政府及其有关部门解决。
分句条件义务
-/
def check_7e7f5cd456b2_57 : Branch := ⟨.d, "超出职权范围的", "", "及时提请上级政府及其有关部门解决", ""⟩
theorem rule_7e7f5cd456b2_57 (e) :
    evaluate check_7e7f5cd456b2_57 e = .opposed ↔ Violated check_7e7f5cd456b2_57 e :=
  conflict_iff _ _
example : tests check_7e7f5cd456b2_57 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省促进茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ecf4579ca10f1
原文节选
第二十二条（节选）　经检测不符合茶叶质量安全标准的，应当及时采取管控措施，且不得销售。
条件下的义务与禁止
-/
def check_0bfba7b0e29b_22 : Branch := ⟨.db, "经检测不符合茶叶质量安全标准的", "", "及时采取管控措施", "销售"⟩
theorem rule_0bfba7b0e29b_22 (e) :
    evaluate check_0bfba7b0e29b_22 e = .opposed ↔ Violated check_0bfba7b0e29b_22 e :=
  conflict_iff _ _
example : tests check_0bfba7b0e29b_22 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省保护公民举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce03450e06
原文节选
第八条（节选）　检察机关和监察机关不得将举报材料转给被举报单位和被举报人，不得向被举报人及其亲属或其他人员泄露举报内容和举报人的情况。
两项禁止
-/
def check_16e73e429b23_8 : Branch := ⟨.bb, "", "检察机关和监察机关", "将举报材料转给被举报单位和被举报人", "向被举报人及其亲属或其他人员泄露举报内容和举报人的情况"⟩
theorem rule_16e73e429b23_8 (e) :
    evaluate check_16e73e429b23_8 e = .opposed ↔ Violated check_16e73e429b23_8 e :=
  conflict_iff _ _
example : tests check_16e73e429b23_8 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《安徽省信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf473f0f2b
原文节选
第十四条（节选）　投资主管部门在审批或者核准前，应当会同同级信息化主管部门组织相关专家进行评审。
分句条件义务
-/
def check_37bd207a107a_14 : Branch := ⟨.d, "投资主管部门在审批或者核准前", "", "会同同级信息化主管部门组织相关专家进行评审", ""⟩
theorem rule_37bd207a107a_14 (e) :
    evaluate check_37bd207a107a_14 e = .opposed ↔ Violated check_37bd207a107a_14 e :=
  conflict_iff _ _
example : tests check_37bd207a107a_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf473f0f2b
原文节选
第十五条（节选）　信息工程建设单位不得将工程发包给不具备相应资质的单位，不得将工程肢解发包。
两项禁止
-/
def check_37bd207a107a_15 : Branch := ⟨.bb, "", "信息工程建设单位", "将工程发包给不具备相应资质的单位", "将工程肢解发包"⟩
theorem rule_37bd207a107a_15 (e) :
    evaluate check_37bd207a107a_15 e = .opposed ↔ Violated check_37bd207a107a_15 e :=
  conflict_iff _ _
example : tests check_37bd207a107a_15 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《安徽省公证条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165121c2f380032
原文节选
第十九条（节选）　不予受理的，应当说明理由，并书面告知申请人。
条件下的两项义务
-/
def check_76c26e2caae5_19 : Branch := ⟨.dd, "不予受理的", "", "说明理由", "书面告知申请人"⟩
theorem rule_76c26e2caae5_19 (e) :
    evaluate check_76c26e2caae5_19 e = .opposed ↔ Violated check_76c26e2caae5_19 e :=
  conflict_iff _ _
example : tests check_76c26e2caae5_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省公路安全保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301651226c0260037
原文节选
第十条（节选）　公路两侧无边沟的，应当确定自路缘石或者坡脚线外缘起不少于一米的公路用地。
分句条件义务
-/
def check_1546c9175fe3_10 : Branch := ⟨.d, "公路两侧无边沟的", "", "确定自路缘石或者坡脚线外缘起不少于一米的公路用地", ""⟩
theorem rule_1546c9175fe3_10 (e) :
    evaluate check_1546c9175fe3_10 e = .opposed ↔ Violated check_1546c9175fe3_10 e :=
  conflict_iff _ _
example : tests check_1546c9175fe3_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省公路安全保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301651226c0260037
原文节选
第十五条（节选）　影响交通安全的，应当及时报告公安交通管理部门。
分句条件义务
-/
def check_1546c9175fe3_15 : Branch := ⟨.d, "影响交通安全的", "", "及时报告公安交通管理部门", ""⟩
theorem rule_1546c9175fe3_15 (e) :
    evaluate check_1546c9175fe3_15 e = .opposed ↔ Violated check_1546c9175fe3_15 e :=
  conflict_iff _ _
example : tests check_1546c9175fe3_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省公路安全保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301651226c0260037
原文节选
第十九条（节选）　确需占用的，应当报县级以上人民政府交通运输主管部门批准，并按照公路工程技术标准重建排水设施；
条件下的两项义务
-/
def check_1546c9175fe3_19 : Branch := ⟨.dd, "确需占用的", "", "报县级以上人民政府交通运输主管部门批准", "按照公路工程技术标准重建排水设施"⟩
theorem rule_1546c9175fe3_19 (e) :
    evaluate check_1546c9175fe3_19 e = .opposed ↔ Violated check_1546c9175fe3_19 e :=
  conflict_iff _ _
example : tests check_1546c9175fe3_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省公路安全保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301651226c0260037
原文节选
第三十一条（节选）　经检测达不到原设定标准的，应当设置明显的限载、绕行标志，并采取维修和加固等措施；
条件下的两项义务
-/
def check_1546c9175fe3_31 : Branch := ⟨.dd, "经检测达不到原设定标准的", "", "设置明显的限载、绕行标志", "采取维修和加固等措施"⟩
theorem rule_1546c9175fe3_31 (e) :
    evaluate check_1546c9175fe3_31 e = .opposed ↔ Violated check_1546c9175fe3_31 e :=
  conflict_iff _ _
example : tests check_1546c9175fe3_31 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省公路安全保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301651226c0260037
原文节选
第四十条（节选）　执行清障救援任务时，应当开启标志灯具和危险报警闪光灯，并设置必要的安全警戒区。
条件下的两项义务
-/
def check_1546c9175fe3_40 : Branch := ⟨.dd, "执行清障救援任务时", "", "开启标志灯具和危险报警闪光灯", "设置必要的安全警戒区"⟩
theorem rule_1546c9175fe3_40 (e) :
    evaluate check_1546c9175fe3_40 e = .opposed ↔ Violated check_1546c9175fe3_40 e :=
  conflict_iff _ _
example : tests check_1546c9175fe3_40 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省公路安全保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301651226c0260037
原文节选
第四十二条（节选）　有关单位和个人应当配合，不得拒绝、阻碍。
义务与禁止
-/
def check_1546c9175fe3_42 : Branch := ⟨.db, "", "有关单位和个人", "配合", "拒绝、阻碍"⟩
theorem rule_1546c9175fe3_42 (e) :
    evaluate check_1546c9175fe3_42 e = .opposed ↔ Violated check_1546c9175fe3_42 e :=
  conflict_iff _ _
example : tests check_1546c9175fe3_42 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《安徽省关于律师执业的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d99cf0c53
原文节选
第四条（节选）　任何组织和个人不得干涉、阻挠律师依法执业，不得侵害律师的合法权益。
两项禁止
-/
def check_24e6fb19d3e7_4 : Branch := ⟨.bb, "", "任何组织和个人", "干涉、阻挠律师依法执业", "侵害律师的合法权益"⟩
theorem rule_24e6fb19d3e7_4 (e) :
    evaluate check_24e6fb19d3e7_4 e = .opposed ↔ Violated check_24e6fb19d3e7_4 e :=
  conflict_iff _ _
example : tests check_24e6fb19d3e7_4 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《安徽省内部审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9c1470a96
原文节选
第十三条（节选）　内部审计人员不得从事可能影响其依法履行职责的经营管理或者财务工作，不得参与原经办业务的审计事项。
两项禁止
-/
def check_403083af73ea_13 : Branch := ⟨.bb, "", "内部审计人员", "从事可能影响其依法履行职责的经营管理或者财务工作", "参与原经办业务的审计事项"⟩
theorem rule_403083af73ea_13 (e) :
    evaluate check_403083af73ea_13 e = .opposed ↔ Violated check_403083af73ea_13 e :=
  conflict_iff _ _
example : tests check_403083af73ea_13 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《安徽省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841b7790137
原文节选
第八条（节选）　给农业机械使用者造成损失的，应当依法赔偿。
分句条件义务
-/
def check_ad99656251ee_8 : Branch := ⟨.d, "给农业机械使用者造成损失的", "", "依法赔偿", ""⟩
theorem rule_ad99656251ee_8 (e) :
    evaluate check_ad99656251ee_8 e = .opposed ↔ Violated check_ad99656251ee_8 e :=
  conflict_iff _ _
example : tests check_ad99656251ee_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841b7790137
原文节选
第三十一条（节选）　已登记的拖拉机达到国家强制报废标准的，农机监理机构应当在报废期满二个月前，通知拖拉机所有人办理注销登记。
分句条件义务
-/
def check_ad99656251ee_31 : Branch := ⟨.d, "已登记的拖拉机达到国家强制报废标准的", "农机监理机构", "在报废期满二个月前，通知拖拉机所有人办理注销登记", ""⟩
theorem rule_ad99656251ee_31 (e) :
    evaluate check_ad99656251ee_31 e = .opposed ↔ Violated check_ad99656251ee_31 e :=
  conflict_iff _ _
example : tests check_ad99656251ee_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176075111622e2c
原文节选
第二十三条（节选）　检测合格的，应当附具检测合格证明，并标注产品的名称、产地、生产单位和生产日期；
条件下的两项义务
-/
def check_a962fe5dc407_23 : Branch := ⟨.dd, "检测合格的", "", "附具检测合格证明", "标注产品的名称、产地、生产单位和生产日期"⟩
theorem rule_a962fe5dc407_23 (e) :
    evaluate check_a962fe5dc407_23 e = .opposed ↔ Violated check_a962fe5dc407_23 e :=
  conflict_iff _ _
example : tests check_a962fe5dc407_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06e7ce77ccf
原文节选
第三十二条（节选）　广告经营者、广告发布者明知或者应知广告虚假仍设计、制作、发布的，应当依法承担连带责任。
分句条件义务
-/
def check_13d312b14424_32 : Branch := ⟨.d, "广告经营者、广告发布者明知或者应知广告虚假仍设计、制作、发布的", "", "依法承担连带责任", ""⟩
theorem rule_13d312b14424_32 (e) :
    evaluate check_13d312b14424_32 e = .opposed ↔ Violated check_13d312b14424_32 e :=
  conflict_iff _ _
example : tests check_13d312b14424_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecec82c190887
原文节选
第十九条（节选）　未经验收或者验收不合格的，不得交付使用。
分句条件禁止
-/
def check_77511b143c63_19 : Branch := ⟨.b, "未经验收或者验收不合格的", "", "交付使用", ""⟩
theorem rule_77511b143c63_19 (e) :
    evaluate check_77511b143c63_19 e = .opposed ↔ Violated check_77511b143c63_19 e :=
  conflict_iff _ _
example : tests check_77511b143c63_19 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecec82c190887
原文节选
第三十三条（节选）　任何单位和个人不得擅自占用、挖掘农村公路，不得损坏或者擅自移动、涂改农村公路附属设施。
两项禁止
-/
def check_77511b143c63_33 : Branch := ⟨.bb, "", "任何单位和个人", "擅自占用、挖掘农村公路", "损坏或者擅自移动、涂改农村公路附属设施"⟩
theorem rule_77511b143c63_33 (e) :
    evaluate check_77511b143c63_33 e = .opposed ↔ Violated check_77511b143c63_33 e :=
  conflict_iff _ _
example : tests check_77511b143c63_33 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《安徽省农村能源建设与管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846541d0574
原文节选
第三十二条（节选）　给用能单位和个人造成损失的，应当赔偿损失；
分句条件义务
-/
def check_4d620c48defe_32 : Branch := ⟨.d, "给用能单位和个人造成损失的", "", "赔偿损失", ""⟩
theorem rule_4d620c48defe_32 (e) :
    evaluate check_4d620c48defe_32 e = .opposed ↔ Violated check_4d620c48defe_32 e :=
  conflict_iff _ _
example : tests check_4d620c48defe_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省办理人民代表大会代表建议、批评和意见的规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0b26a0b0a6c
原文节选
第十条（节选）　能够解决的，应当抓紧落实；
分句条件义务
-/
def check_ae8044a84025_10 : Branch := ⟨.d, "能够解决的", "", "抓紧落实", ""⟩
theorem rule_ae8044a84025_10 (e) :
    evaluate check_ae8044a84025_10 e = .opposed ↔ Violated check_ae8044a84025_10 e :=
  conflict_iff _ _
example : tests check_ae8044a84025_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194d9fcae3a7330
原文节选
第八条（节选）　任何单位和个人不得向捐赠人摊派或者变相摊派，不得擅自改变捐赠财产的用途和受赠人。
两项禁止
-/
def check_0cd88a91fe5b_8 : Branch := ⟨.bb, "", "任何单位和个人", "向捐赠人摊派或者变相摊派", "擅自改变捐赠财产的用途和受赠人"⟩
theorem rule_0cd88a91fe5b_8 (e) :
    evaluate check_0cd88a91fe5b_8 e = .opposed ↔ Violated check_0cd88a91fe5b_8 e :=
  conflict_iff _ _
example : tests check_0cd88a91fe5b_8 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《安徽省发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101724fe51386674f
原文节选
第二十五条（节选）　对不属于其职责范围的，应当移交有处理权限的部门及时处理。
分句条件义务
-/
def check_f331111242ed_25 : Branch := ⟨.d, "对不属于其职责范围的", "", "移交有处理权限的部门及时处理", ""⟩
theorem rule_f331111242ed_25 (e) :
    evaluate check_f331111242ed_25 e = .opposed ↔ Violated check_f331111242ed_25 e :=
  conflict_iff _ _
example : tests check_f331111242ed_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221ae363fa
原文节选
第二十七条（节选）　委托人委托鉴定时，应当向司法鉴定机构出具委托书，明确鉴定对象、鉴定要求、鉴定时限等事项。
分句条件义务
-/
def check_f750bbe7913a_27 : Branch := ⟨.d, "委托人委托鉴定时", "", "向司法鉴定机构出具委托书，明确鉴定对象、鉴定要求、鉴定时限等事项", ""⟩
theorem rule_f750bbe7913a_27 (e) :
    evaluate check_f750bbe7913a_27 e = .opposed ↔ Violated check_f750bbe7913a_27 e :=
  conflict_iff _ _
example : tests check_f750bbe7913a_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0cc232d24ea
原文节选
第四十三条（节选）　质询案以口头答复的，应当由受质询机关的负责人到会答复；
分句条件义务
-/
def check_4c700194e7f5_43 : Branch := ⟨.d, "质询案以口头答复的", "", "由受质询机关的负责人到会答复", ""⟩
theorem rule_4c700194e7f5_43 (e) :
    evaluate check_4c700194e7f5_43 e = .opposed ↔ Violated check_4c700194e7f5_43 e :=
  conflict_iff _ _
example : tests check_4c700194e7f5_43 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省商会条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdad744254e60
原文节选
第十八条（节选）　县级以上人民政府及其有关部门在制定涉及行业利益的规章、公共政策、行政措施、行业发展规划或者技术标准时，应当听取相关商会的意见；
分句条件义务
-/
def check_9a2f85d84462_18 : Branch := ⟨.d, "县级以上人民政府及其有关部门在制定涉及行业利益的规章、公共政策、行政措施、行业发展规划或者技术标准时", "", "听取相关商会的意见", ""⟩
theorem rule_9a2f85d84462_18 (e) :
    evaluate check_9a2f85d84462_18 e = .opposed ↔ Violated check_9a2f85d84462_18 e :=
  conflict_iff _ _
example : tests check_9a2f85d84462_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省土地权属争议处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a503a19dd12e0
原文节选
第三十四条（节选）　调解无效的，应当报处理机关作出处理决定。
分句条件义务
-/
def check_a790cf29f769_34 : Branch := ⟨.d, "调解无效的", "", "报处理机关作出处理决定", ""⟩
theorem rule_a790cf29f769_34 (e) :
    evaluate check_a790cf29f769_34 e = .opposed ↔ Violated check_a790cf29f769_34 e :=
  conflict_iff _ _
example : tests check_a790cf29f769_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0d970d725b0
原文节选
第二十一条（节选）　法定可取水情形消除后，应当立即停止取用地下水。
分句条件义务
-/
def check_49950c55d872_21 : Branch := ⟨.d, "法定可取水情形消除后", "", "立即停止取用地下水", ""⟩
theorem rule_49950c55d872_21 (e) :
    evaluate check_49950c55d872_21 e = .opposed ↔ Violated check_49950c55d872_21 e :=
  conflict_iff _ _
example : tests check_49950c55d872_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0d970d725b0
原文节选
第二十七条（节选）　发现存在地下水污染的，应当根据调查评估结果，采取相应措施。
分句条件义务
-/
def check_49950c55d872_27 : Branch := ⟨.d, "发现存在地下水污染的", "", "根据调查评估结果，采取相应措施", ""⟩
theorem rule_49950c55d872_27 (e) :
    evaluate check_49950c55d872_27 e = .opposed ↔ Violated check_49950c55d872_27 e :=
  conflict_iff _ _
example : tests check_49950c55d872_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0d970d725b0
原文节选
第二十八条（节选）　发现地下水取水量、水位、水质等出现异常情况的，应当及时处置。
分句条件义务
-/
def check_49950c55d872_28 : Branch := ⟨.d, "发现地下水取水量、水位、水质等出现异常情况的", "", "及时处置", ""⟩
theorem rule_49950c55d872_28 (e) :
    evaluate check_49950c55d872_28 e = .opposed ↔ Violated check_49950c55d872_28 e :=
  conflict_iff _ _
example : tests check_49950c55d872_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831bdf905a6d1b
原文节选
第四十二条（节选）　非法金融活动经依法认定后，有关金融监督管理部门应当责令金融机构、地方金融组织等停止为非法金融活动提供服务；
分句条件义务
-/
def check_1397b993d278_42 : Branch := ⟨.d, "非法金融活动经依法认定后", "有关金融监督管理部门", "责令金融机构、地方金融组织等停止为非法金融活动提供服务", ""⟩
theorem rule_1397b993d278_42 (e) :
    evaluate check_1397b993d278_42 e = .opposed ↔ Violated check_1397b993d278_42 e :=
  conflict_iff _ _
example : tests check_1397b993d278_42 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9b6980a91
原文节选
第二十条（节选）　城市总体规划、镇总体规划、乡规划和村庄规划已经批准的，应当单独编制保护规划，并按照国家有关规定报批、备案。
条件下的两项义务
-/
def check_c6e0413dde15_20 : Branch := ⟨.dd, "城市总体规划、镇总体规划、乡规划和村庄规划已经批准的", "", "单独编制保护规划", "按照国家有关规定报批、备案"⟩
theorem rule_c6e0413dde15_20 (e) :
    evaluate check_c6e0413dde15_20 e = .opposed ↔ Violated check_c6e0413dde15_20 e :=
  conflict_iff _ _
example : tests check_c6e0413dde15_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc46081b14
原文节选
第九条（节选）　实施新区开发、旧城改造、大型住宅小区建设以及新建、改建、扩建机场、火车站、长途汽车客运站、码头、轨道交通等设施和旅游景点、大型商业、娱乐、文化、教育、体育等公共设施时，设区的市、县级人民政府应当按照公共汽车客运配建标准配套建设城市公共汽车客运服务设施，并与主体工程同步设计、同步建设、同步竣工、同步交付使用。
条件下的两项义务
-/
def check_6a7ae0dcc4db_9 : Branch := ⟨.dd, "实施新区开发、旧城改造、大型住宅小区建设以及新建、改建、扩建机场、火车站、长途汽车客运站、码头、轨道交通等设施和旅游景点、大型商业、娱乐、文化、教育、体育等公共设施时", "设区的市、县级人民政府", "按照公共汽车客运配建标准配套建设城市公共汽车客运服务设施", "与主体工程同步设计、同步建设、同步竣工、同步交付使用"⟩
theorem rule_6a7ae0dcc4db_9 (e) :
    evaluate check_6a7ae0dcc4db_9 e = .opposed ↔ Violated check_6a7ae0dcc4db_9 e :=
  conflict_iff _ _
example : tests check_6a7ae0dcc4db_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc46081b14
原文节选
第四十三条（节选）　造成车辆及相关设施损坏的，应当依法承担赔偿责任；
分句条件义务
-/
def check_6a7ae0dcc4db_43 : Branch := ⟨.d, "造成车辆及相关设施损坏的", "", "依法承担赔偿责任", ""⟩
theorem rule_6a7ae0dcc4db_43 (e) :
    evaluate check_6a7ae0dcc4db_43 e = .opposed ↔ Violated check_6a7ae0dcc4db_43 e :=
  conflict_iff _ _
example : tests check_6a7ae0dcc4db_43 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a50308b5d1269
原文节选
第三十三条（节选）　对不符合城市环境卫生标准的，不得开工；
分句条件禁止
-/
def check_1c86b9f9bc44_33 : Branch := ⟨.b, "对不符合城市环境卫生标准的", "", "开工", ""⟩
theorem rule_1c86b9f9bc44_33 (e) :
    evaluate check_1c86b9f9bc44_33 e = .opposed ↔ Violated check_1c86b9f9bc44_33 e :=
  conflict_iff _ _
example : tests check_1c86b9f9bc44_33 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省城市建设监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eceb8109e0743
原文节选
第十三条（节选）　建设监察人员对违法行为依法实施当场处罚的，应当当场作出行政处罚决定，并报所属建设监察主管部门备案。
条件下的两项义务
-/
def check_3ba6a20c9171_13 : Branch := ⟨.dd, "建设监察人员对违法行为依法实施当场处罚的", "", "当场作出行政处罚决定", "报所属建设监察主管部门备案"⟩
theorem rule_3ba6a20c9171_13 (e) :
    evaluate check_3ba6a20c9171_13 e = .opposed ↔ Violated check_3ba6a20c9171_13 e :=
  conflict_iff _ _
example : tests check_3ba6a20c9171_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d132d510d9
原文节选
第十九条（节选）　对不符合条件的，应当在２０日内书面答复当事人。
分句条件义务
-/
def check_3134aba95732_19 : Branch := ⟨.d, "对不符合条件的", "", "在２０日内书面答复当事人", ""⟩
theorem rule_3134aba95732_19 (e) :
    evaluate check_3134aba95732_19 e = .opposed ↔ Violated check_3134aba95732_19 e :=
  conflict_iff _ _
example : tests check_3134aba95732_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省城镇供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cbe37b0c2e
原文节选
第二十三条（节选）　在饮用水水源二级保护区内从事网箱养殖、旅游等活动的，应当按照规定采取措施，防止污染饮用水水体。
分句条件义务
-/
def check_d8df6690cc69_23 : Branch := ⟨.d, "在饮用水水源二级保护区内从事网箱养殖、旅游等活动的", "", "按照规定采取措施，防止污染饮用水水体", ""⟩
theorem rule_d8df6690cc69_23 (e) :
    evaluate check_d8df6690cc69_23 e = .opposed ↔ Violated check_d8df6690cc69_23 e :=
  conflict_iff _ _
example : tests check_d8df6690cc69_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省城镇供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cbe37b0c2e
原文节选
第四十六条（节选）　影响城镇公共供水设施安全的，建设单位或者施工单位应当与供水单位商定安全保护措施，并负责实施。
条件下的两项义务
-/
def check_d8df6690cc69_46 : Branch := ⟨.dd, "影响城镇公共供水设施安全的", "建设单位或者施工单位", "与供水单位商定安全保护措施", "负责实施"⟩
theorem rule_d8df6690cc69_46 (e) :
    evaluate check_d8df6690cc69_46 e = .opposed ↔ Violated check_d8df6690cc69_46 e :=
  conflict_iff _ _
example : tests check_d8df6690cc69_46 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a66aad02d0612
原文节选
第四十七条（节选）　燃气经营企业或者有关部门接到事故隐患报告后，应当立即处理，不得推诿。
条件下的义务与禁止
-/
def check_5a97323663a8_47 : Branch := ⟨.db, "燃气经营企业或者有关部门接到事故隐患报告后", "", "立即处理", "推诿"⟩
theorem rule_5a97323663a8_47 (e) :
    evaluate check_5a97323663a8_47 e = .opposed ↔ Violated check_5a97323663a8_47 e :=
  conflict_iff _ _
example : tests check_5a97323663a8_47 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f52045e21b6
原文节选
第二十一条（节选）　基本农田被批准占用的，县级以上人民政府应当适时在本行政区域内调整补充，并在规定期限内组织开垦新耕地。
条件下的两项义务
-/
def check_65c0a827f5db_21 : Branch := ⟨.dd, "基本农田被批准占用的", "县级以上人民政府", "适时在本行政区域内调整补充", "在规定期限内组织开垦新耕地"⟩
theorem rule_65c0a827f5db_21 (e) :
    evaluate check_65c0a827f5db_21 e = .opposed ↔ Violated check_65c0a827f5db_21 e :=
  conflict_iff _ _
example : tests check_65c0a827f5db_21 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560913b947dcc
原文节选
第八条（节选）　不属于本部门职责的，应当及时移送相关职能部门。
分句条件义务
-/
def check_1e50f183f091_8 : Branch := ⟨.d, "不属于本部门职责的", "", "及时移送相关职能部门", ""⟩
theorem rule_1e50f183f091_8 (e) :
    evaluate check_1e50f183f091_8 e = .opposed ↔ Violated check_1e50f183f091_8 e :=
  conflict_iff _ _
example : tests check_1e50f183f091_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190818aa4d01d3a
原文节选
第十五条（节选）　从业人员一百人以上不足三百人的，应当设置安全生产管理机构或者配备专职安全生产管理人员；
分句条件义务
-/
def check_685a58746ce8_15 : Branch := ⟨.d, "从业人员一百人以上不足三百人的", "", "设置安全生产管理机构或者配备专职安全生产管理人员", ""⟩
theorem rule_685a58746ce8_15 (e) :
    evaluate check_685a58746ce8_15 e = .opposed ↔ Violated check_685a58746ce8_15 e :=
  conflict_iff _ _
example : tests check_685a58746ce8_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190818aa4d01d3a
原文节选
第十八条（节选）　生产经营单位接收中等职业学校、高等学校学生实习的，应当对实习学生进行相应的安全生产教育和培训，提供必要的劳动防护用品。
分句条件义务
-/
def check_685a58746ce8_18 : Branch := ⟨.d, "生产经营单位接收中等职业学校、高等学校学生实习的", "", "对实习学生进行相应的安全生产教育和培训，提供必要的劳动防护用品", ""⟩
theorem rule_685a58746ce8_18 (e) :
    evaluate check_685a58746ce8_18 e = .opposed ↔ Violated check_685a58746ce8_18 e :=
  conflict_iff _ _
example : tests check_685a58746ce8_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190818aa4d01d3a
原文节选
第二十一条（节选）　用于生产、储存、装卸危险物品的建设项目和矿山、金属冶炼建设项目竣工投入生产或者使用前，建设单位应当按照规定组织安全设施验收；
分句条件义务
-/
def check_685a58746ce8_21 : Branch := ⟨.d, "用于生产、储存、装卸危险物品的建设项目和矿山、金属冶炼建设项目竣工投入生产或者使用前", "建设单位", "按照规定组织安全设施验收", ""⟩
theorem rule_685a58746ce8_21 (e) :
    evaluate check_685a58746ce8_21 e = .opposed ↔ Violated check_685a58746ce8_21 e :=
  conflict_iff _ _
example : tests check_685a58746ce8_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190818aa4d01d3a
原文节选
第三十六条（节选）　生产经营单位承办大型群众性活动的，应当制定符合规定要求的活动方案和突发事件应急预案，并按照国家有关规定履行审批手续；
条件下的两项义务
-/
def check_685a58746ce8_36 : Branch := ⟨.dd, "生产经营单位承办大型群众性活动的", "", "制定符合规定要求的活动方案和突发事件应急预案", "按照国家有关规定履行审批手续"⟩
theorem rule_685a58746ce8_36 (e) :
    evaluate check_685a58746ce8_36 e = .opposed ↔ Violated check_685a58746ce8_36 e :=
  conflict_iff _ _
example : tests check_685a58746ce8_36 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4bd616f5
原文节选
第三条（节选）　任何组织或者个人不得强制公民信仰宗教或者不信仰宗教，不得歧视信仰宗教的公民（以下称信教公民）或者不信仰宗教的公民（以下称不信教公民）。
两项禁止
-/
def check_761811f510b9_3 : Branch := ⟨.bb, "", "任何组织或者个人", "强制公民信仰宗教或者不信仰宗教", "歧视信仰宗教的公民（以下称信教公民）或者不信仰宗教的公民（以下称不信教公民）"⟩
theorem rule_761811f510b9_3 (e) :
    evaluate check_761811f510b9_3 e = .opposed ↔ Violated check_761811f510b9_3 e :=
  conflict_iff _ _
example : tests check_761811f510b9_3 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《安徽省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4bd616f5
原文节选
第三十八条（节选）　活动举行前，应当将活动方案报告所在地县级宗教事务主管部门、业务主管单位和登记管理机关。
分句条件义务
-/
def check_761811f510b9_38 : Branch := ⟨.d, "活动举行前", "", "将活动方案报告所在地县级宗教事务主管部门、业务主管单位和登记管理机关", ""⟩
theorem rule_761811f510b9_38 (e) :
    evaluate check_761811f510b9_38 e = .opposed ↔ Violated check_761811f510b9_38 e :=
  conflict_iff _ _
example : tests check_761811f510b9_38 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4bd616f5
原文节选
第五十五条（节选）　宗教活动场所以欺骗、贿赂等不正当手段取得行政许可的，应当予以撤销，并依法给予处罚。
条件下的两项义务
-/
def check_761811f510b9_55 : Branch := ⟨.dd, "宗教活动场所以欺骗、贿赂等不正当手段取得行政许可的", "", "予以撤销", "依法给予处罚"⟩
theorem rule_761811f510b9_55 (e) :
    evaluate check_761811f510b9_55 e = .opposed ↔ Violated check_761811f510b9_55 e :=
  conflict_iff _ _
example : tests check_761811f510b9_55 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d01b56126a
原文节选
第七条（节选）　学校不得采取入学考试或者测试等形式选拔学生，不得将考级证书和竞赛成绩等作为入学的依据。
两项禁止
-/
def check_32660792da83_7 : Branch := ⟨.bb, "", "学校", "采取入学考试或者测试等形式选拔学生", "将考级证书和竞赛成绩等作为入学的依据"⟩
theorem rule_32660792da83_7 (e) :
    evaluate check_32660792da83_7 e = .opposed ↔ Violated check_32660792da83_7 e :=
  conflict_iff _ _
example : tests check_32660792da83_7 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《安徽省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d01b56126a
原文节选
第二十七条（节选）　学校不得单纯以学科考试成绩评价或者考核教师，不得按升学率高低对教师进行排名和奖惩。
两项禁止
-/
def check_32660792da83_27 : Branch := ⟨.bb, "", "学校", "单纯以学科考试成绩评价或者考核教师", "按升学率高低对教师进行排名和奖惩"⟩
theorem rule_32660792da83_27 (e) :
    evaluate check_32660792da83_27 e = .opposed ↔ Violated check_32660792da83_27 e :=
  conflict_iff _ _
example : tests check_32660792da83_27 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《安徽省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761cfe918f4821
原文节选
第十八条（节选）　任何单位和个人不得违反规定批准免建、少建防空地下室，不得降低防护标准。
两项禁止
-/
def check_13a30ea78c84_18 : Branch := ⟨.bb, "", "任何单位和个人", "违反规定批准免建、少建防空地下室", "降低防护标准"⟩
theorem rule_13a30ea78c84_18 (e) :
    evaluate check_13a30ea78c84_18 e = .opposed ↔ Violated check_13a30ea78c84_18 e :=
  conflict_iff _ _
example : tests check_13a30ea78c84_18 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《安徽省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761cfe918f4821
原文节选
第二十九条（节选）　确需拆除的，应当报县级以上人民政府人民防空主管部门批准。
分句条件义务
-/
def check_13a30ea78c84_29 : Branch := ⟨.d, "确需拆除的", "", "报县级以上人民政府人民防空主管部门批准", ""⟩
theorem rule_13a30ea78c84_29 (e) :
    evaluate check_13a30ea78c84_29 e = .opposed ↔ Violated check_13a30ea78c84_29 e :=
  conflict_iff _ _
example : tests check_13a30ea78c84_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283636787610
原文节选
第三十六条（节选）　代表应当正确处理从事个人职业活动与执行代表职务的关系，不得利用执行代表职务干涉具体司法案件或者招标投标等经济活动牟取个人利益。
义务与禁止
-/
def check_18ed021294cb_36 : Branch := ⟨.db, "", "代表", "正确处理从事个人职业活动与执行代表职务的关系", "利用执行代表职务干涉具体司法案件或者招标投标等经济活动牟取个人利益"⟩
theorem rule_18ed021294cb_36 (e) :
    evaluate check_18ed021294cb_36 e = .opposed ↔ Violated check_18ed021294cb_36 e :=
  conflict_iff _ _
example : tests check_18ed021294cb_36 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《安徽省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283636787610
原文节选
第三十九条（节选）　闭会期间，应当经原选举单位的人民代表大会常务委员会全体组成人员的过半数通过。
分句条件义务
-/
def check_18ed021294cb_39 : Branch := ⟨.d, "闭会期间", "", "经原选举单位的人民代表大会常务委员会全体组成人员的过半数通过", ""⟩
theorem rule_18ed021294cb_39 (e) :
    evaluate check_18ed021294cb_39 e = .opposed ↔ Violated check_18ed021294cb_39 e :=
  conflict_iff _ _
example : tests check_18ed021294cb_39 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省实施《中华人民共和国公共图书馆法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180742c5c0f0bfa
原文节选
第八条（节选）　公共图书馆与其他文化设施合建的，应当独立分区，并符合图书馆的功能和环境要求。
条件下的两项义务
-/
def check_497408186716_8 : Branch := ⟨.dd, "公共图书馆与其他文化设施合建的", "", "独立分区", "符合图书馆的功能和环境要求"⟩
theorem rule_497408186716_8 (e) :
    evaluate check_497408186716_8 e = .opposed ↔ Violated check_497408186716_8 e :=
  conflict_iff _ _
example : tests check_497408186716_8 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c42895050e
原文节选
第十三条（节选）　任何单位或者个人不得扣押，不得代承包方保管。
两项禁止
-/
def check_f13257741bc5_13 : Branch := ⟨.bb, "", "任何单位或者个人", "扣押", "代承包方保管"⟩
theorem rule_f13257741bc5_13 (e) :
    evaluate check_f13257741bc5_13 e = .opposed ↔ Violated check_f13257741bc5_13 e :=
  conflict_iff _ _
example : tests check_f13257741bc5_13 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《安徽省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c42895050e
原文节选
第二十条（节选）　承包方应当依法保护和合理利用所承包的耕地，不得在耕地上从事挖砂、取土、建房、烧窑、采矿等破坏耕作层或者改变土地农业用途的活动。
义务与禁止
-/
def check_f13257741bc5_20 : Branch := ⟨.db, "", "承包方", "依法保护和合理利用所承包的耕地", "在耕地上从事挖砂、取土、建房、烧窑、采矿等破坏耕作层或者改变土地农业用途的活动"⟩
theorem rule_f13257741bc5_20 (e) :
    evaluate check_f13257741bc5_20 e = .opposed ↔ Violated check_f13257741bc5_20 e :=
  conflict_iff _ _
example : tests check_f13257741bc5_20 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《安徽省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843db811d82ee2
原文节选
第十五条（节选）　农民专业合作社成员资格终止的，应当按照章程规定的方式和期限，退还记载在该成员账户内的出资额和公积金份额。
分句条件义务
-/
def check_df2309c455d7_15 : Branch := ⟨.d, "农民专业合作社成员资格终止的", "", "按照章程规定的方式和期限，退还记载在该成员账户内的出资额和公积金份额", ""⟩
theorem rule_df2309c455d7_15 (e) :
    evaluate check_df2309c455d7_15 e = .opposed ↔ Violated check_df2309c455d7_15 e :=
  conflict_iff _ _
example : tests check_df2309c455d7_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省实施《中华人民共和国固体废物污染环境防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941afea2786506
原文节选
第五十条（节选）　确需延长期限的，应当报经颁发许可证的生态环境主管部门批准。
分句条件义务
-/
def check_0f9032ecef29_50 : Branch := ⟨.d, "确需延长期限的", "", "报经颁发许可证的生态环境主管部门批准", ""⟩
theorem rule_0f9032ecef29_50 (e) :
    evaluate check_0f9032ecef29_50 e = .opposed ↔ Violated check_0f9032ecef29_50 e :=
  conflict_iff _ _
example : tests check_0f9032ecef29_50 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c1b815a512c
原文节选
第三十三条（节选）　重新安排宅基地建房的，应当评估原住宅的价值给予货币补偿；
分句条件义务
-/
def check_9f8569187095_33 : Branch := ⟨.d, "重新安排宅基地建房的", "", "评估原住宅的价值给予货币补偿", ""⟩
theorem rule_9f8569187095_33 (e) :
    evaluate check_9f8569187095_33 e = .opposed ↔ Violated check_9f8569187095_33 e :=
  conflict_iff _ _
example : tests check_9f8569187095_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c1b815a512c
原文节选
第三十六条（节选）　占地较多的，应当依法征收土地。
分句条件义务
-/
def check_9f8569187095_36 : Branch := ⟨.d, "占地较多的", "", "依法征收土地", ""⟩
theorem rule_9f8569187095_36 (e) :
    evaluate check_9f8569187095_36 e = .opposed ↔ Violated check_9f8569187095_36 e :=
  conflict_iff _ _
example : tests check_9f8569187095_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c1b815a512c
原文节选
第四十五条（节选）　涉及征收土地的，应当依法办理征收土地手续。
分句条件义务
-/
def check_9f8569187095_45 : Branch := ⟨.d, "涉及征收土地的", "", "依法办理征收土地手续", ""⟩
theorem rule_9f8569187095_45 (e) :
    evaluate check_9f8569187095_45 e = .opposed ↔ Violated check_9f8569187095_45 e :=
  conflict_iff _ _
example : tests check_9f8569187095_45 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c1b815a512c
原文节选
第五十条（节选）　超过原批准用地范围建住宅的，应当重新审批。
分句条件义务
-/
def check_9f8569187095_50 : Branch := ⟨.d, "超过原批准用地范围建住宅的", "", "重新审批", ""⟩
theorem rule_9f8569187095_50 (e) :
    evaluate check_9f8569187095_50 e = .opposed ↔ Violated check_9f8569187095_50 e :=
  conflict_iff _ _
example : tests check_9f8569187095_50 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省实施《中华人民共和国土壤污染防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194d9fdc30f622b
原文节选
第十九条（节选）　土壤污染重点监管单位新、改、扩建项目涉及地下储罐储存有毒有害物质的，应当在项目投入生产或者使用之前，将地下储罐的信息报设区的市人民政府生态环境主管部门。
分句条件义务
-/
def check_f81f171ae96c_19 : Branch := ⟨.d, "土壤污染重点监管单位新、改、扩建项目涉及地下储罐储存有毒有害物质的", "", "在项目投入生产或者使用之前，将地下储罐的信息报设区的市人民政府生态环境主管部门", ""⟩
theorem rule_f81f171ae96c_19 (e) :
    evaluate check_f81f171ae96c_19 e = .opposed ↔ Violated check_f81f171ae96c_19 e :=
  conflict_iff _ _
example : tests check_f81f171ae96c_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941af46d1c67d3
原文节选
第二十五条（节选）　讨论涉及女职工权益保护事项时，应当有女职工代表参与。
分句条件义务
-/
def check_a8e4bc7c704c_25 : Branch := ⟨.d, "讨论涉及女职工权益保护事项时", "", "有女职工代表参与", ""⟩
theorem rule_a8e4bc7c704c_25 (e) :
    evaluate check_a8e4bc7c704c_25 e = .opposed ↔ Violated check_a8e4bc7c704c_25 e :=
  conflict_iff _ _
example : tests check_a8e4bc7c704c_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941af46d1c67d3
原文节选
第三十四条（节选）　有关部门接到控告或者检举后，应当依法及时处理，并为控告人、检举人保密。
条件下的两项义务
-/
def check_a8e4bc7c704c_34 : Branch := ⟨.dd, "有关部门接到控告或者检举后", "", "依法及时处理", "为控告人、检举人保密"⟩
theorem rule_a8e4bc7c704c_34 (e) :
    evaluate check_a8e4bc7c704c_34 e = .opposed ↔ Violated check_a8e4bc7c704c_34 e :=
  conflict_iff _ _
example : tests check_a8e4bc7c704c_34 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301681bab75060289
原文节选
第十四条（节选）　慈善组织确需变更募捐方案规定的捐赠财产用途的，应当报其登记的民政部门备案；
分句条件义务
-/
def check_60c3ae8f77e9_14 : Branch := ⟨.d, "慈善组织确需变更募捐方案规定的捐赠财产用途的", "", "报其登记的民政部门备案", ""⟩
theorem rule_60c3ae8f77e9_14 (e) :
    evaluate check_60c3ae8f77e9_14 e = .opposed ↔ Violated check_60c3ae8f77e9_14 e :=
  conflict_iff _ _
example : tests check_60c3ae8f77e9_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301681bab75060289
原文节选
第三十一条（节选）　发现有违法行为的，应当及时查处，并将处理情况向社会公布。
条件下的两项义务
-/
def check_60c3ae8f77e9_31 : Branch := ⟨.dd, "发现有违法行为的", "", "及时查处", "将处理情况向社会公布"⟩
theorem rule_60c3ae8f77e9_31 (e) :
    evaluate check_60c3ae8f77e9_31 e = .opposed ↔ Violated check_60c3ae8f77e9_31 e :=
  conflict_iff _ _
example : tests check_60c3ae8f77e9_31 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4d0f205a7
原文节选
第十二条（节选）　招标人不得以不合理的条件限制或者排斥潜在投标人，不得对潜在投标人实行歧视待遇。
两项禁止
-/
def check_a387c888d0f2_12 : Branch := ⟨.bb, "", "招标人", "以不合理的条件限制或者排斥潜在投标人", "对潜在投标人实行歧视待遇"⟩
theorem rule_a387c888d0f2_12 (e) :
    evaluate check_a387c888d0f2_12 e = .opposed ↔ Violated check_a387c888d0f2_12 e :=
  conflict_iff _ _
example : tests check_a387c888d0f2_12 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《安徽省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ecf5788bc0fa7
原文节选
第十四条（节选）　依法拆除、迁移不可移动文物前，相应的文物行政部门应当组织对其进行测绘、记录、拍摄，并制作留存测绘、记录、拍摄资料档案。
条件下的两项义务
-/
def check_13b2d9a92c3e_14 : Branch := ⟨.dd, "依法拆除、迁移不可移动文物前", "相应的文物行政部门", "组织对其进行测绘、记录、拍摄", "制作留存测绘、记录、拍摄资料档案"⟩
theorem rule_13b2d9a92c3e_14 (e) :
    evaluate check_13b2d9a92c3e_14 e = .opposed ↔ Violated check_13b2d9a92c3e_14 e :=
  conflict_iff _ _
example : tests check_13b2d9a92c3e_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ecf5788bc0fa7
原文节选
第二十二条（节选）　未经批准，任何单位和个人不得调取馆藏文物；
分句条件禁止
-/
def check_13b2d9a92c3e_22 : Branch := ⟨.b, "未经批准", "任何单位和个人", "调取馆藏文物", ""⟩
theorem rule_13b2d9a92c3e_22 (e) :
    evaluate check_13b2d9a92c3e_22 e = .opposed ↔ Violated check_13b2d9a92c3e_22 e :=
  conflict_iff _ _
example : tests check_13b2d9a92c3e_22 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ecf5788bc0fa7
原文节选
第二十七条（节选）　电子商务平台经营者发现平台内经营者违法销售、拍卖文物的，应当依法采取必要的处置措施，并向省人民政府文物行政部门报告。
条件下的两项义务
-/
def check_13b2d9a92c3e_27 : Branch := ⟨.dd, "电子商务平台经营者发现平台内经营者违法销售、拍卖文物的", "", "依法采取必要的处置措施", "向省人民政府文物行政部门报告"⟩
theorem rule_13b2d9a92c3e_27 (e) :
    evaluate check_13b2d9a92c3e_27 e = .opposed ↔ Violated check_13b2d9a92c3e_27 e :=
  conflict_iff _ _
example : tests check_13b2d9a92c3e_27 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省实施《中华人民共和国标准化法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941aef65507604
原文节选
第二十条（节选）　企业标准通过其他渠道自我声明公开的，应当在国家企业标准信息公共服务平台明示公开渠道，并确保自我声明公开的信息可获取、可追溯和防篡改。
条件下的两项义务
-/
def check_bf4738d333a2_20 : Branch := ⟨.dd, "企业标准通过其他渠道自我声明公开的", "", "在国家企业标准信息公共服务平台明示公开渠道", "确保自我声明公开的信息可获取、可追溯和防篡改"⟩
theorem rule_bf4738d333a2_20 (e) :
    evaluate check_bf4738d333a2_20 e = .opposed ↔ Violated check_bf4738d333a2_20 e :=
  conflict_iff _ _
example : tests check_bf4738d333a2_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f0d55cf81ef5
原文节选
第二十五条（节选）　未经档案馆或者有关机关同意，任何单位和个人不得擅自公布。
分句条件禁止
-/
def check_2e0a6486a30a_25 : Branch := ⟨.b, "未经档案馆或者有关机关同意", "任何单位和个人", "擅自公布", ""⟩
theorem rule_2e0a6486a30a_25 (e) :
    evaluate check_2e0a6486a30a_25 e = .opposed ↔ Violated check_2e0a6486a30a_25 e :=
  conflict_iff _ _
example : tests check_2e0a6486a30a_25 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcebfb4a326b
原文节选
第十条（节选）　本人无行为能力的，应当经其监护人同意，并签署意见。
条件下的两项义务
-/
def check_69b69d4a2061_10 : Branch := ⟨.dd, "本人无行为能力的", "", "经其监护人同意", "签署意见"⟩
theorem rule_69b69d4a2061_10 (e) :
    evaluate check_69b69d4a2061_10 e = .opposed ↔ Violated check_69b69d4a2061_10 e :=
  conflict_iff _ _
example : tests check_69b69d4a2061_10 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcebfb4a326b
原文节选
第十一条（节选）　有产妇和婴儿死亡以及新生儿出生缺陷情况的，应当向卫生健康主管部门报告。
分句条件义务
-/
def check_69b69d4a2061_11 : Branch := ⟨.d, "有产妇和婴儿死亡以及新生儿出生缺陷情况的", "", "向卫生健康主管部门报告", ""⟩
theorem rule_69b69d4a2061_11 (e) :
    evaluate check_69b69d4a2061_11 e = .opposed ↔ Violated check_69b69d4a2061_11 e :=
  conflict_iff _ _
example : tests check_69b69d4a2061_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省实施《中华人民共和国民营经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8bd0c4260c8
原文节选
第十条（节选）　县级以上人民政府以及有关部门应当常态化开展市场准入壁垒清理整治，不得以备案、注册、年检、认定、认证、指定、要求设立分公司等形式对民营经济组织设定或者变相设定准入障碍。
义务与禁止
-/
def check_3156a40e9e32_10 : Branch := ⟨.db, "", "县级以上人民政府以及有关部门", "常态化开展市场准入壁垒清理整治", "以备案、注册、年检、认定、认证、指定、要求设立分公司等形式对民营经济组织设定或者变相设定准入障碍"⟩
theorem rule_3156a40e9e32_10 (e) :
    evaluate check_3156a40e9e32_10 e = .opposed ↔ Violated check_3156a40e9e32_10 e :=
  conflict_iff _ _
example : tests check_3156a40e9e32_10 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《安徽省实施《中华人民共和国民营经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8bd0c4260c8
原文节选
第五十四条（节选）　因国家利益、社会公共利益需要改变政策承诺、合同约定的，应当依照法定权限和程序进行，并依法对民营经济组织因此受到的损失予以补偿；
条件下的两项义务
-/
def check_3156a40e9e32_54 : Branch := ⟨.dd, "因国家利益、社会公共利益需要改变政策承诺、合同约定的", "", "依照法定权限和程序进行", "依法对民营经济组织因此受到的损失予以补偿"⟩
theorem rule_3156a40e9e32_54 (e) :
    evaluate check_3156a40e9e32_54 e = .opposed ↔ Violated check_3156a40e9e32_54 e :=
  conflict_iff _ _
example : tests check_3156a40e9e32_54 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194d9fadfdf732a
原文节选
第十六条（节选）　在五度以上、二十五度以下坡地开垦种植农作物和经济林、整地造林、抚育幼林、种植中药材等的，应当按照相关技术标准，采取修建水平梯田、水平阶、鱼鳞坑、保留原生植被带等水土保持措施。
分句条件义务
-/
def check_7613982e552a_16 : Branch := ⟨.d, "在五度以上、二十五度以下坡地开垦种植农作物和经济林、整地造林、抚育幼林、种植中药材等的", "", "按照相关技术标准，采取修建水平梯田、水平阶、鱼鳞坑、保留原生植被带等水土保持措施", ""⟩
theorem rule_7613982e552a_16 (e) :
    evaluate check_7613982e552a_16 e = .opposed ↔ Violated check_7613982e552a_16 e :=
  conflict_iff _ _
example : tests check_7613982e552a_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省实施《中华人民共和国湿地保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932d5116e51238
原文节选
第二十五条（节选）　有关部门依法履行监督检查职责时，相关单位和个人应当予以配合，不得拒绝、阻碍。
条件下的义务与禁止
-/
def check_cfc8f1578083_25 : Branch := ⟨.db, "有关部门依法履行监督检查职责时", "相关单位和个人", "予以配合", "拒绝、阻碍"⟩
theorem rule_cfc8f1578083_25 (e) :
    evaluate check_cfc8f1578083_25 e = .opposed ↔ Violated check_cfc8f1578083_25 e :=
  conflict_iff _ _
example : tests check_cfc8f1578083_25 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省实施《中华人民共和国环境影响评价法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b17bd22f1a1b
原文节选
第十五条（节选）　审查小组提出修改意见的，专项规划的编制机关应当根据规划环境影响报告书的结论和审查意见对规划草案进行修改完善，并对规划环境影响报告书结论和审查意见的采纳情况作出说明；
条件下的两项义务
-/
def check_ae52862f7280_15 : Branch := ⟨.dd, "审查小组提出修改意见的", "专项规划的编制机关", "根据规划环境影响报告书的结论和审查意见对规划草案进行修改完善", "对规划环境影响报告书结论和审查意见的采纳情况作出说明"⟩
theorem rule_ae52862f7280_15 (e) :
    evaluate check_ae52862f7280_15 e = .opposed ↔ Violated check_ae52862f7280_15 e :=
  conflict_iff _ _
example : tests check_ae52862f7280_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省实施《中华人民共和国粮食安全保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181987864eb01987e2870302c62
原文节选
第二十四条（节选）　任何单位和个人不得侵占、损毁、擅自拆除或者迁移政府投资建设的粮食流通基础设施，不得擅自改变政府投资建设的粮食流通基础设施的用途。
两项禁止
-/
def check_6af9ac4b316a_24 : Branch := ⟨.bb, "", "任何单位和个人", "侵占、损毁、擅自拆除或者迁移政府投资建设的粮食流通基础设施", "擅自改变政府投资建设的粮食流通基础设施的用途"⟩
theorem rule_6af9ac4b316a_24 (e) :
    evaluate check_6af9ac4b316a_24 e = .opposed ↔ Violated check_6af9ac4b316a_24 e :=
  conflict_iff _ _
example : tests check_6af9ac4b316a_24 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《安徽省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190818f829b218e
原文节选
第二十二条（节选）　各级人民政府在分配保障性住房时，应当优先保障符合条件的老年人；
分句条件义务
-/
def check_c7d8836680aa_22 : Branch := ⟨.d, "各级人民政府在分配保障性住房时", "", "优先保障符合条件的老年人", ""⟩
theorem rule_c7d8836680aa_22 (e) :
    evaluate check_c7d8836680aa_22 e = .opposed ↔ Violated check_c7d8836680aa_22 e :=
  conflict_iff _ _
example : tests check_c7d8836680aa_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190818f829b218e
原文节选
第五十六条（节选）　已建成的居住区没有养老服务设施的，市、县人民政府应当通过购置、置换、租赁等方式配置养老服务设施，并不得挪作他用。
条件下的义务与禁止
-/
def check_c7d8836680aa_56 : Branch := ⟨.db, "已建成的居住区没有养老服务设施的", "市、县人民政府", "通过购置、置换、租赁等方式配置养老服务设施", "挪作他用"⟩
theorem rule_c7d8836680aa_56 (e) :
    evaluate check_c7d8836680aa_56 e = .opposed ↔ Violated check_c7d8836680aa_56 e :=
  conflict_iff _ _
example : tests check_c7d8836680aa_56 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190818f829b218e
原文节选
第六十六条（节选）　有关组织、部门和人民法院应当依法及时处理，不得推诿、拖延。
义务与禁止
-/
def check_c7d8836680aa_66 : Branch := ⟨.db, "", "有关组织、部门和人民法院", "依法及时处理", "推诿、拖延"⟩
theorem rule_c7d8836680aa_66 (e) :
    evaluate check_c7d8836680aa_66 e = .opposed ↔ Violated check_c7d8836680aa_66 e :=
  conflict_iff _ _
example : tests check_c7d8836680aa_66 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《安徽省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dd2367d4d
原文节选
第十二条（节选）　机动车回收企业在回收报废机动车时，应当登记报废车辆所有人身份证明和车辆号牌、发动机号码、车架号码等信息，并向当事人提供车辆报废证明。
条件下的两项义务
-/
def check_aef7a980b8d3_12 : Branch := ⟨.dd, "机动车回收企业在回收报废机动车时", "", "登记报废车辆所有人身份证明和车辆号牌、发动机号码、车架号码等信息", "向当事人提供车辆报废证明"⟩
theorem rule_aef7a980b8d3_12 (e) :
    evaluate check_aef7a980b8d3_12 e = .opposed ↔ Violated check_aef7a980b8d3_12 e :=
  conflict_iff _ _
example : tests check_aef7a980b8d3_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dd2367d4d
原文节选
第二十九条（节选）　因道路改建、养护施工需要中断高速公路、国道、省道交通的，应当征求省公安机关交通管理部门的意见；
分句条件义务
-/
def check_aef7a980b8d3_29 : Branch := ⟨.d, "因道路改建、养护施工需要中断高速公路、国道、省道交通的", "", "征求省公安机关交通管理部门的意见", ""⟩
theorem rule_aef7a980b8d3_29 (e) :
    evaluate check_aef7a980b8d3_29 e = .opposed ↔ Violated check_aef7a980b8d3_29 e :=
  conflict_iff _ _
example : tests check_aef7a980b8d3_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dd2367d4d
原文节选
第三十九条（节选）　未划设停车区域的，应当在停靠站距离道路边缘零点五米以内单列停车；
分句条件义务
-/
def check_aef7a980b8d3_39 : Branch := ⟨.d, "未划设停车区域的", "", "在停靠站距离道路边缘零点五米以内单列停车", ""⟩
theorem rule_aef7a980b8d3_39 (e) :
    evaluate check_aef7a980b8d3_39 e = .opposed ↔ Violated check_aef7a980b8d3_39 e :=
  conflict_iff _ _
example : tests check_aef7a980b8d3_39 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dd2367d4d
原文节选
第四十八条（节选）　交通事故现场勘查完毕后，当事人应当按照公安机关交通管理部门的要求，及时将车辆移至不妨碍交通的地方。
分句条件义务
-/
def check_aef7a980b8d3_48 : Branch := ⟨.d, "交通事故现场勘查完毕后", "当事人", "按照公安机关交通管理部门的要求，及时将车辆移至不妨碍交通的地方", ""⟩
theorem rule_aef7a980b8d3_48 (e) :
    evaluate check_aef7a980b8d3_48 e = .opposed ↔ Violated check_aef7a980b8d3_48 e :=
  conflict_iff _ _
example : tests check_aef7a980b8d3_48 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dd2367d4d
原文节选
第四十九条（节选）　情况复杂的，应当委托具备资质的专业鉴定机构进行检验、鉴定。
分句条件义务
-/
def check_aef7a980b8d3_49 : Branch := ⟨.d, "情况复杂的", "", "委托具备资质的专业鉴定机构进行检验、鉴定", ""⟩
theorem rule_aef7a980b8d3_49 (e) :
    evaluate check_aef7a980b8d3_49 e = .opposed ↔ Violated check_aef7a980b8d3_49 e :=
  conflict_iff _ _
example : tests check_aef7a980b8d3_49 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dd2367d4d
原文节选
第五十条（节选）　公安机关交通管理部门经过调查后，应当根据当事人的行为对发生交通事故所起的作用以及过错的严重程度，确定当事人的责任。
分句条件义务
-/
def check_aef7a980b8d3_50 : Branch := ⟨.d, "公安机关交通管理部门经过调查后", "", "根据当事人的行为对发生交通事故所起的作用以及过错的严重程度，确定当事人的责任", ""⟩
theorem rule_aef7a980b8d3_50 (e) :
    evaluate check_aef7a980b8d3_50 e = .opposed ↔ Violated check_aef7a980b8d3_50 e :=
  conflict_iff _ _
example : tests check_aef7a980b8d3_50 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180745584350d6a
原文节选
第八条（节选）　已经建在受山洪威胁或者地势低洼地方的，应当采取防御措施；
分句条件义务
-/
def check_e15fc4cfeab0_8 : Branch := ⟨.d, "已经建在受山洪威胁或者地势低洼地方的", "", "采取防御措施", ""⟩
theorem rule_e15fc4cfeab0_8 (e) :
    evaluate check_e15fc4cfeab0_8 e = .opposed ↔ Violated check_e15fc4cfeab0_8 e :=
  conflict_iff _ _
example : tests check_e15fc4cfeab0_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180745584350d6a
原文节选
第十一条（节选）　确需填堵或者废除的，应当经城市人民政府批准。
分句条件义务
-/
def check_e15fc4cfeab0_11 : Branch := ⟨.d, "确需填堵或者废除的", "", "经城市人民政府批准", ""⟩
theorem rule_e15fc4cfeab0_11 (e) :
    evaluate check_e15fc4cfeab0_11 e = .opposed ↔ Violated check_e15fc4cfeab0_11 e :=
  conflict_iff _ _
example : tests check_e15fc4cfeab0_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180745584350d6a
原文节选
第十二条（节选）　采伐护堤护岸林木的，应当依法办理采伐许可手续，并完成规定的更新补种任务。
条件下的两项义务
-/
def check_e15fc4cfeab0_12 : Branch := ⟨.dd, "采伐护堤护岸林木的", "", "依法办理采伐许可手续", "完成规定的更新补种任务"⟩
theorem rule_e15fc4cfeab0_12 (e) :
    evaluate check_e15fc4cfeab0_12 e = .opposed ↔ Violated check_e15fc4cfeab0_12 e :=
  conflict_iff _ _
example : tests check_e15fc4cfeab0_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180745584350d6a
原文节选
第二十条（节选）　因施工、垦植或者排污等造成河道淤积、水工程损坏的，应当采取补救措施，并承担赔偿责任。
条件下的两项义务
-/
def check_e15fc4cfeab0_20 : Branch := ⟨.dd, "因施工、垦植或者排污等造成河道淤积、水工程损坏的", "", "采取补救措施", "承担赔偿责任"⟩
theorem rule_e15fc4cfeab0_20 (e) :
    evaluate check_e15fc4cfeab0_20 e = .opposed ↔ Violated check_e15fc4cfeab0_20 e :=
  conflict_iff _ _
example : tests check_e15fc4cfeab0_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180745584350d6a
原文节选
第三十二条（节选）　省防汛指挥机构按规定决定启用行洪区、蓄洪区时，任何单位和个人不得阻拦、拖延；
分句条件禁止
-/
def check_e15fc4cfeab0_32 : Branch := ⟨.b, "省防汛指挥机构按规定决定启用行洪区、蓄洪区时", "任何单位和个人", "阻拦、拖延", ""⟩
theorem rule_e15fc4cfeab0_32 (e) :
    evaluate check_e15fc4cfeab0_32 e = .opposed ↔ Violated check_e15fc4cfeab0_32 e :=
  conflict_iff _ _
example : tests check_e15fc4cfeab0_32 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b84705291520d
原文节选
第十九条（节选）　未成年服刑人员的父母或者其他监护人拒不探视、配合的，其所在单位、乡镇人民政府或者街道办事处、村民委员会或者居民委员会应当对其进行批评教育，要求其改正。
分句条件义务
-/
def check_fc1e13203ac4_19 : Branch := ⟨.d, "未成年服刑人员的父母或者其他监护人拒不探视、配合的", "其所在单位、乡镇人民政府或者街道办事处、村民委员会或者居民委员会", "对其进行批评教育，要求其改正", ""⟩
theorem rule_fc1e13203ac4_19 (e) :
    evaluate check_fc1e13203ac4_19 e = .opposed ↔ Violated check_fc1e13203ac4_19 e :=
  conflict_iff _ _
example : tests check_fc1e13203ac4_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06c29307c2e
原文节选
第五条（节选）　任何组织和个人不得拒绝、阻碍审计人员依法执行职务，不得打击报复审计人员。
两项禁止
-/
def check_21f3867fc71d_5 : Branch := ⟨.bb, "", "任何组织和个人", "拒绝、阻碍审计人员依法执行职务", "打击报复审计人员"⟩
theorem rule_21f3867fc71d_5 (e) :
    evaluate check_21f3867fc71d_5 e = .opposed ↔ Violated check_21f3867fc71d_5 e :=
  conflict_iff _ _
example : tests check_21f3867fc71d_5 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《安徽省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a1790501a06
原文节选
第二十九条（节选）　父母或者其他监护人发现未成年人有不良行为或者严重不良行为的，应当批评教育并及时制止、纠正；
分句条件义务
-/
def check_129b2d25c469_29 : Branch := ⟨.d, "父母或者其他监护人发现未成年人有不良行为或者严重不良行为的", "", "批评教育并及时制止、纠正", ""⟩
theorem rule_129b2d25c469_29 (e) :
    evaluate check_129b2d25c469_29 e = .opposed ↔ Violated check_129b2d25c469_29 e :=
  conflict_iff _ _
example : tests check_129b2d25c469_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a1790501a06
原文节选
第三十六条（节选）　发现有违纪违法和不良行为的，应当及时制止并告知其父母或者其他监护人。
分句条件义务
-/
def check_129b2d25c469_36 : Branch := ⟨.d, "发现有违纪违法和不良行为的", "", "及时制止并告知其父母或者其他监护人", ""⟩
theorem rule_129b2d25c469_36 (e) :
    evaluate check_129b2d25c469_36 e = .opposed ↔ Violated check_129b2d25c469_36 e :=
  conflict_iff _ _
example : tests check_129b2d25c469_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a1790501a06
原文节选
第三十九条（节选）　婚姻登记机构办理婚姻登记时，应当通过现场咨询辅导、播放宣传教育片等形式宣传家庭教育知识，提供家庭教育指导。
分句条件义务
-/
def check_129b2d25c469_39 : Branch := ⟨.d, "婚姻登记机构办理婚姻登记时", "", "通过现场咨询辅导、播放宣传教育片等形式宣传家庭教育知识，提供家庭教育指导", ""⟩
theorem rule_129b2d25c469_39 (e) :
    evaluate check_129b2d25c469_39 e = .opposed ↔ Violated check_129b2d25c469_39 e :=
  conflict_iff _ _
example : tests check_129b2d25c469_39 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadeb6a31728
原文节选
第十六条（节选）　用人单位应当保障工会劳动法律监督员履行职责所需要的条件和时间，不得以占用生产或者工作时间为由扣减其工资福利。
义务与禁止
-/
def check_eb2a0b9854ef_16 : Branch := ⟨.db, "", "用人单位", "保障工会劳动法律监督员履行职责所需要的条件和时间", "以占用生产或者工作时间为由扣减其工资福利"⟩
theorem rule_eb2a0b9854ef_16 (e) :
    evaluate check_eb2a0b9854ef_16 e = .opposed ↔ Violated check_eb2a0b9854ef_16 e :=
  conflict_iff _ _
example : tests check_eb2a0b9854ef_16 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《安徽省市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b846aca9451ce
原文节选
第十七条（节选）　市政设施建设工程竣工后，建设单位应当依法组织竣工验收，并按照有关规定办理竣工验收备案手续。
条件下的两项义务
-/
def check_e721475e534e_17 : Branch := ⟨.dd, "市政设施建设工程竣工后", "建设单位", "依法组织竣工验收", "按照有关规定办理竣工验收备案手续"⟩
theorem rule_e721475e534e_17 (e) :
    evaluate check_e721475e534e_17 e = .opposed ↔ Violated check_e721475e534e_17 e :=
  conflict_iff _ _
example : tests check_e721475e534e_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b846aca9451ce
原文节选
第二十三条（节选）　出现缺损时，有关产权单位应当及时补缺、修复或者采取其他安全措施。
分句条件义务
-/
def check_e721475e534e_23 : Branch := ⟨.d, "出现缺损时", "有关产权单位", "及时补缺、修复或者采取其他安全措施", ""⟩
theorem rule_e721475e534e_23 (e) :
    evaluate check_e721475e534e_23 e = .opposed ↔ Violated check_e721475e534e_23 e :=
  conflict_iff _ _
example : tests check_e721475e534e_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b846aca9451ce
原文节选
第三十二条（节选）　使用城市桥梁桥下空间的，应当在保证桥梁安全和交通安全的基础上，优先满足公交场站、市政应急保障、公共停车位等城市交通运行基本需求。
分句条件义务
-/
def check_e721475e534e_32 : Branch := ⟨.d, "使用城市桥梁桥下空间的", "", "在保证桥梁安全和交通安全的基础上，优先满足公交场站、市政应急保障、公共停车位等城市交通运行基本需求", ""⟩
theorem rule_e721475e534e_32 (e) :
    evaluate check_e721475e534e_32 e = .opposed ↔ Violated check_e721475e534e_32 e :=
  conflict_iff _ _
example : tests check_e721475e534e_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b846aca9451ce
原文节选
第三十五条（节选）　从事工业、建筑、餐饮、医疗等活动的企事业单位、个体工商户向公共排水设施排放污水的，应当向市政设施主管部门申请办理污水排入排水管网许可证，并按照许可证要求排放污水；
条件下的两项义务
-/
def check_e721475e534e_35 : Branch := ⟨.dd, "从事工业、建筑、餐饮、医疗等活动的企事业单位、个体工商户向公共排水设施排放污水的", "", "向市政设施主管部门申请办理污水排入排水管网许可证", "按照许可证要求排放污水"⟩
theorem rule_e721475e534e_35 (e) :
    evaluate check_e721475e534e_35 e = .opposed ↔ Violated check_e721475e534e_35 e :=
  conflict_iff _ _
example : tests check_e721475e534e_35 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d6d67a1345
原文节选
第二十八条（节选）　备案时，应当提交网址、网站名、拟转播的广播电视频道、栏目名称等材料。
分句条件义务
-/
def check_a6fb4b4326b4_28 : Branch := ⟨.d, "备案时", "", "提交网址、网站名、拟转播的广播电视频道、栏目名称等材料", ""⟩
theorem rule_a6fb4b4326b4_28 (e) :
    evaluate check_a6fb4b4326b4_28 e = .opposed ↔ Violated check_a6fb4b4326b4_28 e :=
  conflict_iff _ _
example : tests check_a6fb4b4326b4_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773c6faf555caf
原文节选
第六条（节选）　在依法处理强揽工程、串通投标、强买强卖、阻挠施工、恶意欠薪等扰乱建筑市场秩序的违法行为中发现涉嫌犯罪线索的，应当及时移送公安机关等。
分句条件义务
-/
def check_7e4076edc1b0_6 : Branch := ⟨.d, "在依法处理强揽工程、串通投标、强买强卖、阻挠施工、恶意欠薪等扰乱建筑市场秩序的违法行为中发现涉嫌犯罪线索的", "", "及时移送公安机关等", ""⟩
theorem rule_7e4076edc1b0_6 (e) :
    evaluate check_7e4076edc1b0_6 e = .opposed ↔ Violated check_7e4076edc1b0_6 e :=
  conflict_iff _ _
example : tests check_7e4076edc1b0_6 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773c6faf555caf
原文节选
第十七条（节选）　招标人不得以不合理的条件限制或者排斥潜在投标人，不得对潜在投标人实行歧视待遇。
两项禁止
-/
def check_7e4076edc1b0_17 : Branch := ⟨.bb, "", "招标人", "以不合理的条件限制或者排斥潜在投标人", "对潜在投标人实行歧视待遇"⟩
theorem rule_7e4076edc1b0_17 (e) :
    evaluate check_7e4076edc1b0_17 e = .opposed ↔ Violated check_7e4076edc1b0_17 e :=
  conflict_iff _ _
example : tests check_7e4076edc1b0_17 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《安徽省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773c6faf555caf
原文节选
第四十七条（节选）　实行建设工程监理的，建设单位应当将监理人、监理内容、所授予的权限等，书面通知承包单位。
分句条件义务
-/
def check_7e4076edc1b0_47 : Branch := ⟨.d, "实行建设工程监理的", "建设单位", "将监理人、监理内容、所授予的权限等，书面通知承包单位", ""⟩
theorem rule_7e4076edc1b0_47 (e) :
    evaluate check_7e4076edc1b0_47 e = .opposed ↔ Violated check_7e4076edc1b0_47 e :=
  conflict_iff _ _
example : tests check_7e4076edc1b0_47 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807463fc7b10bf
原文节选
第十七条（节选）　因工程变更、现场签证等需要调整合同价款的，发包方与承包方应当按照合同约定的条件和程序进行调整；
分句条件义务
-/
def check_49976b2cb930_17 : Branch := ⟨.d, "因工程变更、现场签证等需要调整合同价款的", "发包方与承包方", "按照合同约定的条件和程序进行调整", ""⟩
theorem rule_49976b2cb930_17 (e) :
    evaluate check_49976b2cb930_17 e = .opposed ↔ Violated check_49976b2cb930_17 e :=
  conflict_iff _ _
example : tests check_49976b2cb930_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省引江济淮工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e6ff274dc7be6
原文节选
第三十二条（节选）　船闸投入运行前，引江济淮工程建设运营单位应当按照相关技术标准编制运行方案，并报所在地有管辖权的交通运输主管部门同意后发布。
条件下的两项义务
-/
def check_69948308459d_32 : Branch := ⟨.dd, "船闸投入运行前", "引江济淮工程建设运营单位", "按照相关技术标准编制运行方案", "报所在地有管辖权的交通运输主管部门同意后发布"⟩
theorem rule_69948308459d_32 (e) :
    evaluate check_69948308459d_32 e = .opposed ↔ Violated check_69948308459d_32 e :=
  conflict_iff _ _
example : tests check_69948308459d_32 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f4b75861ca0
原文节选
第十一条（节选）　征兵工作有关部门及其工作人员应当对收集的个人信息依法予以保密，不得泄露或者向他人非法提供。
义务与禁止
-/
def check_57076d6f3e8a_11 : Branch := ⟨.db, "", "征兵工作有关部门及其工作人员", "对收集的个人信息依法予以保密", "泄露或者向他人非法提供"⟩
theorem rule_57076d6f3e8a_11 (e) :
    evaluate check_57076d6f3e8a_11 e = .opposed ↔ Violated check_57076d6f3e8a_11 e :=
  conflict_iff _ _
example : tests check_57076d6f3e8a_11 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《安徽省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f4b75861ca0
原文节选
第三十六条（节选）　退回人员原是机关、团体、企业事业组织工作人员的，原单位应当按照有关规定准予复职复工；
分句条件义务
-/
def check_57076d6f3e8a_36 : Branch := ⟨.d, "退回人员原是机关、团体、企业事业组织工作人员的", "原单位", "按照有关规定准予复职复工", ""⟩
theorem rule_57076d6f3e8a_36 (e) :
    evaluate check_57076d6f3e8a_36 e = .opposed ↔ Violated check_57076d6f3e8a_36 e :=
  conflict_iff _ _
example : tests check_57076d6f3e8a_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f40e9c4640acc
原文节选
第二十二条（节选）　志愿服务组织安排志愿者参与可能发生人身危险的志愿服务活动前，应当为志愿者购买相应的人身意外伤害保险；
分句条件义务
-/
def check_66b8747fe55b_22 : Branch := ⟨.d, "志愿服务组织安排志愿者参与可能发生人身危险的志愿服务活动前", "", "为志愿者购买相应的人身意外伤害保险", ""⟩
theorem rule_66b8747fe55b_22 (e) :
    evaluate check_66b8747fe55b_22 e = .opposed ↔ Violated check_66b8747fe55b_22 e :=
  conflict_iff _ _
example : tests check_66b8747fe55b_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f40e9c4640acc
原文节选
第二十四条（节选）　任何组织和个人不得强行指派志愿者、志愿服务组织提供服务，不得以志愿服务名义进行营利性活动。
两项禁止
-/
def check_66b8747fe55b_24 : Branch := ⟨.bb, "", "任何组织和个人", "强行指派志愿者、志愿服务组织提供服务", "以志愿服务名义进行营利性活动"⟩
theorem rule_66b8747fe55b_24 (e) :
    evaluate check_66b8747fe55b_24 e = .opposed ↔ Violated check_66b8747fe55b_24 e :=
  conflict_iff _ _
example : tests check_66b8747fe55b_24 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《安徽省拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197521056be39e6
原文节选
第二十八条（节选）　军人配偶前往部队探亲的，其所在单位应当按照规定安排假期并保障相应的薪酬待遇，不得因其享受探亲假期而辞退、解聘或者解除劳动关系。
条件下的义务与禁止
-/
def check_95cb8e645411_28 : Branch := ⟨.db, "军人配偶前往部队探亲的", "其所在单位", "按照规定安排假期并保障相应的薪酬待遇", "因其享受探亲假期而辞退、解聘或者解除劳动关系"⟩
theorem rule_95cb8e645411_28 (e) :
    evaluate check_95cb8e645411_28 e = .opposed ↔ Violated check_95cb8e645411_28 e :=
  conflict_iff _ _
example : tests check_95cb8e645411_28 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省文化市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128472fa00645
原文节选
第二十二条（节选）　互联网接入服务提供者在为互联网上网服务营业场所办理接入服务时，应当查验经营单位的《网络文化经营许可证》和营业执照；
分句条件义务
-/
def check_fe34fe33036a_22 : Branch := ⟨.d, "互联网接入服务提供者在为互联网上网服务营业场所办理接入服务时", "", "查验经营单位的《网络文化经营许可证》和营业执照", ""⟩
theorem rule_fe34fe33036a_22 (e) :
    evaluate check_fe34fe33036a_22 e = .opposed ↔ Violated check_fe34fe33036a_22 e :=
  conflict_iff _ _
example : tests check_fe34fe33036a_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省文化市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128472fa00645
原文节选
第二十六条（节选）　从事营业性艺术摄影、摄像的，不得拍摄、制作色情、淫秽的照片或者录像制品，不得侵犯他人的肖像权、名誉权、隐私权。
条件下的两项禁止
-/
def check_fe34fe33036a_26 : Branch := ⟨.bb, "从事营业性艺术摄影、摄像的", "", "拍摄、制作色情、淫秽的照片或者录像制品", "侵犯他人的肖像权、名誉权、隐私权"⟩
theorem rule_fe34fe33036a_26 (e) :
    evaluate check_fe34fe33036a_26 e = .opposed ↔ Violated check_fe34fe33036a_26 e :=
  conflict_iff _ _
example : tests check_fe34fe33036a_26 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省文化市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128472fa00645
原文节选
第三十七条（节选）　有关部门接到举报后，应当及时处理，并为举报者保密。
条件下的两项义务
-/
def check_fe34fe33036a_37 : Branch := ⟨.dd, "有关部门接到举报后", "", "及时处理", "为举报者保密"⟩
theorem rule_fe34fe33036a_37 (e) :
    evaluate check_fe34fe33036a_37 e = .opposed ↔ Violated check_fe34fe33036a_37 e :=
  conflict_iff _ _
example : tests check_fe34fe33036a_37 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省新就业形态劳动者劳动权益保障规定》
https://flk.npc.gov.cn/detail?id=ff808181987864eb01987e3a49802dee
原文节选
第十一条（节选）　不完全符合确立劳动关系情形但平台企业、平台用工合作企业对劳动者进行劳动管理的，平台企业、平台用工合作企业应当按照规定与新就业形态劳动者订立书面协议，合理确定双方的权利义务。
分句条件义务
-/
def check_e09639a590d7_11 : Branch := ⟨.d, "不完全符合确立劳动关系情形但平台企业、平台用工合作企业对劳动者进行劳动管理的", "平台企业、平台用工合作企业", "按照规定与新就业形态劳动者订立书面协议，合理确定双方的权利义务", ""⟩
theorem rule_e09639a590d7_11 (e) :
    evaluate check_e09639a590d7_11 e = .opposed ↔ Violated check_e09639a590d7_11 e :=
  conflict_iff _ _
example : tests check_e09639a590d7_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省新能源汽车产业集群发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f4682982112
原文节选
第二十七条（节选）　开展智能网联汽车道路测试示范应用的，应当向社会公布；
分句条件义务
-/
def check_935fed87757d_27 : Branch := ⟨.d, "开展智能网联汽车道路测试示范应用的", "", "向社会公布", ""⟩
theorem rule_935fed87757d_27 (e) :
    evaluate check_935fed87757d_27 e = .opposed ↔ Violated check_935fed87757d_27 e :=
  conflict_iff _ _
example : tests check_935fed87757d_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891d3924876
原文节选
第四十五条（节选）　景区有多处景观或者游览项目的，应当分别设置单项门票和多项联票、套票，并向旅游者公示。
条件下的两项义务
-/
def check_950f5ebbbdd9_45 : Branch := ⟨.dd, "景区有多处景观或者游览项目的", "", "分别设置单项门票和多项联票、套票", "向旅游者公示"⟩
theorem rule_950f5ebbbdd9_45 (e) :
    evaluate check_950f5ebbbdd9_45 e = .opposed ↔ Violated check_950f5ebbbdd9_45 e :=
  conflict_iff _ _
example : tests check_950f5ebbbdd9_45 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
