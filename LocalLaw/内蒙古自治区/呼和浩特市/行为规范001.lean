import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《呼和浩特市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909154ac8e74e3
-/
/- 原文节选　第六条　市人民代表大会及其常务委员会应当坚持科学立法、民主立法、依法立法，通过制定、修改、废止、解释地方性法规等多种形式，增强立法的系统性、整体性、协同性、时效性。 -/
def norm_6d9f1df4566d_6 : Norm := ⟨"市人民代表大会及其常务委员会", "坚持科学立法、民主立法、依法立法，通过制定、修改、废止、解释地方性法规等多种形式，增强立法的系统性、整体性、协同性、时效性", .require⟩
theorem cases_6d9f1df4566d_6 : Cases norm_6d9f1df4566d_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市人民代表大会及其常务委员会应当加强对立法工作的组织协调，坚持党委领导、人大主导、政府依托、各方参与的立法工作格局。 -/
def norm_6d9f1df4566d_7 : Norm := ⟨"市人民代表大会及其常务委员会", "加强对立法工作的组织协调，坚持党委领导、人大主导、政府依托、各方参与的立法工作格局", .require⟩
theorem cases_6d9f1df4566d_7 : Cases norm_6d9f1df4566d_7 .aligned .opposed := obligation _ _

/- 原文节选　第五十八条　常务委员会应当健全地方性法规清理工作长效机制。 -/
def norm_6d9f1df4566d_58 : Norm := ⟨"常务委员会", "健全地方性法规清理工作长效机制", .require⟩
theorem cases_6d9f1df4566d_58 : Cases norm_6d9f1df4566d_58 .aligned .opposed := obligation _ _

/- 《呼和浩特市人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701854248df5f0f94
-/
/- 原文节选　第五十条　常务委员会应当加强市人民代表大会代表的工作，尊重代表主体地位，发挥代表的主体作用。 -/
def norm_1e6d29cf4ee6_50 : Norm := ⟨"常务委员会", "加强市人民代表大会代表的工作，尊重代表主体地位，发挥代表的主体作用", .require⟩
theorem cases_1e6d29cf4ee6_50 : Cases norm_1e6d29cf4ee6_50 .aligned .opposed := obligation _ _

/- 《呼和浩特市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51ef26ed7062
-/
/- 原文节选　第二条　常务委员会应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，依照法定职权和法定程序举行会议、开展工作。 -/
def norm_225dcff0277c_2 : Norm := ⟨"常务委员会", "坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，依照法定职权和法定程序举行会议、开展工作", .require⟩
theorem cases_225dcff0277c_2 : Cases norm_225dcff0277c_2 .aligned .opposed := obligation _ _

/- 原文节选　第四条　常务委员会应当坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，体现人民意志，保障人民权益。 -/
def norm_225dcff0277c_4 : Norm := ⟨"常务委员会", "坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，体现人民意志，保障人民权益", .require⟩
theorem cases_225dcff0277c_4 : Cases norm_225dcff0277c_4 .aligned .opposed := obligation _ _

/- 《呼和浩特市国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e5c4671be
-/
/- 原文节选　第十一条　高等学校应当设置适当的国防教育课程，把军事训练纳入学校的教学计划，实施常规管理。 -/
def norm_e3b179dc95d2_11 : Norm := ⟨"高等学校", "设置适当的国防教育课程，把军事训练纳入学校的教学计划，实施常规管理", .require⟩
theorem cases_e3b179dc95d2_11 : Cases norm_e3b179dc95d2_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　企业事业单位应当将国防教育列入职工教育计划，结合政治教育、职业道德教育、业务培训、文化体育等活动对职工进行国防教育。 -/
def norm_e3b179dc95d2_13 : Norm := ⟨"企业事业单位", "将国防教育列入职工教育计划，结合政治教育、职业道德教育、业务培训、文化体育等活动对职工进行国防教育", .require⟩
theorem cases_e3b179dc95d2_13 : Cases norm_e3b179dc95d2_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　基层群众性自治组织应当将国防教育纳入社区、农村社会主义精神文明建设中，结合征兵、拥军优属、以及纪念日、重大节日和民族传统节日对居民、村民进行国防教育。 -/
def norm_e3b179dc95d2_15 : Norm := ⟨"基层群众性自治组织", "将国防教育纳入社区、农村社会主义精神文明建设中，结合征兵、拥军优属、以及纪念日、重大节日和民族传统节日对居民、村民进行国防教育", .require⟩
theorem cases_e3b179dc95d2_15 : Cases norm_e3b179dc95d2_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市和旗县区人民政府应当根据国防教育的需要在财政预算中保障国防教育的所需经费。 -/
def norm_e3b179dc95d2_17 : Norm := ⟨"市和旗县区人民政府", "根据国防教育的需要在财政预算中保障国防教育的所需经费", .require⟩
theorem cases_e3b179dc95d2_17 : Cases norm_e3b179dc95d2_17 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市和旗县区人民政府应当加强对国防教育基地的规划、建设和管理，并为其发挥作用提供必要的保障。 -/
def norm_e3b179dc95d2_19 : Norm := ⟨"市和旗县区人民政府", "加强对国防教育基地的规划、建设和管理，并为其发挥作用提供必要的保障", .require⟩
theorem cases_e3b179dc95d2_19 : Cases norm_e3b179dc95d2_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　本行政区域内的军事机关应当根据需要和可能，为驻地有组织的国防教育活动提供必要的军事训练场地和设施。 -/
def norm_e3b179dc95d2_23 : Norm := ⟨"本行政区域内的军事机关", "根据需要和可能，为驻地有组织的国防教育活动提供必要的军事训练场地和设施", .require⟩
theorem cases_e3b179dc95d2_23 : Cases norm_e3b179dc95d2_23 .aligned .opposed := obligation _ _

/- 《呼和浩特市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2865d6067a9b
-/
/- 原文节选　第八条　任何组织和个人不得随意撤销、合并工会组织，或者将工会组织归属其他部门。 -/
def norm_267bdf562330_8 : Norm := ⟨"任何组织和个人", "随意撤销、合并工会组织，或者将工会组织归属其他部门", .forbid⟩
theorem cases_267bdf562330_8 : Cases norm_267bdf562330_8 .opposed .aligned := prohibition _ _

/- 《呼和浩特市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009e09b32ec0
-/
/- 原文节选　第十九条　承办单位应当遵循诉求事项单单有回应、件件有反馈的原则，对诉求办理过程和结果负责。 -/
def norm_31938b23826a_19 : Norm := ⟨"承办单位", "遵循诉求事项单单有回应、件件有反馈的原则，对诉求办理过程和结果负责", .require⟩
theorem cases_31938b23826a_19 : Cases norm_31938b23826a_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　市接诉即办工作管理部门应当在保守国家秘密、商业秘密、个人隐私的前提下，充分运用大数据、云计算、人工智能等技术，开展诉求相关数据动态监测、汇总分析，定时编制工作报告，提出工作建议，为基层治理和科学决策、精准施策提供支撑。 -/
def norm_31938b23826a_29 : Norm := ⟨"市接诉即办工作管理部门", "在保守国家秘密、商业秘密、个人隐私的前提下，充分运用大数据、云计算、人工智能等技术，开展诉求相关数据动态监测、汇总分析，定时编制工作报告，提出工作建议，为基层治理和科学决策、精准施策提供支撑", .require⟩
theorem cases_31938b23826a_29 : Cases norm_31938b23826a_29 .aligned .opposed := obligation _ _

/- 《呼和浩特市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7105eb6f07cb
-/
/- 原文节选　第七条　公民应当铸牢中华民族共同体意识，维护国家统一，自觉践行社会主义核心价值观，遵守法律法规，弘扬中华民族传统美德，加强社会公德、职业道德、家庭美德、个人品德修养，积极参与文明城市建设。 -/
def norm_693b3424b1c4_7 : Norm := ⟨"公民", "铸牢中华民族共同体意识，维护国家统一，自觉践行社会主义核心价值观，遵守法律法规，弘扬中华民族传统美德，加强社会公德、职业道德、家庭美德、个人品德修养，积极参与文明城市建设", .require⟩
theorem cases_693b3424b1c4_7 : Cases norm_693b3424b1c4_7 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　文化行政管理部门应当引导公共文化活动，倡导文明行为，指导各类文化单位和组织进行文明行为宣传普及活动。 -/
def norm_693b3424b1c4_29 : Norm := ⟨"文化行政管理部门", "引导公共文化活动，倡导文明行为，指导各类文化单位和组织进行文明行为宣传普及活动", .require⟩
theorem cases_693b3424b1c4_29 : Cases norm_693b3424b1c4_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　市人民政府应当建立文明行为信用激励机制，建立文明行为信用积分制度，将公民的文明行为信用积分纳入统一的社会信用体系，对公民文明行为给予激励。 -/
def norm_693b3424b1c4_34 : Norm := ⟨"市人民政府", "建立文明行为信用激励机制，建立文明行为信用积分制度，将公民的文明行为信用积分纳入统一的社会信用体系，对公民文明行为给予激励", .require⟩
theorem cases_693b3424b1c4_34 : Cases norm_693b3424b1c4_34 .aligned .opposed := obligation _ _

/- 《呼和浩特市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a60c56d4a
-/
/- 原文节选　第四条　市和旗县区人民政府及有关部门应当按照各自的职责，维护和保障残疾人权益，做好残疾人保障工作。 -/
def norm_b0f34160bb11_4 : Norm := ⟨"市和旗县区人民政府及有关部门", "按照各自的职责，维护和保障残疾人权益，做好残疾人保障工作", .require⟩
theorem cases_b0f34160bb11_4 : Cases norm_b0f34160bb11_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　市和旗县区人民政府应当将残疾人事业纳入国民经济和社会发展规划及年度计划，残疾人事业经费列入本级财政预算，并随着财政收入的增长逐步增加。 -/
def norm_b0f34160bb11_5 : Norm := ⟨"市和旗县区人民政府", "将残疾人事业纳入国民经济和社会发展规划及年度计划，残疾人事业经费列入本级财政预算，并随着财政收入的增长逐步增加", .require⟩
theorem cases_b0f34160bb11_5 : Cases norm_b0f34160bb11_5 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市和旗县区人民政府应当在社区设立残疾人康复站，乡镇卫生院、村卫生室根据当地实际情况，建立残疾人康复场所，组织开展技术培训和专业指导，为残疾人开展康复服务。 -/
def norm_b0f34160bb11_10 : Norm := ⟨"市和旗县区人民政府", "在社区设立残疾人康复站，乡镇卫生院、村卫生室根据当地实际情况，建立残疾人康复场所，组织开展技术培训和专业指导，为残疾人开展康复服务", .require⟩
theorem cases_b0f34160bb11_10 : Cases norm_b0f34160bb11_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市和旗县区人民政府应当对智障、脑瘫、孤独症等所有符合条件的残疾儿童康复训练和辅助器具配置给予补贴。 -/
def norm_b0f34160bb11_11 : Norm := ⟨"市和旗县区人民政府", "对智障、脑瘫、孤独症等所有符合条件的残疾儿童康复训练和辅助器具配置给予补贴", .require⟩
theorem cases_b0f34160bb11_11 : Cases norm_b0f34160bb11_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市和旗县区人民政府应当加大特殊教育经费的投入，提高特殊教育学校学生生活补贴标准并免收住宿费。 -/
def norm_b0f34160bb11_13 : Norm := ⟨"市和旗县区人民政府", "加大特殊教育经费的投入，提高特殊教育学校学生生活补贴标准并免收住宿费", .require⟩
theorem cases_b0f34160bb11_13 : Cases norm_b0f34160bb11_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市和旗县区人民政府应当将特殊教育学校的建设纳入教育事业发展总体规划，并组织建设不同类型的特殊教育学校或者设立相应数量的特殊教育班，满足残疾儿童和少年的就学需要。 -/
def norm_b0f34160bb11_14 : Norm := ⟨"市和旗县区人民政府", "将特殊教育学校的建设纳入教育事业发展总体规划，并组织建设不同类型的特殊教育学校或者设立相应数量的特殊教育班，满足残疾儿童和少年的就学需要", .require⟩
theorem cases_b0f34160bb11_14 : Cases norm_b0f34160bb11_14 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　任何单位不得租借残疾人证件虚假安排残疾人就业。 -/
def norm_b0f34160bb11_19 : Norm := ⟨"任何单位", "租借残疾人证件虚假安排残疾人就业", .forbid⟩
theorem cases_b0f34160bb11_19 : Cases norm_b0f34160bb11_19 .opposed .aligned := prohibition _ _

/- 原文节选　第二十条　市和旗县区劳动和社会保障部门应当会同残疾人联合会，依法将全市按比例安排残疾人就业工作和残疾职工社会保险情况纳入劳动监察范围，依法监督用人单位，保障残疾人劳动就业的合法权益。 -/
def norm_b0f34160bb11_20 : Norm := ⟨"市和旗县区劳动和社会保障部门", "会同残疾人联合会，依法将全市按比例安排残疾人就业工作和残疾职工社会保险情况纳入劳动监察范围，依法监督用人单位，保障残疾人劳动就业的合法权益", .require⟩
theorem cases_b0f34160bb11_20 : Cases norm_b0f34160bb11_20 .aligned .opposed := obligation _ _

/- 《呼和浩特市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8d11474229c
-/
/- 原文节选　第十八条　旗县区人民政府应当建立本地区湿地后备资源库。 -/
def norm_73999f8dd6fe_18 : Norm := ⟨"旗县区人民政府", "建立本地区湿地后备资源库", .require⟩
theorem cases_73999f8dd6fe_18 : Cases norm_73999f8dd6fe_18 .aligned .opposed := obligation _ _

/- 《呼和浩特市科学技术进步促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ffee76185
-/
/- 原文节选　第十三条　市人民政府应当与金融机构制定科学技术与金融相结合的科学技术创新政策，建立信息沟通机制，定期发布科技型企业及高新技术项目建设情况，鼓励和引导金融机构开发符合科技型企业需求的金融产品和金融服务。 -/
def norm_adc4bb2b4d44_13 : Norm := ⟨"市人民政府", "与金融机构制定科学技术与金融相结合的科学技术创新政策，建立信息沟通机制，定期发布科技型企业及高新技术项目建设情况，鼓励和引导金融机构开发符合科技型企业需求的金融产品和金融服务", .require⟩
theorem cases_adc4bb2b4d44_13 : Cases norm_adc4bb2b4d44_13 .aligned .opposed := obligation _ _

/- 《呼和浩特市中心城区环城水带保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019192b8d3a90ee6
-/
/- 原文节选　第十六条　市人民政府水行政主管部门应当组织新城区、回民区、玉泉区、赛罕区人民政府相关主管部门配置环城水带内河道的生态水量，保障河道生态基流，维持水体自净能力。 -/
def norm_40258fe1ead0_16 : Norm := ⟨"市人民政府水行政主管部门", "组织新城区、回民区、玉泉区、赛罕区人民政府相关主管部门配置环城水带内河道的生态水量，保障河道生态基流，维持水体自净能力", .require⟩
theorem cases_40258fe1ead0_16 : Cases norm_40258fe1ead0_16 .aligned .opposed := obligation _ _

/- 《呼和浩特市人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b5823169278c
-/
/- 原文节选　第四条　市人民代表大会代表必须维护人民代表大会制度。 -/
def norm_271db2382d6f_4 : Norm := ⟨"市人民代表大会代表", "维护人民代表大会制度", .require⟩
theorem cases_271db2382d6f_4 : Cases norm_271db2382d6f_4 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　代表应当以多种方式向原选举单位报告履职情况，接受原选举单位的监督。 -/
def norm_271db2382d6f_31 : Norm := ⟨"代表", "以多种方式向原选举单位报告履职情况，接受原选举单位的监督", .require⟩
theorem cases_271db2382d6f_31 : Cases norm_271db2382d6f_31 .aligned .opposed := obligation _ _

/- 《呼和浩特市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc9bbbe25258
-/
/- 原文节选　第三十六条　有关机关和组织应当在收到代表建议、批评和意见之日起三个月内，至迟不超过六个月，予以办理并答复。 -/
def norm_c55ad1cb84af_36 : Norm := ⟨"有关机关和组织", "在收到代表建议、批评和意见之日起三个月内，至迟不超过六个月，予以办理并答复", .require⟩
theorem cases_c55ad1cb84af_36 : Cases norm_c55ad1cb84af_36 .aligned .opposed := obligation _ _

/- 原文节选　第五十八条　调查委员会应当向市人民代表大会提出调查报告。 -/
def norm_c55ad1cb84af_58 : Norm := ⟨"调查委员会", "向市人民代表大会提出调查报告", .require⟩
theorem cases_c55ad1cb84af_58 : Cases norm_c55ad1cb84af_58 .aligned .opposed := obligation _ _

/- 《呼和浩特市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a45b6e0d3442a
-/
/- 原文节选　第十三条　物业服务行业协会应当加强行业自律，贯彻执行有关法律、法规和政策，依法编制行业服务规范，开展行业培训，提供行业发展动态、信息，提出改进服务的意见及建议，调解物业服务人之间的纠纷，维护物业服务人合法权益，促进物业服务行业科学、规范、健康发展。 -/
def norm_09efb66b2d87_13 : Norm := ⟨"物业服务行业协会", "加强行业自律，贯彻执行有关法律、法规和政策，依法编制行业服务规范，开展行业培训，提供行业发展动态、信息，提出改进服务的意见及建议，调解物业服务人之间的纠纷，维护物业服务人合法权益，促进物业服务行业科学、规范、健康发展", .require⟩
theorem cases_09efb66b2d87_13 : Cases norm_09efb66b2d87_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　新建住宅建设单位应当依法设计配置具备水、电、热、通风、自然采光等基本使用功能和使用条件的房屋作为物业服务用房和业主委员会议事活动用房，并且不计入公摊面积。 -/
def norm_09efb66b2d87_15 : Norm := ⟨"新建住宅建设单位", "依法设计配置具备水、电、热、通风、自然采光等基本使用功能和使用条件的房屋作为物业服务用房和业主委员会议事活动用房，并且不计入公摊面积", .require⟩
theorem cases_09efb66b2d87_15 : Cases norm_09efb66b2d87_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　业主委员会应当依法维护业主的合法权益，对不符合法律法规、政策规定的诉求，做好宣传教育、引导说服工作。 -/
def norm_09efb66b2d87_26 : Norm := ⟨"业主委员会", "依法维护业主的合法权益，对不符合法律法规、政策规定的诉求，做好宣传教育、引导说服工作", .require⟩
theorem cases_09efb66b2d87_26 : Cases norm_09efb66b2d87_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　业主委员会应当制定档案和印章管理等工作制度，制作和保管会议记录、共有财产资料、会计凭证、会计账簿、财务报表等有关文件及印鉴，并建立相关档案。 -/
def norm_09efb66b2d87_27 : Norm := ⟨"业主委员会", "制定档案和印章管理等工作制度，制作和保管会议记录、共有财产资料、会计凭证、会计账簿、财务报表等有关文件及印鉴，并建立相关档案", .require⟩
theorem cases_09efb66b2d87_27 : Cases norm_09efb66b2d87_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　市人民政府物业行政主管部门应当制定并公布物业服务清单，明确物业服务内容和标准。 -/
def norm_09efb66b2d87_33 : Norm := ⟨"市人民政府物业行政主管部门", "制定并公布物业服务清单，明确物业服务内容和标准", .require⟩
theorem cases_09efb66b2d87_33 : Cases norm_09efb66b2d87_33 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　旗县区人民政府应当加强老旧住宅小区改造，乡镇人民政府、街道办事处结合微小老旧小区的规模、位置实施拆墙并院，重新划分整合物业管理区域，并在相应区域内显著位置进行公告。 -/
def norm_09efb66b2d87_46 : Norm := ⟨"旗县区人民政府", "加强老旧住宅小区改造，乡镇人民政府、街道办事处结合微小老旧小区的规模、位置实施拆墙并院，重新划分整合物业管理区域，并在相应区域内显著位置进行公告", .require⟩
theorem cases_09efb66b2d87_46 : Cases norm_09efb66b2d87_46 .aligned .opposed := obligation _ _

/- 《呼和浩特市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c9a01430a
-/
/- 原文节选　第二条　居住在本市行政区域内的适龄公民应当履行植树义务。 -/
def norm_8b889ea7ac66_2 : Norm := ⟨"居住在本市行政区域内的适龄公民", "履行植树义务", .require⟩
theorem cases_8b889ea7ac66_2 : Cases norm_8b889ea7ac66_2 .aligned .opposed := obligation _ _

/- 《呼和浩特市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b48d5a825687d
-/
/- 原文节选　第十二条　任何单位和个人不得擅自占用、挖掘公路。 -/
def norm_36fb88c595ba_12 : Norm := ⟨"任何单位和个人", "擅自占用、挖掘公路", .forbid⟩
theorem cases_36fb88c595ba_12 : Cases norm_36fb88c595ba_12 .opposed .aligned := prohibition _ _

/- 《呼和浩特市再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2d7212e9264d
-/
/- 原文节选　第七条　市人民政府住房和城乡建设主管部门应当组织编制再生水专项规划，报市人民政府批准实施。 -/
def norm_f939f8f6d0f4_7 : Norm := ⟨"市人民政府住房和城乡建设主管部门", "组织编制再生水专项规划，报市人民政府批准实施", .require⟩
theorem cases_f939f8f6d0f4_7 : Cases norm_f939f8f6d0f4_7 .aligned .opposed := obligation _ _

/- 《呼和浩特市博物馆发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190914495cb0448
-/
/- 原文节选　第六条　市人民政府文物主管部门应当会同自然资源部门，根据国民经济和社会发展规划、国土空间规划编制博物馆事业发展规划，报市人民政府批准后实施。 -/
def norm_088866b86a31_6 : Norm := ⟨"市人民政府文物主管部门", "会同自然资源部门，根据国民经济和社会发展规划、国土空间规划编制博物馆事业发展规划，报市人民政府批准后实施", .require⟩
theorem cases_088866b86a31_6 : Cases norm_088866b86a31_6 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市人民政府及其文物主管部门应当配合“一带一路”倡议、京津冀与内蒙古协同发展、黄河流域生态保护和高质量发展等国家重大战略，以及长城、黄河国家文化公园建设等国家重大文化工程，加强博物馆资源整合与协同创新。 -/
def norm_088866b86a31_13 : Norm := ⟨"市人民政府及其文物主管部门", "配合“一带一路”倡议、京津冀与内蒙古协同发展、黄河流域生态保护和高质量发展等国家重大战略，以及长城、黄河国家文化公园建设等国家重大文化工程，加强博物馆资源整合与协同创新", .require⟩
theorem cases_088866b86a31_13 : Cases norm_088866b86a31_13 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市人民政府文物主管部门应当公布本市博物馆的名录。 -/
def norm_088866b86a31_19 : Norm := ⟨"市人民政府文物主管部门", "公布本市博物馆的名录", .require⟩
theorem cases_088866b86a31_19 : Cases norm_088866b86a31_19 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　旗县级以上人民代表大会常务委员会应当通过听取和审议专项工作报告、组织执法检查等方式，加强对博物馆事业发展工作的监督。 -/
def norm_088866b86a31_42 : Norm := ⟨"旗县级以上人民代表大会常务委员会", "通过听取和审议专项工作报告、组织执法检查等方式，加强对博物馆事业发展工作的监督", .require⟩
theorem cases_088866b86a31_42 : Cases norm_088866b86a31_42 .aligned .opposed := obligation _ _

/- 《呼和浩特市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8d0951f2297
-/
/- 原文节选　第十二条　古树名木主管部门应当根据古树名木资源普查情况，确定树龄在五十年以上不满一百年的树木作为古树后备资源进行登记，建立档案，明确养护管理责任，实行严格保护。 -/
def norm_0f193815e908_12 : Norm := ⟨"古树名木主管部门", "根据古树名木资源普查情况，确定树龄在五十年以上不满一百年的树木作为古树后备资源进行登记，建立档案，明确养护管理责任，实行严格保护", .require⟩
theorem cases_0f193815e908_12 : Cases norm_0f193815e908_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　古树名木主管部门应当根据古树名木的保护级别，实行“一树一策”，制定相应的保护措施，并通过报纸、网络等新闻媒体向社会公布。 -/
def norm_0f193815e908_13 : Norm := ⟨"古树名木主管部门", "根据古树名木的保护级别，实行“一树一策”，制定相应的保护措施，并通过报纸、网络等新闻媒体向社会公布", .require⟩
theorem cases_0f193815e908_13 : Cases norm_0f193815e908_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　古树名木主管部门应当与日常养护责任人签订日常养护协议，根据古树名木权属情况、保护等级、养护状况、养护费用等，明确双方权利义务。 -/
def norm_0f193815e908_15 : Norm := ⟨"古树名木主管部门", "与日常养护责任人签订日常养护协议，根据古树名木权属情况、保护等级、养护状况、养护费用等，明确双方权利义务", .require⟩
theorem cases_0f193815e908_15 : Cases norm_0f193815e908_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　古树名木主管部门应当加强古树名木养护技术规范的宣传和培训。 -/
def norm_0f193815e908_16 : Norm := ⟨"古树名木主管部门", "加强古树名木养护技术规范的宣传和培训", .require⟩
theorem cases_0f193815e908_16 : Cases norm_0f193815e908_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　古树名木主管部门应当利用现代信息技术手段，建立古树名木资源电子数据库，实行网络监测，信息联动，实时了解更新古树名木的有关情况。 -/
def norm_0f193815e908_18 : Norm := ⟨"古树名木主管部门", "利用现代信息技术手段，建立古树名木资源电子数据库，实行网络监测，信息联动，实时了解更新古树名木的有关情况", .require⟩
theorem cases_0f193815e908_18 : Cases norm_0f193815e908_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　古树名木主管部门应当采取措施，支持挖掘古树名木和古树后备资源的历史、文化、生态、科研价值。 -/
def norm_0f193815e908_23 : Norm := ⟨"古树名木主管部门", "采取措施，支持挖掘古树名木和古树后备资源的历史、文化、生态、科研价值", .require⟩
theorem cases_0f193815e908_23 : Cases norm_0f193815e908_23 .aligned .opposed := obligation _ _

/- 《呼和浩特市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f93c5268159e7
-/
/- 原文节选　第六条　市人民政府地名行政主管部门应当根据土地利用总体规划和城乡规划，编制本市地名专项规划，经市人民政府自然资源行政主管部门审核后，报市人民政府批准实施。 -/
def norm_9eac690d36ba_6 : Norm := ⟨"市人民政府地名行政主管部门", "根据土地利用总体规划和城乡规划，编制本市地名专项规划，经市人民政府自然资源行政主管部门审核后，报市人民政府批准实施", .require⟩
theorem cases_9eac690d36ba_6 : Cases norm_9eac690d36ba_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市和旗县区人民政府地名行政主管部门应当加强地名档案管理，业务上接受同级档案管理部门的监督、指导。 -/
def norm_9eac690d36ba_8 : Norm := ⟨"市和旗县区人民政府地名行政主管部门", "加强地名档案管理，业务上接受同级档案管理部门的监督、指导", .require⟩
theorem cases_9eac690d36ba_8 : Cases norm_9eac690d36ba_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　任何单位和个人不得擅自设置、拆除、移动、涂改、遮挡、损毁地名标志。 -/
def norm_9eac690d36ba_25 : Norm := ⟨"任何单位和个人", "擅自设置、拆除、移动、涂改、遮挡、损毁地名标志", .forbid⟩
theorem cases_9eac690d36ba_25 : Cases norm_9eac690d36ba_25 .opposed .aligned := prohibition _ _

/- 原文节选　第二十九条　市和旗县区人民政府地名行政主管部门应当加强历史地名普查和资料收集、记录、统计等工作，建立历史地名档案。 -/
def norm_9eac690d36ba_29 : Norm := ⟨"市和旗县区人民政府地名行政主管部门", "加强历史地名普查和资料收集、记录、统计等工作，建立历史地名档案", .require⟩
theorem cases_9eac690d36ba_29 : Cases norm_9eac690d36ba_29 .aligned .opposed := obligation _ _

/- 《呼和浩特市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f751dd2d103fc
-/
/- 原文节选　第二十一条　城乡规划组织编制机关应当委托具有相应资质等级的单位承担城乡规划的具体编制工作。 -/
def norm_24cb41f81f3e_21 : Norm := ⟨"城乡规划组织编制机关", "委托具有相应资质等级的单位承担城乡规划的具体编制工作", .require⟩
theorem cases_24cb41f81f3e_21 : Cases norm_24cb41f81f3e_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　城乡规划主管部门应当依法实行规划许可制度，将规划许可事项、依据、条件、数量、程序、期限以及需要提供的全部材料的目录和申请书示范文本等在办公场所和城乡规划主管部门网站公示。 -/
def norm_24cb41f81f3e_28 : Norm := ⟨"城乡规划主管部门", "依法实行规划许可制度，将规划许可事项、依据、条件、数量、程序、期限以及需要提供的全部材料的目录和申请书示范文本等在办公场所和城乡规划主管部门网站公示", .require⟩
theorem cases_24cb41f81f3e_28 : Cases norm_24cb41f81f3e_28 .aligned .opposed := obligation _ _

/- 原文节选　第六十一条　本市各级人民政府应当每五年至少一次向同级人民代表大会常务委员会或者乡镇人民代表大会报告城乡规划的实施情况，并接受监督。 -/
def norm_24cb41f81f3e_61 : Norm := ⟨"本市各级人民政府", "每五年至少一次向同级人民代表大会常务委员会或者乡镇人民代表大会报告城乡规划的实施情况，并接受监督", .require⟩
theorem cases_24cb41f81f3e_61 : Cases norm_24cb41f81f3e_61 .aligned .opposed := obligation _ _

/- 原文节选　第六十二条　上级人民政府及其城乡规划主管部门应当对下级人民政府及其城乡规划主管部门城乡规划编制、审批、实施、修改进行监督检查。 -/
def norm_24cb41f81f3e_62 : Norm := ⟨"上级人民政府及其城乡规划主管部门", "对下级人民政府及其城乡规划主管部门城乡规划编制、审批、实施、修改进行监督检查", .require⟩
theorem cases_24cb41f81f3e_62 : Cases norm_24cb41f81f3e_62 .aligned .opposed := obligation _ _

/- 《呼和浩特市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d7268401887
-/
/- 原文节选　第五条　市人民政府应当将发展城市供水用水事业纳入国民经济和社会发展规划，并在财政预算中安排专项资金，保障供水用水事业健康发展。 -/
def norm_b3d531296679_5 : Norm := ⟨"市人民政府", "将发展城市供水用水事业纳入国民经济和社会发展规划，并在财政预算中安排专项资金，保障供水用水事业健康发展", .require⟩
theorem cases_b3d531296679_5 : Cases norm_b3d531296679_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　供水行政主管部门应当组织编制城市供水突发事件应急预案。 -/
def norm_b3d531296679_6 : Norm := ⟨"供水行政主管部门", "组织编制城市供水突发事件应急预案", .require⟩
theorem cases_b3d531296679_6 : Cases norm_b3d531296679_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市人民政府应当建立以城市公共供水为主体，备用水源及其他形式深度净化水为辅助的城市应急备用水源体系。 -/
def norm_b3d531296679_7 : Norm := ⟨"市人民政府", "建立以城市公共供水为主体，备用水源及其他形式深度净化水为辅助的城市应急备用水源体系", .require⟩
theorem cases_b3d531296679_7 : Cases norm_b3d531296679_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市人民政府供水行政主管部门应当会同发展改革、自然资源、水行政、生态环境、卫生健康等部门，编制供水专项规划，报市人民政府批准后实施。 -/
def norm_b3d531296679_8 : Norm := ⟨"市人民政府供水行政主管部门", "会同发展改革、自然资源、水行政、生态环境、卫生健康等部门，编制供水专项规划，报市人民政府批准后实施", .require⟩
theorem cases_b3d531296679_8 : Cases norm_b3d531296679_8 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市人民政府应当推进再生水设施建设，提高再生水利用率。 -/
def norm_b3d531296679_18 : Norm := ⟨"市人民政府", "推进再生水设施建设，提高再生水利用率", .require⟩
theorem cases_b3d531296679_18 : Cases norm_b3d531296679_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市人民政府应当建立城市供水应急备用水源，保障城市生活用水。 -/
def norm_b3d531296679_22 : Norm := ⟨"市人民政府", "建立城市供水应急备用水源，保障城市生活用水", .require⟩
theorem cases_b3d531296679_22 : Cases norm_b3d531296679_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　供水企业应当按照国家规定及相关标准，对供水设施设定安全保护范围，在安全保护范围内设置安全警示标志，并采取保护措施。 -/
def norm_b3d531296679_23 : Norm := ⟨"供水企业", "按照国家规定及相关标准，对供水设施设定安全保护范围，在安全保护范围内设置安全警示标志，并采取保护措施", .require⟩
theorem cases_b3d531296679_23 : Cases norm_b3d531296679_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　供水企业应当建立供水设施检查制度，对供水设施定期检查维护。 -/
def norm_b3d531296679_26 : Norm := ⟨"供水企业", "建立供水设施检查制度，对供水设施定期检查维护", .require⟩
theorem cases_b3d531296679_26 : Cases norm_b3d531296679_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　供水企业应当依法取得企业法人资格、取水许可证、卫生许可证后，方可从事经营活动。 -/
def norm_b3d531296679_30 : Norm := ⟨"供水企业", "依法取得企业法人资格、取水许可证、卫生许可证后，方可从事经营活动", .require⟩
theorem cases_b3d531296679_30 : Cases norm_b3d531296679_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　供水企业应当按照供水行业统计要求，定期向市人民政府供水行政主管部门等相关部门报送相关统计资料。 -/
def norm_b3d531296679_35 : Norm := ⟨"供水企业", "按照供水行业统计要求，定期向市人民政府供水行政主管部门等相关部门报送相关统计资料", .require⟩
theorem cases_b3d531296679_35 : Cases norm_b3d531296679_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　市人民政府应当建立供水企业政策性亏损财政补偿机制，对因政府定价行为和承担法律、法规及政府规定的指令性义务形成的政策性亏损，由财政足额补偿。 -/
def norm_b3d531296679_36 : Norm := ⟨"市人民政府", "建立供水企业政策性亏损财政补偿机制，对因政府定价行为和承担法律、法规及政府规定的指令性义务形成的政策性亏损，由财政足额补偿", .require⟩
theorem cases_b3d531296679_36 : Cases norm_b3d531296679_36 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　供水企业应当按时抄记用水户结算水表读数，依水表读数计收水费。 -/
def norm_b3d531296679_42 : Norm := ⟨"供水企业", "按时抄记用水户结算水表读数，依水表读数计收水费", .require⟩
theorem cases_b3d531296679_42 : Cases norm_b3d531296679_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　市人民政府供水行政主管部门应当加强城市供水用水监督管理，及时查处违法行为。 -/
def norm_b3d531296679_47 : Norm := ⟨"市人民政府供水行政主管部门", "加强城市供水用水监督管理，及时查处违法行为", .require⟩
theorem cases_b3d531296679_47 : Cases norm_b3d531296679_47 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　供水企业应当对二次供水设施设计方案进行技术论证，在保障水质达标和供水管网运行安全的前提下，合理选择二次供水方式及设备。 -/
def norm_b3d531296679_49 : Norm := ⟨"供水企业", "对二次供水设施设计方案进行技术论证，在保障水质达标和供水管网运行安全的前提下，合理选择二次供水方式及设备", .require⟩
theorem cases_b3d531296679_49 : Cases norm_b3d531296679_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　市人民政府供水行政主管部门应当组织供水企业制定老旧居民住宅小区二次供水设施及供水管网改造计划，对不符合技术、卫生和安全防范要求的二次供水设施制定技术方案，经市人民政府批准后分阶段实施。 -/
def norm_b3d531296679_50 : Norm := ⟨"市人民政府供水行政主管部门", "组织供水企业制定老旧居民住宅小区二次供水设施及供水管网改造计划，对不符合技术、卫生和安全防范要求的二次供水设施制定技术方案，经市人民政府批准后分阶段实施", .require⟩
theorem cases_b3d531296679_50 : Cases norm_b3d531296679_50 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　供水企业应当建立健全设施维护、清洗消毒、水质检测、持证上岗、档案管理、应急和治安防范等制度，配备专兼职安全生产、卫生管理、治安保卫人员，强化日常管理，提供优质服务。 -/
def norm_b3d531296679_52 : Norm := ⟨"供水企业", "建立健全设施维护、清洗消毒、水质检测、持证上岗、档案管理、应急和治安防范等制度，配备专兼职安全生产、卫生管理、治安保卫人员，强化日常管理，提供优质服务", .require⟩
theorem cases_b3d531296679_52 : Cases norm_b3d531296679_52 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　供水企业应当每半年组织专业清洗单位对二次供水设施至少清洗、消毒一次，并委托具备法定资质的水质检测机构检测合格，向用水户公布检验结果，同时建档备案。 -/
def norm_b3d531296679_53 : Norm := ⟨"供水企业", "每半年组织专业清洗单位对二次供水设施至少清洗、消毒一次，并委托具备法定资质的水质检测机构检测合格，向用水户公布检验结果，同时建档备案", .require⟩
theorem cases_b3d531296679_53 : Cases norm_b3d531296679_53 .aligned .opposed := obligation _ _

/- 《呼和浩特市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf2e23b12409
-/
/- 原文节选　第二十一条　供热单位应当提前做好供热设备检查维修、燃料储备等准备工作，并于供热开始前一个月将供热准备情况书面报告供热行政主管部门。 -/
def norm_56ef24c27cfe_21 : Norm := ⟨"供热单位", "提前做好供热设备检查维修、燃料储备等准备工作，并于供热开始前一个月将供热准备情况书面报告供热行政主管部门", .require⟩
theorem cases_56ef24c27cfe_21 : Cases norm_56ef24c27cfe_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　供热单位应当按照国家有关规定，每月对不同楼层、朝向的热用户室内温度随机进行检测。 -/
def norm_56ef24c27cfe_26 : Norm := ⟨"供热单位", "按照国家有关规定，每月对不同楼层、朝向的热用户室内温度随机进行检测", .require⟩
theorem cases_56ef24c27cfe_26 : Cases norm_56ef24c27cfe_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　供热单位应当向社会公布承诺的服务质量和标准，设置并公开报修、服务、投诉电话，电话号码为12345，供热期间实行二十四小时服务，及时处理热用户反映的问题，保证热用户报修修理及时率达到规定的标准。 -/
def norm_56ef24c27cfe_28 : Norm := ⟨"供热单位", "向社会公布承诺的服务质量和标准，设置并公开报修、服务、投诉电话，电话号码为12345，供热期间实行二十四小时服务，及时处理热用户反映的问题，保证热用户报修修理及时率达到规定的标准", .require⟩
theorem cases_56ef24c27cfe_28 : Cases norm_56ef24c27cfe_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　供热单位应当按照价格主管部门公布的标准收取热费，并出具税务部门统一监制的票据。 -/
def norm_56ef24c27cfe_35 : Norm := ⟨"供热单位", "按照价格主管部门公布的标准收取热费，并出具税务部门统一监制的票据", .require⟩
theorem cases_56ef24c27cfe_35 : Cases norm_56ef24c27cfe_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　市人民政府应当建立城市供热保障体系，设立城市供热保障金，保证困难群众冬季采暖。 -/
def norm_56ef24c27cfe_36 : Norm := ⟨"市人民政府", "建立城市供热保障体系，设立城市供热保障金，保证困难群众冬季采暖", .require⟩
theorem cases_56ef24c27cfe_36 : Cases norm_56ef24c27cfe_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　市人民政府应当制定供热应急事故抢修与应急处理预案，建立相应的组织指挥系统和资金、物质设备保障体系。 -/
def norm_56ef24c27cfe_37 : Norm := ⟨"市人民政府", "制定供热应急事故抢修与应急处理预案，建立相应的组织指挥系统和资金、物质设备保障体系", .require⟩
theorem cases_56ef24c27cfe_37 : Cases norm_56ef24c27cfe_37 .aligned .opposed := obligation _ _

/- 《呼和浩特市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128917e9a4826
-/
/- 原文节选　第七条　市人民政府应当制定城市公共交通突发事件应急预案，建立相应的组织指挥系统和资金保障体系。 -/
def norm_207b63113ee8_7 : Norm := ⟨"市人民政府", "制定城市公共交通突发事件应急预案，建立相应的组织指挥系统和资金保障体系", .require⟩
theorem cases_207b63113ee8_7 : Cases norm_207b63113ee8_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市交通运输行政主管部门应当根据城市总体规划，会同规划、公安等部门科学编制城市公共汽车客运专项规划，经市人民政府批准后实施。 -/
def norm_207b63113ee8_9 : Norm := ⟨"市交通运输行政主管部门", "根据城市总体规划，会同规划、公安等部门科学编制城市公共汽车客运专项规划，经市人民政府批准后实施", .require⟩
theorem cases_207b63113ee8_9 : Cases norm_207b63113ee8_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市交通运输行政主管部门应当根据城市公共汽车客运专项规划编制城市公共汽车客运年度发展计划，并纳入城市建设年度计划。 -/
def norm_207b63113ee8_10 : Norm := ⟨"市交通运输行政主管部门", "根据城市公共汽车客运专项规划编制城市公共汽车客运年度发展计划，并纳入城市建设年度计划", .require⟩
theorem cases_207b63113ee8_10 : Cases norm_207b63113ee8_10 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市人民政府应当对城市公共汽车客运综合换乘枢纽、场站建设，以及车辆和设施装备的配置、更新给予必要的资金和政策扶持。 -/
def norm_207b63113ee8_13 : Norm := ⟨"市人民政府", "对城市公共汽车客运综合换乘枢纽、场站建设，以及车辆和设施装备的配置、更新给予必要的资金和政策扶持", .require⟩
theorem cases_207b63113ee8_13 : Cases norm_207b63113ee8_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市交通运输行政主管部门应当会同公安、规划等部门，在具备条件的城市道路内设置城市公共汽车专用道、城市公共汽车港湾式站点和优先通行信号系统。 -/
def norm_207b63113ee8_15 : Norm := ⟨"市交通运输行政主管部门", "会同公安、规划等部门，在具备条件的城市道路内设置城市公共汽车专用道、城市公共汽车港湾式站点和优先通行信号系统", .require⟩
theorem cases_207b63113ee8_15 : Cases norm_207b63113ee8_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　市交通运输行政主管部门应当按照方便群众、有利通行的原则合理设置站点。 -/
def norm_207b63113ee8_28 : Norm := ⟨"市交通运输行政主管部门", "按照方便群众、有利通行的原则合理设置站点", .require⟩
theorem cases_207b63113ee8_28 : Cases norm_207b63113ee8_28 .aligned .opposed := obligation _ _

/- 《呼和浩特市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056be4e2f335a
-/
/- 原文节选　第二十七条　房地产经纪机构及其分支机构应当按照备案的业务范围从事经营活动，接受住房城乡建设主管部门的指导、监督和检查。 -/
def norm_fc7e751185bc_27 : Norm := ⟨"房地产经纪机构及其分支机构", "按照备案的业务范围从事经营活动，接受住房城乡建设主管部门的指导、监督和检查", .require⟩
theorem cases_fc7e751185bc_27 : Cases norm_fc7e751185bc_27 .aligned .opposed := obligation _ _

/- 《呼和浩特市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2d72ad910e65
-/
/- 原文节选　第十七条　城市排水主管部门应当保证公共排水设施完好、管道畅通和正常运行，定期进行疏通、养护和维修。 -/
def norm_8b736f9ce5ff_17 : Norm := ⟨"城市排水主管部门", "保证公共排水设施完好、管道畅通和正常运行，定期进行疏通、养护和维修", .require⟩
theorem cases_8b736f9ce5ff_17 : Cases norm_8b736f9ce5ff_17 .aligned .opposed := obligation _ _

/- 《呼和浩特市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f74b350407ec4
-/
/- 原文节选　第十八条　市人民政府绿化行政主管部门应当建立全市绿化管理信息系统，对中心城区城镇开发边界内的绿地每二年进行一次普查，公布绿化规划、建设、保护、管理的信息。 -/
def norm_e4c762e9c138_18 : Norm := ⟨"市人民政府绿化行政主管部门", "建立全市绿化管理信息系统，对中心城区城镇开发边界内的绿地每二年进行一次普查，公布绿化规划、建设、保护、管理的信息", .require⟩
theorem cases_e4c762e9c138_18 : Cases norm_e4c762e9c138_18 .aligned .opposed := obligation _ _

/- 《呼和浩特市城市道路设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128864b913dea
-/
/- 原文节选　第八条　市城乡建设行政主管部门应当根据城市总体规划会同市城市规划行政主管部门，编制城市道路设施专业规划，并据此编制城市道路设施建设规划和年度建设计划。 -/
def norm_096d2dc21377_8 : Norm := ⟨"市城乡建设行政主管部门", "根据城市总体规划会同市城市规划行政主管部门，编制城市道路设施专业规划，并据此编制城市道路设施建设规划和年度建设计划", .require⟩
theorem cases_096d2dc21377_8 : Cases norm_096d2dc21377_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市市政设施管理部门应当建立科学的城市道路设施技术状况和养护运营水平评价体系。 -/
def norm_096d2dc21377_9 : Norm := ⟨"市市政设施管理部门", "建立科学的城市道路设施技术状况和养护运营水平评价体系", .require⟩
theorem cases_096d2dc21377_9 : Cases norm_096d2dc21377_9 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市市政设施管理部门应当加强对城市道路设施的养护、维修和管理，建立巡查制度，及时养护维修，保障城市道路设施的功能完好和正常运行。 -/
def norm_096d2dc21377_15 : Norm := ⟨"市市政设施管理部门", "加强对城市道路设施的养护、维修和管理，建立巡查制度，及时养护维修，保障城市道路设施的功能完好和正常运行", .require⟩
theorem cases_096d2dc21377_15 : Cases norm_096d2dc21377_15 .aligned .opposed := obligation _ _

/- 《呼和浩特市基本菜田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dd8b6712c
-/
/- 原文节选　第四条　市和旗县区人民政府应当把基本菜田的保护工作纳入国民经济和社会发展规划及年度计划。 -/
def norm_e87c20c9ba9e_4 : Norm := ⟨"市和旗县区人民政府", "把基本菜田的保护工作纳入国民经济和社会发展规划及年度计划", .require⟩
theorem cases_e87c20c9ba9e_4 : Cases norm_e87c20c9ba9e_4 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市和旗县区农业行政主管部门和乡镇人民政府应当逐级建立基本菜田管理档案。 -/
def norm_e87c20c9ba9e_12 : Norm := ⟨"市和旗县区农业行政主管部门和乡镇人民政府", "逐级建立基本菜田管理档案", .require⟩
theorem cases_e87c20c9ba9e_12 : Cases norm_e87c20c9ba9e_12 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市人民政府及有关部门应当严格控制征用、占用基本菜田。 -/
def norm_e87c20c9ba9e_15 : Norm := ⟨"市人民政府及有关部门", "严格控制征用、占用基本菜田", .require⟩
theorem cases_e87c20c9ba9e_15 : Cases norm_e87c20c9ba9e_15 .aligned .opposed := obligation _ _

/- 《呼和浩特市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056bd2ae53327
-/
/- 原文节选　第九条　市和旗县区人民政府应当支持企业加快技术改造进度，采用能源利用效率高、污染物排放少的清洁生产工艺和先进设备，淘汰落后的生产工艺和严重污染大气环境的落后设备，加快重点行业超低排放改造，减少大气污染物的产生。 -/
def norm_27e40f54ab2c_9 : Norm := ⟨"市和旗县区人民政府", "支持企业加快技术改造进度，采用能源利用效率高、污染物排放少的清洁生产工艺和先进设备，淘汰落后的生产工艺和严重污染大气环境的落后设备，加快重点行业超低排放改造，减少大气污染物的产生", .require⟩
theorem cases_27e40f54ab2c_9 : Cases norm_27e40f54ab2c_9 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市人民政府生态环境主管部门和其他负有大气污染防治监督管理职责的部门应当加强工业源、移动源和扬尘源等大气污染防治的信息化建设，统一接入大气环境质量和大气污染源监测网，实现信息数据共享。 -/
def norm_27e40f54ab2c_15 : Norm := ⟨"市人民政府生态环境主管部门和其他负有大气污染防治监督管理职责的部门", "加强工业源、移动源和扬尘源等大气污染防治的信息化建设，统一接入大气环境质量和大气污染源监测网，实现信息数据共享", .require⟩
theorem cases_27e40f54ab2c_15 : Cases norm_27e40f54ab2c_15 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市人民政府生态环境主管部门应当加强对燃煤电厂和其他燃煤单位以及钢铁、建材、有色金属、石油、化工等企业氮氧化物减排设施运行和日常管理制度执行情况的定期检查和监督。 -/
def norm_27e40f54ab2c_18 : Norm := ⟨"市人民政府生态环境主管部门", "加强对燃煤电厂和其他燃煤单位以及钢铁、建材、有色金属、石油、化工等企业氮氧化物减排设施运行和日常管理制度执行情况的定期检查和监督", .require⟩
theorem cases_27e40f54ab2c_18 : Cases norm_27e40f54ab2c_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市人民政府应当推动新能源配套基础设施建设，推广应用新能源机动车和非道路移动机械。 -/
def norm_27e40f54ab2c_19 : Norm := ⟨"市人民政府", "推动新能源配套基础设施建设，推广应用新能源机动车和非道路移动机械", .require⟩
theorem cases_27e40f54ab2c_19 : Cases norm_27e40f54ab2c_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市和旗县区人民政府应当加强对房屋建筑、市政基础设施、河道整治、建筑物拆除、园林绿化、物料运输和堆放等建设施工和运输活动的管理，保持道路清洁，控制料堆和渣土堆放，扩大绿地和地面铺装面积，防治扬尘污染。 -/
def norm_27e40f54ab2c_25 : Norm := ⟨"市和旗县区人民政府", "加强对房屋建筑、市政基础设施、河道整治、建筑物拆除、园林绿化、物料运输和堆放等建设施工和运输活动的管理，保持道路清洁，控制料堆和渣土堆放，扩大绿地和地面铺装面积，防治扬尘污染", .require⟩
theorem cases_27e40f54ab2c_25 : Cases norm_27e40f54ab2c_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　市人民政府生态环境主管部门和旗县区人民政府城市管理综合执法部门应当定期检查本辖区内的料堆、煤堆、灰堆等防尘措施。 -/
def norm_27e40f54ab2c_27 : Norm := ⟨"市人民政府生态环境主管部门和旗县区人民政府城市管理综合执法部门", "定期检查本辖区内的料堆、煤堆、灰堆等防尘措施", .require⟩
theorem cases_27e40f54ab2c_27 : Cases norm_27e40f54ab2c_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　旗县区人民政府应当加快退耕还林还草和荒山荒地治理进度，增加植被和森林覆盖面积，加强农田防护林网建设，逐年减少裸露土地面积，预防和治理土地沙化，保护和改善大气环境质量。 -/
def norm_27e40f54ab2c_28 : Norm := ⟨"旗县区人民政府", "加快退耕还林还草和荒山荒地治理进度，增加植被和森林覆盖面积，加强农田防护林网建设，逐年减少裸露土地面积，预防和治理土地沙化，保护和改善大气环境质量", .require⟩
theorem cases_27e40f54ab2c_28 : Cases norm_27e40f54ab2c_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　餐饮业的经营者应当采取有效措施，使污染物达标排放，并防止油烟对附近居民的正常生活环境造成污染。 -/
def norm_27e40f54ab2c_32 : Norm := ⟨"餐饮业的经营者", "采取有效措施，使污染物达标排放，并防止油烟对附近居民的正常生活环境造成污染", .require⟩
theorem cases_27e40f54ab2c_32 : Cases norm_27e40f54ab2c_32 .aligned .opposed := obligation _ _

/- 《呼和浩特市大青山前坡生态保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169d7e42be56e82
-/
/- 原文节选　第十条　市城乡规划主管部门应当会同有关部门编制大青山前坡生态保护专项规划，报市人民政府批准公布实施。 -/
def norm_ccca55c5d98f_10 : Norm := ⟨"市城乡规划主管部门", "会同有关部门编制大青山前坡生态保护专项规划，报市人民政府批准公布实施", .require⟩
theorem cases_ccca55c5d98f_10 : Cases norm_ccca55c5d98f_10 .aligned .opposed := obligation _ _

/- 《呼和浩特市大黑河郊野公园生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056bd8d6d404b
-/
/- 原文节选　第十条　市人民政府自然资源主管部门应当组织住房城乡建设、园林建设等有关主管部门，根据国土空间规划，合理划定生态保护区域，科学编制大黑河郊野公园总体规划，报市人民政府批准实施。 -/
def norm_e2fa5d33bf04_10 : Norm := ⟨"市人民政府自然资源主管部门", "组织住房城乡建设、园林建设等有关主管部门，根据国土空间规划，合理划定生态保护区域，科学编制大黑河郊野公园总体规划，报市人民政府批准实施", .require⟩
theorem cases_e2fa5d33bf04_10 : Cases norm_e2fa5d33bf04_10 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市人民政府住房城乡建设主管部门应当组织土默特左旗、玉泉区、赛罕区人民政府大黑河郊野公园管理部门，根据大黑河郊野公园总体规划和专项规划确定的功能区，划定保护区域并设置保护区域边界标志和保护设施。 -/
def norm_e2fa5d33bf04_15 : Norm := ⟨"市人民政府住房城乡建设主管部门", "组织土默特左旗、玉泉区、赛罕区人民政府大黑河郊野公园管理部门，根据大黑河郊野公园总体规划和专项规划确定的功能区，划定保护区域并设置保护区域边界标志和保护设施", .require⟩
theorem cases_e2fa5d33bf04_15 : Cases norm_e2fa5d33bf04_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市人民政府住房城乡建设主管部门应当组织市人民政府水务、园林建设主管部门和土默特左旗、玉泉区、赛罕区人民政府大黑河郊野公园管理部门，编制大黑河郊野公园管理应急预案，设置安全救援设施。 -/
def norm_e2fa5d33bf04_21 : Norm := ⟨"市人民政府住房城乡建设主管部门", "组织市人民政府水务、园林建设主管部门和土默特左旗、玉泉区、赛罕区人民政府大黑河郊野公园管理部门，编制大黑河郊野公园管理应急预案，设置安全救援设施", .require⟩
theorem cases_e2fa5d33bf04_21 : Cases norm_e2fa5d33bf04_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市人民政府住房城乡建设主管部门应当组织土默特左旗、玉泉区、赛罕区人民政府大黑河郊野公园管理部门，根据大黑河郊野公园总体规划和专项规划确定的环境容量、游客接待容量，科学规划建设观景台、停车场、步道等设施，合理确定道路、游览线路，限定车辆行驶速度、停车数量。 -/
def norm_e2fa5d33bf04_22 : Norm := ⟨"市人民政府住房城乡建设主管部门", "组织土默特左旗、玉泉区、赛罕区人民政府大黑河郊野公园管理部门，根据大黑河郊野公园总体规划和专项规划确定的环境容量、游客接待容量，科学规划建设观景台、停车场、步道等设施，合理确定道路、游览线路，限定车辆行驶速度、停车数量", .require⟩
theorem cases_e2fa5d33bf04_22 : Cases norm_e2fa5d33bf04_22 .aligned .opposed := obligation _ _

/- 《呼和浩特市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48d6e88c0b15
-/
/- 原文节选　第五条　市人民政府应当将出租汽车行业发展纳入城市公共交通发展规划，所需经费列入本级财政预算。 -/
def norm_36f1bc958b6e_5 : Norm := ⟨"市人民政府", "将出租汽车行业发展纳入城市公共交通发展规划，所需经费列入本级财政预算", .require⟩
theorem cases_36f1bc958b6e_5 : Cases norm_36f1bc958b6e_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　交通运输主管部门应当采用先进科技手段，加强信息化建设，建立出租汽车监管系统，提高管理水平。 -/
def norm_36f1bc958b6e_7 : Norm := ⟨"交通运输主管部门", "采用先进科技手段，加强信息化建设，建立出租汽车监管系统，提高管理水平", .require⟩
theorem cases_36f1bc958b6e_7 : Cases norm_36f1bc958b6e_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　出租汽车经营者应当按照本条例规定，在取得经营许可证和运输证后，方可从事出租汽车经营活动。 -/
def norm_36f1bc958b6e_8 : Norm := ⟨"出租汽车经营者", "按照本条例规定，在取得经营许可证和运输证后，方可从事出租汽车经营活动", .require⟩
theorem cases_36f1bc958b6e_8 : Cases norm_36f1bc958b6e_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　交通运输主管部门应当加强对出租汽车的运营管理，实行车辆违章记录制度。 -/
def norm_36f1bc958b6e_28 : Norm := ⟨"交通运输主管部门", "加强对出租汽车的运营管理，实行车辆违章记录制度", .require⟩
theorem cases_36f1bc958b6e_28 : Cases norm_36f1bc958b6e_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　出租汽车公司应当依法成立工会等群团组织，维护出租汽车驾驶员的合法权益。 -/
def norm_36f1bc958b6e_29 : Norm := ⟨"出租汽车公司", "依法成立工会等群团组织，维护出租汽车驾驶员的合法权益", .require⟩
theorem cases_36f1bc958b6e_29 : Cases norm_36f1bc958b6e_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　出租汽车行业协会应当定期组织对出租汽车公司遵守法律、法规、规章的情况和客运服务质量的社会评议，评议结果向社会公布。 -/
def norm_36f1bc958b6e_30 : Norm := ⟨"出租汽车行业协会", "定期组织对出租汽车公司遵守法律、法规、规章的情况和客运服务质量的社会评议，评议结果向社会公布", .require⟩
theorem cases_36f1bc958b6e_30 : Cases norm_36f1bc958b6e_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　交通运输主管部门应当加强日常监督管理，对经营许可证、运输证按照有关规定审验。 -/
def norm_36f1bc958b6e_31 : Norm := ⟨"交通运输主管部门", "加强日常监督管理，对经营许可证、运输证按照有关规定审验", .require⟩
theorem cases_36f1bc958b6e_31 : Cases norm_36f1bc958b6e_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　交通运输主管部门应当对出租汽车公司进行质量信誉考核，按照规范经营、安全运营、服务质量、合同履行、培训教育等情况，实行优胜劣汰的管理机制。 -/
def norm_36f1bc958b6e_32 : Norm := ⟨"交通运输主管部门", "对出租汽车公司进行质量信誉考核，按照规范经营、安全运营、服务质量、合同履行、培训教育等情况，实行优胜劣汰的管理机制", .require⟩
theorem cases_36f1bc958b6e_32 : Cases norm_36f1bc958b6e_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　交通运输主管部门应当严格按照法定权限和程序实施监督检查。 -/
def norm_36f1bc958b6e_33 : Norm := ⟨"交通运输主管部门", "严格按照法定权限和程序实施监督检查", .require⟩
theorem cases_36f1bc958b6e_33 : Cases norm_36f1bc958b6e_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　价格主管部门应当加强出租汽车价格监管，实施出租汽车运价监测，完善出租汽车定价机制，依法查处价格违法行为。 -/
def norm_36f1bc958b6e_35 : Norm := ⟨"价格主管部门", "加强出租汽车价格监管，实施出租汽车运价监测，完善出租汽车定价机制，依法查处价格违法行为", .require⟩
theorem cases_36f1bc958b6e_35 : Cases norm_36f1bc958b6e_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　交通运输主管部门应当建立投诉举报制度，接受社会监督。 -/
def norm_36f1bc958b6e_36 : Norm := ⟨"交通运输主管部门", "建立投诉举报制度，接受社会监督", .require⟩
theorem cases_36f1bc958b6e_36 : Cases norm_36f1bc958b6e_36 .aligned .opposed := obligation _ _

/- 《呼和浩特市废弃食用油脂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca77e88017cbaa9d35121a3
-/
/- 原文节选　第五条　各级人民政府应当对在废弃食用油脂污染防治、回收利用工作中做出显著成绩的单位和个人给予表彰、奖励。 -/
def norm_cea6d59afd3e_5 : Norm := ⟨"各级人民政府", "对在废弃食用油脂污染防治、回收利用工作中做出显著成绩的单位和个人给予表彰、奖励", .require⟩
theorem cases_cea6d59afd3e_5 : Cases norm_cea6d59afd3e_5 .aligned .opposed := obligation _ _

/- 《呼和浩特市建设工程招标投标管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbb0e6284259
-/
/- 原文节选　第八条　任何单位和个人不得违法限制或者排斥本地区、本系统以外的法人或者其他组织参加投标。 -/
def norm_ec59706402f5_8 : Norm := ⟨"任何单位和个人", "违法限制或者排斥本地区、本系统以外的法人或者其他组织参加投标", .forbid⟩
theorem cases_ec59706402f5_8 : Cases norm_ec59706402f5_8 .opposed .aligned := prohibition _ _

/- 《呼和浩特市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e99e77004740
-/
/- 原文节选　第六条　房屋使用安全管理行政主管部门应当加强房屋使用安全知识的宣传、教育，提高社会公众的房屋使用安全意识。 -/
def norm_c6254c05db57_6 : Norm := ⟨"房屋使用安全管理行政主管部门", "加强房屋使用安全知识的宣传、教育，提高社会公众的房屋使用安全意识", .require⟩
theorem cases_c6254c05db57_6 : Cases norm_c6254c05db57_6 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　危险房屋所在地的房屋使用安全管理行政主管部门应当督促和指导房屋使用安全责任人落实危险房屋治理措施。 -/
def norm_c6254c05db57_32 : Norm := ⟨"危险房屋所在地的房屋使用安全管理行政主管部门", "督促和指导房屋使用安全责任人落实危险房屋治理措施", .require⟩
theorem cases_c6254c05db57_32 : Cases norm_c6254c05db57_32 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　旗县区人民政府应当组织本级房屋使用安全管理行政主管部门、乡镇和街道办事处定期开展房屋使用安全隐患排查工作，重点排查重要公共建筑和存在使用安全隐患的房屋。 -/
def norm_c6254c05db57_40 : Norm := ⟨"旗县区人民政府", "组织本级房屋使用安全管理行政主管部门、乡镇和街道办事处定期开展房屋使用安全隐患排查工作，重点排查重要公共建筑和存在使用安全隐患的房屋", .require⟩
theorem cases_c6254c05db57_40 : Cases norm_c6254c05db57_40 .aligned .opposed := obligation _ _

/- 《呼和浩特市旅游管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612883c5843c1b
-/
/- 原文节选　第十一条　旅游经营者应当建立内部管理制度，完整保存业务档案，并按照有关法律法规的规定向旅游行政主管部门和有关部门如实报送财务、统计报表。 -/
def norm_664afed4335e_11 : Norm := ⟨"旅游经营者", "建立内部管理制度，完整保存业务档案，并按照有关法律法规的规定向旅游行政主管部门和有关部门如实报送财务、统计报表", .require⟩
theorem cases_664afed4335e_11 : Cases norm_664afed4335e_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　旅游经营者应当与从业人员签订劳动合同，对从业人员进行职业道德教育，并配合有关部门组织从业人员参加旅游业务技能培训。 -/
def norm_664afed4335e_12 : Norm := ⟨"旅游经营者", "与从业人员签订劳动合同，对从业人员进行职业道德教育，并配合有关部门组织从业人员参加旅游业务技能培训", .require⟩
theorem cases_664afed4335e_12 : Cases norm_664afed4335e_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　导游人员应当取得国家导游资格证书，与旅行社签订合同，并向市人民政府旅游行政主管部门申请取得导游证后，持接待旅游团队计划，佩戴导游证上岗。 -/
def norm_664afed4335e_21 : Norm := ⟨"导游人员", "取得国家导游资格证书，与旅行社签订合同，并向市人民政府旅游行政主管部门申请取得导游证后，持接待旅游团队计划，佩戴导游证上岗", .require⟩
theorem cases_664afed4335e_21 : Cases norm_664afed4335e_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　旅游经营者应当建立安全管理责任制，提高从业人员的安全意识和事故防范技能，配备必要的设备设施，定期检查、维护。 -/
def norm_664afed4335e_25 : Norm := ⟨"旅游经营者", "建立安全管理责任制，提高从业人员的安全意识和事故防范技能，配备必要的设备设施，定期检查、维护", .require⟩
theorem cases_664afed4335e_25 : Cases norm_664afed4335e_25 .aligned .opposed := obligation _ _

/- 《呼和浩特市村庄集镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891e7304888
-/
/- 原文节选　第三十条　乡（镇）人民政府和村民委员会应当加强村容镇貌、环境卫生管理工作，设立必要的卫生设施，制定具体措施，保持村庄、集镇所有道路、公共场所的整洁。 -/
def norm_5da3b8f500b4_30 : Norm := ⟨"乡（镇）人民政府和村民委员会", "加强村容镇貌、环境卫生管理工作，设立必要的卫生设施，制定具体措施，保持村庄、集镇所有道路、公共场所的整洁", .require⟩
theorem cases_5da3b8f500b4_30 : Cases norm_5da3b8f500b4_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　乡（镇）人民政府应当采取措施保护村庄、集镇饮用水水源，有条件的村庄、集镇提倡集中供水，并确保水质逐步达到国家规定的生活饮用水标准。 -/
def norm_5da3b8f500b4_31 : Norm := ⟨"乡（镇）人民政府", "采取措施保护村庄、集镇饮用水水源，有条件的村庄、集镇提倡集中供水，并确保水质逐步达到国家规定的生活饮用水标准", .require⟩
theorem cases_5da3b8f500b4_31 : Cases norm_5da3b8f500b4_31 .aligned .opposed := obligation _ _

/- 《呼和浩特市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bebe70a21ca6
-/
/- 原文节选　第九条　殡葬服务行业组织应当加强行业自律，建立健全行业服务规范，推动行业诚信体系建设，促进行业健康发展。 -/
def norm_8804e5c6d0ff_9 : Norm := ⟨"殡葬服务行业组织", "加强行业自律，建立健全行业服务规范，推动行业诚信体系建设，促进行业健康发展", .require⟩
theorem cases_8804e5c6d0ff_9 : Cases norm_8804e5c6d0ff_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　各级人民政府应当积极推行丧葬习俗改革，反对铺张浪费。 -/
def norm_8804e5c6d0ff_22 : Norm := ⟨"各级人民政府", "积极推行丧葬习俗改革，反对铺张浪费", .require⟩
theorem cases_8804e5c6d0ff_22 : Cases norm_8804e5c6d0ff_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　殡葬服务机构应当在服务场所醒目位置公示法人登记证书、服务项目、收费标准、监督机关和监督电话等内容，自觉接受监督。 -/
def norm_8804e5c6d0ff_24 : Norm := ⟨"殡葬服务机构", "在服务场所醒目位置公示法人登记证书、服务项目、收费标准、监督机关和监督电话等内容，自觉接受监督", .require⟩
theorem cases_8804e5c6d0ff_24 : Cases norm_8804e5c6d0ff_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　民政部门应当会同发展改革、公安、市场监督管理、卫生健康、林业和草原等部门建立联合监管机制，强化工作协同和信息共享，对殡葬服务和殡葬代理服务、殡葬用品销售依法进行监管。 -/
def norm_8804e5c6d0ff_25 : Norm := ⟨"民政部门", "会同发展改革、公安、市场监督管理、卫生健康、林业和草原等部门建立联合监管机制，强化工作协同和信息共享，对殡葬服务和殡葬代理服务、殡葬用品销售依法进行监管", .require⟩
theorem cases_8804e5c6d0ff_25 : Cases norm_8804e5c6d0ff_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　殡葬服务机构应当实行文明服务和规范化服务，按照与丧事承办人约定的时间、地点和服务项目提供服务，为正当的祭奠活动提供便利。 -/
def norm_8804e5c6d0ff_29 : Norm := ⟨"殡葬服务机构", "实行文明服务和规范化服务，按照与丧事承办人约定的时间、地点和服务项目提供服务，为正当的祭奠活动提供便利", .require⟩
theorem cases_8804e5c6d0ff_29 : Cases norm_8804e5c6d0ff_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　市人民政府民政部门应当会同发展改革、自然资源、林业和草原、生态环境等主管部门，根据国土空间规划，结合本行政区域人口和城镇化发展趋势及群众殡葬服务需求，制定殡葬设施专项规划，报市人民政府批准和实施。 -/
def norm_8804e5c6d0ff_32 : Norm := ⟨"市人民政府民政部门", "会同发展改革、自然资源、林业和草原、生态环境等主管部门，根据国土空间规划，结合本行政区域人口和城镇化发展趋势及群众殡葬服务需求，制定殡葬设施专项规划，报市人民政府批准和实施", .require⟩
theorem cases_8804e5c6d0ff_32 : Cases norm_8804e5c6d0ff_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　民政部门应当优先考虑节地生态安葬以及公益性骨灰堂建设，根据就近便利原则，统筹安排公益性公墓建设。 -/
def norm_8804e5c6d0ff_36 : Norm := ⟨"民政部门", "优先考虑节地生态安葬以及公益性骨灰堂建设，根据就近便利原则，统筹安排公益性公墓建设", .require⟩
theorem cases_8804e5c6d0ff_36 : Cases norm_8804e5c6d0ff_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　公墓经营者应当对墓区进行绿化美化。 -/
def norm_8804e5c6d0ff_38 : Norm := ⟨"公墓经营者", "对墓区进行绿化美化", .require⟩
theorem cases_8804e5c6d0ff_38 : Cases norm_8804e5c6d0ff_38 .aligned .opposed := obligation _ _

/- 《呼和浩特市气象条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbb71c9442d0
-/
/- 原文节选　第九条　气象主管机构应当加强人工智能与气象监测预警、预报预测、数值预报等领域深度融合应用，推进人工智能气象数据、算法和算力深度发展。 -/
def norm_0b71e1d3bd4a_9 : Norm := ⟨"气象主管机构", "加强人工智能与气象监测预警、预报预测、数值预报等领域深度融合应用，推进人工智能气象数据、算法和算力深度发展", .require⟩
theorem cases_0b71e1d3bd4a_9 : Cases norm_0b71e1d3bd4a_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　气象主管机构应当会同其他相关部门建立气象灾害信息共享平台，依法、及时、准确提供防御气象灾害及次生、衍生灾害所需的信息。 -/
def norm_0b71e1d3bd4a_20 : Norm := ⟨"气象主管机构", "会同其他相关部门建立气象灾害信息共享平台，依法、及时、准确提供防御气象灾害及次生、衍生灾害所需的信息", .require⟩
theorem cases_0b71e1d3bd4a_20 : Cases norm_0b71e1d3bd4a_20 .aligned .opposed := obligation _ _

/- 《呼和浩特市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f52643f151889
-/
/- 原文节选　第十八条　任何单位和个人不得破坏和擅自占用、填堵、拆除水土保持设施。 -/
def norm_15edd20c3e19_18 : Norm := ⟨"任何单位和个人", "破坏和擅自占用、填堵、拆除水土保持设施", .forbid⟩
theorem cases_15edd20c3e19_18 : Cases norm_15edd20c3e19_18 .opposed .aligned := prohibition _ _

/- 《呼和浩特市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a70d135447dbd
-/
/- 原文节选　第十五条　市人民政府水行政主管部门应当根据上一级水量分配方案，会同有关旗县区人民政府制定跨旗县区河流水量分配方案。 -/
def norm_254c8a2a0995_15 : Norm := ⟨"市人民政府水行政主管部门", "根据上一级水量分配方案，会同有关旗县区人民政府制定跨旗县区河流水量分配方案", .require⟩
theorem cases_254c8a2a0995_15 : Cases norm_254c8a2a0995_15 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市人民政府水行政主管部门应当会同有关部门，编制全市行政区域地下水超采治理方案，由市人民政府通过后组织实施。 -/
def norm_254c8a2a0995_19 : Norm := ⟨"市人民政府水行政主管部门", "会同有关部门，编制全市行政区域地下水超采治理方案，由市人民政府通过后组织实施", .require⟩
theorem cases_254c8a2a0995_19 : Cases norm_254c8a2a0995_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　水资源超载区所在旗县区人民政府应当制定水资源超载治理方案，采取产业结构调整、强化节水等措施，实施综合治理。 -/
def norm_254c8a2a0995_20 : Norm := ⟨"水资源超载区所在旗县区人民政府", "制定水资源超载治理方案，采取产业结构调整、强化节水等措施，实施综合治理", .require⟩
theorem cases_254c8a2a0995_20 : Cases norm_254c8a2a0995_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　工业企业应当采用节水新工艺、新技术和新设备，改进节约用水技术，推行清洁生产，采用循环用水、综合利用及再生水回用等设施，降低用水单耗，提高水的重复利用率。 -/
def norm_254c8a2a0995_28 : Norm := ⟨"工业企业", "采用节水新工艺、新技术和新设备，改进节约用水技术，推行清洁生产，采用循环用水、综合利用及再生水回用等设施，降低用水单耗，提高水的重复利用率", .require⟩
theorem cases_254c8a2a0995_28 : Cases norm_254c8a2a0995_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　市人民政府应当建立用水权初始分配制度，健全市场化用水权配置机制，强化用水权市场化交易。 -/
def norm_254c8a2a0995_39 : Norm := ⟨"市人民政府", "建立用水权初始分配制度，健全市场化用水权配置机制，强化用水权市场化交易", .require⟩
theorem cases_254c8a2a0995_39 : Cases norm_254c8a2a0995_39 .aligned .opposed := obligation _ _

/- 《呼和浩特市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019192be11770f17
-/
/- 原文节选　第十三条　建设单位应当在项目建议书、可行性研究报告和设计招标文件中明确海绵城市建设内容。 -/
def norm_ca3361116b48_13 : Norm := ⟨"建设单位", "在项目建议书、可行性研究报告和设计招标文件中明确海绵城市建设内容", .require⟩
theorem cases_ca3361116b48_13 : Cases norm_ca3361116b48_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市人民政府应当设立海绵城市建设管理专家委员会，对海绵城市建设和管理中的重大事项实施论证，为相关部门决策提供咨询意见。 -/
def norm_ca3361116b48_14 : Norm := ⟨"市人民政府", "设立海绵城市建设管理专家委员会，对海绵城市建设和管理中的重大事项实施论证，为相关部门决策提供咨询意见", .require⟩
theorem cases_ca3361116b48_14 : Cases norm_ca3361116b48_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　建设单位应当按照海绵城市规划和设计要求以及施工技术规范，科学合理统筹建设。 -/
def norm_ca3361116b48_15 : Norm := ⟨"建设单位", "按照海绵城市规划和设计要求以及施工技术规范，科学合理统筹建设", .require⟩
theorem cases_ca3361116b48_15 : Cases norm_ca3361116b48_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　海绵城市设施运营维护单位应当建立海绵城市设施维护管理制度和操作规程，配备专人管理，定期对设施进行监测评估，利用数字化信息技术、监测手段，确保设施正常运行。 -/
def norm_ca3361116b48_21 : Norm := ⟨"海绵城市设施运营维护单位", "建立海绵城市设施维护管理制度和操作规程，配备专人管理，定期对设施进行监测评估，利用数字化信息技术、监测手段，确保设施正常运行", .require⟩
theorem cases_ca3361116b48_21 : Cases norm_ca3361116b48_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　海绵城市设施运营维护单位应当在城市雨水行泄通道、易发生内涝路段、地下通道和湿塘、雨水湿地等区域设置必要的警示标识标牌，制定应急处理措施。 -/
def norm_ca3361116b48_22 : Norm := ⟨"海绵城市设施运营维护单位", "在城市雨水行泄通道、易发生内涝路段、地下通道和湿塘、雨水湿地等区域设置必要的警示标识标牌，制定应急处理措施", .require⟩
theorem cases_ca3361116b48_22 : Cases norm_ca3361116b48_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　任何单位和个人不得擅自挖掘、拆除、改动、占用或者损坏海绵城市设施及其配套监测设施。 -/
def norm_ca3361116b48_23 : Norm := ⟨"任何单位和个人", "擅自挖掘、拆除、改动、占用或者损坏海绵城市设施及其配套监测设施", .forbid⟩
theorem cases_ca3361116b48_23 : Cases norm_ca3361116b48_23 .opposed .aligned := prohibition _ _

/- 原文节选　第二十六条　市人民政府应当建立海绵城市建设信息管理系统和信息管理制度，提升海绵城市建设和管理信息化水平。 -/
def norm_ca3361116b48_26 : Norm := ⟨"市人民政府", "建立海绵城市建设信息管理系统和信息管理制度，提升海绵城市建设和管理信息化水平", .require⟩
theorem cases_ca3361116b48_26 : Cases norm_ca3361116b48_26 .aligned .opposed := obligation _ _

/- 《呼和浩特市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056d364e334a6
-/
/- 原文节选　第六条　各级人民政府及有关部门应当加强烟花爆竹安全管理的宣传教育，提高公民的安全意识和环保意识。 -/
def norm_f589ed6a6f43_6 : Norm := ⟨"各级人民政府及有关部门", "加强烟花爆竹安全管理的宣传教育，提高公民的安全意识和环保意识", .require⟩
theorem cases_f589ed6a6f43_6 : Cases norm_f589ed6a6f43_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　烟花爆竹相关行业协会应当加强行业自律管理，组织制定并公布行业自律管理制度，引导烟花爆竹经营者依法经营，宣传烟花爆竹管理相关规定以及安全燃放知识，开展烟花爆竹安全教育培训。 -/
def norm_f589ed6a6f43_8 : Norm := ⟨"烟花爆竹相关行业协会", "加强行业自律管理，组织制定并公布行业自律管理制度，引导烟花爆竹经营者依法经营，宣传烟花爆竹管理相关规定以及安全燃放知识，开展烟花爆竹安全教育培训", .require⟩
theorem cases_f589ed6a6f43_8 : Cases norm_f589ed6a6f43_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　烟花爆竹批发企业不得在城市建成区内设立烟花爆竹储存仓库。 -/
def norm_f589ed6a6f43_11 : Norm := ⟨"烟花爆竹批发企业", "在城市建成区内设立烟花爆竹储存仓库", .forbid⟩
theorem cases_f589ed6a6f43_11 : Cases norm_f589ed6a6f43_11 .opposed .aligned := prohibition _ _

/- 原文节选　第十四条　烟花爆竹批发企业应当向零售经营者供应符合国家质量标准的烟花爆竹产品。 -/
def norm_f589ed6a6f43_14 : Norm := ⟨"烟花爆竹批发企业", "向零售经营者供应符合国家质量标准的烟花爆竹产品", .require⟩
theorem cases_f589ed6a6f43_14 : Cases norm_f589ed6a6f43_14 .aligned .opposed := obligation _ _

/- 《呼和浩特市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf2c75ad2a35
-/
/- 原文节选　第四条　市人民政府应当加强对全市燃气管理工作的领导，将燃气事业的建设和发展纳入本市国民经济和社会发展规划、国土空间规划，建立燃气管理责任体系和部门监管协调机制、燃气事故防范和安全调度机制、燃气应急保障和应急处置机制，保障全市燃气供应使用安全。 -/
def norm_88d370355f8e_4 : Norm := ⟨"市人民政府", "加强对全市燃气管理工作的领导，将燃气事业的建设和发展纳入本市国民经济和社会发展规划、国土空间规划，建立燃气管理责任体系和部门监管协调机制、燃气事故防范和安全调度机制、燃气应急保障和应急处置机制，保障全市燃气供应使用安全", .require⟩
theorem cases_88d370355f8e_4 : Cases norm_88d370355f8e_4 .aligned .opposed := obligation _ _

/- 原文节选　第八条　燃气经营者应当落实安全生产主体责任，建立健全并严格执行安全管理制度，负责经营区域内的安全稳定供气、燃气设施的安全运行管理，对燃气用户安全用气进行指导。 -/
def norm_88d370355f8e_8 : Norm := ⟨"燃气经营者", "落实安全生产主体责任，建立健全并严格执行安全管理制度，负责经营区域内的安全稳定供气、燃气设施的安全运行管理，对燃气用户安全用气进行指导", .require⟩
theorem cases_88d370355f8e_8 : Cases norm_88d370355f8e_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　燃气经营者应当建立健全燃气用户服务制度，按照国家燃气服务标准向燃气用户提供服务，规范服务行为。 -/
def norm_88d370355f8e_9 : Norm := ⟨"燃气经营者", "建立健全燃气用户服务制度，按照国家燃气服务标准向燃气用户提供服务，规范服务行为", .require⟩
theorem cases_88d370355f8e_9 : Cases norm_88d370355f8e_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　燃气经营者应当投保公众责任险。 -/
def norm_88d370355f8e_20 : Norm := ⟨"燃气经营者", "投保公众责任险", .require⟩
theorem cases_88d370355f8e_20 : Cases norm_88d370355f8e_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　燃气经营者应当建立质量检验制度，保证经营的燃气的热值、组分、嗅味、压力等符合国家规定的标准。 -/
def norm_88d370355f8e_23 : Norm := ⟨"燃气经营者", "建立质量检验制度，保证经营的燃气的热值、组分、嗅味、压力等符合国家规定的标准", .require⟩
theorem cases_88d370355f8e_23 : Cases norm_88d370355f8e_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　燃气经营者应当对燃气管网、重要燃气设施和燃气安全管理重点部位设置安全监控装置，逐步建立燃气设施安全监控数字指挥调度系统。 -/
def norm_88d370355f8e_25 : Norm := ⟨"燃气经营者", "对燃气管网、重要燃气设施和燃气安全管理重点部位设置安全监控装置，逐步建立燃气设施安全监控数字指挥调度系统", .require⟩
theorem cases_88d370355f8e_25 : Cases norm_88d370355f8e_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　燃气经营者应当按照燃气质量、压力和计量的国家标准，向燃气用户不间断供气，另有约定则从其约定。 -/
def norm_88d370355f8e_26 : Norm := ⟨"燃气经营者", "按照燃气质量、压力和计量的国家标准，向燃气用户不间断供气，另有约定则从其约定", .require⟩
theorem cases_88d370355f8e_26 : Cases norm_88d370355f8e_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　燃气经营者不得擅自关闭或者迁移燃气供气站点。 -/
def norm_88d370355f8e_27 : Norm := ⟨"燃气经营者", "擅自关闭或者迁移燃气供气站点", .forbid⟩
theorem cases_88d370355f8e_27 : Cases norm_88d370355f8e_27 .opposed .aligned := prohibition _ _

/- 原文节选　第三十九条　燃气经营者应当对燃气设施定期进行巡查和检测，及时维修保养，并建立巡查、检测和维修保养记录，定期对燃气设施进行安全评价。 -/
def norm_88d370355f8e_39 : Norm := ⟨"燃气经营者", "对燃气设施定期进行巡查和检测，及时维修保养，并建立巡查、检测和维修保养记录，定期对燃气设施进行安全评价", .require⟩
theorem cases_88d370355f8e_39 : Cases norm_88d370355f8e_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　燃气经营者应当按照《城镇燃气标志标准》要求，做好燃气设施标志设置工作。 -/
def norm_88d370355f8e_40 : Norm := ⟨"燃气经营者", "按照《城镇燃气标志标准》要求，做好燃气设施标志设置工作", .require⟩
theorem cases_88d370355f8e_40 : Cases norm_88d370355f8e_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　市人民政府燃气管理部门应当制定本市燃气安全事故应急预案，报市人民政府批准实施。 -/
def norm_88d370355f8e_48 : Norm := ⟨"市人民政府燃气管理部门", "制定本市燃气安全事故应急预案，报市人民政府批准实施", .require⟩
theorem cases_88d370355f8e_48 : Cases norm_88d370355f8e_48 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　燃气经营者应当制定与本地区燃气安全事故应急预案相衔接的燃气安全隐患和事故应急抢修预案，报燃气管理部门、应急管理部门和消防救援机构备案，并按照预案配备通讯器材、抢修设备、防护用品，定期组织开展应急演练，设专岗二十四小时值班。 -/
def norm_88d370355f8e_49 : Norm := ⟨"燃气经营者", "制定与本地区燃气安全事故应急预案相衔接的燃气安全隐患和事故应急抢修预案，报燃气管理部门、应急管理部门和消防救援机构备案，并按照预案配备通讯器材、抢修设备、防护用品，定期组织开展应急演练，设专岗二十四小时值班", .require⟩
theorem cases_88d370355f8e_49 : Cases norm_88d370355f8e_49 .aligned .opposed := obligation _ _

/- 《呼和浩特市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282003126189
-/
/- 原文节选　第四条　市和旗县区人民政府应当将爱国卫生工作纳入国民经济和社会发展规划,将爱国卫生工作经费列入同级财政预算。 -/
def norm_0efe65f382f1_4 : Norm := ⟨"市和旗县区人民政府", "将爱国卫生工作纳入国民经济和社会发展规划,将爱国卫生工作经费列入同级财政预算", .require⟩
theorem cases_0efe65f382f1_4 : Cases norm_0efe65f382f1_4 .aligned .opposed := obligation _ _

/- 原文节选　第八条　爱卫会成员单位应当加强协作，按照各自职责做好爱国卫生工作。 -/
def norm_0efe65f382f1_8 : Norm := ⟨"爱卫会成员单位", "加强协作，按照各自职责做好爱国卫生工作", .require⟩
theorem cases_0efe65f382f1_8 : Cases norm_0efe65f382f1_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市和旗县区人民政府应当建立政府和市场有机结合的机制，通过政府转变职能和购买服务等方式，鼓励社会力量参与环境整治、改水改厕、病媒生物预防控制、健康教育等爱国卫生工作。 -/
def norm_0efe65f382f1_10 : Norm := ⟨"市和旗县区人民政府", "建立政府和市场有机结合的机制，通过政府转变职能和购买服务等方式，鼓励社会力量参与环境整治、改水改厕、病媒生物预防控制、健康教育等爱国卫生工作", .require⟩
theorem cases_0efe65f382f1_10 : Cases norm_0efe65f382f1_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　党政机关和企事业单位应当带头开展义务劳动，每年至少组织两次爱国卫生义务劳动。 -/
def norm_0efe65f382f1_11 : Norm := ⟨"党政机关和企事业单位", "带头开展义务劳动，每年至少组织两次爱国卫生义务劳动", .require⟩
theorem cases_0efe65f382f1_11 : Cases norm_0efe65f382f1_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市和旗县区人民政府应当加强城乡生活垃圾和污水统筹治理，实行统一规划、统一建设、统一管理、统一运行，并逐步推进城镇垃圾和污水处理设施和服务向农村延伸。 -/
def norm_0efe65f382f1_13 : Norm := ⟨"市和旗县区人民政府", "加强城乡生活垃圾和污水统筹治理，实行统一规划、统一建设、统一管理、统一运行，并逐步推进城镇垃圾和污水处理设施和服务向农村延伸", .require⟩
theorem cases_0efe65f382f1_13 : Cases norm_0efe65f382f1_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市和旗县区环境卫生主管部门应当加强城镇边缘区域、小街巷、集贸市场、城中村、无物业住宅小区的垃圾清运，消除管理盲区，实行市容环境卫生标准化管理。 -/
def norm_0efe65f382f1_15 : Norm := ⟨"市和旗县区环境卫生主管部门", "加强城镇边缘区域、小街巷、集贸市场、城中村、无物业住宅小区的垃圾清运，消除管理盲区，实行市容环境卫生标准化管理", .require⟩
theorem cases_0efe65f382f1_15 : Cases norm_0efe65f382f1_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　水行政主管部门应当提高城市污水净化处理能力，加大再生水利用率，城市集中污水排放符合国家标准。 -/
def norm_0efe65f382f1_17 : Norm := ⟨"水行政主管部门", "提高城市污水净化处理能力，加大再生水利用率，城市集中污水排放符合国家标准", .require⟩
theorem cases_0efe65f382f1_17 : Cases norm_0efe65f382f1_17 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　农业行政主管部门应当推进畜禽粪污综合治理利用，逐步扩大农家肥使用比例，减少化肥使用量。 -/
def norm_0efe65f382f1_19 : Norm := ⟨"农业行政主管部门", "推进畜禽粪污综合治理利用，逐步扩大农家肥使用比例，减少化肥使用量", .require⟩
theorem cases_0efe65f382f1_19 : Cases norm_0efe65f382f1_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市和旗县区人民政府应当加强饮用水水源保护和管理，加快供水管网设施改造，建立健全供水设施维护改造的长效机制。 -/
def norm_0efe65f382f1_20 : Norm := ⟨"市和旗县区人民政府", "加强饮用水水源保护和管理，加快供水管网设施改造，建立健全供水设施维护改造的长效机制", .require⟩
theorem cases_0efe65f382f1_20 : Cases norm_0efe65f382f1_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　市和旗县区人民政府应当发挥财政资金的引导作用，有效调动社会力量运用新技术参与农村改厕工作和后续管理服务，重点解决农村中小学、旅游景点和城镇集贸市场无害化卫生公厕建设，建立卫生厕所建、管、用并重的长效机制。 -/
def norm_0efe65f382f1_23 : Norm := ⟨"市和旗县区人民政府", "发挥财政资金的引导作用，有效调动社会力量运用新技术参与农村改厕工作和后续管理服务，重点解决农村中小学、旅游景点和城镇集贸市场无害化卫生公厕建设，建立卫生厕所建、管、用并重的长效机制", .require⟩
theorem cases_0efe65f382f1_23 : Cases norm_0efe65f382f1_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　市和旗县区人民政府应当充分利用互联网、移动客户端等媒体传播健康知识，组织发布科学预防知识，及时监测纠正虚假错误信息。 -/
def norm_0efe65f382f1_29 : Norm := ⟨"市和旗县区人民政府", "充分利用互联网、移动客户端等媒体传播健康知识，组织发布科学预防知识，及时监测纠正虚假错误信息", .require⟩
theorem cases_0efe65f382f1_29 : Cases norm_0efe65f382f1_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　市和旗县区人民政府应当加强健康步道、健康主题公园等支持性环境建设、管理和维护，提高公共体育设施开放率和利用率，组织开展形式多样的社区健身活动，推广和规范传统养生健身活动。 -/
def norm_0efe65f382f1_33 : Norm := ⟨"市和旗县区人民政府", "加强健康步道、健康主题公园等支持性环境建设、管理和维护，提高公共体育设施开放率和利用率，组织开展形式多样的社区健身活动，推广和规范传统养生健身活动", .require⟩
theorem cases_0efe65f382f1_33 : Cases norm_0efe65f382f1_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　市和旗县区爱国卫生工作机构应当对创卫达标单位实行动态管理，完善退出机制，经查实卫生质量下降已不符合卫生单位标准的，由所在地旗县区爱国卫生工作机构提出整改建议，整改后符合标准的保留卫生单位荣誉称号，仍不合格的，取消卫生单位荣誉称号。 -/
def norm_0efe65f382f1_38 : Norm := ⟨"市和旗县区爱国卫生工作机构", "对创卫达标单位实行动态管理，完善退出机制，经查实卫生质量下降已不符合卫生单位标准的，由所在地旗县区爱国卫生工作机构提出整改建议，整改后符合标准的保留卫生单位荣誉称号，仍不合格的，取消卫生单位荣誉称号", .require⟩
theorem cases_0efe65f382f1_38 : Cases norm_0efe65f382f1_38 .aligned .opposed := obligation _ _

/- 《呼和浩特市生物制造产业创新发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a118decf6b7e98
-/
/- 原文节选　第七条　市人民政府应当组织编制生物制造产业创新发展规划，统筹产业布局，明确发展目标、产业方向、生态环境保护、安全生产、保障措施等内容，加强产业创新发展决策咨询，推动有关旗县区（开发区）因地制宜发展生物制造产业，避免无序发展、同质化竞争。 -/
def norm_e636eba15350_7 : Norm := ⟨"市人民政府", "组织编制生物制造产业创新发展规划，统筹产业布局，明确发展目标、产业方向、生态环境保护、安全生产、保障措施等内容，加强产业创新发展决策咨询，推动有关旗县区（开发区）因地制宜发展生物制造产业，避免无序发展、同质化竞争", .require⟩
theorem cases_e636eba15350_7 : Cases norm_e636eba15350_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市人民政府应当组织开展本市生物资源普查、调查，支持建立动物、植物、微生物等生物资源库和生物资源档案，构建种质资源保藏、鉴定评价、基因挖掘与编辑、数字化共享的全链条保护和利用体系，为生物制造产业从源头创新到产业化应用提供战略资源支撑。 -/
def norm_e636eba15350_8 : Norm := ⟨"市人民政府", "组织开展本市生物资源普查、调查，支持建立动物、植物、微生物等生物资源库和生物资源档案，构建种质资源保藏、鉴定评价、基因挖掘与编辑、数字化共享的全链条保护和利用体系，为生物制造产业从源头创新到产业化应用提供战略资源支撑", .require⟩
theorem cases_e636eba15350_8 : Cases norm_e636eba15350_8 .aligned .opposed := obligation _ _

/- 《呼和浩特市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185424ded0a4dd1
-/
/- 原文节选　第八条　市人民政府应当加强呼包鄂乌社会治理区域协作，重点任务联推、体制机制联建，推动建立定期会商机制，对跨市域重大灾害事故和传染病疫情联防联控，促进区域社会治理一体化建设。 -/
def norm_926fa9078f70_8 : Norm := ⟨"市人民政府", "加强呼包鄂乌社会治理区域协作，重点任务联推、体制机制联建，推动建立定期会商机制，对跨市域重大灾害事故和传染病疫情联防联控，促进区域社会治理一体化建设", .require⟩
theorem cases_926fa9078f70_8 : Cases norm_926fa9078f70_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市人民政府应当建立平安指数公开发布制度，对治安风险隐患进行预警提示，引导基层组织和社会公众开展治安防范工作。 -/
def norm_926fa9078f70_20 : Norm := ⟨"市人民政府", "建立平安指数公开发布制度，对治安风险隐患进行预警提示，引导基层组织和社会公众开展治安防范工作", .require⟩
theorem cases_926fa9078f70_20 : Cases norm_926fa9078f70_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　各级人民政府及相关部门应当完善立体化社会治安防控体系。 -/
def norm_926fa9078f70_21 : Norm := ⟨"各级人民政府及相关部门", "完善立体化社会治安防控体系", .require⟩
theorem cases_926fa9078f70_21 : Cases norm_926fa9078f70_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　各级人民政府应当对本行政区域内人员密集场所进行风险评估和等级划分，制定防范标准，统筹部署和规划各种安保维稳力量。 -/
def norm_926fa9078f70_22 : Norm := ⟨"各级人民政府", "对本行政区域内人员密集场所进行风险评估和等级划分，制定防范标准，统筹部署和规划各种安保维稳力量", .require⟩
theorem cases_926fa9078f70_22 : Cases norm_926fa9078f70_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　公安机关应当依法开展大型群众性活动的安全管理，根据安全需要组织警力，维持活动现场和周边的治安、交通秩序，预防和处置突发治安事件，查处违法行为。 -/
def norm_926fa9078f70_23 : Norm := ⟨"公安机关", "依法开展大型群众性活动的安全管理，根据安全需要组织警力，维持活动现场和周边的治安、交通秩序，预防和处置突发治安事件，查处违法行为", .require⟩
theorem cases_926fa9078f70_23 : Cases norm_926fa9078f70_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　公安机关应当会同相关部门加强对以出租房屋管理为重点的流动人口管理工作，对旅馆业、机动车修理业、娱乐服务业、典当行业等重点行业，对易制枪爆、易燃易爆、剧毒等重点物品开展综合治理，对突出问题开展专项治理。 -/
def norm_926fa9078f70_24 : Norm := ⟨"公安机关", "会同相关部门加强对以出租房屋管理为重点的流动人口管理工作，对旅馆业、机动车修理业、娱乐服务业、典当行业等重点行业，对易制枪爆、易燃易爆、剧毒等重点物品开展综合治理，对突出问题开展专项治理", .require⟩
theorem cases_926fa9078f70_24 : Cases norm_926fa9078f70_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　公安机关应当依法惩处电信网络诈骗等违法行为，加强电信网络诈骗预警宣传，推送安全提示信息，有效防范和治理利用电信网络实施的虚假投资理财诈骗、刷单返利诈骗、非法借贷诈骗等违法活动。 -/
def norm_926fa9078f70_25 : Norm := ⟨"公安机关", "依法惩处电信网络诈骗等违法行为，加强电信网络诈骗预警宣传，推送安全提示信息，有效防范和治理利用电信网络实施的虚假投资理财诈骗、刷单返利诈骗、非法借贷诈骗等违法活动", .require⟩
theorem cases_926fa9078f70_25 : Cases norm_926fa9078f70_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　各级人民政府及相关部门应当落实公共安全属地责任、部门责任，构建统一指挥、上下联动的应急管理体制，制定应急处突工作预案，加强处突力量和社会救援力量，定期组织演练，维护社会稳定。 -/
def norm_926fa9078f70_31 : Norm := ⟨"各级人民政府及相关部门", "落实公共安全属地责任、部门责任，构建统一指挥、上下联动的应急管理体制，制定应急处突工作预案，加强处突力量和社会救援力量，定期组织演练，维护社会稳定", .require⟩
theorem cases_926fa9078f70_31 : Cases norm_926fa9078f70_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　各级人民政府应当加强疾病预防控制、医疗救治、科技支撑、物资保障体系建设，建立健全突发公共卫生事件监测预警处置机制，强化风险评估、流行病学调查、检验检测、应急处置等职能，提高应对突发公共卫生事件联防联控能力。 -/
def norm_926fa9078f70_33 : Norm := ⟨"各级人民政府", "加强疾病预防控制、医疗救治、科技支撑、物资保障体系建设，建立健全突发公共卫生事件监测预警处置机制，强化风险评估、流行病学调查、检验检测、应急处置等职能，提高应对突发公共卫生事件联防联控能力", .require⟩
theorem cases_926fa9078f70_33 : Cases norm_926fa9078f70_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　各级人民政府及相关部门应当推进城市市政基础设施普查。 -/
def norm_926fa9078f70_34 : Norm := ⟨"各级人民政府及相关部门", "推进城市市政基础设施普查", .require⟩
theorem cases_926fa9078f70_34 : Cases norm_926fa9078f70_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　各级人民政府及相关部门应当建立风险沟通机制，畅通政府有关部门、专业机构、新闻媒体、公众之间信息传递和交流渠道，全面、准确、及时向社会发布突发事件信息，动员全社会参与突发事件的预防处置工作。 -/
def norm_926fa9078f70_36 : Norm := ⟨"各级人民政府及相关部门", "建立风险沟通机制，畅通政府有关部门、专业机构、新闻媒体、公众之间信息传递和交流渠道，全面、准确、及时向社会发布突发事件信息，动员全社会参与突发事件的预防处置工作", .require⟩
theorem cases_926fa9078f70_36 : Cases norm_926fa9078f70_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　市人民政府应急管理部门应当组织编制救灾、防疫物资储备规划、品种目录和标准，会同相关部门确定年度购置计划，并按照法律、行政法规、国家和自治区有关规定下达动用指令。 -/
def norm_926fa9078f70_37 : Norm := ⟨"市人民政府应急管理部门", "组织编制救灾、防疫物资储备规划、品种目录和标准，会同相关部门确定年度购置计划，并按照法律、行政法规、国家和自治区有关规定下达动用指令", .require⟩
theorem cases_926fa9078f70_37 : Cases norm_926fa9078f70_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　各级人民政府及相关部门应当按照各自职责承担矛盾纠纷化解责任，建立健全重大决策社会稳定风险评估机制、社会矛盾排查预警机制、突发事件应对机制，防范化解社会矛盾风险。 -/
def norm_926fa9078f70_38 : Norm := ⟨"各级人民政府及相关部门", "按照各自职责承担矛盾纠纷化解责任，建立健全重大决策社会稳定风险评估机制、社会矛盾排查预警机制、突发事件应对机制，防范化解社会矛盾风险", .require⟩
theorem cases_926fa9078f70_38 : Cases norm_926fa9078f70_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　村（居）民委员会应当承担调解民间纠纷、协助维护社会治安、反映村（居）民意见建议等社会治理任务，协助乡镇人民政府、街道办事处开展有关社会治理工作。 -/
def norm_926fa9078f70_47 : Norm := ⟨"村（居）民委员会", "承担调解民间纠纷、协助维护社会治安、反映村（居）民意见建议等社会治理任务，协助乡镇人民政府、街道办事处开展有关社会治理工作", .require⟩
theorem cases_926fa9078f70_47 : Cases norm_926fa9078f70_47 .aligned .opposed := obligation _ _

/- 《呼和浩特市网络虚假信息治理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c5b1d433e7
-/
/- 原文节选　第十五条　网信部门应当会同有关主管部门，建立健全信息共享、会商通报、取证调证、线索移送、案件督办、处置处理、监管互认、联合执法、信息公开等跨部门监督管理和执法协作机制，协同开展网络虚假信息治理。 -/
def norm_fd355c1b82ca_15 : Norm := ⟨"网信部门", "会同有关主管部门，建立健全信息共享、会商通报、取证调证、线索移送、案件督办、处置处理、监管互认、联合执法、信息公开等跨部门监督管理和执法协作机制，协同开展网络虚假信息治理", .require⟩
theorem cases_fd355c1b82ca_15 : Cases norm_fd355c1b82ca_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　网络相关行业组织应当加强行业自律，制定网络虚假信息治理行业规范和自律公约，指导会员单位建立健全服务规范、依法提供网络信息内容服务、接受社会监督。 -/
def norm_fd355c1b82ca_20 : Norm := ⟨"网络相关行业组织", "加强行业自律，制定网络虚假信息治理行业规范和自律公约，指导会员单位建立健全服务规范、依法提供网络信息内容服务、接受社会监督", .require⟩
theorem cases_fd355c1b82ca_20 : Cases norm_fd355c1b82ca_20 .aligned .opposed := obligation _ _

/- 《呼和浩特市耕地污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056be00604074
-/
/- 原文节选　第二十一条　旗县区人民政府应当建立农业生产废弃物回收站点，配备处理设施，对农业生产废弃物进行专业的无害化处理，防止二次污染。 -/
def norm_869544b9b7d2_21 : Norm := ⟨"旗县区人民政府", "建立农业生产废弃物回收站点，配备处理设施，对农业生产废弃物进行专业的无害化处理，防止二次污染", .require⟩
theorem cases_869544b9b7d2_21 : Cases norm_869544b9b7d2_21 .aligned .opposed := obligation _ _

/- 《呼和浩特市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d716f8d186f
-/
/- 原文节选　第七条　各级人民政府和各有关部门应当逐步增加节约用水投入，安排专项资金用于节水设施改造和先进技术推广，鼓励节约用水的科学技术研究，提高节约用水科学技术水平。 -/
def norm_f1a076bad943_7 : Norm := ⟨"各级人民政府和各有关部门", "逐步增加节约用水投入，安排专项资金用于节水设施改造和先进技术推广，鼓励节约用水的科学技术研究，提高节约用水科学技术水平", .require⟩
theorem cases_f1a076bad943_7 : Cases norm_f1a076bad943_7 .aligned .opposed := obligation _ _

/- 《呼和浩特市草原丝绸之路公园文化轴带保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929d662a5a518a
-/
/- 原文节选　第十六条　市人民政府文化旅游主管部门应当建立信息共享平台，逐步完善文化轴带内公共文化设施数字建档工作，实现文化资源数字化保护、管理和展陈。 -/
def norm_81a747b44da5_16 : Norm := ⟨"市人民政府文化旅游主管部门", "建立信息共享平台，逐步完善文化轴带内公共文化设施数字建档工作，实现文化资源数字化保护、管理和展陈", .require⟩
theorem cases_81a747b44da5_16 : Cases norm_81a747b44da5_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　公共文化设施管理单位应当按照国家规定的标准，配置和更新必要的服务内容和设备，加强公共文化设施经常性维护管理工作，保障公共文化设施的正常使用和运转。 -/
def norm_81a747b44da5_17 : Norm := ⟨"公共文化设施管理单位", "按照国家规定的标准，配置和更新必要的服务内容和设备，加强公共文化设施经常性维护管理工作，保障公共文化设施的正常使用和运转", .require⟩
theorem cases_81a747b44da5_17 : Cases norm_81a747b44da5_17 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　有关部门应当加强对景观灯光、水景、城市公共设施和雕塑、壁画、绿化造景等艺术作品的日常管理与维护，提升城市空间品质和文化底蕴。 -/
def norm_81a747b44da5_19 : Norm := ⟨"有关部门", "加强对景观灯光、水景、城市公共设施和雕塑、壁画、绿化造景等艺术作品的日常管理与维护，提升城市空间品质和文化底蕴", .require⟩
theorem cases_81a747b44da5_19 : Cases norm_81a747b44da5_19 .aligned .opposed := obligation _ _

/- 《呼和浩特市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018923ab464a274b
-/
/- 原文节选　第五条　区人民政府应当加强对基层治理的组织领导，建立完善议事协调机制，督促区人民政府工作部门及其有关单位依法履职，为街道办事处开展统筹协调、指挥调度工作提供支持，及时帮助基层解决困难和问题。 -/
def norm_f0d140b1bfe4_5 : Norm := ⟨"区人民政府", "加强对基层治理的组织领导，建立完善议事协调机制，督促区人民政府工作部门及其有关单位依法履职，为街道办事处开展统筹协调、指挥调度工作提供支持，及时帮助基层解决困难和问题", .require⟩
theorem cases_f0d140b1bfe4_5 : Cases norm_f0d140b1bfe4_5 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　区人民政府应当制定并向社会公布基本公共服务规划、服务标准和采购目录，为街道办事处开展公共服务提供依据。 -/
def norm_f0d140b1bfe4_14 : Norm := ⟨"区人民政府", "制定并向社会公布基本公共服务规划、服务标准和采购目录，为街道办事处开展公共服务提供依据", .require⟩
theorem cases_f0d140b1bfe4_14 : Cases norm_f0d140b1bfe4_14 .aligned .opposed := obligation _ _

/- 《呼和浩特市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018543d6ec5e4fa6
-/
/- 原文节选　第十条　市人民政府应当依法在长城重要点段保护范围内、长城沿线的村镇、交通路口和其他需要提示公众的地段设立长城保护标志。 -/
def norm_c3a324e72b22_10 : Norm := ⟨"市人民政府", "依法在长城重要点段保护范围内、长城沿线的村镇、交通路口和其他需要提示公众的地段设立长城保护标志", .require⟩
theorem cases_c3a324e72b22_10 : Cases norm_c3a324e72b22_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市人民政府文物主管部门应当加强长城保护的科学技术研究，鼓励和支持研究成果应用，提高长城保护的科学技术水平。 -/
def norm_c3a324e72b22_11 : Norm := ⟨"市人民政府文物主管部门", "加强长城保护的科学技术研究，鼓励和支持研究成果应用，提高长城保护的科学技术水平", .require⟩
theorem cases_c3a324e72b22_11 : Cases norm_c3a324e72b22_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　长城所在地旗县区人民政府文物主管部门应当与保护机构签订保护责任书，明确长城安全、保养维护、监督管理等方面的责任和义务。 -/
def norm_c3a324e72b22_13 : Norm := ⟨"长城所在地旗县区人民政府文物主管部门", "与保护机构签订保护责任书，明确长城安全、保养维护、监督管理等方面的责任和义务", .require⟩
theorem cases_c3a324e72b22_13 : Cases norm_c3a324e72b22_13 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市人民政府及其相关部门应当依据长城保护总体规划和国家有关规定，建设长城国家文化公园、长城文化博物馆，并依法报批，弘扬长城文化内涵，宣传各民族交往交流交融历史，发挥长城爱国主义教育作用，传承中华优秀传统文化。 -/
def norm_c3a324e72b22_19 : Norm := ⟨"市人民政府及其相关部门", "依据长城保护总体规划和国家有关规定，建设长城国家文化公园、长城文化博物馆，并依法报批，弘扬长城文化内涵，宣传各民族交往交流交融历史，发挥长城爱国主义教育作用，传承中华优秀传统文化", .require⟩
theorem cases_c3a324e72b22_19 : Cases norm_c3a324e72b22_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市人民政府文物主管部门应当加强对长城保护利用工作的监督管理和培训。 -/
def norm_c3a324e72b22_26 : Norm := ⟨"市人民政府文物主管部门", "加强对长城保护利用工作的监督管理和培训", .require⟩
theorem cases_c3a324e72b22_26 : Cases norm_c3a324e72b22_26 .aligned .opposed := obligation _ _

/- 《呼和浩特市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b48cfb225681b
-/
/- 原文节选　第五条　市人民政府应当加强对院前医疗急救服务工作的领导，对全市院前医疗急救机构实施统一规划、统一设置、统一管理，建立符合院前医疗急救服务特点的监督管理体系。 -/
def norm_46212efc5109_5 : Norm := ⟨"市人民政府", "加强对院前医疗急救服务工作的领导，对全市院前医疗急救机构实施统一规划、统一设置、统一管理，建立符合院前医疗急救服务特点的监督管理体系", .require⟩
theorem cases_46212efc5109_5 : Cases norm_46212efc5109_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市人民政府卫生健康主管部门应当会同市人民政府自然资源等部门组织编制本市院前医疗急救机构设置布局专项规划，综合考虑城乡布局、区域人口数量、服务半径、交通状况、医疗机构分布、接诊能力等因素，合理确定院前医疗急救机构的数量和布局，纳入医疗机构设置布局专项规划，经市人民政府批准后公布实施。 -/
def norm_46212efc5109_8 : Norm := ⟨"市人民政府卫生健康主管部门", "会同市人民政府自然资源等部门组织编制本市院前医疗急救机构设置布局专项规划，综合考虑城乡布局、区域人口数量、服务半径、交通状况、医疗机构分布、接诊能力等因素，合理确定院前医疗急救机构的数量和布局，纳入医疗机构设置布局专项规划，经市人民政府批准后公布实施", .require⟩
theorem cases_46212efc5109_8 : Cases norm_46212efc5109_8 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　院前医疗急救人员应当按照院前医疗急救服务规范对患者进行救治，患者家属、现场其他人员有义务协助院前医疗急救人员做好相关工作，提供便利。 -/
def norm_46212efc5109_19 : Norm := ⟨"院前医疗急救人员", "按照院前医疗急救服务规范对患者进行救治，患者家属、现场其他人员有义务协助院前医疗急救人员做好相关工作，提供便利", .require⟩
theorem cases_46212efc5109_19 : Cases norm_46212efc5109_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　院前医疗急救机构应当做好急救呼叫受理、现场抢救、转运途中救治、监护等过程的信息记录。 -/
def norm_46212efc5109_22 : Norm := ⟨"院前医疗急救机构", "做好急救呼叫受理、现场抢救、转运途中救治、监护等过程的信息记录", .require⟩
theorem cases_46212efc5109_22 : Cases norm_46212efc5109_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　市人民政府卫生健康主管部门应当建立对院前医疗急救机构的质控考核制度，定期公布考核结果。 -/
def norm_46212efc5109_23 : Norm := ⟨"市人民政府卫生健康主管部门", "建立对院前医疗急救机构的质控考核制度，定期公布考核结果", .require⟩
theorem cases_46212efc5109_23 : Cases norm_46212efc5109_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　基层医疗机构医护人员应当定期接受急救知识和技能培训，对突发疾病的患者实施初级医疗救护。 -/
def norm_46212efc5109_25 : Norm := ⟨"基层医疗机构医护人员", "定期接受急救知识和技能培训，对突发疾病的患者实施初级医疗救护", .require⟩
theorem cases_46212efc5109_25 : Cases norm_46212efc5109_25 .aligned .opposed := obligation _ _

/- 《呼和浩特经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197be4a14796ab1
-/
/- 原文节选　第四条　市人民政府应当加强对开发区建设和发展的组织领导，对开发区重大项目安排、政策先行先试等给予支持，建立决策协调机制，研究解决开发区建设和发展中的重大问题。 -/
def norm_0cf026b22bab_4 : Norm := ⟨"市人民政府", "加强对开发区建设和发展的组织领导，对开发区重大项目安排、政策先行先试等给予支持，建立决策协调机制，研究解决开发区建设和发展中的重大问题", .require⟩
theorem cases_0cf026b22bab_4 : Cases norm_0cf026b22bab_4 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市人民政府应当保障开发区发展实体经济的职能定位，推动开发区社会事务管理职能由所在地人民政府承担，推进开发区聚焦招商引资、培育产业、项目建设、企业服务、优化营商环境等经济发展主责主业。 -/
def norm_0cf026b22bab_8 : Norm := ⟨"市人民政府", "保障开发区发展实体经济的职能定位，推动开发区社会事务管理职能由所在地人民政府承担，推进开发区聚焦招商引资、培育产业、项目建设、企业服务、优化营商环境等经济发展主责主业", .require⟩
theorem cases_0cf026b22bab_8 : Cases norm_0cf026b22bab_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市人民政府应当按照“权责对等、职能匹配、能放皆放”的原则，赋予开发区各类市级经济管理权，除确需由市人民政府统一协调管理的事项外，依法委托管委会在开发区所管辖区域实施。 -/
def norm_0cf026b22bab_9 : Norm := ⟨"市人民政府", "按照“权责对等、职能匹配、能放皆放”的原则，赋予开发区各类市级经济管理权，除确需由市人民政府统一协调管理的事项外，依法委托管委会在开发区所管辖区域实施", .require⟩
theorem cases_0cf026b22bab_9 : Cases norm_0cf026b22bab_9 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市人民政府应当按照国家和自治区有关规定，建立健全开发区考核评价制度，结合开发区功能定位、发展重点、产业特色等，分类设置考核指标，并组织实施。 -/
def norm_0cf026b22bab_14 : Norm := ⟨"市人民政府", "按照国家和自治区有关规定，建立健全开发区考核评价制度，结合开发区功能定位、发展重点、产业特色等，分类设置考核指标，并组织实施", .require⟩
theorem cases_0cf026b22bab_14 : Cases norm_0cf026b22bab_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市人民政府应当保障开发区的建设发展用地，在安排年度新增建设用地指标时优先保障开发区发展用地需求，对开发区主导产业、特色产业、新兴产业、未来产业等合理用地给予倾斜支持，对开发区重点项目建设用地予以充分保障。 -/
def norm_0cf026b22bab_16 : Norm := ⟨"市人民政府", "保障开发区的建设发展用地，在安排年度新增建设用地指标时优先保障开发区发展用地需求，对开发区主导产业、特色产业、新兴产业、未来产业等合理用地给予倾斜支持，对开发区重点项目建设用地予以充分保障", .require⟩
theorem cases_0cf026b22bab_16 : Cases norm_0cf026b22bab_16 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　市人民政府应当将开发区的建设和发展纳入本级国民经济和社会发展规划，制定促进开发区发展的政策措施，落实目标责任制和奖惩制度，推动开发区健康有序发展。 -/
def norm_0cf026b22bab_36 : Norm := ⟨"市人民政府", "将开发区的建设和发展纳入本级国民经济和社会发展规划，制定促进开发区发展的政策措施，落实目标责任制和奖惩制度，推动开发区健康有序发展", .require⟩
theorem cases_0cf026b22bab_36 : Cases norm_0cf026b22bab_36 .aligned .opposed := obligation _ _

end LocalLaw.Duty
