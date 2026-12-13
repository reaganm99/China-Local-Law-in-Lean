import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《常州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5351871e2a01
原文节选
第三十五条（节选）　市、县级市（区）人民政府及其有关部门应当依托线上线下政务服务渠道，在基本政务服务便捷化基础上，整合政务服务、社会服务和市场服务功能，构建增值服务体系，打造定制化、套餐式、模块化的涉企服务场景，为经营主体提供精准化、个性化衍生服务。
主语或事项与履行记录
-/
def check_1b1079f1390b_35 : Rule :=
  ⟨"市、县级市（区）人民政府及其有关部门", .subject, "应当依托线上线下政务服务渠道，在基本政务服务便捷化基础上，整合政务服务、社会服务和市场服务功能，构建增值服务体系，打造定制化、套餐式、模块化的涉企服务场景，为经营主体提供精准化、个性化衍生服务"⟩
theorem rule_1b1079f1390b_35 (e : Evidence) :
    review check_1b1079f1390b_35 e = .supports ↔ e.scope check_1b1079f1390b_35.lead = .yes ∧
      e.subject check_1b1079f1390b_35.lead = .yes ∧ frameMatches check_1b1079f1390b_35 e = .yes ∧ e.excepted = .no ∧
      found check_1b1079f1390b_35 e true = true ∧ found check_1b1079f1390b_35 e false = false :=
  support_iff check_1b1079f1390b_35 e
example : tests check_1b1079f1390b_35 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《常州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5351871e2a01
原文节选
第四十七条（节选）　市、县级市（区）人民政府及其有关部门、单位应当弘扬创新争先、务实担当、崇德向善、重义守信的人文精神特质，统筹推进文化软实力建设，加强历史文化遗产的保护、传承和利用，加强工业文化资源的研究与挖掘，推动文化、商业、旅游和体育融合发展，丰富文化产品和服务，打造具有独特性和辨识度的城市文化品牌。
主语或事项与履行记录
-/
def check_1b1079f1390b_47 : Rule :=
  ⟨"市、县级市（区）人民政府及其有关部门、单位", .subject, "应当弘扬创新争先、务实担当、崇德向善、重义守信的人文精神特质，统筹推进文化软实力建设，加强历史文化遗产的保护、传承和利用，加强工业文化资源的研究与挖掘，推动文化、商业、旅游和体育融合发展，丰富文化产品和服务，打造具有独特性和辨识度的城市文化品牌"⟩
theorem rule_1b1079f1390b_47 (e : Evidence) :
    review check_1b1079f1390b_47 e = .supports ↔ e.scope check_1b1079f1390b_47.lead = .yes ∧
      e.subject check_1b1079f1390b_47.lead = .yes ∧ frameMatches check_1b1079f1390b_47 e = .yes ∧ e.excepted = .no ∧
      found check_1b1079f1390b_47 e true = true ∧ found check_1b1079f1390b_47 e false = false :=
  support_iff check_1b1079f1390b_47 e
set_option maxRecDepth 4096 in
example : tests check_1b1079f1390b_47 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《常州市儿童友好城市建设条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072a770123c27
原文节选
第九条（节选）　市、县级市（区）人民政府编制和实施国民经济和社会发展规划、国土空间规划以及相关专项规划，应当践行儿童优先理念，完善城市功能布局，优化公共资源配置，推动城市建设适应儿童成长发展需求。
主语或事项与履行记录
-/
def check_d3c245e3de8e_9 : Rule :=
  ⟨"市、县级市（区）人民政府编制和实施国民经济和社会发展规划、国土空间规划以及相关专项规划，", .subject, "应当践行儿童优先理念，完善城市功能布局，优化公共资源配置，推动城市建设适应儿童成长发展需求"⟩
theorem rule_d3c245e3de8e_9 (e : Evidence) :
    review check_d3c245e3de8e_9 e = .supports ↔ e.scope check_d3c245e3de8e_9.lead = .yes ∧
      e.subject check_d3c245e3de8e_9.lead = .yes ∧ frameMatches check_d3c245e3de8e_9 e = .yes ∧ e.excepted = .no ∧
      found check_d3c245e3de8e_9 e true = true ∧ found check_d3c245e3de8e_9 e false = false :=
  support_iff check_d3c245e3de8e_9 e
example : tests check_d3c245e3de8e_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《常州市儿童友好城市建设条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072a770123c27
原文节选
第二十五条（节选）　家庭教育指导机构和指导站（点）应当通过入户指导、组织公益活动和亲子活动、家长课堂以及联合幼儿园和托育机构开展线下指导服务等方式，推进科学育儿指导服务便利可及，丰富家庭科学育儿指导服务内容和形式。
主语或事项与履行记录
-/
def check_d3c245e3de8e_25 : Rule :=
  ⟨"家庭教育指导机构和指导站（点）", .subject, "应当通过入户指导、组织公益活动和亲子活动、家长课堂以及联合幼儿园和托育机构开展线下指导服务等方式，推进科学育儿指导服务便利可及，丰富家庭科学育儿指导服务内容和形式"⟩
theorem rule_d3c245e3de8e_25 (e : Evidence) :
    review check_d3c245e3de8e_25 e = .supports ↔ e.scope check_d3c245e3de8e_25.lead = .yes ∧
      e.subject check_d3c245e3de8e_25.lead = .yes ∧ frameMatches check_d3c245e3de8e_25 e = .yes ∧ e.excepted = .no ∧
      found check_d3c245e3de8e_25 e true = true ∧ found check_d3c245e3de8e_25 e false = false :=
  support_iff check_d3c245e3de8e_25 e
example : tests check_d3c245e3de8e_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《常州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61b6f6435d08
原文节选
第二十一条（节选）　起草地方性法规草案，应当就法规的调整范围、涉及的主要问题和解决办法、需要建立的制度和采取的措施、权利义务关系、同有关法律法规的衔接、立法的成本效益、对不同群体的影响等问题进行调研和论证，征求人大代表、相关部门、基层单位、管理相对人和有关专家的意见，依法开展公平竞争审查、风险评估、男女平等评估等工作。
主语或事项与履行记录
-/
def check_35f278c2ae71_21 : Rule :=
  ⟨"起草地方性法规草案，", .subject, "应当就法规的调整范围、涉及的主要问题和解决办法、需要建立的制度和采取的措施、权利义务关系、同有关法律法规的衔接、立法的成本效益、对不同群体的影响等问题进行调研和论证，征求人大代表、相关部门、基层单位、管理相对人和有关专家的意见，依法开展公平竞争审查、风险评估、男女平等评估等工作"⟩
theorem rule_35f278c2ae71_21 (e : Evidence) :
    review check_35f278c2ae71_21 e = .supports ↔ e.scope check_35f278c2ae71_21.lead = .yes ∧
      e.subject check_35f278c2ae71_21.lead = .yes ∧ frameMatches check_35f278c2ae71_21 e = .yes ∧ e.excepted = .no ∧
      found check_35f278c2ae71_21 e true = true ∧ found check_35f278c2ae71_21 e false = false :=
  support_iff check_35f278c2ae71_21 e
set_option maxRecDepth 4096 in
example : tests check_35f278c2ae71_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《常州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61b6f6435d08
原文节选
第二十二条（节选）　提出地方性法规案的机关，在提出地方性法规案之前，对法规草案中重大问题的不同意见，应当负责做好协调工作。
主语或事项与履行记录
-/
def check_35f278c2ae71_22 : Rule :=
  ⟨"提出地方性法规案的机关，在提出地方性法规案之前，对法规草案中重大问题的不同意见，", .subject, "应当负责做好协调工作"⟩
theorem rule_35f278c2ae71_22 (e : Evidence) :
    review check_35f278c2ae71_22 e = .supports ↔ e.scope check_35f278c2ae71_22.lead = .yes ∧
      e.subject check_35f278c2ae71_22.lead = .yes ∧ frameMatches check_35f278c2ae71_22 e = .yes ∧ e.excepted = .no ∧
      found check_35f278c2ae71_22 e true = true ∧ found check_35f278c2ae71_22 e false = false :=
  support_iff check_35f278c2ae71_22 e
example : tests check_35f278c2ae71_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《常州市劳动教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a250fb6f505ef
原文节选
第五条（节选）　劳动教育是家庭、学校、政府和社会的共同责任，应当构建家庭为基础、学校为主导、政府统筹推动、社会协同支持的劳动教育工作格局，形成具有本市特色的校内校外结合、课程体系完善、资源丰富多样、体制机制健全的劳动教育体系。
主语或事项与履行记录
-/
def check_7164a3c0e01f_5 : Rule :=
  ⟨"劳动教育是家庭、学校、政府和社会的共同责任，", .subject, "应当构建家庭为基础、学校为主导、政府统筹推动、社会协同支持的劳动教育工作格局，形成具有本市特色的校内校外结合、课程体系完善、资源丰富多样、体制机制健全的劳动教育体系"⟩
theorem rule_7164a3c0e01f_5 (e : Evidence) :
    review check_7164a3c0e01f_5 e = .supports ↔ e.scope check_7164a3c0e01f_5.lead = .yes ∧
      e.subject check_7164a3c0e01f_5.lead = .yes ∧ frameMatches check_7164a3c0e01f_5 e = .yes ∧ e.excepted = .no ∧
      found check_7164a3c0e01f_5 e true = true ∧ found check_7164a3c0e01f_5 e false = false :=
  support_iff check_7164a3c0e01f_5 e
example : tests check_7164a3c0e01f_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《常州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816034f56d0
原文节选
第十八条（节选）　历史文化名城、历史文化街区、历史文化名镇、历史文化名村、中国传统村落和历史地段的保护规划，应当报其所在的市、辖市人民代表大会常务委员会审议，审议意见交由市、辖市人民政府研究处理。
主语或事项与履行记录
-/
def check_b939f66f4944_18 : Rule :=
  ⟨"历史文化名城、历史文化街区、历史文化名镇、历史文化名村、中国传统村落和历史地段的保护规划，", .subject, "应当报其所在的市、辖市人民代表大会常务委员会审议，审议意见交由市、辖市人民政府研究处理"⟩
theorem rule_b939f66f4944_18 (e : Evidence) :
    review check_b939f66f4944_18 e = .supports ↔ e.scope check_b939f66f4944_18.lead = .yes ∧
      e.subject check_b939f66f4944_18.lead = .yes ∧ frameMatches check_b939f66f4944_18 e = .yes ∧ e.excepted = .no ∧
      found check_b939f66f4944_18 e true = true ∧ found check_b939f66f4944_18 e false = false :=
  support_iff check_b939f66f4944_18 e
example : tests check_b939f66f4944_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《常州市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412ef2232169
原文节选
第三十六条（节选）　市、县级市（区）人民政府应当结合城市新区建设、旧城改造和道路新建、改建、扩建，在重要地段和管线密集区，稳步推进综合管廊规划建设，提高地下空间利用效率。
主语或事项与履行记录
-/
def check_365cc74902ec_36 : Rule :=
  ⟨"市、县级市（区）人民政府", .subject, "应当结合城市新区建设、旧城改造和道路新建、改建、扩建，在重要地段和管线密集区，稳步推进综合管廊规划建设，提高地下空间利用效率"⟩
theorem rule_365cc74902ec_36 (e : Evidence) :
    review check_365cc74902ec_36 e = .supports ↔ e.scope check_365cc74902ec_36.lead = .yes ∧
      e.subject check_365cc74902ec_36.lead = .yes ∧ frameMatches check_365cc74902ec_36 e = .yes ∧ e.excepted = .no ∧
      found check_365cc74902ec_36 e true = true ∧ found check_365cc74902ec_36 e false = false :=
  support_iff check_365cc74902ec_36 e
example : tests check_365cc74902ec_36 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《常州市新能源产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61bc1f965d58
原文节选
第三条（节选）　促进新能源产业发展，应当坚持市场主导、政府推动，创新引领、应用驱动，统筹协同、开放合作的原则。
主语或事项与履行记录
-/
def check_5e1a84009411_3 : Rule :=
  ⟨"促进新能源产业发展，", .subject, "应当坚持市场主导、政府推动，创新引领、应用驱动，统筹协同、开放合作的原则"⟩
theorem rule_5e1a84009411_3 (e : Evidence) :
    review check_5e1a84009411_3 e = .supports ↔ e.scope check_5e1a84009411_3.lead = .yes ∧
      e.subject check_5e1a84009411_3.lead = .yes ∧ frameMatches check_5e1a84009411_3 e = .yes ∧ e.excepted = .no ∧
      found check_5e1a84009411_3 e true = true ∧ found check_5e1a84009411_3 e false = false :=
  support_iff check_5e1a84009411_3 e
example : tests check_5e1a84009411_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《常州市新能源产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61bc1f965d58
原文节选
第四十五条（节选）　市、县级市（区）人民政府及其有关部门应当创新政策措施，简化服务程序，建立统一、公开、公正、高效、便民的公共服务体制机制，为新能源产业发展提供保障。
主语或事项与履行记录
-/
def check_5e1a84009411_45 : Rule :=
  ⟨"市、县级市（区）人民政府及其有关部门", .subject, "应当创新政策措施，简化服务程序，建立统一、公开、公正、高效、便民的公共服务体制机制，为新能源产业发展提供保障"⟩
theorem rule_5e1a84009411_45 (e : Evidence) :
    review check_5e1a84009411_45 e = .supports ↔ e.scope check_5e1a84009411_45.lead = .yes ∧
      e.subject check_5e1a84009411_45.lead = .yes ∧ frameMatches check_5e1a84009411_45 e = .yes ∧ e.excepted = .no ∧
      found check_5e1a84009411_45 e true = true ∧ found check_5e1a84009411_45 e false = false :=
  support_iff check_5e1a84009411_45 e
example : tests check_5e1a84009411_45 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《常州市河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca41753ef55bb
原文节选
第十一条（节选）　编制或者修改国土空间规划，应当注重规划区内原有河道的规划保护和新河道的规划建设，注重发挥河道的综合功能。
主语或事项与履行记录
-/
def check_9009cfd5370c_11 : Rule :=
  ⟨"编制或者修改国土空间规划，", .subject, "应当注重规划区内原有河道的规划保护和新河道的规划建设，注重发挥河道的综合功能"⟩
theorem rule_9009cfd5370c_11 (e : Evidence) :
    review check_9009cfd5370c_11 e = .supports ↔ e.scope check_9009cfd5370c_11.lead = .yes ∧
      e.subject check_9009cfd5370c_11.lead = .yes ∧ frameMatches check_9009cfd5370c_11 e = .yes ∧ e.excepted = .no ∧
      found check_9009cfd5370c_11 e true = true ∧ found check_9009cfd5370c_11 e false = false :=
  support_iff check_9009cfd5370c_11 e
example : tests check_9009cfd5370c_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《常州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b30e71da18b9
原文节选
第二十二条（节选）　市、县级市（区）人民政府及其有关部门应当围绕本市重点产业，建立科技型中小微企业、高新技术企业以及瞪羚企业、独角兽企业、专精特新企业等成长培育机制，指导培育创新能力强、竞争优势明显的高成长性科技型企业。
主语或事项与履行记录
-/
def check_b13862ed2e0b_22 : Rule :=
  ⟨"市、县级市（区）人民政府及其有关部门", .subject, "应当围绕本市重点产业，建立科技型中小微企业、高新技术企业以及瞪羚企业、独角兽企业、专精特新企业等成长培育机制，指导培育创新能力强、竞争优势明显的高成长性科技型企业"⟩
theorem rule_b13862ed2e0b_22 (e : Evidence) :
    review check_b13862ed2e0b_22 e = .supports ↔ e.scope check_b13862ed2e0b_22.lead = .yes ∧
      e.subject check_b13862ed2e0b_22.lead = .yes ∧ frameMatches check_b13862ed2e0b_22 e = .yes ∧ e.excepted = .no ∧
      found check_b13862ed2e0b_22 e true = true ∧ found check_b13862ed2e0b_22 e false = false :=
  support_iff check_b13862ed2e0b_22 e
example : tests check_b13862ed2e0b_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
