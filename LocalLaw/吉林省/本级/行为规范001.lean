import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《吉林省中医药发展条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738c2ca3258b1
-/
/- 原文节选　第四条　县级以上人民政府应当将中医药事业纳入国民经济和社会发展规划，健全中医药管理体系，科学设置中医药主管部门、配备中医药专职管理人员。 -/
def norm_e13ee705a9d1_4 : Norm := ⟨"县级以上人民政府", "将中医药事业纳入国民经济和社会发展规划，健全中医药管理体系，科学设置中医药主管部门、配备中医药专职管理人员", .require⟩
theorem cases_e13ee705a9d1_4 : Cases norm_e13ee705a9d1_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　县级以上人民政府应当建立中医药工作协调机制，研究解决中医药发展中的重大问题。 -/
def norm_e13ee705a9d1_5 : Norm := ⟨"县级以上人民政府", "建立中医药工作协调机制，研究解决中医药发展中的重大问题", .require⟩
theorem cases_e13ee705a9d1_5 : Cases norm_e13ee705a9d1_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上人民政府应当制定中医药资源配置和区域中医医疗机构设置规划，扶持有中医药特色和优势的医疗机构发展，逐步形成融预防保健、疾病治疗和康复于一体的中医药服务体系，提供覆盖全生命周期的中医药服务。 -/
def norm_e13ee705a9d1_8 : Norm := ⟨"县级以上人民政府", "制定中医药资源配置和区域中医医疗机构设置规划，扶持有中医药特色和优势的医疗机构发展，逐步形成融预防保健、疾病治疗和康复于一体的中医药服务体系，提供覆盖全生命周期的中医药服务", .require⟩
theorem cases_e13ee705a9d1_8 : Cases norm_e13ee705a9d1_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县级以上人民政府应当举办相应规模的中医医疗机构。 -/
def norm_e13ee705a9d1_9 : Norm := ⟨"县级以上人民政府", "举办相应规模的中医医疗机构", .require⟩
theorem cases_e13ee705a9d1_9 : Cases norm_e13ee705a9d1_9 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　省人民政府中医药主管部门应当开展多种形式的中医药适宜技术培训推广活动。 -/
def norm_e13ee705a9d1_15 : Norm := ⟨"省人民政府中医药主管部门", "开展多种形式的中医药适宜技术培训推广活动", .require⟩
theorem cases_e13ee705a9d1_15 : Cases norm_e13ee705a9d1_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级以上人民政府应当将中医药机构和人员纳入突发公共卫生事件应急和院前急救体系，加强中医药应急物资、设备、设施、技术与人才资源储备。 -/
def norm_e13ee705a9d1_16 : Norm := ⟨"县级以上人民政府", "将中医药机构和人员纳入突发公共卫生事件应急和院前急救体系，加强中医药应急物资、设备、设施、技术与人才资源储备", .require⟩
theorem cases_e13ee705a9d1_16 : Cases norm_e13ee705a9d1_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　县级以上人民政府应当推动以中医医疗、康复养老等为内容的中医药服务体系建设，探索发展中医药健康服务新模式，扩大中医药的公共卫生服务范围。 -/
def norm_e13ee705a9d1_17 : Norm := ⟨"县级以上人民政府", "推动以中医医疗、康复养老等为内容的中医药服务体系建设，探索发展中医药健康服务新模式，扩大中医药的公共卫生服务范围", .require⟩
theorem cases_e13ee705a9d1_17 : Cases norm_e13ee705a9d1_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　省人民政府应当加强野生中药材资源保护，组织开展药用野生动植物资源定期普查、动态监测和保护工作，完善中药材资源、野生中药材物种分级保护制度。 -/
def norm_e13ee705a9d1_20 : Norm := ⟨"省人民政府", "加强野生中药材资源保护，组织开展药用野生动植物资源定期普查、动态监测和保护工作，完善中药材资源、野生中药材物种分级保护制度", .require⟩
theorem cases_e13ee705a9d1_20 : Cases norm_e13ee705a9d1_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　省人民政府及其有关部门应当制定中药产业发展扶持政策。 -/
def norm_e13ee705a9d1_21 : Norm := ⟨"省人民政府及其有关部门", "制定中药产业发展扶持政策", .require⟩
theorem cases_e13ee705a9d1_21 : Cases norm_e13ee705a9d1_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　省人民政府有关部门应当制定吉林省道地中药材目录，统筹和支持道地中药材品种选育和产地保护，扶持道地中药材生产基地规范化建设，鼓励道地、特色中药材品种申报地理标志保护产品，培育和保护吉林省道地中药材区域公共品牌。 -/
def norm_e13ee705a9d1_22 : Norm := ⟨"省人民政府有关部门", "制定吉林省道地中药材目录，统筹和支持道地中药材品种选育和产地保护，扶持道地中药材生产基地规范化建设，鼓励道地、特色中药材品种申报地理标志保护产品，培育和保护吉林省道地中药材区域公共品牌", .require⟩
theorem cases_e13ee705a9d1_22 : Cases norm_e13ee705a9d1_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　省人民政府及其有关部门应当推动中药材全过程追溯体系建设，加强对中药材种植养殖、生产、流通和使用的质量监督管理。 -/
def norm_e13ee705a9d1_23 : Norm := ⟨"省人民政府及其有关部门", "推动中药材全过程追溯体系建设，加强对中药材种植养殖、生产、流通和使用的质量监督管理", .require⟩
theorem cases_e13ee705a9d1_23 : Cases norm_e13ee705a9d1_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县级以上人民政府应当结合实际，制定本行政区域中药材种植养殖发展规划，支持市场主体建设中药材良种繁育基地、种植养殖基地和加工基地。 -/
def norm_e13ee705a9d1_24 : Norm := ⟨"县级以上人民政府", "结合实际，制定本行政区域中药材种植养殖发展规划，支持市场主体建设中药材良种繁育基地、种植养殖基地和加工基地", .require⟩
theorem cases_e13ee705a9d1_24 : Cases norm_e13ee705a9d1_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　省人民政府药品监督管理部门应当会同中医药主管部门制定医疗机构中药制剂调剂使用目录，在指定的医疗机构间调剂使用。 -/
def norm_e13ee705a9d1_26 : Norm := ⟨"省人民政府药品监督管理部门", "会同中医药主管部门制定医疗机构中药制剂调剂使用目录，在指定的医疗机构间调剂使用", .require⟩
theorem cases_e13ee705a9d1_26 : Cases norm_e13ee705a9d1_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　省人民政府应当建立健全中医药人才培养机制，形成院校教育、毕业后教育、继续教育有机衔接，师承教育贯穿始终的中医药人才培养体系。 -/
def norm_e13ee705a9d1_28 : Norm := ⟨"省人民政府", "建立健全中医药人才培养机制，形成院校教育、毕业后教育、继续教育有机衔接，师承教育贯穿始终的中医药人才培养体系", .require⟩
theorem cases_e13ee705a9d1_28 : Cases norm_e13ee705a9d1_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　省人民政府教育主管部门应当会同中医药主管部门完善中医药院校教育体系，发展中医药高等教育、职业教育。 -/
def norm_e13ee705a9d1_29 : Norm := ⟨"省人民政府教育主管部门", "会同中医药主管部门完善中医药院校教育体系，发展中医药高等教育、职业教育", .require⟩
theorem cases_e13ee705a9d1_29 : Cases norm_e13ee705a9d1_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　县级以上人民政府中医药主管部门应当加强本地区中医药专业技术人员的毕业后教育和继续教育管理，组织本地区的中医药专业技术人员参加中医药继续教育学习。 -/
def norm_e13ee705a9d1_31 : Norm := ⟨"县级以上人民政府中医药主管部门", "加强本地区中医药专业技术人员的毕业后教育和继续教育管理，组织本地区的中医药专业技术人员参加中医药继续教育学习", .require⟩
theorem cases_e13ee705a9d1_31 : Cases norm_e13ee705a9d1_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　县级以上人民政府中医药主管部门应当加强对基层医务人员中医药基本知识和技能的培训，鼓励本地区具有丰富临床经验的省、市、县名中医和中药专业技术人员按照相关规定带徒授业。 -/
def norm_e13ee705a9d1_33 : Norm := ⟨"县级以上人民政府中医药主管部门", "加强对基层医务人员中医药基本知识和技能的培训，鼓励本地区具有丰富临床经验的省、市、县名中医和中药专业技术人员按照相关规定带徒授业", .require⟩
theorem cases_e13ee705a9d1_33 : Cases norm_e13ee705a9d1_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　省人民政府有关部门应当制定基层中医药人才扶持政策，在基本待遇、科学研究、职称评定等方面给予扶持。 -/
def norm_e13ee705a9d1_34 : Norm := ⟨"省人民政府有关部门", "制定基层中医药人才扶持政策，在基本待遇、科学研究、职称评定等方面给予扶持", .require⟩
theorem cases_e13ee705a9d1_34 : Cases norm_e13ee705a9d1_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　县级以上人民政府应当组织有关部门定期开展名中医评选工作。 -/
def norm_e13ee705a9d1_35 : Norm := ⟨"县级以上人民政府", "组织有关部门定期开展名中医评选工作", .require⟩
theorem cases_e13ee705a9d1_35 : Cases norm_e13ee705a9d1_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　县级以上人民政府文化和旅游主管部门应当与中医药主管部门协同，做好中医药类非物质文化遗产代表性项目的推荐、申报、评选工作，推进中医药类非物质文化遗产保护、保存和传承。 -/
def norm_e13ee705a9d1_37 : Norm := ⟨"县级以上人民政府文化和旅游主管部门", "与中医药主管部门协同，做好中医药类非物质文化遗产代表性项目的推荐、申报、评选工作，推进中医药类非物质文化遗产保护、保存和传承", .require⟩
theorem cases_e13ee705a9d1_37 : Cases norm_e13ee705a9d1_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　县级以上人民政府以及中医药主管部门应当加强中医药文化科普专家队伍建设和中医药文化宣传教育基地建设，开展中医药文化科普宣传。 -/
def norm_e13ee705a9d1_38 : Norm := ⟨"县级以上人民政府以及中医药主管部门", "加强中医药文化科普专家队伍建设和中医药文化宣传教育基地建设，开展中医药文化科普宣传", .require⟩
theorem cases_e13ee705a9d1_38 : Cases norm_e13ee705a9d1_38 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　县级以上人民政府中医药主管部门应当鼓励开展涉外中医药服务，支持中医药贸易平台建设，培育涉外中医药服务企业，推介吉林特色中医药产品。 -/
def norm_e13ee705a9d1_39 : Norm := ⟨"县级以上人民政府中医药主管部门", "鼓励开展涉外中医药服务，支持中医药贸易平台建设，培育涉外中医药服务企业，推介吉林特色中医药产品", .require⟩
theorem cases_e13ee705a9d1_39 : Cases norm_e13ee705a9d1_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　县级以上人民政府应当为中医药事业发展提供政策支持和条件保障，将中医药事业发展经费纳入本级财政预算，重点用于支持中医基本医疗、中药保护与发展、人才培养、科研创新等方面。 -/
def norm_e13ee705a9d1_40 : Norm := ⟨"县级以上人民政府", "为中医药事业发展提供政策支持和条件保障，将中医药事业发展经费纳入本级财政预算，重点用于支持中医基本医疗、中药保护与发展、人才培养、科研创新等方面", .require⟩
theorem cases_e13ee705a9d1_40 : Cases norm_e13ee705a9d1_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　省人民政府科技主管部门与中医药主管部门应当建立协调联动的中医药科研管理机制，完善符合中医药规律的科研评价标准和创新发展机制。 -/
def norm_e13ee705a9d1_41 : Norm := ⟨"省人民政府科技主管部门与中医药主管部门", "建立协调联动的中医药科研管理机制，完善符合中医药规律的科研评价标准和创新发展机制", .require⟩
theorem cases_e13ee705a9d1_41 : Cases norm_e13ee705a9d1_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　县级以上人民政府应当支持科研机构、高等学校、医疗机构和药品生产企业等协同创新，共同建立科学研究基地。 -/
def norm_e13ee705a9d1_42 : Norm := ⟨"县级以上人民政府", "支持科研机构、高等学校、医疗机构和药品生产企业等协同创新，共同建立科学研究基地", .require⟩
theorem cases_e13ee705a9d1_42 : Cases norm_e13ee705a9d1_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　省人民政府应当组织市场监督管理、农业农村、药品监督管理、中医药等有关部门依据职责制定或者修订以下中医药相关标准、规范，并予以公布。 -/
def norm_e13ee705a9d1_43 : Norm := ⟨"省人民政府", "组织市场监督管理、农业农村、药品监督管理、中医药等有关部门依据职责制定或者修订以下中医药相关标准、规范，并予以公布", .require⟩
theorem cases_e13ee705a9d1_43 : Cases norm_e13ee705a9d1_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　县级以上人民政府有关部门应当按照价格管理权限，依法合理制定中医医疗服务的收费项目和标准，并建立价格动态管理机制。 -/
def norm_e13ee705a9d1_44 : Norm := ⟨"县级以上人民政府有关部门", "按照价格管理权限，依法合理制定中医医疗服务的收费项目和标准，并建立价格动态管理机制", .require⟩
theorem cases_e13ee705a9d1_44 : Cases norm_e13ee705a9d1_44 .aligned .opposed := obligation _ _

/- 《吉林省人大常委会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401881f24f0784e78
-/
/- 原文节选　第十一条　常委会组成人员必须按时出席常委会会议，严格遵守会议纪律，注意仪表并佩戴出席证。 -/
def norm_f9c75906eda6_11 : Norm := ⟨"常委会组成人员", "按时出席常委会会议，严格遵守会议纪律，注意仪表并佩戴出席证", .require⟩
theorem cases_f9c75906eda6_11 : Cases norm_f9c75906eda6_11 .aligned .opposed := obligation _ _

/- 《吉林省人民代表大会代表建议、批评和意见办理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f0470d7a017b
-/
/- 原文节选　第八条　代表应当主要围绕全省经济社会发展和关系人民群众切身利益、社会普遍关注的重大问题，在深入开展调查研究基础上，提出建议、批评和意见。 -/
def norm_94d34cf9a1e6_8 : Norm := ⟨"代表", "主要围绕全省经济社会发展和关系人民群众切身利益、社会普遍关注的重大问题，在深入开展调查研究基础上，提出建议、批评和意见", .require⟩
theorem cases_94d34cf9a1e6_8 : Cases norm_94d34cf9a1e6_8 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　各选举单位应当建立代表提出建议、批评和意见沟通机制和预提交机制，在代表建议、批评和意见选题、酝酿过程中，加强与代表沟通协调，协助代表把好政治关、法律关和质量关。 -/
def norm_94d34cf9a1e6_15 : Norm := ⟨"各选举单位", "建立代表提出建议、批评和意见沟通机制和预提交机制，在代表建议、批评和意见选题、酝酿过程中，加强与代表沟通协调，协助代表把好政治关、法律关和质量关", .require⟩
theorem cases_94d34cf9a1e6_15 : Cases norm_94d34cf9a1e6_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　承办单位应当建立健全代表建议、批评和意见办理工作制度，严格办理工作程序，指定专人负责办理，提高办理工作的质量和效率。 -/
def norm_94d34cf9a1e6_20 : Norm := ⟨"承办单位", "建立健全代表建议、批评和意见办理工作制度，严格办理工作程序，指定专人负责办理，提高办理工作的质量和效率", .require⟩
theorem cases_94d34cf9a1e6_20 : Cases norm_94d34cf9a1e6_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　承办单位应当利用本单位门户网站等平台，公开涉及公共利益、公众权益、社会关切及需要社会广泛知晓的代表建议、批评和意见的答复内容，公开本单位办理代表建议、批评和意见的总体工作情况以及吸收采纳代表建议、批评和意见的情况。 -/
def norm_94d34cf9a1e6_28 : Norm := ⟨"承办单位", "利用本单位门户网站等平台，公开涉及公共利益、公众权益、社会关切及需要社会广泛知晓的代表建议、批评和意见的答复内容，公开本单位办理代表建议、批评和意见的总体工作情况以及吸收采纳代表建议、批评和意见的情况", .require⟩
theorem cases_94d34cf9a1e6_28 : Cases norm_94d34cf9a1e6_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　省人大常委会代表工作委员会应当有计划组织代表参加履职学习培训，协助代表了解有关法律法规规定和提出建议、批评和意见的基本要求。 -/
def norm_94d34cf9a1e6_34 : Norm := ⟨"省人大常委会代表工作委员会", "有计划组织代表参加履职学习培训，协助代表了解有关法律法规规定和提出建议、批评和意见的基本要求", .require⟩
theorem cases_94d34cf9a1e6_34 : Cases norm_94d34cf9a1e6_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　省人大常委会办事机构和工作机构应当加强代表工作信息化建设，完善代表建议、批评和意见工作信息化平台，提高办理工作信息化水平。 -/
def norm_94d34cf9a1e6_36 : Norm := ⟨"省人大常委会办事机构和工作机构", "加强代表工作信息化建设，完善代表建议、批评和意见工作信息化平台，提高办理工作信息化水平", .require⟩
theorem cases_94d34cf9a1e6_36 : Cases norm_94d34cf9a1e6_36 .aligned .opposed := obligation _ _

/- 《吉林省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabdb536617e
-/
/- 原文节选　第三十二条　省人民代表大会常务委员会应当将准备提请省人民代表大会审议的地方性法规草案向社会公布，印发代表和有关市、州、机关、团体，广泛征求意见。 -/
def norm_d63fdf5fb53d_32 : Norm := ⟨"省人民代表大会常务委员会", "将准备提请省人民代表大会审议的地方性法规草案向社会公布，印发代表和有关市、州、机关、团体，广泛征求意见", .require⟩
theorem cases_d63fdf5fb53d_32 : Cases norm_d63fdf5fb53d_32 .aligned .opposed := obligation _ _

/- 原文节选　第六十二条　调查委员会应当向省人民代表大会提出调查报告。 -/
def norm_d63fdf5fb53d_62 : Norm := ⟨"调查委员会", "向省人民代表大会提出调查报告", .require⟩
theorem cases_d63fdf5fb53d_62 : Cases norm_d63fdf5fb53d_62 .aligned .opposed := obligation _ _

/- 《吉林省农村水利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128567cb115d1
-/
/- 原文节选　第七条　各级人民政府应当加强对农村水利工作的领导，实行领导责任制，组织有关部门，动员社会力量，采取有效的组织形式和措施，推动农村水利事业的发展。 -/
def norm_0499cfb75e65_7 : Norm := ⟨"各级人民政府", "加强对农村水利工作的领导，实行领导责任制，组织有关部门，动员社会力量，采取有效的组织形式和措施，推动农村水利事业的发展", .require⟩
theorem cases_0499cfb75e65_7 : Cases norm_0499cfb75e65_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　各级人民政府应当根据财政增长状况，逐年增加对农村水利建设资金的投入。 -/
def norm_0499cfb75e65_10 : Norm := ⟨"各级人民政府", "根据财政增长状况，逐年增加对农村水利建设资金的投入", .require⟩
theorem cases_0499cfb75e65_10 : Cases norm_0499cfb75e65_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县级人民政府应当按照国家有关规定建立农村水利专项基金。 -/
def norm_0499cfb75e65_11 : Norm := ⟨"县级人民政府", "按照国家有关规定建立农村水利专项基金", .require⟩
theorem cases_0499cfb75e65_11 : Cases norm_0499cfb75e65_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　施工单位必须按设计要求进行施工，并建立施工中的质量监督、检查制度，按施工进度分阶段进行检查验收。 -/
def norm_0499cfb75e65_24 : Norm := ⟨"施工单位", "按设计要求进行施工，并建立施工中的质量监督、检查制度，按施工进度分阶段进行检查验收", .require⟩
theorem cases_0499cfb75e65_24 : Cases norm_0499cfb75e65_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　任何单位和个人不得向农村水利工程的水域排放超过国家标准的污水、污物。 -/
def norm_0499cfb75e65_35 : Norm := ⟨"任何单位和个人", "向农村水利工程的水域排放超过国家标准的污水、污物", .forbid⟩
theorem cases_0499cfb75e65_35 : Cases norm_0499cfb75e65_35 .opposed .aligned := prohibition _ _

/- 《吉林省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285859fc17af
-/
/- 原文节选　第十六条　集体资产经营者必须履行管理、保护和按照合同规定的用途利用集体资产的义务。 -/
def norm_4837add5bd72_16 : Norm := ⟨"集体资产经营者", "履行管理、保护和按照合同规定的用途利用集体资产的义务", .require⟩
theorem cases_4837add5bd72_16 : Cases norm_4837add5bd72_16 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　集体经济组织应当接受农村经济管理机构的指导、监督和审计。 -/
def norm_4837add5bd72_34 : Norm := ⟨"集体经济组织", "接受农村经济管理机构的指导、监督和审计", .require⟩
theorem cases_4837add5bd72_34 : Cases norm_4837add5bd72_34 .aligned .opposed := obligation _ _

/- 《吉林省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6b5023d0b4b
-/
/- 原文节选　第三十四条　选举委员会应当向选民较详细地介绍代表候选人的情况，组织代表候选人与选民见面，回答选民提出的问题，让选民知名、知人、知情。 -/
def norm_b609e7393bec_34 : Norm := ⟨"选举委员会", "向选民较详细地介绍代表候选人的情况，组织代表候选人与选民见面，回答选民提出的问题，让选民知名、知人、知情", .require⟩
theorem cases_b609e7393bec_34 : Cases norm_b609e7393bec_34 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　公民不得同时担任两个以上无隶属关系的行政区域的人民代表大会代表。 -/
def norm_b609e7393bec_45 : Norm := ⟨"公民", "同时担任两个以上无隶属关系的行政区域的人民代表大会代表", .forbid⟩
theorem cases_b609e7393bec_45 : Cases norm_b609e7393bec_45 .opposed .aligned := prohibition _ _

/- 《吉林省各级人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8081818996dd3d0189a0c9d04f0376
-/
/- 原文节选　第十二条　人大常委会有关办事机构应当及时与有关方面沟通协商，研究提出年度讨论、决定重大事项建议议题，经人大常委会主任会议通过，列入人大常委会年度工作计划。 -/
def norm_f34db8474072_12 : Norm := ⟨"人大常委会有关办事机构", "及时与有关方面沟通协商，研究提出年度讨论、决定重大事项建议议题，经人大常委会主任会议通过，列入人大常委会年度工作计划", .require⟩
theorem cases_f34db8474072_12 : Cases norm_f34db8474072_12 .aligned .opposed := obligation _ _

/- 《吉林省国家通用语言文字条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd5983e1e15e8
-/
/- 原文节选　第七条　各级人民政府应当采取措施，推广普通话和推行规范汉字，并对语言文字工作机构、人员和经费予以保证。 -/
def norm_df63dd0f45c9_7 : Norm := ⟨"各级人民政府", "采取措施，推广普通话和推行规范汉字，并对语言文字工作机构、人员和经费予以保证", .require⟩
theorem cases_df63dd0f45c9_7 : Cases norm_df63dd0f45c9_7 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　各级人民政府教育行政部门应当将用语用字规范化、标准化工作列入学校及其他教育机构教育教学工作的重要内容，并进行督导评估。 -/
def norm_df63dd0f45c9_20 : Norm := ⟨"各级人民政府教育行政部门", "将用语用字规范化、标准化工作列入学校及其他教育机构教育教学工作的重要内容，并进行督导评估", .require⟩
theorem cases_df63dd0f45c9_20 : Cases norm_df63dd0f45c9_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　各级人民政府新闻出版行政部门应当对出版物国家通用语言文字的使用情况进行编校质量考核。 -/
def norm_df63dd0f45c9_21 : Norm := ⟨"各级人民政府新闻出版行政部门", "对出版物国家通用语言文字的使用情况进行编校质量考核", .require⟩
theorem cases_df63dd0f45c9_21 : Cases norm_df63dd0f45c9_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　各级人民政府市场监督管理部门应当对企业名称、商品名称及广告的用语用字进行管理监督。 -/
def norm_df63dd0f45c9_23 : Norm := ⟨"各级人民政府市场监督管理部门", "对企业名称、商品名称及广告的用语用字进行管理监督", .require⟩
theorem cases_df63dd0f45c9_23 : Cases norm_df63dd0f45c9_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　各级国家机关应当对本系统的用语用字进行管理监督。 -/
def norm_df63dd0f45c9_24 : Norm := ⟨"各级国家机关", "对本系统的用语用字进行管理监督", .require⟩
theorem cases_df63dd0f45c9_24 : Cases norm_df63dd0f45c9_24 .aligned .opposed := obligation _ _

/- 《吉林省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840c79b004b
-/
/- 原文节选　第九条　教育行政部门应当把国防教育作为学校教育的组成部分，列入教育工作计划，加强对学校国防教育的组织、指导和监督，并对学校国防教育工作定期进行检查、考核。 -/
def norm_d7341324dec9_9 : Norm := ⟨"教育行政部门", "把国防教育作为学校教育的组成部分，列入教育工作计划，加强对学校国防教育的组织、指导和监督，并对学校国防教育工作定期进行检查、考核", .require⟩
theorem cases_d7341324dec9_9 : Cases norm_d7341324dec9_9 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　各级国家机关应当根据各自工作性质和特点，采取多种形式，开展国防教育。 -/
def norm_d7341324dec9_15 : Norm := ⟨"各级国家机关", "根据各自工作性质和特点，采取多种形式，开展国防教育", .require⟩
theorem cases_d7341324dec9_15 : Cases norm_d7341324dec9_15 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　各级军事机关应当按照国家和军队的有关规定，以基干民兵和编入预备役部队人员为重点，利用组织整顿、军事训练和执行重大任务等时机，重点进行人民战争光荣传统、职能使命、战斗精神和国防法律法规等教育。 -/
def norm_d7341324dec9_18 : Norm := ⟨"各级军事机关", "按照国家和军队的有关规定，以基干民兵和编入预备役部队人员为重点，利用组织整顿、军事训练和执行重大任务等时机，重点进行人民战争光荣传统、职能使命、战斗精神和国防法律法规等教育", .require⟩
theorem cases_d7341324dec9_18 : Cases norm_d7341324dec9_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　企业事业单位应当将国防教育列入职工教育计划，结合企业管理、企业文化建设等，采取多种形式对职工开展国防教育。 -/
def norm_d7341324dec9_19 : Norm := ⟨"企业事业单位", "将国防教育列入职工教育计划，结合企业管理、企业文化建设等，采取多种形式对职工开展国防教育", .require⟩
theorem cases_d7341324dec9_19 : Cases norm_d7341324dec9_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　各级国防教育委员会应当充分发挥国防教育基地等场所的实地教学作用，运用现代教育教学手段，利用重大节日、纪念日等时机，采取读书演讲、知识竞赛、文艺演出、专题展览、举办国防教育报告会、过军营日、鸣响城市防空警报等多种形式，集中开展国防教育。 -/
def norm_d7341324dec9_21 : Norm := ⟨"各级国防教育委员会", "充分发挥国防教育基地等场所的实地教学作用，运用现代教育教学手段，利用重大节日、纪念日等时机，采取读书演讲、知识竞赛、文艺演出、专题展览、举办国防教育报告会、过军营日、鸣响城市防空警报等多种形式，集中开展国防教育", .require⟩
theorem cases_d7341324dec9_21 : Cases norm_d7341324dec9_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　各级人民政府应当将国防教育纳入国民经济和社会发展规划。 -/
def norm_d7341324dec9_24 : Norm := ⟨"各级人民政府", "将国防教育纳入国民经济和社会发展规划", .require⟩
theorem cases_d7341324dec9_24 : Cases norm_d7341324dec9_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　各级人民政府应当加强国防教育基地的规划、建设和管理，并给予必要的财力、物力支持。 -/
def norm_d7341324dec9_30 : Norm := ⟨"各级人民政府", "加强国防教育基地的规划、建设和管理，并给予必要的财力、物力支持", .require⟩
theorem cases_d7341324dec9_30 : Cases norm_d7341324dec9_30 .aligned .opposed := obligation _ _

/- 《吉林省地方志工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c6a5d42113900
-/
/- 原文节选　第五条　县级以上人民政府应当将地方志工作纳入当地经济与社会发展总体规划，地方志工作所需经费列入本级财政预算。 -/
def norm_c89f8631037f_5 : Norm := ⟨"县级以上人民政府", "将地方志工作纳入当地经济与社会发展总体规划，地方志工作所需经费列入本级财政预算", .require⟩
theorem cases_c89f8631037f_5 : Cases norm_c89f8631037f_5 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上人民政府负责地方志工作的机构应当及时征集和保存包括纸介质、电子文档、音像制品、实物和口述资料在内的各种地方志资料，建立稳定长效的征集渠道和制度。 -/
def norm_c89f8631037f_10 : Norm := ⟨"县级以上人民政府负责地方志工作的机构", "及时征集和保存包括纸介质、电子文档、音像制品、实物和口述资料在内的各种地方志资料，建立稳定长效的征集渠道和制度", .require⟩
theorem cases_c89f8631037f_10 : Cases norm_c89f8631037f_10 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　负责地方志工作的机构应当听取机关、社会团体、企业事业单位、其他组织以及个人对地方志编纂工作的意见、建议。 -/
def norm_c89f8631037f_16 : Norm := ⟨"负责地方志工作的机构", "听取机关、社会团体、企业事业单位、其他组织以及个人对地方志编纂工作的意见、建议", .require⟩
theorem cases_c89f8631037f_16 : Cases norm_c89f8631037f_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级以上人民政府负责地方志工作的机构应当统一制定地方志资源开发规划，多渠道筹集资金，整合开发力量，实行立项开发制度。 -/
def norm_c89f8631037f_18 : Norm := ⟨"县级以上人民政府负责地方志工作的机构", "统一制定地方志资源开发规划，多渠道筹集资金，整合开发力量，实行立项开发制度", .require⟩
theorem cases_c89f8631037f_18 : Cases norm_c89f8631037f_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县级以上人民政府负责地方志工作的机构应当积极开拓用志途径，建立地情信息网站，出版地方志书、综合年鉴的电子出版物，加强地方志文献的信息化建设。 -/
def norm_c89f8631037f_19 : Norm := ⟨"县级以上人民政府负责地方志工作的机构", "积极开拓用志途径，建立地情信息网站，出版地方志书、综合年鉴的电子出版物，加强地方志文献的信息化建设", .require⟩
theorem cases_c89f8631037f_19 : Cases norm_c89f8631037f_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级以上人民政府应当根据国家和省的有关规定，对在地方志工作中做出显著成绩的单位和个人给予表彰和奖励。 -/
def norm_c89f8631037f_21 : Norm := ⟨"县级以上人民政府", "根据国家和省的有关规定，对在地方志工作中做出显著成绩的单位和个人给予表彰和奖励", .require⟩
theorem cases_c89f8631037f_21 : Cases norm_c89f8631037f_21 .aligned .opposed := obligation _ _

/- 《吉林省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c95604306
-/
/- 原文节选　第六条　各级人民政府应当加强对农业技术推广工作的领导，组织有关部门和单位采取措施，切实解决农业技术推广中的实际问题，促进农业技术推广事业的发展。 -/
def norm_d713a09afa9a_6 : Norm := ⟨"各级人民政府", "加强对农业技术推广工作的领导，组织有关部门和单位采取措施，切实解决农业技术推广中的实际问题，促进农业技术推广事业的发展", .require⟩
theorem cases_d713a09afa9a_6 : Cases norm_d713a09afa9a_6 .aligned .opposed := obligation _ _

/- 原文节选　第十条　乡（镇）农业技术推广机构应当挑选和培养一批热心农业技术、文化素质较高的农户做为科技示范户，在农业技术推广人员指导下，通过生产示范向农户传播农业实用技术。 -/
def norm_d713a09afa9a_10 : Norm := ⟨"乡（镇）农业技术推广机构", "挑选和培养一批热心农业技术、文化素质较高的农户做为科技示范户，在农业技术推广人员指导下，通过生产示范向农户传播农业实用技术", .require⟩
theorem cases_d713a09afa9a_10 : Cases norm_d713a09afa9a_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　农业技术推广机构应当针对农业生产中急需解决的技术难题，与农业科研单位和有关学校互相配合，共同搞好技术推广服务工作。 -/
def norm_d713a09afa9a_11 : Norm := ⟨"农业技术推广机构", "针对农业生产中急需解决的技术难题，与农业科研单位和有关学校互相配合，共同搞好技术推广服务工作", .require⟩
theorem cases_d713a09afa9a_11 : Cases norm_d713a09afa9a_11 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　各级人民政府有关部门应当把农业技术推广人员的继续教育列入计划，由农业技术推广行政管理及人事、财政等有关部门，按照各自职责，相互配合，组织农业技术推广人员进行专业进修。 -/
def norm_d713a09afa9a_15 : Norm := ⟨"各级人民政府有关部门", "把农业技术推广人员的继续教育列入计划，由农业技术推广行政管理及人事、财政等有关部门，按照各自职责，相互配合，组织农业技术推广人员进行专业进修", .require⟩
theorem cases_d713a09afa9a_15 : Cases norm_d713a09afa9a_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　任何单位和个人不得侵占、平调、挪用农业技术推广机构的财产和服务设施。 -/
def norm_d713a09afa9a_22 : Norm := ⟨"任何单位和个人", "侵占、平调、挪用农业技术推广机构的财产和服务设施", .forbid⟩
theorem cases_d713a09afa9a_22 : Cases norm_d713a09afa9a_22 .opposed .aligned := prohibition _ _

/- 《吉林省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177394634e34395
-/
/- 原文节选　第二十一条　居民委员会成员应当遵守宪法、法律、法规和国家的政策，办事公道，热心为居民服务。 -/
def norm_7c539404dc9a_21 : Norm := ⟨"居民委员会成员", "遵守宪法、法律、法规和国家的政策，办事公道，热心为居民服务", .require⟩
theorem cases_7c539404dc9a_21 : Cases norm_7c539404dc9a_21 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　各级人民政府应当减轻居民委员会的工作负担。 -/
def norm_7c539404dc9a_33 : Norm := ⟨"各级人民政府", "减轻居民委员会的工作负担", .require⟩
theorem cases_7c539404dc9a_33 : Cases norm_7c539404dc9a_33 .aligned .opposed := obligation _ _

/- 《吉林省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840b8f1003c
-/
/- 原文节选　第四条　县级以上人民政府应当根据中国妇女发展纲要，制定本行政区域的妇女发展规划，并将其纳入国民经济和社会发展规划。 -/
def norm_f642563e0525_4 : Norm := ⟨"县级以上人民政府", "根据中国妇女发展纲要，制定本行政区域的妇女发展规划，并将其纳入国民经济和社会发展规划", .require⟩
theorem cases_f642563e0525_4 : Cases norm_f642563e0525_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　各级人民政府应当重视和加强妇女权益保障工作。 -/
def norm_f642563e0525_5 : Norm := ⟨"各级人民政府", "重视和加强妇女权益保障工作", .require⟩
theorem cases_f642563e0525_5 : Cases norm_f642563e0525_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　县级以上人民政府有关部门应当履行各自的职责，保障妇女的合法权益。 -/
def norm_f642563e0525_6 : Norm := ⟨"县级以上人民政府有关部门", "履行各自的职责，保障妇女的合法权益", .require⟩
theorem cases_f642563e0525_6 : Cases norm_f642563e0525_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级以上人民政府应当保障本级妇女儿童工作经费，并列入同级财政预算。 -/
def norm_f642563e0525_7 : Norm := ⟨"县级以上人民政府", "保障本级妇女儿童工作经费，并列入同级财政预算", .require⟩
theorem cases_f642563e0525_7 : Cases norm_f642563e0525_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　各级人民代表大会代表中妇女代表应当占有一定比例。 -/
def norm_f642563e0525_10 : Norm := ⟨"各级人民代表大会代表中妇女代表", "占有一定比例", .require⟩
theorem cases_f642563e0525_10 : Cases norm_f642563e0525_10 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　学校应当根据女学生的身心特点进行心理、生理、卫生、保健教育，提供必要的卫生保健设施，提高组织保护和自我保护的意识和能力。 -/
def norm_f642563e0525_17 : Norm := ⟨"学校", "根据女学生的身心特点进行心理、生理、卫生、保健教育，提供必要的卫生保健设施，提高组织保护和自我保护的意识和能力", .require⟩
theorem cases_f642563e0525_17 : Cases norm_f642563e0525_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　各级人民政府及有关部门应当根据城乡发展的需要，组织妇女接受职业教育和实用技术培训，为其从事生产经营活动和就业、创业提供服务。 -/
def norm_f642563e0525_18 : Norm := ⟨"各级人民政府及有关部门", "根据城乡发展的需要，组织妇女接受职业教育和实用技术培训，为其从事生产经营活动和就业、创业提供服务", .require⟩
theorem cases_f642563e0525_18 : Cases norm_f642563e0525_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　各单位应当认真执行有关女职工劳动保护和职业卫生的法律法规，为女职工提供符合劳动安全和职业卫生要求的工作场所和生活设施。 -/
def norm_f642563e0525_22 : Norm := ⟨"各单位", "认真执行有关女职工劳动保护和职业卫生的法律法规，为女职工提供符合劳动安全和职业卫生要求的工作场所和生活设施", .require⟩
theorem cases_f642563e0525_22 : Cases norm_f642563e0525_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　各级人民政府及有关部门应当采取措施，推进生育保险制度的实施。 -/
def norm_f642563e0525_23 : Norm := ⟨"各级人民政府及有关部门", "采取措施，推进生育保险制度的实施", .require⟩
theorem cases_f642563e0525_23 : Cases norm_f642563e0525_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　各级人民政府应当对无劳动能力、无生活来源、无扶（抚）养人或者赡养人等经济困难的妇女，提供社会救济和法律保障。 -/
def norm_f642563e0525_24 : Norm := ⟨"各级人民政府", "对无劳动能力、无生活来源、无扶（抚）养人或者赡养人等经济困难的妇女，提供社会救济和法律保障", .require⟩
theorem cases_f642563e0525_24 : Cases norm_f642563e0525_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　任何组织和个人不得以妇女未婚、结婚、离婚、丧偶等为由，侵害妇女土地承包经营权、集体经济组织收益分配权、土地征收或者征用补偿费使用分配权以及宅基地使用权等方面的合法权益。 -/
def norm_f642563e0525_25 : Norm := ⟨"任何组织和个人", "以妇女未婚、结婚、离婚、丧偶等为由，侵害妇女土地承包经营权、集体经济组织收益分配权、土地征收或者征用补偿费使用分配权以及宅基地使用权等方面的合法权益", .forbid⟩
theorem cases_f642563e0525_25 : Cases norm_f642563e0525_25 .opposed .aligned := prohibition _ _

/- 《吉林省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128804ac93a10
-/
/- 原文节选　第九条　各级人民政府应当根据当地实际情况，制定优惠政策，鼓励、扶持、引导归侨、侨眷依法投资兴办产业，特别是高新技术企业。 -/
def norm_76896c41a232_9 : Norm := ⟨"各级人民政府", "根据当地实际情况，制定优惠政策，鼓励、扶持、引导归侨、侨眷依法投资兴办产业，特别是高新技术企业", .require⟩
theorem cases_76896c41a232_9 : Cases norm_76896c41a232_9 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　各级人民政府应当将扶持归侨、侨眷贫困户纳入扶贫计划，给予重点扶持。 -/
def norm_76896c41a232_15 : Norm := ⟨"各级人民政府", "将扶持归侨、侨眷贫困户纳入扶贫计划，给予重点扶持", .require⟩
theorem cases_76896c41a232_15 : Cases norm_76896c41a232_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　有关部门和单位应当保障归侨、侨眷出境探亲的权利。 -/
def norm_76896c41a232_21 : Norm := ⟨"有关部门和单位", "保障归侨、侨眷出境探亲的权利", .require⟩
theorem cases_76896c41a232_21 : Cases norm_76896c41a232_21 .aligned .opposed := obligation _ _

/- 《吉林省实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d45eac86da2
-/
/- 原文节选　第五条　县级以上人民政府应当加强档案工作，把档案事业纳入国民经济和社会发展规划，建立健全档案机构，提供档案长久安全保管场所和设施，并将档案事业发展所需经费列入本级预算，采取多种形式宣传普及档案知识，传播档案文化，增强全社会档案意识，确保档案事业发展与国民经济和社会发展水平相适应。 -/
def norm_beb67fa0e75a_5 : Norm := ⟨"县级以上人民政府", "加强档案工作，把档案事业纳入国民经济和社会发展规划，建立健全档案机构，提供档案长久安全保管场所和设施，并将档案事业发展所需经费列入本级预算，采取多种形式宣传普及档案知识，传播档案文化，增强全社会档案意识，确保档案事业发展与国民经济和社会发展水平相适应", .require⟩
theorem cases_beb67fa0e75a_5 : Cases norm_beb67fa0e75a_5 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　档案主管部门应当加强对红色档案的保护和利用。 -/
def norm_beb67fa0e75a_17 : Norm := ⟨"档案主管部门", "加强对红色档案的保护和利用", .require⟩
theorem cases_beb67fa0e75a_17 : Cases norm_beb67fa0e75a_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　有关部门和单位应当加强医保档案、出生医学证明档案、退休职工档案等民生档案的归集管理，加快民生档案数字化进程，扩大民生档案电子化归档应用范围，优化民生档案资源共享和查询利用服务。 -/
def norm_beb67fa0e75a_18 : Norm := ⟨"有关部门和单位", "加强医保档案、出生医学证明档案、退休职工档案等民生档案的归集管理，加快民生档案数字化进程，扩大民生档案电子化归档应用范围，优化民生档案资源共享和查询利用服务", .require⟩
theorem cases_beb67fa0e75a_18 : Cases norm_beb67fa0e75a_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级以上档案主管部门应当加强对档案开放审核工作的统筹协调，推动档案开放制度规范落实。 -/
def norm_beb67fa0e75a_25 : Norm := ⟨"县级以上档案主管部门", "加强对档案开放审核工作的统筹协调，推动档案开放制度规范落实", .require⟩
theorem cases_beb67fa0e75a_25 : Cases norm_beb67fa0e75a_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　县级以上人民政府应当将档案工作融入数字吉林建设，在推进档案工作责任制落实中强化档案信息化责任，加强政策、项目、经费和人才保障，推进数智技术赋能档案工作全流程各环节。 -/
def norm_beb67fa0e75a_28 : Norm := ⟨"县级以上人民政府", "将档案工作融入数字吉林建设，在推进档案工作责任制落实中强化档案信息化责任，加强政策、项目、经费和人才保障，推进数智技术赋能档案工作全流程各环节", .require⟩
theorem cases_beb67fa0e75a_28 : Cases norm_beb67fa0e75a_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　档案主管部门应当制定档案监督检查制度，开展档案监督检查，指导本行政区域内档案监督检查工作。 -/
def norm_beb67fa0e75a_32 : Norm := ⟨"档案主管部门", "制定档案监督检查制度，开展档案监督检查，指导本行政区域内档案监督检查工作", .require⟩
theorem cases_beb67fa0e75a_32 : Cases norm_beb67fa0e75a_32 .aligned .opposed := obligation _ _

/- 《吉林省少数民族教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea618829dd
-/
/- 原文节选　第八条　各级教育行政部门应当对少数民族学校统筹规划、合理布局。 -/
def norm_6fad89b6f5e2_8 : Norm := ⟨"各级教育行政部门", "对少数民族学校统筹规划、合理布局", .require⟩
theorem cases_6fad89b6f5e2_8 : Cases norm_6fad89b6f5e2_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　少数民族学校应当推广使用普通话和规范汉字。 -/
def norm_6fad89b6f5e2_11 : Norm := ⟨"少数民族学校", "推广使用普通话和规范汉字", .require⟩
theorem cases_6fad89b6f5e2_11 : Cases norm_6fad89b6f5e2_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　少数民族学校应当重视少数民族的优秀文化传统教育，提倡开设具有少数民族特色的课程，开展具有少数民族特色的各种活动，增进学生对本民族的认识与了解，促进少数民族文化艺术和传统体育等事业的发展。 -/
def norm_6fad89b6f5e2_12 : Norm := ⟨"少数民族学校", "重视少数民族的优秀文化传统教育，提倡开设具有少数民族特色的课程，开展具有少数民族特色的各种活动，增进学生对本民族的认识与了解，促进少数民族文化艺术和传统体育等事业的发展", .require⟩
theorem cases_6fad89b6f5e2_12 : Cases norm_6fad89b6f5e2_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级以上人民政府应当每年拨出少数民族教育补助专项资金，并以不低于当地财政收入增长的比例逐年增加。 -/
def norm_6fad89b6f5e2_21 : Norm := ⟨"县级以上人民政府", "每年拨出少数民族教育补助专项资金，并以不低于当地财政收入增长的比例逐年增加", .require⟩
theorem cases_6fad89b6f5e2_21 : Cases norm_6fad89b6f5e2_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　各级人民政府应当支持社会各界依照国家有关法律、法规的规定开办多种形式的少数民族学校，鼓励国内外的团体和个人捐资助学。 -/
def norm_6fad89b6f5e2_24 : Norm := ⟨"各级人民政府", "支持社会各界依照国家有关法律、法规的规定开办多种形式的少数民族学校，鼓励国内外的团体和个人捐资助学", .require⟩
theorem cases_6fad89b6f5e2_24 : Cases norm_6fad89b6f5e2_24 .aligned .opposed := obligation _ _

/- 《吉林省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4963b13a2
-/
/- 原文节选　第十条　志愿服务组织应当建立志愿服务信息平台，实行志愿者注册制度，发布志愿者招募信息，并向注册志愿者颁发志愿者身份证明和志愿者标志。 -/
def norm_00447b73b3b8_10 : Norm := ⟨"志愿服务组织", "建立志愿服务信息平台，实行志愿者注册制度，发布志愿者招募信息，并向注册志愿者颁发志愿者身份证明和志愿者标志", .require⟩
theorem cases_00447b73b3b8_10 : Cases norm_00447b73b3b8_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　志愿服务组织应当为注册的志愿者设立档案，建立记录制度，对志愿者的服务进行及时、完整、准确记录。 -/
def norm_00447b73b3b8_11 : Norm := ⟨"志愿服务组织", "为注册的志愿者设立档案，建立记录制度，对志愿者的服务进行及时、完整、准确记录", .require⟩
theorem cases_00447b73b3b8_11 : Cases norm_00447b73b3b8_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　志愿服务组织应当为参加志愿服务活动的志愿者提供相应的安全保障和必要的物质保障。 -/
def norm_00447b73b3b8_12 : Norm := ⟨"志愿服务组织", "为参加志愿服务活动的志愿者提供相应的安全保障和必要的物质保障", .require⟩
theorem cases_00447b73b3b8_12 : Cases norm_00447b73b3b8_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　各级人民政府应当将志愿服务事业纳入国民经济和社会发展规划，支持、促进志愿服务事业。 -/
def norm_00447b73b3b8_25 : Norm := ⟨"各级人民政府", "将志愿服务事业纳入国民经济和社会发展规划，支持、促进志愿服务事业", .require⟩
theorem cases_00447b73b3b8_25 : Cases norm_00447b73b3b8_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　教育部门和有关社会团体应当将培养青少年志愿服务意识纳入思想品德教育的范畴。 -/
def norm_00447b73b3b8_33 : Norm := ⟨"教育部门和有关社会团体", "将培养青少年志愿服务意识纳入思想品德教育的范畴", .require⟩
theorem cases_00447b73b3b8_33 : Cases norm_00447b73b3b8_33 .aligned .opposed := obligation _ _

/- 《吉林省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d898fb1da0fed
-/
/- 原文节选　第三条　各级人民政府应当重视和加强未成年人保护工作。 -/
def norm_b606c4ec4455_3 : Norm := ⟨"各级人民政府", "重视和加强未成年人保护工作", .require⟩
theorem cases_b606c4ec4455_3 : Cases norm_b606c4ec4455_3 .aligned .opposed := obligation _ _

/- 原文节选　第五条　各级人民政府及其有关部门应当保障未成年人受教育的权利，并采取措施保障困境未成年人、留守未成年人、流动未成年人接受义务教育。 -/
def norm_b606c4ec4455_5 : Norm := ⟨"各级人民政府及其有关部门", "保障未成年人受教育的权利，并采取措施保障困境未成年人、留守未成年人、流动未成年人接受义务教育", .require⟩
theorem cases_b606c4ec4455_5 : Cases norm_b606c4ec4455_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　各级人民政府及其有关部门应当对未成年人进行卫生保健和营养指导，提供卫生保健服务。 -/
def norm_b606c4ec4455_6 : Norm := ⟨"各级人民政府及其有关部门", "对未成年人进行卫生保健和营养指导，提供卫生保健服务", .require⟩
theorem cases_b606c4ec4455_6 : Cases norm_b606c4ec4455_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　民政部门应当制定和完善未成年人救助保护政策和标准，指导未成年人福利机构、收养登记机构、救助保护机构管理工作，保障未成年人合法权益。 -/
def norm_b606c4ec4455_7 : Norm := ⟨"民政部门", "制定和完善未成年人救助保护政策和标准，指导未成年人福利机构、收养登记机构、救助保护机构管理工作，保障未成年人合法权益", .require⟩
theorem cases_b606c4ec4455_7 : Cases norm_b606c4ec4455_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　各级人民政府应当加强文化市场的监督管理，支持和鼓励有利于未成年人健康成长的文化产业发展和文化产品创作。 -/
def norm_b606c4ec4455_9 : Norm := ⟨"各级人民政府", "加强文化市场的监督管理，支持和鼓励有利于未成年人健康成长的文化产业发展和文化产品创作", .require⟩
theorem cases_b606c4ec4455_9 : Cases norm_b606c4ec4455_9 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　学校应当全面贯彻国家教育方针，坚持立德树人，实施素质教育，提高教育质量，将德育、智育、体育、美育等有机统一在教育教学活动中，注重培养未成年学生认知能力、合作能力、创新能力和实践能力，促进未成年学生全面发展。 -/
def norm_b606c4ec4455_16 : Norm := ⟨"学校", "全面贯彻国家教育方针，坚持立德树人，实施素质教育，提高教育质量，将德育、智育、体育、美育等有机统一在教育教学活动中，注重培养未成年学生认知能力、合作能力、创新能力和实践能力，促进未成年学生全面发展", .require⟩
theorem cases_b606c4ec4455_16 : Cases norm_b606c4ec4455_16 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　学校应当根据未成年学生身心发展规律和特点，开展法治教育，培育学生法治观念。 -/
def norm_b606c4ec4455_19 : Norm := ⟨"学校", "根据未成年学生身心发展规律和特点，开展法治教育，培育学生法治观念", .require⟩
theorem cases_b606c4ec4455_19 : Cases norm_b606c4ec4455_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　学校应当教育和指导未成年学生科学规范使用智能终端产品，养成良好习惯，提高网络安全意识和网络法治意识，增强对网络信息的获取和分析判断能力。 -/
def norm_b606c4ec4455_23 : Norm := ⟨"学校", "教育和指导未成年学生科学规范使用智能终端产品，养成良好习惯，提高网络安全意识和网络法治意识，增强对网络信息的获取和分析判断能力", .require⟩
theorem cases_b606c4ec4455_23 : Cases norm_b606c4ec4455_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　学校应当建立学生欺凌防控工作制度，完善发现和处置学生欺凌的工作流程，设立学生欺凌投诉、求助通道，开展经常性的学生欺凌防控教育和培训。 -/
def norm_b606c4ec4455_24 : Norm := ⟨"学校", "建立学生欺凌防控工作制度，完善发现和处置学生欺凌的工作流程，设立学生欺凌投诉、求助通道，开展经常性的学生欺凌防控教育和培训", .require⟩
theorem cases_b606c4ec4455_24 : Cases norm_b606c4ec4455_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　各级人民政府及有关部门应当建立健全困境未成年人分层分类的保障制度，完善困境未成年人基本生活保障体系、医疗康复服务体系、基本公共教育服务体系等，提升困境未成年人的福利保障水平，有效维护其生存、发展权益。 -/
def norm_b606c4ec4455_35 : Norm := ⟨"各级人民政府及有关部门", "建立健全困境未成年人分层分类的保障制度，完善困境未成年人基本生活保障体系、医疗康复服务体系、基本公共教育服务体系等，提升困境未成年人的福利保障水平，有效维护其生存、发展权益", .require⟩
theorem cases_b606c4ec4455_35 : Cases norm_b606c4ec4455_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　有关部门应当加强孤儿和事实无人抚养未成年人保障工作，明确保障对象、规范认定流程，按照有关规定发放基本生活补贴，实施相应医疗救助政策，并纳入政府教育资助范围。 -/
def norm_b606c4ec4455_36 : Norm := ⟨"有关部门", "加强孤儿和事实无人抚养未成年人保障工作，明确保障对象、规范认定流程，按照有关规定发放基本生活补贴，实施相应医疗救助政策，并纳入政府教育资助范围", .require⟩
theorem cases_b606c4ec4455_36 : Cases norm_b606c4ec4455_36 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　各级人民政府及其有关部门应当依法保障未成年人获得法律援助和司法救助，推进未成年人保护公共法律服务网络、实体、热线平台建设，为未成年人提供高效快捷的法律服务。 -/
def norm_b606c4ec4455_41 : Norm := ⟨"各级人民政府及其有关部门", "依法保障未成年人获得法律援助和司法救助，推进未成年人保护公共法律服务网络、实体、热线平台建设，为未成年人提供高效快捷的法律服务", .require⟩
theorem cases_b606c4ec4455_41 : Cases norm_b606c4ec4455_41 .aligned .opposed := obligation _ _

/- 《吉林省校园、校舍保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128586ee717c1
-/
/- 原文节选　第七条　任何单位或个人不得破坏学校校舍、校园、围墙、树木、教学设备、实习场地、校办工厂、农场等以及附属设施。 -/
def norm_de1b0fa35d92_7 : Norm := ⟨"任何单位或个人", "破坏学校校舍、校园、围墙、树木、教学设备、实习场地、校办工厂、农场等以及附属设施", .forbid⟩
theorem cases_de1b0fa35d92_7 : Cases norm_de1b0fa35d92_7 .opposed .aligned := prohibition _ _

/- 原文节选　第九条　任何单位或个人不得擅自在校园内停放机动车、畜力车或强行从校园内通过。 -/
def norm_de1b0fa35d92_9 : Norm := ⟨"任何单位或个人", "擅自在校园内停放机动车、畜力车或强行从校园内通过", .forbid⟩
theorem cases_de1b0fa35d92_9 : Cases norm_de1b0fa35d92_9 .opposed .aligned := prohibition _ _

/- 原文节选　第十条　任何单位或个人不得依学校围墙或房墙构筑建筑物。 -/
def norm_de1b0fa35d92_10 : Norm := ⟨"任何单位或个人", "依学校围墙或房墙构筑建筑物", .forbid⟩
theorem cases_de1b0fa35d92_10 : Cases norm_de1b0fa35d92_10 .opposed .aligned := prohibition _ _

/- 原文节选　第十一条　公办学校不得擅自将校舍、校园租借或兑换给其他部门和个人使用。 -/
def norm_de1b0fa35d92_11 : Norm := ⟨"公办学校", "擅自将校舍、校园租借或兑换给其他部门和个人使用", .forbid⟩
theorem cases_de1b0fa35d92_11 : Cases norm_de1b0fa35d92_11 .opposed .aligned := prohibition _ _

/- 《吉林省河湖长制条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bbaa9e8ae2cee
-/
/- 原文节选　第八条　县级以上人民政府应当将实施河湖长制工作专项经费纳入年度财政预算，保障河湖长制实施。 -/
def norm_9a0e18412545_8 : Norm := ⟨"县级以上人民政府", "将实施河湖长制工作专项经费纳入年度财政预算，保障河湖长制实施", .require⟩
theorem cases_9a0e18412545_8 : Cases norm_9a0e18412545_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县级以上人民政府应当对在河湖管理保护中做出突出贡献的单位和个人，给予表彰或者奖励。 -/
def norm_9a0e18412545_9 : Norm := ⟨"县级以上人民政府", "对在河湖管理保护中做出突出贡献的单位和个人，给予表彰或者奖励", .require⟩
theorem cases_9a0e18412545_9 : Cases norm_9a0e18412545_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　各级人民政府应当做好实施河湖长制工作的宣传教育和舆论引导工作，加强河湖管理保护相关法律、法规的宣传普及，营造全社会共同参与河湖保护的良好氛围。 -/
def norm_9a0e18412545_10 : Norm := ⟨"各级人民政府", "做好实施河湖长制工作的宣传教育和舆论引导工作，加强河湖管理保护相关法律、法规的宣传普及，营造全社会共同参与河湖保护的良好氛围", .require⟩
theorem cases_9a0e18412545_10 : Cases norm_9a0e18412545_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　河湖长制成员单位应当依据各自职责，协同推进实施河湖长制的各项工作。 -/
def norm_9a0e18412545_23 : Norm := ⟨"河湖长制成员单位", "依据各自职责，协同推进实施河湖长制的各项工作", .require⟩
theorem cases_9a0e18412545_23 : Cases norm_9a0e18412545_23 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　县级以上人民政府应当组织对本行政区域河湖水系进行调查，明确河湖管理范围，并向社会公告。 -/
def norm_9a0e18412545_31 : Norm := ⟨"县级以上人民政府", "组织对本行政区域河湖水系进行调查，明确河湖管理范围，并向社会公告", .require⟩
theorem cases_9a0e18412545_31 : Cases norm_9a0e18412545_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　有关河湖长制成员单位应当加强日常联合监管巡查，依法查处非法侵占河湖水域岸线、排污、采砂、捕捞、围垦、建设等行为。 -/
def norm_9a0e18412545_33 : Norm := ⟨"有关河湖长制成员单位", "加强日常联合监管巡查，依法查处非法侵占河湖水域岸线、排污、采砂、捕捞、围垦、建设等行为", .require⟩
theorem cases_9a0e18412545_33 : Cases norm_9a0e18412545_33 .aligned .opposed := obligation _ _

/- 《吉林省矿产资源开发利用保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284aab530989
-/
/- 原文节选　第四条　县级以上人民政府应当加强矿产资源的开发利用与保护，并将矿产资源规划纳入本行政区域的国民经济和社会发展规划。 -/
def norm_60f8bc77ca1d_4 : Norm := ⟨"县级以上人民政府", "加强矿产资源的开发利用与保护，并将矿产资源规划纳入本行政区域的国民经济和社会发展规划", .require⟩
theorem cases_60f8bc77ca1d_4 : Cases norm_60f8bc77ca1d_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　各级人民政府应当鼓励矿产资源开发利用与保护的科学技术研究，推广应用新技术、新工艺进行采矿、选矿、冶炼以及尾矿和资源二次利用，提高矿产资源综合利用率。 -/
def norm_60f8bc77ca1d_5 : Norm := ⟨"各级人民政府", "鼓励矿产资源开发利用与保护的科学技术研究，推广应用新技术、新工艺进行采矿、选矿、冶炼以及尾矿和资源二次利用，提高矿产资源综合利用率", .require⟩
theorem cases_60f8bc77ca1d_5 : Cases norm_60f8bc77ca1d_5 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　采矿权申请人必须向地质矿产主管部门提交矿产资源开发利用方案。 -/
def norm_60f8bc77ca1d_11 : Norm := ⟨"采矿权申请人", "向地质矿产主管部门提交矿产资源开发利用方案", .require⟩
theorem cases_60f8bc77ca1d_11 : Cases norm_60f8bc77ca1d_11 .aligned .opposed := obligation _ _

/- 《吉林省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851d8081191
-/
/- 原文节选　第六条　各级人民政府应当重视科协工作，并提供必要条件，支持科协及其所属科学技术团体开展活动。 -/
def norm_574836463789_6 : Norm := ⟨"各级人民政府", "重视科协工作，并提供必要条件，支持科协及其所属科学技术团体开展活动", .require⟩
theorem cases_574836463789_6 : Cases norm_574836463789_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　科协及其所属科学技术团体应当向全社会做好宣传，促进形成崇尚科学、尊重知识、尊重人才的社会风尚。 -/
def norm_574836463789_21 : Norm := ⟨"科协及其所属科学技术团体", "向全社会做好宣传，促进形成崇尚科学、尊重知识、尊重人才的社会风尚", .require⟩
theorem cases_574836463789_21 : Cases norm_574836463789_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　科协及其所属科学技术团体应当开展多层次、多形式、多专业的继续教育和技术培训工作，提供科学技术服务。 -/
def norm_574836463789_22 : Norm := ⟨"科协及其所属科学技术团体", "开展多层次、多形式、多专业的继续教育和技术培训工作，提供科学技术服务", .require⟩
theorem cases_574836463789_22 : Cases norm_574836463789_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　县以上人民政府应当根据当地经济、科学技术和社会发展需要，把科技馆作为城市基础设施的重要内容，纳入城市建设规划，保障其建设和发展。 -/
def norm_574836463789_26 : Norm := ⟨"县以上人民政府", "根据当地经济、科学技术和社会发展需要，把科技馆作为城市基础设施的重要内容，纳入城市建设规划，保障其建设和发展", .require⟩
theorem cases_574836463789_26 : Cases norm_574836463789_26 .aligned .opposed := obligation _ _

/- 《吉林省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d4fa7626e8c
-/
/- 原文节选　第五条　县级以上人民政府应当将红十字事业纳入国民经济和社会发展规划，将所需经费列入本级预算，根据红十字会的法定职能，逐步增加对红十字事业的经费投入。 -/
def norm_bdbe34b4f9a2_5 : Norm := ⟨"县级以上人民政府", "将红十字事业纳入国民经济和社会发展规划，将所需经费列入本级预算，根据红十字会的法定职能，逐步增加对红十字事业的经费投入", .require⟩
theorem cases_bdbe34b4f9a2_5 : Cases norm_bdbe34b4f9a2_5 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县级以上人民政府应当支持红十字会依法兴办或者参与医疗、康复、养老、护理、救护培训等与其宗旨相符的公益事业。 -/
def norm_bdbe34b4f9a2_22 : Norm := ⟨"县级以上人民政府", "支持红十字会依法兴办或者参与医疗、康复、养老、护理、救护培训等与其宗旨相符的公益事业", .require⟩
theorem cases_bdbe34b4f9a2_22 : Cases norm_bdbe34b4f9a2_22 .aligned .opposed := obligation _ _

/- 《吉林省绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69d9ae8c388f
-/
/- 原文节选　第八条　县级以上人民政府应当制定城市和农村总体绿化规划，因地制宜地确定本地区提高绿化覆盖率、森林覆盖率目标，并纳入当地国民经济和社会发展规划。 -/
def norm_7d0bac280339_8 : Norm := ⟨"县级以上人民政府", "制定城市和农村总体绿化规划，因地制宜地确定本地区提高绿化覆盖率、森林覆盖率目标，并纳入当地国民经济和社会发展规划", .require⟩
theorem cases_7d0bac280339_8 : Cases norm_7d0bac280339_8 .aligned .opposed := obligation _ _

/- 《吉林省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f281773259
-/
/- 原文节选　第七条　县级以上人民政府负责老龄工作的机构以及有关部门应当加强对老年人组织建设的指导，鼓励依法设立老年人组织。 -/
def norm_d20e77ef9e0b_7 : Norm := ⟨"县级以上人民政府负责老龄工作的机构以及有关部门", "加强对老年人组织建设的指导，鼓励依法设立老年人组织", .require⟩
theorem cases_d20e77ef9e0b_7 : Cases norm_d20e77ef9e0b_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上人民政府相关部门应当支持老龄科学研究。 -/
def norm_d20e77ef9e0b_8 : Norm := ⟨"县级以上人民政府相关部门", "支持老龄科学研究", .require⟩
theorem cases_d20e77ef9e0b_8 : Cases norm_d20e77ef9e0b_8 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　赡养人以及其他家庭成员应当在精神上给老年人以慰藉，满足老年人精神方面的合理要求，尊重、保障老年人健康有益的生活方式。 -/
def norm_d20e77ef9e0b_14 : Norm := ⟨"赡养人以及其他家庭成员", "在精神上给老年人以慰藉，满足老年人精神方面的合理要求，尊重、保障老年人健康有益的生活方式", .require⟩
theorem cases_d20e77ef9e0b_14 : Cases norm_d20e77ef9e0b_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级以上人民政府应当按照国家规定，完善城镇职工基本养老保险、城乡居民养老保险制度，根据经济社会发展状况，逐步提高老年人社会保障水平，保障老年人的基本生活。 -/
def norm_d20e77ef9e0b_21 : Norm := ⟨"县级以上人民政府", "按照国家规定，完善城镇职工基本养老保险、城乡居民养老保险制度，根据经济社会发展状况，逐步提高老年人社会保障水平，保障老年人的基本生活", .require⟩
theorem cases_d20e77ef9e0b_21 : Cases norm_d20e77ef9e0b_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县级以上人民政府应当完善职工基本医疗保险、城镇居民基本医疗保险、新型农村合作医疗体系，保障老年人的基本医疗需要。 -/
def norm_d20e77ef9e0b_22 : Norm := ⟨"县级以上人民政府", "完善职工基本医疗保险、城镇居民基本医疗保险、新型农村合作医疗体系，保障老年人的基本医疗需要", .require⟩
theorem cases_d20e77ef9e0b_22 : Cases norm_d20e77ef9e0b_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级以上人民政府应当建立老年人长期护理保障制度，对生活长期不能自理、经济困难的老年人，根据其失能程度等情况给予护理补贴。 -/
def norm_d20e77ef9e0b_23 : Norm := ⟨"县级以上人民政府", "建立老年人长期护理保障制度，对生活长期不能自理、经济困难的老年人，根据其失能程度等情况给予护理补贴", .require⟩
theorem cases_d20e77ef9e0b_23 : Cases norm_d20e77ef9e0b_23 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县级以上人民政府应当建立和完善以居家为基础、社区为依托、机构为补充，功能完备、规模适度、覆盖城乡的多层次养老服务体系。 -/
def norm_d20e77ef9e0b_30 : Norm := ⟨"县级以上人民政府", "建立和完善以居家为基础、社区为依托、机构为补充，功能完备、规模适度、覆盖城乡的多层次养老服务体系", .require⟩
theorem cases_d20e77ef9e0b_30 : Cases norm_d20e77ef9e0b_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　县级以上人民政府应当在城市社区建立日间照料中心，在街道所在社区和较大社区建设城市社区居家养老服务中心，在行政村或者有条件的较大自然屯建设农村养老服务大院。 -/
def norm_d20e77ef9e0b_32 : Norm := ⟨"县级以上人民政府", "在城市社区建立日间照料中心，在街道所在社区和较大社区建设城市社区居家养老服务中心，在行政村或者有条件的较大自然屯建设农村养老服务大院", .require⟩
theorem cases_d20e77ef9e0b_32 : Cases norm_d20e77ef9e0b_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　各级人民政府应当支持建立以社会力量为主体、社区为依托的居家养老服务网络，引导社会组织和家政、物业等企业，经营适应老年人需要的用品，兴办或者运营老年供餐、社区日间照料、特色护理、家政服务、文化娱乐、休闲健身等形式多样的养老服务项目，为居家生活的老年人提供便捷、优惠的养老服务。 -/
def norm_d20e77ef9e0b_33 : Norm := ⟨"各级人民政府", "支持建立以社会力量为主体、社区为依托的居家养老服务网络，引导社会组织和家政、物业等企业，经营适应老年人需要的用品，兴办或者运营老年供餐、社区日间照料、特色护理、家政服务、文化娱乐、休闲健身等形式多样的养老服务项目，为居家生活的老年人提供便捷、优惠的养老服务", .require⟩
theorem cases_d20e77ef9e0b_33 : Cases norm_d20e77ef9e0b_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　各级人民政府应当支持企业和机构建设和运用信息系统服务平台提供紧急呼叫、家政预约、健康咨询、物品代购、服务缴费等适合老年人的服务项目。 -/
def norm_d20e77ef9e0b_34 : Norm := ⟨"各级人民政府", "支持企业和机构建设和运用信息系统服务平台提供紧急呼叫、家政预约、健康咨询、物品代购、服务缴费等适合老年人的服务项目", .require⟩
theorem cases_d20e77ef9e0b_34 : Cases norm_d20e77ef9e0b_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　养老机构应当按照服务协议，为接受服务的老年人提供安全、卫生的生活环境和生活照料、康复护理、精神慰藉、文化娱乐等服务。 -/
def norm_d20e77ef9e0b_38 : Norm := ⟨"养老机构", "按照服务协议，为接受服务的老年人提供安全、卫生的生活环境和生活照料、康复护理、精神慰藉、文化娱乐等服务", .require⟩
theorem cases_d20e77ef9e0b_38 : Cases norm_d20e77ef9e0b_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　县级以上人民政府应当支持医疗卫生资源进入养老机构、社区和城乡居民家庭。 -/
def norm_d20e77ef9e0b_41 : Norm := ⟨"县级以上人民政府", "支持医疗卫生资源进入养老机构、社区和城乡居民家庭", .require⟩
theorem cases_d20e77ef9e0b_41 : Cases norm_d20e77ef9e0b_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　医疗卫生机构应当为老年人就医提供方便和优先服务，鼓励减免老年人普通门诊挂号费和贫困老年人诊疗费。 -/
def norm_d20e77ef9e0b_49 : Norm := ⟨"医疗卫生机构", "为老年人就医提供方便和优先服务，鼓励减免老年人普通门诊挂号费和贫困老年人诊疗费", .require⟩
theorem cases_d20e77ef9e0b_49 : Cases norm_d20e77ef9e0b_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　县级以上人民政府及其有关部门应当完善老年人参与社会发展的政策，开拓老年人才发挥作用的渠道，为老年人参与社会发展创造条件。 -/
def norm_d20e77ef9e0b_53 : Norm := ⟨"县级以上人民政府及其有关部门", "完善老年人参与社会发展的政策，开拓老年人才发挥作用的渠道，为老年人参与社会发展创造条件", .require⟩
theorem cases_d20e77ef9e0b_53 : Cases norm_d20e77ef9e0b_53 .aligned .opposed := obligation _ _

/- 《吉林省职业教育若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e528a2242c
-/
/- 原文节选　第四条　县级以上人民政府应当加强对本行政区域内职业教育工作的领导、统筹协调和督导评估，把职业教育纳入当地经济和社会发展规划，组织各方面的力量发展职业教育事业。 -/
def norm_828c7e744b38_4 : Norm := ⟨"县级以上人民政府", "加强对本行政区域内职业教育工作的领导、统筹协调和督导评估，把职业教育纳入当地经济和社会发展规划，组织各方面的力量发展职业教育事业", .require⟩
theorem cases_828c7e744b38_4 : Cases norm_828c7e744b38_4 .aligned .opposed := obligation _ _

/- 原文节选　第八条　各级人民政府应当重视农业职业教育的发展，加大对农业职业教育的投入，并负责解决农业职业教育机构的生产实习用地。 -/
def norm_828c7e744b38_8 : Norm := ⟨"各级人民政府", "重视农业职业教育的发展，加大对农业职业教育的投入，并负责解决农业职业教育机构的生产实习用地", .require⟩
theorem cases_828c7e744b38_8 : Cases norm_828c7e744b38_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　各级人民政府应当采取措施，扶持少数民族地区和边远贫困地区发展职业教育。 -/
def norm_828c7e744b38_11 : Norm := ⟨"各级人民政府", "采取措施，扶持少数民族地区和边远贫困地区发展职业教育", .require⟩
theorem cases_828c7e744b38_11 : Cases norm_828c7e744b38_11 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　职业学校和职业培训机构应当依法招收残疾人员入学，并为他们的学习、生活提供便利。 -/
def norm_828c7e744b38_14 : Norm := ⟨"职业学校和职业培训机构", "依法招收残疾人员入学，并为他们的学习、生活提供便利", .require⟩
theorem cases_828c7e744b38_14 : Cases norm_828c7e744b38_14 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　职业学校应当开展勤工俭学、技术服务和生产科研活动，密切教学与生产实际的联系，加强实践教学，培养具有良好的职业道德素质的实用技术人才和熟练的劳动者。 -/
def norm_828c7e744b38_17 : Norm := ⟨"职业学校", "开展勤工俭学、技术服务和生产科研活动，密切教学与生产实际的联系，加强实践教学，培养具有良好的职业道德素质的实用技术人才和熟练的劳动者", .require⟩
theorem cases_828c7e744b38_17 : Cases norm_828c7e744b38_17 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　企业应当通过单独设置职业学校、职业培训机构或者通过联合办学、委托培养等方式，对本单位职工和准备录用的人员实施职业教育。 -/
def norm_828c7e744b38_19 : Norm := ⟨"企业", "通过单独设置职业学校、职业培训机构或者通过联合办学、委托培养等方式，对本单位职工和准备录用的人员实施职业教育", .require⟩
theorem cases_828c7e744b38_19 : Cases norm_828c7e744b38_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　县级以上人民政府及其有关部门应当将职业教育教师的培养和培训纳入教师队伍建设规划，保证职业教育教师队伍适应职业教育发展的需要。 -/
def norm_828c7e744b38_28 : Norm := ⟨"县级以上人民政府及其有关部门", "将职业教育教师的培养和培训纳入教师队伍建设规划，保证职业教育教师队伍适应职业教育发展的需要", .require⟩
theorem cases_828c7e744b38_28 : Cases norm_828c7e744b38_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　有关部门应当将职业学校和职业培训机构的教师需求，纳入高等院校招生计划。 -/
def norm_828c7e744b38_30 : Norm := ⟨"有关部门", "将职业学校和职业培训机构的教师需求，纳入高等院校招生计划", .require⟩
theorem cases_828c7e744b38_30 : Cases norm_828c7e744b38_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　县级以上人民政府及其有关部门应当建立健全职业教育服务体系，加强职业教育教材编辑、出版和发行工作。 -/
def norm_828c7e744b38_33 : Norm := ⟨"县级以上人民政府及其有关部门", "建立健全职业教育服务体系，加强职业教育教材编辑、出版和发行工作", .require⟩
theorem cases_828c7e744b38_33 : Cases norm_828c7e744b38_33 .aligned .opposed := obligation _ _

/- 《吉林省西部地区生态环境保护与建设若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfebc11ed2
-/
/- 原文节选　第四条　各级人民政府应当实行生态环境保护与建设责任制。 -/
def norm_2aea0b61f66b_4 : Norm := ⟨"各级人民政府", "实行生态环境保护与建设责任制", .require⟩
theorem cases_2aea0b61f66b_4 : Cases norm_2aea0b61f66b_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　各级人民政府应当制定本辖区的生态环境保护与建设规划，并纳入国民经济和社会发展的长远规划和年度计划，组织实施。 -/
def norm_2aea0b61f66b_5 : Norm := ⟨"各级人民政府", "制定本辖区的生态环境保护与建设规划，并纳入国民经济和社会发展的长远规划和年度计划，组织实施", .require⟩
theorem cases_2aea0b61f66b_5 : Cases norm_2aea0b61f66b_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　各级人民政府应当加大对生态环境保护与建设的投入，鼓励各类投资主体向生态环境建设投资，并按照国家和省有关规定给予优惠政策。 -/
def norm_2aea0b61f66b_6 : Norm := ⟨"各级人民政府", "加大对生态环境保护与建设的投入，鼓励各类投资主体向生态环境建设投资，并按照国家和省有关规定给予优惠政策", .require⟩
theorem cases_2aea0b61f66b_6 : Cases norm_2aea0b61f66b_6 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　各级人民政府应当结合小城镇和村屯建设，积极推动农民住房改造，推广使用新型墙体材料，减少挖取碱土对生态环境的破坏。 -/
def norm_2aea0b61f66b_13 : Norm := ⟨"各级人民政府", "结合小城镇和村屯建设，积极推动农民住房改造，推广使用新型墙体材料，减少挖取碱土对生态环境的破坏", .require⟩
theorem cases_2aea0b61f66b_13 : Cases norm_2aea0b61f66b_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　各级人民政府应当搞好湿地保护规划，采取措施，对萎缩的湿地补水。 -/
def norm_2aea0b61f66b_20 : Norm := ⟨"各级人民政府", "搞好湿地保护规划，采取措施，对萎缩的湿地补水", .require⟩
theorem cases_2aea0b61f66b_20 : Cases norm_2aea0b61f66b_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　县级以上人民政府应当采取措施，做好草原鼠、虫病害和毒害草的防治工作。 -/
def norm_2aea0b61f66b_28 : Norm := ⟨"县级以上人民政府", "采取措施，做好草原鼠、虫病害和毒害草的防治工作", .require⟩
theorem cases_2aea0b61f66b_28 : Cases norm_2aea0b61f66b_28 .aligned .opposed := obligation _ _

/- 《吉林省防汛条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892b7264954
-/
/- 原文节选　第十六条　各级人民政府防汛指挥机构必须在汛前组织力量对辖区内的各类防洪工程设施安全状况、河道行洪能力、防御洪水方案、防汛物资储备、防汛通讯设施及抢险队伍组织等情况进行检查，发现影响防洪安全的问题及时提出处理措施，并责成责任单位限期解决。 -/
def norm_b7f3355d82a7_16 : Norm := ⟨"各级人民政府防汛指挥机构", "在汛前组织力量对辖区内的各类防洪工程设施安全状况、河道行洪能力、防御洪水方案、防汛物资储备、防汛通讯设施及抢险队伍组织等情况进行检查，发现影响防洪安全的问题及时提出处理措施，并责成责任单位限期解决", .require⟩
theorem cases_b7f3355d82a7_16 : Cases norm_b7f3355d82a7_16 .aligned .opposed := obligation _ _

/- 《吉林省集体林业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69e065b538cd
-/
/- 原文节选　第五条　各级人民政府应当将集体林业纳入当地经济社会发展规划，采取措施，鼓励和扶持集体林业发展。 -/
def norm_97747815740f_5 : Norm := ⟨"各级人民政府", "将集体林业纳入当地经济社会发展规划，采取措施，鼓励和扶持集体林业发展", .require⟩
theorem cases_97747815740f_5 : Cases norm_97747815740f_5 .aligned .opposed := obligation _ _

/- 《珲春边境经济合作区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabae6c56140
-/
/- 原文节选　第二十一条　合作区内的企业应当依法确定职工的工资标准、工资形式和奖励津贴制度，按国家和省有关规定支付、提取职工的劳动保险、福利费用。 -/
def norm_5f28983519d0_21 : Norm := ⟨"合作区内的企业", "依法确定职工的工资标准、工资形式和奖励津贴制度，按国家和省有关规定支付、提取职工的劳动保险、福利费用", .require⟩
theorem cases_5f28983519d0_21 : Cases norm_5f28983519d0_21 .aligned .opposed := obligation _ _

/- 《长春经济技术开发区劳动管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f26a4b323c
-/
/- 原文节选　第十三条　开发区内的企业应当以货币形式按人按月（或者月以下期限）支付职工工资。 -/
def norm_c55ebd8bb030_13 : Norm := ⟨"开发区内的企业", "以货币形式按人按月（或者月以下期限）支付职工工资", .require⟩
theorem cases_c55ebd8bb030_13 : Cases norm_c55ebd8bb030_13 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　开发区内的企业及其劳动者必须按照国家和省的有关法律、法规的规定参加社会保险，按时交纳保险金。 -/
def norm_c55ebd8bb030_16 : Norm := ⟨"开发区内的企业及其劳动者", "按照国家和省的有关法律、法规的规定参加社会保险，按时交纳保险金", .require⟩
theorem cases_c55ebd8bb030_16 : Cases norm_c55ebd8bb030_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　开发区内的企业必须执行职工劳动保护、劳动卫生的法律、法规、规章，建立健全保障职工在劳动过程中的安全和健康各项保护措施。 -/
def norm_c55ebd8bb030_17 : Norm := ⟨"开发区内的企业", "执行职工劳动保护、劳动卫生的法律、法规、规章，建立健全保障职工在劳动过程中的安全和健康各项保护措施", .require⟩
theorem cases_c55ebd8bb030_17 : Cases norm_c55ebd8bb030_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　开发区内的企业应当按照国家和本省有关女职工以及年满十六周岁未满十八周岁的未成年工的劳动保护规定，对他们实行特殊保护。 -/
def norm_c55ebd8bb030_18 : Norm := ⟨"开发区内的企业", "按照国家和本省有关女职工以及年满十六周岁未满十八周岁的未成年工的劳动保护规定，对他们实行特殊保护", .require⟩
theorem cases_c55ebd8bb030_18 : Cases norm_c55ebd8bb030_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　开发区内的企业应当执行中国政府规定的公休日、法定节日、假日等休假制度。 -/
def norm_c55ebd8bb030_20 : Norm := ⟨"开发区内的企业", "执行中国政府规定的公休日、法定节日、假日等休假制度", .require⟩
theorem cases_c55ebd8bb030_20 : Cases norm_c55ebd8bb030_20 .aligned .opposed := obligation _ _

/- 《吉林省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821a64f6370
-/
/- 原文节选　第五条　县级以上人民政府应当将专利工作纳入国民经济和社会发展规划，将专利工作经费纳入本级财政预算。 -/
def norm_8ba98cc32898_5 : Norm := ⟨"县级以上人民政府", "将专利工作纳入国民经济和社会发展规划，将专利工作经费纳入本级财政预算", .require⟩
theorem cases_8ba98cc32898_5 : Cases norm_8ba98cc32898_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　各级人民政府及有关部门应当鼓励和支持企业、研究开发机构、高等院校及其他组织和个人开展创新和发明创造活动，申请专利。 -/
def norm_8ba98cc32898_8 : Norm := ⟨"各级人民政府及有关部门", "鼓励和支持企业、研究开发机构、高等院校及其他组织和个人开展创新和发明创造活动，申请专利", .require⟩
theorem cases_8ba98cc32898_8 : Cases norm_8ba98cc32898_8 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　县级以上人民政府有关部门应当引导、帮助拥有核心专利的企业、研究开发机构、高等院校、行业协会等开展或者参与标准的研究与制定。 -/
def norm_8ba98cc32898_17 : Norm := ⟨"县级以上人民政府有关部门", "引导、帮助拥有核心专利的企业、研究开发机构、高等院校、行业协会等开展或者参与标准的研究与制定", .require⟩
theorem cases_8ba98cc32898_17 : Cases norm_8ba98cc32898_17 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县级以上人民政府有关部门应当将发明专利和专利的实施运用情况纳入专业技术资格（职务）评审条件（范围），同等条件下予以优先评审。 -/
def norm_8ba98cc32898_19 : Norm := ⟨"县级以上人民政府有关部门", "将发明专利和专利的实施运用情况纳入专业技术资格（职务）评审条件（范围），同等条件下予以优先评审", .require⟩
theorem cases_8ba98cc32898_19 : Cases norm_8ba98cc32898_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　省人民政府有关部门应当鼓励和支持有条件的高等院校加强专利相关学科建设。 -/
def norm_8ba98cc32898_22 : Norm := ⟨"省人民政府有关部门", "鼓励和支持有条件的高等院校加强专利相关学科建设", .require⟩
theorem cases_8ba98cc32898_22 : Cases norm_8ba98cc32898_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级以上人民政府专利行政主管部门应当加强专利执法队伍建设，健全专利执法机制，依法处理专利侵权纠纷，查处假冒专利行为，调解专利纠纷，保护专利权人的合法权益。 -/
def norm_8ba98cc32898_23 : Norm := ⟨"县级以上人民政府专利行政主管部门", "加强专利执法队伍建设，健全专利执法机制，依法处理专利侵权纠纷，查处假冒专利行为，调解专利纠纷，保护专利权人的合法权益", .require⟩
theorem cases_8ba98cc32898_23 : Cases norm_8ba98cc32898_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县级以上人民政府应当建立健全专利行政执法与司法衔接制度，加强专利行政主管部门与人民法院、人民检察院、公安机关的沟通和协作，打击假冒专利等违法行为。 -/
def norm_8ba98cc32898_24 : Norm := ⟨"县级以上人民政府", "建立健全专利行政执法与司法衔接制度，加强专利行政主管部门与人民法院、人民检察院、公安机关的沟通和协作，打击假冒专利等违法行为", .require⟩
theorem cases_8ba98cc32898_24 : Cases norm_8ba98cc32898_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县级以上人民政府专利行政主管部门应当建立专利违法行为举报制度，公布举报方式。 -/
def norm_8ba98cc32898_30 : Norm := ⟨"县级以上人民政府专利行政主管部门", "建立专利违法行为举报制度，公布举报方式", .require⟩
theorem cases_8ba98cc32898_30 : Cases norm_8ba98cc32898_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　县级以上人民政府应当建立健全重大经济活动专利评议制度。 -/
def norm_8ba98cc32898_36 : Norm := ⟨"县级以上人民政府", "建立健全重大经济活动专利评议制度", .require⟩
theorem cases_8ba98cc32898_36 : Cases norm_8ba98cc32898_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　省人民政府专利行政主管部门应当会同相关部门统筹推动本省专利公共信息服务平台和专利运营公共服务平台建设，促进专利信息资源的整合和利用，提高社会化服务水平。 -/
def norm_8ba98cc32898_37 : Norm := ⟨"省人民政府专利行政主管部门", "会同相关部门统筹推动本省专利公共信息服务平台和专利运营公共服务平台建设，促进专利信息资源的整合和利用，提高社会化服务水平", .require⟩
theorem cases_8ba98cc32898_37 : Cases norm_8ba98cc32898_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　县级以上人民政府专利行政主管部门应当建立专利维权援助机制，为维权援助对象提供有关专利的法律、法规、相关政策、申请授权的程序与法律状态、纠纷处理和诉讼咨询等服务。 -/
def norm_8ba98cc32898_38 : Norm := ⟨"县级以上人民政府专利行政主管部门", "建立专利维权援助机制，为维权援助对象提供有关专利的法律、法规、相关政策、申请授权的程序与法律状态、纠纷处理和诉讼咨询等服务", .require⟩
theorem cases_8ba98cc32898_38 : Cases norm_8ba98cc32898_38 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　县级以上人民政府专利行政主管部门应当建立健全专利权保护信用制度和信用信息档案。 -/
def norm_8ba98cc32898_39 : Norm := ⟨"县级以上人民政府专利行政主管部门", "建立健全专利权保护信用制度和信用信息档案", .require⟩
theorem cases_8ba98cc32898_39 : Cases norm_8ba98cc32898_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　省人民政府专利行政主管部门应当建立专利预警机制，适时监测和通报重点行业、支柱产业、战略性新兴产业国内外专利发展、竞争态势等状况，制定应急预案，防范和化解专利风险。 -/
def norm_8ba98cc32898_40 : Norm := ⟨"省人民政府专利行政主管部门", "建立专利预警机制，适时监测和通报重点行业、支柱产业、战略性新兴产业国内外专利发展、竞争态势等状况，制定应急预案，防范和化解专利风险", .require⟩
theorem cases_8ba98cc32898_40 : Cases norm_8ba98cc32898_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　县级以上人民政府专利行政主管部门应当加强对专利中介服务机构的指导，建立专利代理机构及专利代理人员监管制度和服务评价机制。 -/
def norm_8ba98cc32898_42 : Norm := ⟨"县级以上人民政府专利行政主管部门", "加强对专利中介服务机构的指导，建立专利代理机构及专利代理人员监管制度和服务评价机制", .require⟩
theorem cases_8ba98cc32898_42 : Cases norm_8ba98cc32898_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　管理专利工作的部门不得参与向社会推荐专利产品等经营活动。 -/
def norm_8ba98cc32898_43 : Norm := ⟨"管理专利工作的部门", "参与向社会推荐专利产品等经营活动", .forbid⟩
theorem cases_8ba98cc32898_43 : Cases norm_8ba98cc32898_43 .opposed .aligned := prohibition _ _

/- 《吉林省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7536aac77706
-/
/- 原文节选　第五条　各级人民政府应当加强本行政区域内乡村振兴促进工作的组织和推动，将乡村振兴促进工作纳入国民经济和社会发展规划，建立健全乡村振兴监督检查、考核评价和工作年度报告制度。 -/
def norm_445e192f3103_5 : Norm := ⟨"各级人民政府", "加强本行政区域内乡村振兴促进工作的组织和推动，将乡村振兴促进工作纳入国民经济和社会发展规划，建立健全乡村振兴监督检查、考核评价和工作年度报告制度", .require⟩
theorem cases_445e192f3103_5 : Cases norm_445e192f3103_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　各级人民政府和有关部门应当加强对乡村振兴促进法律法规、方针政策和实践的宣传，引导、鼓励和支持人民团体、社会组织、企业事业单位和个人积极参与乡村振兴促进相关活动，凝聚促进乡村振兴合力。 -/
def norm_445e192f3103_7 : Norm := ⟨"各级人民政府和有关部门", "加强对乡村振兴促进法律法规、方针政策和实践的宣传，引导、鼓励和支持人民团体、社会组织、企业事业单位和个人积极参与乡村振兴促进相关活动，凝聚促进乡村振兴合力", .require⟩
theorem cases_445e192f3103_7 : Cases norm_445e192f3103_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　各级人民政府应当严守耕地红线，严格执行永久基本农田特殊保护制度、耕地和永久基本农田保护领导干部离任审计制度，严格控制农用地转为建设用地，严格控制耕地转为林地、园地等其他类型农用地，稳定粮食播种面积，优化粮食种植结构。 -/
def norm_445e192f3103_9 : Norm := ⟨"各级人民政府", "严守耕地红线，严格执行永久基本农田特殊保护制度、耕地和永久基本农田保护领导干部离任审计制度，严格控制农用地转为建设用地，严格控制耕地转为林地、园地等其他类型农用地，稳定粮食播种面积，优化粮食种植结构", .require⟩
theorem cases_445e192f3103_9 : Cases norm_445e192f3103_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　各级人民政府应当加强粮食生产功能区、重要农产品生产保护区建设，建立地块档案，定期对功能区和保护区内的农作物品种和种植面积进行动态监测，实现信息化、精准化管理。 -/
def norm_445e192f3103_10 : Norm := ⟨"各级人民政府", "加强粮食生产功能区、重要农产品生产保护区建设，建立地块档案，定期对功能区和保护区内的农作物品种和种植面积进行动态监测，实现信息化、精准化管理", .require⟩
theorem cases_445e192f3103_10 : Cases norm_445e192f3103_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　各级人民政府应当实施高标准农田建设工程，配套完善农田灌溉、机耕道路、农田林网、输配电设施和农机具存放设施，增强耕地稳定增产能力，健全管护机制，提升农田建设管理信息化水平。 -/
def norm_445e192f3103_11 : Norm := ⟨"各级人民政府", "实施高标准农田建设工程，配套完善农田灌溉、机耕道路、农田林网、输配电设施和农机具存放设施，增强耕地稳定增产能力，健全管护机制，提升农田建设管理信息化水平", .require⟩
theorem cases_445e192f3103_11 : Cases norm_445e192f3103_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　各级人民政府应当加强农田水利设施建设，健全管护机制，落实管护经费，发展节水型农业，加快大中型灌区续建配套与现代化改造，推进小型农田水利设施达标提质，建设高效节水灌溉工程，提高抗旱防洪除涝能力。 -/
def norm_445e192f3103_12 : Norm := ⟨"各级人民政府", "加强农田水利设施建设，健全管护机制，落实管护经费，发展节水型农业，加快大中型灌区续建配套与现代化改造，推进小型农田水利设施达标提质，建设高效节水灌溉工程，提高抗旱防洪除涝能力", .require⟩
theorem cases_445e192f3103_12 : Cases norm_445e192f3103_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　各级人民政府应当严格执行黑土地保护法律法规，加大黑土地保护力度，增施有机肥，鼓励用养结合耕种模式，推广秸秆还田、深松深翻、免耕少耕保护性耕作技术，保持和提高土壤肥力，推进农田环境整治，完善黑土地保护奖补措施，持续提升黑土地质量。 -/
def norm_445e192f3103_13 : Norm := ⟨"各级人民政府", "严格执行黑土地保护法律法规，加大黑土地保护力度，增施有机肥，鼓励用养结合耕种模式，推广秸秆还田、深松深翻、免耕少耕保护性耕作技术，保持和提高土壤肥力，推进农田环境整治，完善黑土地保护奖补措施，持续提升黑土地质量", .require⟩
theorem cases_445e192f3103_13 : Cases norm_445e192f3103_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级以上人民政府应当构建多元化农业科技创新体系，培育创新主体，建立创新平台，鼓励和支持企业、高等学校、科研机构进行农业新品种、新技术、新装备、新产品的创新研发，推进生物种业、智慧农业、设施农业、农产品加工、绿色农业投入品等领域创新。 -/
def norm_445e192f3103_15 : Norm := ⟨"县级以上人民政府", "构建多元化农业科技创新体系，培育创新主体，建立创新平台，鼓励和支持企业、高等学校、科研机构进行农业新品种、新技术、新装备、新产品的创新研发，推进生物种业、智慧农业、设施农业、农产品加工、绿色农业投入品等领域创新", .require⟩
theorem cases_445e192f3103_15 : Cases norm_445e192f3103_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级以上人民政府应当将农业机械化和农机装备转型升级纳入国民经济和社会发展规划，支持生产急需、发展需要、特色需求的农机装备的研发生产和推广应用，推动农机农艺融合、机械化信息化融合，发展环保、智能型农机装备，建立农机社会化服务体系，实现主要农作物生产全程机械化，推进农业生产全面机械化。 -/
def norm_445e192f3103_16 : Norm := ⟨"县级以上人民政府", "将农业机械化和农机装备转型升级纳入国民经济和社会发展规划，支持生产急需、发展需要、特色需求的农机装备的研发生产和推广应用，推动农机农艺融合、机械化信息化融合，发展环保、智能型农机装备，建立农机社会化服务体系，实现主要农作物生产全程机械化，推进农业生产全面机械化", .require⟩
theorem cases_445e192f3103_16 : Cases norm_445e192f3103_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　各级人民政府应当大力发展数字农业，实施智慧农业工程和“互联网+”现代农业行动，对农业生产进行数字化改造，加强农业遥感、物联网应用，提高农业精准化水平。 -/
def norm_445e192f3103_17 : Norm := ⟨"各级人民政府", "大力发展数字农业，实施智慧农业工程和“互联网+”现代农业行动，对农业生产进行数字化改造，加强农业遥感、物联网应用，提高农业精准化水平", .require⟩
theorem cases_445e192f3103_17 : Cases norm_445e192f3103_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　各级人民政府应当建设现代气象为农服务体系，提升保障粮食安全气象服务水平，开展精细化农业气候区划，发展智慧农业气象服务，增强人工增雨和人工防雹作业能力，提高气象为农服务和防灾减灾能力。 -/
def norm_445e192f3103_18 : Norm := ⟨"各级人民政府", "建设现代气象为农服务体系，提升保障粮食安全气象服务水平，开展精细化农业气候区划，发展智慧农业气象服务，增强人工增雨和人工防雹作业能力，提高气象为农服务和防灾减灾能力", .require⟩
theorem cases_445e192f3103_18 : Cases norm_445e192f3103_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　各级人民政府应当将增加畜禽、蔬菜等重要农产品供给作为农业结构调整的优先方向，加强冬季蔬菜生产基地建设，严格落实“菜篮子”市长负责制和属地管理责任，保障重要农产品有效供给和质量安全。 -/
def norm_445e192f3103_20 : Norm := ⟨"各级人民政府", "将增加畜禽、蔬菜等重要农产品供给作为农业结构调整的优先方向，加强冬季蔬菜生产基地建设，严格落实“菜篮子”市长负责制和属地管理责任，保障重要农产品有效供给和质量安全", .require⟩
theorem cases_445e192f3103_20 : Cases norm_445e192f3103_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　各级人民政府应当以农民为主体，以农业农村优势特色资源为依托，开发农业多种功能，推动要素跨界配置和产业有机融合，延长产业链、提升价值链、完善利益链，支持制度、技术和商业模式创新，培育农村新产业、新业态、新模式，促进农村一二三产业融合发展。 -/
def norm_445e192f3103_21 : Norm := ⟨"各级人民政府", "以农民为主体，以农业农村优势特色资源为依托，开发农业多种功能，推动要素跨界配置和产业有机融合，延长产业链、提升价值链、完善利益链，支持制度、技术和商业模式创新，培育农村新产业、新业态、新模式，促进农村一二三产业融合发展", .require⟩
theorem cases_445e192f3103_21 : Cases norm_445e192f3103_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　各级人民政府应当坚持质量兴农、绿色兴农，深化农业供给侧结构性改革，推动品种培优、品质提升、品牌打造和标准化生产，构建现代农业生产体系、产业体系、经营体系，全面提高农业综合效益和竞争力。 -/
def norm_445e192f3103_22 : Norm := ⟨"各级人民政府", "坚持质量兴农、绿色兴农，深化农业供给侧结构性改革，推动品种培优、品质提升、品牌打造和标准化生产，构建现代农业生产体系、产业体系、经营体系，全面提高农业综合效益和竞争力", .require⟩
theorem cases_445e192f3103_22 : Cases norm_445e192f3103_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　各级人民政府应当实施畜牧业提升工程，培育畜禽优良品种，推进养殖标准化、规模化，建立粮草兼顾、农牧结合、生态循环的新型种养模式，提升动物疫病防控能力，加强畜禽产品质量安全体系建设，推动生猪、肉鸡、肉牛、肉羊等优势产业发展，打造优质安全绿色畜禽产品生产基地，推进畜牧业转型升级。 -/
def norm_445e192f3103_23 : Norm := ⟨"各级人民政府", "实施畜牧业提升工程，培育畜禽优良品种，推进养殖标准化、规模化，建立粮草兼顾、农牧结合、生态循环的新型种养模式，提升动物疫病防控能力，加强畜禽产品质量安全体系建设，推动生猪、肉鸡、肉牛、肉羊等优势产业发展，打造优质安全绿色畜禽产品生产基地，推进畜牧业转型升级", .require⟩
theorem cases_445e192f3103_23 : Cases norm_445e192f3103_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　各级人民政府应当培育乡村新型服务业，培育专业化社会化农业服务组织，支持供销、邮政、农民专业合作社、专业化社会化农业服务组织等开展农资供应、土地托管、代耕代种、统防统治、烘干收储等农业生产性服务业，推动建立全程覆盖、区域集成、配套完备的新型农业社会化服务体系。 -/
def norm_445e192f3103_26 : Norm := ⟨"各级人民政府", "培育乡村新型服务业，培育专业化社会化农业服务组织，支持供销、邮政、农民专业合作社、专业化社会化农业服务组织等开展农资供应、土地托管、代耕代种、统防统治、烘干收储等农业生产性服务业，推动建立全程覆盖、区域集成、配套完备的新型农业社会化服务体系", .require⟩
theorem cases_445e192f3103_26 : Cases norm_445e192f3103_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　各级人民政府应当依托乡村山水、田园、冰雪等资源和区位优势，发展休闲农业，推进乡村休闲旅游、餐饮民宿、农耕体验、文化传承、康养旅游、养老服务等产业发展。 -/
def norm_445e192f3103_27 : Norm := ⟨"各级人民政府", "依托乡村山水、田园、冰雪等资源和区位优势，发展休闲农业，推进乡村休闲旅游、餐饮民宿、农耕体验、文化传承、康养旅游、养老服务等产业发展", .require⟩
theorem cases_445e192f3103_27 : Cases norm_445e192f3103_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　各级人民政府应当加快建设农村电子商务示范基地，支持农产品专业市场发展网上交易，鼓励互联网企业建立产销衔接的农业服务平台，推动电商企业与新型农业经营主体和农产品加工、流通企业合作，建设适应乡村特点的快递物流服务体系。 -/
def norm_445e192f3103_28 : Norm := ⟨"各级人民政府", "加快建设农村电子商务示范基地，支持农产品专业市场发展网上交易，鼓励互联网企业建立产销衔接的农业服务平台，推动电商企业与新型农业经营主体和农产品加工、流通企业合作，建设适应乡村特点的快递物流服务体系", .require⟩
theorem cases_445e192f3103_28 : Cases norm_445e192f3103_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　县级以上人民政府应当依据县域产业基础和资源特色，加快发展县域特色产业，科学规划上下游产业有效衔接，推动县域产业向高新化、智能化、绿色化方向优化升级，建设一二三产业融合的特色产业小镇、产业集聚区和乡村工业园区，促进县域经济快速发展。 -/
def norm_445e192f3103_31 : Norm := ⟨"县级以上人民政府", "依据县域产业基础和资源特色，加快发展县域特色产业，科学规划上下游产业有效衔接，推动县域产业向高新化、智能化、绿色化方向优化升级，建设一二三产业融合的特色产业小镇、产业集聚区和乡村工业园区，促进县域经济快速发展", .require⟩
theorem cases_445e192f3103_31 : Cases norm_445e192f3103_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　县级以上人民政府应当支持特色农产品和高附加值农产品出口，推动建设境内外农业合作园区，引导企业和新型农业经营主体参与国际合作，拓展国际发展空间。 -/
def norm_445e192f3103_32 : Norm := ⟨"县级以上人民政府", "支持特色农产品和高附加值农产品出口，推动建设境内外农业合作园区，引导企业和新型农业经营主体参与国际合作，拓展国际发展空间", .require⟩
theorem cases_445e192f3103_32 : Cases norm_445e192f3103_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　县级以上人民政府应当根据区域实际，统筹农产品产地、集散地、销售地批发市场建设，完善农产品物流骨干网络和冷链物流体系，发展农超、农社、农企、农校等农商互联、产销对接的新型流通业态。 -/
def norm_445e192f3103_33 : Norm := ⟨"县级以上人民政府", "根据区域实际，统筹农产品产地、集散地、销售地批发市场建设，完善农产品物流骨干网络和冷链物流体系，发展农超、农社、农企、农校等农商互联、产销对接的新型流通业态", .require⟩
theorem cases_445e192f3103_33 : Cases norm_445e192f3103_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　各级人民政府应当提升农民专业合作社规范化水平，鼓励发展农民专业合作社联社，培育发展家庭农场，支持农业产业化龙头企业建立现代企业制度，鼓励工商资本投资适合产业化、规模化经营的农业项目。 -/
def norm_445e192f3103_34 : Norm := ⟨"各级人民政府", "提升农民专业合作社规范化水平，鼓励发展农民专业合作社联社，培育发展家庭农场，支持农业产业化龙头企业建立现代企业制度，鼓励工商资本投资适合产业化、规模化经营的农业项目", .require⟩
theorem cases_445e192f3103_34 : Cases norm_445e192f3103_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　各级人民政府应当积极拓宽农民增收渠道，促进农民收入持续增长。 -/
def norm_445e192f3103_36 : Norm := ⟨"各级人民政府", "积极拓宽农民增收渠道，促进农民收入持续增长", .require⟩
theorem cases_445e192f3103_36 : Cases norm_445e192f3103_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　县级以上人民政府应当将乡村人力资本开发放在首要位置，制定乡村人才专项规划，大力培养本土人才，引导城市人才下乡，推动专业人才服务乡村，促进农业农村人才队伍建设。 -/
def norm_445e192f3103_37 : Norm := ⟨"县级以上人民政府", "将乡村人力资本开发放在首要位置，制定乡村人才专项规划，大力培养本土人才，引导城市人才下乡，推动专业人才服务乡村，促进农业农村人才队伍建设", .require⟩
theorem cases_445e192f3103_37 : Cases norm_445e192f3103_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　各级人民政府应当加强对农村经营管理人才、电子商务人才、文化旅游人才等农村实用人才的培养，加强培训基地建设，培养农村实用人才带头人。 -/
def norm_445e192f3103_40 : Norm := ⟨"各级人民政府", "加强对农村经营管理人才、电子商务人才、文化旅游人才等农村实用人才的培养，加强培训基地建设，培养农村实用人才带头人", .require⟩
theorem cases_445e192f3103_40 : Cases norm_445e192f3103_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　各级人民政府应当培育、壮大乡村企业家队伍，采取专题培训、实践锻炼、学习交流等方式，完善乡村企业家培训体系，完善涉农企业人才激励机制，加强对乡村企业家合法权益的保护。 -/
def norm_445e192f3103_41 : Norm := ⟨"各级人民政府", "培育、壮大乡村企业家队伍，采取专题培训、实践锻炼、学习交流等方式，完善乡村企业家培训体系，完善涉农企业人才激励机制，加强对乡村企业家合法权益的保护", .require⟩
theorem cases_445e192f3103_41 : Cases norm_445e192f3103_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　各级人民政府应当开展乡村就业创业促进行动，建立有效激励机制，支持外出务工人员、高等学校和职业学校毕业生、退役军人、市场主体和留学回国人员等返乡下乡就业创业。 -/
def norm_445e192f3103_43 : Norm := ⟨"各级人民政府", "开展乡村就业创业促进行动，建立有效激励机制，支持外出务工人员、高等学校和职业学校毕业生、退役军人、市场主体和留学回国人员等返乡下乡就业创业", .require⟩
theorem cases_445e192f3103_43 : Cases norm_445e192f3103_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　县级以上人民政府应当建立城市教育、医疗、科技、文化等机关事业单位人员到乡村服务制度，建立农业专家、农业产业技术创新团队等技术力量下乡长效机制，并在职称评定、薪酬待遇等方面给予倾斜。 -/
def norm_445e192f3103_45 : Norm := ⟨"县级以上人民政府", "建立城市教育、医疗、科技、文化等机关事业单位人员到乡村服务制度，建立农业专家、农业产业技术创新团队等技术力量下乡长效机制，并在职称评定、薪酬待遇等方面给予倾斜", .require⟩
theorem cases_445e192f3103_45 : Cases norm_445e192f3103_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　各级人民政府应当健全乡村公共文化体育设施网络和服务运行机制，鼓励开展农民群众性文化体育、节日民俗活动，拓展乡村公共文化服务渠道，实现乡村公共文化服务全覆盖。 -/
def norm_445e192f3103_49 : Norm := ⟨"各级人民政府", "健全乡村公共文化体育设施网络和服务运行机制，鼓励开展农民群众性文化体育、节日民俗活动，拓展乡村公共文化服务渠道，实现乡村公共文化服务全覆盖", .require⟩
theorem cases_445e192f3103_49 : Cases norm_445e192f3103_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　县级以上人民政府应当采取措施保护农业文化遗产，开展农耕文化遗产普查，建立农耕文化保护档案和数据库，对农耕文化进行真实、全面和系统记录。 -/
def norm_445e192f3103_50 : Norm := ⟨"县级以上人民政府", "采取措施保护农业文化遗产，开展农耕文化遗产普查，建立农耕文化保护档案和数据库，对农耕文化进行真实、全面和系统记录", .require⟩
theorem cases_445e192f3103_50 : Cases norm_445e192f3103_50 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　各级人民政府应当推动乡村民俗文化开发，利用地方特色文化资源，实施特色文化产业发展工程，支持建立特色文化产业示范园区和基地，打造特色文化产业品牌，推动特色文化产业发展。 -/
def norm_445e192f3103_51 : Norm := ⟨"各级人民政府", "推动乡村民俗文化开发，利用地方特色文化资源，实施特色文化产业发展工程，支持建立特色文化产业示范园区和基地，打造特色文化产业品牌，推动特色文化产业发展", .require⟩
theorem cases_445e192f3103_51 : Cases norm_445e192f3103_51 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　各级人民政府应当坚持节约优先、保护优先、自然恢复为主的方针，统筹山水林田湖草沙系统治理，推行绿色生产生活方式，加强乡村生态环境保护，改善乡村人居环境，建设美丽宜居乡村。 -/
def norm_445e192f3103_52 : Norm := ⟨"各级人民政府", "坚持节约优先、保护优先、自然恢复为主的方针，统筹山水林田湖草沙系统治理，推行绿色生产生活方式，加强乡村生态环境保护，改善乡村人居环境，建设美丽宜居乡村", .require⟩
theorem cases_445e192f3103_52 : Cases norm_445e192f3103_52 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　各级人民政府应当实施农村土地综合整治，统筹开展农用地整理和低效建设用地整理以及历史遗留损毁土地复垦，优化土地利用格局。 -/
def norm_445e192f3103_53 : Norm := ⟨"各级人民政府", "实施农村土地综合整治，统筹开展农用地整理和低效建设用地整理以及历史遗留损毁土地复垦，优化土地利用格局", .require⟩
theorem cases_445e192f3103_53 : Cases norm_445e192f3103_53 .aligned .opposed := obligation _ _

/- 原文节选　第五十四条　各级人民政府应当采取措施加大农业面源污染防治力度，推进投入品减量化、生产清洁化、废弃物资源化、产业模式生态化，开展农业绿色发展行动，发展生态循环农业，实施有机肥替代化肥、病虫害绿色防控、畜禽粪污无害化处理和资源化利用、农作物秸秆综合利用、废旧农膜和包装废弃物回收处理。 -/
def norm_445e192f3103_54 : Norm := ⟨"各级人民政府", "采取措施加大农业面源污染防治力度，推进投入品减量化、生产清洁化、废弃物资源化、产业模式生态化，开展农业绿色发展行动，发展生态循环农业，实施有机肥替代化肥、病虫害绿色防控、畜禽粪污无害化处理和资源化利用、农作物秸秆综合利用、废旧农膜和包装废弃物回收处理", .require⟩
theorem cases_445e192f3103_54 : Cases norm_445e192f3103_54 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　县级以上人民政府有关部门应当指导农业生产经营主体科学使用农药、兽药、化肥、饲料添加剂等农业投入品，健全农业投入品可追溯体系，按照相关规定对农业投入品生产和使用实行严格管理。 -/
def norm_445e192f3103_55 : Norm := ⟨"县级以上人民政府有关部门", "指导农业生产经营主体科学使用农药、兽药、化肥、饲料添加剂等农业投入品，健全农业投入品可追溯体系，按照相关规定对农业投入品生产和使用实行严格管理", .require⟩
theorem cases_445e192f3103_55 : Cases norm_445e192f3103_55 .aligned .opposed := obligation _ _

/- 原文节选　第五十六条　各级人民政府应当加强乡村垃圾治理，推行垃圾源头减量、分类和资源化利用，建立符合乡村实际、方式多样的生活垃圾收运处置体系。 -/
def norm_445e192f3103_56 : Norm := ⟨"各级人民政府", "加强乡村垃圾治理，推行垃圾源头减量、分类和资源化利用，建立符合乡村实际、方式多样的生活垃圾收运处置体系", .require⟩
theorem cases_445e192f3103_56 : Cases norm_445e192f3103_56 .aligned .opposed := obligation _ _

/- 原文节选　第五十八条　县级以上人民政府应当建立工业和城镇污染向农业农村转移的防控机制，加强乡村环境监测和监督管理。 -/
def norm_445e192f3103_58 : Norm := ⟨"县级以上人民政府", "建立工业和城镇污染向农业农村转移的防控机制，加强乡村环境监测和监督管理", .require⟩
theorem cases_445e192f3103_58 : Cases norm_445e192f3103_58 .aligned .opposed := obligation _ _

/- 原文节选　第五十九条　各级人民政府应当健全耕地、草原、森林、湿地、河流湖泊保护和修复制度，持续推进荒漠化、石漠化、水土流失综合治理，改善乡村自然生态系统。 -/
def norm_445e192f3103_59 : Norm := ⟨"各级人民政府", "健全耕地、草原、森林、湿地、河流湖泊保护和修复制度，持续推进荒漠化、石漠化、水土流失综合治理，改善乡村自然生态系统", .require⟩
theorem cases_445e192f3103_59 : Cases norm_445e192f3103_59 .aligned .opposed := obligation _ _

/- 原文节选　第六十三条　县级人民政府应当健全村级议事协商制度，创新议事协商形式和活动载体，形成民事民议、民事民办、民事民管的基层协商格局。 -/
def norm_445e192f3103_63 : Norm := ⟨"县级人民政府", "健全村级议事协商制度，创新议事协商形式和活动载体，形成民事民议、民事民办、民事民管的基层协商格局", .require⟩
theorem cases_445e192f3103_63 : Cases norm_445e192f3103_63 .aligned .opposed := obligation _ _

/- 原文节选　第六十四条　各级人民政府应当建立健全乡村基层组织权力监督制度，开展群众监督、村务监督委员会监督、上级部门监督和会计核算监督、审计监督。 -/
def norm_445e192f3103_64 : Norm := ⟨"各级人民政府", "建立健全乡村基层组织权力监督制度，开展群众监督、村务监督委员会监督、上级部门监督和会计核算监督、审计监督", .require⟩
theorem cases_445e192f3103_64 : Cases norm_445e192f3103_64 .aligned .opposed := obligation _ _

/- 原文节选　第六十五条　各级人民政府应当健全乡村便民服务体系，整合优化公共服务和行政审批职责，推进乡村公共服务综合信息平台和网上服务站点建设，加快乡村综合服务设施覆盖，培育服务机构和服务类社会组织，完善服务运行机制，提高服务农业生产和农民生活的智能化、便民化水平。 -/
def norm_445e192f3103_65 : Norm := ⟨"各级人民政府", "健全乡村便民服务体系，整合优化公共服务和行政审批职责，推进乡村公共服务综合信息平台和网上服务站点建设，加快乡村综合服务设施覆盖，培育服务机构和服务类社会组织，完善服务运行机制，提高服务农业生产和农民生活的智能化、便民化水平", .require⟩
theorem cases_445e192f3103_65 : Cases norm_445e192f3103_65 .aligned .opposed := obligation _ _

/- 原文节选　第六十六条　各级人民政府应当健全农村集体经济组织资产登记、交易、监督等各项管理制度，支持和引导农村集体经济组织依法管理集体资产、合理开发集体资源、服务集体成员。 -/
def norm_445e192f3103_66 : Norm := ⟨"各级人民政府", "健全农村集体经济组织资产登记、交易、监督等各项管理制度，支持和引导农村集体经济组织依法管理集体资产、合理开发集体资源、服务集体成员", .require⟩
theorem cases_445e192f3103_66 : Cases norm_445e192f3103_66 .aligned .opposed := obligation _ _

/- 原文节选　第六十八条　各级人民政府应当推进平安乡村建设，健全农村社会治安防控和公共安全体系，加强农村警务、消防、安全生产工作，建立集维稳、综治、信访、法治、民生为一体的网格化服务管理模式。 -/
def norm_445e192f3103_68 : Norm := ⟨"各级人民政府", "推进平安乡村建设，健全农村社会治安防控和公共安全体系，加强农村警务、消防、安全生产工作，建立集维稳、综治、信访、法治、民生为一体的网格化服务管理模式", .require⟩
theorem cases_445e192f3103_68 : Cases norm_445e192f3103_68 .aligned .opposed := obligation _ _

/- 原文节选　第六十九条　各级人民政府应当协同推进乡村振兴战略和新型城镇化战略的实施，促进城乡要素自由流动、平等交换和公共资源合理配置，优化城乡产业发展、基础设施、公共服务设施等布局，逐步健全全面覆盖、普惠共享、城乡一体的基本公共服务体系，加快县域城乡融合发展。 -/
def norm_445e192f3103_69 : Norm := ⟨"各级人民政府", "协同推进乡村振兴战略和新型城镇化战略的实施，促进城乡要素自由流动、平等交换和公共资源合理配置，优化城乡产业发展、基础设施、公共服务设施等布局，逐步健全全面覆盖、普惠共享、城乡一体的基本公共服务体系，加快县域城乡融合发展", .require⟩
theorem cases_445e192f3103_69 : Cases norm_445e192f3103_69 .aligned .opposed := obligation _ _

/- 原文节选　第七十条　县级以上人民政府应当推进城乡道路以及垃圾污水处理、供水供电供气、物流、客运、信息通信、广播电视、消防、防灾减灾等公共基础设施和新型基础设施一体化规划、一体化建设投入、一体化管护，推动城乡基础设施互联互通，保障乡村发展能源需求和农村饮用水安全，满足农民生产生活需要。 -/
def norm_445e192f3103_70 : Norm := ⟨"县级以上人民政府", "推进城乡道路以及垃圾污水处理、供水供电供气、物流、客运、信息通信、广播电视、消防、防灾减灾等公共基础设施和新型基础设施一体化规划、一体化建设投入、一体化管护，推动城乡基础设施互联互通，保障乡村发展能源需求和农村饮用水安全，满足农民生产生活需要", .require⟩
theorem cases_445e192f3103_70 : Cases norm_445e192f3103_70 .aligned .opposed := obligation _ _

/- 原文节选　第七十一条　县级以上人民政府应当推进城乡教育一体化发展，完善“大学区”运行机制，探索义务教育教师“县管校聘”管理机制，实施农村学前教育行动计划，推进农村学校标准化和适度规模化建设，健全农村学生上下学交通安全保障体系。 -/
def norm_445e192f3103_71 : Norm := ⟨"县级以上人民政府", "推进城乡教育一体化发展，完善“大学区”运行机制，探索义务教育教师“县管校聘”管理机制，实施农村学前教育行动计划，推进农村学校标准化和适度规模化建设，健全农村学生上下学交通安全保障体系", .require⟩
theorem cases_445e192f3103_71 : Cases norm_445e192f3103_71 .aligned .opposed := obligation _ _

/- 原文节选　第七十二条　县级以上人民政府应当推进乡镇卫生院和村卫生室标准化建设，推进农村地区精神疾病、职业病和重大传染病防治，加快建立基层首诊、双向转诊、急慢分治、上下联动的分级诊疗模式。 -/
def norm_445e192f3103_72 : Norm := ⟨"县级以上人民政府", "推进乡镇卫生院和村卫生室标准化建设，推进农村地区精神疾病、职业病和重大传染病防治，加快建立基层首诊、双向转诊、急慢分治、上下联动的分级诊疗模式", .require⟩
theorem cases_445e192f3103_72 : Cases norm_445e192f3103_72 .aligned .opposed := obligation _ _

/- 原文节选　第七十三条　县级以上人民政府应当完善城乡养老保险衔接、流动就业人员医疗保障转移接续、省内异地就医直接结算、城乡统一大病保险等制度，持续提高乡村社会保障水平。 -/
def norm_445e192f3103_73 : Norm := ⟨"县级以上人民政府", "完善城乡养老保险衔接、流动就业人员医疗保障转移接续、省内异地就医直接结算、城乡统一大病保险等制度，持续提高乡村社会保障水平", .require⟩
theorem cases_445e192f3103_73 : Cases norm_445e192f3103_73 .aligned .opposed := obligation _ _

/- 原文节选　第七十四条　县级以上人民政府应当推动形成平等竞争、规范有序、城乡统一的人力资源市场，健全城乡均等的公共就业创业服务制度，落实城乡劳动者平等就业、同工同酬，依法保障农民工工资支付和社会保障权益。 -/
def norm_445e192f3103_74 : Norm := ⟨"县级以上人民政府", "推动形成平等竞争、规范有序、城乡统一的人力资源市场，健全城乡均等的公共就业创业服务制度，落实城乡劳动者平等就业、同工同酬，依法保障农民工工资支付和社会保障权益", .require⟩
theorem cases_445e192f3103_74 : Cases norm_445e192f3103_74 .aligned .opposed := obligation _ _

/- 原文节选　第七十五条　县级以上人民政府应当完善农业转移人口市民化制度，降低农业转移人口租房落户限制，保障常住人口享有基本公共服务，维护进城落户农民享有并依法自愿有偿转让土地承包权、宅基地使用权、集体收益分配权。 -/
def norm_445e192f3103_75 : Norm := ⟨"县级以上人民政府", "完善农业转移人口市民化制度，降低农业转移人口租房落户限制，保障常住人口享有基本公共服务，维护进城落户农民享有并依法自愿有偿转让土地承包权、宅基地使用权、集体收益分配权", .require⟩
theorem cases_445e192f3103_75 : Cases norm_445e192f3103_75 .aligned .opposed := obligation _ _

/- 原文节选　第七十七条　县级以上人民政府应当健全实施乡村振兴战略财政投入优先保障机制，加大力度向粮食生产、农业可持续发展、改善农村人居环境、完善农村基本公共服务等重点领域倾斜。 -/
def norm_445e192f3103_77 : Norm := ⟨"县级以上人民政府", "健全实施乡村振兴战略财政投入优先保障机制，加大力度向粮食生产、农业可持续发展、改善农村人居环境、完善农村基本公共服务等重点领域倾斜", .require⟩
theorem cases_445e192f3103_77 : Cases norm_445e192f3103_77 .aligned .opposed := obligation _ _

/- 原文节选　第七十九条　县级以上人民政府应当优化金融扶持措施，落实金融支农服务奖励、补贴、税收等优惠政策，鼓励金融机构和地方金融组织创新农村金融产品和服务模式，发展乡村普惠金融。 -/
def norm_445e192f3103_79 : Norm := ⟨"县级以上人民政府", "优化金融扶持措施，落实金融支农服务奖励、补贴、税收等优惠政策，鼓励金融机构和地方金融组织创新农村金融产品和服务模式，发展乡村普惠金融", .require⟩
theorem cases_445e192f3103_79 : Cases norm_445e192f3103_79 .aligned .opposed := obligation _ _

/- 原文节选　第八十条　省人民政府应当支持农业保险发展，健全农业保险大灾风险分散机制，开发适应新型农业经营主体需求的保险品种，将水稻、玉米制种纳入财政农业保险费补贴目录，适当提高赔付标准。 -/
def norm_445e192f3103_80 : Norm := ⟨"省人民政府", "支持农业保险发展，健全农业保险大灾风险分散机制，开发适应新型农业经营主体需求的保险品种，将水稻、玉米制种纳入财政农业保险费补贴目录，适当提高赔付标准", .require⟩
theorem cases_445e192f3103_80 : Cases norm_445e192f3103_80 .aligned .opposed := obligation _ _

/- 原文节选　第八十五条　县级以上人民政府应当向本级人民代表大会或者其常务委员会报告乡村振兴促进工作情况，并接受其监督。 -/
def norm_445e192f3103_85 : Norm := ⟨"县级以上人民政府", "向本级人民代表大会或者其常务委员会报告乡村振兴促进工作情况，并接受其监督", .require⟩
theorem cases_445e192f3103_85 : Cases norm_445e192f3103_85 .aligned .opposed := obligation _ _

/- 《吉林省乡镇和街道综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e81feafe11a0a
-/
/- 原文节选　第四条　县级以上人民政府应当加强对本行政区域乡镇和街道综合行政执法工作的领导，研究解决乡镇和街道综合行政执法工作中的重大问题。 -/
def norm_d04c90d55be5_4 : Norm := ⟨"县级以上人民政府", "加强对本行政区域乡镇和街道综合行政执法工作的领导，研究解决乡镇和街道综合行政执法工作中的重大问题", .require⟩
theorem cases_d04c90d55be5_4 : Cases norm_d04c90d55be5_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　省人民政府应当加强乡镇和街道综合行政执法信息化建设，整合各类信息资源，推动建立一体化的信息系统和综合指挥平台，提高综合行政执法数智化水平。 -/
def norm_d04c90d55be5_6 : Norm := ⟨"省人民政府", "加强乡镇和街道综合行政执法信息化建设，整合各类信息资源，推动建立一体化的信息系统和综合指挥平台，提高综合行政执法数智化水平", .require⟩
theorem cases_d04c90d55be5_6 : Cases norm_d04c90d55be5_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　各级人民政府应当因地制宜，综合运用传统与新媒体等方式，加强对乡镇和街道综合行政执法工作的宣传，营造良好的法治环境。 -/
def norm_d04c90d55be5_7 : Norm := ⟨"各级人民政府", "因地制宜，综合运用传统与新媒体等方式，加强对乡镇和街道综合行政执法工作的宣传，营造良好的法治环境", .require⟩
theorem cases_d04c90d55be5_7 : Cases norm_d04c90d55be5_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　省人民政府应当统筹推进乡镇和街道综合行政执法改革，依法将基层迫切需要并能够有效承接的县级人民政府部门的行政处罚权交由乡镇人民政府和街道办事处行使，并按照相对集中行使行政处罚权要求制定赋权指导目录。 -/
def norm_d04c90d55be5_9 : Norm := ⟨"省人民政府", "统筹推进乡镇和街道综合行政执法改革，依法将基层迫切需要并能够有效承接的县级人民政府部门的行政处罚权交由乡镇人民政府和街道办事处行使，并按照相对集中行使行政处罚权要求制定赋权指导目录", .require⟩
theorem cases_d04c90d55be5_9 : Cases norm_d04c90d55be5_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　设区的市级人民政府应当加强对本行政区域内乡镇和街道综合行政执法改革工作的统筹协调和督促指导。 -/
def norm_d04c90d55be5_11 : Norm := ⟨"设区的市级人民政府", "加强对本行政区域内乡镇和街道综合行政执法改革工作的统筹协调和督促指导", .require⟩
theorem cases_d04c90d55be5_11 : Cases norm_d04c90d55be5_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　省人民政府应当对赋权指导目录进行定期评估并动态调整，原则上每五年一次。 -/
def norm_d04c90d55be5_12 : Norm := ⟨"省人民政府", "对赋权指导目录进行定期评估并动态调整，原则上每五年一次", .require⟩
theorem cases_d04c90d55be5_12 : Cases norm_d04c90d55be5_12 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　县级人民政府应当建立健全行政执法协调衔接机制，完善信息共享、案件移送、联合执法以及业务指导等工作制度，实现违法线索共享、监管执法联动。 -/
def norm_d04c90d55be5_31 : Norm := ⟨"县级人民政府", "建立健全行政执法协调衔接机制，完善信息共享、案件移送、联合执法以及业务指导等工作制度，实现违法线索共享、监管执法联动", .require⟩
theorem cases_d04c90d55be5_31 : Cases norm_d04c90d55be5_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　县级人民政府应当根据本行政区域面积、人口规模、执法事项、案件数量等因素，制定行政执法保障标准，合理配置辖区内乡镇和街道行政执法资源和执法力量。 -/
def norm_d04c90d55be5_37 : Norm := ⟨"县级人民政府", "根据本行政区域面积、人口规模、执法事项、案件数量等因素，制定行政执法保障标准，合理配置辖区内乡镇和街道行政执法资源和执法力量", .require⟩
theorem cases_d04c90d55be5_37 : Cases norm_d04c90d55be5_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　县级人民政府应当统筹安排乡镇和街道综合行政执法经费，纳入同级财政预算。 -/
def norm_d04c90d55be5_40 : Norm := ⟨"县级人民政府", "统筹安排乡镇和街道综合行政执法经费，纳入同级财政预算", .require⟩
theorem cases_d04c90d55be5_40 : Cases norm_d04c90d55be5_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　省人民政府司法行政部门和有关部门应当按照职业化、专业化、规范化的高素质行政执法队伍建设要求，将乡镇和街道行政执法人员的能力素质建设纳入行政执法队伍建设体系，编制行政执法人员培训工作规划和培训教材，切实提高行政执法能力。 -/
def norm_d04c90d55be5_42 : Norm := ⟨"省人民政府司法行政部门和有关部门", "按照职业化、专业化、规范化的高素质行政执法队伍建设要求，将乡镇和街道行政执法人员的能力素质建设纳入行政执法队伍建设体系，编制行政执法人员培训工作规划和培训教材，切实提高行政执法能力", .require⟩
theorem cases_d04c90d55be5_42 : Cases norm_d04c90d55be5_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　县级人民政府司法行政部门应当加强对乡镇和街道综合行政执法工作的日常监督、重点监督和专项监督。 -/
def norm_d04c90d55be5_45 : Norm := ⟨"县级人民政府司法行政部门", "加强对乡镇和街道综合行政执法工作的日常监督、重点监督和专项监督", .require⟩
theorem cases_d04c90d55be5_45 : Cases norm_d04c90d55be5_45 .aligned .opposed := obligation _ _

end LocalLaw.Duty
