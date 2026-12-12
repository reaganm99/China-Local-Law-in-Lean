import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《甘肃省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f205e06a0e2e
-/
/- 原文节选　第四条　县级以上人民政府应当将发展养老服务事业纳入本地区国民经济和社会发展规划，制定养老服务专项规划，建立健全居家社区机构相协调、医养康养相结合的养老服务体系，保障养老服务事业发展经费，推动养老服务体制改革，激发各类服务主体活力，促进养老服务事业健康发展。 -/
def norm_cc23b9ca1c1b_4 : Norm := ⟨"县级以上人民政府", "将发展养老服务事业纳入本地区国民经济和社会发展规划，制定养老服务专项规划，建立健全居家社区机构相协调、医养康养相结合的养老服务体系，保障养老服务事业发展经费，推动养老服务体制改革，激发各类服务主体活力，促进养老服务事业健康发展", .require⟩
theorem cases_cc23b9ca1c1b_4 : Cases norm_cc23b9ca1c1b_4 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县级以上人民政府应当将农村养老服务设施建设纳入乡村振兴战略规划，以适应农村老年人养老服务的需求。 -/
def norm_cc23b9ca1c1b_11 : Norm := ⟨"县级以上人民政府", "将农村养老服务设施建设纳入乡村振兴战略规划，以适应农村老年人养老服务的需求", .require⟩
theorem cases_cc23b9ca1c1b_11 : Cases norm_cc23b9ca1c1b_11 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级以上人民政府应当建立健全居家养老扶持政策，制定居家养老基本服务清单。 -/
def norm_cc23b9ca1c1b_15 : Norm := ⟨"县级以上人民政府", "建立健全居家养老扶持政策，制定居家养老基本服务清单", .require⟩
theorem cases_cc23b9ca1c1b_15 : Cases norm_cc23b9ca1c1b_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级以上人民政府民政部门应当推动居家养老信息化服务平台建设，整合医疗、餐饮、家政、出行等各类养老服务资源，实现需求和供给的信息对接，为居家老年人提供紧急呼叫、家政预约、费用代缴等服务。 -/
def norm_cc23b9ca1c1b_16 : Norm := ⟨"县级以上人民政府民政部门", "推动居家养老信息化服务平台建设，整合医疗、餐饮、家政、出行等各类养老服务资源，实现需求和供给的信息对接，为居家老年人提供紧急呼叫、家政预约、费用代缴等服务", .require⟩
theorem cases_cc23b9ca1c1b_16 : Cases norm_cc23b9ca1c1b_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　县级人民政府民政部门应当建立定期探访工作机制，支持和引导基层组织、社会组织等对城乡社区和农村的独居、空巢、留守、失能、计划生育特殊家庭的老年人的生活状况进行探访。 -/
def norm_cc23b9ca1c1b_17 : Norm := ⟨"县级人民政府民政部门", "建立定期探访工作机制，支持和引导基层组织、社会组织等对城乡社区和农村的独居、空巢、留守、失能、计划生育特殊家庭的老年人的生活状况进行探访", .require⟩
theorem cases_cc23b9ca1c1b_17 : Cases norm_cc23b9ca1c1b_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级以上人民政府及其民政部门应当推动居家社区机构养老服务融合发展，在社区建立嵌入式养老服务机构或者日间照料中心，为老年人提供生活照料、助餐助行、紧急救援、精神慰藉等服务。 -/
def norm_cc23b9ca1c1b_18 : Norm := ⟨"县级以上人民政府及其民政部门", "推动居家社区机构养老服务融合发展，在社区建立嵌入式养老服务机构或者日间照料中心，为老年人提供生活照料、助餐助行、紧急救援、精神慰藉等服务", .require⟩
theorem cases_cc23b9ca1c1b_18 : Cases norm_cc23b9ca1c1b_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　公办养老机构应当坚持公益属性，在满足特困人员集中供养需求的前提下，重点为经济困难失能老年人、计划生育特殊家庭老年人提供无偿或者低收费托养服务，剩余床位允许向社会开放，收益全部用于兜底保障对象的养老服务。 -/
def norm_cc23b9ca1c1b_25 : Norm := ⟨"公办养老机构", "坚持公益属性，在满足特困人员集中供养需求的前提下，重点为经济困难失能老年人、计划生育特殊家庭老年人提供无偿或者低收费托养服务，剩余床位允许向社会开放，收益全部用于兜底保障对象的养老服务", .require⟩
theorem cases_cc23b9ca1c1b_25 : Cases norm_cc23b9ca1c1b_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　养老机构应当与收住的老年人或者其代理人签订养老服务协议，明确双方的权利和义务。 -/
def norm_cc23b9ca1c1b_28 : Norm := ⟨"养老机构", "与收住的老年人或者其代理人签订养老服务协议，明确双方的权利和义务", .require⟩
theorem cases_cc23b9ca1c1b_28 : Cases norm_cc23b9ca1c1b_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　养老机构应当按照国家有关规定，建立健全消防、安全值守、设施设备、食品药品、卫生消毒、传染病防治等安全管理制度，明确安全责任制，定期开展安全检查，及时消除安全隐患。 -/
def norm_cc23b9ca1c1b_29 : Norm := ⟨"养老机构", "按照国家有关规定，建立健全消防、安全值守、设施设备、食品药品、卫生消毒、传染病防治等安全管理制度，明确安全责任制，定期开展安全检查，及时消除安全隐患", .require⟩
theorem cases_cc23b9ca1c1b_29 : Cases norm_cc23b9ca1c1b_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　养老机构应当配备与服务和运营相适应的工作人员，加强对工作人员的职业道德教育和职业技能培训，定期组织健康检查。 -/
def norm_cc23b9ca1c1b_30 : Norm := ⟨"养老机构", "配备与服务和运营相适应的工作人员，加强对工作人员的职业道德教育和职业技能培训，定期组织健康检查", .require⟩
theorem cases_cc23b9ca1c1b_30 : Cases norm_cc23b9ca1c1b_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　县级以上人民政府应当规范养老机构服务收费项目和标准，政府运营的养老机构按照非营利原则，实行政府定价或者政府指导价,社会运营的养老机构服务收费实行自主定价。 -/
def norm_cc23b9ca1c1b_31 : Norm := ⟨"县级以上人民政府", "规范养老机构服务收费项目和标准，政府运营的养老机构按照非营利原则，实行政府定价或者政府指导价,社会运营的养老机构服务收费实行自主定价", .require⟩
theorem cases_cc23b9ca1c1b_31 : Cases norm_cc23b9ca1c1b_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　养老机构应当提高护理型床位比例，科学配备护理人员。 -/
def norm_cc23b9ca1c1b_32 : Norm := ⟨"养老机构", "提高护理型床位比例，科学配备护理人员", .require⟩
theorem cases_cc23b9ca1c1b_32 : Cases norm_cc23b9ca1c1b_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　县级以上人民政府卫生健康部门应当支持养老机构根据服务需求和自身能力设立医疗机构。 -/
def norm_cc23b9ca1c1b_36 : Norm := ⟨"县级以上人民政府卫生健康部门", "支持养老机构根据服务需求和自身能力设立医疗机构", .require⟩
theorem cases_cc23b9ca1c1b_36 : Cases norm_cc23b9ca1c1b_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　县级以上人民政府民政部门应当支持有条件的医疗机构设立养老机构、建设养老服务设施。 -/
def norm_cc23b9ca1c1b_37 : Norm := ⟨"县级以上人民政府民政部门", "支持有条件的医疗机构设立养老机构、建设养老服务设施", .require⟩
theorem cases_cc23b9ca1c1b_37 : Cases norm_cc23b9ca1c1b_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　县级以上人民政府卫生健康部门应当支持医疗机构开设老年医学科，推动基层医疗机构加强老年人健康管理和常见病预防，提高康复、护理床位占比，倡导医疗机构为老年人开展义诊活动。 -/
def norm_cc23b9ca1c1b_38 : Norm := ⟨"县级以上人民政府卫生健康部门", "支持医疗机构开设老年医学科，推动基层医疗机构加强老年人健康管理和常见病预防，提高康复、护理床位占比，倡导医疗机构为老年人开展义诊活动", .require⟩
theorem cases_cc23b9ca1c1b_38 : Cases norm_cc23b9ca1c1b_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　县级以上人民政府卫生健康部门应当支持安宁疗护病房、安宁疗护中心建设，为老年临终患者提供身体、心理、精神等方面的照护和人文关怀等服务。 -/
def norm_cc23b9ca1c1b_40 : Norm := ⟨"县级以上人民政府卫生健康部门", "支持安宁疗护病房、安宁疗护中心建设，为老年临终患者提供身体、心理、精神等方面的照护和人文关怀等服务", .require⟩
theorem cases_cc23b9ca1c1b_40 : Cases norm_cc23b9ca1c1b_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　县级以上人民政府人社部门应当会同民政、教育部门建立健全养老服务人才培养、使用、评价和激励机制，依法规范养老服务用工。 -/
def norm_cc23b9ca1c1b_41 : Norm := ⟨"县级以上人民政府人社部门", "会同民政、教育部门建立健全养老服务人才培养、使用、评价和激励机制，依法规范养老服务用工", .require⟩
theorem cases_cc23b9ca1c1b_41 : Cases norm_cc23b9ca1c1b_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　县级以上人民政府应当在公益性养老服务机构和社区开发从事养老服务的公益性岗位，吸纳就业困难人员从事养老服务。 -/
def norm_cc23b9ca1c1b_44 : Norm := ⟨"县级以上人民政府", "在公益性养老服务机构和社区开发从事养老服务的公益性岗位，吸纳就业困难人员从事养老服务", .require⟩
theorem cases_cc23b9ca1c1b_44 : Cases norm_cc23b9ca1c1b_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　县级以上人民政府应当支持发展为老年人服务的志愿服务组织，建立志愿服务激励机制。 -/
def norm_cc23b9ca1c1b_45 : Norm := ⟨"县级以上人民政府", "支持发展为老年人服务的志愿服务组织，建立志愿服务激励机制", .require⟩
theorem cases_cc23b9ca1c1b_45 : Cases norm_cc23b9ca1c1b_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　县级以上人民政府应当将养老服务体系建设资金纳入本级财政预算。 -/
def norm_cc23b9ca1c1b_46 : Norm := ⟨"县级以上人民政府", "将养老服务体系建设资金纳入本级财政预算", .require⟩
theorem cases_cc23b9ca1c1b_46 : Cases norm_cc23b9ca1c1b_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　县级以上人民政府应当将养老服务纳入购买服务指导性目录，明确购买主体和承接主体，确定购买服务的种类、性质、内容和标准，建立健全监督管理和绩效评价机制。 -/
def norm_cc23b9ca1c1b_47 : Norm := ⟨"县级以上人民政府", "将养老服务纳入购买服务指导性目录，明确购买主体和承接主体，确定购买服务的种类、性质、内容和标准，建立健全监督管理和绩效评价机制", .require⟩
theorem cases_cc23b9ca1c1b_47 : Cases norm_cc23b9ca1c1b_47 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　县级以上人民政府应当落实经济困难的高龄、失能老年人补贴制度，并加强与残疾人生活和护理补贴政策的衔接。 -/
def norm_cc23b9ca1c1b_50 : Norm := ⟨"县级以上人民政府", "落实经济困难的高龄、失能老年人补贴制度，并加强与残疾人生活和护理补贴政策的衔接", .require⟩
theorem cases_cc23b9ca1c1b_50 : Cases norm_cc23b9ca1c1b_50 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　县级以上人民政府自然资源和民政部门应当落实养老服务事业划拨用地政策。 -/
def norm_cc23b9ca1c1b_51 : Norm := ⟨"县级以上人民政府自然资源和民政部门", "落实养老服务事业划拨用地政策", .require⟩
theorem cases_cc23b9ca1c1b_51 : Cases norm_cc23b9ca1c1b_51 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　县级以上人民政府应当推动金融机构为符合条件的养老服务项目提供金融服务，拓宽养老服务投融资渠道。 -/
def norm_cc23b9ca1c1b_53 : Norm := ⟨"县级以上人民政府", "推动金融机构为符合条件的养老服务项目提供金融服务，拓宽养老服务投融资渠道", .require⟩
theorem cases_cc23b9ca1c1b_53 : Cases norm_cc23b9ca1c1b_53 .aligned .opposed := obligation _ _

/- 原文节选　第五十六条　县级以上人民政府应当完善养老服务综合监管制度，建立各司其职、各尽其责的跨部门协同监管机制，加强事中事后监管。 -/
def norm_cc23b9ca1c1b_56 : Norm := ⟨"县级以上人民政府", "完善养老服务综合监管制度，建立各司其职、各尽其责的跨部门协同监管机制，加强事中事后监管", .require⟩
theorem cases_cc23b9ca1c1b_56 : Cases norm_cc23b9ca1c1b_56 .aligned .opposed := obligation _ _

/- 原文节选　第五十七条　县级以上人民政府民政部门应当建立养老服务评估制度。 -/
def norm_cc23b9ca1c1b_57 : Norm := ⟨"县级以上人民政府民政部门", "建立养老服务评估制度", .require⟩
theorem cases_cc23b9ca1c1b_57 : Cases norm_cc23b9ca1c1b_57 .aligned .opposed := obligation _ _

/- 原文节选　第五十九条　审计部门应当按照国家有关规定，对政府及其相关部门贯彻落实养老服务政策措施情况和养老服务设施建设管理及运营情况，对政府投资设立和接受政府补助、社会捐助的养老机构财务状况以及资金使用情况等进行审计监督，依法向社会公布审计结果。 -/
def norm_cc23b9ca1c1b_59 : Norm := ⟨"审计部门", "按照国家有关规定，对政府及其相关部门贯彻落实养老服务政策措施情况和养老服务设施建设管理及运营情况，对政府投资设立和接受政府补助、社会捐助的养老机构财务状况以及资金使用情况等进行审计监督，依法向社会公布审计结果", .require⟩
theorem cases_cc23b9ca1c1b_59 : Cases norm_cc23b9ca1c1b_59 .aligned .opposed := obligation _ _

/- 原文节选　第六十条　县级以上人民政府应当不断创新养老方式，持续推动智慧健康养老产业发展，拓展科技信息技术在养老领域的应用，制定智慧健康养老产品及服务推广目录，开展智慧健康养老应用试点示范。 -/
def norm_cc23b9ca1c1b_60 : Norm := ⟨"县级以上人民政府", "不断创新养老方式，持续推动智慧健康养老产业发展，拓展科技信息技术在养老领域的应用，制定智慧健康养老产品及服务推广目录，开展智慧健康养老应用试点示范", .require⟩
theorem cases_cc23b9ca1c1b_60 : Cases norm_cc23b9ca1c1b_60 .aligned .opposed := obligation _ _

/- 《甘肃省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184643b963c13dc
-/
/- 原文节选　第四条　县级以上人民政府应当加强对农业机械化工作的领导，将农业机械化工作纳入国民经济和社会发展规划，保障农业机械化资金投入，扶持农业机械科研、生产和推广应用。 -/
def norm_34baffc9cf3a_4 : Norm := ⟨"县级以上人民政府", "加强对农业机械化工作的领导，将农业机械化工作纳入国民经济和社会发展规划，保障农业机械化资金投入，扶持农业机械科研、生产和推广应用", .require⟩
theorem cases_34baffc9cf3a_4 : Cases norm_34baffc9cf3a_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　县级以上人民政府市场监督管理部门应当依法组织对农业机械产品质量的监督检查，加强对农业机械产品市场的监督管理工作。 -/
def norm_34baffc9cf3a_6 : Norm := ⟨"县级以上人民政府市场监督管理部门", "依法组织对农业机械产品质量的监督检查，加强对农业机械产品市场的监督管理工作", .require⟩
theorem cases_34baffc9cf3a_6 : Cases norm_34baffc9cf3a_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　任何单位和个人不得强迫农民和农业生产经营组织购买其指定的农业机械产品。 -/
def norm_34baffc9cf3a_7 : Norm := ⟨"任何单位和个人", "强迫农民和农业生产经营组织购买其指定的农业机械产品", .forbid⟩
theorem cases_34baffc9cf3a_7 : Cases norm_34baffc9cf3a_7 .opposed .aligned := prohibition _ _

/- 原文节选　第八条　县级以上人民政府应当支持科研单位、高等院校等研究、开发、引进先进适用的农业机械、关键零配件和技术。 -/
def norm_34baffc9cf3a_8 : Norm := ⟨"县级以上人民政府", "支持科研单位、高等院校等研究、开发、引进先进适用的农业机械、关键零配件和技术", .require⟩
theorem cases_34baffc9cf3a_8 : Cases norm_34baffc9cf3a_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上人民政府应当加强农业机械化相关学校的教学设施和教师队伍建设，为农业机械化发展培养合格的专业人才。 -/
def norm_34baffc9cf3a_10 : Norm := ⟨"县级以上人民政府", "加强农业机械化相关学校的教学设施和教师队伍建设，为农业机械化发展培养合格的专业人才", .require⟩
theorem cases_34baffc9cf3a_10 : Cases norm_34baffc9cf3a_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县级以上人民政府农业农村主管部门应当根据当地农业生产需求，会同有关部门制定农业机械技术培训计划，采取轮训、短期培训等形式，开展农业机械驾驶、操作、维修和管理人员的培训活动。 -/
def norm_34baffc9cf3a_11 : Norm := ⟨"县级以上人民政府农业农村主管部门", "根据当地农业生产需求，会同有关部门制定农业机械技术培训计划，采取轮训、短期培训等形式，开展农业机械驾驶、操作、维修和管理人员的培训活动", .require⟩
theorem cases_34baffc9cf3a_11 : Cases norm_34baffc9cf3a_11 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　省人民政府农业农村主管部门应当根据农业机械使用者的投诉情况和农业生产的实际需要，组织对在用的特定种类农业机械产品的适用性、安全性、可靠性和售后服务状况进行调查，并公布调查结果。 -/
def norm_34baffc9cf3a_18 : Norm := ⟨"省人民政府农业农村主管部门", "根据农业机械使用者的投诉情况和农业生产的实际需要，组织对在用的特定种类农业机械产品的适用性、安全性、可靠性和售后服务状况进行调查，并公布调查结果", .require⟩
theorem cases_34baffc9cf3a_18 : Cases norm_34baffc9cf3a_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　省人民政府农业农村主管部门应当会同财政、发展改革部门确定、公布省人民政府支持推广的先进适用的农业机械产品目录，并定期调整。 -/
def norm_34baffc9cf3a_21 : Norm := ⟨"省人民政府农业农村主管部门", "会同财政、发展改革部门确定、公布省人民政府支持推广的先进适用的农业机械产品目录，并定期调整", .require⟩
theorem cases_34baffc9cf3a_21 : Cases norm_34baffc9cf3a_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　省人民政府财政部门应当安排专项资金，对农民和农业生产经营组织购买国家支持推广的先进适用的农业机械给予补贴。 -/
def norm_34baffc9cf3a_23 : Norm := ⟨"省人民政府财政部门", "安排专项资金，对农民和农业生产经营组织购买国家支持推广的先进适用的农业机械给予补贴", .require⟩
theorem cases_34baffc9cf3a_23 : Cases norm_34baffc9cf3a_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县级以上人民政府应当根据国家有关规定向直接从事农业机械作业的农民和农业生产经营组织发放燃油补贴。 -/
def norm_34baffc9cf3a_24 : Norm := ⟨"县级以上人民政府", "根据国家有关规定向直接从事农业机械作业的农民和农业生产经营组织发放燃油补贴", .require⟩
theorem cases_34baffc9cf3a_24 : Cases norm_34baffc9cf3a_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级以上人民政府应当采取措施加强农村机耕道路等农业机械化基础设施的建设和维护，为农业机械化创造条件。 -/
def norm_34baffc9cf3a_25 : Norm := ⟨"县级以上人民政府", "采取措施加强农村机耕道路等农业机械化基础设施的建设和维护，为农业机械化创造条件", .require⟩
theorem cases_34baffc9cf3a_25 : Cases norm_34baffc9cf3a_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　各级人民政府应当采取措施，鼓励和扶持发展多种形式的农业机械服务组织，推进农业机械化信息网络建设，完善农业机械化服务体系。 -/
def norm_34baffc9cf3a_26 : Norm := ⟨"各级人民政府", "采取措施，鼓励和扶持发展多种形式的农业机械服务组织，推进农业机械化信息网络建设，完善农业机械化服务体系", .require⟩
theorem cases_34baffc9cf3a_26 : Cases norm_34baffc9cf3a_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　各级人民政府和县级以上人民政府有关部门应当支持农业机械跨行政区域作业。 -/
def norm_34baffc9cf3a_28 : Norm := ⟨"各级人民政府和县级以上人民政府有关部门", "支持农业机械跨行政区域作业", .require⟩
theorem cases_34baffc9cf3a_28 : Cases norm_34baffc9cf3a_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　县级以上人民政府农业农村主管部门应当定期对危及人身财产安全的农业机械进行免费实地安全检验，对操作人员进行安全教育，健全安全监督管理档案，落实安全生产责任。 -/
def norm_34baffc9cf3a_35 : Norm := ⟨"县级以上人民政府农业农村主管部门", "定期对危及人身财产安全的农业机械进行免费实地安全检验，对操作人员进行安全教育，健全安全监督管理档案，落实安全生产责任", .require⟩
theorem cases_34baffc9cf3a_35 : Cases norm_34baffc9cf3a_35 .aligned .opposed := obligation _ _

/- 《甘肃省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a520257d103d7
-/
/- 原文节选　第五条　县级以上人民政府应当将农产品质量安全监督管理工作纳入本行政区域国民经济和社会发展规划，建立健全农产品质量安全监督管理体系和技术保障体系，保障农产品质量安全经费。 -/
def norm_f553e5b81196_5 : Norm := ⟨"县级以上人民政府", "将农产品质量安全监督管理工作纳入本行政区域国民经济和社会发展规划，建立健全农产品质量安全监督管理体系和技术保障体系，保障农产品质量安全经费", .require⟩
theorem cases_f553e5b81196_5 : Cases norm_f553e5b81196_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　各级人民政府应当鼓励和支持农产品质量安全科学技术研究，推广先进安全的生产技术，推行农产品标准化生产，引导农产品生产者、经营者加强质量安全管理。 -/
def norm_f553e5b81196_6 : Norm := ⟨"各级人民政府", "鼓励和支持农产品质量安全科学技术研究，推广先进安全的生产技术，推行农产品标准化生产，引导农产品生产者、经营者加强质量安全管理", .require⟩
theorem cases_f553e5b81196_6 : Cases norm_f553e5b81196_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　各级人民政府及有关部门应当加强农产品质量安全知识宣传，提高公众的质量安全意识，保障农产品消费安全。 -/
def norm_f553e5b81196_7 : Norm := ⟨"各级人民政府及有关部门", "加强农产品质量安全知识宣传，提高公众的质量安全意识，保障农产品消费安全", .require⟩
theorem cases_f553e5b81196_7 : Cases norm_f553e5b81196_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　农产品生产经营者应当依照法律法规的规定和农产品质量安全标准从事生产经营活动，对社会公众负责，保证其生产经营的农产品符合质量安全标准。 -/
def norm_f553e5b81196_8 : Norm := ⟨"农产品生产经营者", "依照法律法规的规定和农产品质量安全标准从事生产经营活动，对社会公众负责，保证其生产经营的农产品符合质量安全标准", .require⟩
theorem cases_f553e5b81196_8 : Cases norm_f553e5b81196_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县级以上人民政府农业农村行政主管部门应当建立农产品质量安全举报制度，公布举报方式，并为举报人保密。 -/
def norm_f553e5b81196_9 : Norm := ⟨"县级以上人民政府农业农村行政主管部门", "建立农产品质量安全举报制度，公布举报方式，并为举报人保密", .require⟩
theorem cases_f553e5b81196_9 : Cases norm_f553e5b81196_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　省人民政府农业农村行政主管部门应当按照保障农产品质量安全的要求，组织实施农产品产地安全标准。 -/
def norm_f553e5b81196_10 : Norm := ⟨"省人民政府农业农村行政主管部门", "按照保障农产品质量安全的要求，组织实施农产品产地安全标准", .require⟩
theorem cases_f553e5b81196_10 : Cases norm_f553e5b81196_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县级以上人民政府应当制定农产品产地规划，采取综合措施，加强标准化农产品生产基地建设。 -/
def norm_f553e5b81196_11 : Norm := ⟨"县级以上人民政府", "制定农产品产地规划，采取综合措施，加强标准化农产品生产基地建设", .require⟩
theorem cases_f553e5b81196_11 : Cases norm_f553e5b81196_11 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级以上人民政府农业农村行政主管部门应当建立健全农产品产地安全监测制度，根据需要在农产品生产区设置监测点，对农产品产地安全状况及发展趋势进行监测和评价。 -/
def norm_f553e5b81196_15 : Norm := ⟨"县级以上人民政府农业农村行政主管部门", "建立健全农产品产地安全监测制度，根据需要在农产品生产区设置监测点，对农产品产地安全状况及发展趋势进行监测和评价", .require⟩
theorem cases_f553e5b81196_15 : Cases norm_f553e5b81196_15 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　省人民政府农业农村行政主管部门应当制定保障农产品质量安全的生产技术要求和操作规程，以保障农产品生产的质量安全。 -/
def norm_f553e5b81196_19 : Norm := ⟨"省人民政府农业农村行政主管部门", "制定保障农产品质量安全的生产技术要求和操作规程，以保障农产品生产的质量安全", .require⟩
theorem cases_f553e5b81196_19 : Cases norm_f553e5b81196_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县级以上人民政府农业农村行政主管部门应当加强对农业投入品使用的监督管理，建立健全农业投入品安全使用制度，督促和指导生产者科学合理使用农业投入品。 -/
def norm_f553e5b81196_20 : Norm := ⟨"县级以上人民政府农业农村行政主管部门", "加强对农业投入品使用的监督管理，建立健全农业投入品安全使用制度，督促和指导生产者科学合理使用农业投入品", .require⟩
theorem cases_f553e5b81196_20 : Cases norm_f553e5b81196_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　县级以上人民政府农业农村行政主管部门应当引导、鼓励、支持农产品生产经营者对其销售的农产品包装或者附加标识销售。 -/
def norm_f553e5b81196_26 : Norm := ⟨"县级以上人民政府农业农村行政主管部门", "引导、鼓励、支持农产品生产经营者对其销售的农产品包装或者附加标识销售", .require⟩
theorem cases_f553e5b81196_26 : Cases norm_f553e5b81196_26 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　县级以上人民政府农业农村行政主管部门应当建立农产品质量安全预警制度和应急机制，对本行政区域内可能影响农产品质量安全的潜在危险进行风险分析、预测、评估，同时采取有效措施，防止农产品质量安全事故的发生。 -/
def norm_f553e5b81196_41 : Norm := ⟨"县级以上人民政府农业农村行政主管部门", "建立农产品质量安全预警制度和应急机制，对本行政区域内可能影响农产品质量安全的潜在危险进行风险分析、预测、评估，同时采取有效措施，防止农产品质量安全事故的发生", .require⟩
theorem cases_f553e5b81196_41 : Cases norm_f553e5b81196_41 .aligned .opposed := obligation _ _

/- 《甘肃省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca0155bf32ed9
-/
/- 原文节选　第三条　省人民政府应当根据科教兴农方针和农业发展的需要制定农作物种业发展规划并组织实施。 -/
def norm_3f8c023d0159_3 : Norm := ⟨"省人民政府", "根据科教兴农方针和农业发展的需要制定农作物种业发展规划并组织实施", .require⟩
theorem cases_3f8c023d0159_3 : Cases norm_3f8c023d0159_3 .aligned .opposed := obligation _ _

/- 原文节选　第四条　省人民政府应当建立农作物种子储备制度，主要用于发生灾害时的生产需要及余缺调剂，保障农业生产安全。 -/
def norm_3f8c023d0159_4 : Norm := ⟨"省人民政府", "建立农作物种子储备制度，主要用于发生灾害时的生产需要及余缺调剂，保障农业生产安全", .require⟩
theorem cases_3f8c023d0159_4 : Cases norm_3f8c023d0159_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　县级以上人民政府应当统筹安排资金，支持种质资源保护利用、育种技术创新、品种测试、鉴定评价、良种繁育推广及种子管理。 -/
def norm_3f8c023d0159_6 : Norm := ⟨"县级以上人民政府", "统筹安排资金，支持种质资源保护利用、育种技术创新、品种测试、鉴定评价、良种繁育推广及种子管理", .require⟩
theorem cases_3f8c023d0159_6 : Cases norm_3f8c023d0159_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级以上人民政府应当采取措施，加强种业科技创新能力建设，建立以市场为导向的种业科技成果转移转化和推广机制，支持开展品种展示、示范、评价和推广，加快良种推广应用。 -/
def norm_3f8c023d0159_7 : Norm := ⟨"县级以上人民政府", "采取措施，加强种业科技创新能力建设，建立以市场为导向的种业科技成果转移转化和推广机制，支持开展品种展示、示范、评价和推广，加快良种推广应用", .require⟩
theorem cases_3f8c023d0159_7 : Cases norm_3f8c023d0159_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　省人民政府农业农村主管部门应当加强种质资源保护利用，有计划地组织普查、收集、整理、鉴定、登记、保存、交流和利用种质资源，重点收集珍稀、濒危、特有资源和特色地方品种，系统开展种质资源鉴定评价，并定期公布本省重点保护和可供利用的农作物种质资源目录。 -/
def norm_3f8c023d0159_10 : Norm := ⟨"省人民政府农业农村主管部门", "加强种质资源保护利用，有计划地组织普查、收集、整理、鉴定、登记、保存、交流和利用种质资源，重点收集珍稀、濒危、特有资源和特色地方品种，系统开展种质资源鉴定评价，并定期公布本省重点保护和可供利用的农作物种质资源目录", .require⟩
theorem cases_3f8c023d0159_10 : Cases norm_3f8c023d0159_10 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级以上人民政府应当立足资源禀赋和区域农业发展需要，建立优势种子、特色种子生产基地，改善基地基础设施，推进基地规模化、标准化、机械化、集约化、信息化建设。 -/
def norm_3f8c023d0159_15 : Norm := ⟨"县级以上人民政府", "立足资源禀赋和区域农业发展需要，建立优势种子、特色种子生产基地，改善基地基础设施，推进基地规模化、标准化、机械化、集约化、信息化建设", .require⟩
theorem cases_3f8c023d0159_15 : Cases norm_3f8c023d0159_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　各级人民政府应当鼓励和支持农作物种子生产经营企业建立稳定的种子生产基地，引导种子生产经营企业与农民合作社、村集体经济组织、家庭农场共建种子基地，推动种子经营企业育繁推一体化发展。 -/
def norm_3f8c023d0159_16 : Norm := ⟨"各级人民政府", "鼓励和支持农作物种子生产经营企业建立稳定的种子生产基地，引导种子生产经营企业与农民合作社、村集体经济组织、家庭农场共建种子基地，推动种子经营企业育繁推一体化发展", .require⟩
theorem cases_3f8c023d0159_16 : Cases norm_3f8c023d0159_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县级以上人民政府农业农村主管部门应当开展农作物新品种试验、示范、推广等工作，引导生产经营和使用优质、高产、抗病的新品种，为种子生产经营者、使用者提供信息、咨询、技术和纠纷调解等服务，加强种子知识的宣传普及工作，健全社会化服务体系。 -/
def norm_3f8c023d0159_24 : Norm := ⟨"县级以上人民政府农业农村主管部门", "开展农作物新品种试验、示范、推广等工作，引导生产经营和使用优质、高产、抗病的新品种，为种子生产经营者、使用者提供信息、咨询、技术和纠纷调解等服务，加强种子知识的宣传普及工作，健全社会化服务体系", .require⟩
theorem cases_3f8c023d0159_24 : Cases norm_3f8c023d0159_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　县级以上人民政府农业农村主管部门应当加强农作物种子质量监督检查。 -/
def norm_3f8c023d0159_28 : Norm := ⟨"县级以上人民政府农业农村主管部门", "加强农作物种子质量监督检查", .require⟩
theorem cases_3f8c023d0159_28 : Cases norm_3f8c023d0159_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县级以上人民政府农业农村主管部门应当建立农作物种子质量监督举报机制，公开投诉举报渠道与方式，接受社会的监督。 -/
def norm_3f8c023d0159_30 : Norm := ⟨"县级以上人民政府农业农村主管部门", "建立农作物种子质量监督举报机制，公开投诉举报渠道与方式，接受社会的监督", .require⟩
theorem cases_3f8c023d0159_30 : Cases norm_3f8c023d0159_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　农业农村主管部门及其工作人员不得参与和从事农作物种子生产经营活动。 -/
def norm_3f8c023d0159_32 : Norm := ⟨"农业农村主管部门及其工作人员", "参与和从事农作物种子生产经营活动", .forbid⟩
theorem cases_3f8c023d0159_32 : Cases norm_3f8c023d0159_32 .opposed .aligned := prohibition _ _

/- 《甘肃省农村生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0650014690ad1
-/
/- 原文节选　第四条　县级以上人民政府应当加强对农村生活垃圾管理工作的组织领导，确定农村生活垃圾管理目标，统筹设施规划布局，制定促进农村生活垃圾减量化、资源化、无害化的政策措施，加大农村生活垃圾管理所需资金投入。 -/
def norm_fb350007d8fa_4 : Norm := ⟨"县级以上人民政府", "加强对农村生活垃圾管理工作的组织领导，确定农村生活垃圾管理目标，统筹设施规划布局，制定促进农村生活垃圾减量化、资源化、无害化的政策措施，加大农村生活垃圾管理所需资金投入", .require⟩
theorem cases_fb350007d8fa_4 : Cases norm_fb350007d8fa_4 .aligned .opposed := obligation _ _

/- 原文节选　第八条　各级人民政府应当加强农村生活垃圾管理的宣传教育，倡导绿色低碳、文明健康生活方式，培育文明农户、美丽庭院和美丽乡村示范村等示范典型。 -/
def norm_fb350007d8fa_8 : Norm := ⟨"各级人民政府", "加强农村生活垃圾管理的宣传教育，倡导绿色低碳、文明健康生活方式，培育文明农户、美丽庭院和美丽乡村示范村等示范典型", .require⟩
theorem cases_fb350007d8fa_8 : Cases norm_fb350007d8fa_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上人民政府应当编制本行政区域内农村生活垃圾治理专项规划或者实施方案，并与乡村建设规划和村庄规划相衔接。 -/
def norm_fb350007d8fa_10 : Norm := ⟨"县级以上人民政府", "编制本行政区域内农村生活垃圾治理专项规划或者实施方案，并与乡村建设规划和村庄规划相衔接", .require⟩
theorem cases_fb350007d8fa_10 : Cases norm_fb350007d8fa_10 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　乡镇人民政府应当指导村民委员会建立村庄保洁制度。 -/
def norm_fb350007d8fa_17 : Norm := ⟨"乡镇人民政府", "指导村民委员会建立村庄保洁制度", .require⟩
theorem cases_fb350007d8fa_17 : Cases norm_fb350007d8fa_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级人民政府应当根据经济条件、地理位置和生活垃圾产生量，确定农村生活垃圾收集、转运、处理模式，鼓励采用新技术、新工艺、新设备，提高生活垃圾收集利用水平。 -/
def norm_fb350007d8fa_21 : Norm := ⟨"县级人民政府", "根据经济条件、地理位置和生活垃圾产生量，确定农村生活垃圾收集、转运、处理模式，鼓励采用新技术、新工艺、新设备，提高生活垃圾收集利用水平", .require⟩
theorem cases_fb350007d8fa_21 : Cases norm_fb350007d8fa_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县级以上人民政府商务等主管部门应当合理布局再生资源回收网点，加强再生资源回收服务与管理。 -/
def norm_fb350007d8fa_22 : Norm := ⟨"县级以上人民政府商务等主管部门", "合理布局再生资源回收网点，加强再生资源回收服务与管理", .require⟩
theorem cases_fb350007d8fa_22 : Cases norm_fb350007d8fa_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　农村生活垃圾处理单位应当执行垃圾处理的技术规范、操作规程和污染控制标准，建立污染物排放监测制度。 -/
def norm_fb350007d8fa_23 : Norm := ⟨"农村生活垃圾处理单位", "执行垃圾处理的技术规范、操作规程和污染控制标准，建立污染物排放监测制度", .require⟩
theorem cases_fb350007d8fa_23 : Cases norm_fb350007d8fa_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县级以上人民政府应当按照产生者付费原则，建立农村生活垃圾处理收费制度。 -/
def norm_fb350007d8fa_24 : Norm := ⟨"县级以上人民政府", "按照产生者付费原则，建立农村生活垃圾处理收费制度", .require⟩
theorem cases_fb350007d8fa_24 : Cases norm_fb350007d8fa_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　县级人民政府应当将农村生活垃圾管理设施的建设用地纳入国土空间规划和年度实施计划。 -/
def norm_fb350007d8fa_26 : Norm := ⟨"县级人民政府", "将农村生活垃圾管理设施的建设用地纳入国土空间规划和年度实施计划", .require⟩
theorem cases_fb350007d8fa_26 : Cases norm_fb350007d8fa_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　县级以上人民政府应当支持农村生活垃圾管理的科学技术研究，建立相应的科技推广服务体系，推广先进适用的垃圾综合利用和集中处理技术。 -/
def norm_fb350007d8fa_28 : Norm := ⟨"县级以上人民政府", "支持农村生活垃圾管理的科学技术研究，建立相应的科技推广服务体系，推广先进适用的垃圾综合利用和集中处理技术", .require⟩
theorem cases_fb350007d8fa_28 : Cases norm_fb350007d8fa_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　县级以上人民政府有关部门应当组织开展农村生活垃圾管理的岗位技能培训。 -/
def norm_fb350007d8fa_29 : Norm := ⟨"县级以上人民政府有关部门", "组织开展农村生活垃圾管理的岗位技能培训", .require⟩
theorem cases_fb350007d8fa_29 : Cases norm_fb350007d8fa_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　各级人民政府应当建立健全考核督查机制，将农村生活垃圾管理工作纳入政府及其相关部门年度目标责任进行考核。 -/
def norm_fb350007d8fa_30 : Norm := ⟨"各级人民政府", "建立健全考核督查机制，将农村生活垃圾管理工作纳入政府及其相关部门年度目标责任进行考核", .require⟩
theorem cases_fb350007d8fa_30 : Cases norm_fb350007d8fa_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　县级人民政府及其相关部门和乡镇人民政府应当建立农村生活垃圾管理社会监督机制，公开监督举报电话、网站等。 -/
def norm_fb350007d8fa_31 : Norm := ⟨"县级人民政府及其相关部门和乡镇人民政府", "建立农村生活垃圾管理社会监督机制，公开监督举报电话、网站等", .require⟩
theorem cases_fb350007d8fa_31 : Cases norm_fb350007d8fa_31 .aligned .opposed := obligation _ _

/- 《甘肃省农村能源条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b23d69742b9f
-/
/- 原文节选　第五条　县级以上人民政府应当将农村能源产业发展纳入国民经济和社会发展规划，在政策制定、资金扶持、项目安排、创新奖励等方面支持农村能源的开发、利用、节约和服务体系建设，促进农村能源事业可持续发展。 -/
def norm_81a17cc5c82d_5 : Norm := ⟨"县级以上人民政府", "将农村能源产业发展纳入国民经济和社会发展规划，在政策制定、资金扶持、项目安排、创新奖励等方面支持农村能源的开发、利用、节约和服务体系建设，促进农村能源事业可持续发展", .require⟩
theorem cases_81a17cc5c82d_5 : Cases norm_81a17cc5c82d_5 .aligned .opposed := obligation _ _

/- 原文节选　第九条　各级人民政府应当鼓励引进社会资金开发利用农村能源，创新节能技术，研发节能产品，提供技术服务。 -/
def norm_81a17cc5c82d_9 : Norm := ⟨"各级人民政府", "鼓励引进社会资金开发利用农村能源，创新节能技术，研发节能产品，提供技术服务", .require⟩
theorem cases_81a17cc5c82d_9 : Cases norm_81a17cc5c82d_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　各级人民政府应当引导和支持乡村兴建沼气集中供气工程、生产生活污水沼气净化工程，因地制宜开展户用沼气建设。 -/
def norm_81a17cc5c82d_12 : Norm := ⟨"各级人民政府", "引导和支持乡村兴建沼气集中供气工程、生产生活污水沼气净化工程，因地制宜开展户用沼气建设", .require⟩
theorem cases_81a17cc5c82d_12 : Cases norm_81a17cc5c82d_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　各级人民政府应当制定扶持政策，支持秸秆能源化利用，推广秸秆气化、固化、炭化等技术，建立健全秸秆收储运体系。 -/
def norm_81a17cc5c82d_13 : Norm := ⟨"各级人民政府", "制定扶持政策，支持秸秆能源化利用，推广秸秆气化、固化、炭化等技术，建立健全秸秆收储运体系", .require⟩
theorem cases_81a17cc5c82d_13 : Cases norm_81a17cc5c82d_13 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级以上人民政府应当在年度财政预算中安排资金支持农村能源建设发展，并逐年增加。 -/
def norm_81a17cc5c82d_16 : Norm := ⟨"县级以上人民政府", "在年度财政预算中安排资金支持农村能源建设发展，并逐年增加", .require⟩
theorem cases_81a17cc5c82d_16 : Cases norm_81a17cc5c82d_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县级以上人民政府农村能源管理机构应当为农村能源生产者、经营者和使用者提供市场供求、新产品及新技术推广、科研成果和农村能源管理等信息咨询服务。 -/
def norm_81a17cc5c82d_20 : Norm := ⟨"县级以上人民政府农村能源管理机构", "为农村能源生产者、经营者和使用者提供市场供求、新产品及新技术推广、科研成果和农村能源管理等信息咨询服务", .require⟩
theorem cases_81a17cc5c82d_20 : Cases norm_81a17cc5c82d_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级以上人民政府应当鼓励社会力量组建农村能源利用服务平台，向农村能源用户提供物资、技术及劳务等服务。 -/
def norm_81a17cc5c82d_21 : Norm := ⟨"县级以上人民政府", "鼓励社会力量组建农村能源利用服务平台，向农村能源用户提供物资、技术及劳务等服务", .require⟩
theorem cases_81a17cc5c82d_21 : Cases norm_81a17cc5c82d_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　各级人民政府应当积极引导全社会广泛参与农业农村节能减排和绿色低碳发展，开展绿色低碳村镇建设。 -/
def norm_81a17cc5c82d_22 : Norm := ⟨"各级人民政府", "积极引导全社会广泛参与农业农村节能减排和绿色低碳发展，开展绿色低碳村镇建设", .require⟩
theorem cases_81a17cc5c82d_22 : Cases norm_81a17cc5c82d_22 .aligned .opposed := obligation _ _

/- 《甘肃省农村集体财产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b50309fbf550b
-/
/- 原文节选　第六条　农村集体经济组织应当加强集体财产管理，建立健全集体财产清查、保管、使用、处置、公开等制度，促进集体财产保值增值。 -/
def norm_2af2d57af4c8_6 : Norm := ⟨"农村集体经济组织", "加强集体财产管理，建立健全集体财产清查、保管、使用、处置、公开等制度，促进集体财产保值增值", .require⟩
theorem cases_2af2d57af4c8_6 : Cases norm_2af2d57af4c8_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　农村集体经济组织应当严格执行有关财务会计制度。 -/
def norm_2af2d57af4c8_9 : Norm := ⟨"农村集体经济组织", "严格执行有关财务会计制度", .require⟩
theorem cases_2af2d57af4c8_9 : Cases norm_2af2d57af4c8_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　农村集体经济组织应当定期与开户银行核对账目，定期盘点库存现金，做到日清月结，账款相符。 -/
def norm_2af2d57af4c8_10 : Norm := ⟨"农村集体经济组织", "定期与开户银行核对账目，定期盘点库存现金，做到日清月结，账款相符", .require⟩
theorem cases_2af2d57af4c8_10 : Cases norm_2af2d57af4c8_10 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　农村集体经济组织应当加强债权债务管理，建立专项台账对债权债务逐笔登记、及时核算，依法及时清收债权、清偿债务。 -/
def norm_2af2d57af4c8_13 : Norm := ⟨"农村集体经济组织", "加强债权债务管理，建立专项台账对债权债务逐笔登记、及时核算，依法及时清收债权、清偿债务", .require⟩
theorem cases_2af2d57af4c8_13 : Cases norm_2af2d57af4c8_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　农村集体经济组织应当按照资产资源类别建立台账，如实记录资产资源存量及增减变动情况，并纳入全省农村集体财产监督管理信息化平台，实行动态管理。 -/
def norm_2af2d57af4c8_14 : Norm := ⟨"农村集体经济组织", "按照资产资源类别建立台账，如实记录资产资源存量及增减变动情况，并纳入全省农村集体财产监督管理信息化平台，实行动态管理", .require⟩
theorem cases_2af2d57af4c8_14 : Cases norm_2af2d57af4c8_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　农村集体经济组织应当每年至少开展一次资产资源全面清查，清查核实农村集体经济组织所有的资产资源现状、价值及利用情况等，核实各类资产资源与账面登记是否相符，做到账证、账账、账表、账实相符。 -/
def norm_2af2d57af4c8_15 : Norm := ⟨"农村集体经济组织", "每年至少开展一次资产资源全面清查，清查核实农村集体经济组织所有的资产资源现状、价值及利用情况等，核实各类资产资源与账面登记是否相符，做到账证、账账、账表、账实相符", .require⟩
theorem cases_2af2d57af4c8_15 : Cases norm_2af2d57af4c8_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　农村集体经济组织应当建立健全集体财产经营风险防控机制，定期开展风险评估与风险识别，明确应对策略，确保集体财产安全。 -/
def norm_2af2d57af4c8_23 : Norm := ⟨"农村集体经济组织", "建立健全集体财产经营风险防控机制，定期开展风险评估与风险识别，明确应对策略，确保集体财产安全", .require⟩
theorem cases_2af2d57af4c8_23 : Cases norm_2af2d57af4c8_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　农村集体经济组织应当建立健全收益分配制度，按照有关法律、法规、政策规定及农村集体经济组织章程约定的分配原则、程序确定年度收益分配方案，明确分配范围、分配比例等重点事项，向全体成员公示。 -/
def norm_2af2d57af4c8_26 : Norm := ⟨"农村集体经济组织", "建立健全收益分配制度，按照有关法律、法规、政策规定及农村集体经济组织章程约定的分配原则、程序确定年度收益分配方案，明确分配范围、分配比例等重点事项，向全体成员公示", .require⟩
theorem cases_2af2d57af4c8_26 : Cases norm_2af2d57af4c8_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　省人民政府农业农村主管部门应当加强农村集体财产监督管理信息化平台建设，做好平台的运行维护和日常管理，按照农村集体财产管理需求，完善会计核算、财务公开、财产清查、财产登记、产权管理、合同管理等功能，提升农村集体财产信息化监督管理水平。 -/
def norm_2af2d57af4c8_28 : Norm := ⟨"省人民政府农业农村主管部门", "加强农村集体财产监督管理信息化平台建设，做好平台的运行维护和日常管理，按照农村集体财产管理需求，完善会计核算、财务公开、财产清查、财产登记、产权管理、合同管理等功能，提升农村集体财产信息化监督管理水平", .require⟩
theorem cases_2af2d57af4c8_28 : Cases norm_2af2d57af4c8_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　农村集体经济组织财务人员应当及时收集、整理、向平台上传各项经济业务的财务票据、合同文本、会议记录、收益分配方案等原始凭证，填制记账凭证、资产资源卡片等电子会计凭证，生成会计报表，完成会计核算。 -/
def norm_2af2d57af4c8_29 : Norm := ⟨"农村集体经济组织财务人员", "及时收集、整理、向平台上传各项经济业务的财务票据、合同文本、会议记录、收益分配方案等原始凭证，填制记账凭证、资产资源卡片等电子会计凭证，生成会计报表，完成会计核算", .require⟩
theorem cases_2af2d57af4c8_29 : Cases norm_2af2d57af4c8_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县级以上人民政府应当因地制宜推进农村产权流转交易市场建设，健全市场交易规则。 -/
def norm_2af2d57af4c8_30 : Norm := ⟨"县级以上人民政府", "因地制宜推进农村产权流转交易市场建设，健全市场交易规则", .require⟩
theorem cases_2af2d57af4c8_30 : Cases norm_2af2d57af4c8_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　农村集体经济组织应当依法接受审计监督，自觉接受有关机关和组织对集体财产使用管理情况的监督。 -/
def norm_2af2d57af4c8_32 : Norm := ⟨"农村集体经济组织", "依法接受审计监督，自觉接受有关机关和组织对集体财产使用管理情况的监督", .require⟩
theorem cases_2af2d57af4c8_32 : Cases norm_2af2d57af4c8_32 .aligned .opposed := obligation _ _

/- 《甘肃省农村饮用水供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0420775d909d8
-/
/- 原文节选　第四条　县级以上人民政府应当将农村饮用水供水事业纳入本行政区域国民经济和社会发展规划，建立农村饮用水供水工程建设管理、维修养护长效机制，加大对农村饮用水供水投入，保障农村饮用水供水安全。 -/
def norm_8a8a1fd97796_4 : Norm := ⟨"县级以上人民政府", "将农村饮用水供水事业纳入本行政区域国民经济和社会发展规划，建立农村饮用水供水工程建设管理、维修养护长效机制，加大对农村饮用水供水投入，保障农村饮用水供水安全", .require⟩
theorem cases_8a8a1fd97796_4 : Cases norm_8a8a1fd97796_4 .aligned .opposed := obligation _ _

/- 原文节选　第九条　各级人民政府应当加强农村饮用水供水设施建设、管理、运营、管护工作和节约用水的宣传与教育，提高农村居民安全用水、节约用水、有偿用水意识。 -/
def norm_8a8a1fd97796_9 : Norm := ⟨"各级人民政府", "加强农村饮用水供水设施建设、管理、运营、管护工作和节约用水的宣传与教育，提高农村居民安全用水、节约用水、有偿用水意识", .require⟩
theorem cases_8a8a1fd97796_9 : Cases norm_8a8a1fd97796_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级以上人民政府卫生健康主管部门应当对本行政区域农村饮用水供水卫生情况定期进行监督检测。 -/
def norm_8a8a1fd97796_21 : Norm := ⟨"县级以上人民政府卫生健康主管部门", "对本行政区域农村饮用水供水卫生情况定期进行监督检测", .require⟩
theorem cases_8a8a1fd97796_21 : Cases norm_8a8a1fd97796_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　供水单位应当与受益村、用水户签订供水设施管理协议，明确管理范围及责任。 -/
def norm_8a8a1fd97796_24 : Norm := ⟨"供水单位", "与受益村、用水户签订供水设施管理协议，明确管理范围及责任", .require⟩
theorem cases_8a8a1fd97796_24 : Cases norm_8a8a1fd97796_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级以上人民政府应当依法划定农村饮用水供水设施保护范围。 -/
def norm_8a8a1fd97796_25 : Norm := ⟨"县级以上人民政府", "依法划定农村饮用水供水设施保护范围", .require⟩
theorem cases_8a8a1fd97796_25 : Cases norm_8a8a1fd97796_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　供水单位应当在农村饮用水供水设施保护范围内设置界桩、安全护栏网等安全设施，采取人防、物防、技防等措施，确保供水设施安全。 -/
def norm_8a8a1fd97796_26 : Norm := ⟨"供水单位", "在农村饮用水供水设施保护范围内设置界桩、安全护栏网等安全设施，采取人防、物防、技防等措施，确保供水设施安全", .require⟩
theorem cases_8a8a1fd97796_26 : Cases norm_8a8a1fd97796_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　任何单位和个人不得擅自改装、迁移或者拆除公共饮用水供水设施。 -/
def norm_8a8a1fd97796_27 : Norm := ⟨"任何单位和个人", "擅自改装、迁移或者拆除公共饮用水供水设施", .forbid⟩
theorem cases_8a8a1fd97796_27 : Cases norm_8a8a1fd97796_27 .opposed .aligned := prohibition _ _

/- 原文节选　第二十八条　供水单位应当与用水户签订供水用水合同，明确双方的权利和义务。 -/
def norm_8a8a1fd97796_28 : Norm := ⟨"供水单位", "与用水户签订供水用水合同，明确双方的权利和义务", .require⟩
theorem cases_8a8a1fd97796_28 : Cases norm_8a8a1fd97796_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　各级人民政府和县级以上人民政府有关部门应当制定农村饮用水供水应急预案，定期组织演练，预防突发事故，减少因事故造成的损害。 -/
def norm_8a8a1fd97796_32 : Norm := ⟨"各级人民政府和县级以上人民政府有关部门", "制定农村饮用水供水应急预案，定期组织演练，预防突发事故，减少因事故造成的损害", .require⟩
theorem cases_8a8a1fd97796_32 : Cases norm_8a8a1fd97796_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　县级以上人民政府应当依法保障农村饮用水集中供水工程建设用地。 -/
def norm_8a8a1fd97796_36 : Norm := ⟨"县级以上人民政府", "依法保障农村饮用水集中供水工程建设用地", .require⟩
theorem cases_8a8a1fd97796_36 : Cases norm_8a8a1fd97796_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　县级以上人民政府及其水行政主管部门应当推进农村饮用水供水信息化、智慧化建设。 -/
def norm_8a8a1fd97796_38 : Norm := ⟨"县级以上人民政府及其水行政主管部门", "推进农村饮用水供水信息化、智慧化建设", .require⟩
theorem cases_8a8a1fd97796_38 : Cases norm_8a8a1fd97796_38 .aligned .opposed := obligation _ _

/- 《甘肃省农民教育培训条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3e4cf0182d408b63c0114
-/
/- 原文节选　第四条　县级以上人民政府应当建立农民教育培训工作联席会议制度。 -/
def norm_5eb2087f7e16_4 : Norm := ⟨"县级以上人民政府", "建立农民教育培训工作联席会议制度", .require⟩
theorem cases_5eb2087f7e16_4 : Cases norm_5eb2087f7e16_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　县级以上人民政府应当将农民教育培训工作纳入国民经济和社会发展规划，制定农民教育培训政策，加大农民教育培训投入，引导农民参加教育培训，鼓励和扶持农民兴业创业。 -/
def norm_5eb2087f7e16_5 : Norm := ⟨"县级以上人民政府", "将农民教育培训工作纳入国民经济和社会发展规划，制定农民教育培训政策，加大农民教育培训投入，引导农民参加教育培训，鼓励和扶持农民兴业创业", .require⟩
theorem cases_5eb2087f7e16_5 : Cases norm_5eb2087f7e16_5 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县级以上人民政府应当根据当地经济发展水平和农民受教育培训程度，建立健全布局合理、资源共享、协调发展的农民教育培训服务体系。 -/
def norm_5eb2087f7e16_9 : Norm := ⟨"县级以上人民政府", "根据当地经济发展水平和农民受教育培训程度，建立健全布局合理、资源共享、协调发展的农民教育培训服务体系", .require⟩
theorem cases_5eb2087f7e16_9 : Cases norm_5eb2087f7e16_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上人民政府应当加强农民教育培训师资队伍建设，鼓励、支持培训机构保障和改善培训教师的工作环境和生活条件。 -/
def norm_5eb2087f7e16_10 : Norm := ⟨"县级以上人民政府", "加强农民教育培训师资队伍建设，鼓励、支持培训机构保障和改善培训教师的工作环境和生活条件", .require⟩
theorem cases_5eb2087f7e16_10 : Cases norm_5eb2087f7e16_10 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　县级以上人民政府有关部门应当加强对本行业农民教育培训工作的指导，优化教育培训资源，开展有特色、有针对性的农民教育培训。 -/
def norm_5eb2087f7e16_17 : Norm := ⟨"县级以上人民政府有关部门", "加强对本行业农民教育培训工作的指导，优化教育培训资源，开展有特色、有针对性的农民教育培训", .require⟩
theorem cases_5eb2087f7e16_17 : Cases norm_5eb2087f7e16_17 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　各级人民政府应当加强职业教育和继续教育，组织开展农业技能培训、返乡创业就业培训和职业技能培训，培养有文化、懂技术、善经营、会管理的高素质农民和农村实用人才、创新创业带头人。 -/
def norm_5eb2087f7e16_19 : Norm := ⟨"各级人民政府", "加强职业教育和继续教育，组织开展农业技能培训、返乡创业就业培训和职业技能培训，培养有文化、懂技术、善经营、会管理的高素质农民和农村实用人才、创新创业带头人", .require⟩
theorem cases_5eb2087f7e16_19 : Cases norm_5eb2087f7e16_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　县级以上人民政府有关部门应当每年对承担政府教育培训任务的农民教育培训机构进行监督检查，对发现的问题及时督促培训机构予以纠正。 -/
def norm_5eb2087f7e16_29 : Norm := ⟨"县级以上人民政府有关部门", "每年对承担政府教育培训任务的农民教育培训机构进行监督检查，对发现的问题及时督促培训机构予以纠正", .require⟩
theorem cases_5eb2087f7e16_29 : Cases norm_5eb2087f7e16_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县级以上人民政府有关部门应当及时拨付农民教育培训经费，并加强预算绩效管理，提高培训经费使用效益。 -/
def norm_5eb2087f7e16_30 : Norm := ⟨"县级以上人民政府有关部门", "及时拨付农民教育培训经费，并加强预算绩效管理，提高培训经费使用效益", .require⟩
theorem cases_5eb2087f7e16_30 : Cases norm_5eb2087f7e16_30 .aligned .opposed := obligation _ _

/- 《甘肃省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de015906c2756
-/
/- 原文节选　第八条　县级以上人民政府应当推进动物防疫信息化建设，实现饲养、防疫、检疫、屠宰、流通、无害化处理等信息数据实时互通共享，建立全链条可追溯体系，提高动物疫病防控工作效能。 -/
def norm_d2738782f38e_8 : Norm := ⟨"县级以上人民政府", "推进动物防疫信息化建设，实现饲养、防疫、检疫、屠宰、流通、无害化处理等信息数据实时互通共享，建立全链条可追溯体系，提高动物疫病防控工作效能", .require⟩
theorem cases_d2738782f38e_8 : Cases norm_d2738782f38e_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　各级人民政府和有关部门应当对在动物防疫工作、动物防疫相关科学研究、技术推广、动物疫情扑灭中做出显著成绩的单位和个人，按照国家规定给予表彰奖励。 -/
def norm_d2738782f38e_10 : Norm := ⟨"各级人民政府和有关部门", "对在动物防疫工作、动物防疫相关科学研究、技术推广、动物疫情扑灭中做出显著成绩的单位和个人，按照国家规定给予表彰奖励", .require⟩
theorem cases_d2738782f38e_10 : Cases norm_d2738782f38e_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　省人民政府农业农村主管部门应当建立动物疫病风险评估和预警制度，会同本级人民政府卫生健康等有关部门开展本行政区域的动物疫病风险评估，根据动物疫病发生、流行趋势预测，及时发出动物疫情预警，分病种、分区域、分阶段预防、控制、净化、消灭动物疫病。 -/
def norm_d2738782f38e_11 : Norm := ⟨"省人民政府农业农村主管部门", "建立动物疫病风险评估和预警制度，会同本级人民政府卫生健康等有关部门开展本行政区域的动物疫病风险评估，根据动物疫病发生、流行趋势预测，及时发出动物疫情预警，分病种、分区域、分阶段预防、控制、净化、消灭动物疫病", .require⟩
theorem cases_d2738782f38e_11 : Cases norm_d2738782f38e_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　饲养动物的单位和个人应当履行动物疫病强制免疫义务，按照强制免疫计划和技术规范，对动物实施免疫接种，并按照国家有关规定对其饲养的动物加施畜禽标识，建立免疫档案，保证可追溯。 -/
def norm_d2738782f38e_20 : Norm := ⟨"饲养动物的单位和个人", "履行动物疫病强制免疫义务，按照强制免疫计划和技术规范，对动物实施免疫接种，并按照国家有关规定对其饲养的动物加施畜禽标识，建立免疫档案，保证可追溯", .require⟩
theorem cases_d2738782f38e_20 : Cases norm_d2738782f38e_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　县级以上人民政府应当根据上级重大动物疫情应急预案和本地区的实际情况，制定本行政区域的重大动物疫情应急预案，报上一级人民政府农业农村或者畜牧兽医主管部门备案，并抄送上一级人民政府应急管理部门。 -/
def norm_d2738782f38e_26 : Norm := ⟨"县级以上人民政府", "根据上级重大动物疫情应急预案和本地区的实际情况，制定本行政区域的重大动物疫情应急预案，报上一级人民政府农业农村或者畜牧兽医主管部门备案，并抄送上一级人民政府应急管理部门", .require⟩
theorem cases_d2738782f38e_26 : Cases norm_d2738782f38e_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　县级以上人民政府应当健全完善重大动物疫情应急管理制度，加强应急专业队伍建设，定期开展培训和应急演练，储备动物疫情应急处置所需的防疫物资。 -/
def norm_d2738782f38e_28 : Norm := ⟨"县级以上人民政府", "健全完善重大动物疫情应急管理制度，加强应急专业队伍建设，定期开展培训和应急演练，储备动物疫情应急处置所需的防疫物资", .require⟩
theorem cases_d2738782f38e_28 : Cases norm_d2738782f38e_28 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　动物诊疗机构应当严格依照国家有关规定使用和管理兽用麻醉药品、精神药品、毒性药品和放射性药品等特殊药品。 -/
def norm_d2738782f38e_42 : Norm := ⟨"动物诊疗机构", "严格依照国家有关规定使用和管理兽用麻醉药品、精神药品、毒性药品和放射性药品等特殊药品", .require⟩
theorem cases_d2738782f38e_42 : Cases norm_d2738782f38e_42 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　县级以上人民政府应当加强对病死动物和病害动物产品无害化处理工作的领导，统筹规划建设病死动物和病害动物产品无害化处理设施，建立无害化处理机制。 -/
def norm_d2738782f38e_53 : Norm := ⟨"县级以上人民政府", "加强对病死动物和病害动物产品无害化处理工作的领导，统筹规划建设病死动物和病害动物产品无害化处理设施，建立无害化处理机制", .require⟩
theorem cases_d2738782f38e_53 : Cases norm_d2738782f38e_53 .aligned .opposed := obligation _ _

/- 《甘肃省单用途预付消费卡管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b250c5ee56b2
-/
/- 原文节选　第四条　县级以上人民政府应当加强对单用途预付消费卡监督管理工作的领导，建立健全单用途预付消费卡管理机制，完善多部门联合治理机制，协调解决单用途预付消费卡监督管理的有关问题。 -/
def norm_15dd48d27e6a_4 : Norm := ⟨"县级以上人民政府", "加强对单用途预付消费卡监督管理工作的领导，建立健全单用途预付消费卡管理机制，完善多部门联合治理机制，协调解决单用途预付消费卡监督管理的有关问题", .require⟩
theorem cases_15dd48d27e6a_4 : Cases norm_15dd48d27e6a_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　消费者协会应当向消费者提供消费信息和咨询服务，引导消费者树立科学、理性的消费观念，提高消费者防范风险的意识和维护自身权益的能力，依法调解单用途预付消费卡纠纷，发布单用途预付消费卡经营者违法违规信息以及消费者维权信息，对损害消费者合法权益的行为依法进行社会监督。 -/
def norm_15dd48d27e6a_6 : Norm := ⟨"消费者协会", "向消费者提供消费信息和咨询服务，引导消费者树立科学、理性的消费观念，提高消费者防范风险的意识和维护自身权益的能力，依法调解单用途预付消费卡纠纷，发布单用途预付消费卡经营者违法违规信息以及消费者维权信息，对损害消费者合法权益的行为依法进行社会监督", .require⟩
theorem cases_15dd48d27e6a_6 : Cases norm_15dd48d27e6a_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　行业主管部门应当加强单用途预付消费卡国家政策、管理制度以及相关规定的宣传，提高消费者风险防范意识。 -/
def norm_15dd48d27e6a_8 : Norm := ⟨"行业主管部门", "加强单用途预付消费卡国家政策、管理制度以及相关规定的宣传，提高消费者风险防范意识", .require⟩
theorem cases_15dd48d27e6a_8 : Cases norm_15dd48d27e6a_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　省人民政府应当推进单用途预付消费卡信息系统建设，并与信用信息共享平台、相关举报投诉平台等信息系统实现互联互通。 -/
def norm_15dd48d27e6a_11 : Norm := ⟨"省人民政府", "推进单用途预付消费卡信息系统建设，并与信用信息共享平台、相关举报投诉平台等信息系统实现互联互通", .require⟩
theorem cases_15dd48d27e6a_11 : Cases norm_15dd48d27e6a_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　省人民政府应当建立单用途预付消费卡预收资金管理和余额风险警示制度，并制定具体办法。 -/
def norm_15dd48d27e6a_12 : Norm := ⟨"省人民政府", "建立单用途预付消费卡预收资金管理和余额风险警示制度，并制定具体办法", .require⟩
theorem cases_15dd48d27e6a_12 : Cases norm_15dd48d27e6a_12 .aligned .opposed := obligation _ _

/- 《甘肃省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019058bb63c6406c
-/
/- 原文节选　第七条　县级以上人民政府应当加强对反家庭暴力工作的组织领导，建立健全多部门协同参与的反家庭暴力工作体系，将反家庭暴力工作纳入精神文明建设、法治宣传教育和基层社会治理工作内容。 -/
def norm_861fa29a8974_7 : Norm := ⟨"县级以上人民政府", "加强对反家庭暴力工作的组织领导，建立健全多部门协同参与的反家庭暴力工作体系，将反家庭暴力工作纳入精神文明建设、法治宣传教育和基层社会治理工作内容", .require⟩
theorem cases_861fa29a8974_7 : Cases norm_861fa29a8974_7 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　各级人民政府应当建立健全反家庭暴力宣传教育体系，将反家庭暴力法律法规宣传纳入普法工作规划，并组织实施。 -/
def norm_861fa29a8974_11 : Norm := ⟨"各级人民政府", "建立健全反家庭暴力宣传教育体系，将反家庭暴力法律法规宣传纳入普法工作规划，并组织实施", .require⟩
theorem cases_861fa29a8974_11 : Cases norm_861fa29a8974_11 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　婚姻登记机关应当提供婚姻家庭辅导服务，对婚姻登记、离婚冷静期内的当事人开展家庭美德和反家庭暴力宣传教育。 -/
def norm_861fa29a8974_15 : Norm := ⟨"婚姻登记机关", "提供婚姻家庭辅导服务，对婚姻登记、离婚冷静期内的当事人开展家庭美德和反家庭暴力宣传教育", .require⟩
theorem cases_861fa29a8974_15 : Cases norm_861fa29a8974_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　教育部门应当指导和督促学校、幼儿园履行反家庭暴力职责。 -/
def norm_861fa29a8974_16 : Norm := ⟨"教育部门", "指导和督促学校、幼儿园履行反家庭暴力职责", .require⟩
theorem cases_861fa29a8974_16 : Cases norm_861fa29a8974_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　司法行政部门应当会同有关部门加强人民调解员的专业培训，指导人民调解组织加大对涉及家庭矛盾纠纷的调解工作力度，预防和减少家庭暴力的发生。 -/
def norm_861fa29a8974_18 : Norm := ⟨"司法行政部门", "会同有关部门加强人民调解员的专业培训，指导人民调解组织加大对涉及家庭矛盾纠纷的调解工作力度，预防和减少家庭暴力的发生", .require⟩
theorem cases_861fa29a8974_18 : Cases norm_861fa29a8974_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级以上人民政府负责妇女儿童工作的机构应当组织协调公安、民政、司法行政、教育、卫生健康等部门，会同人民法院、人民检察院和妇女联合会、工会、共产主义青年团、残疾人联合会等单位，建立反家庭暴力联防联动机制，健全家庭暴力受害人投诉的受理、跟进和转介等制度。 -/
def norm_861fa29a8974_25 : Norm := ⟨"县级以上人民政府负责妇女儿童工作的机构", "组织协调公安、民政、司法行政、教育、卫生健康等部门，会同人民法院、人民检察院和妇女联合会、工会、共产主义青年团、残疾人联合会等单位，建立反家庭暴力联防联动机制，健全家庭暴力受害人投诉的受理、跟进和转介等制度", .require⟩
theorem cases_861fa29a8974_25 : Cases norm_861fa29a8974_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　公安机关应当建立健全家庭暴力案件处置机制，接到家庭暴力报案后及时出警，制止家庭暴力行为，依照法律法规和国家有关规定调查取证，告知受害人享有申请人身安全保护令、法律援助等权利。 -/
def norm_861fa29a8974_27 : Norm := ⟨"公安机关", "建立健全家庭暴力案件处置机制，接到家庭暴力报案后及时出警，制止家庭暴力行为，依照法律法规和国家有关规定调查取证，告知受害人享有申请人身安全保护令、法律援助等权利", .require⟩
theorem cases_861fa29a8974_27 : Cases norm_861fa29a8974_27 .aligned .opposed := obligation _ _

/- 《甘肃省反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cf933d0b22bbf
-/
/- 原文节选　第四条　各级人民政府应当加强对反餐饮浪费工作的领导，确定反餐饮浪费目标任务，建立健全反餐饮浪费工作机制，组织对餐饮浪费情况进行监测、调查、分析和评估，加强监督管理，推进反餐饮浪费工作。 -/
def norm_6576b4bf35c6_4 : Norm := ⟨"各级人民政府", "加强对反餐饮浪费工作的领导，确定反餐饮浪费目标任务，建立健全反餐饮浪费工作机制，组织对餐饮浪费情况进行监测、调查、分析和评估，加强监督管理，推进反餐饮浪费工作", .require⟩
theorem cases_6576b4bf35c6_4 : Cases norm_6576b4bf35c6_4 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　各级人民政府及其有关部门应当采取措施，反对铺张浪费，鼓励和推动文明、节俭举办集体用餐活动。 -/
def norm_6576b4bf35c6_12 : Norm := ⟨"各级人民政府及其有关部门", "采取措施，反对铺张浪费，鼓励和推动文明、节俭举办集体用餐活动", .require⟩
theorem cases_6576b4bf35c6_12 : Cases norm_6576b4bf35c6_12 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　设有食堂的单位应当建立健全从采购、加工到用餐全流程管理制度，根据食品种类及加工制作环节的实际情况，制定、实施防止餐饮浪费措施，加强宣传教育，增强反餐饮浪费意识。 -/
def norm_6576b4bf35c6_17 : Norm := ⟨"设有食堂的单位", "建立健全从采购、加工到用餐全流程管理制度，根据食品种类及加工制作环节的实际情况，制定、实施防止餐饮浪费措施，加强宣传教育，增强反餐饮浪费意识", .require⟩
theorem cases_6576b4bf35c6_17 : Cases norm_6576b4bf35c6_17 .aligned .opposed := obligation _ _

/- 《甘肃省各级人民代表大会常务委员会监督审计查出问题整改工作办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f837d72fb
-/
/- 原文节选　第五条　县级以上各级人民政府应当在本级人大常委会审议审计工作报告后一个月内部署审计查出问题的整改工作，并将整改工作纳入政府督查督办事项范围。 -/
def norm_703e67c27460_5 : Norm := ⟨"县级以上各级人民政府", "在本级人大常委会审议审计工作报告后一个月内部署审计查出问题的整改工作，并将整改工作纳入政府督查督办事项范围", .require⟩
theorem cases_703e67c27460_5 : Cases norm_703e67c27460_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上各级人民政府应当在每年第四季度向本级人大常委会提出审计查出问题整改情况的报告。 -/
def norm_703e67c27460_8 : Norm := ⟨"县级以上各级人民政府", "在每年第四季度向本级人大常委会提出审计查出问题整改情况的报告", .require⟩
theorem cases_703e67c27460_8 : Cases norm_703e67c27460_8 .aligned .opposed := obligation _ _

/- 《甘肃省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193fb90a58a62d1
-/
/- 原文节选　第六条　人民代表大会常务委员会应当加强对规范性文件备案审查工作的组织领导，健全和完善备案审查工作制度和机制，加强备案审查信息化建设，提升备案审查能力水平。 -/
def norm_d8449a05defa_6 : Norm := ⟨"人民代表大会常务委员会", "加强对规范性文件备案审查工作的组织领导，健全和完善备案审查工作制度和机制，加强备案审查信息化建设，提升备案审查能力水平", .require⟩
theorem cases_d8449a05defa_6 : Cases norm_d8449a05defa_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　制定机关应当建立健全规范性文件报送备案的工作制度和机制，依照法定权限和程序制定、发布规范性文件，明确负责报送备案工作的机构和人员，加强和规范报送备案工作。 -/
def norm_d8449a05defa_8 : Norm := ⟨"制定机关", "建立健全规范性文件报送备案的工作制度和机制，依照法定权限和程序制定、发布规范性文件，明确负责报送备案工作的机构和人员，加强和规范报送备案工作", .require⟩
theorem cases_d8449a05defa_8 : Cases norm_d8449a05defa_8 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　人民代表大会常务委员会应当每年第一季度通过本级人民代表大会常务委员会公报和门户网站向社会公布上一年度备案登记的规范性文件目录。 -/
def norm_d8449a05defa_15 : Norm := ⟨"人民代表大会常务委员会", "每年第一季度通过本级人民代表大会常务委员会公报和门户网站向社会公布上一年度备案登记的规范性文件目录", .require⟩
theorem cases_d8449a05defa_15 : Cases norm_d8449a05defa_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　人民代表大会常务委员会应当加强对备案登记的规范性文件的主动审查工作，健全主动审查工作机制，围绕贯彻落实国家和本省重大决策部署，针对规范性文件中存在的倾向性、典型性问题，突出审查重点，提高主动审查质量和效率。 -/
def norm_d8449a05defa_17 : Norm := ⟨"人民代表大会常务委员会", "加强对备案登记的规范性文件的主动审查工作，健全主动审查工作机制，围绕贯彻落实国家和本省重大决策部署，针对规范性文件中存在的倾向性、典型性问题，突出审查重点，提高主动审查质量和效率", .require⟩
theorem cases_d8449a05defa_17 : Cases norm_d8449a05defa_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　制定机关应当根据维护法制统一的原则和改革发展的需要，建立健全规范性文件常态化清理工作机制，对制定的规范性文件开展动态清理。 -/
def norm_d8449a05defa_22 : Norm := ⟨"制定机关", "根据维护法制统一的原则和改革发展的需要，建立健全规范性文件常态化清理工作机制，对制定的规范性文件开展动态清理", .require⟩
theorem cases_d8449a05defa_22 : Cases norm_d8449a05defa_22 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　人民代表大会常务委员会应当加强备案审查工作机构和队伍建设，探索完善备案审查制度机制和方式方法，不断提高审查能力和工作质量。 -/
def norm_d8449a05defa_46 : Norm := ⟨"人民代表大会常务委员会", "加强备案审查工作机构和队伍建设，探索完善备案审查制度机制和方式方法，不断提高审查能力和工作质量", .require⟩
theorem cases_d8449a05defa_46 : Cases norm_d8449a05defa_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　人民代表大会常务委员会应当建立健全规范性文件备案审查案例指导制度，定期或者不定期发布备案审查典型案例，开展备案审查案例选编和交流工作，推进备案审查案例指导工作常态化、制度化。 -/
def norm_d8449a05defa_48 : Norm := ⟨"人民代表大会常务委员会", "建立健全规范性文件备案审查案例指导制度，定期或者不定期发布备案审查典型案例，开展备案审查案例选编和交流工作，推进备案审查案例指导工作常态化、制度化", .require⟩
theorem cases_d8449a05defa_48 : Cases norm_d8449a05defa_48 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　制定机关应当在每年一月底前将上一年度制定、修改和废止文件的发文目录报送接受规范性文件备案的人民代表大会常务委员会。 -/
def norm_d8449a05defa_55 : Norm := ⟨"制定机关", "在每年一月底前将上一年度制定、修改和废止文件的发文目录报送接受规范性文件备案的人民代表大会常务委员会", .require⟩
theorem cases_d8449a05defa_55 : Cases norm_d8449a05defa_55 .aligned .opposed := obligation _ _

/- 原文节选　第五十七条　县级以上人民政府应当对备案审查人员培训、专家咨询论证、专项工作宣传、数字化建设等备案审查工作经费予以保障。 -/
def norm_d8449a05defa_57 : Norm := ⟨"县级以上人民政府", "对备案审查人员培训、专家咨询论证、专项工作宣传、数字化建设等备案审查工作经费予以保障", .require⟩
theorem cases_d8449a05defa_57 : Cases norm_d8449a05defa_57 .aligned .opposed := obligation _ _

/- 原文节选　第六十条　人民代表大会常务委员会应当建立规范性文件备案审查工作督查通报制度，对制定机关报备工作定期开展监督检查，核查发文目录和有关文件，对瞒报、迟报、漏报等情况予以通报。 -/
def norm_d8449a05defa_60 : Norm := ⟨"人民代表大会常务委员会", "建立规范性文件备案审查工作督查通报制度，对制定机关报备工作定期开展监督检查，核查发文目录和有关文件，对瞒报、迟报、漏报等情况予以通报", .require⟩
theorem cases_d8449a05defa_60 : Cases norm_d8449a05defa_60 .aligned .opposed := obligation _ _

/- 原文节选　第六十三条　人民代表大会常务委员会应当加强对本级人民政府、监察委员会、人民法院、人民检察院开展本系统规范性文件备案审查工作的监督，支持和推动有关方面提高规范性文件的制定水平和质量。 -/
def norm_d8449a05defa_63 : Norm := ⟨"人民代表大会常务委员会", "加强对本级人民政府、监察委员会、人民法院、人民检察院开展本系统规范性文件备案审查工作的监督，支持和推动有关方面提高规范性文件的制定水平和质量", .require⟩
theorem cases_d8449a05defa_63 : Cases norm_d8449a05defa_63 .aligned .opposed := obligation _ _

/- 《甘肃省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c008772415d
-/
/- 原文节选　第四条　省人民代表大会及其常务委员会应当加强对立法工作的组织协调，发挥在立法工作中的主导作用。 -/
def norm_32091514bb1a_4 : Norm := ⟨"省人民代表大会及其常务委员会", "加强对立法工作的组织协调，发挥在立法工作中的主导作用", .require⟩
theorem cases_32091514bb1a_4 : Cases norm_32091514bb1a_4 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　省人民代表大会法制委员会应当对省人民代表大会或者常务委员会每次会议审议后的法规案进行统一审议，并向代表大会会议或者常务委员会会议提交草案修改稿和修改情况的报告。 -/
def norm_32091514bb1a_46 : Norm := ⟨"省人民代表大会法制委员会", "对省人民代表大会或者常务委员会每次会议审议后的法规案进行统一审议，并向代表大会会议或者常务委员会会议提交草案修改稿和修改情况的报告", .require⟩
theorem cases_32091514bb1a_46 : Cases norm_32091514bb1a_46 .aligned .opposed := obligation _ _

/- 原文节选　第六十条　省人民代表大会常务委员会工作机构应当加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。 -/
def norm_32091514bb1a_60 : Norm := ⟨"省人民代表大会常务委员会工作机构", "加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切", .require⟩
theorem cases_32091514bb1a_60 : Cases norm_32091514bb1a_60 .aligned .opposed := obligation _ _

/- 《甘肃省地震安全性评价管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3d5848a0bdd
-/
/- 原文节选　第四条　县级以上人民政府应当加强对地震安全性评价和抗震设防工作的领导，组织有关部门采取措施，做好相关工作。 -/
def norm_d934c067feff_4 : Norm := ⟨"县级以上人民政府", "加强对地震安全性评价和抗震设防工作的领导，组织有关部门采取措施，做好相关工作", .require⟩
theorem cases_d934c067feff_4 : Cases norm_d934c067feff_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　县级以上人民政府应当将建设工程的抗震设防要求纳入基本建设管理程序。 -/
def norm_d934c067feff_6 : Norm := ⟨"县级以上人民政府", "将建设工程的抗震设防要求纳入基本建设管理程序", .require⟩
theorem cases_d934c067feff_6 : Cases norm_d934c067feff_6 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　地震安全性评价单位应当在地震安全性评价工作完成后，编制地震安全性评价报告。 -/
def norm_d934c067feff_18 : Norm := ⟨"地震安全性评价单位", "在地震安全性评价工作完成后，编制地震安全性评价报告", .require⟩
theorem cases_d934c067feff_18 : Cases norm_d934c067feff_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　省人民政府地震工作主管部门应当将其确定的建设工程抗震设防要求报国务院地震工作主管部门备案。 -/
def norm_d934c067feff_22 : Norm := ⟨"省人民政府地震工作主管部门", "将其确定的建设工程抗震设防要求报国务院地震工作主管部门备案", .require⟩
theorem cases_d934c067feff_22 : Cases norm_d934c067feff_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　建设工程设计单位应当按照抗震设防要求和抗震设计规范，进行抗震设计。 -/
def norm_d934c067feff_25 : Norm := ⟨"建设工程设计单位", "按照抗震设防要求和抗震设计规范，进行抗震设计", .require⟩
theorem cases_d934c067feff_25 : Cases norm_d934c067feff_25 .aligned .opposed := obligation _ _

/- 《甘肃省城市房地产管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3c9a7800eb0
-/
/- 原文节选　第十三条　房地产开发企业应当对其开发的房地产项目的质量承担责任。 -/
def norm_bd49e22160c2_13 : Norm := ⟨"房地产开发企业", "对其开发的房地产项目的质量承担责任", .require⟩
theorem cases_bd49e22160c2_13 : Cases norm_bd49e22160c2_13 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　房地产开发企业和房地产经纪服务机构应当在商品房销售场所向买受人明示不动产权证书、建设工程规划许可证、施工许可证、商品房预售许可证明、商品房预售方案、预售资金监管账户、前期物业服务合同和商品房买卖合同示范文本等文件和材料。 -/
def norm_bd49e22160c2_19 : Norm := ⟨"房地产开发企业和房地产经纪服务机构", "在商品房销售场所向买受人明示不动产权证书、建设工程规划许可证、施工许可证、商品房预售许可证明、商品房预售方案、预售资金监管账户、前期物业服务合同和商品房买卖合同示范文本等文件和材料", .require⟩
theorem cases_bd49e22160c2_19 : Cases norm_bd49e22160c2_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　房地产开发企业应当按照一次预售许可申请对应一个账户的原则，开设商品房预售资金监管账户。 -/
def norm_bd49e22160c2_20 : Norm := ⟨"房地产开发企业", "按照一次预售许可申请对应一个账户的原则，开设商品房预售资金监管账户", .require⟩
theorem cases_bd49e22160c2_20 : Cases norm_bd49e22160c2_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　房屋租赁当事人应当依法订立租赁合同，约定租赁期限、租赁用途、租赁价格、修缮责任等内容，以及双方的其他权利和义务，并依法办理房屋租赁登记备案。 -/
def norm_bd49e22160c2_23 : Norm := ⟨"房屋租赁当事人", "依法订立租赁合同，约定租赁期限、租赁用途、租赁价格、修缮责任等内容，以及双方的其他权利和义务，并依法办理房屋租赁登记备案", .require⟩
theorem cases_bd49e22160c2_23 : Cases norm_bd49e22160c2_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县级以上人民政府房地产主管部门应当建立房地产领域信用评价机制，开展信用评价，加强房地产企业信用管理。 -/
def norm_bd49e22160c2_24 : Norm := ⟨"县级以上人民政府房地产主管部门", "建立房地产领域信用评价机制，开展信用评价，加强房地产企业信用管理", .require⟩
theorem cases_bd49e22160c2_24 : Cases norm_bd49e22160c2_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　省住房和城乡建设主管部门应当完善商品房预售资金监管制度。 -/
def norm_bd49e22160c2_25 : Norm := ⟨"省住房和城乡建设主管部门", "完善商品房预售资金监管制度", .require⟩
theorem cases_bd49e22160c2_25 : Cases norm_bd49e22160c2_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　县级以上人民政府市场监督管理部门应当对房地产开发企业、房地产经纪服务机构发布商品房销售广告的行为进行监督管理。 -/
def norm_bd49e22160c2_27 : Norm := ⟨"县级以上人民政府市场监督管理部门", "对房地产开发企业、房地产经纪服务机构发布商品房销售广告的行为进行监督管理", .require⟩
theorem cases_bd49e22160c2_27 : Cases norm_bd49e22160c2_27 .aligned .opposed := obligation _ _

/- 《甘肃省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846462ec5e7b6e
-/
/- 原文节选　第十六条　县级以上人民政府应当坚持精神鼓励和物质奖励相结合的原则，按照有关规定和程序组织开展见义勇为表彰奖励活动。 -/
def norm_17d1838a5481_16 : Norm := ⟨"县级以上人民政府", "坚持精神鼓励和物质奖励相结合的原则，按照有关规定和程序组织开展见义勇为表彰奖励活动", .require⟩
theorem cases_17d1838a5481_16 : Cases norm_17d1838a5481_16 .aligned .opposed := obligation _ _

/- 《甘肃省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a0e571457f2f
-/
/- 原文节选　第四条　各级人民政府应当重视和加强妇女权益保障工作，建立与经济社会发展水平相适应的保障机制。 -/
def norm_572ccde5d809_4 : Norm := ⟨"各级人民政府", "重视和加强妇女权益保障工作，建立与经济社会发展水平相适应的保障机制", .require⟩
theorem cases_572ccde5d809_4 : Cases norm_572ccde5d809_4 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县级以上人民政府应当落实妇女发展状况统计调查制度，完善性别统计监测指标体系，定期开展妇女发展状况和权益保障统计调查和分析。 -/
def norm_572ccde5d809_9 : Norm := ⟨"县级以上人民政府", "落实妇女发展状况统计调查制度，完善性别统计监测指标体系，定期开展妇女发展状况和权益保障统计调查和分析", .require⟩
theorem cases_572ccde5d809_9 : Cases norm_572ccde5d809_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上人民政府和有关部门应当加强妇女权益保障工作的数字化建设，推进现代信息技术在保障妇女合法权益、促进男女平等工作中的综合应用。 -/
def norm_572ccde5d809_10 : Norm := ⟨"县级以上人民政府和有关部门", "加强妇女权益保障工作的数字化建设，推进现代信息技术在保障妇女合法权益、促进男女平等工作中的综合应用", .require⟩
theorem cases_572ccde5d809_10 : Cases norm_572ccde5d809_10 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　民族地区各级人民政府应当强化妇女在政治、经济、文化教育、社会、人身和婚姻家庭等领域的权益保障措施，鼓励和支持其在铸牢中华民族共同体意识、推进民族团结进步中发挥作用。 -/
def norm_572ccde5d809_14 : Norm := ⟨"民族地区各级人民政府", "强化妇女在政治、经济、文化教育、社会、人身和婚姻家庭等领域的权益保障措施，鼓励和支持其在铸牢中华民族共同体意识、推进民族团结进步中发挥作用", .require⟩
theorem cases_572ccde5d809_14 : Cases norm_572ccde5d809_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级以上人民政府和有关部门应当加强对网络信息内容和服务的监督管理，保障妇女在网络空间的合法权益。 -/
def norm_572ccde5d809_15 : Norm := ⟨"县级以上人民政府和有关部门", "加强对网络信息内容和服务的监督管理，保障妇女在网络空间的合法权益", .require⟩
theorem cases_572ccde5d809_15 : Cases norm_572ccde5d809_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　各级人民政府应当建立健全妇女健康服务体系，保障妇女享有基本医疗卫生服务，开展妇女常见病、多发病的预防、筛查和诊疗，促进更多适龄妇女定期接受乳腺癌和宫颈癌疾病筛查，按照有关规定接种人乳头瘤病毒疫苗，提高妇女健康水平。 -/
def norm_572ccde5d809_17 : Norm := ⟨"各级人民政府", "建立健全妇女健康服务体系，保障妇女享有基本医疗卫生服务，开展妇女常见病、多发病的预防、筛查和诊疗，促进更多适龄妇女定期接受乳腺癌和宫颈癌疾病筛查，按照有关规定接种人乳头瘤病毒疫苗，提高妇女健康水平", .require⟩
theorem cases_572ccde5d809_17 : Cases norm_572ccde5d809_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级以上人民政府应当加强妇女心理健康和精神卫生服务体系建设，畅通妇女获得心理健康和精神卫生服务的渠道。 -/
def norm_572ccde5d809_18 : Norm := ⟨"县级以上人民政府", "加强妇女心理健康和精神卫生服务体系建设，畅通妇女获得心理健康和精神卫生服务的渠道", .require⟩
theorem cases_572ccde5d809_18 : Cases norm_572ccde5d809_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　各级人民政府应当采取措施，保障女性平等享有接受中高等教育的权利和机会。 -/
def norm_572ccde5d809_22 : Norm := ⟨"各级人民政府", "采取措施，保障女性平等享有接受中高等教育的权利和机会", .require⟩
theorem cases_572ccde5d809_22 : Cases norm_572ccde5d809_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　各级人民政府和有关部门应当为妇女终身学习创造条件，根据女性特点和社会用工岗位需求，开展职业教育、创业和实用技能等培训，并按照规定给予补贴。 -/
def norm_572ccde5d809_23 : Norm := ⟨"各级人民政府和有关部门", "为妇女终身学习创造条件，根据女性特点和社会用工岗位需求，开展职业教育、创业和实用技能等培训，并按照规定给予补贴", .require⟩
theorem cases_572ccde5d809_23 : Cases norm_572ccde5d809_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县级以上人民政府和有关部门应当加强女性人才的培养、引进、评价激励、成长发展和服务保障，为妇女从事科学、技术、文学、艺术、体育活动和其他专业活动提供必要的条件。 -/
def norm_572ccde5d809_24 : Norm := ⟨"县级以上人民政府和有关部门", "加强女性人才的培养、引进、评价激励、成长发展和服务保障，为妇女从事科学、技术、文学、艺术、体育活动和其他专业活动提供必要的条件", .require⟩
theorem cases_572ccde5d809_24 : Cases norm_572ccde5d809_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　各级人民政府和有关部门应当完善就业政策与就业保障措施，为妇女创造公平的就业创业环境，依法保障妇女就业创业、职业发展等方面的合法权益。 -/
def norm_572ccde5d809_25 : Norm := ⟨"各级人民政府和有关部门", "完善就业政策与就业保障措施，为妇女创造公平的就业创业环境，依法保障妇女就业创业、职业发展等方面的合法权益", .require⟩
theorem cases_572ccde5d809_25 : Cases norm_572ccde5d809_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　各级人民政府应当完善生育支持政策制度和激励机制，落实国家与生育相关的保障措施，有效降低生育、养育、教育成本，营造全社会尊重生育、支持生育的良好氛围。 -/
def norm_572ccde5d809_28 : Norm := ⟨"各级人民政府", "完善生育支持政策制度和激励机制，落实国家与生育相关的保障措施，有效降低生育、养育、教育成本，营造全社会尊重生育、支持生育的良好氛围", .require⟩
theorem cases_572ccde5d809_28 : Cases norm_572ccde5d809_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　各级人民政府和有关部门应当增加普惠性托育服务供给，提供家庭科学育儿指导服务。 -/
def norm_572ccde5d809_29 : Norm := ⟨"各级人民政府和有关部门", "增加普惠性托育服务供给，提供家庭科学育儿指导服务", .require⟩
theorem cases_572ccde5d809_29 : Cases norm_572ccde5d809_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　各级人民政府和有关部门应当采取必要措施，加强低收入妇女、老龄妇女、残疾妇女、留守妇女、失独母亲等困难妇女的权益保障，按照有关规定为其提供生活帮扶、就业创业支持、心理慰藉等关爱服务。 -/
def norm_572ccde5d809_30 : Norm := ⟨"各级人民政府和有关部门", "采取必要措施，加强低收入妇女、老龄妇女、残疾妇女、留守妇女、失独母亲等困难妇女的权益保障，按照有关规定为其提供生活帮扶、就业创业支持、心理慰藉等关爱服务", .require⟩
theorem cases_572ccde5d809_30 : Cases norm_572ccde5d809_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　县级以上人民政府和有关部门应当建立健全工作机制，加强公共法律服务平台建设，为妇女提供便捷高效的公共法律服务。 -/
def norm_572ccde5d809_37 : Norm := ⟨"县级以上人民政府和有关部门", "建立健全工作机制，加强公共法律服务平台建设，为妇女提供便捷高效的公共法律服务", .require⟩
theorem cases_572ccde5d809_37 : Cases norm_572ccde5d809_37 .aligned .opposed := obligation _ _

/- 《甘肃省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c73cf31c10
-/
/- 原文节选　第六条　县级以上人民政府安全生产委员会应当研究部署、指导协调、支持督促各有关部门依法履行安全生产监督管理职责。 -/
def norm_2c9bd9d35166_6 : Norm := ⟨"县级以上人民政府安全生产委员会", "研究部署、指导协调、支持督促各有关部门依法履行安全生产监督管理职责", .require⟩
theorem cases_2c9bd9d35166_6 : Cases norm_2c9bd9d35166_6 .aligned .opposed := obligation _ _

/- 原文节选　第十条　各级人民政府和有关部门应当加强安全生产宣传教育，深入开展安全常识普及和事故警示教育活动，增强全社会安全生产意识。 -/
def norm_2c9bd9d35166_10 : Norm := ⟨"各级人民政府和有关部门", "加强安全生产宣传教育，深入开展安全常识普及和事故警示教育活动，增强全社会安全生产意识", .require⟩
theorem cases_2c9bd9d35166_10 : Cases norm_2c9bd9d35166_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　有关协会组织应当依照法律、行政法规和章程，加强行业自律，为生产经营单位提供安全生产方面的信息、培训等服务。 -/
def norm_2c9bd9d35166_11 : Norm := ⟨"有关协会组织", "依照法律、行政法规和章程，加强行业自律，为生产经营单位提供安全生产方面的信息、培训等服务", .require⟩
theorem cases_2c9bd9d35166_11 : Cases norm_2c9bd9d35166_11 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　生产经营单位的主要负责人和安全生产管理人员必须具备与本单位所从事的生产经营活动相应的安全生产知识和管理能力。 -/
def norm_2c9bd9d35166_15 : Norm := ⟨"生产经营单位的主要负责人和安全生产管理人员", "具备与本单位所从事的生产经营活动相应的安全生产知识和管理能力", .require⟩
theorem cases_2c9bd9d35166_15 : Cases norm_2c9bd9d35166_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　生产经营单位应当在醒目位置设置公告栏，公布本单位安全生产组织架构以及有关安全生产规章制度、岗位操作规程、事故应急预案、安全防范措施的主要内容。 -/
def norm_2c9bd9d35166_21 : Norm := ⟨"生产经营单位", "在醒目位置设置公告栏，公布本单位安全生产组织架构以及有关安全生产规章制度、岗位操作规程、事故应急预案、安全防范措施的主要内容", .require⟩
theorem cases_2c9bd9d35166_21 : Cases norm_2c9bd9d35166_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　生产经营单位应当建立安全风险分级管控制度，并按照重大、较大、一般和低安全风险分级采取相应的管控措施。 -/
def norm_2c9bd9d35166_28 : Norm := ⟨"生产经营单位", "建立安全风险分级管控制度，并按照重大、较大、一般和低安全风险分级采取相应的管控措施", .require⟩
theorem cases_2c9bd9d35166_28 : Cases norm_2c9bd9d35166_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　生产经营单位应当对重大危险源设立安全警示标志，并建立登记档案。 -/
def norm_2c9bd9d35166_29 : Norm := ⟨"生产经营单位", "对重大危险源设立安全警示标志，并建立登记档案", .require⟩
theorem cases_2c9bd9d35166_29 : Cases norm_2c9bd9d35166_29 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　县级以上人民政府负有安全生产监督管理职责的部门应当建立健全重大危险源监督管理信息系统，对重大危险源实施省、市、县三级监督管理。 -/
def norm_2c9bd9d35166_50 : Norm := ⟨"县级以上人民政府负有安全生产监督管理职责的部门", "建立健全重大危险源监督管理信息系统，对重大危险源实施省、市、县三级监督管理", .require⟩
theorem cases_2c9bd9d35166_50 : Cases norm_2c9bd9d35166_50 .aligned .opposed := obligation _ _

/- 原文节选　第五十七条　县级以上人民政府应当加强应急管理综合行政执法队伍和其他行业、领域安全生产行政执法队伍建设，配备符合安全生产执法要求的行政执法人员和装备。 -/
def norm_2c9bd9d35166_57 : Norm := ⟨"县级以上人民政府", "加强应急管理综合行政执法队伍和其他行业、领域安全生产行政执法队伍建设，配备符合安全生产执法要求的行政执法人员和装备", .require⟩
theorem cases_2c9bd9d35166_57 : Cases norm_2c9bd9d35166_57 .aligned .opposed := obligation _ _

/- 原文节选　第五十九条　县级以上人民政府应当组织有关部门制定本行政区域内生产安全事故应急救援预案，建立健全应急救援体系，加强应急救援队伍建设，提高应急救援装备和物资保障水平，完善应急响应联动机制，加强安全生产应急救援资源共享和信息互通。 -/
def norm_2c9bd9d35166_59 : Norm := ⟨"县级以上人民政府", "组织有关部门制定本行政区域内生产安全事故应急救援预案，建立健全应急救援体系，加强应急救援队伍建设，提高应急救援装备和物资保障水平，完善应急响应联动机制，加强安全生产应急救援资源共享和信息互通", .require⟩
theorem cases_2c9bd9d35166_59 : Cases norm_2c9bd9d35166_59 .aligned .opposed := obligation _ _

/- 原文节选　第六十二条　生产经营单位应当制定生产安全事故应急救援预案，与所在地县级以上人民政府组织制定的生产安全事故应急救援预案相衔接，并根据本单位存在的危险源和风险等因素及时修订。 -/
def norm_2c9bd9d35166_62 : Norm := ⟨"生产经营单位", "制定生产安全事故应急救援预案，与所在地县级以上人民政府组织制定的生产安全事故应急救援预案相衔接，并根据本单位存在的危险源和风险等因素及时修订", .require⟩
theorem cases_2c9bd9d35166_62 : Cases norm_2c9bd9d35166_62 .aligned .opposed := obligation _ _

/- 原文节选　第六十七条　发生生产安全事故的生产经营单位应当及时组织抢救治疗受伤人员，并支付医疗救治、事故救援、善后处理、险情处置等必要费用。 -/
def norm_2c9bd9d35166_67 : Norm := ⟨"发生生产安全事故的生产经营单位", "及时组织抢救治疗受伤人员，并支付医疗救治、事故救援、善后处理、险情处置等必要费用", .require⟩
theorem cases_2c9bd9d35166_67 : Cases norm_2c9bd9d35166_67 .aligned .opposed := obligation _ _

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
-/
/- 原文节选　第七条　各级人民政府应当加强宗教工作，建立健全宗教工作机制，落实宗教工作责任制，保障工作力量和必要的工作条件。 -/
def norm_4bc68c1b298e_7 : Norm := ⟨"各级人民政府", "加强宗教工作，建立健全宗教工作机制，落实宗教工作责任制，保障工作力量和必要的工作条件", .require⟩
theorem cases_4bc68c1b298e_7 : Cases norm_4bc68c1b298e_7 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　各级人民政府应当根据实际需要，将宗教活动场所建设纳入土地利用总体规划和城乡规划。 -/
def norm_4bc68c1b298e_28 : Norm := ⟨"各级人民政府", "根据实际需要，将宗教活动场所建设纳入土地利用总体规划和城乡规划", .require⟩
theorem cases_4bc68c1b298e_28 : Cases norm_4bc68c1b298e_28 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　宗教教职人员应当由宗教团体按照全国性宗教团体制定的办法认定，并报县级以上宗教事务部门备案。 -/
def norm_4bc68c1b298e_44 : Norm := ⟨"宗教教职人员", "由宗教团体按照全国性宗教团体制定的办法认定，并报县级以上宗教事务部门备案", .require⟩
theorem cases_4bc68c1b298e_44 : Cases norm_4bc68c1b298e_44 .aligned .opposed := obligation _ _

/- 《甘肃省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d106b1c4a
-/
/- 原文节选　第四条　县级以上人民政府应当将人民防空建设纳入国民经济和社会发展规划，纳入城市建设总体规划。 -/
def norm_02d3bc83e797_4 : Norm := ⟨"县级以上人民政府", "将人民防空建设纳入国民经济和社会发展规划，纳入城市建设总体规划", .require⟩
theorem cases_02d3bc83e797_4 : Cases norm_02d3bc83e797_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　各级人民政府应当采取多种形式加强人民防空知识宣传教育，增强公民国防观念和防空意识，使公民掌握人民防空的基本知识和技能。 -/
def norm_02d3bc83e797_5 : Norm := ⟨"各级人民政府", "采取多种形式加强人民防空知识宣传教育，增强公民国防观念和防空意识，使公民掌握人民防空的基本知识和技能", .require⟩
theorem cases_02d3bc83e797_5 : Cases norm_02d3bc83e797_5 .aligned .opposed := obligation _ _

/- 原文节选　第十条　人民防空重点城市的人民政府和同级军事机关应当根据国家规定的城市防护类别和标准，在本行政区域内确定防护重点和重要经济目标，实行分类防护，制定战时防护隐蔽措施和应急抢修方案。 -/
def norm_02d3bc83e797_10 : Norm := ⟨"人民防空重点城市的人民政府和同级军事机关", "根据国家规定的城市防护类别和标准，在本行政区域内确定防护重点和重要经济目标，实行分类防护，制定战时防护隐蔽措施和应急抢修方案", .require⟩
theorem cases_02d3bc83e797_10 : Cases norm_02d3bc83e797_10 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级以上人民政府应当保证人民防空工程战时和平时用地。 -/
def norm_02d3bc83e797_18 : Norm := ⟨"县级以上人民政府", "保证人民防空工程战时和平时用地", .require⟩
theorem cases_02d3bc83e797_18 : Cases norm_02d3bc83e797_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级以上人民政府应当将人民防空信息化建设纳入政府信息化建设总体规划。 -/
def norm_02d3bc83e797_23 : Norm := ⟨"县级以上人民政府", "将人民防空信息化建设纳入政府信息化建设总体规划", .require⟩
theorem cases_02d3bc83e797_23 : Cases norm_02d3bc83e797_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　任何单位和个人不得擅自拆除人民防空通信、警报设施、设备，因城市建设或者其他原因需要拆除、更新、改造、迁移的，须经市以上人民防空主管部门批准，并由拆除单位承担全部费用。 -/
def norm_02d3bc83e797_26 : Norm := ⟨"任何单位和个人", "擅自拆除人民防空通信、警报设施、设备，因城市建设或者其他原因需要拆除、更新、改造、迁移的，须经市以上人民防空主管部门批准，并由拆除单位承担全部费用", .forbid⟩
theorem cases_02d3bc83e797_26 : Cases norm_02d3bc83e797_26 .opposed .aligned := prohibition _ _

/- 原文节选　第二十八条　县级以上人民政府应当根据城市人民防空疏散计划，预定疏散地区，加强疏散地域建设，组织有关部门和单位，为战时城市疏散人口的安置和物资储运、供应做必要的准备。 -/
def norm_02d3bc83e797_28 : Norm := ⟨"县级以上人民政府", "根据城市人民防空疏散计划，预定疏散地区，加强疏散地域建设，组织有关部门和单位，为战时城市疏散人口的安置和物资储运、供应做必要的准备", .require⟩
theorem cases_02d3bc83e797_28 : Cases norm_02d3bc83e797_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　各级教育行政主管部门和各类学校应当安排人民防空教育内容，制定教育计划，并负责组织实施。 -/
def norm_02d3bc83e797_32 : Norm := ⟨"各级教育行政主管部门和各类学校", "安排人民防空教育内容，制定教育计划，并负责组织实施", .require⟩
theorem cases_02d3bc83e797_32 : Cases norm_02d3bc83e797_32 .aligned .opposed := obligation _ _

/- 《甘肃省实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184644bb0095a64
-/
/- 原文节选　第三条　县级以上人民政府应当将体育事业纳入国民经济和社会发展规划。 -/
def norm_a6347e270ec6_3 : Norm := ⟨"县级以上人民政府", "将体育事业纳入国民经济和社会发展规划", .require⟩
theorem cases_a6347e270ec6_3 : Cases norm_a6347e270ec6_3 .aligned .opposed := obligation _ _

/- 原文节选　第五条　各级人民政府应当组织力量挖掘、整理、保护、推广和创新具有本省特色的民族、民间、民俗传统体育项目。 -/
def norm_a6347e270ec6_5 : Norm := ⟨"各级人民政府", "组织力量挖掘、整理、保护、推广和创新具有本省特色的民族、民间、民俗传统体育项目", .require⟩
theorem cases_a6347e270ec6_5 : Cases norm_a6347e270ec6_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　各级人民政府应当支持体育科学研究和技术创新，培养体育科技人才，积极推广科研成果，提高体育科学技术水平。 -/
def norm_a6347e270ec6_6 : Norm := ⟨"各级人民政府", "支持体育科学研究和技术创新，培养体育科技人才，积极推广科研成果，提高体育科学技术水平", .require⟩
theorem cases_a6347e270ec6_6 : Cases norm_a6347e270ec6_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　各级人民政府应当结合本地体育事业发展的需要，积极开展对外体育交流与合作。 -/
def norm_a6347e270ec6_7 : Norm := ⟨"各级人民政府", "结合本地体育事业发展的需要，积极开展对外体育交流与合作", .require⟩
theorem cases_a6347e270ec6_7 : Cases norm_a6347e270ec6_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　各级各类体育组织应当建立健全规章制度，依照法律法规和章程开展体育活动，推动体育事业发展。 -/
def norm_a6347e270ec6_9 : Norm := ⟨"各级各类体育组织", "建立健全规章制度，依照法律法规和章程开展体育活动，推动体育事业发展", .require⟩
theorem cases_a6347e270ec6_9 : Cases norm_a6347e270ec6_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县级以上人民政府应当加强对全民健身工作的领导，构建全民健身公共服务体系，鼓励和支持公民参加健身活动，促进全民健身与全民健康深度融合。 -/
def norm_a6347e270ec6_11 : Norm := ⟨"县级以上人民政府", "加强对全民健身工作的领导，构建全民健身公共服务体系，鼓励和支持公民参加健身活动，促进全民健身与全民健康深度融合", .require⟩
theorem cases_a6347e270ec6_11 : Cases norm_a6347e270ec6_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级以上人民政府应当根据本地区的实际情况制定本行政区域的全民健身实施计划，建立健全全民健身工作协调机制。 -/
def norm_a6347e270ec6_12 : Norm := ⟨"县级以上人民政府", "根据本地区的实际情况制定本行政区域的全民健身实施计划，建立健全全民健身工作协调机制", .require⟩
theorem cases_a6347e270ec6_12 : Cases norm_a6347e270ec6_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级以上人民政府体育行政部门应当将社会体育指导员工作纳入体育工作规划，依法对社会体育指导员工作进行管理、指导、监督。 -/
def norm_a6347e270ec6_13 : Norm := ⟨"县级以上人民政府体育行政部门", "将社会体育指导员工作纳入体育工作规划，依法对社会体育指导员工作进行管理、指导、监督", .require⟩
theorem cases_a6347e270ec6_13 : Cases norm_a6347e270ec6_13 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　各级人民政府应当采取措施，为未成年人、妇女、老年人、残疾人安全参加全民健身活动提供便利和保障。 -/
def norm_a6347e270ec6_17 : Norm := ⟨"各级人民政府", "采取措施，为未成年人、妇女、老年人、残疾人安全参加全民健身活动提供便利和保障", .require⟩
theorem cases_a6347e270ec6_17 : Cases norm_a6347e270ec6_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　学校应当开展适合学生特点的多种形式的体育活动，执行国务院《学校体育工作条例》，推行国家体育锻炼标准和学生体育合格标准。 -/
def norm_a6347e270ec6_18 : Norm := ⟨"学校", "开展适合学生特点的多种形式的体育活动，执行国务院《学校体育工作条例》，推行国家体育锻炼标准和学生体育合格标准", .require⟩
theorem cases_a6347e270ec6_18 : Cases norm_a6347e270ec6_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　学校应当按照国家有关规定开设体育课，并将体育课列为考核学生学业成绩的科目。 -/
def norm_a6347e270ec6_19 : Norm := ⟨"学校", "按照国家有关规定开设体育课，并将体育课列为考核学生学业成绩的科目", .require⟩
theorem cases_a6347e270ec6_19 : Cases norm_a6347e270ec6_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　学校应当扶持和发展体育传统特色项目。 -/
def norm_a6347e270ec6_20 : Norm := ⟨"学校", "扶持和发展体育传统特色项目", .require⟩
theorem cases_a6347e270ec6_20 : Cases norm_a6347e270ec6_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　教育行政部门和学校应当按照教学需要和国家有关规定，配足合格的体育教师，保障体育教师享受与其他学科教师同等待遇。 -/
def norm_a6347e270ec6_21 : Norm := ⟨"教育行政部门和学校", "按照教学需要和国家有关规定，配足合格的体育教师，保障体育教师享受与其他学科教师同等待遇", .require⟩
theorem cases_a6347e270ec6_21 : Cases norm_a6347e270ec6_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　各级人民政府应当支持教育行政部门和学校按照国家有关标准，配置体育场地、器材和设施，并定期进行检查、维护，适时予以更新。 -/
def norm_a6347e270ec6_22 : Norm := ⟨"各级人民政府", "支持教育行政部门和学校按照国家有关标准，配置体育场地、器材和设施，并定期进行检查、维护，适时予以更新", .require⟩
theorem cases_a6347e270ec6_22 : Cases norm_a6347e270ec6_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　学校应当建立体育活动安全制度，制定突发事件应急预案，加强对体育教师的安全知识和技能培训，加强对学生安全意识教育。 -/
def norm_a6347e270ec6_23 : Norm := ⟨"学校", "建立体育活动安全制度，制定突发事件应急预案，加强对体育教师的安全知识和技能培训，加强对学生安全意识教育", .require⟩
theorem cases_a6347e270ec6_23 : Cases norm_a6347e270ec6_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　各级人民政府应当根据各自优势发展竞技体育项目，鼓励行业、企业事业单位、高等院校、社会团体组建高水平运动队。 -/
def norm_a6347e270ec6_24 : Norm := ⟨"各级人民政府", "根据各自优势发展竞技体育项目，鼓励行业、企业事业单位、高等院校、社会团体组建高水平运动队", .require⟩
theorem cases_a6347e270ec6_24 : Cases norm_a6347e270ec6_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县级以上人民政府应当建立体育、发展和改革、财政、住房和城乡建设、文化和旅游、统计等多部门合作的体育产业发展工作协调机制，共同推进体育产业高质量发展。 -/
def norm_a6347e270ec6_30 : Norm := ⟨"县级以上人民政府", "建立体育、发展和改革、财政、住房和城乡建设、文化和旅游、统计等多部门合作的体育产业发展工作协调机制，共同推进体育产业高质量发展", .require⟩
theorem cases_a6347e270ec6_30 : Cases norm_a6347e270ec6_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　县级以上人民政府应当将体育事业经费列入本级财政预算，建立与国民经济和社会发展相适应的投入机制。 -/
def norm_a6347e270ec6_33 : Norm := ⟨"县级以上人民政府", "将体育事业经费列入本级财政预算，建立与国民经济和社会发展相适应的投入机制", .require⟩
theorem cases_a6347e270ec6_33 : Cases norm_a6347e270ec6_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　县级以上人民政府应当按照国家有关规定，根据本行政区域经济社会发展水平、人口结构、环境条件以及体育事业发展需要，统筹兼顾，优化配置各级各类体育场地设施，优先保障全民健身体育场地设施的建设和配置。 -/
def norm_a6347e270ec6_36 : Norm := ⟨"县级以上人民政府", "按照国家有关规定，根据本行政区域经济社会发展水平、人口结构、环境条件以及体育事业发展需要，统筹兼顾，优化配置各级各类体育场地设施，优先保障全民健身体育场地设施的建设和配置", .require⟩
theorem cases_a6347e270ec6_36 : Cases norm_a6347e270ec6_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　县级以上人民政府应当按照国家有关规定，规划、建设公共体育场地设施。 -/
def norm_a6347e270ec6_37 : Norm := ⟨"县级以上人民政府", "按照国家有关规定，规划、建设公共体育场地设施", .require⟩
theorem cases_a6347e270ec6_37 : Cases norm_a6347e270ec6_37 .aligned .opposed := obligation _ _

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d6b009d72fe
-/
/- 原文节选　第八条　代表应当按时出席本级人民代表大会会议。 -/
def norm_261e897a005c_8 : Norm := ⟨"代表", "按时出席本级人民代表大会会议", .require⟩
theorem cases_261e897a005c_8 : Cases norm_261e897a005c_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县级以上人民代表大会常务委员会应当拓展常委会组成人员联系代表、代表联系人民群众机制。 -/
def norm_261e897a005c_22 : Norm := ⟨"县级以上人民代表大会常务委员会", "拓展常委会组成人员联系代表、代表联系人民群众机制", .require⟩
theorem cases_261e897a005c_22 : Cases norm_261e897a005c_22 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　县级以上人民代表大会常务委员会应当加强代表履职信息化建设，完善信息化平台功能，为代表依法履职和学习培训提供便利和服务。 -/
def norm_261e897a005c_35 : Norm := ⟨"县级以上人民代表大会常务委员会", "加强代表履职信息化建设，完善信息化平台功能，为代表依法履职和学习培训提供便利和服务", .require⟩
theorem cases_261e897a005c_35 : Cases norm_261e897a005c_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　代表应当坚定政治立场，履行政治责任，加强思想作风建设，自觉接受监督，自觉维护代表形象。 -/
def norm_261e897a005c_36 : Norm := ⟨"代表", "坚定政治立场，履行政治责任，加强思想作风建设，自觉接受监督，自觉维护代表形象", .require⟩
theorem cases_261e897a005c_36 : Cases norm_261e897a005c_36 .aligned .opposed := obligation _ _

/- 《甘肃省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b503e576e5583
-/
/- 原文节选　第八条　常务委员会应当制定年度监督工作计划，加强工作统筹，增强监督工作的针对性、协调性、实效性。 -/
def norm_e774851a4655_8 : Norm := ⟨"常务委员会", "制定年度监督工作计划，加强工作统筹，增强监督工作的针对性、协调性、实效性", .require⟩
theorem cases_e774851a4655_8 : Cases norm_e774851a4655_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　常务委员会应当运用现代信息技术开展监督工作，依托人大监督数字化应用系统，推进数据互联，健全信息共享机制，提高监督工作数字化、智能化水平。 -/
def norm_e774851a4655_9 : Norm := ⟨"常务委员会", "运用现代信息技术开展监督工作，依托人大监督数字化应用系统，推进数据互联，健全信息共享机制，提高监督工作数字化、智能化水平", .require⟩
theorem cases_e774851a4655_9 : Cases norm_e774851a4655_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级以上人民政府应当在每年六月至九月期间，将上一年度的本级决算草案提请本级人民代表大会常务委员会审查和批准。 -/
def norm_e774851a4655_23 : Norm := ⟨"县级以上人民政府", "在每年六月至九月期间，将上一年度的本级决算草案提请本级人民代表大会常务委员会审查和批准", .require⟩
theorem cases_e774851a4655_23 : Cases norm_e774851a4655_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　县级以上人民政府应当在每年六月至九月期间，向本级人民代表大会常务委员会报告本年度上一阶段国民经济和社会发展计划、预算的执行情况。 -/
def norm_e774851a4655_26 : Norm := ⟨"县级以上人民政府", "在每年六月至九月期间，向本级人民代表大会常务委员会报告本年度上一阶段国民经济和社会发展计划、预算的执行情况", .require⟩
theorem cases_e774851a4655_26 : Cases norm_e774851a4655_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　常务委员会应当对国有资产管理情况进行监督，建立健全国有资产管理情况报告制度。 -/
def norm_e774851a4655_30 : Norm := ⟨"常务委员会", "对国有资产管理情况进行监督，建立健全国有资产管理情况报告制度", .require⟩
theorem cases_e774851a4655_30 : Cases norm_e774851a4655_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　常务委员会应当对政府债务进行监督，建立健全政府债务管理情况报告制度。 -/
def norm_e774851a4655_31 : Norm := ⟨"常务委员会", "对政府债务进行监督，建立健全政府债务管理情况报告制度", .require⟩
theorem cases_e774851a4655_31 : Cases norm_e774851a4655_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　常务委员会应当对金融工作进行监督，建立健全金融工作情况报告制度。 -/
def norm_e774851a4655_32 : Norm := ⟨"常务委员会", "对金融工作进行监督，建立健全金融工作情况报告制度", .require⟩
theorem cases_e774851a4655_32 : Cases norm_e774851a4655_32 .aligned .opposed := obligation _ _

/- 原文节选　第五十六条　常务委员会应当每年听取和审议备案审查工作情况报告。 -/
def norm_e774851a4655_56 : Norm := ⟨"常务委员会", "每年听取和审议备案审查工作情况报告", .require⟩
theorem cases_e774851a4655_56 : Cases norm_e774851a4655_56 .aligned .opposed := obligation _ _

/- 原文节选　第七十三条　调查委员会成员应当不少于五人。 -/
def norm_e774851a4655_73 : Norm := ⟨"调查委员会成员", "不少于五人", .require⟩
theorem cases_e774851a4655_73 : Cases norm_e774851a4655_73 .aligned .opposed := obligation _ _

/- 原文节选　第七十四条　调查委员会应当根据调查事项制定工作方案。 -/
def norm_e774851a4655_74 : Norm := ⟨"调查委员会", "根据调查事项制定工作方案", .require⟩
theorem cases_e774851a4655_74 : Cases norm_e774851a4655_74 .aligned .opposed := obligation _ _

/- 原文节选　第七十五条　调查委员会应当在调查结束后向常务委员会提出调查报告。 -/
def norm_e774851a4655_75 : Norm := ⟨"调查委员会", "在调查结束后向常务委员会提出调查报告", .require⟩
theorem cases_e774851a4655_75 : Cases norm_e774851a4655_75 .aligned .opposed := obligation _ _

/- 《甘肃省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de106506c2ae6
-/
/- 原文节选　第三条　各级人民政府应当采取措施，全面规划，严格管理，保护、开发土地资源，落实土地用途管制制度，节约集约用地，对耕地实行特殊保护，制止非法占用土地行为。 -/
def norm_b31370d62281_3 : Norm := ⟨"各级人民政府", "采取措施，全面规划，严格管理，保护、开发土地资源，落实土地用途管制制度，节约集约用地，对耕地实行特殊保护，制止非法占用土地行为", .require⟩
theorem cases_b31370d62281_3 : Cases norm_b31370d62281_3 .aligned .opposed := obligation _ _

/- 原文节选　第八条　各级人民政府应当加强土地利用计划管理，依据国民经济和社会发展计划、国家产业政策、国土空间规划，并结合本行政区域土地利用及其管理的实际情况，合理确定年度新增建设用地计划、农用地转用计划和补充耕地计划。 -/
def norm_b31370d62281_8 : Norm := ⟨"各级人民政府", "加强土地利用计划管理，依据国民经济和社会发展计划、国家产业政策、国土空间规划，并结合本行政区域土地利用及其管理的实际情况，合理确定年度新增建设用地计划、农用地转用计划和补充耕地计划", .require⟩
theorem cases_b31370d62281_8 : Cases norm_b31370d62281_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县级以上人民政府自然资源主管部门应当会同同级有关部门按照国家有关规定进行土地调查，并依据国家规定的程序和要求向社会公布土地调查成果。 -/
def norm_b31370d62281_9 : Norm := ⟨"县级以上人民政府自然资源主管部门", "会同同级有关部门按照国家有关规定进行土地调查，并依据国家规定的程序和要求向社会公布土地调查成果", .require⟩
theorem cases_b31370d62281_9 : Cases norm_b31370d62281_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上人民政府统计机构和自然资源主管部门应当依法进行土地统计调查，定期发布土地统计资料。 -/
def norm_b31370d62281_10 : Norm := ⟨"县级以上人民政府统计机构和自然资源主管部门", "依法进行土地统计调查，定期发布土地统计资料", .require⟩
theorem cases_b31370d62281_10 : Cases norm_b31370d62281_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县级以上人民政府自然资源主管部门应当依托国土空间基础信息平台，实行土地管理全流程信息化管理，对土地利用状况进行动态监测，依法公开土地管理信息。 -/
def norm_b31370d62281_11 : Norm := ⟨"县级以上人民政府自然资源主管部门", "依托国土空间基础信息平台，实行土地管理全流程信息化管理，对土地利用状况进行动态监测，依法公开土地管理信息", .require⟩
theorem cases_b31370d62281_11 : Cases norm_b31370d62281_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　各级人民政府应当严格执行国土空间规划，有计划地组织实施国土综合整治，确保本行政区域耕地布局稳定、数量不减少、质量不降低。 -/
def norm_b31370d62281_12 : Norm := ⟨"各级人民政府", "严格执行国土空间规划，有计划地组织实施国土综合整治，确保本行政区域耕地布局稳定、数量不减少、质量不降低", .require⟩
theorem cases_b31370d62281_12 : Cases norm_b31370d62281_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　乡（镇）人民政府应当将永久基本农田的位置、范围向社会公告，并设立保护标志。 -/
def norm_b31370d62281_14 : Norm := ⟨"乡（镇）人民政府", "将永久基本农田的位置、范围向社会公告，并设立保护标志", .require⟩
theorem cases_b31370d62281_14 : Cases norm_b31370d62281_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级以上人民政府应当与下一级人民政府签订永久基本农田保护责任书。 -/
def norm_b31370d62281_15 : Norm := ⟨"县级以上人民政府", "与下一级人民政府签订永久基本农田保护责任书", .require⟩
theorem cases_b31370d62281_15 : Cases norm_b31370d62281_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级以上人民政府应当安排资金，用于永久基本农田保护，有计划地改良土壤，防止沙化、盐渍化和水土流失，提高耕地质量。 -/
def norm_b31370d62281_16 : Norm := ⟨"县级以上人民政府", "安排资金，用于永久基本农田保护，有计划地改良土壤，防止沙化、盐渍化和水土流失，提高耕地质量", .require⟩
theorem cases_b31370d62281_16 : Cases norm_b31370d62281_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　各级人民政府应当采取措施制止耕地非农化、防止耕地非粮化。 -/
def norm_b31370d62281_20 : Norm := ⟨"各级人民政府", "采取措施制止耕地非农化、防止耕地非粮化", .require⟩
theorem cases_b31370d62281_20 : Cases norm_b31370d62281_20 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　县级以上人民政府及其自然资源主管部门应当建立健全土地监督检查和行政执法机制，完善行政执法质量评查、目标责任、绩效考核、执法监督、行政问责等制度，加强土地监督检查。 -/
def norm_b31370d62281_39 : Norm := ⟨"县级以上人民政府及其自然资源主管部门", "建立健全土地监督检查和行政执法机制，完善行政执法质量评查、目标责任、绩效考核、执法监督、行政问责等制度，加强土地监督检查", .require⟩
theorem cases_b31370d62281_39 : Cases norm_b31370d62281_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　自然资源主管部门应当建立健全土地管理监督检查工作报告制度，向本级人民政府和上级自然资源主管部门报告土地管理专项监督检查、重大复杂或者疑难土地违法案件查处、开展日常土地管理监督检查等情况。 -/
def norm_b31370d62281_43 : Norm := ⟨"自然资源主管部门", "建立健全土地管理监督检查工作报告制度，向本级人民政府和上级自然资源主管部门报告土地管理专项监督检查、重大复杂或者疑难土地违法案件查处、开展日常土地管理监督检查等情况", .require⟩
theorem cases_b31370d62281_43 : Cases norm_b31370d62281_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　自然资源主管部门应当会同有关部门建立信用监管、动态巡查等机制，加强对建设用地供应交易和供后开发利用的监管。 -/
def norm_b31370d62281_44 : Norm := ⟨"自然资源主管部门", "会同有关部门建立信用监管、动态巡查等机制，加强对建设用地供应交易和供后开发利用的监管", .require⟩
theorem cases_b31370d62281_44 : Cases norm_b31370d62281_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　省人民政府应当将土地利用年度计划的执行情况列为国民经济和社会发展计划执行情况的内容，向同级人民代表大会报告。 -/
def norm_b31370d62281_45 : Norm := ⟨"省人民政府", "将土地利用年度计划的执行情况列为国民经济和社会发展计划执行情况的内容，向同级人民代表大会报告", .require⟩
theorem cases_b31370d62281_45 : Cases norm_b31370d62281_45 .aligned .opposed := obligation _ _

/- 《甘肃省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcca64a153a10
-/
/- 原文节选　第十六条　居民委员会和居务监督委员会应当建立居务档案。 -/
def norm_2a0cb65e55dd_16 : Norm := ⟨"居民委员会和居务监督委员会", "建立居务档案", .require⟩
theorem cases_2a0cb65e55dd_16 : Cases norm_2a0cb65e55dd_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县级以上人民政府应当统筹推进智慧社区的基础设施和服务平台建设，加强现代信息技术在社区治理和社区服务中的综合应用。 -/
def norm_2a0cb65e55dd_20 : Norm := ⟨"县级以上人民政府", "统筹推进智慧社区的基础设施和服务平台建设，加强现代信息技术在社区治理和社区服务中的综合应用", .require⟩
theorem cases_2a0cb65e55dd_20 : Cases norm_2a0cb65e55dd_20 .aligned .opposed := obligation _ _

end LocalLaw.Duty
