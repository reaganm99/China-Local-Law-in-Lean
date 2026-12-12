import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《廊坊市公共卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45cc82760af5
-/
/- 原文节选　第四条　各级人民政府应当建立组织健全、功能完善、覆盖城乡、惠及全民的公共卫生服务体系，提高公共卫生服务和突发公共卫生事件应急处置能力，推进卫生健康工作从以治病为中心向以健康为中心转变，为城乡居民提供健康服务。 -/
def norm_e6dcb20bf463_4 : Norm := ⟨"各级人民政府", "建立组织健全、功能完善、覆盖城乡、惠及全民的公共卫生服务体系，提高公共卫生服务和突发公共卫生事件应急处置能力，推进卫生健康工作从以治病为中心向以健康为中心转变，为城乡居民提供健康服务", .require⟩
theorem cases_e6dcb20bf463_4 : Cases norm_e6dcb20bf463_4 .aligned .opposed := obligation _ _

/- 原文节选　第九条　各级人民政府应当加强妇幼保健工作，建立健全妇幼健康服务体系，为妇女、儿童提供保健及常见病防治服务，促进生殖健康，预防出生缺陷。 -/
def norm_e6dcb20bf463_9 : Norm := ⟨"各级人民政府", "加强妇幼保健工作，建立健全妇幼健康服务体系，为妇女、儿童提供保健及常见病防治服务，促进生殖健康，预防出生缺陷", .require⟩
theorem cases_e6dcb20bf463_9 : Cases norm_e6dcb20bf463_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　各级人民政府应当健全老年健康服务体系，完善居家和社区养老政策，推进医养结合，建立和完善长期护理保险制度，打造老年宜居环境，实现健康老龄化。 -/
def norm_e6dcb20bf463_10 : Norm := ⟨"各级人民政府", "健全老年健康服务体系，完善居家和社区养老政策，推进医养结合，建立和完善长期护理保险制度，打造老年宜居环境，实现健康老龄化", .require⟩
theorem cases_e6dcb20bf463_10 : Cases norm_e6dcb20bf463_10 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　各级人民政府应当加强精神卫生防治，建设完善精神卫生服务体系，维护和增进城乡居民心理健康，预防、治疗精神障碍。 -/
def norm_e6dcb20bf463_13 : Norm := ⟨"各级人民政府", "加强精神卫生防治，建设完善精神卫生服务体系，维护和增进城乡居民心理健康，预防、治疗精神障碍", .require⟩
theorem cases_e6dcb20bf463_13 : Cases norm_e6dcb20bf463_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　各级人民政府应当将城乡环境卫生与环境污染治理纳入健康规划，推进大气、水、土壤污染防治，推动健康城镇、卫生城镇、文明城镇建设，改善城乡居民生产、生活和工作卫生环境。 -/
def norm_e6dcb20bf463_14 : Norm := ⟨"各级人民政府", "将城乡环境卫生与环境污染治理纳入健康规划，推进大气、水、土壤污染防治，推动健康城镇、卫生城镇、文明城镇建设，改善城乡居民生产、生活和工作卫生环境", .require⟩
theorem cases_e6dcb20bf463_14 : Cases norm_e6dcb20bf463_14 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　各级人民政府应当落实属地、部门、单位、个人责任，依法依规、科学防治、联防联控、群防群治，提高公共卫生的治理能力和水平。 -/
def norm_e6dcb20bf463_18 : Norm := ⟨"各级人民政府", "落实属地、部门、单位、个人责任，依法依规、科学防治、联防联控、群防群治，提高公共卫生的治理能力和水平", .require⟩
theorem cases_e6dcb20bf463_18 : Cases norm_e6dcb20bf463_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　各级人民政府应当加强传染病防控工作，制定传染病防治规划并组织实施，做到早发现、早报告、早隔离、早治疗，控制传染源，阻断传播途径，保护易感人群，降低传染病危害。 -/
def norm_e6dcb20bf463_22 : Norm := ⟨"各级人民政府", "加强传染病防控工作，制定传染病防治规划并组织实施，做到早发现、早报告、早隔离、早治疗，控制传染源，阻断传播途径，保护易感人群，降低传染病危害", .require⟩
theorem cases_e6dcb20bf463_22 : Cases norm_e6dcb20bf463_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　各级人民政府应当加强慢性非传染性疾病防控与管理，对慢性非传染性疾病及其致病危险因素开展监测、调查和综合防控干预，及时发现高危人群，为患者和高危人群提供诊疗、早期干预、随访管理和健康教育等服务。 -/
def norm_e6dcb20bf463_23 : Norm := ⟨"各级人民政府", "加强慢性非传染性疾病防控与管理，对慢性非传染性疾病及其致病危险因素开展监测、调查和综合防控干预，及时发现高危人群，为患者和高危人群提供诊疗、早期干预、随访管理和健康教育等服务", .require⟩
theorem cases_e6dcb20bf463_23 : Cases norm_e6dcb20bf463_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　各级人民政府应当建立和完善传染病和突发公共卫生事件监测与预警系统。 -/
def norm_e6dcb20bf463_24 : Norm := ⟨"各级人民政府", "建立和完善传染病和突发公共卫生事件监测与预警系统", .require⟩
theorem cases_e6dcb20bf463_24 : Cases norm_e6dcb20bf463_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　各级人民政府应当逐步完善重大疫情防控组织体系，构建党委统一领导、政府指挥调度、部门分工负责、上下协同联动的应急指挥体系。 -/
def norm_e6dcb20bf463_25 : Norm := ⟨"各级人民政府", "逐步完善重大疫情防控组织体系，构建党委统一领导、政府指挥调度、部门分工负责、上下协同联动的应急指挥体系", .require⟩
theorem cases_e6dcb20bf463_25 : Cases norm_e6dcb20bf463_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　各级人民政府应当组织实施全民健康教育规划和计划，普及健康知识，传播健康理念，增强防病意识。 -/
def norm_e6dcb20bf463_28 : Norm := ⟨"各级人民政府", "组织实施全民健康教育规划和计划，普及健康知识，传播健康理念，增强防病意识", .require⟩
theorem cases_e6dcb20bf463_28 : Cases norm_e6dcb20bf463_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　医疗机构应当向基层延伸，强化基层医疗机构首诊负责制、预检分诊、信息报告、登记等制度，做到基本公共卫生服务与医疗服务有机结合。 -/
def norm_e6dcb20bf463_30 : Norm := ⟨"医疗机构", "向基层延伸，强化基层医疗机构首诊负责制、预检分诊、信息报告、登记等制度，做到基本公共卫生服务与医疗服务有机结合", .require⟩
theorem cases_e6dcb20bf463_30 : Cases norm_e6dcb20bf463_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　医疗机构应当强化医疗感染控制体系建设，按要求配备专（兼）职医院感染管理人员，防止传染病的医源性感染和医院感染。 -/
def norm_e6dcb20bf463_34 : Norm := ⟨"医疗机构", "强化医疗感染控制体系建设，按要求配备专（兼）职医院感染管理人员，防止传染病的医源性感染和医院感染", .require⟩
theorem cases_e6dcb20bf463_34 : Cases norm_e6dcb20bf463_34 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　各级人民政府应当实施“健康廊坊”建设，聚焦主要健康影响因素、保护重点人群、防控重大疾病，普及健康生活、优化健康服务、完善健康保障、建设健康环境、发展健康产业，提供全方位全生命周期健康服务，提升全民健康素养和健康水平。 -/
def norm_e6dcb20bf463_40 : Norm := ⟨"各级人民政府", "实施“健康廊坊”建设，聚焦主要健康影响因素、保护重点人群、防控重大疾病，普及健康生活、优化健康服务、完善健康保障、建设健康环境、发展健康产业，提供全方位全生命周期健康服务，提升全民健康素养和健康水平", .require⟩
theorem cases_e6dcb20bf463_40 : Cases norm_e6dcb20bf463_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　各级人民政府应当加强村（居）民委员会公共卫生委员会建设，建立常态化管理和应急管理动态衔接的基层公共卫生管理机制。 -/
def norm_e6dcb20bf463_42 : Norm := ⟨"各级人民政府", "加强村（居）民委员会公共卫生委员会建设，建立常态化管理和应急管理动态衔接的基层公共卫生管理机制", .require⟩
theorem cases_e6dcb20bf463_42 : Cases norm_e6dcb20bf463_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　各级人民政府应当确保医疗卫生机构的房屋建设、医疗设施、人员配备、物资采购和储备等达到国家标准。 -/
def norm_e6dcb20bf463_44 : Norm := ⟨"各级人民政府", "确保医疗卫生机构的房屋建设、医疗设施、人员配备、物资采购和储备等达到国家标准", .require⟩
theorem cases_e6dcb20bf463_44 : Cases norm_e6dcb20bf463_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　各级人民政府应当将公共卫生服务工作发展纳入国民经济和社会发展规划，建立与经济社会发展相适应的投入保障机制，所需必要经费纳入本级财政预算。 -/
def norm_e6dcb20bf463_45 : Norm := ⟨"各级人民政府", "将公共卫生服务工作发展纳入国民经济和社会发展规划，建立与经济社会发展相适应的投入保障机制，所需必要经费纳入本级财政预算", .require⟩
theorem cases_e6dcb20bf463_45 : Cases norm_e6dcb20bf463_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　卫生健康主管部门应当组织开展公共卫生风险评估，针对本行政区域多发易发突发公共卫生事件，制定卫生应急装备、物资储备目录，保证公共卫生应急设施设备、救治药品和医疗器械等物资储备。 -/
def norm_e6dcb20bf463_46 : Norm := ⟨"卫生健康主管部门", "组织开展公共卫生风险评估，针对本行政区域多发易发突发公共卫生事件，制定卫生应急装备、物资储备目录，保证公共卫生应急设施设备、救治药品和医疗器械等物资储备", .require⟩
theorem cases_e6dcb20bf463_46 : Cases norm_e6dcb20bf463_46 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　各级人民政府应当坚持和完善覆盖全民、依法参加的基本医疗保险制度和政策体系，增强全民参保意识，做到应保尽保。 -/
def norm_e6dcb20bf463_52 : Norm := ⟨"各级人民政府", "坚持和完善覆盖全民、依法参加的基本医疗保险制度和政策体系，增强全民参保意识，做到应保尽保", .require⟩
theorem cases_e6dcb20bf463_52 : Cases norm_e6dcb20bf463_52 .aligned .opposed := obligation _ _

/- 原文节选　第五十四条　各级人民政府应当将爱国卫生工作纳入政府绩效考核指标，健全各级爱国卫生运动委员会组织，开展农村改厕、病媒生物预防控制、城乡环境卫生综合整治等爱国卫生运动，鼓励支持开展爱国卫生月等群众性卫生健康活动。 -/
def norm_e6dcb20bf463_54 : Norm := ⟨"各级人民政府", "将爱国卫生工作纳入政府绩效考核指标，健全各级爱国卫生运动委员会组织，开展农村改厕、病媒生物预防控制、城乡环境卫生综合整治等爱国卫生运动，鼓励支持开展爱国卫生月等群众性卫生健康活动", .require⟩
theorem cases_e6dcb20bf463_54 : Cases norm_e6dcb20bf463_54 .aligned .opposed := obligation _ _

/- 原文节选　第五十六条　各级人民政府应当引导城乡居民践行健康中国理念，培养良好卫生习惯，形成文明健康、绿色环保的生活方式。 -/
def norm_e6dcb20bf463_56 : Norm := ⟨"各级人民政府", "引导城乡居民践行健康中国理念，培养良好卫生习惯，形成文明健康、绿色环保的生活方式", .require⟩
theorem cases_e6dcb20bf463_56 : Cases norm_e6dcb20bf463_56 .aligned .opposed := obligation _ _

/- 原文节选　第五十七条　各级人民政府应当全面推进控烟工作，强化公共场所控烟监督执法，实现室内公共场所全面禁烟。 -/
def norm_e6dcb20bf463_57 : Norm := ⟨"各级人民政府", "全面推进控烟工作，强化公共场所控烟监督执法，实现室内公共场所全面禁烟", .require⟩
theorem cases_e6dcb20bf463_57 : Cases norm_e6dcb20bf463_57 .aligned .opposed := obligation _ _

/- 原文节选　第五十八条　各级人民政府应当严格执行《中华人民共和国传染病防治法》《中华人民共和国基本医疗卫生与健康促进法》《突发公共卫生事件应急条例》等相关法律、法规，健全权责明确、程序规范、执行有力的公共卫生服务执法机制。 -/
def norm_e6dcb20bf463_58 : Norm := ⟨"各级人民政府", "严格执行《中华人民共和国传染病防治法》《中华人民共和国基本医疗卫生与健康促进法》《突发公共卫生事件应急条例》等相关法律、法规，健全权责明确、程序规范、执行有力的公共卫生服务执法机制", .require⟩
theorem cases_e6dcb20bf463_58 : Cases norm_e6dcb20bf463_58 .aligned .opposed := obligation _ _

/- 《廊坊市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179076241695f6a
-/
/- 原文节选　第六条　各级人民政府和有关部门应当加强养犬管理工作的宣传教育，组织制作、刊播依法文明养犬公益广告，引导养犬人形成良好的养犬习惯。 -/
def norm_c37eababe586_6 : Norm := ⟨"各级人民政府和有关部门", "加强养犬管理工作的宣传教育，组织制作、刊播依法文明养犬公益广告，引导养犬人形成良好的养犬习惯", .require⟩
theorem cases_c37eababe586_6 : Cases norm_c37eababe586_6 .aligned .opposed := obligation _ _

/- 原文节选　第十条　饲养犬只的个人应当具有完全民事行为能力，在本市有独户居住住所或者经常居所。 -/
def norm_c37eababe586_10 : Norm := ⟨"饲养犬只的个人", "具有完全民事行为能力，在本市有独户居住住所或者经常居所", .require⟩
theorem cases_c37eababe586_10 : Cases norm_c37eababe586_10 .aligned .opposed := obligation _ _

/- 《廊坊市养老机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d526eb5674993
-/
/- 原文节选　第四条　养老机构应当按照建筑、消防、食品安全、医疗卫生、特种设备等法律、法规和强制性标准开展服务活动。 -/
def norm_33cafc872240_4 : Norm := ⟨"养老机构", "按照建筑、消防、食品安全、医疗卫生、特种设备等法律、法规和强制性标准开展服务活动", .require⟩
theorem cases_33cafc872240_4 : Cases norm_33cafc872240_4 .aligned .opposed := obligation _ _

/- 原文节选　第九条　营利性养老机构应当在收住老年人后十个工作日以内向服务场所所在地的县级人民政府民政部门备案。 -/
def norm_33cafc872240_9 : Norm := ⟨"营利性养老机构", "在收住老年人后十个工作日以内向服务场所所在地的县级人民政府民政部门备案", .require⟩
theorem cases_33cafc872240_9 : Cases norm_33cafc872240_9 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　民政部门应当通过政府网站、政务新媒体、办事大厅公示栏、服务窗口等途径向社会公开备案事项及流程、材料清单等信息。 -/
def norm_33cafc872240_14 : Norm := ⟨"民政部门", "通过政府网站、政务新媒体、办事大厅公示栏、服务窗口等途径向社会公开备案事项及流程、材料清单等信息", .require⟩
theorem cases_33cafc872240_14 : Cases norm_33cafc872240_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　养老机构应当建立入院评估制度，对老年人的身心状况进行评估，并根据评估结果确定照料护理等级。 -/
def norm_33cafc872240_15 : Norm := ⟨"养老机构", "建立入院评估制度，对老年人的身心状况进行评估，并根据评估结果确定照料护理等级", .require⟩
theorem cases_33cafc872240_15 : Cases norm_33cafc872240_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　养老机构应当与老年人或者其代理人签订服务协议，明确当事人的权利和义务。 -/
def norm_33cafc872240_16 : Norm := ⟨"养老机构", "与老年人或者其代理人签订服务协议，明确当事人的权利和义务", .require⟩
theorem cases_33cafc872240_16 : Cases norm_33cafc872240_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　养老机构应当为老年人建立健康档案，开展日常保健知识宣传，做好疾病预防工作。 -/
def norm_33cafc872240_18 : Norm := ⟨"养老机构", "为老年人建立健康档案，开展日常保健知识宣传，做好疾病预防工作", .require⟩
theorem cases_33cafc872240_18 : Cases norm_33cafc872240_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　养老机构应当根据需要为入住老年人提供情绪疏导、心理咨询、危机干预等精神慰藉服务。 -/
def norm_33cafc872240_19 : Norm := ⟨"养老机构", "根据需要为入住老年人提供情绪疏导、心理咨询、危机干预等精神慰藉服务", .require⟩
theorem cases_33cafc872240_19 : Cases norm_33cafc872240_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　养老机构应当开展适合老年人的文化、教育、体育、娱乐活动，丰富老年人的精神文化生活。 -/
def norm_33cafc872240_20 : Norm := ⟨"养老机构", "开展适合老年人的文化、教育、体育、娱乐活动，丰富老年人的精神文化生活", .require⟩
theorem cases_33cafc872240_20 : Cases norm_33cafc872240_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　养老机构应当为老年人家庭成员看望或者问候老年人提供便利，为老年人联系家庭成员提供帮助。 -/
def norm_33cafc872240_21 : Norm := ⟨"养老机构", "为老年人家庭成员看望或者问候老年人提供便利，为老年人联系家庭成员提供帮助", .require⟩
theorem cases_33cafc872240_21 : Cases norm_33cafc872240_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　养老机构应当按照国家有关规定建立健全安全、消防、食品、卫生、财务、档案管理等规章制度，制定服务标准和工作流程，并予以公开。 -/
def norm_33cafc872240_22 : Norm := ⟨"养老机构", "按照国家有关规定建立健全安全、消防、食品、卫生、财务、档案管理等规章制度，制定服务标准和工作流程，并予以公开", .require⟩
theorem cases_33cafc872240_22 : Cases norm_33cafc872240_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　养老机构应当配备与服务和运营相适应的工作人员，并依法与其签订聘用合同或者劳动合同，定期开展职业道德教育和业务培训。 -/
def norm_33cafc872240_23 : Norm := ⟨"养老机构", "配备与服务和运营相适应的工作人员，并依法与其签订聘用合同或者劳动合同，定期开展职业道德教育和业务培训", .require⟩
theorem cases_33cafc872240_23 : Cases norm_33cafc872240_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　养老机构应当依照其登记类型、经营性质、运营方式、设施设备条件、管理水平、服务质量、照料护理等级等因素合理确定服务项目的收费标准，并遵守国家和地方政府价格管理有关规定。 -/
def norm_33cafc872240_24 : Norm := ⟨"养老机构", "依照其登记类型、经营性质、运营方式、设施设备条件、管理水平、服务质量、照料护理等级等因素合理确定服务项目的收费标准，并遵守国家和地方政府价格管理有关规定", .require⟩
theorem cases_33cafc872240_24 : Cases norm_33cafc872240_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　养老机构应当在各出入口、接待大厅、值班室、楼道、食堂等公共场所安装视频监控设施，并妥善保管视频监控记录。 -/
def norm_33cafc872240_25 : Norm := ⟨"养老机构", "在各出入口、接待大厅、值班室、楼道、食堂等公共场所安装视频监控设施，并妥善保管视频监控记录", .require⟩
theorem cases_33cafc872240_25 : Cases norm_33cafc872240_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　养老机构应当依法履行消防安全职责，健全消防安全管理制度，实行消防工作责任制，配置消防设施、器材并定期检测、维修，开展日常防火巡查、检查，定期组织灭火和应急疏散消防安全培训。 -/
def norm_33cafc872240_27 : Norm := ⟨"养老机构", "依法履行消防安全职责，健全消防安全管理制度，实行消防工作责任制，配置消防设施、器材并定期检测、维修，开展日常防火巡查、检查，定期组织灭火和应急疏散消防安全培训", .require⟩
theorem cases_33cafc872240_27 : Cases norm_33cafc872240_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　养老机构应当依法制定自然灾害、事故灾难、公共卫生事件、社会安全事件等突发事件应急预案，应急预案按管理权限报所在地行业监管部门备案，抄送应急管理部门。 -/
def norm_33cafc872240_28 : Norm := ⟨"养老机构", "依法制定自然灾害、事故灾难、公共卫生事件、社会安全事件等突发事件应急预案，应急预案按管理权限报所在地行业监管部门备案，抄送应急管理部门", .require⟩
theorem cases_33cafc872240_28 : Cases norm_33cafc872240_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　养老机构应当建立老年人信息档案，收集和妥善保管服务协议等相关资料。 -/
def norm_33cafc872240_29 : Norm := ⟨"养老机构", "建立老年人信息档案，收集和妥善保管服务协议等相关资料", .require⟩
theorem cases_33cafc872240_29 : Cases norm_33cafc872240_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　养老机构应当按照国家有关规定接受、使用捐赠、资助。 -/
def norm_33cafc872240_30 : Norm := ⟨"养老机构", "按照国家有关规定接受、使用捐赠、资助", .require⟩
theorem cases_33cafc872240_30 : Cases norm_33cafc872240_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　民政部门应当采取随机抽取检查对象、随机选派检查人员的方式对养老机构实施监督检查。 -/
def norm_33cafc872240_35 : Norm := ⟨"民政部门", "采取随机抽取检查对象、随机选派检查人员的方式对养老机构实施监督检查", .require⟩
theorem cases_33cafc872240_35 : Cases norm_33cafc872240_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　民政部门应当加强对养老机构非法集资的防范、监测和预警工作，发现养老机构涉嫌非法集资的，按照有关规定及时移交相关部门。 -/
def norm_33cafc872240_36 : Norm := ⟨"民政部门", "加强对养老机构非法集资的防范、监测和预警工作，发现养老机构涉嫌非法集资的，按照有关规定及时移交相关部门", .require⟩
theorem cases_33cafc872240_36 : Cases norm_33cafc872240_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　民政部门应当充分利用信息技术手段，加强对养老机构的监督检查，提高监管能力和水平。 -/
def norm_33cafc872240_37 : Norm := ⟨"民政部门", "充分利用信息技术手段，加强对养老机构的监督检查，提高监管能力和水平", .require⟩
theorem cases_33cafc872240_37 : Cases norm_33cafc872240_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　养老机构应当听取老年人或者其代理人的意见和建议，发挥其对养老机构服务和运营的监督促进作用。 -/
def norm_33cafc872240_39 : Norm := ⟨"养老机构", "听取老年人或者其代理人的意见和建议，发挥其对养老机构服务和运营的监督促进作用", .require⟩
theorem cases_33cafc872240_39 : Cases norm_33cafc872240_39 .aligned .opposed := obligation _ _

/- 《廊坊市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034aed7e81463
-/
/- 原文节选　第四条　市人民政府应当对全市农村人居环境治理工作进行统筹协调和监督管理。 -/
def norm_863980df5f08_4 : Norm := ⟨"市人民政府", "对全市农村人居环境治理工作进行统筹协调和监督管理", .require⟩
theorem cases_863980df5f08_4 : Cases norm_863980df5f08_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　村民委员会应当协助乡（镇）人民政府、街道办事处组织开展农村人居环境治理工作，将农村人居环境治理的主要内容纳入村规民约，引导和组织村民参与农村人居环境治理。 -/
def norm_863980df5f08_6 : Norm := ⟨"村民委员会", "协助乡（镇）人民政府、街道办事处组织开展农村人居环境治理工作，将农村人居环境治理的主要内容纳入村规民约，引导和组织村民参与农村人居环境治理", .require⟩
theorem cases_863980df5f08_6 : Cases norm_863980df5f08_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　各级人民政府应当加强农村人居环境治理的宣传教育，提高公众参与农村人居环境治理活动的意识和能力。 -/
def norm_863980df5f08_7 : Norm := ⟨"各级人民政府", "加强农村人居环境治理的宣传教育，提高公众参与农村人居环境治理活动的意识和能力", .require⟩
theorem cases_863980df5f08_7 : Cases norm_863980df5f08_7 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　村民应当养成节约用水、循环利用的生活习惯，实现生活污水减量。 -/
def norm_863980df5f08_15 : Norm := ⟨"村民", "养成节约用水、循环利用的生活习惯，实现生活污水减量", .require⟩
theorem cases_863980df5f08_15 : Cases norm_863980df5f08_15 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　各级人民政府应当因地制宜推进农村户用厕所改造，逐步普及户用卫生厕所。 -/
def norm_863980df5f08_19 : Norm := ⟨"各级人民政府", "因地制宜推进农村户用厕所改造，逐步普及户用卫生厕所", .require⟩
theorem cases_863980df5f08_19 : Cases norm_863980df5f08_19 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　各级人民政府应当建立健全政府投入、村集体及村民自筹、受益主体合理付费、社会资金支持的多元化资金投入和保障机制，采取奖励、补助等措施，支持农村人居环境治理中的基础设施和公共服务设施建设。 -/
def norm_863980df5f08_33 : Norm := ⟨"各级人民政府", "建立健全政府投入、村集体及村民自筹、受益主体合理付费、社会资金支持的多元化资金投入和保障机制，采取奖励、补助等措施，支持农村人居环境治理中的基础设施和公共服务设施建设", .require⟩
theorem cases_863980df5f08_33 : Cases norm_863980df5f08_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　各级人民政府应当对保护治理农村人居环境取得显著成绩的单位和个人给予奖励。 -/
def norm_863980df5f08_38 : Norm := ⟨"各级人民政府", "对保护治理农村人居环境取得显著成绩的单位和个人给予奖励", .require⟩
theorem cases_863980df5f08_38 : Cases norm_863980df5f08_38 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　各级人民政府应当建立农村人居环境治理监督体系，设立并公布投诉电话、举报邮箱和其他投诉举报方式。 -/
def norm_863980df5f08_39 : Norm := ⟨"各级人民政府", "建立农村人居环境治理监督体系，设立并公布投诉电话、举报邮箱和其他投诉举报方式", .require⟩
theorem cases_863980df5f08_39 : Cases norm_863980df5f08_39 .aligned .opposed := obligation _ _

/- 《廊坊市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857635f62c5d00
-/
/- 原文节选　第四条　各级人民政府应当加强对农村公路工作的组织领导，将农村公路工作纳入绩效考核范围。 -/
def norm_3fee6be7c462_4 : Norm := ⟨"各级人民政府", "加强对农村公路工作的组织领导，将农村公路工作纳入绩效考核范围", .require⟩
theorem cases_3fee6be7c462_4 : Cases norm_3fee6be7c462_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　市人民政府交通运输主管部门应当加强全市农村公路工作的监督和指导。 -/
def norm_3fee6be7c462_5 : Norm := ⟨"市人民政府交通运输主管部门", "加强全市农村公路工作的监督和指导", .require⟩
theorem cases_3fee6be7c462_5 : Cases norm_3fee6be7c462_5 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　各级政府应当加强对农村道路交通安全工作的组织领导，建立健全农村道路安全监管责任体系。 -/
def norm_3fee6be7c462_23 : Norm := ⟨"各级政府", "加强对农村道路交通安全工作的组织领导，建立健全农村道路安全监管责任体系", .require⟩
theorem cases_3fee6be7c462_23 : Cases norm_3fee6be7c462_23 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　农村客运经营者应当落实安全生产主体责任，建立健全安全生产责任制，完善相关应急预案，加强对农村客运车辆的动态监管，强化司乘人员教育，确保车辆技术状况良好。 -/
def norm_3fee6be7c462_38 : Norm := ⟨"农村客运经营者", "落实安全生产主体责任，建立健全安全生产责任制，完善相关应急预案，加强对农村客运车辆的动态监管，强化司乘人员教育，确保车辆技术状况良好", .require⟩
theorem cases_3fee6be7c462_38 : Cases norm_3fee6be7c462_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　市人民政府应当根据经济发展水平和财政承受能力，建立符合农村公路发展要求的资金补助机制。 -/
def norm_3fee6be7c462_41 : Norm := ⟨"市人民政府", "根据经济发展水平和财政承受能力，建立符合农村公路发展要求的资金补助机制", .require⟩
theorem cases_3fee6be7c462_41 : Cases norm_3fee6be7c462_41 .aligned .opposed := obligation _ _

/- 《廊坊市加强大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291df63e609b2
-/
/- 原文节选　第七条　生态环境主管部门应当建立、完善环境信用管理体系和环境守信激励、失信惩戒机制，并纳入统一的社会信用体系。 -/
def norm_e3cf3aa6b199_7 : Norm := ⟨"生态环境主管部门", "建立、完善环境信用管理体系和环境守信激励、失信惩戒机制，并纳入统一的社会信用体系", .require⟩
theorem cases_e3cf3aa6b199_7 : Cases norm_e3cf3aa6b199_7 .aligned .opposed := obligation _ _

/- 《廊坊市国土绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a600912d026cb
-/
/- 原文节选　第十一条　自然资源和规划行政主管部门应当按照城市绿地系统规划的要求，确定各类绿地的控制线，并向社会公布。 -/
def norm_ed712c418b8c_11 : Norm := ⟨"自然资源和规划行政主管部门", "按照城市绿地系统规划的要求，确定各类绿地的控制线，并向社会公布", .require⟩
theorem cases_ed712c418b8c_11 : Cases norm_ed712c418b8c_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　建设工程项目附属绿化工程设计方案审核部门应当按照规划条件和设计方案对相关绿化工程面积和位置是否符合予以核实。 -/
def norm_ed712c418b8c_13 : Norm := ⟨"建设工程项目附属绿化工程设计方案审核部门", "按照规划条件和设计方案对相关绿化工程面积和位置是否符合予以核实", .require⟩
theorem cases_ed712c418b8c_13 : Cases norm_ed712c418b8c_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　任何单位和个人不得擅自占用城市绿地。 -/
def norm_ed712c418b8c_23 : Norm := ⟨"任何单位和个人", "擅自占用城市绿地", .forbid⟩
theorem cases_ed712c418b8c_23 : Cases norm_ed712c418b8c_23 .opposed .aligned := prohibition _ _

/- 原文节选　第二十七条　林地的经营管理单位和个人应当建立森林防火责任制，划定森林防火责任区，确定森林防火责任人，进行防火安全宣传、教育，并配备必要的森林防火设施和设备，由林业主管部门监督实施。 -/
def norm_ed712c418b8c_27 : Norm := ⟨"林地的经营管理单位和个人", "建立森林防火责任制，划定森林防火责任区，确定森林防火责任人，进行防火安全宣传、教育，并配备必要的森林防火设施和设备，由林业主管部门监督实施", .require⟩
theorem cases_ed712c418b8c_27 : Cases norm_ed712c418b8c_27 .aligned .opposed := obligation _ _

/- 《廊坊市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b730f40850e2
-/
/- 原文节选　第二十一条　志愿服务组织应当尊重志愿者本人的意愿，安排与其年龄、体力、智力、技能、时间等相适应的志愿服务。 -/
def norm_17ad3fe628fc_21 : Norm := ⟨"志愿服务组织", "尊重志愿者本人的意愿，安排与其年龄、体力、智力、技能、时间等相适应的志愿服务", .require⟩
theorem cases_17ad3fe628fc_21 : Cases norm_17ad3fe628fc_21 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　教育行政主管部门应当将学生参加志愿服务活动情况纳入综合素质评价体系。 -/
def norm_17ad3fe628fc_35 : Norm := ⟨"教育行政主管部门", "将学生参加志愿服务活动情况纳入综合素质评价体系", .require⟩
theorem cases_17ad3fe628fc_35 : Cases norm_17ad3fe628fc_35 .aligned .opposed := obligation _ _

/- 《廊坊市快递市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198411ad9019863372bd82c0f
-/
/- 原文节选　第十五条　邮政管理部门应当会同人力资源社会保障、教育等部门，加强快递从业人员职业技能培训，支持高等学校、中等职业学校、科研机构、行业协会和经营快递的企业联合培养快递领域人才。 -/
def norm_f974640b952f_15 : Norm := ⟨"邮政管理部门", "会同人力资源社会保障、教育等部门，加强快递从业人员职业技能培训，支持高等学校、中等职业学校、科研机构、行业协会和经营快递的企业联合培养快递领域人才", .require⟩
theorem cases_f974640b952f_15 : Cases norm_f974640b952f_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　邮政管理部门应当加强快递业诚信体系建设，建立健全快递业信用记录、信息公开、信用评价制度，依法实施联合惩戒措施，提高快递业信用水平。 -/
def norm_f974640b952f_24 : Norm := ⟨"邮政管理部门", "加强快递业诚信体系建设，建立健全快递业信用记录、信息公开、信用评价制度，依法实施联合惩戒措施，提高快递业信用水平", .require⟩
theorem cases_f974640b952f_24 : Cases norm_f974640b952f_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　邮政管理部门应当支持和引导经营快递业务的企业共享快递末端服务设施、配送服务网络。 -/
def norm_f974640b952f_32 : Norm := ⟨"邮政管理部门", "支持和引导经营快递业务的企业共享快递末端服务设施、配送服务网络", .require⟩
theorem cases_f974640b952f_32 : Cases norm_f974640b952f_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　人力资源和社会保障部门应当加大劳动保障监察力度，督促经营快递业务的企业落实从业人员权益保障责任，依法维护从业人员权益。 -/
def norm_f974640b952f_38 : Norm := ⟨"人力资源和社会保障部门", "加大劳动保障监察力度，督促经营快递业务的企业落实从业人员权益保障责任，依法维护从业人员权益", .require⟩
theorem cases_f974640b952f_38 : Cases norm_f974640b952f_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　市邮政管理部门应当建立健全日常监督检查制度，随机抽取快递企业，随机选派检查人员，公布抽查事项目录，明确检查的依据、频次、方式、内容和程序，并及时公布抽查情况和查处结果。 -/
def norm_f974640b952f_40 : Norm := ⟨"市邮政管理部门", "建立健全日常监督检查制度，随机抽取快递企业，随机选派检查人员，公布抽查事项目录，明确检查的依据、频次、方式、内容和程序，并及时公布抽查情况和查处结果", .require⟩
theorem cases_f974640b952f_40 : Cases norm_f974640b952f_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　市邮政管理部门应当与公安、国家安全、市场监督管理、海关、烟草等有关部门相互配合，建立健全快递安全监管机制，开展联合执法和检查，推动快递业稳定、安全、高质量发展。 -/
def norm_f974640b952f_41 : Norm := ⟨"市邮政管理部门", "与公安、国家安全、市场监督管理、海关、烟草等有关部门相互配合，建立健全快递安全监管机制，开展联合执法和检查，推动快递业稳定、安全、高质量发展", .require⟩
theorem cases_f974640b952f_41 : Cases norm_f974640b952f_41 .aligned .opposed := obligation _ _

/- 《廊坊市教育设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019642c6191b6b16
-/
/- 原文节选　第十八条　任何单位和个人不得侵占、破坏教育设施用地。 -/
def norm_e347f538f52d_18 : Norm := ⟨"任何单位和个人", "侵占、破坏教育设施用地", .forbid⟩
theorem cases_e347f538f52d_18 : Cases norm_e347f538f52d_18 .opposed .aligned := prohibition _ _

/- 《廊坊市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa6f02a03073
-/
/- 原文节选　第九条　公民应当爱国守法、明礼诚信、团结友善、勤俭自强、敬业奉献。 -/
def norm_f0b9aacd1562_9 : Norm := ⟨"公民", "爱国守法、明礼诚信、团结友善、勤俭自强、敬业奉献", .require⟩
theorem cases_f0b9aacd1562_9 : Cases norm_f0b9aacd1562_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　教育主管部门和各类教育机构应当将文明行为纳入教育、教学内容，开展文明行为、文明礼仪教育。 -/
def norm_f0b9aacd1562_23 : Norm := ⟨"教育主管部门和各类教育机构", "将文明行为纳入教育、教学内容，开展文明行为、文明礼仪教育", .require⟩
theorem cases_f0b9aacd1562_23 : Cases norm_f0b9aacd1562_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　交通运输管理部门应当根据公民出行需求、城市承载能力和停放设施资源，科学设定互联网租赁车辆运营总量，规范企业合理投放车辆，防止盲目扩张，干扰城市交通正常运行，实现有序发展。 -/
def norm_f0b9aacd1562_26 : Norm := ⟨"交通运输管理部门", "根据公民出行需求、城市承载能力和停放设施资源，科学设定互联网租赁车辆运营总量，规范企业合理投放车辆，防止盲目扩张，干扰城市交通正常运行，实现有序发展", .require⟩
theorem cases_f0b9aacd1562_26 : Cases norm_f0b9aacd1562_26 .aligned .opposed := obligation _ _

/- 《廊坊市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e26f62e3fa9
-/
/- 原文节选　第七条　院前医疗急救机构应当按照国家和本省、市规定的执业范围、服务规范和收费标准，持续提供院前医疗急救服务。 -/
def norm_47fff0524dc5_7 : Norm := ⟨"院前医疗急救机构", "按照国家和本省、市规定的执业范围、服务规范和收费标准，持续提供院前医疗急救服务", .require⟩
theorem cases_47fff0524dc5_7 : Cases norm_47fff0524dc5_7 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市卫生健康行政主管部门应当会同公安、应急管理、交通运输、城市管理等部门建立急救救护车信息共享机制，为急救救护车管理和通行提供保障。 -/
def norm_47fff0524dc5_16 : Norm := ⟨"市卫生健康行政主管部门", "会同公安、应急管理、交通运输、城市管理等部门建立急救救护车信息共享机制，为急救救护车管理和通行提供保障", .require⟩
theorem cases_47fff0524dc5_16 : Cases norm_47fff0524dc5_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市卫生健康行政主管部门应当会同相关部门建立院前医疗急救诚信评价体系，将相关违法信息纳入公共信用信息系统。 -/
def norm_47fff0524dc5_20 : Norm := ⟨"市卫生健康行政主管部门", "会同相关部门建立院前医疗急救诚信评价体系，将相关违法信息纳入公共信用信息系统", .require⟩
theorem cases_47fff0524dc5_20 : Cases norm_47fff0524dc5_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　院前医疗急救机构应当做好医疗急救信息的登记、保存、汇总、统计、分析等工作，并按照规定报送当地卫生健康行政主管部门。 -/
def norm_47fff0524dc5_24 : Norm := ⟨"院前医疗急救机构", "做好医疗急救信息的登记、保存、汇总、统计、分析等工作，并按照规定报送当地卫生健康行政主管部门", .require⟩
theorem cases_47fff0524dc5_24 : Cases norm_47fff0524dc5_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　急救人员应当在保证安全前提下快速到达急救现场，按照院前医疗急救操作规范立即对患者进行现场抢救。 -/
def norm_47fff0524dc5_28 : Norm := ⟨"急救人员", "在保证安全前提下快速到达急救现场，按照院前医疗急救操作规范立即对患者进行现场抢救", .require⟩
theorem cases_47fff0524dc5_28 : Cases norm_47fff0524dc5_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　院前医疗急救服务机构应当根据患者情况，遵循就近、就急、满足专业需要、兼顾患者及其家属意愿的原则，及时将患者送往医疗机构。 -/
def norm_47fff0524dc5_30 : Norm := ⟨"院前医疗急救服务机构", "根据患者情况，遵循就近、就急、满足专业需要、兼顾患者及其家属意愿的原则，及时将患者送往医疗机构", .require⟩
theorem cases_47fff0524dc5_30 : Cases norm_47fff0524dc5_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　院内医疗急诊机构应当设置专线电话等通讯设施，并保持二十四小时畅通，保证与卫生健康行政主管部门、院前医疗急救机构及时沟通院前医疗急救相关信息。 -/
def norm_47fff0524dc5_32 : Norm := ⟨"院内医疗急诊机构", "设置专线电话等通讯设施，并保持二十四小时畅通，保证与卫生健康行政主管部门、院前医疗急救机构及时沟通院前医疗急救相关信息", .require⟩
theorem cases_47fff0524dc5_32 : Cases norm_47fff0524dc5_32 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　设置应急救援队伍的单位应当组织有关人员参加院前医疗急救知识和技能培训，提高应急救援队伍的院前医疗急救能力。 -/
def norm_47fff0524dc5_48 : Norm := ⟨"设置应急救援队伍的单位", "组织有关人员参加院前医疗急救知识和技能培训，提高应急救援队伍的院前医疗急救能力", .require⟩
theorem cases_47fff0524dc5_48 : Cases norm_47fff0524dc5_48 .aligned .opposed := obligation _ _

/- 《廊坊市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee63d81a23c67
-/
/- 原文节选　第七条　餐饮行业协会和市容环境卫生协会应当发挥行业指导作用，推广减少餐厨废弃物的方法和技术，将依法投放、交付餐厨废弃物的要求纳入行业自律规范和行业管理内容。 -/
def norm_c3fdeebea18a_7 : Norm := ⟨"餐饮行业协会和市容环境卫生协会", "发挥行业指导作用，推广减少餐厨废弃物的方法和技术，将依法投放、交付餐厨废弃物的要求纳入行业自律规范和行业管理内容", .require⟩
theorem cases_c3fdeebea18a_7 : Cases norm_c3fdeebea18a_7 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市容和环境卫生主管部门应当建立餐厨废弃物的日常监督管理制度，负责餐厨废弃物收集、运输和处置单位的考核评价。 -/
def norm_c3fdeebea18a_14 : Norm := ⟨"市容和环境卫生主管部门", "建立餐厨废弃物的日常监督管理制度，负责餐厨废弃物收集、运输和处置单位的考核评价", .require⟩
theorem cases_c3fdeebea18a_14 : Cases norm_c3fdeebea18a_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市容和环境卫生主管部门应当会同生态环境、公安机关、应急管理等有关部门制定餐厨废弃物收集、运输和处置应急预案，落实应急处理保障措施。 -/
def norm_c3fdeebea18a_15 : Norm := ⟨"市容和环境卫生主管部门", "会同生态环境、公安机关、应急管理等有关部门制定餐厨废弃物收集、运输和处置应急预案，落实应急处理保障措施", .require⟩
theorem cases_c3fdeebea18a_15 : Cases norm_c3fdeebea18a_15 .aligned .opposed := obligation _ _

end LocalLaw.Duty
