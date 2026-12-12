import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《广东省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca70bfdb90f7a
-/
/- 原文节选　第九条　县级以上人民政府应当将森林防火基础设施建设纳入国民经济和社会发展规划，将森林火灾预防、扑救和基础保障等经费纳入本级财政预算。 -/
def norm_c93d9065b1c4_9 : Norm := ⟨"县级以上人民政府", "将森林防火基础设施建设纳入国民经济和社会发展规划，将森林火灾预防、扑救和基础保障等经费纳入本级财政预算", .require⟩
theorem cases_c93d9065b1c4_9 : Cases norm_c93d9065b1c4_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上人民政府应当支持森林防火科学研究，推广运用先进的科学技术。 -/
def norm_c93d9065b1c4_10 : Norm := ⟨"县级以上人民政府", "支持森林防火科学研究，推广运用先进的科学技术", .require⟩
theorem cases_c93d9065b1c4_10 : Cases norm_c93d9065b1c4_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县级以上人民政府有关部门应当为所属的森林火灾扑救人员购买人身意外伤害保险。 -/
def norm_c93d9065b1c4_11 : Norm := ⟨"县级以上人民政府有关部门", "为所属的森林火灾扑救人员购买人身意外伤害保险", .require⟩
theorem cases_c93d9065b1c4_11 : Cases norm_c93d9065b1c4_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级以上人民政府林业主管部门应当根据上一级森林防火规划，结合本地实际，组织编制本行政区域的森林防火规划，报本级人民政府批准后组织实施。 -/
def norm_c93d9065b1c4_13 : Norm := ⟨"县级以上人民政府林业主管部门", "根据上一级森林防火规划，结合本地实际，组织编制本行政区域的森林防火规划，报本级人民政府批准后组织实施", .require⟩
theorem cases_c93d9065b1c4_13 : Cases norm_c93d9065b1c4_13 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　县级以上人民政府应当根据本行政区域内森林资源分布状况和森林火灾发生规律，将林地及距离林地边缘不少于三十米的范围划定为森林防火区，并向社会公布。 -/
def norm_c93d9065b1c4_17 : Norm := ⟨"县级以上人民政府", "根据本行政区域内森林资源分布状况和森林火灾发生规律，将林地及距离林地边缘不少于三十米的范围划定为森林防火区，并向社会公布", .require⟩
theorem cases_c93d9065b1c4_17 : Cases norm_c93d9065b1c4_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　省人民政府应当加强航空护林工作，完善航空护林基础设施建设。 -/
def norm_c93d9065b1c4_21 : Norm := ⟨"省人民政府", "加强航空护林工作，完善航空护林基础设施建设", .require⟩
theorem cases_c93d9065b1c4_21 : Cases norm_c93d9065b1c4_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县级以上人民政府应当根据实际需要，建立专业森林消防队伍。 -/
def norm_c93d9065b1c4_22 : Norm := ⟨"县级以上人民政府", "根据实际需要，建立专业森林消防队伍", .require⟩
theorem cases_c93d9065b1c4_22 : Cases norm_c93d9065b1c4_22 .aligned .opposed := obligation _ _

/- 《广东省母婴保健管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f6b701878cdec8e971bd
-/
/- 原文节选　第三条　县级以上人民政府应当加强对母婴保健工作的领导，将母婴保健工作纳入本级国民经济和社会发展计划，所需经费列入本级财政预算，对欠发达地区的母婴保健工作给予扶持。 -/
def norm_fadcd7aa31ed_3 : Norm := ⟨"县级以上人民政府", "加强对母婴保健工作的领导，将母婴保健工作纳入本级国民经济和社会发展计划，所需经费列入本级财政预算，对欠发达地区的母婴保健工作给予扶持", .require⟩
theorem cases_fadcd7aa31ed_3 : Cases norm_fadcd7aa31ed_3 .aligned .opposed := obligation _ _

/- 原文节选　第五条　各级人民政府和有关部门应当开展多种形式的宣传教育，普及母婴保健知识，推广先进、实用的母婴保健技术，推动形成全社会共同参与支持母婴保健工作、关爱孕产妇婴儿健康的良好氛围。 -/
def norm_fadcd7aa31ed_5 : Norm := ⟨"各级人民政府和有关部门", "开展多种形式的宣传教育，普及母婴保健知识，推广先进、实用的母婴保健技术，推动形成全社会共同参与支持母婴保健工作、关爱孕产妇婴儿健康的良好氛围", .require⟩
theorem cases_fadcd7aa31ed_5 : Cases norm_fadcd7aa31ed_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　各级人民政府和有关部门应当加强婚前孕前医学检查的宣传、引导和服务保障工作。 -/
def norm_fadcd7aa31ed_6 : Norm := ⟨"各级人民政府和有关部门", "加强婚前孕前医学检查的宣传、引导和服务保障工作", .require⟩
theorem cases_fadcd7aa31ed_6 : Cases norm_fadcd7aa31ed_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　医疗卫生机构应当将孕产期心理保健知识纳入孕产期保健科普宣传教育内容，根据需要开展心理咨询、评估和指导，提高孕产妇及其家庭成员的心理健康保健意识。 -/
def norm_fadcd7aa31ed_8 : Norm := ⟨"医疗卫生机构", "将孕产期心理保健知识纳入孕产期保健科普宣传教育内容，根据需要开展心理咨询、评估和指导，提高孕产妇及其家庭成员的心理健康保健意识", .require⟩
theorem cases_fadcd7aa31ed_8 : Cases norm_fadcd7aa31ed_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　医疗卫生机构应当为孕早期或者初次产前检查的孕产妇提供艾滋病、梅毒、乙肝检测和咨询服务，对检测阳性的孕产妇及其所生婴儿进行相应干预治疗，预防艾滋病、梅毒、乙肝母婴传播。 -/
def norm_fadcd7aa31ed_9 : Norm := ⟨"医疗卫生机构", "为孕早期或者初次产前检查的孕产妇提供艾滋病、梅毒、乙肝检测和咨询服务，对检测阳性的孕产妇及其所生婴儿进行相应干预治疗，预防艾滋病、梅毒、乙肝母婴传播", .require⟩
theorem cases_fadcd7aa31ed_9 : Cases norm_fadcd7aa31ed_9 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　医疗卫生机构应当按照规定进行新生儿访视，为新生儿生长发育、哺乳和护理提供医疗保健服务，建立健康档案，定期对其进行健康检查，按照规定的程序和项目对婴儿进行预防接种。 -/
def norm_fadcd7aa31ed_14 : Norm := ⟨"医疗卫生机构", "按照规定进行新生儿访视，为新生儿生长发育、哺乳和护理提供医疗保健服务，建立健康档案，定期对其进行健康检查，按照规定的程序和项目对婴儿进行预防接种", .require⟩
theorem cases_fadcd7aa31ed_14 : Cases norm_fadcd7aa31ed_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　医疗卫生机构应当完善出生医学证明管理制度，按照国家和省的有关规定，为新生儿签发国家统一制发的出生医学证明。 -/
def norm_fadcd7aa31ed_16 : Norm := ⟨"医疗卫生机构", "完善出生医学证明管理制度，按照国家和省的有关规定，为新生儿签发国家统一制发的出生医学证明", .require⟩
theorem cases_fadcd7aa31ed_16 : Cases norm_fadcd7aa31ed_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　医疗卫生机构应当规范不孕不育诊治服务和人类辅助生殖技术应用，在不育夫妇建立档案、取精取卵、胚胎移植等关键环节进行实人实名核验，保障医疗安全。 -/
def norm_fadcd7aa31ed_17 : Norm := ⟨"医疗卫生机构", "规范不孕不育诊治服务和人类辅助生殖技术应用，在不育夫妇建立档案、取精取卵、胚胎移植等关键环节进行实人实名核验，保障医疗安全", .require⟩
theorem cases_fadcd7aa31ed_17 : Cases norm_fadcd7aa31ed_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县级以上人民政府卫生健康主管部门应当加强对本行政区域内妇幼保健机构及母婴保健技术服务的监督和管理，建立妇幼保健机构绩效考核评价制度。 -/
def norm_fadcd7aa31ed_20 : Norm := ⟨"县级以上人民政府卫生健康主管部门", "加强对本行政区域内妇幼保健机构及母婴保健技术服务的监督和管理，建立妇幼保健机构绩效考核评价制度", .require⟩
theorem cases_fadcd7aa31ed_20 : Cases norm_fadcd7aa31ed_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级以上人民政府卫生健康主管部门应当建立健全孕产妇死亡、婴儿死亡和新生儿出生缺陷监测、报告制度，实行孕产妇死亡、新生儿死亡病例评审制度。 -/
def norm_fadcd7aa31ed_21 : Norm := ⟨"县级以上人民政府卫生健康主管部门", "建立健全孕产妇死亡、婴儿死亡和新生儿出生缺陷监测、报告制度，实行孕产妇死亡、新生儿死亡病例评审制度", .require⟩
theorem cases_fadcd7aa31ed_21 : Cases norm_fadcd7aa31ed_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县级以上人民政府卫生健康主管部门应当加强母婴保健管理执法，保障母婴安全。 -/
def norm_fadcd7aa31ed_22 : Norm := ⟨"县级以上人民政府卫生健康主管部门", "加强母婴保健管理执法，保障母婴安全", .require⟩
theorem cases_fadcd7aa31ed_22 : Cases norm_fadcd7aa31ed_22 .aligned .opposed := obligation _ _

/- 《广东省民用核设施核事故预防和应急管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191550f4b5a0a92
-/
/- 原文节选　第四条　省人民政府应当将核事故预防和应急工作纳入国民经济和社会发展相关规划，保障核事故预防和应急工作所需经费，合理配备工作力量。 -/
def norm_c7da45bb7b2d_4 : Norm := ⟨"省人民政府", "将核事故预防和应急工作纳入国民经济和社会发展相关规划，保障核事故预防和应急工作所需经费，合理配备工作力量", .require⟩
theorem cases_c7da45bb7b2d_4 : Cases norm_c7da45bb7b2d_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　民用核设施营运单位应当按照国家和省的有关规定，负责本单位核事故预防和应急准备工作，承担场内核事故应急响应等职责。 -/
def norm_c7da45bb7b2d_6 : Norm := ⟨"民用核设施营运单位", "按照国家和省的有关规定，负责本单位核事故预防和应急准备工作，承担场内核事故应急响应等职责", .require⟩
theorem cases_c7da45bb7b2d_6 : Cases norm_c7da45bb7b2d_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上人民政府及其有关部门应当结合本地实际，组织开展核安全和核事故应急知识公益宣传教育，普及核安全和核事故应急知识，提高公众防范意识和应对能力。 -/
def norm_c7da45bb7b2d_8 : Norm := ⟨"县级以上人民政府及其有关部门", "结合本地实际，组织开展核安全和核事故应急知识公益宣传教育，普及核安全和核事故应急知识，提高公众防范意识和应对能力", .require⟩
theorem cases_c7da45bb7b2d_8 : Cases norm_c7da45bb7b2d_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　省人民政府应当按照国家有关规定在核动力厂等重要民用核设施周围划定规划限制区，经国务院核安全监督管理部门同意后实施。 -/
def norm_c7da45bb7b2d_10 : Norm := ⟨"省人民政府", "按照国家有关规定在核动力厂等重要民用核设施周围划定规划限制区，经国务院核安全监督管理部门同意后实施", .require⟩
theorem cases_c7da45bb7b2d_10 : Cases norm_c7da45bb7b2d_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　民用核设施营运单位应当对核设施周围环境中所含的放射性核素的种类、浓度以及核设施流出物中的放射性核素总量实施监测，并定期向省人民政府生态环境主管部门报告监测结果。 -/
def norm_c7da45bb7b2d_12 : Norm := ⟨"民用核设施营运单位", "对核设施周围环境中所含的放射性核素的种类、浓度以及核设施流出物中的放射性核素总量实施监测，并定期向省人民政府生态环境主管部门报告监测结果", .require⟩
theorem cases_c7da45bb7b2d_12 : Cases norm_c7da45bb7b2d_12 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　省人民政府核应急管理部门应当统筹核事故应急物资的储备和管理，组织建设核事故应急专用物资储备库。 -/
def norm_c7da45bb7b2d_15 : Norm := ⟨"省人民政府核应急管理部门", "统筹核事故应急物资的储备和管理，组织建设核事故应急专用物资储备库", .require⟩
theorem cases_c7da45bb7b2d_15 : Cases norm_c7da45bb7b2d_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　核动力厂和省人民政府核应急管理部门应当适时组织不同专业和不同规模的核事故应急演习。 -/
def norm_c7da45bb7b2d_17 : Norm := ⟨"核动力厂和省人民政府核应急管理部门", "适时组织不同专业和不同规模的核事故应急演习", .require⟩
theorem cases_c7da45bb7b2d_17 : Cases norm_c7da45bb7b2d_17 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　省级核事故应急协调委员会应当按照核事故应急预案部署，组织协调省人民政府有关部门、地级以上市人民政府、民用核设施营运单位和有关单位实施核事故应急响应行动，做好场外与场内核事故应急救援的衔接。 -/
def norm_c7da45bb7b2d_19 : Norm := ⟨"省级核事故应急协调委员会", "按照核事故应急预案部署，组织协调省人民政府有关部门、地级以上市人民政府、民用核设施营运单位和有关单位实施核事故应急响应行动，做好场外与场内核事故应急救援的衔接", .require⟩
theorem cases_c7da45bb7b2d_19 : Cases norm_c7da45bb7b2d_19 .aligned .opposed := obligation _ _

/- 《广东省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533afc5e13a5f
-/
/- 原文节选　第四条　县级以上人民政府应当加强对气候资源保护和开发利用工作的领导和组织协调，制定气候资源保护和开发利用的政策措施，将气候资源保护和开发利用纳入国民经济和社会发展相关规划，所需经费纳入本级财政预算。 -/
def norm_c97c41010556_4 : Norm := ⟨"县级以上人民政府", "加强对气候资源保护和开发利用工作的领导和组织协调，制定气候资源保护和开发利用的政策措施，将气候资源保护和开发利用纳入国民经济和社会发展相关规划，所需经费纳入本级财政预算", .require⟩
theorem cases_c97c41010556_4 : Cases norm_c97c41010556_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　县级以上人民政府应当制定财政、金融、土地等政策措施，支持公民、法人和其他组织参与气候资源保护和合理开发利用，依法保障其合法权益。 -/
def norm_c97c41010556_6 : Norm := ⟨"县级以上人民政府", "制定财政、金融、土地等政策措施，支持公民、法人和其他组织参与气候资源保护和合理开发利用，依法保障其合法权益", .require⟩
theorem cases_c97c41010556_6 : Cases norm_c97c41010556_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级以上人民政府以及有关部门应当鼓励开展气候资源保护和合理开发利用的科学技术研究，支持利用大数据、人工智能、区块链等新技术提升科研能力，促进相关产品和技术的研发、应用、推广。 -/
def norm_c97c41010556_7 : Norm := ⟨"县级以上人民政府以及有关部门", "鼓励开展气候资源保护和合理开发利用的科学技术研究，支持利用大数据、人工智能、区块链等新技术提升科研能力，促进相关产品和技术的研发、应用、推广", .require⟩
theorem cases_c97c41010556_7 : Cases norm_c97c41010556_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　省气象主管机构和省人民政府标准化行政主管部门应当建立和完善气候资源标准体系，强化标准对气候资源保护和开发利用的技术支撑作用。 -/
def norm_c97c41010556_9 : Norm := ⟨"省气象主管机构和省人民政府标准化行政主管部门", "建立和完善气候资源标准体系，强化标准对气候资源保护和开发利用的技术支撑作用", .require⟩
theorem cases_c97c41010556_9 : Cases norm_c97c41010556_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上人民政府以及有关部门应当采取多种形式，开展气候资源保护和开发利用法律法规以及相关知识的宣传教育，增强社会公众对气候资源保护和合理开发利用的意识。 -/
def norm_c97c41010556_10 : Norm := ⟨"县级以上人民政府以及有关部门", "采取多种形式，开展气候资源保护和开发利用法律法规以及相关知识的宣传教育，增强社会公众对气候资源保护和合理开发利用的意识", .require⟩
theorem cases_c97c41010556_10 : Cases norm_c97c41010556_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县级以上人民政府应当加强气候资源探测基础设施建设，建立和完善气候资源探测站网，保护气候资源探测环境。 -/
def norm_c97c41010556_11 : Norm := ⟨"县级以上人民政府", "加强气候资源探测基础设施建设，建立和完善气候资源探测站网，保护气候资源探测环境", .require⟩
theorem cases_c97c41010556_11 : Cases norm_c97c41010556_11 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　省气象主管机构应当建立和完善气候资源数据库和共享目录，依托省政务大数据中心与政府信息公共服务平台对接，实现信息互联共享。 -/
def norm_c97c41010556_15 : Norm := ⟨"省气象主管机构", "建立和完善气候资源数据库和共享目录，依托省政务大数据中心与政府信息公共服务平台对接，实现信息互联共享", .require⟩
theorem cases_c97c41010556_15 : Cases norm_c97c41010556_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　省气象主管机构应当于每年第一季度向社会公开发布本省上一年度气候公报。 -/
def norm_c97c41010556_16 : Norm := ⟨"省气象主管机构", "于每年第一季度向社会公开发布本省上一年度气候公报", .require⟩
theorem cases_c97c41010556_16 : Cases norm_c97c41010556_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　省气象主管机构应当对本省行政区域内气候资源分布、变化以及可利用情况开展综合调查，对气候承载力、气候风险以及气候资源的有效性、可利用性等进行评估。 -/
def norm_c97c41010556_17 : Norm := ⟨"省气象主管机构", "对本省行政区域内气候资源分布、变化以及可利用情况开展综合调查，对气候承载力、气候风险以及气候资源的有效性、可利用性等进行评估", .require⟩
theorem cases_c97c41010556_17 : Cases norm_c97c41010556_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　省气象主管机构应当会同有关部门根据气候资源调查和评估结果，编制全省气候资源区划，并予以公布。 -/
def norm_c97c41010556_18 : Norm := ⟨"省气象主管机构", "会同有关部门根据气候资源调查和评估结果，编制全省气候资源区划，并予以公布", .require⟩
theorem cases_c97c41010556_18 : Cases norm_c97c41010556_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　省人民政府应当依据省国土空间规划，结合全省气候资源区划，组织编制全省气候资源保护和开发利用规划。 -/
def norm_c97c41010556_19 : Norm := ⟨"省人民政府", "依据省国土空间规划，结合全省气候资源区划，组织编制全省气候资源保护和开发利用规划", .require⟩
theorem cases_c97c41010556_19 : Cases norm_c97c41010556_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　省气象主管机构应当定期分析全省气候资源变化状况，对可能引起气候恶化的大气成分进行监测，组织开展气候变化对水资源、生态环境、气候敏感地区和相关行业的影响评估以及气候资源变化趋势分析，编制气候变化评估报告。 -/
def norm_c97c41010556_20 : Norm := ⟨"省气象主管机构", "定期分析全省气候资源变化状况，对可能引起气候恶化的大气成分进行监测，组织开展气候变化对水资源、生态环境、气候敏感地区和相关行业的影响评估以及气候资源变化趋势分析，编制气候变化评估报告", .require⟩
theorem cases_c97c41010556_20 : Cases norm_c97c41010556_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县级以上人民政府以及有关部门应当采取节能减排、优化能源结构、城乡绿化、鼓励低碳生活等措施，保护气候资源环境。 -/
def norm_c97c41010556_22 : Norm := ⟨"县级以上人民政府以及有关部门", "采取节能减排、优化能源结构、城乡绿化、鼓励低碳生活等措施，保护气候资源环境", .require⟩
theorem cases_c97c41010556_22 : Cases norm_c97c41010556_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级以上人民政府以及有关部门应当加强对高山、湖泊、江河、森林、草地、湿地、海岸等区域的气候资源保护，改善气候条件，优化气候资源环境。 -/
def norm_c97c41010556_23 : Norm := ⟨"县级以上人民政府以及有关部门", "加强对高山、湖泊、江河、森林、草地、湿地、海岸等区域的气候资源保护，改善气候条件，优化气候资源环境", .require⟩
theorem cases_c97c41010556_23 : Cases norm_c97c41010556_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　省气象主管机构应当组织开展本省行政区域内气候资源的监测、分析、预报，提升资源开发利用能力。 -/
def norm_c97c41010556_27 : Norm := ⟨"省气象主管机构", "组织开展本省行政区域内气候资源的监测、分析、预报，提升资源开发利用能力", .require⟩
theorem cases_c97c41010556_27 : Cases norm_c97c41010556_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　县级以上人民政府以及有关部门应当统筹考虑太阳能可利用程度，科学规划、合理布局大型太阳能利用项目。 -/
def norm_c97c41010556_28 : Norm := ⟨"县级以上人民政府以及有关部门", "统筹考虑太阳能可利用程度，科学规划、合理布局大型太阳能利用项目", .require⟩
theorem cases_c97c41010556_28 : Cases norm_c97c41010556_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　县级以上人民政府以及有关部门应当统筹考虑风能可利用程度，科学规划、合理布局大型风能利用项目，促进风能资源规范有序利用，鼓励利用风电功率预报技术，提高风能利用率。 -/
def norm_c97c41010556_29 : Norm := ⟨"县级以上人民政府以及有关部门", "统筹考虑风能可利用程度，科学规划、合理布局大型风能利用项目，促进风能资源规范有序利用，鼓励利用风电功率预报技术，提高风能利用率", .require⟩
theorem cases_c97c41010556_29 : Cases norm_c97c41010556_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　各级人民政府应当加强海绵城市建设，推进雨污分流，支持对雨水的收集和利用，鼓励公共建筑和其他民用建筑配套设计、安装雨水回收利用设施，充分利用降水资源。 -/
def norm_c97c41010556_30 : Norm := ⟨"各级人民政府", "加强海绵城市建设，推进雨污分流，支持对雨水的收集和利用，鼓励公共建筑和其他民用建筑配套设计、安装雨水回收利用设施，充分利用降水资源", .require⟩
theorem cases_c97c41010556_30 : Cases norm_c97c41010556_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　县级以上人民政府应当加强人工影响天气作业单位、作业站点和装备设施建设，组织专家对作业效果进行评估，提高云水资源开发利用能力。 -/
def norm_c97c41010556_31 : Norm := ⟨"县级以上人民政府", "加强人工影响天气作业单位、作业站点和装备设施建设，组织专家对作业效果进行评估，提高云水资源开发利用能力", .require⟩
theorem cases_c97c41010556_31 : Cases norm_c97c41010556_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　县级以上人民政府应当根据气候资源特点，制定扶持政策措施，鼓励合理开发利用云雾景观、物候景观及避暑气候、康养气候等气候资源，发展特色旅游产业。 -/
def norm_c97c41010556_32 : Norm := ⟨"县级以上人民政府", "根据气候资源特点，制定扶持政策措施，鼓励合理开发利用云雾景观、物候景观及避暑气候、康养气候等气候资源，发展特色旅游产业", .require⟩
theorem cases_c97c41010556_32 : Cases norm_c97c41010556_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　县级以上人民政府应当综合考虑气候资源特点，结合气候资源区划，调整农业产业结构，引导合理利用气候资源发展设施农业、特色农业、观光农业等。 -/
def norm_c97c41010556_33 : Norm := ⟨"县级以上人民政府", "综合考虑气候资源特点，结合气候资源区划，调整农业产业结构，引导合理利用气候资源发展设施农业、特色农业、观光农业等", .require⟩
theorem cases_c97c41010556_33 : Cases norm_c97c41010556_33 .aligned .opposed := obligation _ _

/- 《广东省气瓶安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4b00127236d
-/
/- 原文节选　第五条　县级以上人民政府应当的建立协调机制，及时协调、解决气瓶安全监督管理工作中的重大问题。 -/
def norm_77abbe477540_5 : Norm := ⟨"县级以上人民政府", "的建立协调机制，及时协调、解决气瓶安全监督管理工作中的重大问题", .require⟩
theorem cases_77abbe477540_5 : Cases norm_77abbe477540_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　特种设备安全监督管理部门和依法对瓶装气体实施安全监督管理的部门应当加强气瓶安全宣传教育，普及气瓶安全知识，增强社会公众的气瓶安全意识。 -/
def norm_77abbe477540_7 : Norm := ⟨"特种设备安全监督管理部门和依法对瓶装气体实施安全监督管理的部门", "加强气瓶安全宣传教育，普及气瓶安全知识，增强社会公众的气瓶安全意识", .require⟩
theorem cases_77abbe477540_7 : Cases norm_77abbe477540_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　气瓶充装单位应当向特种设备安全监督管理部门办理气瓶使用登记，取得气瓶使用登记证。 -/
def norm_77abbe477540_10 : Norm := ⟨"气瓶充装单位", "向特种设备安全监督管理部门办理气瓶使用登记，取得气瓶使用登记证", .require⟩
theorem cases_77abbe477540_10 : Cases norm_77abbe477540_10 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　气瓶充装单位应当建立气瓶信息登记档案，对在本单位充装的气瓶进行登记，登记内容包括气瓶的品种、制造信息、检验信息和唯一识别编号等信息，并及时更新。 -/
def norm_77abbe477540_14 : Norm := ⟨"气瓶充装单位", "建立气瓶信息登记档案，对在本单位充装的气瓶进行登记，登记内容包括气瓶的品种、制造信息、检验信息和唯一识别编号等信息，并及时更新", .require⟩
theorem cases_77abbe477540_14 : Cases norm_77abbe477540_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　省特种设备安全监督管理部门应当建立并完善气瓶信息数据库，向其他负有气瓶安全监督管理职责的部门开放数据查询权限，依法向社会公众提供免费查询服务。 -/
def norm_77abbe477540_15 : Norm := ⟨"省特种设备安全监督管理部门", "建立并完善气瓶信息数据库，向其他负有气瓶安全监督管理职责的部门开放数据查询权限，依法向社会公众提供免费查询服务", .require⟩
theorem cases_77abbe477540_15 : Cases norm_77abbe477540_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　气瓶充装单位应当按照规定将气瓶登记信息上传至省气瓶信息数据库，并对上传信息的真实性负责。 -/
def norm_77abbe477540_16 : Norm := ⟨"气瓶充装单位", "按照规定将气瓶登记信息上传至省气瓶信息数据库，并对上传信息的真实性负责", .require⟩
theorem cases_77abbe477540_16 : Cases norm_77abbe477540_16 .aligned .opposed := obligation _ _

/- 《广东省水产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4bd27202430
-/
/- 原文节选　第九条　各级人民政府及其有关部门应当开展水产品质量安全知识宣传，引导水产品生产经营者加强质量安全管理和科学防治疫病，提高对水产品质量安全技术规范、渔业投入品安全使用等认识，保障水产品质量安全。 -/
def norm_60ca16bfb4cf_9 : Norm := ⟨"各级人民政府及其有关部门", "开展水产品质量安全知识宣传，引导水产品生产经营者加强质量安全管理和科学防治疫病，提高对水产品质量安全技术规范、渔业投入品安全使用等认识，保障水产品质量安全", .require⟩
theorem cases_60ca16bfb4cf_9 : Cases norm_60ca16bfb4cf_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县级以上人民政府应当科学规划水产养殖区域，加强水产品基地建设，保护和提高水产品产地环境质量，防治产地环境污染，改善水产品的生产条件。 -/
def norm_60ca16bfb4cf_11 : Norm := ⟨"县级以上人民政府", "科学规划水产养殖区域，加强水产品基地建设，保护和提高水产品产地环境质量，防治产地环境污染，改善水产品的生产条件", .require⟩
theorem cases_60ca16bfb4cf_11 : Cases norm_60ca16bfb4cf_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级以上人民政府农业农村行政主管部门应当会同生态环境主管部门建立水产品产地环境安全监测管理制度，对水产品产地环境进行调查、监测和安全评价，对养殖用水进行定期或者不定期的抽样检验。 -/
def norm_60ca16bfb4cf_12 : Norm := ⟨"县级以上人民政府农业农村行政主管部门", "会同生态环境主管部门建立水产品产地环境安全监测管理制度，对水产品产地环境进行调查、监测和安全评价，对养殖用水进行定期或者不定期的抽样检验", .require⟩
theorem cases_60ca16bfb4cf_12 : Cases norm_60ca16bfb4cf_12 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　省人民政府农业农村行政主管部门应当制定保障水产品质量安全的生产技术要求和操作规程。 -/
def norm_60ca16bfb4cf_15 : Norm := ⟨"省人民政府农业农村行政主管部门", "制定保障水产品质量安全的生产技术要求和操作规程", .require⟩
theorem cases_60ca16bfb4cf_15 : Cases norm_60ca16bfb4cf_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　县级以上人民政府农业农村行政主管部门应当加强对水产苗种生产、经营的监督管理。 -/
def norm_60ca16bfb4cf_17 : Norm := ⟨"县级以上人民政府农业农村行政主管部门", "加强对水产苗种生产、经营的监督管理", .require⟩
theorem cases_60ca16bfb4cf_17 : Cases norm_60ca16bfb4cf_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级以上人民政府应当明确水生动物防疫检疫机构，负责水产苗种的产地检疫和水生动物防疫工作。 -/
def norm_60ca16bfb4cf_18 : Norm := ⟨"县级以上人民政府", "明确水生动物防疫检疫机构，负责水产苗种的产地检疫和水生动物防疫工作", .require⟩
theorem cases_60ca16bfb4cf_18 : Cases norm_60ca16bfb4cf_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县级以上农业农村行政主管部门等有关部门应当推进扩大水产品无公害产地规模，鼓励水产品生产者申请无公害农产品等认证标志，指导规范使用认证标志，引导通过网络媒体、专业展会等推广宣传获得认证标志的水产品。 -/
def norm_60ca16bfb4cf_24 : Norm := ⟨"县级以上农业农村行政主管部门等有关部门", "推进扩大水产品无公害产地规模，鼓励水产品生产者申请无公害农产品等认证标志，指导规范使用认证标志，引导通过网络媒体、专业展会等推广宣传获得认证标志的水产品", .require⟩
theorem cases_60ca16bfb4cf_24 : Cases norm_60ca16bfb4cf_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　县级以上人民政府农业农村行政主管部门应当根据本行政区域内水产品质量安全状况制定并组织实施监测计划，对生产中的水产品进行定期或者不定期的抽样检验、质量安全监督抽查和风险监测，指导水产品生产企业和渔民专业合作经济组织开展水产品质量安全检测。 -/
def norm_60ca16bfb4cf_36 : Norm := ⟨"县级以上人民政府农业农村行政主管部门", "根据本行政区域内水产品质量安全状况制定并组织实施监测计划，对生产中的水产品进行定期或者不定期的抽样检验、质量安全监督抽查和风险监测，指导水产品生产企业和渔民专业合作经济组织开展水产品质量安全检测", .require⟩
theorem cases_60ca16bfb4cf_36 : Cases norm_60ca16bfb4cf_36 .aligned .opposed := obligation _ _

/- 《广东省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766aba19407eea
-/
/- 原文节选　第四条　各级人民政府应当加强对水利工程管理的领导，按照分级管理的原则，理顺管理体制，明确责、权、利关系，保障水利工程的安全及正常运行。 -/
def norm_986893156eb5_4 : Norm := ⟨"各级人民政府", "加强对水利工程管理的领导，按照分级管理的原则，理顺管理体制，明确责、权、利关系，保障水利工程的安全及正常运行", .require⟩
theorem cases_986893156eb5_4 : Cases norm_986893156eb5_4 .aligned .opposed := obligation _ _

/- 原文节选　第十条　水利工程管理单位应当建立健全管理制度，严格按照有关规程规范运行管理，接受水行政主管部门的监督，服从政府防汛指挥机构的防洪、抗旱调度，确保水利工程的安全和正常运行。 -/
def norm_986893156eb5_10 : Norm := ⟨"水利工程管理单位", "建立健全管理制度，严格按照有关规程规范运行管理，接受水行政主管部门的监督，服从政府防汛指挥机构的防洪、抗旱调度，确保水利工程的安全和正常运行", .require⟩
theorem cases_986893156eb5_10 : Cases norm_986893156eb5_10 .aligned .opposed := obligation _ _

/- 《广东省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dea92f1d71
-/
/- 原文节选　第五条　县级以上人民政府应当建立健全水土流失预防治理和水土保持监督管理沟通协调机制。 -/
def norm_ffbf3ebc24fb_5 : Norm := ⟨"县级以上人民政府", "建立健全水土流失预防治理和水土保持监督管理沟通协调机制", .require⟩
theorem cases_ffbf3ebc24fb_5 : Cases norm_ffbf3ebc24fb_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　各级人民政府及其有关部门应当采取各种形式开展水土资源保护、水土流失预防治理等水土保持宣传教育工作，普及水土保持科学知识，增强生产建设单位和社会公众的水土保持意识。 -/
def norm_ffbf3ebc24fb_7 : Norm := ⟨"各级人民政府及其有关部门", "采取各种形式开展水土资源保护、水土流失预防治理等水土保持宣传教育工作，普及水土保持科学知识，增强生产建设单位和社会公众的水土保持意识", .require⟩
theorem cases_ffbf3ebc24fb_7 : Cases norm_ffbf3ebc24fb_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　省人民政府水行政主管部门应当根据水土保持工作需要，定期组织开展全省水土流失调查，并公告水土流失面积、侵蚀类型、分布状况和流失强度等调查结果。 -/
def norm_ffbf3ebc24fb_9 : Norm := ⟨"省人民政府水行政主管部门", "根据水土保持工作需要，定期组织开展全省水土流失调查，并公告水土流失面积、侵蚀类型、分布状况和流失强度等调查结果", .require⟩
theorem cases_ffbf3ebc24fb_9 : Cases norm_ffbf3ebc24fb_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上人民政府水行政主管部门应当会同同级人民政府有关部门，根据区域水土保持状况和水土流失调查结果，划定水土流失重点预防区和重点治理区，报本级人民政府批准并予以公告。 -/
def norm_ffbf3ebc24fb_10 : Norm := ⟨"县级以上人民政府水行政主管部门", "会同同级人民政府有关部门，根据区域水土保持状况和水土流失调查结果，划定水土流失重点预防区和重点治理区，报本级人民政府批准并予以公告", .require⟩
theorem cases_ffbf3ebc24fb_10 : Cases norm_ffbf3ebc24fb_10 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　各级人民政府应当按照水土保持规划，采取封育保护、自然修复、植树种草等措施，扩大植被覆盖面积，并加强对生产建设活动的监督管理，预防和减少水土流失。 -/
def norm_ffbf3ebc24fb_13 : Norm := ⟨"各级人民政府", "按照水土保持规划，采取封育保护、自然修复、植树种草等措施，扩大植被覆盖面积，并加强对生产建设活动的监督管理，预防和减少水土流失", .require⟩
theorem cases_ffbf3ebc24fb_13 : Cases norm_ffbf3ebc24fb_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　各级人民政府应当加强水土保持林建设。 -/
def norm_ffbf3ebc24fb_14 : Norm := ⟨"各级人民政府", "加强水土保持林建设", .require⟩
theorem cases_ffbf3ebc24fb_14 : Cases norm_ffbf3ebc24fb_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县级以上人民政府应当根据水土保持规划确定的水土流失防治目标、任务，统筹整合水土保持、农田水利、土地开发整理、农业开发和森林保护等涉及水土保持的各项资金，对崩岗、岩溶区、坡地侵蚀集中区域等水土流失严重的区域进行治理，并明确治理任务和期限。 -/
def norm_ffbf3ebc24fb_24 : Norm := ⟨"县级以上人民政府", "根据水土保持规划确定的水土流失防治目标、任务，统筹整合水土保持、农田水利、土地开发整理、农业开发和森林保护等涉及水土保持的各项资金，对崩岗、岩溶区、坡地侵蚀集中区域等水土流失严重的区域进行治理，并明确治理任务和期限", .require⟩
theorem cases_ffbf3ebc24fb_24 : Cases norm_ffbf3ebc24fb_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级以上人民政府应当统筹安排以小流域为单元的流域综合治理，开展水土流失治理、生态修复、河道整治等工作，采取工程措施、植物措施和保护性耕作等措施进行治理，提高流域蓄水保土能力，保护和改善生态环境。 -/
def norm_ffbf3ebc24fb_25 : Norm := ⟨"县级以上人民政府", "统筹安排以小流域为单元的流域综合治理，开展水土流失治理、生态修复、河道整治等工作，采取工程措施、植物措施和保护性耕作等措施进行治理，提高流域蓄水保土能力，保护和改善生态环境", .require⟩
theorem cases_ffbf3ebc24fb_25 : Cases norm_ffbf3ebc24fb_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县级以上人民政府水行政主管部门应当根据水土保持规划，完善水土保持监测网络，对水土流失进行动态监测。 -/
def norm_ffbf3ebc24fb_30 : Norm := ⟨"县级以上人民政府水行政主管部门", "根据水土保持规划，完善水土保持监测网络，对水土流失进行动态监测", .require⟩
theorem cases_ffbf3ebc24fb_30 : Cases norm_ffbf3ebc24fb_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　各级人民政府及其有关部门应当建立健全举报机制，对举报事项依法进行处理，对举报人信息予以保密。 -/
def norm_ffbf3ebc24fb_37 : Norm := ⟨"各级人民政府及其有关部门", "建立健全举报机制，对举报事项依法进行处理，对举报人信息予以保密", .require⟩
theorem cases_ffbf3ebc24fb_37 : Cases norm_ffbf3ebc24fb_37 .aligned .opposed := obligation _ _

/- 《广东省水文条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851baff1175
-/
/- 原文节选　第五条　省人民政府水行政主管部门应当根据国家水文事业发展规划、流域水文事业发展规划和本省经济社会发展的需要，组织编制省水文事业发展规划，经征求海事、国土资源、环境保护、交通运输、海洋与渔业等有关部门和地级以上市人民政府意见后，报省人民政府批准实施，并报国务院水行政主管部门备案。 -/
def norm_a1b48d54ba55_5 : Norm := ⟨"省人民政府水行政主管部门", "根据国家水文事业发展规划、流域水文事业发展规划和本省经济社会发展的需要，组织编制省水文事业发展规划，经征求海事、国土资源、环境保护、交通运输、海洋与渔业等有关部门和地级以上市人民政府意见后，报省人民政府批准实施，并报国务院水行政主管部门备案", .require⟩
theorem cases_a1b48d54ba55_5 : Cases norm_a1b48d54ba55_5 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　县级以上人民政府应当加强水文监测、水文信息和洪水预警预报等系统建设，增强重点地区、重要城市和地下水超采区的水文测报能力建设，提高应急机动监测能力。 -/
def norm_a1b48d54ba55_14 : Norm := ⟨"县级以上人民政府", "加强水文监测、水文信息和洪水预警预报等系统建设，增强重点地区、重要城市和地下水超采区的水文测报能力建设，提高应急机动监测能力", .require⟩
theorem cases_a1b48d54ba55_14 : Cases norm_a1b48d54ba55_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　省水文机构应当建立与水资源管理要求相适应的水资源监测评价体系。 -/
def norm_a1b48d54ba55_15 : Norm := ⟨"省水文机构", "建立与水资源管理要求相适应的水资源监测评价体系", .require⟩
theorem cases_a1b48d54ba55_15 : Cases norm_a1b48d54ba55_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　省水文机构应当建立健全水文监测应急保障机制，对水污染等突发事件进行水文跟踪监测和调查，并及时将监测、调查情况和处理建议报所在地人民政府水行政主管部门和环境保护部门。 -/
def norm_a1b48d54ba55_16 : Norm := ⟨"省水文机构", "建立健全水文监测应急保障机制，对水污染等突发事件进行水文跟踪监测和调查，并及时将监测、调查情况和处理建议报所在地人民政府水行政主管部门和环境保护部门", .require⟩
theorem cases_a1b48d54ba55_16 : Cases norm_a1b48d54ba55_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县级以上人民政府水行政主管部门应当根据经济社会的发展要求，会同有关部门组织具有水文水资源调查评价相应资质的单位，对本区域的水文水资源进行调查评价。 -/
def norm_a1b48d54ba55_22 : Norm := ⟨"县级以上人民政府水行政主管部门", "根据经济社会的发展要求，会同有关部门组织具有水文水资源调查评价相应资质的单位，对本区域的水文水资源进行调查评价", .require⟩
theorem cases_a1b48d54ba55_22 : Cases norm_a1b48d54ba55_22 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　任何单位和个人不得侵占、毁坏、擅自使用、移动水文监测设施，干扰水文监测。 -/
def norm_a1b48d54ba55_30 : Norm := ⟨"任何单位和个人", "侵占、毁坏、擅自使用、移动水文监测设施，干扰水文监测", .forbid⟩
theorem cases_a1b48d54ba55_30 : Cases norm_a1b48d54ba55_30 .opposed .aligned := prohibition _ _

/- 《广东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210ab6a8d3b46
-/
/- 原文节选　第七条　排放水污染物的企业事业单位和其他生产经营者应当承担水污染防治主体责任，采取有效措施，防止、减少水环境污染和生态破坏，对所造成的损害依法承担责任。 -/
def norm_fa0ffd2b5a0f_7 : Norm := ⟨"排放水污染物的企业事业单位和其他生产经营者", "承担水污染防治主体责任，采取有效措施，防止、减少水环境污染和生态破坏，对所造成的损害依法承担责任", .require⟩
theorem cases_fa0ffd2b5a0f_7 : Cases norm_fa0ffd2b5a0f_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上人民政府应当支持水污染防治的科学技术和装备的研究开发与推广应用，加强饮用水安全保障、流域综合治理与生态修复、城市水环境综合治理、农业农村水污染防治、地下水污染防控、节水技术和装备等方面的科学技术研究、成果转化和推广应用，提高水污染防治的科学技术水平。 -/
def norm_fa0ffd2b5a0f_8 : Norm := ⟨"县级以上人民政府", "支持水污染防治的科学技术和装备的研究开发与推广应用，加强饮用水安全保障、流域综合治理与生态修复、城市水环境综合治理、农业农村水污染防治、地下水污染防控、节水技术和装备等方面的科学技术研究、成果转化和推广应用，提高水污染防治的科学技术水平", .require⟩
theorem cases_fa0ffd2b5a0f_8 : Cases norm_fa0ffd2b5a0f_8 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　省人民政府生态环境主管部门应当会同有关部门根据水资源禀赋、环境容量等情况以及国土空间规划，编制全省水功能区划，确定水体环境功能和水生态环境质量目标，报省人民政府批准后实施。 -/
def norm_fa0ffd2b5a0f_12 : Norm := ⟨"省人民政府生态环境主管部门", "会同有关部门根据水资源禀赋、环境容量等情况以及国土空间规划，编制全省水功能区划，确定水体环境功能和水生态环境质量目标，报省人民政府批准后实施", .require⟩
theorem cases_fa0ffd2b5a0f_12 : Cases norm_fa0ffd2b5a0f_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　排污单位应当按照经批准的生态环境影响报告书、生态环境影响报告表要求建设水污染防治设施。 -/
def norm_fa0ffd2b5a0f_21 : Norm := ⟨"排污单位", "按照经批准的生态环境影响报告书、生态环境影响报告表要求建设水污染防治设施", .require⟩
theorem cases_fa0ffd2b5a0f_21 : Cases norm_fa0ffd2b5a0f_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　各级人民政府应当组织开展本行政区域的黑臭水体调查和治理工作，建立健全长效机制，制定公布黑臭水体清单，科学制定黑臭水体治理方案，采取控源截污、垃圾清理、清淤疏浚、生态修复等治理措施加强黑臭水体整治，并定期向社会公布治理情况。 -/
def norm_fa0ffd2b5a0f_25 : Norm := ⟨"各级人民政府", "组织开展本行政区域的黑臭水体调查和治理工作，建立健全长效机制，制定公布黑臭水体清单，科学制定黑臭水体治理方案，采取控源截污、垃圾清理、清淤疏浚、生态修复等治理措施加强黑臭水体整治，并定期向社会公布治理情况", .require⟩
theorem cases_fa0ffd2b5a0f_25 : Cases norm_fa0ffd2b5a0f_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　县级以上人民政府应当根据国土空间规划和本行政区域的资源环境承载能力与水生态环境质量目标等要求，合理规划工业布局，规范工业园区等区域及其污水集中处理设施建设，引导工业企业入驻工业园区等区域。 -/
def norm_fa0ffd2b5a0f_26 : Norm := ⟨"县级以上人民政府", "根据国土空间规划和本行政区域的资源环境承载能力与水生态环境质量目标等要求，合理规划工业布局，规范工业园区等区域及其污水集中处理设施建设，引导工业企业入驻工业园区等区域", .require⟩
theorem cases_fa0ffd2b5a0f_26 : Cases norm_fa0ffd2b5a0f_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　排放工业废水的企业应当采取有效措施，收集和处理产生的全部生产废水，防止污染水环境。 -/
def norm_fa0ffd2b5a0f_27 : Norm := ⟨"排放工业废水的企业", "采取有效措施，收集和处理产生的全部生产废水，防止污染水环境", .require⟩
theorem cases_fa0ffd2b5a0f_27 : Cases norm_fa0ffd2b5a0f_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　企业应当采用原材料利用效率高、污染物排放量少的清洁工艺，并加强管理，按照规定实施清洁生产审核，从源头上减少水污染物的产生。 -/
def norm_fa0ffd2b5a0f_28 : Norm := ⟨"企业", "采用原材料利用效率高、污染物排放量少的清洁工艺，并加强管理，按照规定实施清洁生产审核，从源头上减少水污染物的产生", .require⟩
theorem cases_fa0ffd2b5a0f_28 : Cases norm_fa0ffd2b5a0f_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　县级以上人民政府应当鼓励污水再生利用，在资金、技术等方面扶持再生水利用项目，进行城镇新区建设、旧城改造和市政基础设施建设时，配套建设再生水利用设施。 -/
def norm_fa0ffd2b5a0f_32 : Norm := ⟨"县级以上人民政府", "鼓励污水再生利用，在资金、技术等方面扶持再生水利用项目，进行城镇新区建设、旧城改造和市政基础设施建设时，配套建设再生水利用设施", .require⟩
theorem cases_fa0ffd2b5a0f_32 : Cases norm_fa0ffd2b5a0f_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　各级人民政府应当统筹规划农村环境基础设施建设，加强农村人居环境综合整治，采用集中与分散相结合的模式建设和完善农村污水、垃圾收集和处理设施，实施农村厕所改造，因地制宜实施雨污分流，将有条件的农村和城镇周边村庄纳入城镇污水、垃圾处理体系，并做好资金保障。 -/
def norm_fa0ffd2b5a0f_33 : Norm := ⟨"各级人民政府", "统筹规划农村环境基础设施建设，加强农村人居环境综合整治，采用集中与分散相结合的模式建设和完善农村污水、垃圾收集和处理设施，实施农村厕所改造，因地制宜实施雨污分流，将有条件的农村和城镇周边村庄纳入城镇污水、垃圾处理体系，并做好资金保障", .require⟩
theorem cases_fa0ffd2b5a0f_33 : Cases norm_fa0ffd2b5a0f_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　县级以上人民政府有关主管部门应当按照法律法规和国家有关规定，依法科学划定禁养区，报同级人民政府批准后实施，并向社会公布。 -/
def norm_fa0ffd2b5a0f_34 : Norm := ⟨"县级以上人民政府有关主管部门", "按照法律法规和国家有关规定，依法科学划定禁养区，报同级人民政府批准后实施，并向社会公布", .require⟩
theorem cases_fa0ffd2b5a0f_34 : Cases norm_fa0ffd2b5a0f_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　县级以上人民政府应当优化农业种植业结构和发展布局，推动生态农业发展。 -/
def norm_fa0ffd2b5a0f_35 : Norm := ⟨"县级以上人民政府", "优化农业种植业结构和发展布局，推动生态农业发展", .require⟩
theorem cases_fa0ffd2b5a0f_35 : Cases norm_fa0ffd2b5a0f_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　县级以上人民政府应当组织交通运输、生态环境、住房城乡建设、市场监督管理、渔业渔政等部门及海事管理机构建立船舶水上污染防治执法联动机制，对船舶污染实行全程监督管理。 -/
def norm_fa0ffd2b5a0f_38 : Norm := ⟨"县级以上人民政府", "组织交通运输、生态环境、住房城乡建设、市场监督管理、渔业渔政等部门及海事管理机构建立船舶水上污染防治执法联动机制，对船舶污染实行全程监督管理", .require⟩
theorem cases_fa0ffd2b5a0f_38 : Cases norm_fa0ffd2b5a0f_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　县级以上人民政府应当组织生态环境、供水、卫生健康等主管部门，监测和评估本行政区域内饮用水水源、供水单位供水和用户水龙头出水的水质等饮用水安全状况。 -/
def norm_fa0ffd2b5a0f_46 : Norm := ⟨"县级以上人民政府", "组织生态环境、供水、卫生健康等主管部门，监测和评估本行政区域内饮用水水源、供水单位供水和用户水龙头出水的水质等饮用水安全状况", .require⟩
theorem cases_fa0ffd2b5a0f_46 : Cases norm_fa0ffd2b5a0f_46 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　各级人民政府应当加大保护和改善水生态环境、防治水污染的财政投入。 -/
def norm_fa0ffd2b5a0f_50 : Norm := ⟨"各级人民政府", "加大保护和改善水生态环境、防治水污染的财政投入", .require⟩
theorem cases_fa0ffd2b5a0f_50 : Cases norm_fa0ffd2b5a0f_50 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　省人民政府应当加强省际间水质保护的协调、合作，共同预防和治理水污染、保护水生态环境。 -/
def norm_fa0ffd2b5a0f_51 : Norm := ⟨"省人民政府", "加强省际间水质保护的协调、合作，共同预防和治理水污染、保护水生态环境", .require⟩
theorem cases_fa0ffd2b5a0f_51 : Cases norm_fa0ffd2b5a0f_51 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　省人民政府应当建立完善省内重点流域、重点区域水污染防治协作机制，组织相关地级以上市人民政府共同研究解决水污染防治的重大事项。 -/
def norm_fa0ffd2b5a0f_52 : Norm := ⟨"省人民政府", "建立完善省内重点流域、重点区域水污染防治协作机制，组织相关地级以上市人民政府共同研究解决水污染防治的重大事项", .require⟩
theorem cases_fa0ffd2b5a0f_52 : Cases norm_fa0ffd2b5a0f_52 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　省人民政府和粤港澳大湾区内地级以上市人民政府应当推动构建粤港澳水污染防治的统筹协调机制，实施重要江河水质提升工程，保障珠三角以及港澳供水安全，推进重污染河流系统治理，加强与港澳地区交接河流的污染整治。 -/
def norm_fa0ffd2b5a0f_53 : Norm := ⟨"省人民政府和粤港澳大湾区内地级以上市人民政府", "推动构建粤港澳水污染防治的统筹协调机制，实施重要江河水质提升工程，保障珠三角以及港澳供水安全，推进重污染河流系统治理，加强与港澳地区交接河流的污染整治", .require⟩
theorem cases_fa0ffd2b5a0f_53 : Cases norm_fa0ffd2b5a0f_53 .aligned .opposed := obligation _ _

/- 原文节选　第五十四条　省人民政府和粤港澳大湾区内地级以上市人民政府应当推动建立大湾区生态环境交流合作机制和平台，加强与港澳地区水资源保护、水污染治理、水生态保护等技术交流和合作。 -/
def norm_fa0ffd2b5a0f_54 : Norm := ⟨"省人民政府和粤港澳大湾区内地级以上市人民政府", "推动建立大湾区生态环境交流合作机制和平台，加强与港澳地区水资源保护、水污染治理、水生态保护等技术交流和合作", .require⟩
theorem cases_fa0ffd2b5a0f_54 : Cases norm_fa0ffd2b5a0f_54 .aligned .opposed := obligation _ _

/- 原文节选　第五十六条　省人民政府应当建立健全流域生态保护补偿工作的相关机制，通过资金补偿、对口协作、产业转移、人才培训、共建园区等方式，推动受益地区与上游地区、受水地区和供水地区建立生态补偿关系。 -/
def norm_fa0ffd2b5a0f_56 : Norm := ⟨"省人民政府", "建立健全流域生态保护补偿工作的相关机制，通过资金补偿、对口协作、产业转移、人才培训、共建园区等方式，推动受益地区与上游地区、受水地区和供水地区建立生态补偿关系", .require⟩
theorem cases_fa0ffd2b5a0f_56 : Cases norm_fa0ffd2b5a0f_56 .aligned .opposed := obligation _ _

/- 原文节选　第五十七条　县级以上人民政府应当组织相关部门加强对以饮用水水源功能为主的江河湖泊、水库风险源排查，制定风险控制对策，构建风险防范体系。 -/
def norm_fa0ffd2b5a0f_57 : Norm := ⟨"县级以上人民政府", "组织相关部门加强对以饮用水水源功能为主的江河湖泊、水库风险源排查，制定风险控制对策，构建风险防范体系", .require⟩
theorem cases_fa0ffd2b5a0f_57 : Cases norm_fa0ffd2b5a0f_57 .aligned .opposed := obligation _ _

/- 原文节选　第五十八条　生态环境主管部门和县级以上人民政府负有水污染防治监督管理职责的部门应当按照各自职责对排污口、水污染防治设施进行环境安全监督检查。 -/
def norm_fa0ffd2b5a0f_58 : Norm := ⟨"生态环境主管部门和县级以上人民政府负有水污染防治监督管理职责的部门", "按照各自职责对排污口、水污染防治设施进行环境安全监督检查", .require⟩
theorem cases_fa0ffd2b5a0f_58 : Cases norm_fa0ffd2b5a0f_58 .aligned .opposed := obligation _ _

/- 《广东省河口滩涂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4a8f20222ed
-/
/- 原文节选　第四条　各级人民政府应当加强对河口滩涂的管理，严格控制河口滩涂的开发利用。 -/
def norm_1097b28602ee_4 : Norm := ⟨"各级人民政府", "加强对河口滩涂的管理，严格控制河口滩涂的开发利用", .require⟩
theorem cases_1097b28602ee_4 : Cases norm_1097b28602ee_4 .aligned .opposed := obligation _ _

/- 原文节选　第八条　各级人民政府应当按照各自权限制定河口滩涂开发利用规划。 -/
def norm_1097b28602ee_8 : Norm := ⟨"各级人民政府", "按照各自权限制定河口滩涂开发利用规划", .require⟩
theorem cases_1097b28602ee_8 : Cases norm_1097b28602ee_8 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　各级水行政主管部门应当按分级管理权限，根据河口整治规划的要求，结合河道行洪纳潮需要，提出河口的年度整治计划，报同级人民政府批准后实施。 -/
def norm_1097b28602ee_15 : Norm := ⟨"各级水行政主管部门", "按分级管理权限，根据河口整治规划的要求，结合河道行洪纳潮需要，提出河口的年度整治计划，报同级人民政府批准后实施", .require⟩
theorem cases_1097b28602ee_15 : Cases norm_1097b28602ee_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　各级人民政府应当根据河口年度整治计划，多渠道、多层次筹集资金，用于河口的整治。 -/
def norm_1097b28602ee_16 : Norm := ⟨"各级人民政府", "根据河口年度整治计划，多渠道、多层次筹集资金，用于河口的整治", .require⟩
theorem cases_1097b28602ee_16 : Cases norm_1097b28602ee_16 .aligned .opposed := obligation _ _

/- 《广东省河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac79d494030
-/
/- 原文节选　第六条　县级以上人民政府应当将河湖管理保护和合理利用工作纳入国民经济和社会发展相关规划，加强对河湖长制和河湖管理保护工作的资金保障。 -/
def norm_acca8ae37184_6 : Norm := ⟨"县级以上人民政府", "将河湖管理保护和合理利用工作纳入国民经济和社会发展相关规划，加强对河湖长制和河湖管理保护工作的资金保障", .require⟩
theorem cases_acca8ae37184_6 : Cases norm_acca8ae37184_6 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　河湖长制成员单位应当按照职责分工做好河湖管理保护和合理利用工作，落实幸福河湖建设、绿色水经济发展等河湖长制重点工作，完成河长湖长确定、河长制办公室分办的事项。 -/
def norm_acca8ae37184_13 : Norm := ⟨"河湖长制成员单位", "按照职责分工做好河湖管理保护和合理利用工作，落实幸福河湖建设、绿色水经济发展等河湖长制重点工作，完成河长湖长确定、河长制办公室分办的事项", .require⟩
theorem cases_acca8ae37184_13 : Cases norm_acca8ae37184_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　各级人民政府以及有关部门应当采取多样化的宣传方式，加强对河湖长制的宣传引导，强化河湖管理保护科普宣传与普法教育，树立人水和谐、水产城融合发展理念，增强社会公众保护河湖的责任意识。 -/
def norm_acca8ae37184_22 : Norm := ⟨"各级人民政府以及有关部门", "采取多样化的宣传方式，加强对河湖长制的宣传引导，强化河湖管理保护科普宣传与普法教育，树立人水和谐、水产城融合发展理念，增强社会公众保护河湖的责任意识", .require⟩
theorem cases_acca8ae37184_22 : Cases norm_acca8ae37184_22 .aligned .opposed := obligation _ _

/- 《广东省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f2146878e18e8
-/
/- 原文节选　第四条　县级以上人民政府应当将河道规划、保护、治理和利用纳入国民经济和社会发展规划，落实河道管理的主体责任，建立河道管理机制，所需经费纳入财政预算。 -/
def norm_0a4d2fb00dff_4 : Norm := ⟨"县级以上人民政府", "将河道规划、保护、治理和利用纳入国民经济和社会发展规划，落实河道管理的主体责任，建立河道管理机制，所需经费纳入财政预算", .require⟩
theorem cases_0a4d2fb00dff_4 : Cases norm_0a4d2fb00dff_4 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县级以上人民政府水行政主管部门应当按照河道管理权限，每五年至少组织开展一次主要河道水域及其岸线地形测量等调查工作，完善河道管理基础信息。 -/
def norm_0a4d2fb00dff_11 : Norm := ⟨"县级以上人民政府水行政主管部门", "按照河道管理权限，每五年至少组织开展一次主要河道水域及其岸线地形测量等调查工作，完善河道管理基础信息", .require⟩
theorem cases_0a4d2fb00dff_11 : Cases norm_0a4d2fb00dff_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　县级以上人民政府应当建立河道日常保洁、养护等管理机制，明确责任单位。 -/
def norm_0a4d2fb00dff_29 : Norm := ⟨"县级以上人民政府", "建立河道日常保洁、养护等管理机制，明确责任单位", .require⟩
theorem cases_0a4d2fb00dff_29 : Cases norm_0a4d2fb00dff_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　各级人民政府应当建立河长湖长巡查制度。 -/
def norm_0a4d2fb00dff_30 : Norm := ⟨"各级人民政府", "建立河长湖长巡查制度", .require⟩
theorem cases_0a4d2fb00dff_30 : Cases norm_0a4d2fb00dff_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　县级以上人民政府水行政主管部门应当建立河道监督检查制度。 -/
def norm_0a4d2fb00dff_37 : Norm := ⟨"县级以上人民政府水行政主管部门", "建立河道监督检查制度", .require⟩
theorem cases_0a4d2fb00dff_37 : Cases norm_0a4d2fb00dff_37 .aligned .opposed := obligation _ _

/- 《广东省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c81208f18581d
-/
/- 原文节选　第四条　各级人民政府应当加强对河道采砂管理工作的领导，将河道采砂管理纳入河长制工作内容，建立河道采砂管理的督察、通报、考核、问责制度，完善河道采砂管理协调机制。 -/
def norm_bdb86caab565_4 : Norm := ⟨"各级人民政府", "加强对河道采砂管理工作的领导，将河道采砂管理纳入河长制工作内容，建立河道采砂管理的督察、通报、考核、问责制度，完善河道采砂管理协调机制", .require⟩
theorem cases_bdb86caab565_4 : Cases norm_bdb86caab565_4 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上人民政府水行政主管部门应当按照分级管理权限，会同自然资源、生态环境、交通运输、农业农村等相关主管部门和海事管理机构，根据河道来砂量、水情、河势等情况，依法划定年度河砂可采区，可采区以外的河段为禁采区。 -/
def norm_bdb86caab565_10 : Norm := ⟨"县级以上人民政府水行政主管部门", "按照分级管理权限，会同自然资源、生态环境、交通运输、农业农村等相关主管部门和海事管理机构，根据河道来砂量、水情、河势等情况，依法划定年度河砂可采区，可采区以外的河段为禁采区", .require⟩
theorem cases_bdb86caab565_10 : Cases norm_bdb86caab565_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级以上人民政府水行政主管部门应当按照分级管理权限，根据划定的河砂可采区，编制年度采砂计划。 -/
def norm_bdb86caab565_12 : Norm := ⟨"县级以上人民政府水行政主管部门", "按照分级管理权限，根据划定的河砂可采区，编制年度采砂计划", .require⟩
theorem cases_bdb86caab565_12 : Cases norm_bdb86caab565_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　颁发河道采砂许可证的水行政主管部门应当在河道采砂现场附近明显的位置竖立公示牌，标明河道采砂许可证号、采砂范围、采砂作业工具名称、采砂控制总量、采砂期限、采砂人姓名或者名称及监督举报电话等。 -/
def norm_bdb86caab565_24 : Norm := ⟨"颁发河道采砂许可证的水行政主管部门", "在河道采砂现场附近明显的位置竖立公示牌，标明河道采砂许可证号、采砂范围、采砂作业工具名称、采砂控制总量、采砂期限、采砂人姓名或者名称及监督举报电话等", .require⟩
theorem cases_bdb86caab565_24 : Cases norm_bdb86caab565_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　县级以上人民政府水行政主管部门应当按照省有关规定，组织编制河道管理范围内堆砂场规划，报同级人民政府批准。 -/
def norm_bdb86caab565_29 : Norm := ⟨"县级以上人民政府水行政主管部门", "按照省有关规定，组织编制河道管理范围内堆砂场规划，报同级人民政府批准", .require⟩
theorem cases_bdb86caab565_29 : Cases norm_bdb86caab565_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　县级以上人民政府应当将整治非法采砂作为河长制工作的职责，组织水行政、公安、自然资源、生态环境、交通运输、农业农村等主管部门和海事管理机构开展联合执法，维护采砂管理秩序。 -/
def norm_bdb86caab565_34 : Norm := ⟨"县级以上人民政府", "将整治非法采砂作为河长制工作的职责，组织水行政、公安、自然资源、生态环境、交通运输、农业农村等主管部门和海事管理机构开展联合执法，维护采砂管理秩序", .require⟩
theorem cases_bdb86caab565_34 : Cases norm_bdb86caab565_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　县级以上人民政府有关行政主管部门应当加强防洪吹填加固堤防、清淤、疏浚、整治河道和航道等活动的监督管理，检查其作业是否超过经批准的方案规定的平面控制和高程控制范围、所采河砂是否按照经批准的方案要求进行处置，发现问题及时处理，并通报同级水行政主管部门。 -/
def norm_bdb86caab565_39 : Norm := ⟨"县级以上人民政府有关行政主管部门", "加强防洪吹填加固堤防、清淤、疏浚、整治河道和航道等活动的监督管理，检查其作业是否超过经批准的方案规定的平面控制和高程控制范围、所采河砂是否按照经批准的方案要求进行处置，发现问题及时处理，并通报同级水行政主管部门", .require⟩
theorem cases_bdb86caab565_39 : Cases norm_bdb86caab565_39 .aligned .opposed := obligation _ _

/- 《广东省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f7a23b72a74f7
-/
/- 原文节选　第三条　县级以上人民政府应当将法律援助工作纳入国民经济和社会发展规划、基本公共服务体系，健全法律援助保障体系，将法律援助所需经费列入本级政府预算并建立动态调整机制，保障法律援助事业与经济社会协调发展。 -/
def norm_722b769ff7dd_3 : Norm := ⟨"县级以上人民政府", "将法律援助工作纳入国民经济和社会发展规划、基本公共服务体系，健全法律援助保障体系，将法律援助所需经费列入本级政府预算并建立动态调整机制，保障法律援助事业与经济社会协调发展", .require⟩
theorem cases_722b769ff7dd_3 : Cases norm_722b769ff7dd_3 .aligned .opposed := obligation _ _

/- 原文节选　第六条　县级以上人民政府司法行政部门应当设立法律援助机构。 -/
def norm_722b769ff7dd_6 : Norm := ⟨"县级以上人民政府司法行政部门", "设立法律援助机构", .require⟩
theorem cases_722b769ff7dd_6 : Cases norm_722b769ff7dd_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　律师协会应当指导和支持律师事务所、律师参与法律援助工作，按照规定将履行法律援助义务的情况纳入年度考核内容，督促律师遵守职业道德和执业纪律，配合司法行政部门加强法律援助宣传、人员培训和服务质量管理。 -/
def norm_722b769ff7dd_7 : Norm := ⟨"律师协会", "指导和支持律师事务所、律师参与法律援助工作，按照规定将履行法律援助义务的情况纳入年度考核内容，督促律师遵守职业道德和执业纪律，配合司法行政部门加强法律援助宣传、人员培训和服务质量管理", .require⟩
theorem cases_722b769ff7dd_7 : Cases norm_722b769ff7dd_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　法律援助机构和法律援助人员应当依法履行职责，遵守服务规范，及时为受援人提供符合标准的法律援助服务，确保法律援助质量。 -/
def norm_722b769ff7dd_9 : Norm := ⟨"法律援助机构和法律援助人员", "依法履行职责，遵守服务规范，及时为受援人提供符合标准的法律援助服务，确保法律援助质量", .require⟩
theorem cases_722b769ff7dd_9 : Cases norm_722b769ff7dd_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　司法行政部门应当加强法律援助宣传教育，普及法律援助知识。 -/
def norm_722b769ff7dd_10 : Norm := ⟨"司法行政部门", "加强法律援助宣传教育，普及法律援助知识", .require⟩
theorem cases_722b769ff7dd_10 : Cases norm_722b769ff7dd_10 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　省人民政府应当根据本省经济发展状况和法律援助工作需要制定法律援助经济困难标准，并实行动态调整。 -/
def norm_722b769ff7dd_19 : Norm := ⟨"省人民政府", "根据本省经济发展状况和法律援助工作需要制定法律援助经济困难标准，并实行动态调整", .require⟩
theorem cases_722b769ff7dd_19 : Cases norm_722b769ff7dd_19 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　法律援助机构应当建立健全法律援助便民服务窗口，安排法律专业人员免费提供法律咨询服务。 -/
def norm_722b769ff7dd_51 : Norm := ⟨"法律援助机构", "建立健全法律援助便民服务窗口，安排法律专业人员免费提供法律咨询服务", .require⟩
theorem cases_722b769ff7dd_51 : Cases norm_722b769ff7dd_51 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　法律援助机构应当综合运用质量评估、庭审旁听、案卷检查、征询办案机关和回访受援人等方式，加强法律援助质量管理。 -/
def norm_722b769ff7dd_53 : Norm := ⟨"法律援助机构", "综合运用质量评估、庭审旁听、案卷检查、征询办案机关和回访受援人等方式，加强法律援助质量管理", .require⟩
theorem cases_722b769ff7dd_53 : Cases norm_722b769ff7dd_53 .aligned .opposed := obligation _ _

/- 原文节选　第五十六条　司法行政部门应当建立法律援助信用信息记录、归集、推送工作机制，依照国家有关规定建立法律援助申请人诚信档案和虚假承诺失信名单，并共享至同级信用信息平台。 -/
def norm_722b769ff7dd_56 : Norm := ⟨"司法行政部门", "建立法律援助信用信息记录、归集、推送工作机制，依照国家有关规定建立法律援助申请人诚信档案和虚假承诺失信名单，并共享至同级信用信息平台", .require⟩
theorem cases_722b769ff7dd_56 : Cases norm_722b769ff7dd_56 .aligned .opposed := obligation _ _

/- 《广东省流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f224028cc0312
-/
/- 原文节选　第二十二条　各级人民政府应当建立和完善流动人口的权益保障机制、社会保障体系和公共服务网络。 -/
def norm_a6d1dc385501_22 : Norm := ⟨"各级人民政府", "建立和完善流动人口的权益保障机制、社会保障体系和公共服务网络", .require⟩
theorem cases_a6d1dc385501_22 : Cases norm_a6d1dc385501_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级以上人民政府应当逐步将流动人口权益保障、公共服务、居住管理等纳入居住登记和居住证制度，完善和扩大居住证件的使用功能。 -/
def norm_a6d1dc385501_23 : Norm := ⟨"县级以上人民政府", "逐步将流动人口权益保障、公共服务、居住管理等纳入居住登记和居住证制度，完善和扩大居住证件的使用功能", .require⟩
theorem cases_a6d1dc385501_23 : Cases norm_a6d1dc385501_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　各级人民政府及其有关部门应当积极创造条件，逐步扩大为居住证持有人提供公共服务和便利的范围，不断提高服务标准，并及时向社会公布公共服务和便利的具体内容，加快推进基本公共服务均等化。 -/
def norm_a6d1dc385501_26 : Norm := ⟨"各级人民政府及其有关部门", "积极创造条件，逐步扩大为居住证持有人提供公共服务和便利的范围，不断提高服务标准，并及时向社会公布公共服务和便利的具体内容，加快推进基本公共服务均等化", .require⟩
theorem cases_a6d1dc385501_26 : Cases norm_a6d1dc385501_26 .aligned .opposed := obligation _ _

/- 《广东省测绘条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842236201a6
-/
/- 原文节选　第四条　县级以上人民政府应当鼓励测绘科学技术的创新和进步，建立和完善基础地理信息的更新机制，推进地理信息资源共享，促进经济社会发展，为社会公众服务。 -/
def norm_ba3a17fc959b_4 : Norm := ⟨"县级以上人民政府", "鼓励测绘科学技术的创新和进步，建立和完善基础地理信息的更新机制，推进地理信息资源共享，促进经济社会发展，为社会公众服务", .require⟩
theorem cases_ba3a17fc959b_4 : Cases norm_ba3a17fc959b_4 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级以上人民政府应当将基础测绘纳入本级国民经济和社会发展年度计划及财政预算。 -/
def norm_ba3a17fc959b_12 : Norm := ⟨"县级以上人民政府", "将基础测绘纳入本级国民经济和社会发展年度计划及财政预算", .require⟩
theorem cases_ba3a17fc959b_12 : Cases norm_ba3a17fc959b_12 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级以上人民政府测绘行政主管部门应当根据应对自然灾害等突发事件的需要，制定相应的基础测绘应急保障预案。 -/
def norm_ba3a17fc959b_15 : Norm := ⟨"县级以上人民政府测绘行政主管部门", "根据应对自然灾害等突发事件的需要，制定相应的基础测绘应急保障预案", .require⟩
theorem cases_ba3a17fc959b_15 : Cases norm_ba3a17fc959b_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　省人民政府测绘行政主管部门应当会同相关部门建立测绘单位信用信息公开制度，将测绘单位的资质、成果质量和执行法律法规、测绘规范和标准、测绘合同等有关信用信息向社会公布。 -/
def norm_ba3a17fc959b_29 : Norm := ⟨"省人民政府测绘行政主管部门", "会同相关部门建立测绘单位信用信息公开制度，将测绘单位的资质、成果质量和执行法律法规、测绘规范和标准、测绘合同等有关信用信息向社会公布", .require⟩
theorem cases_ba3a17fc959b_29 : Cases norm_ba3a17fc959b_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县级以上人民政府测绘行政主管部门应当每年编制测绘成果目录，向社会公布，并将测绘成果副本和目录向省人民政府测绘行政主管部门汇交。 -/
def norm_ba3a17fc959b_30 : Norm := ⟨"县级以上人民政府测绘行政主管部门", "每年编制测绘成果目录，向社会公布，并将测绘成果副本和目录向省人民政府测绘行政主管部门汇交", .require⟩
theorem cases_ba3a17fc959b_30 : Cases norm_ba3a17fc959b_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　县级以上人民政府测绘行政主管部门应当推进公众版测绘成果的加工和编制工作，鼓励公众版测绘成果的开发利用，促进测绘成果的社会化应用和公共服务。 -/
def norm_ba3a17fc959b_33 : Norm := ⟨"县级以上人民政府测绘行政主管部门", "推进公众版测绘成果的加工和编制工作，鼓励公众版测绘成果的开发利用，促进测绘成果的社会化应用和公共服务", .require⟩
theorem cases_ba3a17fc959b_33 : Cases norm_ba3a17fc959b_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　县级以上人民政府测绘行政主管部门和其他有关部门应当按照职责分工，加强对地图产品的监督管理，保证地图质量。 -/
def norm_ba3a17fc959b_37 : Norm := ⟨"县级以上人民政府测绘行政主管部门和其他有关部门", "按照职责分工，加强对地图产品的监督管理，保证地图质量", .require⟩
theorem cases_ba3a17fc959b_37 : Cases norm_ba3a17fc959b_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　县级以上人民政府应当加强测量标志的保护工作，按照规定检查、维护永久性测量标志。 -/
def norm_ba3a17fc959b_41 : Norm := ⟨"县级以上人民政府", "加强测量标志的保护工作，按照规定检查、维护永久性测量标志", .require⟩
theorem cases_ba3a17fc959b_41 : Cases norm_ba3a17fc959b_41 .aligned .opposed := obligation _ _

/- 《广东省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca6fa12540ed1
-/
/- 原文节选　第六条　省人民政府海洋行政主管部门应当依据全国海洋功能区划，会同省人民政府有关部门和沿海地级以上市人民政府编制全省海洋功能区划，经省人民政府审核同意后，依法报国务院批准。 -/
def norm_fc170a2f30e4_6 : Norm := ⟨"省人民政府海洋行政主管部门", "依据全国海洋功能区划，会同省人民政府有关部门和沿海地级以上市人民政府编制全省海洋功能区划，经省人民政府审核同意后，依法报国务院批准", .require⟩
theorem cases_fc170a2f30e4_6 : Cases norm_fc170a2f30e4_6 .aligned .opposed := obligation _ _

/- 原文节选　第十条　沿海地级以上市人民政府海洋行政主管部门应当根据海洋功能区划和经济社会发展要求，会同有关部门编制海域使用规划，经本级人民政府审核同意后，报省人民政府批准后公布实施。 -/
def norm_fc170a2f30e4_10 : Norm := ⟨"沿海地级以上市人民政府海洋行政主管部门", "根据海洋功能区划和经济社会发展要求，会同有关部门编制海域使用规划，经本级人民政府审核同意后，报省人民政府批准后公布实施", .require⟩
theorem cases_fc170a2f30e4_10 : Cases norm_fc170a2f30e4_10 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　沿海县级以上人民政府海洋行政主管部门应当定期公示项目用海审批事项的依据、条件、程序、期限，需要提交的材料目录、申请书示范文本等，并采取便民措施，简化手续。 -/
def norm_fc170a2f30e4_14 : Norm := ⟨"沿海县级以上人民政府海洋行政主管部门", "定期公示项目用海审批事项的依据、条件、程序、期限，需要提交的材料目录、申请书示范文本等，并采取便民措施，简化手续", .require⟩
theorem cases_fc170a2f30e4_14 : Cases norm_fc170a2f30e4_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　海域使用权人应当依法缴纳海域使用金。 -/
def norm_fc170a2f30e4_28 : Norm := ⟨"海域使用权人", "依法缴纳海域使用金", .require⟩
theorem cases_fc170a2f30e4_28 : Cases norm_fc170a2f30e4_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　沿海县级以上人民政府应当加强对海域生态环境的保护，严格控制填海、围海等改变海域自然属性或者影响生态环境的用海项目，对受到损害的海域自然生态系统，及时组织修复。 -/
def norm_fc170a2f30e4_30 : Norm := ⟨"沿海县级以上人民政府", "加强对海域生态环境的保护，严格控制填海、围海等改变海域自然属性或者影响生态环境的用海项目，对受到损害的海域自然生态系统，及时组织修复", .require⟩
theorem cases_fc170a2f30e4_30 : Cases norm_fc170a2f30e4_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　县级以上人民政府海洋行政主管部门应当按照本条例第五条规定的职责范围，加强对海域使用的指导和监督检查，及时查处违法行为。 -/
def norm_fc170a2f30e4_33 : Norm := ⟨"县级以上人民政府海洋行政主管部门", "按照本条例第五条规定的职责范围，加强对海域使用的指导和监督检查，及时查处违法行为", .require⟩
theorem cases_fc170a2f30e4_33 : Cases norm_fc170a2f30e4_33 .aligned .opposed := obligation _ _

/- 《广东省深汕特别合作区条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a7c6db1e3c
-/
/- 原文节选　第四十三条　深圳市人民政府应当加大对合作区的财政支持力度，推动合作区经济社会发展。 -/
def norm_4b047e1ff6a9_43 : Norm := ⟨"深圳市人民政府", "加大对合作区的财政支持力度，推动合作区经济社会发展", .require⟩
theorem cases_4b047e1ff6a9_43 : Cases norm_4b047e1ff6a9_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　省人民政府及其有关部门应当统筹、协调深圳市人民政府推动革命老区相关政策在合作区落实。 -/
def norm_4b047e1ff6a9_46 : Norm := ⟨"省人民政府及其有关部门", "统筹、协调深圳市人民政府推动革命老区相关政策在合作区落实", .require⟩
theorem cases_4b047e1ff6a9_46 : Cases norm_4b047e1ff6a9_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　深圳市人民政府应当统筹合作区的基本公共服务和社会管理工作，并与汕尾市人民政府加强民生相关领域的互认保障机制。 -/
def norm_4b047e1ff6a9_48 : Norm := ⟨"深圳市人民政府", "统筹合作区的基本公共服务和社会管理工作，并与汕尾市人民政府加强民生相关领域的互认保障机制", .require⟩
theorem cases_4b047e1ff6a9_48 : Cases norm_4b047e1ff6a9_48 .aligned .opposed := obligation _ _

/- 《广东省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4bfdd5a245a
-/
/- 原文节选　第三条　县级以上人民政府应当把渔业生产纳入国民经济发展计划，采取措施，加强水域的统一规划和综合利用。 -/
def norm_47305c5ca850_3 : Norm := ⟨"县级以上人民政府", "把渔业生产纳入国民经济发展计划，采取措施，加强水域的统一规划和综合利用", .require⟩
theorem cases_47305c5ca850_3 : Cases norm_47305c5ca850_3 .aligned .opposed := obligation _ _

/- 原文节选　第四条　各级人民政府应当鼓励渔业科学技术的研究和应用，推广先进技术，提高渔业科学技术水平。 -/
def norm_47305c5ca850_4 : Norm := ⟨"各级人民政府", "鼓励渔业科学技术的研究和应用，推广先进技术，提高渔业科学技术水平", .require⟩
theorem cases_47305c5ca850_4 : Cases norm_47305c5ca850_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　县级以上人民政府渔业行政主管部门应当加强渔业产品质量的监督管理，建立渔业产品质量检验检测监督体系，推行渔业标准化生产，并按照国家有关规定加强水生动植物防疫和检疫的监督管理。 -/
def norm_47305c5ca850_5 : Norm := ⟨"县级以上人民政府渔业行政主管部门", "加强渔业产品质量的监督管理，建立渔业产品质量检验检测监督体系，推行渔业标准化生产，并按照国家有关规定加强水生动植物防疫和检疫的监督管理", .require⟩
theorem cases_47305c5ca850_5 : Cases norm_47305c5ca850_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　渔业行政主管部门和渔政监督管理机构及其工作人员不得参与和从事渔业生产经营活动。 -/
def norm_47305c5ca850_8 : Norm := ⟨"渔业行政主管部门和渔政监督管理机构及其工作人员", "参与和从事渔业生产经营活动", .forbid⟩
theorem cases_47305c5ca850_8 : Cases norm_47305c5ca850_8 .opposed .aligned := prohibition _ _

/- 原文节选　第九条　省人民政府渔业行政主管部门应当根据国家对水域、滩涂利用的统一规划，会同交通、自然资源、建设、生态环境、水利、林业、海事等有关部门，制定养殖水域、滩涂利用规划，报省人民政府批准实施。 -/
def norm_47305c5ca850_9 : Norm := ⟨"省人民政府渔业行政主管部门", "根据国家对水域、滩涂利用的统一规划，会同交通、自然资源、建设、生态环境、水利、林业、海事等有关部门，制定养殖水域、滩涂利用规划，报省人民政府批准实施", .require⟩
theorem cases_47305c5ca850_9 : Cases norm_47305c5ca850_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上人民政府渔业行政主管部门应当加强对所辖水域、滩涂养殖容量的调查评估，根据养殖区域的自然承载力，确定养殖容量并实施监控和管理。 -/
def norm_47305c5ca850_10 : Norm := ⟨"县级以上人民政府渔业行政主管部门", "加强对所辖水域、滩涂养殖容量的调查评估，根据养殖区域的自然承载力，确定养殖容量并实施监控和管理", .require⟩
theorem cases_47305c5ca850_10 : Cases norm_47305c5ca850_10 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级以上人民政府渔业行政主管部门应当采取措施鼓励发展无公害水产品养殖，并加强监督管理。 -/
def norm_47305c5ca850_15 : Norm := ⟨"县级以上人民政府渔业行政主管部门", "采取措施鼓励发展无公害水产品养殖，并加强监督管理", .require⟩
theorem cases_47305c5ca850_15 : Cases norm_47305c5ca850_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级以上人民政府渔业行政主管部门应当加强对养殖的水域环境、水质状况、水生生物毒性和疫情等的监控，并对水域生态环境影响较大的养殖品种和方式予以限制。 -/
def norm_47305c5ca850_16 : Norm := ⟨"县级以上人民政府渔业行政主管部门", "加强对养殖的水域环境、水质状况、水生生物毒性和疫情等的监控，并对水域生态环境影响较大的养殖品种和方式予以限制", .require⟩
theorem cases_47305c5ca850_16 : Cases norm_47305c5ca850_16 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县级以上人民政府渔业行政主管部门应当加强水产苗种质量的监督管理。 -/
def norm_47305c5ca850_19 : Norm := ⟨"县级以上人民政府渔业行政主管部门", "加强水产苗种质量的监督管理", .require⟩
theorem cases_47305c5ca850_19 : Cases norm_47305c5ca850_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县级以上人民政府渔业行政主管部门应当加强水生生物安全的监督管理，应对辖区内水产品批发市场、水族馆等场所进行监督检查。 -/
def norm_47305c5ca850_20 : Norm := ⟨"县级以上人民政府渔业行政主管部门", "加强水生生物安全的监督管理，应对辖区内水产品批发市场、水族馆等场所进行监督检查", .require⟩
theorem cases_47305c5ca850_20 : Cases norm_47305c5ca850_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县级以上人民政府及其渔业行政主管部门应当鼓励发展远洋捕捞业，并根据渔业资源的可捕量合理安排近海捕捞，严格控制沿岸渔场和江河的捕捞强度。 -/
def norm_47305c5ca850_22 : Norm := ⟨"县级以上人民政府及其渔业行政主管部门", "鼓励发展远洋捕捞业，并根据渔业资源的可捕量合理安排近海捕捞，严格控制沿岸渔场和江河的捕捞强度", .require⟩
theorem cases_47305c5ca850_22 : Cases norm_47305c5ca850_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　省人民政府渔业行政主管部门应当根据国家下达的船网工具控制指标，严格控制捕捞渔船的数量和功率。 -/
def norm_47305c5ca850_24 : Norm := ⟨"省人民政府渔业行政主管部门", "根据国家下达的船网工具控制指标，严格控制捕捞渔船的数量和功率", .require⟩
theorem cases_47305c5ca850_24 : Cases norm_47305c5ca850_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　县级以上人民政府应当加强水产自然保护区的建设和管理，保护生物多样性，对稀有、濒危、珍贵水生生物资源及其原生地实行重点保护。 -/
def norm_47305c5ca850_31 : Norm := ⟨"县级以上人民政府", "加强水产自然保护区的建设和管理，保护生物多样性，对稀有、濒危、珍贵水生生物资源及其原生地实行重点保护", .require⟩
theorem cases_47305c5ca850_31 : Cases norm_47305c5ca850_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　县级以上人民政府渔业行政主管部门应当加强人工增殖放流的监督管理。 -/
def norm_47305c5ca850_32 : Norm := ⟨"县级以上人民政府渔业行政主管部门", "加强人工增殖放流的监督管理", .require⟩
theorem cases_47305c5ca850_32 : Cases norm_47305c5ca850_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　县级以上人民政府应当加强人工鱼礁建设和人工鱼礁礁体以及礁区的保护管理。 -/
def norm_47305c5ca850_33 : Norm := ⟨"县级以上人民政府", "加强人工鱼礁建设和人工鱼礁礁体以及礁区的保护管理", .require⟩
theorem cases_47305c5ca850_33 : Cases norm_47305c5ca850_33 .aligned .opposed := obligation _ _

/- 《广东省渔港和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643b8fe43044
-/
/- 原文节选　第四条　县级以上人民政府应当加强渔港建设，鼓励渔业生产采用节能、环保、高效的新技术、新工艺和新材料，促进现代渔业发展。 -/
def norm_1f04223f90c3_4 : Norm := ⟨"县级以上人民政府", "加强渔港建设，鼓励渔业生产采用节能、环保、高效的新技术、新工艺和新材料，促进现代渔业发展", .require⟩
theorem cases_1f04223f90c3_4 : Cases norm_1f04223f90c3_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　省人民政府渔业主管部门应当根据国家渔港布局规划及本省经济和社会发展的需要，会同省发展改革、城乡规划、交通运输、海事、生态环境等部门和有关市、县人民政府，编制全省渔港布局规划，报省人民政府批准后公布实施。 -/
def norm_1f04223f90c3_5 : Norm := ⟨"省人民政府渔业主管部门", "根据国家渔港布局规划及本省经济和社会发展的需要，会同省发展改革、城乡规划、交通运输、海事、生态环境等部门和有关市、县人民政府，编制全省渔港布局规划，报省人民政府批准后公布实施", .require⟩
theorem cases_1f04223f90c3_5 : Cases norm_1f04223f90c3_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级以上人民政府应当将渔港建设纳入当地国民经济和社会发展计划，列入农业基础设施建设和防灾减灾体系，安排相应的公益性基础设施建设和日常维护及灾后重建资金，保障渔业船舶避风、锚泊和航行等安全生产需要。 -/
def norm_1f04223f90c3_7 : Norm := ⟨"县级以上人民政府", "将渔港建设纳入当地国民经济和社会发展计划，列入农业基础设施建设和防灾减灾体系，安排相应的公益性基础设施建设和日常维护及灾后重建资金，保障渔业船舶避风、锚泊和航行等安全生产需要", .require⟩
theorem cases_1f04223f90c3_7 : Cases norm_1f04223f90c3_7 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级以上人民政府应当组织建设与渔港相配套的道路、给排水、供电、通信、消防等设施，保障渔港的正常运行。 -/
def norm_1f04223f90c3_12 : Norm := ⟨"县级以上人民政府", "组织建设与渔港相配套的道路、给排水、供电、通信、消防等设施，保障渔港的正常运行", .require⟩
theorem cases_1f04223f90c3_12 : Cases norm_1f04223f90c3_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　渔港经营者应当依法公布经营服务收费项目和标准，承担渔港的日常维护，提供公平、良好的服务。 -/
def norm_1f04223f90c3_14 : Norm := ⟨"渔港经营者", "依法公布经营服务收费项目和标准，承担渔港的日常维护，提供公平、良好的服务", .require⟩
theorem cases_1f04223f90c3_14 : Cases norm_1f04223f90c3_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　渔港所在地县级以上人民政府渔业主管部门应当制定渔港管理章程，经本级人民政府批准后，向社会公布实施。 -/
def norm_1f04223f90c3_15 : Norm := ⟨"渔港所在地县级以上人民政府渔业主管部门", "制定渔港管理章程，经本级人民政府批准后，向社会公布实施", .require⟩
theorem cases_1f04223f90c3_15 : Cases norm_1f04223f90c3_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　各级人民政府应当加强对渔业安全生产工作的领导，建立渔业安全生产预警预报体系和应急救助体系，健全渔业安全生产事故行政责任追究制度，并组织实施。 -/
def norm_1f04223f90c3_28 : Norm := ⟨"各级人民政府", "加强对渔业安全生产工作的领导，建立渔业安全生产预警预报体系和应急救助体系，健全渔业安全生产事故行政责任追究制度，并组织实施", .require⟩
theorem cases_1f04223f90c3_28 : Cases norm_1f04223f90c3_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　县级以上人民政府渔业主管部门应当按照国家和省有关无线电管理规定，会同本级人民政府无线电管理部门制订渔业无线电使用规划，切实加强渔业船舶无线电管理，并向渔业船舶传递安全生产及相关信息。 -/
def norm_1f04223f90c3_29 : Norm := ⟨"县级以上人民政府渔业主管部门", "按照国家和省有关无线电管理规定，会同本级人民政府无线电管理部门制订渔业无线电使用规划，切实加强渔业船舶无线电管理，并向渔业船舶传递安全生产及相关信息", .require⟩
theorem cases_1f04223f90c3_29 : Cases norm_1f04223f90c3_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县级以上人民政府渔业主管部门应当加强休闲渔业的安全监督管理。 -/
def norm_1f04223f90c3_30 : Norm := ⟨"县级以上人民政府渔业主管部门", "加强休闲渔业的安全监督管理", .require⟩
theorem cases_1f04223f90c3_30 : Cases norm_1f04223f90c3_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　县级以上人民政府应当鼓励、支持和引导从事渔业生产的单位和个人加入渔业专业合作经济组织，参加非商业性渔业互助保障组织。 -/
def norm_1f04223f90c3_37 : Norm := ⟨"县级以上人民政府", "鼓励、支持和引导从事渔业生产的单位和个人加入渔业专业合作经济组织，参加非商业性渔业互助保障组织", .require⟩
theorem cases_1f04223f90c3_37 : Cases norm_1f04223f90c3_37 .aligned .opposed := obligation _ _

/- 《广东省港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3a8d439f
-/
/- 原文节选　第三条　县级以上人民政府应当在国民经济和社会发展计划中体现港口的发展和规划要求，并依法保护和合理利用港口资源。 -/
def norm_5cb5fa1f73a2_3 : Norm := ⟨"县级以上人民政府", "在国民经济和社会发展计划中体现港口的发展和规划要求，并依法保护和合理利用港口资源", .require⟩
theorem cases_5cb5fa1f73a2_3 : Cases norm_5cb5fa1f73a2_3 .aligned .opposed := obligation _ _

/- 原文节选　第五条　县级以上人民政府应当保证必要的资金投入，用于港口公用的航道、防波堤、锚地等基础设施的建设和维护。 -/
def norm_5cb5fa1f73a2_5 : Norm := ⟨"县级以上人民政府", "保证必要的资金投入，用于港口公用的航道、防波堤、锚地等基础设施的建设和维护", .require⟩
theorem cases_5cb5fa1f73a2_5 : Cases norm_5cb5fa1f73a2_5 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　港口经营人应当在经营范围内从事港口经营活动。 -/
def norm_5cb5fa1f73a2_17 : Norm := ⟨"港口经营人", "在经营范围内从事港口经营活动", .require⟩
theorem cases_5cb5fa1f73a2_17 : Cases norm_5cb5fa1f73a2_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县级以上人民政府港口行政管理部门应当依法做好港口的统计调查。 -/
def norm_5cb5fa1f73a2_24 : Norm := ⟨"县级以上人民政府港口行政管理部门", "依法做好港口的统计调查", .require⟩
theorem cases_5cb5fa1f73a2_24 : Cases norm_5cb5fa1f73a2_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级以上人民政府港口行政管理部门应当推进信息化建设，及时发布港口公共信息，为港口经营人、旅客等提供信息咨询服务。 -/
def norm_5cb5fa1f73a2_25 : Norm := ⟨"县级以上人民政府港口行政管理部门", "推进信息化建设，及时发布港口公共信息，为港口经营人、旅客等提供信息咨询服务", .require⟩
theorem cases_5cb5fa1f73a2_25 : Cases norm_5cb5fa1f73a2_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　县级以上人民政府应当加强对港口安全管理工作的领导，及时协调、解决港口安全管理工作中存在的重大问题。 -/
def norm_5cb5fa1f73a2_27 : Norm := ⟨"县级以上人民政府", "加强对港口安全管理工作的领导，及时协调、解决港口安全管理工作中存在的重大问题", .require⟩
theorem cases_5cb5fa1f73a2_27 : Cases norm_5cb5fa1f73a2_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　港口经营人应当依法制定本单位的危险货物事故应急预案、重大生产安全事故的旅客紧急疏散和救援预案以及预防自然灾害预案，报县级以上人民政府安全生产监督管理部门和港口行政管理部门备案。 -/
def norm_5cb5fa1f73a2_29 : Norm := ⟨"港口经营人", "依法制定本单位的危险货物事故应急预案、重大生产安全事故的旅客紧急疏散和救援预案以及预防自然灾害预案，报县级以上人民政府安全生产监督管理部门和港口行政管理部门备案", .require⟩
theorem cases_5cb5fa1f73a2_29 : Cases norm_5cb5fa1f73a2_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　港口经营人应当依法建立本单位安全生产责任、危险作业安全管理、特种作业管理、事故报告处理等制度，配备劳动防护用品，完善安全生产条件，确保安全生产。 -/
def norm_5cb5fa1f73a2_30 : Norm := ⟨"港口经营人", "依法建立本单位安全生产责任、危险作业安全管理、特种作业管理、事故报告处理等制度，配备劳动防护用品，完善安全生产条件，确保安全生产", .require⟩
theorem cases_5cb5fa1f73a2_30 : Cases norm_5cb5fa1f73a2_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　地级以上市人民政府港口行政管理部门应当加强对引航工作的监督管理，建立引航管理制度和社会监督机制。 -/
def norm_5cb5fa1f73a2_35 : Norm := ⟨"地级以上市人民政府港口行政管理部门", "加强对引航工作的监督管理，建立引航管理制度和社会监督机制", .require⟩
theorem cases_5cb5fa1f73a2_35 : Cases norm_5cb5fa1f73a2_35 .aligned .opposed := obligation _ _

/- 《广东省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a417571de2
-/
/- 原文节选　第六条　燃气经营者应当按照合同约定向燃气用户持续、稳定、安全供气，建立健全燃气安全管理制度，加强燃气设施安全检查和维护管理，加强对燃气使用安全的服务、指导、督促和技术保障。 -/
def norm_73217265eb57_6 : Norm := ⟨"燃气经营者", "按照合同约定向燃气用户持续、稳定、安全供气，建立健全燃气安全管理制度，加强燃气设施安全检查和维护管理，加强对燃气使用安全的服务、指导、督促和技术保障", .require⟩
theorem cases_73217265eb57_6 : Cases norm_73217265eb57_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　燃气行业协会应当建立行业自律机制，依法制定行业行为准则和服务规范，维护燃气经营者合法权益，督促燃气经营者守法经营、诚实守信、严格自律。 -/
def norm_73217265eb57_7 : Norm := ⟨"燃气行业协会", "建立行业自律机制，依法制定行业行为准则和服务规范，维护燃气经营者合法权益，督促燃气经营者守法经营、诚实守信、严格自律", .require⟩
theorem cases_73217265eb57_7 : Cases norm_73217265eb57_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县级以上人民政府有关部门应当采取多种形式普及燃气相关法律、法规和安全知识，提高全民的燃气安全意识。 -/
def norm_73217265eb57_9 : Norm := ⟨"县级以上人民政府有关部门", "采取多种形式普及燃气相关法律、法规和安全知识，提高全民的燃气安全意识", .require⟩
theorem cases_73217265eb57_9 : Cases norm_73217265eb57_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上人民政府燃气管理部门应当按照国家有关规定组织编制燃气发展规划。 -/
def norm_73217265eb57_10 : Norm := ⟨"县级以上人民政府燃气管理部门", "按照国家有关规定组织编制燃气发展规划", .require⟩
theorem cases_73217265eb57_10 : Cases norm_73217265eb57_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县级以上人民政府应当按照基本公共服务均等化的原则，推进乡村燃气设施建设，推动管道燃气向城郊结合地区和其他有条件的农村地区延伸，支持建设安全可靠的乡村供气体系。 -/
def norm_73217265eb57_11 : Norm := ⟨"县级以上人民政府", "按照基本公共服务均等化的原则，推进乡村燃气设施建设，推动管道燃气向城郊结合地区和其他有条件的农村地区延伸，支持建设安全可靠的乡村供气体系", .require⟩
theorem cases_73217265eb57_11 : Cases norm_73217265eb57_11 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　燃气经营者应当根据燃气设施的设计年限、运行情况等及时更新改造燃气管道、场站等设施。 -/
def norm_73217265eb57_14 : Norm := ⟨"燃气经营者", "根据燃气设施的设计年限、运行情况等及时更新改造燃气管道、场站等设施", .require⟩
theorem cases_73217265eb57_14 : Cases norm_73217265eb57_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　建设单位应当按照档案管理规定，收集、整理燃气工程文件资料，及时向城建档案管理机构和有关部门移交，并保证燃气工程文件资料的真实性、完整性和准确性。 -/
def norm_73217265eb57_16 : Norm := ⟨"建设单位", "按照档案管理规定，收集、整理燃气工程文件资料，及时向城建档案管理机构和有关部门移交，并保证燃气工程文件资料的真实性、完整性和准确性", .require⟩
theorem cases_73217265eb57_16 : Cases norm_73217265eb57_16 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　瓶装燃气经营者应当加强对燃气气瓶运输、配送车辆的安全管理和送气服务人员的培训，完善配送服务规范。 -/
def norm_73217265eb57_19 : Norm := ⟨"瓶装燃气经营者", "加强对燃气气瓶运输、配送车辆的安全管理和送气服务人员的培训，完善配送服务规范", .require⟩
theorem cases_73217265eb57_19 : Cases norm_73217265eb57_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　燃气经营者应当建立健全燃气质量检测制度，确保燃气热值、组分、压力、充装量、嗅味等质量、技术、安全指标符合国家标准。 -/
def norm_73217265eb57_21 : Norm := ⟨"燃气经营者", "建立健全燃气质量检测制度，确保燃气热值、组分、压力、充装量、嗅味等质量、技术、安全指标符合国家标准", .require⟩
theorem cases_73217265eb57_21 : Cases norm_73217265eb57_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　燃气经营者应当对燃气用户使用的燃气计量装置、燃气管道及其附属设施、气瓶以及连接管、调压阀等配件进行入户安全检查，建立安全检查档案，档案保存时间不少于二年。 -/
def norm_73217265eb57_22 : Norm := ⟨"燃气经营者", "对燃气用户使用的燃气计量装置、燃气管道及其附属设施、气瓶以及连接管、调压阀等配件进行入户安全检查，建立安全检查档案，档案保存时间不少于二年", .require⟩
theorem cases_73217265eb57_22 : Cases norm_73217265eb57_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　燃气经营者应当设置并向社会公布服务电话和抢险抢修电话，设专人每日二十四小时值班。 -/
def norm_73217265eb57_23 : Norm := ⟨"燃气经营者", "设置并向社会公布服务电话和抢险抢修电话，设专人每日二十四小时值班", .require⟩
theorem cases_73217265eb57_23 : Cases norm_73217265eb57_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县级以上人民政府燃气管理部门应当建立健全监督管理制度，建立燃气经营者诚信档案，对燃气经营者的经营活动、服务情况以及设施安全进行监督检查，并将监督检查结果向社会公布，督促燃气经营者限期整改安全隐患。 -/
def norm_73217265eb57_24 : Norm := ⟨"县级以上人民政府燃气管理部门", "建立健全监督管理制度，建立燃气经营者诚信档案，对燃气经营者的经营活动、服务情况以及设施安全进行监督检查，并将监督检查结果向社会公布，督促燃气经营者限期整改安全隐患", .require⟩
theorem cases_73217265eb57_24 : Cases norm_73217265eb57_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　燃气经营者应当告知燃气用户安全用气规则，指导燃气用户安全使用燃气，向燃气用户发放安全用气手册。 -/
def norm_73217265eb57_26 : Norm := ⟨"燃气经营者", "告知燃气用户安全用气规则，指导燃气用户安全使用燃气，向燃气用户发放安全用气手册", .require⟩
theorem cases_73217265eb57_26 : Cases norm_73217265eb57_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　燃气经营者应当建立燃气设施日常巡查制度，及时发现和制止危及燃气设施安全的行为。 -/
def norm_73217265eb57_30 : Norm := ⟨"燃气经营者", "建立燃气设施日常巡查制度，及时发现和制止危及燃气设施安全的行为", .require⟩
theorem cases_73217265eb57_30 : Cases norm_73217265eb57_30 .aligned .opposed := obligation _ _

/- 《广东省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f8acdd9f6682
-/
/- 原文节选　第四条　各级人民政府应当加强对爱国卫生工作的领导，把爱国卫生工作纳入国民经济和社会发展中长期规划和年度计划。 -/
def norm_27e71cb82a11_4 : Norm := ⟨"各级人民政府", "加强对爱国卫生工作的领导，把爱国卫生工作纳入国民经济和社会发展中长期规划和年度计划", .require⟩
theorem cases_27e71cb82a11_4 : Cases norm_27e71cb82a11_4 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　各级人民政府应当制定和实施环境卫生专项规划，结合本行政区域实际情况加强对环境卫生重点治理区域的整治，定期组织开展环境卫生治理活动，提高城乡环境卫生整体水平。 -/
def norm_27e71cb82a11_11 : Norm := ⟨"各级人民政府", "制定和实施环境卫生专项规划，结合本行政区域实际情况加强对环境卫生重点治理区域的整治，定期组织开展环境卫生治理活动，提高城乡环境卫生整体水平", .require⟩
theorem cases_27e71cb82a11_11 : Cases norm_27e71cb82a11_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　各级人民政府应当将厕所、污水处理、生活垃圾收集和运输、预防控制病媒生物等卫生基础设施建设纳入城乡基础设施建设规划，并明确重点建设区域。 -/
def norm_27e71cb82a11_12 : Norm := ⟨"各级人民政府", "将厕所、污水处理、生活垃圾收集和运输、预防控制病媒生物等卫生基础设施建设纳入城乡基础设施建设规划，并明确重点建设区域", .require⟩
theorem cases_27e71cb82a11_12 : Cases norm_27e71cb82a11_12 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　施工单位应当妥善处理垃圾、粪便和污水。 -/
def norm_27e71cb82a11_17 : Norm := ⟨"施工单位", "妥善处理垃圾、粪便和污水", .require⟩
theorem cases_27e71cb82a11_17 : Cases norm_27e71cb82a11_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　居民应当养成文明、卫生的饮食习惯，摒弃吃野生动物的习俗，不吃法律法规保护、容易传播疾病或者未经检疫的野生动物及其制品。 -/
def norm_27e71cb82a11_21 : Norm := ⟨"居民", "养成文明、卫生的饮食习惯，摒弃吃野生动物的习俗，不吃法律法规保护、容易传播疾病或者未经检疫的野生动物及其制品", .require⟩
theorem cases_27e71cb82a11_21 : Cases norm_27e71cb82a11_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　各级人民政府应当组织开展卫生城市、卫生镇街、卫生乡村、卫生单位创建工作，按照国家有关标准，制定和实施卫生创建规划和计划。 -/
def norm_27e71cb82a11_27 : Norm := ⟨"各级人民政府", "组织开展卫生城市、卫生镇街、卫生乡村、卫生单位创建工作，按照国家有关标准，制定和实施卫生创建规划和计划", .require⟩
theorem cases_27e71cb82a11_27 : Cases norm_27e71cb82a11_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　各级人民政府应当推进健康城市、健康乡村建设，编制发展规划，推进重点健康治理项目，促进城乡建设与人民健康协调发展。 -/
def norm_27e71cb82a11_28 : Norm := ⟨"各级人民政府", "推进健康城市、健康乡村建设，编制发展规划，推进重点健康治理项目，促进城乡建设与人民健康协调发展", .require⟩
theorem cases_27e71cb82a11_28 : Cases norm_27e71cb82a11_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　各级人民政府应当因地制宜，统筹考虑布局、面积、通风、采光、标识、方便实用、节能环保等方面因素规划建设城乡厕所。 -/
def norm_27e71cb82a11_30 : Norm := ⟨"各级人民政府", "因地制宜，统筹考虑布局、面积、通风、采光、标识、方便实用、节能环保等方面因素规划建设城乡厕所", .require⟩
theorem cases_27e71cb82a11_30 : Cases norm_27e71cb82a11_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　省人民政府有关主管部门应当制定农村公共厕所建设标准，加快推进农村公共厕所建设。 -/
def norm_27e71cb82a11_32 : Norm := ⟨"省人民政府有关主管部门", "制定农村公共厕所建设标准，加快推进农村公共厕所建设", .require⟩
theorem cases_27e71cb82a11_32 : Cases norm_27e71cb82a11_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　地级以上市人民政府应当对本行政区域内厕所产权归属和管理情况进行调查登记，健全厕所日常管理制度和厕所资源共享机制，加强厕所运营规范化管理和监督。 -/
def norm_27e71cb82a11_33 : Norm := ⟨"地级以上市人民政府", "对本行政区域内厕所产权归属和管理情况进行调查登记，健全厕所日常管理制度和厕所资源共享机制，加强厕所运营规范化管理和监督", .require⟩
theorem cases_27e71cb82a11_33 : Cases norm_27e71cb82a11_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　各级人民政府应当引导和支持与厕所建设管理相关的科技研发和成果转化，采取有效措施支持厕所设施设备生产企业发展，鼓励新建和改建厕所使用绿色环保材料和新型技术，鼓励运用互联网技术，提供厕所定位导航、信息发布和接受公众投诉等服务。 -/
def norm_27e71cb82a11_34 : Norm := ⟨"各级人民政府", "引导和支持与厕所建设管理相关的科技研发和成果转化，采取有效措施支持厕所设施设备生产企业发展，鼓励新建和改建厕所使用绿色环保材料和新型技术，鼓励运用互联网技术，提供厕所定位导航、信息发布和接受公众投诉等服务", .require⟩
theorem cases_27e71cb82a11_34 : Cases norm_27e71cb82a11_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　各级人民政府应当将城乡公共厕所建设管理所需经费纳入地方财政预算，加大对厕所建设管理的财政投入力度,引导社会资本参与公共厕所建设和运营管理。 -/
def norm_27e71cb82a11_35 : Norm := ⟨"各级人民政府", "将城乡公共厕所建设管理所需经费纳入地方财政预算，加大对厕所建设管理的财政投入力度,引导社会资本参与公共厕所建设和运营管理", .require⟩
theorem cases_27e71cb82a11_35 : Cases norm_27e71cb82a11_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　各级人民政府应当在节假日和重大活动等人流密集的场所，设置移动环保公共厕所，满足公众用厕需求。 -/
def norm_27e71cb82a11_37 : Norm := ⟨"各级人民政府", "在节假日和重大活动等人流密集的场所，设置移动环保公共厕所，满足公众用厕需求", .require⟩
theorem cases_27e71cb82a11_37 : Cases norm_27e71cb82a11_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　各级人民政府应当利用各种媒体平台、多种宣传形式在全社会开展文明如厕宣传活动，结合爱国卫生月、世界厕所日、全球洗手日等主题活动，引导社会公众爱护公共厕所设施设备，培养文明如厕行为习惯。 -/
def norm_27e71cb82a11_38 : Norm := ⟨"各级人民政府", "利用各种媒体平台、多种宣传形式在全社会开展文明如厕宣传活动，结合爱国卫生月、世界厕所日、全球洗手日等主题活动，引导社会公众爱护公共厕所设施设备，培养文明如厕行为习惯", .require⟩
theorem cases_27e71cb82a11_38 : Cases norm_27e71cb82a11_38 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　各级人民政府应当组织全社会采取以环境治理为主的病媒生物综合预防控制措施，消灭老鼠、苍蝇、蚊子、蟑螂等病媒生物，消除病媒生物孳生条件。 -/
def norm_27e71cb82a11_39 : Norm := ⟨"各级人民政府", "组织全社会采取以环境治理为主的病媒生物综合预防控制措施，消灭老鼠、苍蝇、蚊子、蟑螂等病媒生物，消除病媒生物孳生条件", .require⟩
theorem cases_27e71cb82a11_39 : Cases norm_27e71cb82a11_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　各级疾病预防控制机构应当组织开展病媒生物种群分布、密度和抗药性监测，建立病媒生物监测网络，定期开展风险评估、风险报告和控制效果评价，并及时将监测结果报告当地爱卫会。 -/
def norm_27e71cb82a11_41 : Norm := ⟨"各级疾病预防控制机构", "组织开展病媒生物种群分布、密度和抗药性监测，建立病媒生物监测网络，定期开展风险评估、风险报告和控制效果评价，并及时将监测结果报告当地爱卫会", .require⟩
theorem cases_27e71cb82a11_41 : Cases norm_27e71cb82a11_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　单位和个人应当保持室内外清洁卫生，完善防鼠、防蝇、防蚊、防蟑螂设施，及时清除积水、垃圾，密封粪池并定期清理，消除病媒生物及其孳生条件，将病媒生物密度控制在国家规定的标准范围内。 -/
def norm_27e71cb82a11_42 : Norm := ⟨"单位和个人", "保持室内外清洁卫生，完善防鼠、防蝇、防蚊、防蟑螂设施，及时清除积水、垃圾，密封粪池并定期清理，消除病媒生物及其孳生条件，将病媒生物密度控制在国家规定的标准范围内", .require⟩
theorem cases_27e71cb82a11_42 : Cases norm_27e71cb82a11_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　县级以上人民政府应当结合农村改厕、垃圾与粪便管理、环境改造工作，加强农村病媒生物预防控制工作，清除病媒孳生地。 -/
def norm_27e71cb82a11_45 : Norm := ⟨"县级以上人民政府", "结合农村改厕、垃圾与粪便管理、环境改造工作，加强农村病媒生物预防控制工作，清除病媒孳生地", .require⟩
theorem cases_27e71cb82a11_45 : Cases norm_27e71cb82a11_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　各级人民政府应当引导和支持病媒生物预防控制相关基础研究和应用技术研究，鼓励科研成果转化，鼓励安全绿色环保消杀药物研发和新型技术应用。 -/
def norm_27e71cb82a11_47 : Norm := ⟨"各级人民政府", "引导和支持病媒生物预防控制相关基础研究和应用技术研究，鼓励科研成果转化，鼓励安全绿色环保消杀药物研发和新型技术应用", .require⟩
theorem cases_27e71cb82a11_47 : Cases norm_27e71cb82a11_47 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　各级爱卫会相关成员单位应当组织开展多种形式的控制吸烟宣传教育工作，增强全社会营造无烟环境的意识。 -/
def norm_27e71cb82a11_53 : Norm := ⟨"各级爱卫会相关成员单位", "组织开展多种形式的控制吸烟宣传教育工作，增强全社会营造无烟环境的意识", .require⟩
theorem cases_27e71cb82a11_53 : Cases norm_27e71cb82a11_53 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　各级人民政府应当制定和实施健康促进与教育工作规划，加强健康促进与教育人才和网络建设，组织全社会开展健康教育活动。 -/
def norm_27e71cb82a11_55 : Norm := ⟨"各级人民政府", "制定和实施健康促进与教育工作规划，加强健康促进与教育人才和网络建设，组织全社会开展健康教育活动", .require⟩
theorem cases_27e71cb82a11_55 : Cases norm_27e71cb82a11_55 .aligned .opposed := obligation _ _

/- 原文节选　第六十条　各级人民政府应当强化对城乡厕所建设管理工作的监督检查，加强对厕所建设管理等爱国卫生工作的考核。 -/
def norm_27e71cb82a11_60 : Norm := ⟨"各级人民政府", "强化对城乡厕所建设管理工作的监督检查，加强对厕所建设管理等爱国卫生工作的考核", .require⟩
theorem cases_27e71cb82a11_60 : Cases norm_27e71cb82a11_60 .aligned .opposed := obligation _ _

/- 《广东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c5d2c34971bef
-/
/- 原文节选　第三条　各级人民政府应当规范物业管理工作，保障业主对物业依法享有的管理权，促进物业管理向专业化、市场化发展，鼓励采用新技术、新方法，提高物业管理和服务水平。 -/
def norm_ed8512bba398_3 : Norm := ⟨"各级人民政府", "规范物业管理工作，保障业主对物业依法享有的管理权，促进物业管理向专业化、市场化发展，鼓励采用新技术、新方法，提高物业管理和服务水平", .require⟩
theorem cases_ed8512bba398_3 : Cases norm_ed8512bba398_3 .aligned .opposed := obligation _ _

/- 原文节选　第六条　物业管理行业协会应当依法加强行业自律管理，规范行业行为，维护市场秩序和公平竞争，建立物业服务企业及其从业人员诚信档案，督促其依法、诚信经营和服务，促进行业健康发展。 -/
def norm_ed8512bba398_6 : Norm := ⟨"物业管理行业协会", "依法加强行业自律管理，规范行业行为，维护市场秩序和公平竞争，建立物业服务企业及其从业人员诚信档案，督促其依法、诚信经营和服务，促进行业健康发展", .require⟩
theorem cases_ed8512bba398_6 : Cases norm_ed8512bba398_6 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　县级以上人民政府城乡规划行政主管部门应当在审批建设工程规划许可证时，按前条规定明确物业服务用房的位置和面积。 -/
def norm_ed8512bba398_39 : Norm := ⟨"县级以上人民政府城乡规划行政主管部门", "在审批建设工程规划许可证时，按前条规定明确物业服务用房的位置和面积", .require⟩
theorem cases_ed8512bba398_39 : Cases norm_ed8512bba398_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　物业服务企业应当听取业主、物业使用人对物业管理服务的意见和建议，及时处理业主投诉，改进物业管理服务。 -/
def norm_ed8512bba398_43 : Norm := ⟨"物业服务企业", "听取业主、物业使用人对物业管理服务的意见和建议，及时处理业主投诉，改进物业管理服务", .require⟩
theorem cases_ed8512bba398_43 : Cases norm_ed8512bba398_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　物业服务企业应当按照法律法规的规定和物业服务合同的约定，为业主提供服务，并配合政府有关部门、街道办事处、乡镇人民政府开展社区服务和社区文化活动。 -/
def norm_ed8512bba398_45 : Norm := ⟨"物业服务企业", "按照法律法规的规定和物业服务合同的约定，为业主提供服务，并配合政府有关部门、街道办事处、乡镇人民政府开展社区服务和社区文化活动", .require⟩
theorem cases_ed8512bba398_45 : Cases norm_ed8512bba398_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　物业服务企业应当明码标价，将服务内容、服务标准以及收费项目、收费标准等有关情况在物业管理区域的显著位置进行公示。 -/
def norm_ed8512bba398_46 : Norm := ⟨"物业服务企业", "明码标价，将服务内容、服务标准以及收费项目、收费标准等有关情况在物业管理区域的显著位置进行公示", .require⟩
theorem cases_ed8512bba398_46 : Cases norm_ed8512bba398_46 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　业主委员会应当督促物业服务企业按照物业服务合同的约定做好物业管理服务，协调、处理业主、物业使用人对物业管理服务的投诉。 -/
def norm_ed8512bba398_52 : Norm := ⟨"业主委员会", "督促物业服务企业按照物业服务合同的约定做好物业管理服务，协调、处理业主、物业使用人对物业管理服务的投诉", .require⟩
theorem cases_ed8512bba398_52 : Cases norm_ed8512bba398_52 .aligned .opposed := obligation _ _

/- 《广东省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d17a7a111b
-/
/- 原文节选　第五条　县级以上人民政府应当加强对特种设备安全工作的领导，建立协调机制，健全应急救助机制，及时协调解决特种设备安全监督管理中存在的问题，并将特种设备安全工作纳入安全生产责任制考核。 -/
def norm_ecbb29321be5_5 : Norm := ⟨"县级以上人民政府", "加强对特种设备安全工作的领导，建立协调机制，健全应急救助机制，及时协调解决特种设备安全监督管理中存在的问题，并将特种设备安全工作纳入安全生产责任制考核", .require⟩
theorem cases_ecbb29321be5_5 : Cases norm_ecbb29321be5_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　特种设备行业协会应当加强行业自律，推进行业诚信体系建设，提高特种设备安全行业管理水平。 -/
def norm_ecbb29321be5_6 : Norm := ⟨"特种设备行业协会", "加强行业自律，推进行业诚信体系建设，提高特种设备安全行业管理水平", .require⟩
theorem cases_ecbb29321be5_6 : Cases norm_ecbb29321be5_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　特种设备安全监督管理部门应当加强特种设备安全宣传教育，普及特种设备安全知识，增强社会公众的特种设备安全意识。 -/
def norm_ecbb29321be5_7 : Norm := ⟨"特种设备安全监督管理部门", "加强特种设备安全宣传教育，普及特种设备安全知识，增强社会公众的特种设备安全意识", .require⟩
theorem cases_ecbb29321be5_7 : Cases norm_ecbb29321be5_7 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　大型游乐设施的制造单位应当明确整机或者重要部件的使用年限，附使用维护保养说明，并在使用年限届满九十日前书面告知使用管理人。 -/
def norm_ecbb29321be5_16 : Norm := ⟨"大型游乐设施的制造单位", "明确整机或者重要部件的使用年限，附使用维护保养说明，并在使用年限届满九十日前书面告知使用管理人", .require⟩
theorem cases_ecbb29321be5_16 : Cases norm_ecbb29321be5_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　特种设备使用管理人应当在特种设备的显著位置设置使用登记标志。 -/
def norm_ecbb29321be5_24 : Norm := ⟨"特种设备使用管理人", "在特种设备的显著位置设置使用登记标志", .require⟩
theorem cases_ecbb29321be5_24 : Cases norm_ecbb29321be5_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　特种设备使用管理人应当组织开展特种设备安全使用风险分析，采取有效措施防控风险，保证特种设备的安全使用。 -/
def norm_ecbb29321be5_25 : Norm := ⟨"特种设备使用管理人", "组织开展特种设备安全使用风险分析，采取有效措施防控风险，保证特种设备的安全使用", .require⟩
theorem cases_ecbb29321be5_25 : Cases norm_ecbb29321be5_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　大型游乐设施使用管理人应当在整机或者重要部件使用年限届满前约请制造单位完成安全评估。 -/
def norm_ecbb29321be5_29 : Norm := ⟨"大型游乐设施使用管理人", "在整机或者重要部件使用年限届满前约请制造单位完成安全评估", .require⟩
theorem cases_ecbb29321be5_29 : Cases norm_ecbb29321be5_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　特种设备使用管理人应当建立岗位责任、隐患治理、应急救援等安全管理制度，健全特种设备事故风险防范机制，保障公众安全。 -/
def norm_ecbb29321be5_30 : Norm := ⟨"特种设备使用管理人", "建立岗位责任、隐患治理、应急救援等安全管理制度，健全特种设备事故风险防范机制，保障公众安全", .require⟩
theorem cases_ecbb29321be5_30 : Cases norm_ecbb29321be5_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　特种设备使用管理人应当按照有关安全技术规范、标准和使用维护保养说明的要求进行日常维护保养，或者委托取得相应制造、安装、改造、修理资质的单位进行维护保养。 -/
def norm_ecbb29321be5_31 : Norm := ⟨"特种设备使用管理人", "按照有关安全技术规范、标准和使用维护保养说明的要求进行日常维护保养，或者委托取得相应制造、安装、改造、修理资质的单位进行维护保养", .require⟩
theorem cases_ecbb29321be5_31 : Cases norm_ecbb29321be5_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　特种设备安全监督管理部门应当对从事特种设备活动的单位和个人建立违法行为记录档案，并依法向社会公开。 -/
def norm_ecbb29321be5_39 : Norm := ⟨"特种设备安全监督管理部门", "对从事特种设备活动的单位和个人建立违法行为记录档案，并依法向社会公开", .require⟩
theorem cases_ecbb29321be5_39 : Cases norm_ecbb29321be5_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　特种设备安全监督管理部门应当建立安全监察情况记录制度，对安全监察的内容、发现的问题及处理情况作出记录。 -/
def norm_ecbb29321be5_43 : Norm := ⟨"特种设备安全监督管理部门", "建立安全监察情况记录制度，对安全监察的内容、发现的问题及处理情况作出记录", .require⟩
theorem cases_ecbb29321be5_43 : Cases norm_ecbb29321be5_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　县级以上人民政府及其特种设备安全监督管理部门应当组织制定特种设备事故应急预案，纳入政府应急处置与救援体系。 -/
def norm_ecbb29321be5_48 : Norm := ⟨"县级以上人民政府及其特种设备安全监督管理部门", "组织制定特种设备事故应急预案，纳入政府应急处置与救援体系", .require⟩
theorem cases_ecbb29321be5_48 : Cases norm_ecbb29321be5_48 .aligned .opposed := obligation _ _

/- 《广东省环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a210958ccf05c0
-/
/- 原文节选　第八条　各级人民政府应当建立农业和农村生态环境保护协调机制，加强对农业和农村生态环境统一规划和综合治理，安排一定比例的生态环境保护专项资金用于农村生态环境保护，推广生态农业，防止农业面源污染。 -/
def norm_64dad8361302_8 : Norm := ⟨"各级人民政府", "建立农业和农村生态环境保护协调机制，加强对农业和农村生态环境统一规划和综合治理，安排一定比例的生态环境保护专项资金用于农村生态环境保护，推广生态农业，防止农业面源污染", .require⟩
theorem cases_64dad8361302_8 : Cases norm_64dad8361302_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　农业生产经营者应当科学合理安全使用肥料、农药、兽药、饲料和饲料添加剂、农用薄膜等农业投入品，控制农药、兽药、化肥等的使用量。 -/
def norm_64dad8361302_9 : Norm := ⟨"农业生产经营者", "科学合理安全使用肥料、农药、兽药、饲料和饲料添加剂、农用薄膜等农业投入品，控制农药、兽药、化肥等的使用量", .require⟩
theorem cases_64dad8361302_9 : Cases norm_64dad8361302_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　各级人民政府应当加强饮用水水源保护，保障饮用水的安全、清洁。 -/
def norm_64dad8361302_11 : Norm := ⟨"各级人民政府", "加强饮用水水源保护，保障饮用水的安全、清洁", .require⟩
theorem cases_64dad8361302_11 : Cases norm_64dad8361302_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　沿海县级以上人民政府应当完善沿海城镇污水集中处理设施，实行污水集中处理，达标排放。 -/
def norm_64dad8361302_13 : Norm := ⟨"沿海县级以上人民政府", "完善沿海城镇污水集中处理设施，实行污水集中处理，达标排放", .require⟩
theorem cases_64dad8361302_13 : Cases norm_64dad8361302_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县级以上人民政府有关部门应当加强对新污染物的调查监测和协同治理，采取有效措施降低新污染物环境风险。 -/
def norm_64dad8361302_20 : Norm := ⟨"县级以上人民政府有关部门", "加强对新污染物的调查监测和协同治理，采取有效措施降低新污染物环境风险", .require⟩
theorem cases_64dad8361302_20 : Cases norm_64dad8361302_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　各级人民政府应当加强本行政区域内自然资源开发活动的生态保护，明确治理责任，落实治理资金和治理措施。 -/
def norm_64dad8361302_21 : Norm := ⟨"各级人民政府", "加强本行政区域内自然资源开发活动的生态保护，明确治理责任，落实治理资金和治理措施", .require⟩
theorem cases_64dad8361302_21 : Cases norm_64dad8361302_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　省人民政府应当对生态优化区域实行以鼓励生态发展为基本导向的生态激励型财政机制。 -/
def norm_64dad8361302_22 : Norm := ⟨"省人民政府", "对生态优化区域实行以鼓励生态发展为基本导向的生态激励型财政机制", .require⟩
theorem cases_64dad8361302_22 : Cases norm_64dad8361302_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　负有生态环境保护监督管理职责的部门应当公布电话、电子邮箱等高效便捷的举报渠道，方便公众举报。 -/
def norm_64dad8361302_24 : Norm := ⟨"负有生态环境保护监督管理职责的部门", "公布电话、电子邮箱等高效便捷的举报渠道，方便公众举报", .require⟩
theorem cases_64dad8361302_24 : Cases norm_64dad8361302_24 .aligned .opposed := obligation _ _

/- 《广东省现代企业制度建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a48d35f800219
-/
/- 原文节选　第三条　县级以上人民政府应当落实促进中国特色现代企业制度建设的有关工作部署，协调解决工作中遇到的重大问题。 -/
def norm_ddb64f830ec8_3 : Norm := ⟨"县级以上人民政府", "落实促进中国特色现代企业制度建设的有关工作部署，协调解决工作中遇到的重大问题", .require⟩
theorem cases_ddb64f830ec8_3 : Cases norm_ddb64f830ec8_3 .aligned .opposed := obligation _ _

/- 原文节选　第七条　国有企业应当根据功能定位逐步调整优化股权结构，形成股权结构多元、股东行为规范、内部约束有效、运行高效灵活的经营机制。 -/
def norm_ddb64f830ec8_7 : Norm := ⟨"国有企业", "根据功能定位逐步调整优化股权结构，形成股权结构多元、股东行为规范、内部约束有效、运行高效灵活的经营机制", .require⟩
theorem cases_ddb64f830ec8_7 : Cases norm_ddb64f830ec8_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　国有企业应当完善权责法定、权责透明、协调运转、有效制衡的公司治理机制，规范决策、执行、监督等各环节要求。 -/
def norm_ddb64f830ec8_8 : Norm := ⟨"国有企业", "完善权责法定、权责透明、协调运转、有效制衡的公司治理机制，规范决策、执行、监督等各环节要求", .require⟩
theorem cases_ddb64f830ec8_8 : Cases norm_ddb64f830ec8_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　设立公司应当依法制定公司章程，强化公司章程在公司治理中的基础作用，规范公司运作和股东、董事、监事、高级管理人员权责。 -/
def norm_ddb64f830ec8_9 : Norm := ⟨"设立公司", "依法制定公司章程，强化公司章程在公司治理中的基础作用，规范公司运作和股东、董事、监事、高级管理人员权责", .require⟩
theorem cases_ddb64f830ec8_9 : Cases norm_ddb64f830ec8_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　履行出资人职责的机构应当根据实际情况健全外部董事制度，规范外部董事的推荐、选聘、委派、管理、考核评价和激励约束，保障外部董事知情权、表决权、监督权、建议权。 -/
def norm_ddb64f830ec8_12 : Norm := ⟨"履行出资人职责的机构", "根据实际情况健全外部董事制度，规范外部董事的推荐、选聘、委派、管理、考核评价和激励约束，保障外部董事知情权、表决权、监督权、建议权", .require⟩
theorem cases_ddb64f830ec8_12 : Cases norm_ddb64f830ec8_12 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　县级以上人民政府及有关部门应当推动完善市场准入制度，优化新业态新领域市场准入环境，推进基础设施竞争性领域、重要应用场景向企业公平开放。 -/
def norm_ddb64f830ec8_33 : Norm := ⟨"县级以上人民政府及有关部门", "推动完善市场准入制度，优化新业态新领域市场准入环境，推进基础设施竞争性领域、重要应用场景向企业公平开放", .require⟩
theorem cases_ddb64f830ec8_33 : Cases norm_ddb64f830ec8_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　县级以上人民政府及有关部门应当支持企业完善人才制度，建立健全以创新能力、质量、实效、贡献为导向的人才评价体系，健全企业与高等学校、科研院所人才双向交流机制，完善产教融合、校企合作激励政策，支持企业建立完善高级管理人员教育培训制度。 -/
def norm_ddb64f830ec8_34 : Norm := ⟨"县级以上人民政府及有关部门", "支持企业完善人才制度，建立健全以创新能力、质量、实效、贡献为导向的人才评价体系，健全企业与高等学校、科研院所人才双向交流机制，完善产教融合、校企合作激励政策，支持企业建立完善高级管理人员教育培训制度", .require⟩
theorem cases_ddb64f830ec8_34 : Cases norm_ddb64f830ec8_34 .aligned .opposed := obligation _ _

/- 《广东省生态环境教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b37aa90d11cd9
-/
/- 原文节选　第四条　县级以上人民政府应当加强对生态环境教育工作的领导，统筹做好生态环境教育经费保障，将生态环境教育纳入相关规划，并作为生态环境保护目标责任考核内容。 -/
def norm_0e0f04755d60_4 : Norm := ⟨"县级以上人民政府", "加强对生态环境教育工作的领导，统筹做好生态环境教育经费保障，将生态环境教育纳入相关规划，并作为生态环境保护目标责任考核内容", .require⟩
theorem cases_0e0f04755d60_4 : Cases norm_0e0f04755d60_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　省人民政府生态环境主管部门应当会同教育、人力资源社会保障等有关部门建立生态环境教育标准和测评体系，组织开展生态环境教育师资培养和课程开发，在数字政府体系框架下建设学习平台，并向社会共享教育资源。 -/
def norm_0e0f04755d60_6 : Norm := ⟨"省人民政府生态环境主管部门", "会同教育、人力资源社会保障等有关部门建立生态环境教育标准和测评体系，组织开展生态环境教育师资培养和课程开发，在数字政府体系框架下建设学习平台，并向社会共享教育资源", .require⟩
theorem cases_0e0f04755d60_6 : Cases norm_0e0f04755d60_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　生态环境主管部门应当会同有关部门组织编写面向不同群体的生态环境教育资料。 -/
def norm_0e0f04755d60_7 : Norm := ⟨"生态环境主管部门", "会同有关部门组织编写面向不同群体的生态环境教育资料", .require⟩
theorem cases_0e0f04755d60_7 : Cases norm_0e0f04755d60_7 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　教育主管部门应当推动生态环境教育融入学校、幼儿园教育内容。 -/
def norm_0e0f04755d60_11 : Norm := ⟨"教育主管部门", "推动生态环境教育融入学校、幼儿园教育内容", .require⟩
theorem cases_0e0f04755d60_11 : Cases norm_0e0f04755d60_11 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　生态环境主管部门和其他负有生态环境保护监督管理职责的部门应当加强宣传生态环境法律法规和知识，通过环境信息公开、现场教育、约谈教育等方式强化生态环境教育工作，并将监督管理对象开展生态环境教育的情况纳入日常监督管理内容。 -/
def norm_0e0f04755d60_15 : Norm := ⟨"生态环境主管部门和其他负有生态环境保护监督管理职责的部门", "加强宣传生态环境法律法规和知识，通过环境信息公开、现场教育、约谈教育等方式强化生态环境教育工作，并将监督管理对象开展生态环境教育的情况纳入日常监督管理内容", .require⟩
theorem cases_0e0f04755d60_15 : Cases norm_0e0f04755d60_15 .aligned .opposed := obligation _ _

end LocalLaw.Duty
