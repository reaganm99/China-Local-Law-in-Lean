import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《中国（重庆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd257baec4887
-/
/- 原文节选　第六条　市人民政府应当在自贸试验区建立权责分工明确、区域协同配合、运转有序高效、信息公开透明的行政管理体制，统筹协调自贸试验区与市内国家级开发区、重要功能区的协同发展，实现优势互补、政策互惠、资源共享、相互促进。 -/
def norm_13bb0ee18277_6 : Norm := ⟨"市人民政府", "在自贸试验区建立权责分工明确、区域协同配合、运转有序高效、信息公开透明的行政管理体制，统筹协调自贸试验区与市内国家级开发区、重要功能区的协同发展，实现优势互补、政策互惠、资源共享、相互促进", .require⟩
theorem cases_13bb0ee18277_6 : Cases norm_13bb0ee18277_6 .aligned .opposed := obligation _ _

/- 《重庆市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d986877e5f66
-/
/- 原文节选　第七条　市人民政府应当加强跨区域专利合作机制建设，强化专利保护协作、纠纷解决、信息共享、学术研究、人才培养等工作，服务推动成渝地区双城经济圈、西部陆海新通道建设等重大战略。 -/
def norm_c490ba76abd3_7 : Norm := ⟨"市人民政府", "加强跨区域专利合作机制建设，强化专利保护协作、纠纷解决、信息共享、学术研究、人才培养等工作，服务推动成渝地区双城经济圈、西部陆海新通道建设等重大战略", .require⟩
theorem cases_c490ba76abd3_7 : Cases norm_c490ba76abd3_7 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　被授予专利权的单位应当按照规定或者约定，给予职务发明创造的发明人、设计人以及对专利的实施、转让、许可作出实质贡献的专利管理、技术转移人员奖励和报酬。 -/
def norm_c490ba76abd3_12 : Norm := ⟨"被授予专利权的单位", "按照规定或者约定，给予职务发明创造的发明人、设计人以及对专利的实施、转让、许可作出实质贡献的专利管理、技术转移人员奖励和报酬", .require⟩
theorem cases_c490ba76abd3_12 : Cases norm_c490ba76abd3_12 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　任何单位和个人不得假冒专利、侵犯专利权。 -/
def norm_c490ba76abd3_19 : Norm := ⟨"任何单位和个人", "假冒专利、侵犯专利权", .forbid⟩
theorem cases_c490ba76abd3_19 : Cases norm_c490ba76abd3_19 .opposed .aligned := prohibition _ _

/- 原文节选　第二十条　专利管理部门应当依法开展专利侵权纠纷行政裁决、专利纠纷调解，查处假冒专利、违法使用专利标识、为明知是假冒专利提供便利等专利违法行为，保护专利权人合法权益。 -/
def norm_c490ba76abd3_20 : Norm := ⟨"专利管理部门", "依法开展专利侵权纠纷行政裁决、专利纠纷调解，查处假冒专利、违法使用专利标识、为明知是假冒专利提供便利等专利违法行为，保护专利权人合法权益", .require⟩
theorem cases_c490ba76abd3_20 : Cases norm_c490ba76abd3_20 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　专利管理部门应当会同发展改革、教育、科技、经济信息、财政、国资等有关部门建立财政性资金设立的项目产出发明专利评价机制，将评价结果作为有关部门支持、奖励科技创新主体的重要依据。 -/
def norm_c490ba76abd3_31 : Norm := ⟨"专利管理部门", "会同发展改革、教育、科技、经济信息、财政、国资等有关部门建立财政性资金设立的项目产出发明专利评价机制，将评价结果作为有关部门支持、奖励科技创新主体的重要依据", .require⟩
theorem cases_c490ba76abd3_31 : Cases norm_c490ba76abd3_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　市专利管理部门应当推动专利快速审查，为本市重点发展产业和战略性新兴产业等提供专利申请和确权的快速通道。 -/
def norm_c490ba76abd3_33 : Norm := ⟨"市专利管理部门", "推动专利快速审查，为本市重点发展产业和战略性新兴产业等提供专利申请和确权的快速通道", .require⟩
theorem cases_c490ba76abd3_33 : Cases norm_c490ba76abd3_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　市专利管理部门应当会同市发展改革、科技、经济信息等有关部门完善专利导航服务，对重点行业、领域的专利信息开展分析，定期发布专利导航成果，建立专利导航项目成果数据库，为宏观决策、产业规划、企业经营、技术研发和人才管理等活动提供指引。 -/
def norm_c490ba76abd3_35 : Norm := ⟨"市专利管理部门", "会同市发展改革、科技、经济信息等有关部门完善专利导航服务，对重点行业、领域的专利信息开展分析，定期发布专利导航成果，建立专利导航项目成果数据库，为宏观决策、产业规划、企业经营、技术研发和人才管理等活动提供指引", .require⟩
theorem cases_c490ba76abd3_35 : Cases norm_c490ba76abd3_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　市专利管理和相关部门应当提供海外专利纠纷应对指导、维权援助等服务，提升企业应对海外专利纠纷的能力。 -/
def norm_c490ba76abd3_37 : Norm := ⟨"市专利管理和相关部门", "提供海外专利纠纷应对指导、维权援助等服务，提升企业应对海外专利纠纷的能力", .require⟩
theorem cases_c490ba76abd3_37 : Cases norm_c490ba76abd3_37 .aligned .opposed := obligation _ _

/- 《重庆市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de0f8c1612a29
-/
/- 原文节选　第六条　中医药行业组织应当加强行业自律，建立健全行业规范，推动行业诚信体系建设，发挥在技术咨询、学术交流等方面的作用，引导和督促成员依法开展活动。 -/
def norm_d630eb2dfddc_6 : Norm := ⟨"中医药行业组织", "加强行业自律，建立健全行业规范，推动行业诚信体系建设，发挥在技术咨询、学术交流等方面的作用，引导和督促成员依法开展活动", .require⟩
theorem cases_d630eb2dfddc_6 : Cases norm_d630eb2dfddc_6 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市中医药主管部门应当加快中医药数据体系建设，建立跨医疗机构中西医协作的数据共享交换机制。 -/
def norm_d630eb2dfddc_17 : Norm := ⟨"市中医药主管部门", "加快中医药数据体系建设，建立跨医疗机构中西医协作的数据共享交换机制", .require⟩
theorem cases_d630eb2dfddc_17 : Cases norm_d630eb2dfddc_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　中医医疗机构应当按照国家和本市医疗机构管理有关规定分类办理审批或者备案手续，根据审批或者备案范围开展诊疗活动，加强对依法执业、医疗质量、医疗安全的管理。 -/
def norm_d630eb2dfddc_18 : Norm := ⟨"中医医疗机构", "按照国家和本市医疗机构管理有关规定分类办理审批或者备案手续，根据审批或者备案范围开展诊疗活动，加强对依法执业、医疗质量、医疗安全的管理", .require⟩
theorem cases_d630eb2dfddc_18 : Cases norm_d630eb2dfddc_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市人民政府应当加强本市中药材资源保护利用，组织有关部门对本市中药材资源进行定期普查和动态监测，发展现代中药流通体系，促进中药产业转型升级。 -/
def norm_d630eb2dfddc_26 : Norm := ⟨"市人民政府", "加强本市中药材资源保护利用，组织有关部门对本市中药材资源进行定期普查和动态监测，发展现代中药流通体系，促进中药产业转型升级", .require⟩
theorem cases_d630eb2dfddc_26 : Cases norm_d630eb2dfddc_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　市药品监督管理部门应当定期对地方中药饮片炮制规范的实施情况进行评估，并根据评估情况及时修改完善，进一步提高中药饮片质量管理水平。 -/
def norm_d630eb2dfddc_31 : Norm := ⟨"市药品监督管理部门", "定期对地方中药饮片炮制规范的实施情况进行评估，并根据评估情况及时修改完善，进一步提高中药饮片质量管理水平", .require⟩
theorem cases_d630eb2dfddc_31 : Cases norm_d630eb2dfddc_31 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　市中医药主管部门应当挖掘整理并妥善保护濒临失传的中医药古籍文献、经典名方、民间验方秘方、中医特色诊疗方法和技术，支持高等院校、科研机构、医疗机构等对其进行整理研究和开发利用。 -/
def norm_d630eb2dfddc_40 : Norm := ⟨"市中医药主管部门", "挖掘整理并妥善保护濒临失传的中医药古籍文献、经典名方、民间验方秘方、中医特色诊疗方法和技术，支持高等院校、科研机构、医疗机构等对其进行整理研究和开发利用", .require⟩
theorem cases_d630eb2dfddc_40 : Cases norm_d630eb2dfddc_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　市中医药主管部门应当完善中西医结合人才培养政策措施，培养高层次中西医结合人才和能够提供中医药服务的基层全科医生，支持有条件的医疗机构和高等院校开展中西医结合系统培训。 -/
def norm_d630eb2dfddc_45 : Norm := ⟨"市中医药主管部门", "完善中西医结合人才培养政策措施，培养高层次中西医结合人才和能够提供中医药服务的基层全科医生，支持有条件的医疗机构和高等院校开展中西医结合系统培训", .require⟩
theorem cases_d630eb2dfddc_45 : Cases norm_d630eb2dfddc_45 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　市医疗保障部门应当按照法定价格管理权限，科学合理确定、定期评估和动态调整中医医疗服务的收费项目和标准，体现中医药临床价值和技术劳务价值。 -/
def norm_d630eb2dfddc_52 : Norm := ⟨"市医疗保障部门", "按照法定价格管理权限，科学合理确定、定期评估和动态调整中医医疗服务的收费项目和标准，体现中医药临床价值和技术劳务价值", .require⟩
theorem cases_d630eb2dfddc_52 : Cases norm_d630eb2dfddc_52 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　市医疗保障部门应当按照国家规定，将符合条件的中医医疗机构纳入基本医疗保险定点医疗机构范围，将符合条件的中医诊疗项目、中药饮片、中成药和中药制剂纳入基本医疗保险基金支付范围。 -/
def norm_d630eb2dfddc_53 : Norm := ⟨"市医疗保障部门", "按照国家规定，将符合条件的中医医疗机构纳入基本医疗保险定点医疗机构范围，将符合条件的中医诊疗项目、中药饮片、中成药和中药制剂纳入基本医疗保险基金支付范围", .require⟩
theorem cases_d630eb2dfddc_53 : Cases norm_d630eb2dfddc_53 .aligned .opposed := obligation _ _

/- 《重庆市中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4cc9e822fb3
-/
/- 原文节选　第九条　中小企业应当践行社会主义核心价值观，遵守劳动用工、安全生产、职业卫生、社会保障、资源环境、绿色低碳、质量标准、知识产权、财政税收、公平竞争等方面的法律法规，诚实守信经营，维护社会公共利益，承担社会责任。 -/
def norm_01a011b1d5d0_9 : Norm := ⟨"中小企业", "践行社会主义核心价值观，遵守劳动用工、安全生产、职业卫生、社会保障、资源环境、绿色低碳、质量标准、知识产权、财政税收、公平竞争等方面的法律法规，诚实守信经营，维护社会公共利益，承担社会责任", .require⟩
theorem cases_01a011b1d5d0_9 : Cases norm_01a011b1d5d0_9 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　税务机关应当优化税费征管流程，主动帮助中小企业享受税费优惠政策，优化税务执法方式，注重包容审慎监管。 -/
def norm_01a011b1d5d0_14 : Norm := ⟨"税务机关", "优化税费征管流程，主动帮助中小企业享受税费优惠政策，优化税务执法方式，注重包容审慎监管", .require⟩
theorem cases_01a011b1d5d0_14 : Cases norm_01a011b1d5d0_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　国家金融管理部门派驻重庆管理机构应当落实国家制定的小型微型企业金融服务差异化监管政策，引导金融机构完善适合小型微型企业的信贷制度，提高小型微型企业不良贷款容忍度，增加小型微型企业融资规模和比重，扩大信用贷款、中长期贷款、无还本续贷规模和首贷户覆盖面。 -/
def norm_01a011b1d5d0_16 : Norm := ⟨"国家金融管理部门派驻重庆管理机构", "落实国家制定的小型微型企业金融服务差异化监管政策，引导金融机构完善适合小型微型企业的信贷制度，提高小型微型企业不良贷款容忍度，增加小型微型企业融资规模和比重，扩大信用贷款、中长期贷款、无还本续贷规模和首贷户覆盖面", .require⟩
theorem cases_01a011b1d5d0_16 : Cases norm_01a011b1d5d0_16 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　市经济信息部门应当会同市科技等部门将符合条件的中小企业产品纳入创新产品推荐目录，促进创新产品市场化和产业化。 -/
def norm_01a011b1d5d0_32 : Norm := ⟨"市经济信息部门", "会同市科技等部门将符合条件的中小企业产品纳入创新产品推荐目录，促进创新产品市场化和产业化", .require⟩
theorem cases_01a011b1d5d0_32 : Cases norm_01a011b1d5d0_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　市经济信息部门和区县（自治县）中小企业促进工作综合管理部门应当会同发展改革、科技、财政、商务、国资等部门组织大型企业和中小企业在项目、技术、供需等方面的交流活动，促进中小企业的产品和服务进入大型企业的产业链供应链或者采购系统。 -/
def norm_01a011b1d5d0_35 : Norm := ⟨"市经济信息部门和区县（自治县）中小企业促进工作综合管理部门", "会同发展改革、科技、财政、商务、国资等部门组织大型企业和中小企业在项目、技术、供需等方面的交流活动，促进中小企业的产品和服务进入大型企业的产业链供应链或者采购系统", .require⟩
theorem cases_01a011b1d5d0_35 : Cases norm_01a011b1d5d0_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　政府采购主管部门应当为中小企业参与政府采购提供指导和服务。 -/
def norm_01a011b1d5d0_36 : Norm := ⟨"政府采购主管部门", "为中小企业参与政府采购提供指导和服务", .require⟩
theorem cases_01a011b1d5d0_36 : Cases norm_01a011b1d5d0_36 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　行政机关以及履行公共管理和服务职能的单位应当根据中小企业发展需求，动态调整公共数据开放清单，依法最大限度向社会开放。 -/
def norm_01a011b1d5d0_47 : Norm := ⟨"行政机关以及履行公共管理和服务职能的单位", "根据中小企业发展需求，动态调整公共数据开放清单，依法最大限度向社会开放", .require⟩
theorem cases_01a011b1d5d0_47 : Cases norm_01a011b1d5d0_47 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　统计部门应当会同中小企业促进工作综合管理部门、发展改革、税务、市场监管等部门，按照国家规定对中小企业进行统计监测、分析，定期发布中小企业发展数据，反映中小企业发展运行状况，为制定中小企业政策、中小企业生产经营提供参考。 -/
def norm_01a011b1d5d0_48 : Norm := ⟨"统计部门", "会同中小企业促进工作综合管理部门、发展改革、税务、市场监管等部门，按照国家规定对中小企业进行统计监测、分析，定期发布中小企业发展数据，反映中小企业发展运行状况，为制定中小企业政策、中小企业生产经营提供参考", .require⟩
theorem cases_01a011b1d5d0_48 : Cases norm_01a011b1d5d0_48 .aligned .opposed := obligation _ _

/- 原文节选　第五十七条　市人民政府应当建立健全中小企业发展环境评估指标体系，委托第三方机构定期开展中小企业发展环境评估，并根据评估情况对政策措施进行动态调整。 -/
def norm_01a011b1d5d0_57 : Norm := ⟨"市人民政府", "建立健全中小企业发展环境评估指标体系，委托第三方机构定期开展中小企业发展环境评估，并根据评估情况对政策措施进行动态调整", .require⟩
theorem cases_01a011b1d5d0_57 : Cases norm_01a011b1d5d0_57 .aligned .opposed := obligation _ _

/- 《重庆市义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281514db55c1
-/
/- 原文节选　第五条　教育行政部门应当按照国家规定和社会发展要求改革教育教学内容、课程设置、考试、招生和评价制度，推进实施素质教育。 -/
def norm_309203bf7c3a_5 : Norm := ⟨"教育行政部门", "按照国家规定和社会发展要求改革教育教学内容、课程设置、考试、招生和评价制度，推进实施素质教育", .require⟩
theorem cases_309203bf7c3a_5 : Cases norm_309203bf7c3a_5 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　任何单位和个人不得组织教师和学生参加各种与教育教学无关的欢迎、庆典、集会、商业性演出等社会活动。 -/
def norm_309203bf7c3a_15 : Norm := ⟨"任何单位和个人", "组织教师和学生参加各种与教育教学无关的欢迎、庆典、集会、商业性演出等社会活动", .forbid⟩
theorem cases_309203bf7c3a_15 : Cases norm_309203bf7c3a_15 .opposed .aligned := prohibition _ _

/- 原文节选　第二十二条　区县（自治县）人民政府及其有关部门应当建立健全学校产权登记制度，明确产权关系，加强学校国有资产配置、使用和处置管理。 -/
def norm_309203bf7c3a_22 : Norm := ⟨"区县（自治县）人民政府及其有关部门", "建立健全学校产权登记制度，明确产权关系，加强学校国有资产配置、使用和处置管理", .require⟩
theorem cases_309203bf7c3a_22 : Cases norm_309203bf7c3a_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市人民政府应当根据需要，规划设置专门教育学校，对具有预防未成年人犯罪法规定的严重不良行为的适龄少年实施义务教育，并将其纳入普通学校序列。 -/
def norm_309203bf7c3a_25 : Norm := ⟨"市人民政府", "根据需要，规划设置专门教育学校，对具有预防未成年人犯罪法规定的严重不良行为的适龄少年实施义务教育，并将其纳入普通学校序列", .require⟩
theorem cases_309203bf7c3a_25 : Cases norm_309203bf7c3a_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　学校应当建立健全家长联系制度、社区联系制度、教职工代表大会制度和学生管理制度。 -/
def norm_309203bf7c3a_27 : Norm := ⟨"学校", "建立健全家长联系制度、社区联系制度、教职工代表大会制度和学生管理制度", .require⟩
theorem cases_309203bf7c3a_27 : Cases norm_309203bf7c3a_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　区县（自治县）教育行政部门应当建立教师交流制度，按照核定的编制和岗位，促进教师在城乡之间、学校之间的合作交流与合理流动，逐步实现师资力量均衡化。 -/
def norm_309203bf7c3a_36 : Norm := ⟨"区县（自治县）教育行政部门", "建立教师交流制度，按照核定的编制和岗位，促进教师在城乡之间、学校之间的合作交流与合理流动，逐步实现师资力量均衡化", .require⟩
theorem cases_309203bf7c3a_36 : Cases norm_309203bf7c3a_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　教育行政部门和学校应当建立健全教育教学研究制度，鼓励和支持教师结合本职工作，积极开展教育教学研究，创新教育教学方式，提高教育教学质量。 -/
def norm_309203bf7c3a_39 : Norm := ⟨"教育行政部门和学校", "建立健全教育教学研究制度，鼓励和支持教师结合本职工作，积极开展教育教学研究，创新教育教学方式，提高教育教学质量", .require⟩
theorem cases_309203bf7c3a_39 : Cases norm_309203bf7c3a_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　学校应当关心教师身心健康，每两年至少组织教师进行一次身体健康检查，所需费用纳入各级财政预算。 -/
def norm_309203bf7c3a_41 : Norm := ⟨"学校", "关心教师身心健康，每两年至少组织教师进行一次身体健康检查，所需费用纳入各级财政预算", .require⟩
theorem cases_309203bf7c3a_41 : Cases norm_309203bf7c3a_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　学校应当坚持育人为本、德育为先的原则，寓德育于教育教学之中，加强理想信念、民族精神、时代精神、公民意识、社会主义荣辱观、法制观念、心理健康和日常行为规范等教育，形成学校、家庭、社会相互配合的思想道德教育体系，促进学生养成良好的思想品德和行为习惯。 -/
def norm_309203bf7c3a_43 : Norm := ⟨"学校", "坚持育人为本、德育为先的原则，寓德育于教育教学之中，加强理想信念、民族精神、时代精神、公民意识、社会主义荣辱观、法制观念、心理健康和日常行为规范等教育，形成学校、家庭、社会相互配合的思想道德教育体系，促进学生养成良好的思想品德和行为习惯", .require⟩
theorem cases_309203bf7c3a_43 : Cases norm_309203bf7c3a_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　学校应当全面实施素质教育，改进和创新教育教学方法，调动学生的学习积极性和主动性，优化知识结构，丰富社会实践，强化能力培养，提高学生的学习能力、实践能力和创新能力。 -/
def norm_309203bf7c3a_44 : Norm := ⟨"学校", "全面实施素质教育，改进和创新教育教学方法，调动学生的学习积极性和主动性，优化知识结构，丰富社会实践，强化能力培养，提高学生的学习能力、实践能力和创新能力", .require⟩
theorem cases_309203bf7c3a_44 : Cases norm_309203bf7c3a_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　学校应当加强体育技能培训和疾病预防、青春期知识等健康教育，保证学生在校期间体育锻炼时间每天不少于一小时，提高学生体质健康水平。 -/
def norm_309203bf7c3a_45 : Norm := ⟨"学校", "加强体育技能培训和疾病预防、青春期知识等健康教育，保证学生在校期间体育锻炼时间每天不少于一小时，提高学生体质健康水平", .require⟩
theorem cases_309203bf7c3a_45 : Cases norm_309203bf7c3a_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　学校应当加强音乐、舞蹈、书法和绘画等教学，开展课外文化艺术活动，培养学生的审美情趣和人文素养，提高学生的艺术实践和鉴赏能力。 -/
def norm_309203bf7c3a_46 : Norm := ⟨"学校", "加强音乐、舞蹈、书法和绘画等教学，开展课外文化艺术活动，培养学生的审美情趣和人文素养，提高学生的艺术实践和鉴赏能力", .require⟩
theorem cases_309203bf7c3a_46 : Cases norm_309203bf7c3a_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　学校应当加强和改进综合实践教育，培养学生实践技能、劳动习惯和创新精神。 -/
def norm_309203bf7c3a_47 : Norm := ⟨"学校", "加强和改进综合实践教育，培养学生实践技能、劳动习惯和创新精神", .require⟩
theorem cases_309203bf7c3a_47 : Cases norm_309203bf7c3a_47 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　学校应当加强安全教育，组织学生进行自救、互救和紧急疏散避险等应急演练，增强学生安全防范意识和应急自救等自我保护能力。 -/
def norm_309203bf7c3a_48 : Norm := ⟨"学校", "加强安全教育，组织学生进行自救、互救和紧急疏散避险等应急演练，增强学生安全防范意识和应急自救等自我保护能力", .require⟩
theorem cases_309203bf7c3a_48 : Cases norm_309203bf7c3a_48 .aligned .opposed := obligation _ _

/- 原文节选　第五十四条　市人民政府应当设立义务教育专项经费，加大义务教育专项转移支付力度，重点扶持农村地区、三峡库区、民族地区、边远地区学校和城镇薄弱学校。 -/
def norm_309203bf7c3a_54 : Norm := ⟨"市人民政府", "设立义务教育专项经费，加大义务教育专项转移支付力度，重点扶持农村地区、三峡库区、民族地区、边远地区学校和城镇薄弱学校", .require⟩
theorem cases_309203bf7c3a_54 : Cases norm_309203bf7c3a_54 .aligned .opposed := obligation _ _

/- 原文节选　第五十八条　学校应当严格按照经费预算规定使用教育经费，每学期将使用情况向教职工（代表）大会公布。 -/
def norm_309203bf7c3a_58 : Norm := ⟨"学校", "严格按照经费预算规定使用教育经费，每学期将使用情况向教职工（代表）大会公布", .require⟩
theorem cases_309203bf7c3a_58 : Cases norm_309203bf7c3a_58 .aligned .opposed := obligation _ _

/- 《重庆市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcdd813dd8
-/
/- 原文节选　第六条　行业协会应当加强行业自律，引导、督促生产者、销售者、服务业经营者依法经营，推动行业诚信建设，参与标准制定，宣传、普及产品质量知识。 -/
def norm_0dd2d8b7571c_6 : Norm := ⟨"行业协会", "加强行业自律，引导、督促生产者、销售者、服务业经营者依法经营，推动行业诚信建设，参与标准制定，宣传、普及产品质量知识", .require⟩
theorem cases_0dd2d8b7571c_6 : Cases norm_0dd2d8b7571c_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市质量技术监督部门应当会同有关部门编制生产领域的重点监督检查产品目录和产品质量监督检查计划，并向社会公布。 -/
def norm_0dd2d8b7571c_20 : Norm := ⟨"市质量技术监督部门", "会同有关部门编制生产领域的重点监督检查产品目录和产品质量监督检查计划，并向社会公布", .require⟩
theorem cases_0dd2d8b7571c_20 : Cases norm_0dd2d8b7571c_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市工商行政管理部门应当会同有关部门编制流通领域的产品质量监督检查计划，并向社会公布。 -/
def norm_0dd2d8b7571c_21 : Norm := ⟨"市工商行政管理部门", "会同有关部门编制流通领域的产品质量监督检查计划，并向社会公布", .require⟩
theorem cases_0dd2d8b7571c_21 : Cases norm_0dd2d8b7571c_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　产品质量检验机构应当具备相应的检测条件和能力，经省级以上质量技术监督部门或者其授权的部门考核合格后，方可承担产品质量检验工作。 -/
def norm_0dd2d8b7571c_29 : Norm := ⟨"产品质量检验机构", "具备相应的检测条件和能力，经省级以上质量技术监督部门或者其授权的部门考核合格后，方可承担产品质量检验工作", .require⟩
theorem cases_0dd2d8b7571c_29 : Cases norm_0dd2d8b7571c_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　质量技术监督部门应当完善产品质量监督管理机制，创新产品质量监督管理方式，建立健全产品质量分类监管、风险监测、违法行为约谈告诫等制度。 -/
def norm_0dd2d8b7571c_34 : Norm := ⟨"质量技术监督部门", "完善产品质量监督管理机制，创新产品质量监督管理方式，建立健全产品质量分类监管、风险监测、违法行为约谈告诫等制度", .require⟩
theorem cases_0dd2d8b7571c_34 : Cases norm_0dd2d8b7571c_34 .aligned .opposed := obligation _ _

/- 《重庆市人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173d6459a5d2e8c
-/
/- 原文节选　第七条　市人民政府应当加强人力资源服务标准化建设，建立健全人力资源服务标准的推行、宣传以及实施情况的评估工作体系，发挥人力资源服务标准在行业引导、服务规范、机构自律、市场监管等方面的规范引领作用。 -/
def norm_36aa6ed1d30c_7 : Norm := ⟨"市人民政府", "加强人力资源服务标准化建设，建立健全人力资源服务标准的推行、宣传以及实施情况的评估工作体系，发挥人力资源服务标准在行业引导、服务规范、机构自律、市场监管等方面的规范引领作用", .require⟩
theorem cases_36aa6ed1d30c_7 : Cases norm_36aa6ed1d30c_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　人力资源服务行业协会应当依照法律、法规、规章及其章程的规定，制定行业自律规范，推进行业诚信建设，提高服务质量，对会员的人力资源服务活动进行指导、监督，依法维护会员合法权益，反映会员诉求，促进行业公平竞争。 -/
def norm_36aa6ed1d30c_8 : Norm := ⟨"人力资源服务行业协会", "依照法律、法规、规章及其章程的规定，制定行业自律规范，推进行业诚信建设，提高服务质量，对会员的人力资源服务活动进行指导、监督，依法维护会员合法权益，反映会员诉求，促进行业公平竞争", .require⟩
theorem cases_36aa6ed1d30c_8 : Cases norm_36aa6ed1d30c_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　公共人力资源服务机构应当根据政府确定的就业创业和人才工作目标任务，制定公共人力资源服务计划，执行就业创业和人才政策，开展人力资源市场调查分析，组织实施就业创业和人才服务相关项目，办理就业创业和人才服务的相关事务。 -/
def norm_36aa6ed1d30c_20 : Norm := ⟨"公共人力资源服务机构", "根据政府确定的就业创业和人才工作目标任务，制定公共人力资源服务计划，执行就业创业和人才政策，开展人力资源市场调查分析，组织实施就业创业和人才服务相关项目，办理就业创业和人才服务的相关事务", .require⟩
theorem cases_36aa6ed1d30c_20 : Cases norm_36aa6ed1d30c_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市人力资源社会保障行政部门应当编制许可、备案等事项的办事指南和示范文本，并向社会公布。 -/
def norm_36aa6ed1d30c_26 : Norm := ⟨"市人力资源社会保障行政部门", "编制许可、备案等事项的办事指南和示范文本，并向社会公布", .require⟩
theorem cases_36aa6ed1d30c_26 : Cases norm_36aa6ed1d30c_26 .aligned .opposed := obligation _ _

/- 《重庆市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de10e7acd2b0a
-/
/- 原文节选　第六条　各级人民政府应当采取宣传教育、科学技术、综合服务、奖励扶助、社会保障、提高妇女地位、促进妇女就业、消除性别歧视和增进公民健康等措施，开展人口与计划生育工作。 -/
def norm_300e74380f35_6 : Norm := ⟨"各级人民政府", "采取宣传教育、科学技术、综合服务、奖励扶助、社会保障、提高妇女地位、促进妇女就业、消除性别歧视和增进公民健康等措施，开展人口与计划生育工作", .require⟩
theorem cases_300e74380f35_6 : Cases norm_300e74380f35_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　各级人民政府应当制定有利于人口与计划生育、有利于女孩成长的社会经济政策和社会保障政策。 -/
def norm_300e74380f35_22 : Norm := ⟨"各级人民政府", "制定有利于人口与计划生育、有利于女孩成长的社会经济政策和社会保障政策", .require⟩
theorem cases_300e74380f35_22 : Cases norm_300e74380f35_22 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　医疗卫生机构应当针对育龄人群开展优生优育知识宣传教育，对育龄妇女开展围孕期、孕产期保健服务，承担计划生育、优生优育、生殖保健的咨询、指导和技术服务，规范开展不孕不育症诊疗，并接受卫生健康主管部门的监督管理。 -/
def norm_300e74380f35_33 : Norm := ⟨"医疗卫生机构", "针对育龄人群开展优生优育知识宣传教育，对育龄妇女开展围孕期、孕产期保健服务，承担计划生育、优生优育、生殖保健的咨询、指导和技术服务，规范开展不孕不育症诊疗，并接受卫生健康主管部门的监督管理", .require⟩
theorem cases_300e74380f35_33 : Cases norm_300e74380f35_33 .aligned .opposed := obligation _ _

/- 《重庆市人民代表大会代表建议批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820c870626c
-/
/- 原文节选　第五条　市人民代表大会常务委员会应当为代表提出建议、批评和意见提供必要条件。 -/
def norm_4dde4c1cf394_5 : Norm := ⟨"市人民代表大会常务委员会", "为代表提出建议、批评和意见提供必要条件", .require⟩
theorem cases_4dde4c1cf394_5 : Cases norm_4dde4c1cf394_5 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　承办单位应当采取适当方式集体研究办理工作，提出解决方案和落实措施。 -/
def norm_4dde4c1cf394_19 : Norm := ⟨"承办单位", "采取适当方式集体研究办理工作，提出解决方案和落实措施", .require⟩
theorem cases_4dde4c1cf394_19 : Cases norm_4dde4c1cf394_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　代表应当根据承办单位办理代表建议、批评和意见的实际情况，通过填写回执，对承办单位办理代表建议、批评和意见的答复函，以及答复函中承诺事项的落实情况作出满意、基本满意、不满意等评价。 -/
def norm_4dde4c1cf394_26 : Norm := ⟨"代表", "根据承办单位办理代表建议、批评和意见的实际情况，通过填写回执，对承办单位办理代表建议、批评和意见的答复函，以及答复函中承诺事项的落实情况作出满意、基本满意、不满意等评价", .require⟩
theorem cases_4dde4c1cf394_26 : Cases norm_4dde4c1cf394_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　市人民代表大会常务委员会应当加强对代表建议、批评和意见办理工作的监督，督促有关机关和组织认真研究办理，做好答复和落实工作。 -/
def norm_4dde4c1cf394_30 : Norm := ⟨"市人民代表大会常务委员会", "加强对代表建议、批评和意见办理工作的监督，督促有关机关和组织认真研究办理，做好答复和落实工作", .require⟩
theorem cases_4dde4c1cf394_30 : Cases norm_4dde4c1cf394_30 .aligned .opposed := obligation _ _

/- 《重庆市人民代表大会代表议案工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181800c690181805ee30c0720
-/
/- 原文节选　第十三条　大会秘书处和市人大常委会代表工作机构应当分别对会议期间和闭会期间提出的代表议案进行登记、分类和分析。 -/
def norm_60e5784da9e6_13 : Norm := ⟨"大会秘书处和市人大常委会代表工作机构", "分别对会议期间和闭会期间提出的代表议案进行登记、分类和分析", .require⟩
theorem cases_60e5784da9e6_13 : Cases norm_60e5784da9e6_13 .aligned .opposed := obligation _ _

/- 《重庆市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180504d17aa36c5
-/
/- 原文节选　第七条　代表应当按时出席市人民代表大会会议，未经批准两次不出席会议的，其代表资格终止。 -/
def norm_d51fe30272d4_7 : Norm := ⟨"代表", "按时出席市人民代表大会会议，未经批准两次不出席会议的，其代表资格终止", .require⟩
theorem cases_d51fe30272d4_7 : Cases norm_d51fe30272d4_7 .aligned .opposed := obligation _ _

/- 原文节选　第六十六条　调查委员会应当向市人民代表大会提出调查报告。 -/
def norm_d51fe30272d4_66 : Norm := ⟨"调查委员会", "向市人民代表大会提出调查报告", .require⟩
theorem cases_d51fe30272d4_66 : Cases norm_d51fe30272d4_66 .aligned .opposed := obligation _ _

/- 《重庆市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280115c24284
-/
/- 原文节选　第十三条　人民调解委员会应当建立健全学习、业务登记、统计和档案等各项规章制度，加强组织、队伍和业务建设。 -/
def norm_d7c2c61d3d90_13 : Norm := ⟨"人民调解委员会", "建立健全学习、业务登记、统计和档案等各项规章制度，加强组织、队伍和业务建设", .require⟩
theorem cases_d7c2c61d3d90_13 : Cases norm_d7c2c61d3d90_13 .aligned .opposed := obligation _ _

/- 《重庆市人民防空条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286962b12800
-/
/- 原文节选　第三条　本市行政区域内的一切组织和个人必须遵守本条例，依法开展人民防空工作，进行人民防空建设，实施人民防空管理。 -/
def norm_5bd3ef40f0e4_3 : Norm := ⟨"本市行政区域内的一切组织和个人", "遵守本条例，依法开展人民防空工作，进行人民防空建设，实施人民防空管理", .require⟩
theorem cases_5bd3ef40f0e4_3 : Cases norm_5bd3ef40f0e4_3 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　县级以上人民政府应当制定城市防空袭方案。 -/
def norm_5bd3ef40f0e4_35 : Norm := ⟨"县级以上人民政府", "制定城市防空袭方案", .require⟩
theorem cases_5bd3ef40f0e4_35 : Cases norm_5bd3ef40f0e4_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　县级以上人民政府应当根据防空袭方案和市人民政府的统一部署，组织有关部门和单位制订人民防空疏散（安置）计划。 -/
def norm_5bd3ef40f0e4_36 : Norm := ⟨"县级以上人民政府", "根据防空袭方案和市人民政府的统一部署，组织有关部门和单位制订人民防空疏散（安置）计划", .require⟩
theorem cases_5bd3ef40f0e4_36 : Cases norm_5bd3ef40f0e4_36 .aligned .opposed := obligation _ _

/- 《重庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca1542267f8d
-/
/- 原文节选　第二十三条　市场监管部门应当按照职责加大反垄断和反不正当竞争执法力度，对达成垄断协议、滥用市场支配地位、滥用行政权力排除、限制竞争等行为依法开展调查和处理，有效预防和制止市场经济活动中的垄断行为、不正当竞争行为，营造公平竞争的市场环境。 -/
def norm_f5a18c8da102_23 : Norm := ⟨"市场监管部门", "按照职责加大反垄断和反不正当竞争执法力度，对达成垄断协议、滥用市场支配地位、滥用行政权力排除、限制竞争等行为依法开展调查和处理，有效预防和制止市场经济活动中的垄断行为、不正当竞争行为，营造公平竞争的市场环境", .require⟩
theorem cases_f5a18c8da102_23 : Cases norm_f5a18c8da102_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　金融监督管理部门应当完善对金融机构的监管考核和激励机制，鼓励、引导各类金融机构增加对民营企业、中小企业、科技型企业的信贷投放和其他融资支持，并合理增加中长期贷款和信用贷款支持，提高对民营企业、中小企业、科技型企业信贷规模和比重。 -/
def norm_f5a18c8da102_27 : Norm := ⟨"金融监督管理部门", "完善对金融机构的监管考核和激励机制，鼓励、引导各类金融机构增加对民营企业、中小企业、科技型企业的信贷投放和其他融资支持，并合理增加中长期贷款和信用贷款支持，提高对民营企业、中小企业、科技型企业信贷规模和比重", .require⟩
theorem cases_f5a18c8da102_27 : Cases norm_f5a18c8da102_27 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　各级人民政府及其有关部门应当推进政务服务标准化，按照减环节、减材料、减时限的要求，编制并向社会公开政务服务事项标准化工作流程、办事指南和示范文本。 -/
def norm_f5a18c8da102_40 : Norm := ⟨"各级人民政府及其有关部门", "推进政务服务标准化，按照减环节、减材料、减时限的要求，编制并向社会公开政务服务事项标准化工作流程、办事指南和示范文本", .require⟩
theorem cases_f5a18c8da102_40 : Cases norm_f5a18c8da102_40 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　市人民政府应当根据法律、法规或者国务院决定编制并适时调整证明事项清单目录。 -/
def norm_f5a18c8da102_50 : Norm := ⟨"市人民政府", "根据法律、法规或者国务院决定编制并适时调整证明事项清单目录", .require⟩
theorem cases_f5a18c8da102_50 : Cases norm_f5a18c8da102_50 .aligned .opposed := obligation _ _

/- 原文节选　第五十四条　不动产登记机构应当按照国家有关规定，加强与住房城乡建设、税务等部门的协作，实行不动产登记、交易和缴税一窗办理、即办即取。 -/
def norm_f5a18c8da102_54 : Norm := ⟨"不动产登记机构", "按照国家有关规定，加强与住房城乡建设、税务等部门的协作，实行不动产登记、交易和缴税一窗办理、即办即取", .require⟩
theorem cases_f5a18c8da102_54 : Cases norm_f5a18c8da102_54 .aligned .opposed := obligation _ _

/- 原文节选　第六十一条　行政执法机关应当全面落实行政执法公示制度、执法全过程记录制度、重大执法决定法制审核制度。 -/
def norm_f5a18c8da102_61 : Norm := ⟨"行政执法机关", "全面落实行政执法公示制度、执法全过程记录制度、重大执法决定法制审核制度", .require⟩
theorem cases_f5a18c8da102_61 : Cases norm_f5a18c8da102_61 .aligned .opposed := obligation _ _

/- 原文节选　第六十四条　市级行政执法机关应当依法建立健全本行业、本领域行政处罚裁量基准，合理划分裁量阶次，明确规定适用不同阶次的具体情形，报市人民政府审查备案并向社会公布后实施。 -/
def norm_f5a18c8da102_64 : Norm := ⟨"市级行政执法机关", "依法建立健全本行业、本领域行政处罚裁量基准，合理划分裁量阶次，明确规定适用不同阶次的具体情形，报市人民政府审查备案并向社会公布后实施", .require⟩
theorem cases_f5a18c8da102_64 : Cases norm_f5a18c8da102_64 .aligned .opposed := obligation _ _

/- 原文节选　第七十一条　破产管理人应当依法履行职务。 -/
def norm_f5a18c8da102_71 : Norm := ⟨"破产管理人", "依法履行职务", .require⟩
theorem cases_f5a18c8da102_71 : Cases norm_f5a18c8da102_71 .aligned .opposed := obligation _ _

/- 《重庆市供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f42bba343e
-/
/- 原文节选　第八条　市电力行政主管部门应当会同市规划、环保等有关行政部门和电力企业根据全市电力发展规划，组织编制全市电网专项规划，报市人民政府批准后公布实施。 -/
def norm_9b38fdc929af_8 : Norm := ⟨"市电力行政主管部门", "会同市规划、环保等有关行政部门和电力企业根据全市电力发展规划，组织编制全市电网专项规划，报市人民政府批准后公布实施", .require⟩
theorem cases_9b38fdc929af_8 : Cases norm_9b38fdc929af_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　任何单位和个人不得擅自变更电网专项规划。 -/
def norm_9b38fdc929af_9 : Norm := ⟨"任何单位和个人", "擅自变更电网专项规划", .forbid⟩
theorem cases_9b38fdc929af_9 : Cases norm_9b38fdc929af_9 .opposed .aligned := prohibition _ _

/- 原文节选　第十一条　区县（自治县）人民政府应当建立电力建设项目协调机制，保障电力建设项目顺利实施。 -/
def norm_9b38fdc929af_11 : Norm := ⟨"区县（自治县）人民政府", "建立电力建设项目协调机制，保障电力建设项目顺利实施", .require⟩
theorem cases_9b38fdc929af_11 : Cases norm_9b38fdc929af_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　任何单位或个人不得盗窃、破坏、哄抢电力设施及器材。 -/
def norm_9b38fdc929af_22 : Norm := ⟨"任何单位或个人", "盗窃、破坏、哄抢电力设施及器材", .forbid⟩
theorem cases_9b38fdc929af_22 : Cases norm_9b38fdc929af_22 .opposed .aligned := prohibition _ _

/- 原文节选　第二十八条　供电企业应当在批准的供电营业区内，按照国家规定的质量标准或供用电合同的约定向用电人安全供电。 -/
def norm_9b38fdc929af_28 : Norm := ⟨"供电企业", "在批准的供电营业区内，按照国家规定的质量标准或供用电合同的约定向用电人安全供电", .require⟩
theorem cases_9b38fdc929af_28 : Cases norm_9b38fdc929af_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　电力行政主管部门应当制定、公布电力供需平衡方案、停限电序位，并组织实施。 -/
def norm_9b38fdc929af_33 : Norm := ⟨"电力行政主管部门", "制定、公布电力供需平衡方案、停限电序位，并组织实施", .require⟩
theorem cases_9b38fdc929af_33 : Cases norm_9b38fdc929af_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　供电企业应当按照用电人的用电类别设置用电计量装置。 -/
def norm_9b38fdc929af_36 : Norm := ⟨"供电企业", "按照用电人的用电类别设置用电计量装置", .require⟩
theorem cases_9b38fdc929af_36 : Cases norm_9b38fdc929af_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　任何单位或个人不得以任何方式窃电。 -/
def norm_9b38fdc929af_38 : Norm := ⟨"任何单位或个人", "以任何方式窃电", .forbid⟩
theorem cases_9b38fdc929af_38 : Cases norm_9b38fdc929af_38 .opposed .aligned := prohibition _ _

/- 原文节选　第四十四条　供电企业应当在其营业场所公示用电办理程序、办理时限、收费项目和标准，并提供二十四小时报修电话，设置合理收费网点，为用电人提供方便。 -/
def norm_9b38fdc929af_44 : Norm := ⟨"供电企业", "在其营业场所公示用电办理程序、办理时限、收费项目和标准，并提供二十四小时报修电话，设置合理收费网点，为用电人提供方便", .require⟩
theorem cases_9b38fdc929af_44 : Cases norm_9b38fdc929af_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　供电企业应当迅速处理供电故障，尽快恢复正常供电。 -/
def norm_9b38fdc929af_46 : Norm := ⟨"供电企业", "迅速处理供电故障，尽快恢复正常供电", .require⟩
theorem cases_9b38fdc929af_46 : Cases norm_9b38fdc929af_46 .aligned .opposed := obligation _ _

/- 《重庆市供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019399a4f2d92736
-/
/- 原文节选　第十五条　供销合作社及其所属单位应当规范使用中国供销合作社标识。 -/
def norm_b6d4c568f101_15 : Norm := ⟨"供销合作社及其所属单位", "规范使用中国供销合作社标识", .require⟩
theorem cases_b6d4c568f101_15 : Cases norm_b6d4c568f101_15 .aligned .opposed := obligation _ _

/- 《重庆市促进开放条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128063ca947ee
-/
/- 原文节选　第九条　市人民政府及其部门应当加强对区县（自治县）开放工作的协调和指导，按照有利于推动区县（自治县）开放工作的原则下放管理权限，完善和明确责权一致的管理体系。 -/
def norm_6021afe05ab6_9 : Norm := ⟨"市人民政府及其部门", "加强对区县（自治县）开放工作的协调和指导，按照有利于推动区县（自治县）开放工作的原则下放管理权限，完善和明确责权一致的管理体系", .require⟩
theorem cases_6021afe05ab6_9 : Cases norm_6021afe05ab6_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　北部新区和各类园区管理机构应当遵循廉洁高效的原则，建立适应集约化开放的管理体制和运行机制。 -/
def norm_6021afe05ab6_10 : Norm := ⟨"北部新区和各类园区管理机构", "遵循廉洁高效的原则，建立适应集约化开放的管理体制和运行机制", .require⟩
theorem cases_6021afe05ab6_10 : Cases norm_6021afe05ab6_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市人民政府应当根据国家产业政策和本市产业发展的需要,制定相应的开放措施。 -/
def norm_6021afe05ab6_12 : Norm := ⟨"市人民政府", "根据国家产业政策和本市产业发展的需要,制定相应的开放措施", .require⟩
theorem cases_6021afe05ab6_12 : Cases norm_6021afe05ab6_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市人民政府应当建立招商引资公共平台，为区县（自治县）招商引资提供信息服务。 -/
def norm_6021afe05ab6_13 : Norm := ⟨"市人民政府", "建立招商引资公共平台，为区县（自治县）招商引资提供信息服务", .require⟩
theorem cases_6021afe05ab6_13 : Cases norm_6021afe05ab6_13 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　市人民政府应当根据本地经济社会发展的实际，组织行政执法机关对法律、法规、规章规定的有裁量幅度的行政处罚进行规范和细化。 -/
def norm_6021afe05ab6_33 : Norm := ⟨"市人民政府", "根据本地经济社会发展的实际，组织行政执法机关对法律、法规、规章规定的有裁量幅度的行政处罚进行规范和细化", .require⟩
theorem cases_6021afe05ab6_33 : Cases norm_6021afe05ab6_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　司法机关应当公正司法，加大执行力度，依法维护投资者的合法权益。 -/
def norm_6021afe05ab6_34 : Norm := ⟨"司法机关", "公正司法，加大执行力度，依法维护投资者的合法权益", .require⟩
theorem cases_6021afe05ab6_34 : Cases norm_6021afe05ab6_34 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　新闻单位应当积极宣传促进开放的各项政策措施，营造开放的舆论氛围。 -/
def norm_6021afe05ab6_45 : Norm := ⟨"新闻单位", "积极宣传促进开放的各项政策措施，营造开放的舆论氛围", .require⟩
theorem cases_6021afe05ab6_45 : Cases norm_6021afe05ab6_45 .aligned .opposed := obligation _ _

/- 《重庆市信访条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172ca6ee70f0a57
-/
/- 原文节选　第五条　国家机关应当科学、民主决策，依法履行职责，从源头上预防、减少社会矛盾。 -/
def norm_1c2cf33144fc_5 : Norm := ⟨"国家机关", "科学、民主决策，依法履行职责，从源头上预防、减少社会矛盾", .require⟩
theorem cases_1c2cf33144fc_5 : Cases norm_1c2cf33144fc_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　国家机关应当建立健全矛盾纠纷排查、多元预防调处化解制度，社会稳定风险评估制度，负责人接访走访制度，信访工作督查制度，信访工作责任制等制度。 -/
def norm_1c2cf33144fc_6 : Norm := ⟨"国家机关", "建立健全矛盾纠纷排查、多元预防调处化解制度，社会稳定风险评估制度，负责人接访走访制度，信访工作督查制度，信访工作责任制等制度", .require⟩
theorem cases_1c2cf33144fc_6 : Cases norm_1c2cf33144fc_6 .aligned .opposed := obligation _ _

/- 原文节选　第十条　国家机关应当建立健全人民建议征集制度，鼓励公民、法人和其他组织建言献策，按照相关规定对优秀人民建议给予表彰、奖励。 -/
def norm_1c2cf33144fc_10 : Norm := ⟨"国家机关", "建立健全人民建议征集制度，鼓励公民、法人和其他组织建言献策，按照相关规定对优秀人民建议给予表彰、奖励", .require⟩
theorem cases_1c2cf33144fc_10 : Cases norm_1c2cf33144fc_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　国家机关应当建立健全信访信息系统，及时将信访事项登记、受理和办理情况录入，实现信息互联互通。 -/
def norm_1c2cf33144fc_11 : Norm := ⟨"国家机关", "建立健全信访信息系统，及时将信访事项登记、受理和办理情况录入，实现信息互联互通", .require⟩
theorem cases_1c2cf33144fc_11 : Cases norm_1c2cf33144fc_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　国家机关应当设立信访接待场所，设置明显标志，并配备相应的设施设备。 -/
def norm_1c2cf33144fc_20 : Norm := ⟨"国家机关", "设立信访接待场所，设置明显标志，并配备相应的设施设备", .require⟩
theorem cases_1c2cf33144fc_20 : Cases norm_1c2cf33144fc_20 .aligned .opposed := obligation _ _

/- 《重庆市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647f8d0e71540
-/
/- 原文节选　第六条　停车行业协会应当制定和完善停车行业自律规范，发挥行业自律作用，并接受城市管理部门的行业监督和指导。 -/
def norm_6771ebc2688f_6 : Norm := ⟨"停车行业协会", "制定和完善停车行业自律规范，发挥行业自律作用，并接受城市管理部门的行业监督和指导", .require⟩
theorem cases_6771ebc2688f_6 : Cases norm_6771ebc2688f_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市城市管理部门应当会同市发展改革、公安、规划自然资源、生态环境、住房城乡建设等部门，根据国民经济和社会发展规划、国土空间总体规划和城市综合交通体系规划等，结合城市建设发展需要，编制中心城区停车场专项规划，经市规划自然资源部门综合平衡后，报市人民政府批准后公布实施。 -/
def norm_6771ebc2688f_9 : Norm := ⟨"市城市管理部门", "会同市发展改革、公安、规划自然资源、生态环境、住房城乡建设等部门，根据国民经济和社会发展规划、国土空间总体规划和城市综合交通体系规划等，结合城市建设发展需要，编制中心城区停车场专项规划，经市规划自然资源部门综合平衡后，报市人民政府批准后公布实施", .require⟩
theorem cases_6771ebc2688f_9 : Cases norm_6771ebc2688f_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市规划自然资源部门应当综合考虑本市经济社会发展、人口规模和密度、土地开发强度、机动车保有量、道路交通承载能力、交通通行影响评价、公共交通服务水平以及停车供需状况等因素，分区分类制定建设项目停车泊位配建标准，并向社会公布。 -/
def norm_6771ebc2688f_11 : Norm := ⟨"市规划自然资源部门", "综合考虑本市经济社会发展、人口规模和密度、土地开发强度、机动车保有量、道路交通承载能力、交通通行影响评价、公共交通服务水平以及停车供需状况等因素，分区分类制定建设项目停车泊位配建标准，并向社会公布", .require⟩
theorem cases_6771ebc2688f_11 : Cases norm_6771ebc2688f_11 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　区县（自治县）人民政府应当建立老旧城区停车场建设统筹协调推进机制，结合城市更新，推动新建、改建、扩建停车设施。 -/
def norm_6771ebc2688f_14 : Norm := ⟨"区县（自治县）人民政府", "建立老旧城区停车场建设统筹协调推进机制，结合城市更新，推动新建、改建、扩建停车设施", .require⟩
theorem cases_6771ebc2688f_14 : Cases norm_6771ebc2688f_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　城市管理部门应当会同公安机关，依据区域周边公共交通建设情况、交通运行状况、泊位周转使用效率和周边停车场的增设情况等因素，对设置的路内停车泊位进行定期评估。 -/
def norm_6771ebc2688f_22 : Norm := ⟨"城市管理部门", "会同公安机关，依据区域周边公共交通建设情况、交通运行状况、泊位周转使用效率和周边停车场的增设情况等因素，对设置的路内停车泊位进行定期评估", .require⟩
theorem cases_6771ebc2688f_22 : Cases norm_6771ebc2688f_22 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　专用停车场管理者应当履行停车场使用、管理的主体责任，负责权属范围内停车秩序维护工作，制定并落实车辆停放、安全保卫、环境卫生、消防、防汛等管理制度和突发事件应急预案。 -/
def norm_6771ebc2688f_34 : Norm := ⟨"专用停车场管理者", "履行停车场使用、管理的主体责任，负责权属范围内停车秩序维护工作，制定并落实车辆停放、安全保卫、环境卫生、消防、防汛等管理制度和突发事件应急预案", .require⟩
theorem cases_6771ebc2688f_34 : Cases norm_6771ebc2688f_34 .aligned .opposed := obligation _ _

/- 《重庆市全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c990bc963472
-/
/- 原文节选　第十三条　学校应当按照国家课程标准开设体育课，配齐合格的体育教师，根据学生的身心发育特点和体质状况实施体育课教学，指导学生掌握科学的健身知识和至少一项体育运动技能或者健身方法，增强学生的健身意识，培养学生良好的健身锻炼习惯和健康生活方式。 -/
def norm_324ff434fc20_13 : Norm := ⟨"学校", "按照国家课程标准开设体育课，配齐合格的体育教师，根据学生的身心发育特点和体质状况实施体育课教学，指导学生掌握科学的健身知识和至少一项体育运动技能或者健身方法，增强学生的健身意识，培养学生良好的健身锻炼习惯和健康生活方式", .require⟩
theorem cases_324ff434fc20_13 : Cases norm_324ff434fc20_13 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　体育主管部门应当依法加强对全民健身活动开展情况的监督、指导，对全民健身活动中的违法行为及时予以制止，并告知有关部门。 -/
def norm_324ff434fc20_16 : Norm := ⟨"体育主管部门", "依法加强对全民健身活动开展情况的监督、指导，对全民健身活动中的违法行为及时予以制止，并告知有关部门", .require⟩
theorem cases_324ff434fc20_16 : Cases norm_324ff434fc20_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　体育主管部门应当编制公共体育设施布局规划，经城乡规划主管部门综合平衡并按照法定程序报本级人民政府批准后纳入城乡规划。 -/
def norm_324ff434fc20_18 : Norm := ⟨"体育主管部门", "编制公共体育设施布局规划，经城乡规划主管部门综合平衡并按照法定程序报本级人民政府批准后纳入城乡规划", .require⟩
theorem cases_324ff434fc20_18 : Cases norm_324ff434fc20_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　学校应当在课余时间和节假日向学生开放体育设施。 -/
def norm_324ff434fc20_25 : Norm := ⟨"学校", "在课余时间和节假日向学生开放体育设施", .require⟩
theorem cases_324ff434fc20_25 : Cases norm_324ff434fc20_25 .aligned .opposed := obligation _ _

/- 《重庆市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abcf0cc4d46
-/
/- 原文节选　第十条　交通主管部门应当根据公共汽车客运专业规划，组织编制公共汽车客运服务设施建设年度计划和公共汽车客运线路年度计划。 -/
def norm_e8bbcef12b25_10 : Norm := ⟨"交通主管部门", "根据公共汽车客运专业规划，组织编制公共汽车客运服务设施建设年度计划和公共汽车客运线路年度计划", .require⟩
theorem cases_e8bbcef12b25_10 : Cases norm_e8bbcef12b25_10 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　道路运输管理机构应当会同有关部门，利用现代信息技术收集和分析社会公众出行时间、方式、频率、空间分布等信息，合理安排运力配置，科学设置公共汽车客运线路、站点，并适时新增、调整运力配置和客运线路、站点。 -/
def norm_e8bbcef12b25_15 : Norm := ⟨"道路运输管理机构", "会同有关部门，利用现代信息技术收集和分析社会公众出行时间、方式、频率、空间分布等信息，合理安排运力配置，科学设置公共汽车客运线路、站点，并适时新增、调整运力配置和客运线路、站点", .require⟩
theorem cases_e8bbcef12b25_15 : Cases norm_e8bbcef12b25_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　道路运输管理机构应当以公开招标方式选择经营企业。 -/
def norm_e8bbcef12b25_24 : Norm := ⟨"道路运输管理机构", "以公开招标方式选择经营企业", .require⟩
theorem cases_e8bbcef12b25_24 : Cases norm_e8bbcef12b25_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　道路运输管理机构应当与取得线路经营权的经营企业签订线路特许经营协议。 -/
def norm_e8bbcef12b25_26 : Norm := ⟨"道路运输管理机构", "与取得线路经营权的经营企业签订线路特许经营协议", .require⟩
theorem cases_e8bbcef12b25_26 : Cases norm_e8bbcef12b25_26 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　道路运输管理机构应当会同有关部门，定期检查经营企业的安全生产情况，督促经营企业及时采取措施防控安全生产风险、消除安全生产隐患。 -/
def norm_e8bbcef12b25_43 : Norm := ⟨"道路运输管理机构", "会同有关部门，定期检查经营企业的安全生产情况，督促经营企业及时采取措施防控安全生产风险、消除安全生产隐患", .require⟩
theorem cases_e8bbcef12b25_43 : Cases norm_e8bbcef12b25_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　交通主管部门应当会同有关部门制定公共汽车客运突发事件应急预案，报本级人民政府批准后实施。 -/
def norm_e8bbcef12b25_44 : Norm := ⟨"交通主管部门", "会同有关部门制定公共汽车客运突发事件应急预案，报本级人民政府批准后实施", .require⟩
theorem cases_e8bbcef12b25_44 : Cases norm_e8bbcef12b25_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　道路运输管理机构应当随机抽取检查对象，随机选派执法人员，对经营企业生产经营活动进行监督检查，并将抽查情况及查处结果及时向社会公开，维护正常的运营秩序，保障运营服务质量。 -/
def norm_e8bbcef12b25_47 : Norm := ⟨"道路运输管理机构", "随机抽取检查对象，随机选派执法人员，对经营企业生产经营活动进行监督检查，并将抽查情况及查处结果及时向社会公开，维护正常的运营秩序，保障运营服务质量", .require⟩
theorem cases_e8bbcef12b25_47 : Cases norm_e8bbcef12b25_47 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　市交通主管部门应当制定经营企业安全服务质量考核办法。 -/
def norm_e8bbcef12b25_49 : Norm := ⟨"市交通主管部门", "制定经营企业安全服务质量考核办法", .require⟩
theorem cases_e8bbcef12b25_49 : Cases norm_e8bbcef12b25_49 .aligned .opposed := obligation _ _

/- 《重庆市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abdff9f4d60
-/
/- 原文节选　第四条　市和区县（自治县）人民政府应当将公园建设纳入国民经济和社会发展计划，加大对公园建设的投入，并逐步增加一些不收费的公园。 -/
def norm_52d3e02b61e6_4 : Norm := ⟨"市和区县（自治县）人民政府", "将公园建设纳入国民经济和社会发展计划，加大对公园建设的投入，并逐步增加一些不收费的公园", .require⟩
theorem cases_52d3e02b61e6_4 : Cases norm_52d3e02b61e6_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市城市园林绿化主管部门应当根据城市土地利用总体规划、城市总体规划和绿地系统规划以及合理布局的原则组织编制全市公园发展规划，报市人民政府批准后实施。 -/
def norm_52d3e02b61e6_7 : Norm := ⟨"市城市园林绿化主管部门", "根据城市土地利用总体规划、城市总体规划和绿地系统规划以及合理布局的原则组织编制全市公园发展规划，报市人民政府批准后实施", .require⟩
theorem cases_52d3e02b61e6_7 : Cases norm_52d3e02b61e6_7 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　规划自然资源部门应当会同城市园林绿化主管部门划定公园保护范围，并实施控制管理。 -/
def norm_52d3e02b61e6_12 : Norm := ⟨"规划自然资源部门", "会同城市园林绿化主管部门划定公园保护范围，并实施控制管理", .require⟩
theorem cases_52d3e02b61e6_12 : Cases norm_52d3e02b61e6_12 .aligned .opposed := obligation _ _

/- 《重庆市公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081817b53bcc1017b5c6f1b590e16
-/
/- 原文节选　第二十六条　用人单位应当依法为辅警办理城镇职工基本养老保险、医疗保险、生育保险、失业保险和工伤保险等社会保险，保障辅警享有住房公积金、劳动保护、健康体检等方面的合法权益。 -/
def norm_bbf1aaed97cc_26 : Norm := ⟨"用人单位", "依法为辅警办理城镇职工基本养老保险、医疗保险、生育保险、失业保险和工伤保险等社会保险，保障辅警享有住房公积金、劳动保护、健康体检等方面的合法权益", .require⟩
theorem cases_bbf1aaed97cc_26 : Cases norm_bbf1aaed97cc_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　市公安机关应当统筹协调、指导和监督全市辅警管理工作。 -/
def norm_bbf1aaed97cc_31 : Norm := ⟨"市公安机关", "统筹协调、指导和监督全市辅警管理工作", .require⟩
theorem cases_bbf1aaed97cc_31 : Cases norm_bbf1aaed97cc_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　公安机关应当建立健全辅警监督管理和责任追究制度，完善管理措施，确保管理规范有序。 -/
def norm_bbf1aaed97cc_32 : Norm := ⟨"公安机关", "建立健全辅警监督管理和责任追究制度，完善管理措施，确保管理规范有序", .require⟩
theorem cases_bbf1aaed97cc_32 : Cases norm_bbf1aaed97cc_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　公安机关应当对辅警进行岗前培训，培训合格后安排至相应岗位工作。 -/
def norm_bbf1aaed97cc_33 : Norm := ⟨"公安机关", "对辅警进行岗前培训，培训合格后安排至相应岗位工作", .require⟩
theorem cases_bbf1aaed97cc_33 : Cases norm_bbf1aaed97cc_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　公安机关应当按照国家有关规定对辅警实行层级化管理。 -/
def norm_bbf1aaed97cc_34 : Norm := ⟨"公安机关", "按照国家有关规定对辅警实行层级化管理", .require⟩
theorem cases_bbf1aaed97cc_34 : Cases norm_bbf1aaed97cc_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　公安机关应当向辅警配发统一的工作证件、服装、标识和装备。 -/
def norm_bbf1aaed97cc_35 : Norm := ⟨"公安机关", "向辅警配发统一的工作证件、服装、标识和装备", .require⟩
theorem cases_bbf1aaed97cc_35 : Cases norm_bbf1aaed97cc_35 .aligned .opposed := obligation _ _

/- 《重庆市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abdb6a8116d
-/
/- 原文节选　第六条　高速公路经营企业应当依法履行高速公路养护、经营管理、保障通行等义务，协助公路管理机构做好高速公路管理工作。 -/
def norm_bd6e978d743a_6 : Norm := ⟨"高速公路经营企业", "依法履行高速公路养护、经营管理、保障通行等义务，协助公路管理机构做好高速公路管理工作", .require⟩
theorem cases_bd6e978d743a_6 : Cases norm_bd6e978d743a_6 .aligned .opposed := obligation _ _

/- 原文节选　第十条　公路管理机构应当加强公路养护通行秩序管理，统筹安排公路养护作业计划，避免造成交通堵塞。 -/
def norm_bd6e978d743a_10 : Norm := ⟨"公路管理机构", "加强公路养护通行秩序管理，统筹安排公路养护作业计划，避免造成交通堵塞", .require⟩
theorem cases_bd6e978d743a_10 : Cases norm_bd6e978d743a_10 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　公路管理机构应当逐步实现公路养护管理和养护作业分离，选择符合国家资质条件的公路养护作业单位承担养护作业。 -/
def norm_bd6e978d743a_16 : Norm := ⟨"公路管理机构", "逐步实现公路养护管理和养护作业分离，选择符合国家资质条件的公路养护作业单位承担养护作业", .require⟩
theorem cases_bd6e978d743a_16 : Cases norm_bd6e978d743a_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　交通运输主管部门应当建立健全公路管理档案，对公路、公路用地和公路附属设施调查核实、登记造册，加强对公路建设、管理中形成的资料的管理。 -/
def norm_bd6e978d743a_21 : Norm := ⟨"交通运输主管部门", "建立健全公路管理档案，对公路、公路用地和公路附属设施调查核实、登记造册，加强对公路建设、管理中形成的资料的管理", .require⟩
theorem cases_bd6e978d743a_21 : Cases norm_bd6e978d743a_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　任何单位和个人不得损害和侵占用于战备的公路渡口及其附属设施。 -/
def norm_bd6e978d743a_29 : Norm := ⟨"任何单位和个人", "损害和侵占用于战备的公路渡口及其附属设施", .forbid⟩
theorem cases_bd6e978d743a_29 : Cases norm_bd6e978d743a_29 .opposed .aligned := prohibition _ _

/- 原文节选　第四十条　公路管理机构应当根据实际情况设置固定公路超限检测站、流动检测点、超限运输车辆监控检测装置，对车辆的车货总质量、轴荷，车货总长度、总宽度和总高度进行检测。 -/
def norm_bd6e978d743a_40 : Norm := ⟨"公路管理机构", "根据实际情况设置固定公路超限检测站、流动检测点、超限运输车辆监控检测装置，对车辆的车货总质量、轴荷，车货总长度、总宽度和总高度进行检测", .require⟩
theorem cases_bd6e978d743a_40 : Cases norm_bd6e978d743a_40 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　高速公路经营企业应当建立快速清障救援机制，并按照市交通运输主管部门确定的标准配备救援车辆、人员及其他设施设备。 -/
def norm_bd6e978d743a_50 : Norm := ⟨"高速公路经营企业", "建立快速清障救援机制，并按照市交通运输主管部门确定的标准配备救援车辆、人员及其他设施设备", .require⟩
theorem cases_bd6e978d743a_50 : Cases norm_bd6e978d743a_50 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　公路管理机构应当设立信息采集、传输和公路监控系统，建立健全公路信息监控服务网络，收集、汇总公路基础设施、养护施工作业、公路交通阻断等与公路通行有关的信息，并及时通过互联网或者移动通信终端等渠道向社会发布。 -/
def norm_bd6e978d743a_55 : Norm := ⟨"公路管理机构", "设立信息采集、传输和公路监控系统，建立健全公路信息监控服务网络，收集、汇总公路基础设施、养护施工作业、公路交通阻断等与公路通行有关的信息，并及时通过互联网或者移动通信终端等渠道向社会发布", .require⟩
theorem cases_bd6e978d743a_55 : Cases norm_bd6e978d743a_55 .aligned .opposed := obligation _ _

/- 原文节选　第五十八条　公路管理机构应当建立公路保护举报制度，公开举报电话、通信地址或者电子邮件信箱。 -/
def norm_bd6e978d743a_58 : Norm := ⟨"公路管理机构", "建立公路保护举报制度，公开举报电话、通信地址或者电子邮件信箱", .require⟩
theorem cases_bd6e978d743a_58 : Cases norm_bd6e978d743a_58 .aligned .opposed := obligation _ _

/- 《重庆市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad51e5e5d57
-/
/- 原文节选　第三十三条　区县（自治县）人民政府应当根据辖区养犬管理的需要，组织设立犬只收容留检场所，负责收容、检疫和依法处置流浪犬、弃养犬、没收犬等犬只。 -/
def norm_94ba3c592b64_33 : Norm := ⟨"区县（自治县）人民政府", "根据辖区养犬管理的需要，组织设立犬只收容留检场所，负责收容、检疫和依法处置流浪犬、弃养犬、没收犬等犬只", .require⟩
theorem cases_94ba3c592b64_33 : Cases norm_94ba3c592b64_33 .aligned .opposed := obligation _ _

/- 《重庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9a5f99d504d
-/
/- 原文节选　第十六条　民政部门应当会同规划自然资源等部门编制养老服务设施专项规划，按照人均用地不低于0.2平方米的标准，合理安排用地需求，报同级人民政府批准后，按程序纳入国土空间规划。 -/
def norm_d1e863f783fb_16 : Norm := ⟨"民政部门", "会同规划自然资源等部门编制养老服务设施专项规划，按照人均用地不低于0.2平方米的标准，合理安排用地需求，报同级人民政府批准后，按程序纳入国土空间规划", .require⟩
theorem cases_d1e863f783fb_16 : Cases norm_d1e863f783fb_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　区县（自治县）人民政府应当在城市更新工作中，配套完善养老服务设施。 -/
def norm_d1e863f783fb_18 : Norm := ⟨"区县（自治县）人民政府", "在城市更新工作中，配套完善养老服务设施", .require⟩
theorem cases_d1e863f783fb_18 : Cases norm_d1e863f783fb_18 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　区县（自治县）人民政府应当推动建立老年助餐服务网络，充分发挥市场机制作用，支持养老机构、乡镇（街道）养老服务中心、村（社区）养老服务站点、餐饮企业等开展老年助餐服务，引导物业服务企业为老年人提供就餐便利。 -/
def norm_d1e863f783fb_36 : Norm := ⟨"区县（自治县）人民政府", "推动建立老年助餐服务网络，充分发挥市场机制作用，支持养老机构、乡镇（街道）养老服务中心、村（社区）养老服务站点、餐饮企业等开展老年助餐服务，引导物业服务企业为老年人提供就餐便利", .require⟩
theorem cases_d1e863f783fb_36 : Cases norm_d1e863f783fb_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　区县（自治县）人民政府应当依托乡镇（街道）养老服务中心、村（社区）养老服务站点、便民服务中心、综合文化服务中心等，为老年人提供文化娱乐、体育健身、休闲养生等服务，丰富老年人精神文化生活。 -/
def norm_d1e863f783fb_38 : Norm := ⟨"区县（自治县）人民政府", "依托乡镇（街道）养老服务中心、村（社区）养老服务站点、便民服务中心、综合文化服务中心等，为老年人提供文化娱乐、体育健身、休闲养生等服务，丰富老年人精神文化生活", .require⟩
theorem cases_d1e863f783fb_38 : Cases norm_d1e863f783fb_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　设立养老机构应当符合国家有关规定和技术标准，具备适应老年人生活需求的居住用房和活动场所，配备与开展养老服务相适应的人员，并依法办理相关手续。 -/
def norm_d1e863f783fb_41 : Norm := ⟨"设立养老机构", "符合国家有关规定和技术标准，具备适应老年人生活需求的居住用房和活动场所，配备与开展养老服务相适应的人员，并依法办理相关手续", .require⟩
theorem cases_d1e863f783fb_41 : Cases norm_d1e863f783fb_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　养老机构应当建立入院评估制度，按照规定对老年人的身心状况进行评估，并根据评估结果提供分级分类服务。 -/
def norm_d1e863f783fb_46 : Norm := ⟨"养老机构", "建立入院评估制度，按照规定对老年人的身心状况进行评估，并根据评估结果提供分级分类服务", .require⟩
theorem cases_d1e863f783fb_46 : Cases norm_d1e863f783fb_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　养老机构应当按照国家有关规定，建立健全建筑、消防、安全值守、设施设备、食品药品等安全管理制度，明确安全责任，开展安全风险评估和定期安全检查，及时消除安全隐患。 -/
def norm_d1e863f783fb_48 : Norm := ⟨"养老机构", "按照国家有关规定，建立健全建筑、消防、安全值守、设施设备、食品药品等安全管理制度，明确安全责任，开展安全风险评估和定期安全检查，及时消除安全隐患", .require⟩
theorem cases_d1e863f783fb_48 : Cases norm_d1e863f783fb_48 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　养老机构不得擅自暂停或者终止养老服务。 -/
def norm_d1e863f783fb_49 : Norm := ⟨"养老机构", "擅自暂停或者终止养老服务", .forbid⟩
theorem cases_d1e863f783fb_49 : Cases norm_d1e863f783fb_49 .opposed .aligned := prohibition _ _

/- 原文节选　第五十八条　民政部门应当会同有关部门引导提供养老服务的机构合理确定养老服务人员的薪酬待遇，建立薪酬指导价位定期发布制度，推动职业资格等级、职业技能等级、职称序列等级与养老服务人员薪酬待遇相匹配，促进养老服务人员劳动报酬合理增长。 -/
def norm_d1e863f783fb_58 : Norm := ⟨"民政部门", "会同有关部门引导提供养老服务的机构合理确定养老服务人员的薪酬待遇，建立薪酬指导价位定期发布制度，推动职业资格等级、职业技能等级、职称序列等级与养老服务人员薪酬待遇相匹配，促进养老服务人员劳动报酬合理增长", .require⟩
theorem cases_d1e863f783fb_58 : Cases norm_d1e863f783fb_58 .aligned .opposed := obligation _ _

/- 原文节选　第六十条　提供养老服务的机构不得招录有歧视、侮辱、虐待、遗弃老年人等违法记录的人员从事养老服务工作。 -/
def norm_d1e863f783fb_60 : Norm := ⟨"提供养老服务的机构", "招录有歧视、侮辱、虐待、遗弃老年人等违法记录的人员从事养老服务工作", .forbid⟩
theorem cases_d1e863f783fb_60 : Cases norm_d1e863f783fb_60 .opposed .aligned := prohibition _ _

/- 原文节选　第六十二条　民政部门应当建立健全养老服务质量监测和等级评定制度，定期对养老机构、乡镇（街道）养老服务中心、村（社区）养老服务站点等的设施设备、人员配备、管理水平、服务质量、老年人及其家属满意度等进行综合评定。 -/
def norm_d1e863f783fb_62 : Norm := ⟨"民政部门", "建立健全养老服务质量监测和等级评定制度，定期对养老机构、乡镇（街道）养老服务中心、村（社区）养老服务站点等的设施设备、人员配备、管理水平、服务质量、老年人及其家属满意度等进行综合评定", .require⟩
theorem cases_d1e863f783fb_62 : Cases norm_d1e863f783fb_62 .aligned .opposed := obligation _ _

/- 原文节选　第六十三条　民政部门应当会同有关部门加快推进养老服务领域社会信用体系建设，加强养老服务人员和机构的信用信息记录、归集、共享和披露，并将信用信息作为享受扶持保障政策的参考依据，对存在严重失信行为的养老机构及其人员依法实施联合惩戒。 -/
def norm_d1e863f783fb_63 : Norm := ⟨"民政部门", "会同有关部门加快推进养老服务领域社会信用体系建设，加强养老服务人员和机构的信用信息记录、归集、共享和披露，并将信用信息作为享受扶持保障政策的参考依据，对存在严重失信行为的养老机构及其人员依法实施联合惩戒", .require⟩
theorem cases_d1e863f783fb_63 : Cases norm_d1e863f783fb_63 .aligned .opposed := obligation _ _

/- 原文节选　第六十四条　民政部门应当按照国家有关规定，会同有关部门建立健全养老服务标准体系，并开展养老服务标准化宣传和推广应用工作。 -/
def norm_d1e863f783fb_64 : Norm := ⟨"民政部门", "按照国家有关规定，会同有关部门建立健全养老服务标准体系，并开展养老服务标准化宣传和推广应用工作", .require⟩
theorem cases_d1e863f783fb_64 : Cases norm_d1e863f783fb_64 .aligned .opposed := obligation _ _

/- 原文节选　第六十五条　养老服务行业协会应当健全行业规范，加强行业自律，推动行业诚信体系建设，提升养老行业服务质量，引导和规范养老服务行业高质量发展。 -/
def norm_d1e863f783fb_65 : Norm := ⟨"养老服务行业协会", "健全行业规范，加强行业自律，推动行业诚信体系建设，提升养老行业服务质量，引导和规范养老服务行业高质量发展", .require⟩
theorem cases_d1e863f783fb_65 : Cases norm_d1e863f783fb_65 .aligned .opposed := obligation _ _

/- 《重庆市军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef1e8ef850f43
-/
/- 原文节选　第八条　各级人民政府应当通过多种形式加强国防和军事设施保护教育，增强全民军事设施保护意识和国防观念。 -/
def norm_4f5cb70ea65d_8 : Norm := ⟨"各级人民政府", "通过多种形式加强国防和军事设施保护教育，增强全民军事设施保护意识和国防观念", .require⟩
theorem cases_4f5cb70ea65d_8 : Cases norm_4f5cb70ea65d_8 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　各级人民政府和有关军事机关应当加强辖区内线状军事设施的保护工作。 -/
def norm_4f5cb70ea65d_19 : Norm := ⟨"各级人民政府和有关军事机关", "加强辖区内线状军事设施的保护工作", .require⟩
theorem cases_4f5cb70ea65d_19 : Cases norm_4f5cb70ea65d_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　区县（自治县）人民政府应当按照规定为军事禁区、军事管理区设置标志牌，为军事禁区外围安全控制范围设置安全警戒标志，为没有划入军事禁区、军事管理区的作战工程安全保护范围设置界线标志，并保持完好。 -/
def norm_4f5cb70ea65d_21 : Norm := ⟨"区县（自治县）人民政府", "按照规定为军事禁区、军事管理区设置标志牌，为军事禁区外围安全控制范围设置安全警戒标志，为没有划入军事禁区、军事管理区的作战工程安全保护范围设置界线标志，并保持完好", .require⟩
theorem cases_4f5cb70ea65d_21 : Cases norm_4f5cb70ea65d_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　任何组织和个人不得擅自利用军事设施或者利用军事禁区、军事管理区的围墙、铁丝网、障碍物等围界设施搭建民用设施。 -/
def norm_4f5cb70ea65d_22 : Norm := ⟨"任何组织和个人", "擅自利用军事设施或者利用军事禁区、军事管理区的围墙、铁丝网、障碍物等围界设施搭建民用设施", .forbid⟩
theorem cases_4f5cb70ea65d_22 : Cases norm_4f5cb70ea65d_22 .opposed .aligned := prohibition _ _

/- 《重庆市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1380a4fe0148
-/
/- 原文节选　第十三条　市人民政府及其有关部门应当组织开展农业机械化技术攻关、试验与示范等活动，优先支持适应丘陵山区的农业机械化科研开发，鼓励发展智能、环保、安全的农业机械装备，促进基础性、关键性、公益性农业机械科学研究和先进适用农业机械的推广应用。 -/
def norm_546193f402a3_13 : Norm := ⟨"市人民政府及其有关部门", "组织开展农业机械化技术攻关、试验与示范等活动，优先支持适应丘陵山区的农业机械化科研开发，鼓励发展智能、环保、安全的农业机械装备，促进基础性、关键性、公益性农业机械科学研究和先进适用农业机械的推广应用", .require⟩
theorem cases_546193f402a3_13 : Cases norm_546193f402a3_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市农业农村主管部门应当根据农业机械化发展规划和农业生产需求，会同有关部门编制农业机械化科研开发项目目录和支持推广先进适用的农业机械品目，并定期调整。 -/
def norm_546193f402a3_14 : Norm := ⟨"市农业农村主管部门", "根据农业机械化发展规划和农业生产需求，会同有关部门编制农业机械化科研开发项目目录和支持推广先进适用的农业机械品目，并定期调整", .require⟩
theorem cases_546193f402a3_14 : Cases norm_546193f402a3_14 .aligned .opposed := obligation _ _

/- 《重庆市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d751405a559c6
-/
/- 原文节选　第九条　任何单位和个人不得破坏、损坏、非法占用或者非法利用农村公路、农村公路用地和农村公路附属设施。 -/
def norm_ad3359e67892_9 : Norm := ⟨"任何单位和个人", "破坏、损坏、非法占用或者非法利用农村公路、农村公路用地和农村公路附属设施", .forbid⟩
theorem cases_ad3359e67892_9 : Cases norm_ad3359e67892_9 .opposed .aligned := prohibition _ _

/- 原文节选　第十二条　区县（自治县）交通运输主管部门应当组织编制农村公路建设项目年度计划，经区县（自治县）人民政府同意后，报市交通运输主管部门备案。 -/
def norm_ad3359e67892_12 : Norm := ⟨"区县（自治县）交通运输主管部门", "组织编制农村公路建设项目年度计划，经区县（自治县）人民政府同意后，报市交通运输主管部门备案", .require⟩
theorem cases_ad3359e67892_12 : Cases norm_ad3359e67892_12 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　农村公路建设单位应当严格按照国家有关档案管理的规定，及时收集、整理建设项目各环节的文件资料，建立、健全建设项目档案，并在建设工程竣工验收后，及时向区县（自治县）交通运输主管部门移交建设项目档案。 -/
def norm_ad3359e67892_19 : Norm := ⟨"农村公路建设单位", "严格按照国家有关档案管理的规定，及时收集、整理建设项目各环节的文件资料，建立、健全建设项目档案，并在建设工程竣工验收后，及时向区县（自治县）交通运输主管部门移交建设项目档案", .require⟩
theorem cases_ad3359e67892_19 : Cases norm_ad3359e67892_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　区县（自治县）人民政府应当确定自农村公路用地外缘起向外的距离，按照县道不少于十米、乡道不少于五米、村道不少于三米的标准划定公路建筑控制区。 -/
def norm_ad3359e67892_21 : Norm := ⟨"区县（自治县）人民政府", "确定自农村公路用地外缘起向外的距离，按照县道不少于十米、乡道不少于五米、村道不少于三米的标准划定公路建筑控制区", .require⟩
theorem cases_ad3359e67892_21 : Cases norm_ad3359e67892_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　各级人民政府应当按照国家有关规定，落实农村公路养护资金财政支出责任，加强农村公路资产管理。 -/
def norm_ad3359e67892_24 : Norm := ⟨"各级人民政府", "按照国家有关规定，落实农村公路养护资金财政支出责任，加强农村公路资产管理", .require⟩
theorem cases_ad3359e67892_24 : Cases norm_ad3359e67892_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　区县（自治县）交通运输主管部门应当按照国家要求定期开展农村公路技术状况检测和评定，对具备条件的农村公路开展路面技术状况自动化检测，检测和评定结果作为实施农村公路养护的重要依据。 -/
def norm_ad3359e67892_26 : Norm := ⟨"区县（自治县）交通运输主管部门", "按照国家要求定期开展农村公路技术状况检测和评定，对具备条件的农村公路开展路面技术状况自动化检测，检测和评定结果作为实施农村公路养护的重要依据", .require⟩
theorem cases_ad3359e67892_26 : Cases norm_ad3359e67892_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　区县（自治县）人民政府应当按照国家规定建立健全农村公路及其附属设施的安全隐患排查治理机制，加强农村公路安全隐患排查和治理、应急保障和防灾抗灾能力建设，组织落实农村公路突发事件应急预案制定、应急物资储备、灾害监测预警等方面的责任。 -/
def norm_ad3359e67892_28 : Norm := ⟨"区县（自治县）人民政府", "按照国家规定建立健全农村公路及其附属设施的安全隐患排查治理机制，加强农村公路安全隐患排查和治理、应急保障和防灾抗灾能力建设，组织落实农村公路突发事件应急预案制定、应急物资储备、灾害监测预警等方面的责任", .require⟩
theorem cases_ad3359e67892_28 : Cases norm_ad3359e67892_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　区县（自治县）交通运输主管部门应当会同同级公安机关、应急管理部门等建立农村客运班线通行条件联合审核和协同监管机制。 -/
def norm_ad3359e67892_29 : Norm := ⟨"区县（自治县）交通运输主管部门", "会同同级公安机关、应急管理部门等建立农村客运班线通行条件联合审核和协同监管机制", .require⟩
theorem cases_ad3359e67892_29 : Cases norm_ad3359e67892_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　市交通运输主管部门应当会同有关部门制定区县（自治县）、乡镇（街道）、村（社区）三级物流网络节点建设标准。 -/
def norm_ad3359e67892_30 : Norm := ⟨"市交通运输主管部门", "会同有关部门制定区县（自治县）、乡镇（街道）、村（社区）三级物流网络节点建设标准", .require⟩
theorem cases_ad3359e67892_30 : Cases norm_ad3359e67892_30 .aligned .opposed := obligation _ _

/- 《重庆市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d751a5f4d5a60
-/
/- 原文节选　第四条　农村集体经济组织应当坚持中国共产党的领导，在乡镇党委、街道党工委和村党组织的领导下依法履职。 -/
def norm_10fd189dace9_4 : Norm := ⟨"农村集体经济组织", "坚持中国共产党的领导，在乡镇党委、街道党工委和村党组织的领导下依法履职", .require⟩
theorem cases_10fd189dace9_4 : Cases norm_10fd189dace9_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　各级人民政府应当加强对农村集体资产管理工作的领导，建立健全农村集体资产监督管理服务体系，配备与农村集体资产监督管理工作相适应的专业人员。 -/
def norm_10fd189dace9_6 : Norm := ⟨"各级人民政府", "加强对农村集体资产管理工作的领导，建立健全农村集体资产监督管理服务体系，配备与农村集体资产监督管理工作相适应的专业人员", .require⟩
theorem cases_10fd189dace9_6 : Cases norm_10fd189dace9_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　农村集体经济组织应当每年开展资产清查，按照资产类别建立台账，如实登记资产存量以及变动情况。 -/
def norm_10fd189dace9_9 : Norm := ⟨"农村集体经济组织", "每年开展资产清查，按照资产类别建立台账，如实登记资产存量以及变动情况", .require⟩
theorem cases_10fd189dace9_9 : Cases norm_10fd189dace9_9 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　农村集体经济组织应当对其独资、控股的企业进行监督管理，建立健全农村集体资产风险防范机制，保障农村集体资产安全。 -/
def norm_10fd189dace9_17 : Norm := ⟨"农村集体经济组织", "对其独资、控股的企业进行监督管理，建立健全农村集体资产风险防范机制，保障农村集体资产安全", .require⟩
theorem cases_10fd189dace9_17 : Cases norm_10fd189dace9_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　农村集体经济组织应当坚持经营性债务与发展需要相适应的原则，严格控制集体经营风险和债务。 -/
def norm_10fd189dace9_18 : Norm := ⟨"农村集体经济组织", "坚持经营性债务与发展需要相适应的原则，严格控制集体经营风险和债务", .require⟩
theorem cases_10fd189dace9_18 : Cases norm_10fd189dace9_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　农村集体经济组织应当加强集体资产管理，建立集体经济财务公开制度，接受集体经济成员监督，促进集体资产保值增值。 -/
def norm_10fd189dace9_22 : Norm := ⟨"农村集体经济组织", "加强集体资产管理，建立集体经济财务公开制度，接受集体经济成员监督，促进集体资产保值增值", .require⟩
theorem cases_10fd189dace9_22 : Cases norm_10fd189dace9_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　农村集体经济组织应当按照国家和本市有关档案管理的规定，建立农村集体资产管理档案并妥善保管。 -/
def norm_10fd189dace9_23 : Norm := ⟨"农村集体经济组织", "按照国家和本市有关档案管理的规定，建立农村集体资产管理档案并妥善保管", .require⟩
theorem cases_10fd189dace9_23 : Cases norm_10fd189dace9_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市农业农村主管部门应当加强全市农村集体资产数字化智慧化管理系统的建设和使用。 -/
def norm_10fd189dace9_24 : Norm := ⟨"市农业农村主管部门", "加强全市农村集体资产数字化智慧化管理系统的建设和使用", .require⟩
theorem cases_10fd189dace9_24 : Cases norm_10fd189dace9_24 .aligned .opposed := obligation _ _

/- 《重庆市动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4ac2e73e0669
-/
/- 原文节选　第十一条　饲养动物的单位和个人应当履行动物疫病强制免疫义务，按照强制免疫计划和实施方案以及技术规范，对动物实施免疫接种，并按照国家有关规定建立免疫档案、加施畜禽标识，保证免疫信息完整准确、可追溯。 -/
def norm_366746c519ba_11 : Norm := ⟨"饲养动物的单位和个人", "履行动物疫病强制免疫义务，按照强制免疫计划和实施方案以及技术规范，对动物实施免疫接种，并按照国家有关规定建立免疫档案、加施畜禽标识，保证免疫信息完整准确、可追溯", .require⟩
theorem cases_366746c519ba_11 : Cases norm_366746c519ba_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市人民政府应当制定动物和动物产品集中无害化处理场所建设规划，建立政府主导、市场运作、财政补助与保险联动的无害化处理机制。 -/
def norm_366746c519ba_24 : Norm := ⟨"市人民政府", "制定动物和动物产品集中无害化处理场所建设规划，建立政府主导、市场运作、财政补助与保险联动的无害化处理机制", .require⟩
theorem cases_366746c519ba_24 : Cases norm_366746c519ba_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　区县（自治县）人民政府应当配备与动物、动物产品检疫工作相适应的官方兽医，并保障检疫工作条件。 -/
def norm_366746c519ba_27 : Norm := ⟨"区县（自治县）人民政府", "配备与动物、动物产品检疫工作相适应的官方兽医，并保障检疫工作条件", .require⟩
theorem cases_366746c519ba_27 : Cases norm_366746c519ba_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　市人民政府农业农村主管部门应当会同有关部门研究制定动物防疫人才培养计划并组织实施。 -/
def norm_366746c519ba_36 : Norm := ⟨"市人民政府农业农村主管部门", "会同有关部门研究制定动物防疫人才培养计划并组织实施", .require⟩
theorem cases_366746c519ba_36 : Cases norm_366746c519ba_36 .aligned .opposed := obligation _ _

/- 《重庆市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d5add4f064d
-/
/- 原文节选　第十条　人力资源社会保障主管部门应当建立用工信息采集制度，完善劳动保障监察信息档案，建立全市统一的劳动保障监察管理信息系统。 -/
def norm_4a656ddb1a62_10 : Norm := ⟨"人力资源社会保障主管部门", "建立用工信息采集制度，完善劳动保障监察信息档案，建立全市统一的劳动保障监察管理信息系统", .require⟩
theorem cases_4a656ddb1a62_10 : Cases norm_4a656ddb1a62_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　人力资源社会保障主管部门应当建立用人单位劳动保障守法诚信档案，完善劳动保障守法诚信等级评价和公示制度，实行分级、分类监管。 -/
def norm_4a656ddb1a62_11 : Norm := ⟨"人力资源社会保障主管部门", "建立用人单位劳动保障守法诚信档案，完善劳动保障守法诚信等级评价和公示制度，实行分级、分类监管", .require⟩
theorem cases_4a656ddb1a62_11 : Cases norm_4a656ddb1a62_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　人力资源社会保障主管部门应当建立健全举报投诉制度，设置举报投诉专门场所、举报投诉信箱和电子信箱，公布举报投诉电话，指定专人受理举报投诉和依法告知处理结果。 -/
def norm_4a656ddb1a62_20 : Norm := ⟨"人力资源社会保障主管部门", "建立健全举报投诉制度，设置举报投诉专门场所、举报投诉信箱和电子信箱，公布举报投诉电话，指定专人受理举报投诉和依法告知处理结果", .require⟩
theorem cases_4a656ddb1a62_20 : Cases norm_4a656ddb1a62_20 .aligned .opposed := obligation _ _

/- 《重庆市医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d50795f050f
-/
/- 原文节选　第十四条　区县（自治县）卫生健康主管部门应当在核发《设置医疗机构批准书》的十个工作日内，向市卫生健康主管部门备案。 -/
def norm_7f757487f8e1_14 : Norm := ⟨"区县（自治县）卫生健康主管部门", "在核发《设置医疗机构批准书》的十个工作日内，向市卫生健康主管部门备案", .require⟩
theorem cases_7f757487f8e1_14 : Cases norm_7f757487f8e1_14 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　申请人应当在《设置医疗机构批准书》有效期内取得《医疗机构执业许可证》。 -/
def norm_7f757487f8e1_18 : Norm := ⟨"申请人", "在《设置医疗机构批准书》有效期内取得《医疗机构执业许可证》", .require⟩
theorem cases_7f757487f8e1_18 : Cases norm_7f757487f8e1_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　医疗机构应当定期向原许可机关办理《医疗机构执业许可证》校验手续。 -/
def norm_7f757487f8e1_27 : Norm := ⟨"医疗机构", "定期向原许可机关办理《医疗机构执业许可证》校验手续", .require⟩
theorem cases_7f757487f8e1_27 : Cases norm_7f757487f8e1_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　医疗机构应当加强对医务人员的医德医风教育，促进医务人员恪守职业道德，发扬人道主义精神。 -/
def norm_7f757487f8e1_31 : Norm := ⟨"医疗机构", "加强对医务人员的医德医风教育，促进医务人员恪守职业道德，发扬人道主义精神", .require⟩
theorem cases_7f757487f8e1_31 : Cases norm_7f757487f8e1_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　医疗机构应当将《医疗机构执业许可证》、诊疗科目、诊疗时间、医务人员及其资质情况、收费标准等公示于明显位置。 -/
def norm_7f757487f8e1_32 : Norm := ⟨"医疗机构", "将《医疗机构执业许可证》、诊疗科目、诊疗时间、医务人员及其资质情况、收费标准等公示于明显位置", .require⟩
theorem cases_7f757487f8e1_32 : Cases norm_7f757487f8e1_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　医疗机构应当按照核准登记或者备案的诊疗科目开展诊疗活动。 -/
def norm_7f757487f8e1_33 : Norm := ⟨"医疗机构", "按照核准登记或者备案的诊疗科目开展诊疗活动", .require⟩
theorem cases_7f757487f8e1_33 : Cases norm_7f757487f8e1_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　医疗机构应当严格执行消毒隔离制度，采取科学有效的措施处理医疗废物和污水，预防和减少医院感染及环境污染。 -/
def norm_7f757487f8e1_35 : Norm := ⟨"医疗机构", "严格执行消毒隔离制度，采取科学有效的措施处理医疗废物和污水，预防和减少医院感染及环境污染", .require⟩
theorem cases_7f757487f8e1_35 : Cases norm_7f757487f8e1_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　医疗机构应当允许符合条件的医师进行多点执业。 -/
def norm_7f757487f8e1_36 : Norm := ⟨"医疗机构", "允许符合条件的医师进行多点执业", .require⟩
theorem cases_7f757487f8e1_36 : Cases norm_7f757487f8e1_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　医疗机构应当建立病历管理制度，妥善保存病历、处方签等医学文书以及相关资料，保持其真实、完整。 -/
def norm_7f757487f8e1_39 : Norm := ⟨"医疗机构", "建立病历管理制度，妥善保存病历、处方签等医学文书以及相关资料，保持其真实、完整", .require⟩
theorem cases_7f757487f8e1_39 : Cases norm_7f757487f8e1_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　医疗机构应当使用标注本机构真实信息的处方签、药品袋等医学文书。 -/
def norm_7f757487f8e1_40 : Norm := ⟨"医疗机构", "使用标注本机构真实信息的处方签、药品袋等医学文书", .require⟩
theorem cases_7f757487f8e1_40 : Cases norm_7f757487f8e1_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　医疗机构应当按照价格主管部门的有关规定收取医疗费用，详列细项，并出具收据。 -/
def norm_7f757487f8e1_41 : Norm := ⟨"医疗机构", "按照价格主管部门的有关规定收取医疗费用，详列细项，并出具收据", .require⟩
theorem cases_7f757487f8e1_41 : Cases norm_7f757487f8e1_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　医疗机构应当依法履行公共卫生服务、应急救援等义务，承担支援农村、指导基层医疗卫生工作等任务。 -/
def norm_7f757487f8e1_44 : Norm := ⟨"医疗机构", "依法履行公共卫生服务、应急救援等义务，承担支援农村、指导基层医疗卫生工作等任务", .require⟩
theorem cases_7f757487f8e1_44 : Cases norm_7f757487f8e1_44 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　医疗机构应当建立健全内部监督制度，对医德医风、服务质量、医疗安全等进行监督检查，对发现的问题及时整改。 -/
def norm_7f757487f8e1_55 : Norm := ⟨"医疗机构", "建立健全内部监督制度，对医德医风、服务质量、医疗安全等进行监督检查，对发现的问题及时整改", .require⟩
theorem cases_7f757487f8e1_55 : Cases norm_7f757487f8e1_55 .aligned .opposed := obligation _ _

/- 原文节选　第五十七条　医疗机构应当实行院务公开，接受职工、患者的监督，促进科学民主管理。 -/
def norm_7f757487f8e1_57 : Norm := ⟨"医疗机构", "实行院务公开，接受职工、患者的监督，促进科学民主管理", .require⟩
theorem cases_7f757487f8e1_57 : Cases norm_7f757487f8e1_57 .aligned .opposed := obligation _ _

/- 原文节选　第五十八条　医疗机构应当接受社会组织、行风评议代表和行风监督员、媒体等的监督。 -/
def norm_7f757487f8e1_58 : Norm := ⟨"医疗机构", "接受社会组织、行风评议代表和行风监督员、媒体等的监督", .require⟩
theorem cases_7f757487f8e1_58 : Cases norm_7f757487f8e1_58 .aligned .opposed := obligation _ _

/- 原文节选　第五十九条　医疗行业协会应当发挥行业指导、自律和监督作用，促进医疗机构不断提升服务质量和管理水平。 -/
def norm_7f757487f8e1_59 : Norm := ⟨"医疗行业协会", "发挥行业指导、自律和监督作用，促进医疗机构不断提升服务质量和管理水平", .require⟩
theorem cases_7f757487f8e1_59 : Cases norm_7f757487f8e1_59 .aligned .opposed := obligation _ _

/- 《重庆市单位内部治安保卫工作条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199cd1e8d4d4d43
-/
/- 原文节选　第六条　单位应当根据实际情况需要，自行设立治安保卫机构或者配备与治安保卫任务相适应的专职或者兼职治安保卫人员。 -/
def norm_3a84a58ef79c_6 : Norm := ⟨"单位", "根据实际情况需要，自行设立治安保卫机构或者配备与治安保卫任务相适应的专职或者兼职治安保卫人员", .require⟩
theorem cases_3a84a58ef79c_6 : Cases norm_3a84a58ef79c_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　单位应当在成立之日起三十日内，将治安保卫机构设置情况和治安保卫人员配备情况，向市或者区县（自治县）公安机关备案。 -/
def norm_3a84a58ef79c_8 : Norm := ⟨"单位", "在成立之日起三十日内，将治安保卫机构设置情况和治安保卫人员配备情况，向市或者区县（自治县）公安机关备案", .require⟩
theorem cases_3a84a58ef79c_8 : Cases norm_3a84a58ef79c_8 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　单位应当定期检查各项治安保卫工作制度和安全防范措施的落实情况。 -/
def norm_3a84a58ef79c_12 : Norm := ⟨"单位", "定期检查各项治安保卫工作制度和安全防范措施的落实情况", .require⟩
theorem cases_3a84a58ef79c_12 : Cases norm_3a84a58ef79c_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　单位治安保卫人员应当忠于职守，严格依法办事。 -/
def norm_3a84a58ef79c_13 : Norm := ⟨"单位治安保卫人员", "忠于职守，严格依法办事", .require⟩
theorem cases_3a84a58ef79c_13 : Cases norm_3a84a58ef79c_13 .aligned .opposed := obligation _ _

/- 《重庆市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165407afdde0294
-/
/- 原文节选　第九条　各级人民政府和有关部门应当组织开展历史文化名城、名镇、名村、街区，传统风貌区，历史建筑和传统风貌建筑保护的宣传教育活动，普及保护知识，增强全社会保护意识。 -/
def norm_ddf2fb5a196c_9 : Norm := ⟨"各级人民政府和有关部门", "组织开展历史文化名城、名镇、名村、街区，传统风貌区，历史建筑和传统风貌建筑保护的宣传教育活动，普及保护知识，增强全社会保护意识", .require⟩
theorem cases_ddf2fb5a196c_9 : Cases norm_ddf2fb5a196c_9 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　区县（自治县）人民政府应当对预先保护对象进行保护，并制作预先保护通知送达所有权人、使用人。 -/
def norm_ddf2fb5a196c_18 : Norm := ⟨"区县（自治县）人民政府", "对预先保护对象进行保护，并制作预先保护通知送达所有权人、使用人", .require⟩
theorem cases_ddf2fb5a196c_18 : Cases norm_ddf2fb5a196c_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市城乡规划主管部门应当会同市文物主管部门组织专家对预先保护对象进行审查论证，确定拟纳入保护名录的对象，报市人民政府审批，并向社会公布。 -/
def norm_ddf2fb5a196c_19 : Norm := ⟨"市城乡规划主管部门", "会同市文物主管部门组织专家对预先保护对象进行审查论证，确定拟纳入保护名录的对象，报市人民政府审批，并向社会公布", .require⟩
theorem cases_ddf2fb5a196c_19 : Cases norm_ddf2fb5a196c_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　组织编制机关应当将经依法批准的保护规划向社会公布。 -/
def norm_ddf2fb5a196c_27 : Norm := ⟨"组织编制机关", "将经依法批准的保护规划向社会公布", .require⟩
theorem cases_ddf2fb5a196c_27 : Cases norm_ddf2fb5a196c_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　区县（自治县）人民政府应当建立安全检查、隐患排查制度，制定年度修缮计划，并督促相关部门或者个人按照年度修缮计划开展修缮工作。 -/
def norm_ddf2fb5a196c_32 : Norm := ⟨"区县（自治县）人民政府", "建立安全检查、隐患排查制度，制定年度修缮计划，并督促相关部门或者个人按照年度修缮计划开展修缮工作", .require⟩
theorem cases_ddf2fb5a196c_32 : Cases norm_ddf2fb5a196c_32 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　区县（自治县）人民政府应当按照保护名录，建立保护档案。 -/
def norm_ddf2fb5a196c_42 : Norm := ⟨"区县（自治县）人民政府", "按照保护名录，建立保护档案", .require⟩
theorem cases_ddf2fb5a196c_42 : Cases norm_ddf2fb5a196c_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　城乡规划主管部门应当在建设工程选址意见书、建设用地规划条件函和建设用地规划许可证的附图、附件中载明保护对象和保护范围。 -/
def norm_ddf2fb5a196c_43 : Norm := ⟨"城乡规划主管部门", "在建设工程选址意见书、建设用地规划条件函和建设用地规划许可证的附图、附件中载明保护对象和保护范围", .require⟩
theorem cases_ddf2fb5a196c_43 : Cases norm_ddf2fb5a196c_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　城乡规划主管部门和城乡建设部门应当会同其他部门对保护责任人提供规划方案设计、施工现场指导、维修维护使用等技术援助。 -/
def norm_ddf2fb5a196c_45 : Norm := ⟨"城乡规划主管部门和城乡建设部门", "会同其他部门对保护责任人提供规划方案设计、施工现场指导、维修维护使用等技术援助", .require⟩
theorem cases_ddf2fb5a196c_45 : Cases norm_ddf2fb5a196c_45 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　区县（自治县）人民政府应当对历史文化名镇、名村、街区，传统风貌区进行业态策划，规定各类业态构成比例，控制商业开发，鼓励开展当地传统手工业、特色产品、非物质文化遗产传承和利用等具有地方特色的生产经营活动。 -/
def norm_ddf2fb5a196c_51 : Norm := ⟨"区县（自治县）人民政府", "对历史文化名镇、名村、街区，传统风貌区进行业态策划，规定各类业态构成比例，控制商业开发，鼓励开展当地传统手工业、特色产品、非物质文化遗产传承和利用等具有地方特色的生产经营活动", .require⟩
theorem cases_ddf2fb5a196c_51 : Cases norm_ddf2fb5a196c_51 .aligned .opposed := obligation _ _

/- 《重庆市反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff808181841cea5701841d7c62aa01c2
-/
/- 原文节选　第七条　任何组织和个人不得在明知或者应知他人实施第六条第一款规定的混淆行为的情况下，为其提供仓储、运输、邮寄、印刷、隐匿、经营场地、加工服务、广告服务（含广告设计、制作和发布）、商品展示、网络搜索、网络交易平台等便利条件，帮助实施混淆行为。 -/
def norm_1e0c451093a7_7 : Norm := ⟨"任何组织和个人", "在明知或者应知他人实施第六条第一款规定的混淆行为的情况下，为其提供仓储、运输、邮寄、印刷、隐匿、经营场地、加工服务、广告服务（含广告设计、制作和发布）、商品展示、网络搜索、网络交易平台等便利条件，帮助实施混淆行为", .forbid⟩
theorem cases_1e0c451093a7_7 : Cases norm_1e0c451093a7_7 .opposed .aligned := prohibition _ _

/- 原文节选　第二十二条　监督检查部门与有关部门应当加强反不正当竞争案件信息共享和协同工作，加强案件线索通报移送，开展调查取证协查协助，在重点领域、重点区域探索联合执法。 -/
def norm_1e0c451093a7_22 : Norm := ⟨"监督检查部门与有关部门", "加强反不正当竞争案件信息共享和协同工作，加强案件线索通报移送，开展调查取证协查协助，在重点领域、重点区域探索联合执法", .require⟩
theorem cases_1e0c451093a7_22 : Cases norm_1e0c451093a7_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　监督检查部门应当将经营者的不正当竞争行为纳入社会信用系统，依法实施信用监管。 -/
def norm_1e0c451093a7_23 : Norm := ⟨"监督检查部门", "将经营者的不正当竞争行为纳入社会信用系统，依法实施信用监管", .require⟩
theorem cases_1e0c451093a7_23 : Cases norm_1e0c451093a7_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　监督检查部门应当推动运用大数据、人工智能、区块链、云计算等现代信息技术，提高发现和查处不正当竞争行为的能力。 -/
def norm_1e0c451093a7_24 : Norm := ⟨"监督检查部门", "推动运用大数据、人工智能、区块链、云计算等现代信息技术，提高发现和查处不正当竞争行为的能力", .require⟩
theorem cases_1e0c451093a7_24 : Cases norm_1e0c451093a7_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　监督检查部门应当对新技术、新产业、新业态、新模式等新型经济形态中出现的不正当竞争行为进行分析和研究，为制定公平竞争政策提供参考。 -/
def norm_1e0c451093a7_27 : Norm := ⟨"监督检查部门", "对新技术、新产业、新业态、新模式等新型经济形态中出现的不正当竞争行为进行分析和研究，为制定公平竞争政策提供参考", .require⟩
theorem cases_1e0c451093a7_27 : Cases norm_1e0c451093a7_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　监督检查部门应当通过公开不正当竞争典型案例等方式，对经营者依法依规开展商业竞争进行指引，指导经营者建立健全商业秘密保护、反商业贿赂等公平竞争管理制度。 -/
def norm_1e0c451093a7_28 : Norm := ⟨"监督检查部门", "通过公开不正当竞争典型案例等方式，对经营者依法依规开展商业竞争进行指引，指导经营者建立健全商业秘密保护、反商业贿赂等公平竞争管理制度", .require⟩
theorem cases_1e0c451093a7_28 : Cases norm_1e0c451093a7_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　监督检查部门应当通过以案释法、情景互动等方式开展公平竞争法治宣传，引导市场主体合法经营、依法维护自身合法权益，不断增强全社会公平竞争意识。 -/
def norm_1e0c451093a7_32 : Norm := ⟨"监督检查部门", "通过以案释法、情景互动等方式开展公平竞争法治宣传，引导市场主体合法经营、依法维护自身合法权益，不断增强全社会公平竞争意识", .require⟩
theorem cases_1e0c451093a7_32 : Cases norm_1e0c451093a7_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　市人民政府应当建立市场竞争状况评估制度，完善评估指标体系、健全评估标准和程序、强化评估结果运用，加强重点行业和新兴领域市场竞争状况评估，营造公平竞争市场环境，不断优化市场化、法治化、国际化营商环境。 -/
def norm_1e0c451093a7_33 : Norm := ⟨"市人民政府", "建立市场竞争状况评估制度，完善评估指标体系、健全评估标准和程序、强化评估结果运用，加强重点行业和新兴领域市场竞争状况评估，营造公平竞争市场环境，不断优化市场化、法治化、国际化营商环境", .require⟩
theorem cases_1e0c451093a7_33 : Cases norm_1e0c451093a7_33 .aligned .opposed := obligation _ _

/- 《重庆市反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d98dafb25fb8
-/
/- 原文节选　第六条　各级人民政府和有关部门应当通过多种形式开展反间谍安全防范宣传教育活动，将反间谍安全防范知识纳入教育、培训、普法宣传内容，加强新闻宣传和舆论引导，增强全民反间谍安全防范意识和国家安全素养。 -/
def norm_60242b3cbdaf_6 : Norm := ⟨"各级人民政府和有关部门", "通过多种形式开展反间谍安全防范宣传教育活动，将反间谍安全防范知识纳入教育、培训、普法宣传内容，加强新闻宣传和舆论引导，增强全民反间谍安全防范意识和国家安全素养", .require⟩
theorem cases_60242b3cbdaf_6 : Cases norm_60242b3cbdaf_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　国家安全机关应当畅通12339举报电话、信箱、网络平台等渠道，及时受理涉嫌间谍行为的信息和线索，并接受国家安全机关工作人员违法履职线索举报。 -/
def norm_60242b3cbdaf_8 : Norm := ⟨"国家安全机关", "畅通12339举报电话、信箱、网络平台等渠道，及时受理涉嫌间谍行为的信息和线索，并接受国家安全机关工作人员违法履职线索举报", .require⟩
theorem cases_60242b3cbdaf_8 : Cases norm_60242b3cbdaf_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市国家安全机关应当会同有关部门，根据单位性质、所属行业、涉密等级、涉外程度以及是否发生过危害国家安全案件、事件等因素，依法编制、动态调整本市反间谍安全防范重点单位名录，并书面告知重点单位。 -/
def norm_60242b3cbdaf_9 : Norm := ⟨"市国家安全机关", "会同有关部门，根据单位性质、所属行业、涉密等级、涉外程度以及是否发生过危害国家安全案件、事件等因素，依法编制、动态调整本市反间谍安全防范重点单位名录，并书面告知重点单位", .require⟩
theorem cases_60242b3cbdaf_9 : Cases norm_60242b3cbdaf_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　个人和组织应当协助配合国家安全机关依法开展反间谍工作，如实提供与反间谍工作相关的文件、数据、资料、物品，提供技术支持、实物查验等便利条件。 -/
def norm_60242b3cbdaf_23 : Norm := ⟨"个人和组织", "协助配合国家安全机关依法开展反间谍工作，如实提供与反间谍工作相关的文件、数据、资料、物品，提供技术支持、实物查验等便利条件", .require⟩
theorem cases_60242b3cbdaf_23 : Cases norm_60242b3cbdaf_23 .aligned .opposed := obligation _ _

/- 《重庆市司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b4ab61f7e43e2
-/
/- 原文节选　第十三条　市司法行政部门应当编制本市司法鉴定人和司法鉴定机构名册，定期更新并向社会公告。 -/
def norm_7ec003e486ca_13 : Norm := ⟨"市司法行政部门", "编制本市司法鉴定人和司法鉴定机构名册，定期更新并向社会公告", .require⟩
theorem cases_7ec003e486ca_13 : Cases norm_7ec003e486ca_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　司法鉴定机构应当对委托鉴定事项、鉴定材料等进行审查。 -/
def norm_7ec003e486ca_24 : Norm := ⟨"司法鉴定机构", "对委托鉴定事项、鉴定材料等进行审查", .require⟩
theorem cases_7ec003e486ca_24 : Cases norm_7ec003e486ca_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　市司法行政部门应当按照合理布局、优化结构、有序发展的要求制定司法鉴定行业发展规划，推动现代公共法律服务体系建设和司法鉴定资源均衡发展，为社会提供优质、高效、便民的专业技术服务。 -/
def norm_7ec003e486ca_39 : Norm := ⟨"市司法行政部门", "按照合理布局、优化结构、有序发展的要求制定司法鉴定行业发展规划，推动现代公共法律服务体系建设和司法鉴定资源均衡发展，为社会提供优质、高效、便民的专业技术服务", .require⟩
theorem cases_7ec003e486ca_39 : Cases norm_7ec003e486ca_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　市司法行政部门应当建立健全并监督执行司法鉴定机构、司法鉴定人执业能力考核评估机制、诚信评价机制、奖惩机制、退出机制。 -/
def norm_7ec003e486ca_43 : Norm := ⟨"市司法行政部门", "建立健全并监督执行司法鉴定机构、司法鉴定人执业能力考核评估机制、诚信评价机制、奖惩机制、退出机制", .require⟩
theorem cases_7ec003e486ca_43 : Cases norm_7ec003e486ca_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　司法行政部门应当按照《重庆市社会信用条例》规定，将司法鉴定机构、司法鉴定人的信用信息归集到本市社会信用信息平台，并依法采取信用激励和惩戒措施。 -/
def norm_7ec003e486ca_47 : Norm := ⟨"司法行政部门", "按照《重庆市社会信用条例》规定，将司法鉴定机构、司法鉴定人的信用信息归集到本市社会信用信息平台，并依法采取信用激励和惩戒措施", .require⟩
theorem cases_7ec003e486ca_47 : Cases norm_7ec003e486ca_47 .aligned .opposed := obligation _ _

/- 《重庆市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5ccf3403752
-/
/- 原文节选　第八条　制定机关应当建立健全工作机制，依照法定权限和程序制定、发布规范性文件，明确负责规范性文件报送备案工作的机构和人员，加强规范性文件报送备案工作。 -/
def norm_db50c4654fe3_8 : Norm := ⟨"制定机关", "建立健全工作机制，依照法定权限和程序制定、发布规范性文件，明确负责规范性文件报送备案工作的机构和人员，加强规范性文件报送备案工作", .require⟩
theorem cases_db50c4654fe3_8 : Cases norm_db50c4654fe3_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　制定机关应当建立健全常态化清理工作机制，根据维护法制统一的原则和改革发展的需要，定期对制定的规范性文件开展清理。 -/
def norm_db50c4654fe3_23 : Norm := ⟨"制定机关", "建立健全常态化清理工作机制，根据维护法制统一的原则和改革发展的需要，定期对制定的规范性文件开展清理", .require⟩
theorem cases_db50c4654fe3_23 : Cases norm_db50c4654fe3_23 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　备案审查工作机构应当建立健全备案审查衔接联动机制，加强与党委、人民政府、监察委员会、人民法院、人民检察院等的有关工作部门的联系，在双重备案联动、移交处理、联合审查、会商协调、信息共享、能力提升等方面加强协作配合，发挥备案审查制度合力，增强备案审查制度整体成效。 -/
def norm_db50c4654fe3_52 : Norm := ⟨"备案审查工作机构", "建立健全备案审查衔接联动机制，加强与党委、人民政府、监察委员会、人民法院、人民检察院等的有关工作部门的联系，在双重备案联动、移交处理、联合审查、会商协调、信息共享、能力提升等方面加强协作配合，发挥备案审查制度合力，增强备案审查制度整体成效", .require⟩
theorem cases_db50c4654fe3_52 : Cases norm_db50c4654fe3_52 .aligned .opposed := obligation _ _

/- 原文节选　第五十四条　制定机关应当做好有关规范性文件的入库审核、报送、清理、更新等工作，提供全面准确的法规、规章和其他规范性文件信息。 -/
def norm_db50c4654fe3_54 : Norm := ⟨"制定机关", "做好有关规范性文件的入库审核、报送、清理、更新等工作，提供全面准确的法规、规章和其他规范性文件信息", .require⟩
theorem cases_db50c4654fe3_54 : Cases norm_db50c4654fe3_54 .aligned .opposed := obligation _ _

/- 《重庆市哲学社会科学发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197436207ed163f
-/
/- 原文节选　第八条　哲学社会科学工作主管部门应当创新实施马克思主义理论研究和建设工程，统筹资源和研究力量，深入开展习近平新时代中国特色社会主义思想研究阐释。 -/
def norm_c7dc6621b01a_8 : Norm := ⟨"哲学社会科学工作主管部门", "创新实施马克思主义理论研究和建设工程，统筹资源和研究力量，深入开展习近平新时代中国特色社会主义思想研究阐释", .require⟩
theorem cases_c7dc6621b01a_8 : Cases norm_c7dc6621b01a_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市教育部门应当加强高等院校哲学社会科学学科专业设置和布局，推进一流学科和高质量教材体系建设，推动哲学社会科学与自然科学、工程技术科学交叉融合发展，促进基础学科健全扎实、重点学科优势突出、新兴学科和交叉学科创新发展、冷门学科代有传承，提升学科发展质量。 -/
def norm_c7dc6621b01a_11 : Norm := ⟨"市教育部门", "加强高等院校哲学社会科学学科专业设置和布局，推进一流学科和高质量教材体系建设，推动哲学社会科学与自然科学、工程技术科学交叉融合发展，促进基础学科健全扎实、重点学科优势突出、新兴学科和交叉学科创新发展、冷门学科代有传承，提升学科发展质量", .require⟩
theorem cases_c7dc6621b01a_11 : Cases norm_c7dc6621b01a_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　哲学社会科学工作主管部门应当会同有关部门推进国内外学术交流合作，建设国际学术交流与传播阵地，积极宣传推介本市哲学社会科学优秀成果，讲好中国故事、重庆故事，提升重庆文化软实力和优秀传统文化影响力。 -/
def norm_c7dc6621b01a_13 : Norm := ⟨"哲学社会科学工作主管部门", "会同有关部门推进国内外学术交流合作，建设国际学术交流与传播阵地，积极宣传推介本市哲学社会科学优秀成果，讲好中国故事、重庆故事，提升重庆文化软实力和优秀传统文化影响力", .require⟩
theorem cases_c7dc6621b01a_13 : Cases norm_c7dc6621b01a_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　新闻出版部门应当完善哲学社会科学成果出版资助机制，优化优秀成果出版流程，支持有条件的哲学社会科学机构创办有国内外影响力的学术期刊。 -/
def norm_c7dc6621b01a_14 : Norm := ⟨"新闻出版部门", "完善哲学社会科学成果出版资助机制，优化优秀成果出版流程，支持有条件的哲学社会科学机构创办有国内外影响力的学术期刊", .require⟩
theorem cases_c7dc6621b01a_14 : Cases norm_c7dc6621b01a_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　哲学社会科学工作主管部门应当统筹推进全市新型智库建设，完善新型智库发展的政策措施，支持哲学社会科学机构、有关企业等开展新型智库建设。 -/
def norm_c7dc6621b01a_15 : Norm := ⟨"哲学社会科学工作主管部门", "统筹推进全市新型智库建设，完善新型智库发展的政策措施，支持哲学社会科学机构、有关企业等开展新型智库建设", .require⟩
theorem cases_c7dc6621b01a_15 : Cases norm_c7dc6621b01a_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　哲学社会科学机构应当建立健全以学术质量、社会影响、实际效果等为衡量标准的评价指标，建立健全学术成果分类评价、代表作评价、第三方评估等制度，构建科学规范、公平公正的学术评价体系。 -/
def norm_c7dc6621b01a_16 : Norm := ⟨"哲学社会科学机构", "建立健全以学术质量、社会影响、实际效果等为衡量标准的评价指标，建立健全学术成果分类评价、代表作评价、第三方评估等制度，构建科学规范、公平公正的学术评价体系", .require⟩
theorem cases_c7dc6621b01a_16 : Cases norm_c7dc6621b01a_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　哲学社会科学机构应当建立哲学社会科学重点研究成果发布机制，加强研究成果的宣传推介。 -/
def norm_c7dc6621b01a_17 : Norm := ⟨"哲学社会科学机构", "建立哲学社会科学重点研究成果发布机制，加强研究成果的宣传推介", .require⟩
theorem cases_c7dc6621b01a_17 : Cases norm_c7dc6621b01a_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　哲学社会科学机构应当创新哲学社会科学普及形式，逐步推动哲学社会科学相关学术资源向社会免费开放共享。 -/
def norm_c7dc6621b01a_22 : Norm := ⟨"哲学社会科学机构", "创新哲学社会科学普及形式，逐步推动哲学社会科学相关学术资源向社会免费开放共享", .require⟩
theorem cases_c7dc6621b01a_22 : Cases norm_c7dc6621b01a_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　哲学社会科学工作主管部门应当会同有关部门加强哲学社会科学发展促进工作数字化建设，推动现代信息技术在哲学社会科学领域的应用，提升管理服务水平，促进信息开放共享。 -/
def norm_c7dc6621b01a_25 : Norm := ⟨"哲学社会科学工作主管部门", "会同有关部门加强哲学社会科学发展促进工作数字化建设，推动现代信息技术在哲学社会科学领域的应用，提升管理服务水平，促进信息开放共享", .require⟩
theorem cases_c7dc6621b01a_25 : Cases norm_c7dc6621b01a_25 .aligned .opposed := obligation _ _

/- 《重庆市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de131d0170b50
-/
/- 原文节选　第十一条　区县（自治县）人民政府应当根据国民经济和社会发展规划、国土空间规划、专项规划，结合本地区经济社会发展实际情况，统筹资金、房源，合理制定本地区国有土地上房屋征收项目年度计划，报市住房城乡建设主管部门备案。 -/
def norm_5ece454ddfa6_11 : Norm := ⟨"区县（自治县）人民政府", "根据国民经济和社会发展规划、国土空间规划、专项规划，结合本地区经济社会发展实际情况，统筹资金、房源，合理制定本地区国有土地上房屋征收项目年度计划，报市住房城乡建设主管部门备案", .require⟩
theorem cases_5ece454ddfa6_11 : Cases norm_5ece454ddfa6_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　区县（自治县）人民政府应当根据相关规划和计划、房屋调查登记、征收补偿方案征求意见和社会稳定风险评估情况，作出房屋征收决定。 -/
def norm_5ece454ddfa6_24 : Norm := ⟨"区县（自治县）人民政府", "根据相关规划和计划、房屋调查登记、征收补偿方案征求意见和社会稳定风险评估情况，作出房屋征收决定", .require⟩
theorem cases_5ece454ddfa6_24 : Cases norm_5ece454ddfa6_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　市住房城乡建设主管部门应当对房地产价格评估机构实施信用管理，健全房地产价格评估机构诚信记录，并向社会公布有关信息。 -/
def norm_5ece454ddfa6_29 : Norm := ⟨"市住房城乡建设主管部门", "对房地产价格评估机构实施信用管理，健全房地产价格评估机构诚信记录，并向社会公布有关信息", .require⟩
theorem cases_5ece454ddfa6_29 : Cases norm_5ece454ddfa6_29 .aligned .opposed := obligation _ _

/- 《重庆市国防动员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5731f35a7
-/
/- 原文节选　第五条　公民和组织应当依法完成国防动员任务。 -/
def norm_b2f111a027c4_5 : Norm := ⟨"公民和组织", "依法完成国防动员任务", .require⟩
theorem cases_b2f111a027c4_5 : Cases norm_b2f111a027c4_5 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　预备役人员应当依法参加训练。 -/
def norm_b2f111a027c4_30 : Norm := ⟨"预备役人员", "依法参加训练", .require⟩
theorem cases_b2f111a027c4_30 : Cases norm_b2f111a027c4_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　被征召的预备役人员所在单位应当协助区县（自治县）人民政府兵役机关做好本单位预备役人员的征召工作，督促其按照规定的时间、地点报到，并为被征召的预备役人员提供必要的条件。 -/
def norm_b2f111a027c4_33 : Norm := ⟨"被征召的预备役人员所在单位", "协助区县（自治县）人民政府兵役机关做好本单位预备役人员的征召工作，督促其按照规定的时间、地点报到，并为被征召的预备役人员提供必要的条件", .require⟩
theorem cases_b2f111a027c4_33 : Cases norm_b2f111a027c4_33 .aligned .opposed := obligation _ _

/- 《重庆市土地房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786
-/
/- 原文节选　第七条　市规划自然资源主管部门应当制定土地房屋权属登记技术规范，统一制作不动产登记簿、不动产权属证书、不动产登记证明。 -/
def norm_093e81c0475a_7 : Norm := ⟨"市规划自然资源主管部门", "制定土地房屋权属登记技术规范，统一制作不动产登记簿、不动产权属证书、不动产登记证明", .require⟩
theorem cases_093e81c0475a_7 : Cases norm_093e81c0475a_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市规划自然资源主管部门应当建立统一的土地房屋登记信息查询系统，为权利人、利害关系人提供查询服务，并为其复印资料提供便利。 -/
def norm_093e81c0475a_8 : Norm := ⟨"市规划自然资源主管部门", "建立统一的土地房屋登记信息查询系统，为权利人、利害关系人提供查询服务，并为其复印资料提供便利", .require⟩
theorem cases_093e81c0475a_8 : Cases norm_093e81c0475a_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　登记机构应当根据不动产登记簿的记载，缮写并向申请人核发不动产权属证书或者不动产登记证明。 -/
def norm_093e81c0475a_26 : Norm := ⟨"登记机构", "根据不动产登记簿的记载，缮写并向申请人核发不动产权属证书或者不动产登记证明", .require⟩
theorem cases_093e81c0475a_26 : Cases norm_093e81c0475a_26 .aligned .opposed := obligation _ _

/- 原文节选　第七十一条　登记机构应当根据司法机关提供的查封裁定书和协助执行通知书，将查封或者预查封的情况在不动产登记簿上加以记载。 -/
def norm_093e81c0475a_71 : Norm := ⟨"登记机构", "根据司法机关提供的查封裁定书和协助执行通知书，将查封或者预查封的情况在不动产登记簿上加以记载", .require⟩
theorem cases_093e81c0475a_71 : Cases norm_093e81c0475a_71 .aligned .opposed := obligation _ _

/- 《重庆市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501918c7f30217e34
-/
/- 原文节选　第六条　规划自然资源主管部门应当加强数字化建设，建立健全统一、多规合一的国土空间基础信息平台，促进与相关部门的数据共享和高效协同，整合与自然资源、生态环境、经济社会发展等相关的空间数据，对土地利用状况和管理情况进行动态监测，实现国土空间治理数字化，并依法公开土地管理相关信息。 -/
def norm_22e4e7aa1373_6 : Norm := ⟨"规划自然资源主管部门", "加强数字化建设，建立健全统一、多规合一的国土空间基础信息平台，促进与相关部门的数据共享和高效协同，整合与自然资源、生态环境、经济社会发展等相关的空间数据，对土地利用状况和管理情况进行动态监测，实现国土空间治理数字化，并依法公开土地管理相关信息", .require⟩
theorem cases_22e4e7aa1373_6 : Cases norm_22e4e7aa1373_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　各级人民政府和有关部门应当加强土地管理有关法律、法规的宣传，增强全社会十分珍惜、合理利用土地和切实保护耕地的意识。 -/
def norm_22e4e7aa1373_7 : Norm := ⟨"各级人民政府和有关部门", "加强土地管理有关法律、法规的宣传，增强全社会十分珍惜、合理利用土地和切实保护耕地的意识", .require⟩
theorem cases_22e4e7aa1373_7 : Cases norm_22e4e7aa1373_7 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　规划自然资源主管部门应当会同有关部门建立本级国土空间规划编制目录清单以及管理制度，报本级人民政府审定后实施。 -/
def norm_22e4e7aa1373_11 : Norm := ⟨"规划自然资源主管部门", "会同有关部门建立本级国土空间规划编制目录清单以及管理制度，报本级人民政府审定后实施", .require⟩
theorem cases_22e4e7aa1373_11 : Cases norm_22e4e7aa1373_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　各级人民政府应当依据国民经济和社会发展年度计划、国土空间规划、国家产业政策，并结合本行政区域土地利用及其管理的实际情况，加强土地利用计划管理，实行建设用地总量控制。 -/
def norm_22e4e7aa1373_13 : Norm := ⟨"各级人民政府", "依据国民经济和社会发展年度计划、国土空间规划、国家产业政策，并结合本行政区域土地利用及其管理的实际情况，加强土地利用计划管理，实行建设用地总量控制", .require⟩
theorem cases_22e4e7aa1373_13 : Cases norm_22e4e7aa1373_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　规划自然资源主管部门应当会同有关部门，开展本行政区域内的土地调查。 -/
def norm_22e4e7aa1373_14 : Norm := ⟨"规划自然资源主管部门", "会同有关部门，开展本行政区域内的土地调查", .require⟩
theorem cases_22e4e7aa1373_14 : Cases norm_22e4e7aa1373_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市人民政府应当加强全域土地综合整治工作的领导，统筹协调跨区县（自治县）的全域土地综合整治。 -/
def norm_22e4e7aa1373_16 : Norm := ⟨"市人民政府", "加强全域土地综合整治工作的领导，统筹协调跨区县（自治县）的全域土地综合整治", .require⟩
theorem cases_22e4e7aa1373_16 : Cases norm_22e4e7aa1373_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　各级人民政府应当因地制宜、分类推进撂荒地治理，采取措施鼓励、引导农村集体经济组织及其成员，通过代耕代种、联耕联种、土地托管、集中流转等形式将撂荒地用于农业生产。 -/
def norm_22e4e7aa1373_22 : Norm := ⟨"各级人民政府", "因地制宜、分类推进撂荒地治理，采取措施鼓励、引导农村集体经济组织及其成员，通过代耕代种、联耕联种、土地托管、集中流转等形式将撂荒地用于农业生产", .require⟩
theorem cases_22e4e7aa1373_22 : Cases norm_22e4e7aa1373_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市人民政府应当下达年度补充耕地计划，由区县（自治县）人民政府组织实施。 -/
def norm_22e4e7aa1373_24 : Norm := ⟨"市人民政府", "下达年度补充耕地计划，由区县（自治县）人民政府组织实施", .require⟩
theorem cases_22e4e7aa1373_24 : Cases norm_22e4e7aa1373_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　区县（自治县）人民政府应当组织编制本行政区域耕地耕作层土壤剥离再利用方案，依法对所占用耕地耕作层的土壤利用作出安排，明确剥离区域、利用区域、存储点设置。 -/
def norm_22e4e7aa1373_26 : Norm := ⟨"区县（自治县）人民政府", "组织编制本行政区域耕地耕作层土壤剥离再利用方案，依法对所占用耕地耕作层的土壤利用作出安排，明确剥离区域、利用区域、存储点设置", .require⟩
theorem cases_22e4e7aa1373_26 : Cases norm_22e4e7aa1373_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　区县（自治县）人民政府应当依据社会稳定风险评估结果，结合土地现状调查情况，组织财政、人力社保、规划自然资源、农业农村等部门拟定征地补偿安置方案。 -/
def norm_22e4e7aa1373_37 : Norm := ⟨"区县（自治县）人民政府", "依据社会稳定风险评估结果，结合土地现状调查情况，组织财政、人力社保、规划自然资源、农业农村等部门拟定征地补偿安置方案", .require⟩
theorem cases_22e4e7aa1373_37 : Cases norm_22e4e7aa1373_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　国有建设用地使用权人应当在国有建设用地使用权有偿使用合同约定或者划拨决定书规定的动工开发日期内动工，未按期动工开发导致土地闲置的，依照国家相关规定处置。 -/
def norm_22e4e7aa1373_49 : Norm := ⟨"国有建设用地使用权人", "在国有建设用地使用权有偿使用合同约定或者划拨决定书规定的动工开发日期内动工，未按期动工开发导致土地闲置的，依照国家相关规定处置", .require⟩
theorem cases_22e4e7aa1373_49 : Cases norm_22e4e7aa1373_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十七条　规划自然资源主管部门应当统一建立城乡公示地价体系和地价更新制度，定期会同有关部门依据土地评估结果制定基准地价、标定地价，报本级人民政府批准后向社会公布。 -/
def norm_22e4e7aa1373_57 : Norm := ⟨"规划自然资源主管部门", "统一建立城乡公示地价体系和地价更新制度，定期会同有关部门依据土地评估结果制定基准地价、标定地价，报本级人民政府批准后向社会公布", .require⟩
theorem cases_22e4e7aa1373_57 : Cases norm_22e4e7aa1373_57 .aligned .opposed := obligation _ _

/- 原文节选　第六十八条　规划自然资源主管部门应当会同有关部门建立信用监管机制，对建设用地市场重大失信行为依法实施惩戒，并依法公开相关信息。 -/
def norm_22e4e7aa1373_68 : Norm := ⟨"规划自然资源主管部门", "会同有关部门建立信用监管机制，对建设用地市场重大失信行为依法实施惩戒，并依法公开相关信息", .require⟩
theorem cases_22e4e7aa1373_68 : Cases norm_22e4e7aa1373_68 .aligned .opposed := obligation _ _

end LocalLaw.Duty
