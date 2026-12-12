import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《辽宁省兽医管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ca30f1be1
-/
/- 原文节选　第六条　兽医执业单位必须建立、健全兽医劳动安全卫生制度，依法参加社会保险。 -/
def norm_dd716b4fb974_6 : Norm := ⟨"兽医执业单位", "建立、健全兽医劳动安全卫生制度，依法参加社会保险", .require⟩
theorem cases_dd716b4fb974_6 : Cases norm_dd716b4fb974_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县以上畜牧兽医行政主管部门应当制定有关兽医业务继续教育规划和年度培训计划，并组织实施。 -/
def norm_dd716b4fb974_25 : Norm := ⟨"县以上畜牧兽医行政主管部门", "制定有关兽医业务继续教育规划和年度培训计划，并组织实施", .require⟩
theorem cases_dd716b4fb974_25 : Cases norm_dd716b4fb974_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　县以上畜牧兽医行政主管部门应当对兽医进行年度考核。 -/
def norm_dd716b4fb974_26 : Norm := ⟨"县以上畜牧兽医行政主管部门", "对兽医进行年度考核", .require⟩
theorem cases_dd716b4fb974_26 : Cases norm_dd716b4fb974_26 .aligned .opposed := obligation _ _

/- 《辽宁省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853ff42138b
-/
/- 原文节选　第三条　县级以上人民政府应当遵循因地制宜、经济有效、保障安全、保护环境的原则，加强市场监管、公共服务，促进农业机械化发展。 -/
def norm_fe950581c609_3 : Norm := ⟨"县级以上人民政府", "遵循因地制宜、经济有效、保障安全、保护环境的原则，加强市场监管、公共服务，促进农业机械化发展", .require⟩
theorem cases_fe950581c609_3 : Cases norm_fe950581c609_3 .aligned .opposed := obligation _ _

/- 原文节选　第四条　县级以上人民政府应当把推进农业机械化纳入国民经济和社会发展规划，落实国家规定的优惠政策及扶持措施，不断增加对农业机械化的资金投入，逐年提高农业机械化财政专项资金。 -/
def norm_fe950581c609_4 : Norm := ⟨"县级以上人民政府", "把推进农业机械化纳入国民经济和社会发展规划，落实国家规定的优惠政策及扶持措施，不断增加对农业机械化的资金投入，逐年提高农业机械化财政专项资金", .require⟩
theorem cases_fe950581c609_4 : Cases norm_fe950581c609_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　县级以上人民政府应当发挥市场机制作用，通过财政支持、税收优惠政策和金融扶持等措施，鼓励省内外组织和个人采取独资、合资、合伙、股份制等投资方式，从事农业机械科研、生产、销售和维修等各项服务事业。 -/
def norm_fe950581c609_5 : Norm := ⟨"县级以上人民政府", "发挥市场机制作用，通过财政支持、税收优惠政策和金融扶持等措施，鼓励省内外组织和个人采取独资、合资、合伙、股份制等投资方式，从事农业机械科研、生产、销售和维修等各项服务事业", .require⟩
theorem cases_fe950581c609_5 : Cases norm_fe950581c609_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级以上人民政府应当按照国务院有关农业机械的农业生产作业用燃油财政补贴具体办法，实施农业生产作业用燃油财政补贴。 -/
def norm_fe950581c609_7 : Norm := ⟨"县级以上人民政府", "按照国务院有关农业机械的农业生产作业用燃油财政补贴具体办法，实施农业生产作业用燃油财政补贴", .require⟩
theorem cases_fe950581c609_7 : Cases norm_fe950581c609_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上人民政府应当把农村机耕道路等农业机械化基础设施建设和维护纳入地方年度基础设施计划项目，不断提高农业机械化基础设施水平。 -/
def norm_fe950581c609_8 : Norm := ⟨"县级以上人民政府", "把农村机耕道路等农业机械化基础设施建设和维护纳入地方年度基础设施计划项目，不断提高农业机械化基础设施水平", .require⟩
theorem cases_fe950581c609_8 : Cases norm_fe950581c609_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　省人民政府应当根据农业发展规划和农业生产需要，组织制定本省农业机械化科研开发项目计划。 -/
def norm_fe950581c609_9 : Norm := ⟨"省人民政府", "根据农业发展规划和农业生产需要，组织制定本省农业机械化科研开发项目计划", .require⟩
theorem cases_fe950581c609_9 : Cases norm_fe950581c609_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县级以上人民政府应当鼓励农业生产经营者共同使用、合作经营农业机械，积极培育和发展农业机械大户、农业机械专业服务组织，开拓农业机械销售、维修和作业等服务市场，推进农业机械服务市场化、产业化，逐步形成以市场为导向，示范、推广、服务相结合的农业机械服务机制。 -/
def norm_fe950581c609_11 : Norm := ⟨"县级以上人民政府", "鼓励农业生产经营者共同使用、合作经营农业机械，积极培育和发展农业机械大户、农业机械专业服务组织，开拓农业机械销售、维修和作业等服务市场，推进农业机械服务市场化、产业化，逐步形成以市场为导向，示范、推广、服务相结合的农业机械服务机制", .require⟩
theorem cases_fe950581c609_11 : Cases norm_fe950581c609_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　各级人民政府应当建立农业机械化信息网络，免费提供农业机械产品供求、服务市场需求、新产品及新技术推广、科研成果转化以及农业机械化管理等信息服务。 -/
def norm_fe950581c609_13 : Norm := ⟨"各级人民政府", "建立农业机械化信息网络，免费提供农业机械产品供求、服务市场需求、新产品及新技术推广、科研成果转化以及农业机械化管理等信息服务", .require⟩
theorem cases_fe950581c609_13 : Cases norm_fe950581c609_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　县级以上人民政府应当结合本地区农业生产发展需要，有计划地组织建立农业机械化试验示范基地，及时推广先进适用的新机具、新技术。 -/
def norm_fe950581c609_14 : Norm := ⟨"县级以上人民政府", "结合本地区农业生产发展需要，有计划地组织建立农业机械化试验示范基地，及时推广先进适用的新机具、新技术", .require⟩
theorem cases_fe950581c609_14 : Cases norm_fe950581c609_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　各级人民政府应当加强以政府推广为主导的公益性农业机械化技术推广服务体系建设。 -/
def norm_fe950581c609_15 : Norm := ⟨"各级人民政府", "加强以政府推广为主导的公益性农业机械化技术推广服务体系建设", .require⟩
theorem cases_fe950581c609_15 : Cases norm_fe950581c609_15 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　省农业机械化行政主管部门应当会同省财政和经济综合宏观调控部门，结合本省实际，确定、公布省人民政府支持推广的先进适用的农业机械产品目录，并定期调整。 -/
def norm_fe950581c609_18 : Norm := ⟨"省农业机械化行政主管部门", "会同省财政和经济综合宏观调控部门，结合本省实际，确定、公布省人民政府支持推广的先进适用的农业机械产品目录，并定期调整", .require⟩
theorem cases_fe950581c609_18 : Cases norm_fe950581c609_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县级以上人民政府应当建立和完善农业机械岗位培训制度，加强职业技能教育，提高农业机械从业人员应用技术水平。 -/
def norm_fe950581c609_19 : Norm := ⟨"县级以上人民政府", "建立和完善农业机械岗位培训制度，加强职业技能教育，提高农业机械从业人员应用技术水平", .require⟩
theorem cases_fe950581c609_19 : Cases norm_fe950581c609_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　县级以上农业机械化行政主管部门应当公布监督信箱、电话，受理群众对农业机械产品质量、维修质量、有偿作业质量的举报和投诉，并依法处理。 -/
def norm_fe950581c609_27 : Norm := ⟨"县级以上农业机械化行政主管部门", "公布监督信箱、电话，受理群众对农业机械产品质量、维修质量、有偿作业质量的举报和投诉，并依法处理", .require⟩
theorem cases_fe950581c609_27 : Cases norm_fe950581c609_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　县级以上人民政府应当加强对农业机械安全生产工作的领导，支持、督促农业机械化行政主管部门开展农业机械安全生产监督管理工作，建立健全农业机械安全生产规章制度，依法履行农业机械安全生产监督管理职责。 -/
def norm_fe950581c609_28 : Norm := ⟨"县级以上人民政府", "加强对农业机械安全生产工作的领导，支持、督促农业机械化行政主管部门开展农业机械安全生产监督管理工作，建立健全农业机械安全生产规章制度，依法履行农业机械安全生产监督管理职责", .require⟩
theorem cases_fe950581c609_28 : Cases norm_fe950581c609_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　县级以上农业机械化行政主管部门应当按照安全生产、预防为主的方针，建立健全农业机械安全生产责任制，加强安全使用管理，普及安全使用宣传、教育，加强对安全技术检验、驾驶员培训、考试等监管工作。 -/
def norm_fe950581c609_29 : Norm := ⟨"县级以上农业机械化行政主管部门", "按照安全生产、预防为主的方针，建立健全农业机械安全生产责任制，加强安全使用管理，普及安全使用宣传、教育，加强对安全技术检验、驾驶员培训、考试等监管工作", .require⟩
theorem cases_fe950581c609_29 : Cases norm_fe950581c609_29 .aligned .opposed := obligation _ _

/- 《辽宁省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b3783427d1b53
-/
/- 原文节选　第四条　省人民政府应当根据乡村振兴战略和现代农业发展的需要，制定农作物种业发展规划并组织实施。 -/
def norm_84f422e01734_4 : Norm := ⟨"省人民政府", "根据乡村振兴战略和现代农业发展的需要，制定农作物种业发展规划并组织实施", .require⟩
theorem cases_84f422e01734_4 : Cases norm_84f422e01734_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　任何单位和个人不得侵占和破坏农作物种质资源。 -/
def norm_84f422e01734_7 : Norm := ⟨"任何单位和个人", "侵占和破坏农作物种质资源", .forbid⟩
theorem cases_84f422e01734_7 : Cases norm_84f422e01734_7 .opposed .aligned := prohibition _ _

/- 原文节选　第八条　省农业农村主管部门应当按照国家有关规定开展农作物种质资源的普查、收集、整理、鉴定、登记、保存、交流和利用，建立健全农作物种质资源档案，确定并定期公布本省可供利用的农作物种质资源目录。 -/
def norm_84f422e01734_8 : Norm := ⟨"省农业农村主管部门", "按照国家有关规定开展农作物种质资源的普查、收集、整理、鉴定、登记、保存、交流和利用，建立健全农作物种质资源档案，确定并定期公布本省可供利用的农作物种质资源目录", .require⟩
theorem cases_84f422e01734_8 : Cases norm_84f422e01734_8 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　省农作物品种审定委员会应当在申请者提供的省级审定品种的试验种子中留取标准样品，交省农作物种质资源库保存。 -/
def norm_84f422e01734_15 : Norm := ⟨"省农作物品种审定委员会", "在申请者提供的省级审定品种的试验种子中留取标准样品，交省农作物种质资源库保存", .require⟩
theorem cases_84f422e01734_15 : Cases norm_84f422e01734_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　农业农村主管部门应当制定农作物品种推广计划，建立新品种展示示范基地，组织科研机构、种子企业等进行新品种展示，加快新品种的推广应用。 -/
def norm_84f422e01734_20 : Norm := ⟨"农业农村主管部门", "制定农作物品种推广计划，建立新品种展示示范基地，组织科研机构、种子企业等进行新品种展示，加快新品种的推广应用", .require⟩
theorem cases_84f422e01734_20 : Cases norm_84f422e01734_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　种子生产经营者应当建立和保存包括种子品种、来源、产地、质量、数量、销售去向、销售日期和有关责任人员等内容的生产经营档案，并向购种者出具发票等购种凭证，保证可追溯。 -/
def norm_84f422e01734_22 : Norm := ⟨"种子生产经营者", "建立和保存包括种子品种、来源、产地、质量、数量、销售去向、销售日期和有关责任人员等内容的生产经营档案，并向购种者出具发票等购种凭证，保证可追溯", .require⟩
theorem cases_84f422e01734_22 : Cases norm_84f422e01734_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　农业农村主管部门应当加强对种子质量的监督检查，打击生产经营假、劣种子等违法行为，保障农业用种安全。 -/
def norm_84f422e01734_26 : Norm := ⟨"农业农村主管部门", "加强对种子质量的监督检查，打击生产经营假、劣种子等违法行为，保障农业用种安全", .require⟩
theorem cases_84f422e01734_26 : Cases norm_84f422e01734_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　农业农村主管部门应当建立健全投诉和举报制度，公开受理投诉和举报的方式，对受理的投诉和举报及时调查处理。 -/
def norm_84f422e01734_27 : Norm := ⟨"农业农村主管部门", "建立健全投诉和举报制度，公开受理投诉和举报的方式，对受理的投诉和举报及时调查处理", .require⟩
theorem cases_84f422e01734_27 : Cases norm_84f422e01734_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　农业农村主管部门应当加强种子领域信用制度建设，建立种子生产经营者信用记录，并依法纳入信用信息共享平台，完善守信激励和失信惩戒机制。 -/
def norm_84f422e01734_30 : Norm := ⟨"农业农村主管部门", "加强种子领域信用制度建设，建立种子生产经营者信用记录，并依法纳入信用信息共享平台，完善守信激励和失信惩戒机制", .require⟩
theorem cases_84f422e01734_30 : Cases norm_84f422e01734_30 .aligned .opposed := obligation _ _

/- 《辽宁省动物防疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0b0003072
-/
/- 原文节选　第六条　县以上人民政府应当支持保险机构开展养殖业保险业务，鼓励饲养动物的单位和个人参加养殖业保险。 -/
def norm_5f807ff1a5ba_6 : Norm := ⟨"县以上人民政府", "支持保险机构开展养殖业保险业务，鼓励饲养动物的单位和个人参加养殖业保险", .require⟩
theorem cases_5f807ff1a5ba_6 : Cases norm_5f807ff1a5ba_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　省兽医主管部门应当做好强制免疫疫苗的采购。 -/
def norm_5f807ff1a5ba_7 : Norm := ⟨"省兽医主管部门", "做好强制免疫疫苗的采购", .require⟩
theorem cases_5f807ff1a5ba_7 : Cases norm_5f807ff1a5ba_7 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　省兽医主管部门应当根据国家动物疫情管理制度，统一管理本省的动物疫情信息，并根据国务院兽医主管部门授权，公布本省的动物疫情。 -/
def norm_5f807ff1a5ba_12 : Norm := ⟨"省兽医主管部门", "根据国家动物疫情管理制度，统一管理本省的动物疫情信息，并根据国务院兽医主管部门授权，公布本省的动物疫情", .require⟩
theorem cases_5f807ff1a5ba_12 : Cases norm_5f807ff1a5ba_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县以上人民政府应当加强动物疫情的应急管理，制定和完善动物疫情应急专项预案，成立应急预备队，并定期进行技术培训和应急演练。 -/
def norm_5f807ff1a5ba_13 : Norm := ⟨"县以上人民政府", "加强动物疫情的应急管理，制定和完善动物疫情应急专项预案，成立应急预备队，并定期进行技术培训和应急演练", .require⟩
theorem cases_5f807ff1a5ba_13 : Cases norm_5f807ff1a5ba_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县以上人民政府应当配备与动物检疫监督管理工作相适应的官方兽医。 -/
def norm_5f807ff1a5ba_15 : Norm := ⟨"县以上人民政府", "配备与动物检疫监督管理工作相适应的官方兽医", .require⟩
theorem cases_5f807ff1a5ba_15 : Cases norm_5f807ff1a5ba_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县以上人民政府应当制定病死动物和病害动物产品无害化处理公共设施建设规划，组织建设无害化处理设施，配备必要的运输工具，确定运营单位及其相关责任，建立无害化处理补贴机制。 -/
def norm_5f807ff1a5ba_23 : Norm := ⟨"县以上人民政府", "制定病死动物和病害动物产品无害化处理公共设施建设规划，组织建设无害化处理设施，配备必要的运输工具，确定运营单位及其相关责任，建立无害化处理补贴机制", .require⟩
theorem cases_5f807ff1a5ba_23 : Cases norm_5f807ff1a5ba_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　动物卫生监督机构应当加强动物卫生证章标志、标识的管理，完善信息采集传输、数据分析处理相关设施，强化动物卫生监督信息化建设，实施动物疫病可追溯管理。 -/
def norm_5f807ff1a5ba_28 : Norm := ⟨"动物卫生监督机构", "加强动物卫生证章标志、标识的管理，完善信息采集传输、数据分析处理相关设施，强化动物卫生监督信息化建设，实施动物疫病可追溯管理", .require⟩
theorem cases_5f807ff1a5ba_28 : Cases norm_5f807ff1a5ba_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　省人民政府应当根据动物防疫工作的需要，在本省重点机场、港口及省界间主要交通要道、高速公路设立动物卫生监督检查站和省外动物、动物产品进入本省的指定通道，并向社会公布。 -/
def norm_5f807ff1a5ba_30 : Norm := ⟨"省人民政府", "根据动物防疫工作的需要，在本省重点机场、港口及省界间主要交通要道、高速公路设立动物卫生监督检查站和省外动物、动物产品进入本省的指定通道，并向社会公布", .require⟩
theorem cases_5f807ff1a5ba_30 : Cases norm_5f807ff1a5ba_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　县以上兽医主管部门应当建立养殖、屠宰企业信用档案，将企业和个人信用情况通报信用主管部门，将引发重大动物疫情或者造成重大社会影响的企业和个人纳入不良信用记录，实现与省级信用数据交换平台信息共享，并通过新闻媒体向社会公布重大或者典型的动物防疫违法案件相关信息。 -/
def norm_5f807ff1a5ba_32 : Norm := ⟨"县以上兽医主管部门", "建立养殖、屠宰企业信用档案，将企业和个人信用情况通报信用主管部门，将引发重大动物疫情或者造成重大社会影响的企业和个人纳入不良信用记录，实现与省级信用数据交换平台信息共享，并通过新闻媒体向社会公布重大或者典型的动物防疫违法案件相关信息", .require⟩
theorem cases_5f807ff1a5ba_32 : Cases norm_5f807ff1a5ba_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　县以上人民政府应当建立科学合理的动物防疫工作财政保障机制，将动物防疫基础设施建设，动物疫病的免疫、监测，动物、动物产品的检疫、监督，病害动物及其产品无害化处理等经费纳入各级财政预算。 -/
def norm_5f807ff1a5ba_33 : Norm := ⟨"县以上人民政府", "建立科学合理的动物防疫工作财政保障机制，将动物防疫基础设施建设，动物疫病的免疫、监测，动物、动物产品的检疫、监督，病害动物及其产品无害化处理等经费纳入各级财政预算", .require⟩
theorem cases_5f807ff1a5ba_33 : Cases norm_5f807ff1a5ba_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　县以上人民政府及有关部门应当建立健全重大动物疫情应急物资储备制度，做好预防、控制和扑灭动物疫病所需物资和设备的储备工作。 -/
def norm_5f807ff1a5ba_34 : Norm := ⟨"县以上人民政府及有关部门", "建立健全重大动物疫情应急物资储备制度，做好预防、控制和扑灭动物疫病所需物资和设备的储备工作", .require⟩
theorem cases_5f807ff1a5ba_34 : Cases norm_5f807ff1a5ba_34 .aligned .opposed := obligation _ _

/- 《辽宁省劳动监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866c70f258d
-/
/- 原文节选　第四条　各级人民政府应当将劳动监察所需经费纳入本级财政预算。 -/
def norm_507fe8d4dca0_4 : Norm := ⟨"各级人民政府", "将劳动监察所需经费纳入本级财政预算", .require⟩
theorem cases_507fe8d4dca0_4 : Cases norm_507fe8d4dca0_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　劳动保障行政部门应当按照本条例的规定进行劳动监察。 -/
def norm_507fe8d4dca0_5 : Norm := ⟨"劳动保障行政部门", "按照本条例的规定进行劳动监察", .require⟩
theorem cases_507fe8d4dca0_5 : Cases norm_507fe8d4dca0_5 .aligned .opposed := obligation _ _

/- 《辽宁省医疗废物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c305b3d6028e3
-/
/- 原文节选　第五条　市人民政府应当制定集中处置设施建设方案，采取公开招标的方式确定医疗废物集中处置单位，由医疗废物集中处置单位按照国家有关标准和规范要求建设集中处置设施。 -/
def norm_fe19e983ddc7_5 : Norm := ⟨"市人民政府", "制定集中处置设施建设方案，采取公开招标的方式确定医疗废物集中处置单位，由医疗废物集中处置单位按照国家有关标准和规范要求建设集中处置设施", .require⟩
theorem cases_fe19e983ddc7_5 : Cases norm_fe19e983ddc7_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　市人民政府应当组织对现有集中处置设施进行能力评估，对于设备老化、工艺落后、处置能力不足的集中处置设施，及时组织改建、扩建，并积极推进医疗废物集中处置设施应急备用能力建设。 -/
def norm_fe19e983ddc7_6 : Norm := ⟨"市人民政府", "组织对现有集中处置设施进行能力评估，对于设备老化、工艺落后、处置能力不足的集中处置设施，及时组织改建、扩建，并积极推进医疗废物集中处置设施应急备用能力建设", .require⟩
theorem cases_fe19e983ddc7_6 : Cases norm_fe19e983ddc7_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　医疗卫生机构和医疗废物集中处置单位应当依法对医疗废物进行登记，并按照所在地卫生健康和生态环境主管部门的要求提供相关资料。 -/
def norm_fe19e983ddc7_7 : Norm := ⟨"医疗卫生机构和医疗废物集中处置单位", "依法对医疗废物进行登记，并按照所在地卫生健康和生态环境主管部门的要求提供相关资料", .require⟩
theorem cases_fe19e983ddc7_7 : Cases norm_fe19e983ddc7_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　医疗卫生机构应当按照就近集中处置的原则向医疗废物集中处置单位移交医疗废物，并及时签订集中处置合同，明确双方的权利和义务。 -/
def norm_fe19e983ddc7_9 : Norm := ⟨"医疗卫生机构", "按照就近集中处置的原则向医疗废物集中处置单位移交医疗废物，并及时签订集中处置合同，明确双方的权利和义务", .require⟩
theorem cases_fe19e983ddc7_9 : Cases norm_fe19e983ddc7_9 .aligned .opposed := obligation _ _

/- 《辽宁省县级人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75de75fd78ec
-/
/- 原文节选　第十条　街道办事处和县级其他国家机关派驻街道工作机构应当加强与街道人大工委的联系，通报有关工作情况。 -/
def norm_d6cbd0c27456_10 : Norm := ⟨"街道办事处和县级其他国家机关派驻街道工作机构", "加强与街道人大工委的联系，通报有关工作情况", .require⟩
theorem cases_d6cbd0c27456_10 : Cases norm_d6cbd0c27456_10 .aligned .opposed := obligation _ _

/- 《辽宁省反走私综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fee4854019
-/
/- 原文节选　第十条　反走私综合治理工作机构应当协调海关、海警、公安、工商、食品药品监督等行政管理部门，分析预测走私动态，并制定同级人民政府反走私综合治理应急预案，经同级人民政府批准后报上级人民政府备案。 -/
def norm_cbac84cf4eac_10 : Norm := ⟨"反走私综合治理工作机构", "协调海关、海警、公安、工商、食品药品监督等行政管理部门，分析预测走私动态，并制定同级人民政府反走私综合治理应急预案，经同级人民政府批准后报上级人民政府备案", .require⟩
theorem cases_cbac84cf4eac_10 : Cases norm_cbac84cf4eac_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　反走私综合治理工作机构应当建立反走私信息通报制度，实现部门间信息共享。 -/
def norm_cbac84cf4eac_11 : Norm := ⟨"反走私综合治理工作机构", "建立反走私信息通报制度，实现部门间信息共享", .require⟩
theorem cases_cbac84cf4eac_11 : Cases norm_cbac84cf4eac_11 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　反走私综合治理工作机构应当组织协调海关、海警、公安、工商、食品药品监督等行政管理部门，对走私高发区域、重点渠道、热点商品，开展反走私联合执法和专项执法。 -/
def norm_cbac84cf4eac_14 : Norm := ⟨"反走私综合治理工作机构", "组织协调海关、海警、公安、工商、食品药品监督等行政管理部门，对走私高发区域、重点渠道、热点商品，开展反走私联合执法和专项执法", .require⟩
theorem cases_cbac84cf4eac_14 : Cases norm_cbac84cf4eac_14 .aligned .opposed := obligation _ _

/- 《辽宁省古生物化石保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0adb1b508bd
-/
/- 原文节选　第五条　化石产地的县级以上人民政府应当将化石保护规划纳入本地区国民经济和社会发展规划。 -/
def norm_936531c486b1_5 : Norm := ⟨"化石产地的县级以上人民政府", "将化石保护规划纳入本地区国民经济和社会发展规划", .require⟩
theorem cases_936531c486b1_5 : Cases norm_936531c486b1_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　省国土资源行政管理部门应当会同文化、科技、环保等部门，根据全国化石保护规划编制我省化石保护规划，并监督实施。 -/
def norm_936531c486b1_6 : Norm := ⟨"省国土资源行政管理部门", "会同文化、科技、环保等部门，根据全国化石保护规划编制我省化石保护规划，并监督实施", .require⟩
theorem cases_936531c486b1_6 : Cases norm_936531c486b1_6 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　采掘单位必须按照经专家评审的采掘方案进行采掘，并遵守操作规程，保护环境，防止破坏化石和化石产地。 -/
def norm_936531c486b1_14 : Norm := ⟨"采掘单位", "按照经专家评审的采掘方案进行采掘，并遵守操作规程，保护环境，防止破坏化石和化石产地", .require⟩
theorem cases_936531c486b1_14 : Cases norm_936531c486b1_14 .aligned .opposed := obligation _ _

/- 《辽宁省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882a0b3301755
-/
/- 原文节选　第九条　司法鉴定行业协会应当建立健全行业自律监督机制，发挥对会员的行为引导、诚信约束、教育培训、权益维护作用，促进鉴定机构和鉴定人提升执业能力、鉴定质量和规范化服务水平。 -/
def norm_bd4bf52e716e_9 : Norm := ⟨"司法鉴定行业协会", "建立健全行业自律监督机制，发挥对会员的行为引导、诚信约束、教育培训、权益维护作用，促进鉴定机构和鉴定人提升执业能力、鉴定质量和规范化服务水平", .require⟩
theorem cases_bd4bf52e716e_9 : Cases norm_bd4bf52e716e_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　鉴定机构应当在依法登记的业务范围内执业，受理委托不受地域限制。 -/
def norm_bd4bf52e716e_20 : Norm := ⟨"鉴定机构", "在依法登记的业务范围内执业，受理委托不受地域限制", .require⟩
theorem cases_bd4bf52e716e_20 : Cases norm_bd4bf52e716e_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　鉴定机构应当对委托鉴定事项、鉴定材料等进行审查。 -/
def norm_bd4bf52e716e_24 : Norm := ⟨"鉴定机构", "对委托鉴定事项、鉴定材料等进行审查", .require⟩
theorem cases_bd4bf52e716e_24 : Cases norm_bd4bf52e716e_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　省司法行政部门应当依法按年度编制鉴定机构、鉴定人名册并予以公告，建立名册动态监管与监督抽查相结合的监管制度。 -/
def norm_bd4bf52e716e_38 : Norm := ⟨"省司法行政部门", "依法按年度编制鉴定机构、鉴定人名册并予以公告，建立名册动态监管与监督抽查相结合的监管制度", .require⟩
theorem cases_bd4bf52e716e_38 : Cases norm_bd4bf52e716e_38 .aligned .opposed := obligation _ _

/- 《辽宁省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193255aafa76d97
-/
/- 原文节选　第二十四条　法制工作机构应当每年向本级人民代表大会常务委员会报告规范性文件备案审查工作情况，由常务委员会会议审议。 -/
def norm_21c4442da8a2_24 : Norm := ⟨"法制工作机构", "每年向本级人民代表大会常务委员会报告规范性文件备案审查工作情况，由常务委员会会议审议", .require⟩
theorem cases_21c4442da8a2_24 : Cases norm_21c4442da8a2_24 .aligned .opposed := obligation _ _

/- 《辽宁省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019325530cb6751c
-/
/- 原文节选　第七条　单位和个人应当提高生态环境保护意识，履行生态环境保护义务，减少固体废物产生。 -/
def norm_4ccffeecb6d9_7 : Norm := ⟨"单位和个人", "提高生态环境保护意识，履行生态环境保护义务，减少固体废物产生", .require⟩
theorem cases_4ccffeecb6d9_7 : Cases norm_4ccffeecb6d9_7 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　省生态环境主管部门应当会同工业和信息化、住房城乡建设、农业农村、交通运输等部门，建立健全固体废物信息化监管机制，推动固体废物产生、收集、贮存、转移、利用、处置等全过程监督管理。 -/
def norm_4ccffeecb6d9_12 : Norm := ⟨"省生态环境主管部门", "会同工业和信息化、住房城乡建设、农业农村、交通运输等部门，建立健全固体废物信息化监管机制，推动固体废物产生、收集、贮存、转移、利用、处置等全过程监督管理", .require⟩
theorem cases_4ccffeecb6d9_12 : Cases norm_4ccffeecb6d9_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市生态环境主管部门应当会同住房城乡建设、农业农村等主管部门，定期向社会发布固体废物的种类、产生量、处置能力、利用处置状况等信息。 -/
def norm_4ccffeecb6d9_14 : Norm := ⟨"市生态环境主管部门", "会同住房城乡建设、农业农村等主管部门，定期向社会发布固体废物的种类、产生量、处置能力、利用处置状况等信息", .require⟩
theorem cases_4ccffeecb6d9_14 : Cases norm_4ccffeecb6d9_14 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　生态环境主管部门应当会同发展改革、工业和信息化等主管部门，按照国家防治工业固体废物污染环境技术政策，组织推广先进的防治工业固体废物污染环境的生产工艺和设备。 -/
def norm_4ccffeecb6d9_18 : Norm := ⟨"生态环境主管部门", "会同发展改革、工业和信息化等主管部门，按照国家防治工业固体废物污染环境技术政策，组织推广先进的防治工业固体废物污染环境的生产工艺和设备", .require⟩
theorem cases_4ccffeecb6d9_18 : Cases norm_4ccffeecb6d9_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　工业和信息化主管部门应当会同有关部门，按照国家工业固体废物综合利用技术、工艺、设备和产品导向目录，推动工业企业采用先进生产工艺和设备，组织开展工业固体废物资源综合利用评价，推动工业固体废物综合利用。 -/
def norm_4ccffeecb6d9_19 : Norm := ⟨"工业和信息化主管部门", "会同有关部门，按照国家工业固体废物综合利用技术、工艺、设备和产品导向目录，推动工业企业采用先进生产工艺和设备，组织开展工业固体废物资源综合利用评价，推动工业固体废物综合利用", .require⟩
theorem cases_4ccffeecb6d9_19 : Cases norm_4ccffeecb6d9_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　省生态环境主管部门应当会同工业和信息化、交通运输等主管部门建立工业固体废物管理信息系统，推动工业固体废物产生、贮存、运输、利用、处置全过程信息化管理。 -/
def norm_4ccffeecb6d9_20 : Norm := ⟨"省生态环境主管部门", "会同工业和信息化、交通运输等主管部门建立工业固体废物管理信息系统，推动工业固体废物产生、贮存、运输、利用、处置全过程信息化管理", .require⟩
theorem cases_4ccffeecb6d9_20 : Cases norm_4ccffeecb6d9_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　产生工业固体废物的单位应当依法开展清洁生产，通过改造工艺设备、使用清洁能源和替代原料、加强绿色供应链管理、废物综合利用或者循环使用等措施，从源头减少工业固体废物产生。 -/
def norm_4ccffeecb6d9_21 : Norm := ⟨"产生工业固体废物的单位", "依法开展清洁生产，通过改造工艺设备、使用清洁能源和替代原料、加强绿色供应链管理、废物综合利用或者循环使用等措施，从源头减少工业固体废物产生", .require⟩
theorem cases_4ccffeecb6d9_21 : Cases norm_4ccffeecb6d9_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　矿山企业应当采取科学的开采方法和先进的生产工艺，减少尾矿、煤矸石、废石等矿业固体废物的产生量和贮存量，采取充填、回填、提取有价组分等措施提高资源利用率。 -/
def norm_4ccffeecb6d9_25 : Norm := ⟨"矿山企业", "采取科学的开采方法和先进的生产工艺，减少尾矿、煤矸石、废石等矿业固体废物的产生量和贮存量，采取充填、回填、提取有价组分等措施提高资源利用率", .require⟩
theorem cases_4ccffeecb6d9_25 : Cases norm_4ccffeecb6d9_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　工程施工单位应当编制建筑垃圾处理方案，明确建筑垃圾减量化措施、利用处置方式和污染防治措施，依法报环境卫生主管部门备案。 -/
def norm_4ccffeecb6d9_35 : Norm := ⟨"工程施工单位", "编制建筑垃圾处理方案，明确建筑垃圾减量化措施、利用处置方式和污染防治措施，依法报环境卫生主管部门备案", .require⟩
theorem cases_4ccffeecb6d9_35 : Cases norm_4ccffeecb6d9_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　工程施工单位应当及时清运工程施工过程中产生的建筑垃圾等固体废物。 -/
def norm_4ccffeecb6d9_36 : Norm := ⟨"工程施工单位", "及时清运工程施工过程中产生的建筑垃圾等固体废物", .require⟩
theorem cases_4ccffeecb6d9_36 : Cases norm_4ccffeecb6d9_36 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　住房城乡建设主管部门应当因地制宜采取措施，支持新建民用建筑一次装修到位，减少或者避免二次装修产生建筑垃圾。 -/
def norm_4ccffeecb6d9_41 : Norm := ⟨"住房城乡建设主管部门", "因地制宜采取措施，支持新建民用建筑一次装修到位，减少或者避免二次装修产生建筑垃圾", .require⟩
theorem cases_4ccffeecb6d9_41 : Cases norm_4ccffeecb6d9_41 .aligned .opposed := obligation _ _

/- 原文节选　第五十四条　省人民政府应当组织有关部门编制危险废物集中处置设施、场所建设规划。 -/
def norm_4ccffeecb6d9_54 : Norm := ⟨"省人民政府", "组织有关部门编制危险废物集中处置设施、场所建设规划", .require⟩
theorem cases_4ccffeecb6d9_54 : Cases norm_4ccffeecb6d9_54 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　省生态环境主管部门等有关部门应当制定危险废物分级分类管理制度并动态调整，对产生、收集、贮存、运输、利用、处置危险废物的单位实行差异化管理。 -/
def norm_4ccffeecb6d9_55 : Norm := ⟨"省生态环境主管部门等有关部门", "制定危险废物分级分类管理制度并动态调整，对产生、收集、贮存、运输、利用、处置危险废物的单位实行差异化管理", .require⟩
theorem cases_4ccffeecb6d9_55 : Cases norm_4ccffeecb6d9_55 .aligned .opposed := obligation _ _

/- 原文节选　第五十六条　省生态环境主管部门应当建立全省统一的危险废物信息化智能监管系统，实现危险废物信息化可追溯管理。 -/
def norm_4ccffeecb6d9_56 : Norm := ⟨"省生态环境主管部门", "建立全省统一的危险废物信息化智能监管系统，实现危险废物信息化可追溯管理", .require⟩
theorem cases_4ccffeecb6d9_56 : Cases norm_4ccffeecb6d9_56 .aligned .opposed := obligation _ _

/- 原文节选　第五十八条　省生态环境主管部门应当建立危险废物利用、处置设施绩效评估制度，制定绩效评估办法，组织开展危险废物利用、处置设施绩效评估，并向社会公布评估结果，推进危险废物利用、处置能力结构优化。 -/
def norm_4ccffeecb6d9_58 : Norm := ⟨"省生态环境主管部门", "建立危险废物利用、处置设施绩效评估制度，制定绩效评估办法，组织开展危险废物利用、处置设施绩效评估，并向社会公布评估结果，推进危险废物利用、处置能力结构优化", .require⟩
theorem cases_4ccffeecb6d9_58 : Cases norm_4ccffeecb6d9_58 .aligned .opposed := obligation _ _

/- 原文节选　第六十二条　生态环境主管部门应当根据国家有关规定，将符合条件的危险废物产生、收集、贮存、利用、处置单位纳入环境监管重点单位名录。 -/
def norm_4ccffeecb6d9_62 : Norm := ⟨"生态环境主管部门", "根据国家有关规定，将符合条件的危险废物产生、收集、贮存、利用、处置单位纳入环境监管重点单位名录", .require⟩
theorem cases_4ccffeecb6d9_62 : Cases norm_4ccffeecb6d9_62 .aligned .opposed := obligation _ _

/- 《辽宁省地下水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202bdcc10323c
-/
/- 原文节选　第八条　省人民政府水行政主管部门应当根据地下水资源开发利用状况，将地下水超采区，开采地下水可能造成的海水入侵、地面沉降、水体污染、水源枯竭等地区划为地下水资源保护区，报省人民政府批准后公布。 -/
def norm_696461d51eb4_8 : Norm := ⟨"省人民政府水行政主管部门", "根据地下水资源开发利用状况，将地下水超采区，开采地下水可能造成的海水入侵、地面沉降、水体污染、水源枯竭等地区划为地下水资源保护区，报省人民政府批准后公布", .require⟩
theorem cases_696461d51eb4_8 : Cases norm_696461d51eb4_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　省人民政府水行政主管部门应当编制全省封闭地下水取水工程总体方案，报省人民政府批准后实施。 -/
def norm_696461d51eb4_10 : Norm := ⟨"省人民政府水行政主管部门", "编制全省封闭地下水取水工程总体方案，报省人民政府批准后实施", .require⟩
theorem cases_696461d51eb4_10 : Cases norm_696461d51eb4_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　任何单位和个人不得擅自免征、减征地下水水资源费。 -/
def norm_696461d51eb4_20 : Norm := ⟨"任何单位和个人", "擅自免征、减征地下水水资源费", .forbid⟩
theorem cases_696461d51eb4_20 : Cases norm_696461d51eb4_20 .opposed .aligned := prohibition _ _

/- 原文节选　第二十一条　县级以上人民政府水行政主管部门应当因地制宜，采取有效措施，增加地下水的有效补给。 -/
def norm_696461d51eb4_21 : Norm := ⟨"县级以上人民政府水行政主管部门", "因地制宜，采取有效措施，增加地下水的有效补给", .require⟩
theorem cases_696461d51eb4_21 : Cases norm_696461d51eb4_21 .aligned .opposed := obligation _ _

/- 《辽宁省地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ed8e12d0b
-/
/- 原文节选　第六条　地名管理工作人员必须秉公执法，执行公务时应佩戴省统一制作的地名管理徽章，出示监理证。 -/
def norm_30a7c90e68c7_6 : Norm := ⟨"地名管理工作人员", "秉公执法，执行公务时应佩戴省统一制作的地名管理徽章，出示监理证", .require⟩
theorem cases_30a7c90e68c7_6 : Cases norm_30a7c90e68c7_6 .aligned .opposed := obligation _ _

/- 《辽宁省地方储备粮管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b299e541d1f44
-/
/- 原文节选　第五条　粮食和储备行政管理部门应当会同财政部门，根据上一级人民政府下达的计划、宏观调控需要以及财政承受能力制定地方储备粮的储备规模、品种结构和总体布局方案，报本级人民政府批准后组织实施。 -/
def norm_65ef02f4cd23_5 : Norm := ⟨"粮食和储备行政管理部门", "会同财政部门，根据上一级人民政府下达的计划、宏观调控需要以及财政承受能力制定地方储备粮的储备规模、品种结构和总体布局方案，报本级人民政府批准后组织实施", .require⟩
theorem cases_65ef02f4cd23_5 : Cases norm_65ef02f4cd23_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　承储企业应当具备与其承储粮食品种、数量相适应的仓储、保管、质量安全检验等能力，仓储容量达到规定的规模，仓储设施和仓储条件符合国家标准和技术规范以及安全生产法律、法规的要求。 -/
def norm_65ef02f4cd23_7 : Norm := ⟨"承储企业", "具备与其承储粮食品种、数量相适应的仓储、保管、质量安全检验等能力，仓储容量达到规定的规模，仓储设施和仓储条件符合国家标准和技术规范以及安全生产法律、法规的要求", .require⟩
theorem cases_65ef02f4cd23_7 : Cases norm_65ef02f4cd23_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　承储企业应当严格按照政策性职能和经营性职能分开的原则，建立健全储备运营管理制度，实行人员、实物、财务、账务管理分离。 -/
def norm_65ef02f4cd23_9 : Norm := ⟨"承储企业", "严格按照政策性职能和经营性职能分开的原则，建立健全储备运营管理制度，实行人员、实物、财务、账务管理分离", .require⟩
theorem cases_65ef02f4cd23_9 : Cases norm_65ef02f4cd23_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　粮食和储备行政管理部门应当根据本级人民政府批准的动用方案下达动用命令并组织实施。 -/
def norm_65ef02f4cd23_12 : Norm := ⟨"粮食和储备行政管理部门", "根据本级人民政府批准的动用方案下达动用命令并组织实施", .require⟩
theorem cases_65ef02f4cd23_12 : Cases norm_65ef02f4cd23_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　省人民政府应当支持、推进地方储备粮管理数字化、智能化建设。 -/
def norm_65ef02f4cd23_14 : Norm := ⟨"省人民政府", "支持、推进地方储备粮管理数字化、智能化建设", .require⟩
theorem cases_65ef02f4cd23_14 : Cases norm_65ef02f4cd23_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　粮食和储备行政管理部门应当建立承储企业信用档案，记录日常监督检查结果、违法行为查处情况，并将承储企业的信用记录、行政处罚等信息纳入省信用信息共享平台并向社会公布，依法对严重失信承储企业实施失信联合惩戒。 -/
def norm_65ef02f4cd23_15 : Norm := ⟨"粮食和储备行政管理部门", "建立承储企业信用档案，记录日常监督检查结果、违法行为查处情况，并将承储企业的信用记录、行政处罚等信息纳入省信用信息共享平台并向社会公布，依法对严重失信承储企业实施失信联合惩戒", .require⟩
theorem cases_65ef02f4cd23_15 : Cases norm_65ef02f4cd23_15 .aligned .opposed := obligation _ _

/- 《辽宁省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1ff8f0507480
-/
/- 原文节选　第五条　县以上人民政府应当组织制定本行政区域内地质环境保护规划，并纳入本地区国民经济和社会发展规划。 -/
def norm_cf5fb2bd5728_5 : Norm := ⟨"县以上人民政府", "组织制定本行政区域内地质环境保护规划，并纳入本地区国民经济和社会发展规划", .require⟩
theorem cases_cf5fb2bd5728_5 : Cases norm_cf5fb2bd5728_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　县以上人民政府及其有关部门应当鼓励地质环境保护科学教育事业的发展，加强地质环境保护科学技术的研究和开发，提高地质环境保护科学技术水平，普及地质环境保护的科学知识。 -/
def norm_cf5fb2bd5728_6 : Norm := ⟨"县以上人民政府及其有关部门", "鼓励地质环境保护科学教育事业的发展，加强地质环境保护科学技术的研究和开发，提高地质环境保护科学技术水平，普及地质环境保护的科学知识", .require⟩
theorem cases_cf5fb2bd5728_6 : Cases norm_cf5fb2bd5728_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　采矿权人应当按照国家有关规定，对矿山地质环境进行动态监测，并将监测资料和监测结果报所在地县人民政府自然资源主管部门。 -/
def norm_cf5fb2bd5728_9 : Norm := ⟨"采矿权人", "按照国家有关规定，对矿山地质环境进行动态监测，并将监测资料和监测结果报所在地县人民政府自然资源主管部门", .require⟩
theorem cases_cf5fb2bd5728_9 : Cases norm_cf5fb2bd5728_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　任何单位和个人不得侵占、损毁、损坏或者擅自移动地质环境监测设施和标志。 -/
def norm_cf5fb2bd5728_11 : Norm := ⟨"任何单位和个人", "侵占、损毁、损坏或者擅自移动地质环境监测设施和标志", .forbid⟩
theorem cases_cf5fb2bd5728_11 : Cases norm_cf5fb2bd5728_11 .opposed .aligned := prohibition _ _

/- 原文节选　第十六条　探矿权人应当对遗留的钻孔、探井、探槽、巷道和形成的危岩、危坡进行回填、封闭，或者采取其他消除地质灾害隐患的措施。 -/
def norm_cf5fb2bd5728_16 : Norm := ⟨"探矿权人", "对遗留的钻孔、探井、探槽、巷道和形成的危岩、危坡进行回填、封闭，或者采取其他消除地质灾害隐患的措施", .require⟩
theorem cases_cf5fb2bd5728_16 : Cases norm_cf5fb2bd5728_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　采矿权人应当根据矿山地质环境治理恢复标准，制定矿山地质环境保护与土地复垦方案。 -/
def norm_cf5fb2bd5728_18 : Norm := ⟨"采矿权人", "根据矿山地质环境治理恢复标准，制定矿山地质环境保护与土地复垦方案", .require⟩
theorem cases_cf5fb2bd5728_18 : Cases norm_cf5fb2bd5728_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县以上人民政府自然资源主管部门不得批准任何单位和个人在铁路、高速公路、国道、省道两侧以及海岸线的直观可视范围内露天开采矿产资源。 -/
def norm_cf5fb2bd5728_23 : Norm := ⟨"县以上人民政府自然资源主管部门", "批准任何单位和个人在铁路、高速公路、国道、省道两侧以及海岸线的直观可视范围内露天开采矿产资源", .forbid⟩
theorem cases_cf5fb2bd5728_23 : Cases norm_cf5fb2bd5728_23 .opposed .aligned := prohibition _ _

/- 《辽宁省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a1b16b6fe7375
-/
/- 原文节选　第七条　供热行政主管部门应当推动供热领域智能化建设，利用大数据、云计算、人工智能等新技术，加快升级供热行业信息监管平台，对供热单位的供热设施运行情况进行实时远程监控，及时采集供热相关数据信息并依法向社会公开。 -/
def norm_0020b69fd860_7 : Norm := ⟨"供热行政主管部门", "推动供热领域智能化建设，利用大数据、云计算、人工智能等新技术，加快升级供热行业信息监管平台，对供热单位的供热设施运行情况进行实时远程监控，及时采集供热相关数据信息并依法向社会公开", .require⟩
theorem cases_0020b69fd860_7 : Cases norm_0020b69fd860_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　供热行政主管部门应当根据供热专项规划，统筹安排热源建设和管网布局。 -/
def norm_0020b69fd860_9 : Norm := ⟨"供热行政主管部门", "根据供热专项规划，统筹安排热源建设和管网布局", .require⟩
theorem cases_0020b69fd860_9 : Cases norm_0020b69fd860_9 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市人民政府应当合理确定并公布供热起止时间。 -/
def norm_0020b69fd860_17 : Norm := ⟨"市人民政府", "合理确定并公布供热起止时间", .require⟩
theorem cases_0020b69fd860_17 : Cases norm_0020b69fd860_17 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　供热单位和热源单位应当制定供热突发事件应急预案，组建应急抢修队伍。 -/
def norm_0020b69fd860_30 : Norm := ⟨"供热单位和热源单位", "制定供热突发事件应急预案，组建应急抢修队伍", .require⟩
theorem cases_0020b69fd860_30 : Cases norm_0020b69fd860_30 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　供热行政主管部门应当建立供用热举报和投诉制度，公布举报电话和电子信箱，接受举报和投诉。 -/
def norm_0020b69fd860_40 : Norm := ⟨"供热行政主管部门", "建立供用热举报和投诉制度，公布举报电话和电子信箱，接受举报和投诉", .require⟩
theorem cases_0020b69fd860_40 : Cases norm_0020b69fd860_40 .aligned .opposed := obligation _ _

/- 《辽宁省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e09876830209e
-/
/- 原文节选　第六条　城市更新主管部门应当会同有关部门编制城市更新专项规划，明确城市更新总体目标、重点任务、实施策略和保障措施等内容。 -/
def norm_5989b6e871b5_6 : Norm := ⟨"城市更新主管部门", "会同有关部门编制城市更新专项规划，明确城市更新总体目标、重点任务、实施策略和保障措施等内容", .require⟩
theorem cases_5989b6e871b5_6 : Cases norm_5989b6e871b5_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　省城市更新主管部门应当会同文化和旅游部门编制本省城乡历史文化保护传承体系规划，将历史文化资源的有效保护和合理利用，与城市规划设计、改善生态环境和保障生活需求相结合。 -/
def norm_5989b6e871b5_20 : Norm := ⟨"省城市更新主管部门", "会同文化和旅游部门编制本省城乡历史文化保护传承体系规划，将历史文化资源的有效保护和合理利用，与城市规划设计、改善生态环境和保障生活需求相结合", .require⟩
theorem cases_5989b6e871b5_20 : Cases norm_5989b6e871b5_20 .aligned .opposed := obligation _ _

/- 《辽宁省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cd15eab97510f
-/
/- 原文节选　第五条　燃气经营者应当履行安全生产主体责任，建立健全并严格执行安全生产管理制度，负责燃气供应安全、燃气设施安全管理，并加强对燃气使用安全的服务指导和技术保障。 -/
def norm_94644be9d427_5 : Norm := ⟨"燃气经营者", "履行安全生产主体责任，建立健全并严格执行安全生产管理制度，负责燃气供应安全、燃气设施安全管理，并加强对燃气使用安全的服务指导和技术保障", .require⟩
theorem cases_94644be9d427_5 : Cases norm_94644be9d427_5 .aligned .opposed := obligation _ _

/- 原文节选　第十条　燃气管理部门应当会同有关部门，依据国民经济和社会发展规划、国土空间规划、能源规划以及上一级燃气发展规划，结合本地实际，组织编制本行政区域的燃气发展规划，报本级人民政府批准后组织实施，并报上一级燃气管理部门备案。 -/
def norm_94644be9d427_10 : Norm := ⟨"燃气管理部门", "会同有关部门，依据国民经济和社会发展规划、国土空间规划、能源规划以及上一级燃气发展规划，结合本地实际，组织编制本行政区域的燃气发展规划，报本级人民政府批准后组织实施，并报上一级燃气管理部门备案", .require⟩
theorem cases_94644be9d427_10 : Cases norm_94644be9d427_10 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　燃气管理部门应当会同发展改革等有关部门对燃气供求状况实施监测、预测和预警。 -/
def norm_94644be9d427_13 : Norm := ⟨"燃气管理部门", "会同发展改革等有关部门对燃气供求状况实施监测、预测和预警", .require⟩
theorem cases_94644be9d427_13 : Cases norm_94644be9d427_13 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　管道燃气经营者应当建立与燃气安全管理服务平台运行相适应的信息采集机制，汇集巡线巡检、管线泄漏报警和入户安全检查等燃气管理服务数据并实时上传。 -/
def norm_94644be9d427_17 : Norm := ⟨"管道燃气经营者", "建立与燃气安全管理服务平台运行相适应的信息采集机制，汇集巡线巡检、管线泄漏报警和入户安全检查等燃气管理服务数据并实时上传", .require⟩
theorem cases_94644be9d427_17 : Cases norm_94644be9d427_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　瓶装燃气经营者应当建立瓶装燃气智能管理系统，对瓶装燃气进行动态溯源，实现瓶装燃气充装、运输、储存、销售、配送和安全检查等流通环节全过程跟踪管理，汇集燃气管理服务数据并实时上传至燃气安全管理服务平台。 -/
def norm_94644be9d427_18 : Norm := ⟨"瓶装燃气经营者", "建立瓶装燃气智能管理系统，对瓶装燃气进行动态溯源，实现瓶装燃气充装、运输、储存、销售、配送和安全检查等流通环节全过程跟踪管理，汇集燃气管理服务数据并实时上传至燃气安全管理服务平台", .require⟩
theorem cases_94644be9d427_18 : Cases norm_94644be9d427_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　燃气管理部门应当根据特许经营协议和城乡建设发展趋势，对管道燃气经营者经营情况进行中期评估。 -/
def norm_94644be9d427_23 : Norm := ⟨"燃气管理部门", "根据特许经营协议和城乡建设发展趋势，对管道燃气经营者经营情况进行中期评估", .require⟩
theorem cases_94644be9d427_23 : Cases norm_94644be9d427_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　管道燃气经营者应当对供应范围内的市政燃气设施承担运行、维护、抢修和更新改造的责任。 -/
def norm_94644be9d427_25 : Norm := ⟨"管道燃气经营者", "对供应范围内的市政燃气设施承担运行、维护、抢修和更新改造的责任", .require⟩
theorem cases_94644be9d427_25 : Cases norm_94644be9d427_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　瓶装燃气经营者应当建立瓶装燃气充装、运输、储存、销售、配送和安全检查全链条安全管理体系，并承担相应的安全责任。 -/
def norm_94644be9d427_26 : Norm := ⟨"瓶装燃气经营者", "建立瓶装燃气充装、运输、储存、销售、配送和安全检查全链条安全管理体系，并承担相应的安全责任", .require⟩
theorem cases_94644be9d427_26 : Cases norm_94644be9d427_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　瓶装燃气经营者应当对气瓶至配套的减压阀、自动切断阀承担检查、运行、维护、抢修和更新改造的责任。 -/
def norm_94644be9d427_27 : Norm := ⟨"瓶装燃气经营者", "对气瓶至配套的减压阀、自动切断阀承担检查、运行、维护、抢修和更新改造的责任", .require⟩
theorem cases_94644be9d427_27 : Cases norm_94644be9d427_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　瓶装燃气经营者应当为燃气用户提供配送及安装服务。 -/
def norm_94644be9d427_30 : Norm := ⟨"瓶装燃气经营者", "为燃气用户提供配送及安装服务", .require⟩
theorem cases_94644be9d427_30 : Cases norm_94644be9d427_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　燃气经营者应当公示业务流程、服务承诺、收费标准、服务热线和抢险抢修电话等信息，建立二十四小时专人值班制度，设置综合服务网点，配备与经营规模相适应的服务人员，并按照国家燃气服务标准提供服务。 -/
def norm_94644be9d427_32 : Norm := ⟨"燃气经营者", "公示业务流程、服务承诺、收费标准、服务热线和抢险抢修电话等信息，建立二十四小时专人值班制度，设置综合服务网点，配备与经营规模相适应的服务人员，并按照国家燃气服务标准提供服务", .require⟩
theorem cases_94644be9d427_32 : Cases norm_94644be9d427_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　燃气经营者应当制作燃气使用宣传资料并免费向燃气用户发放，指导燃气用户按照安全用气规则安全用气、节约用气。 -/
def norm_94644be9d427_35 : Norm := ⟨"燃气经营者", "制作燃气使用宣传资料并免费向燃气用户发放，指导燃气用户按照安全用气规则安全用气、节约用气", .require⟩
theorem cases_94644be9d427_35 : Cases norm_94644be9d427_35 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　燃气管理部门应当会同自然资源、公安、应急管理、市场监管、水利等有关部门，按照国家有关标准和规定划定燃气设施保护范围，并向社会公布。 -/
def norm_94644be9d427_41 : Norm := ⟨"燃气管理部门", "会同自然资源、公安、应急管理、市场监管、水利等有关部门，按照国家有关标准和规定划定燃气设施保护范围，并向社会公布", .require⟩
theorem cases_94644be9d427_41 : Cases norm_94644be9d427_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　燃气经营者应当定期对燃气用户的燃气设施进行免费入户安全检查，做好安全检查记录，建立安全检查档案，档案保存时间不少于二年。 -/
def norm_94644be9d427_43 : Norm := ⟨"燃气经营者", "定期对燃气用户的燃气设施进行免费入户安全检查，做好安全检查记录，建立安全检查档案，档案保存时间不少于二年", .require⟩
theorem cases_94644be9d427_43 : Cases norm_94644be9d427_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　燃气管理部门应当会同有关部门制定本行政区域内的燃气事故应急预案，并组织实施。 -/
def norm_94644be9d427_48 : Norm := ⟨"燃气管理部门", "会同有关部门制定本行政区域内的燃气事故应急预案，并组织实施", .require⟩
theorem cases_94644be9d427_48 : Cases norm_94644be9d427_48 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　燃气管理部门应当建立燃气经营者安全信用档案，记录其许可证颁发、日常监督检查结果、违法行为查处等信用信息，并根据其信用状况实施分级分类监管。 -/
def norm_94644be9d427_52 : Norm := ⟨"燃气管理部门", "建立燃气经营者安全信用档案，记录其许可证颁发、日常监督检查结果、违法行为查处等信用信息，并根据其信用状况实施分级分类监管", .require⟩
theorem cases_94644be9d427_52 : Cases norm_94644be9d427_52 .aligned .opposed := obligation _ _

/- 《辽宁省城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0cd566111e1
-/
/- 原文节选　第七条　单位和个人应当爱护城镇绿化植物和设施，有权对破坏行为进行劝阻、投诉和举报。 -/
def norm_6dc80aa549da_7 : Norm := ⟨"单位和个人", "爱护城镇绿化植物和设施，有权对破坏行为进行劝阻、投诉和举报", .require⟩
theorem cases_6dc80aa549da_7 : Cases norm_6dc80aa549da_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　各级人民政府应当加强城镇园林绿化工作，组织开展创建园林城镇、园林单位、园林居住区和优质园林工程等活动，对在城镇绿化工作中成绩显著的单位和个人，给予表彰和奖励。 -/
def norm_6dc80aa549da_8 : Norm := ⟨"各级人民政府", "加强城镇园林绿化工作，组织开展创建园林城镇、园林单位、园林居住区和优质园林工程等活动，对在城镇绿化工作中成绩显著的单位和个人，给予表彰和奖励", .require⟩
theorem cases_6dc80aa549da_8 : Cases norm_6dc80aa549da_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　各级人民政府及其城镇绿化行政主管部门应当科学规划和种植城镇绿化植物，广泛应用环保、节水技术，加强苗木基地建设，选育、引进节水耐旱、抗病性强、美化效果好的优良植物品种，培育适合本地生长的乔、灌、花、草等绿化植物品种，提高绿化植物成活率。 -/
def norm_6dc80aa549da_21 : Norm := ⟨"各级人民政府及其城镇绿化行政主管部门", "科学规划和种植城镇绿化植物，广泛应用环保、节水技术，加强苗木基地建设，选育、引进节水耐旱、抗病性强、美化效果好的优良植物品种，培育适合本地生长的乔、灌、花、草等绿化植物品种，提高绿化植物成活率", .require⟩
theorem cases_6dc80aa549da_21 : Cases norm_6dc80aa549da_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　城镇绿化行政主管部门应当会同有关部门组织绿地保护和管理目标责任制考核。 -/
def norm_6dc80aa549da_25 : Norm := ⟨"城镇绿化行政主管部门", "会同有关部门组织绿地保护和管理目标责任制考核", .require⟩
theorem cases_6dc80aa549da_25 : Cases norm_6dc80aa549da_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　任何单位和个人不得擅自占用绿地。 -/
def norm_6dc80aa549da_26 : Norm := ⟨"任何单位和个人", "擅自占用绿地", .forbid⟩
theorem cases_6dc80aa549da_26 : Cases norm_6dc80aa549da_26 .opposed .aligned := prohibition _ _

/- 原文节选　第二十七条　任何单位和个人不得擅自在城镇公园绿地内开设商业、服务摊点。 -/
def norm_6dc80aa549da_27 : Norm := ⟨"任何单位和个人", "擅自在城镇公园绿地内开设商业、服务摊点", .forbid⟩
theorem cases_6dc80aa549da_27 : Cases norm_6dc80aa549da_27 .opposed .aligned := prohibition _ _

/- 原文节选　第二十九条　任何单位和个人不得擅自移植、砍伐城镇树木。 -/
def norm_6dc80aa549da_29 : Norm := ⟨"任何单位和个人", "擅自移植、砍伐城镇树木", .forbid⟩
theorem cases_6dc80aa549da_29 : Cases norm_6dc80aa549da_29 .opposed .aligned := prohibition _ _

/- 原文节选　第三十四条　城镇绿化行政主管部门应当划定古树名木的保护范围，明确管护责任，加强保护管理。 -/
def norm_6dc80aa549da_34 : Norm := ⟨"城镇绿化行政主管部门", "划定古树名木的保护范围，明确管护责任，加强保护管理", .require⟩
theorem cases_6dc80aa549da_34 : Cases norm_6dc80aa549da_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　城镇绿化行政主管部门和镇人民政府应当加强绿化植物的检疫和有害生物防治，建立有害生物疫情监测预报网络，编制有害生物灾害事件应急预案，健全有害生物预警预防控制体系。 -/
def norm_6dc80aa549da_38 : Norm := ⟨"城镇绿化行政主管部门和镇人民政府", "加强绿化植物的检疫和有害生物防治，建立有害生物疫情监测预报网络，编制有害生物灾害事件应急预案，健全有害生物预警预防控制体系", .require⟩
theorem cases_6dc80aa549da_38 : Cases norm_6dc80aa549da_38 .aligned .opposed := obligation _ _

/- 《辽宁省基层群众性自治组织工作清单管理规定》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01845a220a81049e
-/
/- 原文节选　第四条　省民政部门应当会同有关部门依照法律、法规和国家、省统一规定，全面梳理基层群众性自治组织依法履行和依法协助履行的具体工作事项，制定基层群众性自治组织工作事项指导目录(以下简称指导目录)，报省人民政府批准后公布实施。 -/
def norm_f2ac13c1d25c_4 : Norm := ⟨"省民政部门", "会同有关部门依照法律、法规和国家、省统一规定，全面梳理基层群众性自治组织依法履行和依法协助履行的具体工作事项，制定基层群众性自治组织工作事项指导目录(以下简称指导目录)，报省人民政府批准后公布实施", .require⟩
theorem cases_f2ac13c1d25c_4 : Cases norm_f2ac13c1d25c_4 .aligned .opposed := obligation _ _

/- 《辽宁省大伙房水库输水工程保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafed03be3
-/
/- 原文节选　第六条　省水行政主管部门应当科学配置大伙房水库输水工程调水地区和受水地区的水资源，在维持调水地区河流合理流量、水库和地下水的合理水位及水体自净能力的基础上，满足受水地区的用水需要。 -/
def norm_f03923fd2e64_6 : Norm := ⟨"省水行政主管部门", "科学配置大伙房水库输水工程调水地区和受水地区的水资源，在维持调水地区河流合理流量、水库和地下水的合理水位及水体自净能力的基础上，满足受水地区的用水需要", .require⟩
theorem cases_f03923fd2e64_6 : Cases norm_f03923fd2e64_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　省水行政主管部门应当制定大伙房水库输水工程调度运行规程以及年度调水、供水方案，保证输水工程的正常运行。 -/
def norm_f03923fd2e64_7 : Norm := ⟨"省水行政主管部门", "制定大伙房水库输水工程调度运行规程以及年度调水、供水方案，保证输水工程的正常运行", .require⟩
theorem cases_f03923fd2e64_7 : Cases norm_f03923fd2e64_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　省水行政主管部门应当与受水地区市人民政府签订大伙房水库输水工程供用水协议。 -/
def norm_f03923fd2e64_9 : Norm := ⟨"省水行政主管部门", "与受水地区市人民政府签订大伙房水库输水工程供用水协议", .require⟩
theorem cases_f03923fd2e64_9 : Cases norm_f03923fd2e64_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　省水行政主管部门应当在大伙房水库输水工程管理和保护范围边界设立界桩、界碑等永久性保护标志。 -/
def norm_f03923fd2e64_21 : Norm := ⟨"省水行政主管部门", "在大伙房水库输水工程管理和保护范围边界设立界桩、界碑等永久性保护标志", .require⟩
theorem cases_f03923fd2e64_21 : Cases norm_f03923fd2e64_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　电力部门应当保证大伙房水库输水工程用电需要。 -/
def norm_f03923fd2e64_22 : Norm := ⟨"电力部门", "保证大伙房水库输水工程用电需要", .require⟩
theorem cases_f03923fd2e64_22 : Cases norm_f03923fd2e64_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　大伙房水库输水工程管理单位应当定期巡查、维护输水工程设施，发现故障及时抢修。 -/
def norm_f03923fd2e64_24 : Norm := ⟨"大伙房水库输水工程管理单位", "定期巡查、维护输水工程设施，发现故障及时抢修", .require⟩
theorem cases_f03923fd2e64_24 : Cases norm_f03923fd2e64_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　省水行政主管部门应当建立健全大伙房水库输水工程水文和水土保持监测站网，监测输水工程水源保护区的水量、水质和水土保持状况，并按照饮用水功能区对水质的要求和水体的自然净化能力，向环境保护行政主管部门提出输水工程水源保护区的限制排污总量意见。 -/
def norm_f03923fd2e64_28 : Norm := ⟨"省水行政主管部门", "建立健全大伙房水库输水工程水文和水土保持监测站网，监测输水工程水源保护区的水量、水质和水土保持状况，并按照饮用水功能区对水质的要求和水体的自然净化能力，向环境保护行政主管部门提出输水工程水源保护区的限制排污总量意见", .require⟩
theorem cases_f03923fd2e64_28 : Cases norm_f03923fd2e64_28 .aligned .opposed := obligation _ _

/- 《辽宁省大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a44d81153f95
-/
/- 原文节选　第十一条　省人民政府应当组织市、县人民政府以及有关单位，根据实际应用需求，明确新型基础设施布局重点和次序，多渠道筹措建设资金，集约化建设利用，强化能耗管理，提高新型基础设施全生命周期综合效益，确保高质量发展需要。 -/
def norm_7cf02a14d973_11 : Norm := ⟨"省人民政府", "组织市、县人民政府以及有关单位，根据实际应用需求，明确新型基础设施布局重点和次序，多渠道筹措建设资金，集约化建设利用，强化能耗管理，提高新型基础设施全生命周期综合效益，确保高质量发展需要", .require⟩
theorem cases_7cf02a14d973_11 : Cases norm_7cf02a14d973_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　大数据主管部门应当加强对公共数据全生命周期管理，统筹推进各类数据资源汇聚利用，加速数据流通，激发数据活力，提高数据资源价值创造水平，挖掘和释放数据资源的潜在价值。 -/
def norm_7cf02a14d973_12 : Norm := ⟨"大数据主管部门", "加强对公共数据全生命周期管理，统筹推进各类数据资源汇聚利用，加速数据流通，激发数据活力，提高数据资源价值创造水平，挖掘和释放数据资源的潜在价值", .require⟩
theorem cases_7cf02a14d973_12 : Cases norm_7cf02a14d973_12 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　省大数据主管部门应当按照国家有关标准，组织有关部门完善人口数据、法人数据、信用数据、自然资源和空间地理数据等基础数据库，推动跨领域的主题数据库建设。 -/
def norm_7cf02a14d973_16 : Norm := ⟨"省大数据主管部门", "按照国家有关标准，组织有关部门完善人口数据、法人数据、信用数据、自然资源和空间地理数据等基础数据库，推动跨领域的主题数据库建设", .require⟩
theorem cases_7cf02a14d973_16 : Cases norm_7cf02a14d973_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　省大数据主管部门应当组织制定公共数据质量管理制度和规范，明确数据质量要求，建立健全质量监测和评估机制，并组织实施。 -/
def norm_7cf02a14d973_17 : Norm := ⟨"省大数据主管部门", "组织制定公共数据质量管理制度和规范，明确数据质量要求，建立健全质量监测和评估机制，并组织实施", .require⟩
theorem cases_7cf02a14d973_17 : Cases norm_7cf02a14d973_17 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　大数据主管部门应当按照国家和省有关规定，推动公共数据依法有序向社会开放，优先推动信用、交通、医疗、就业、社会保障、教育等领域的数据向社会开放。 -/
def norm_7cf02a14d973_19 : Norm := ⟨"大数据主管部门", "按照国家和省有关规定，推动公共数据依法有序向社会开放，优先推动信用、交通、医疗、就业、社会保障、教育等领域的数据向社会开放", .require⟩
theorem cases_7cf02a14d973_19 : Cases norm_7cf02a14d973_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　省大数据主管部门应当建立公共数据授权运营机制，提高公共数据社会化开发利用水平和数据利用价值。 -/
def norm_7cf02a14d973_20 : Norm := ⟨"省大数据主管部门", "建立公共数据授权运营机制，提高公共数据社会化开发利用水平和数据利用价值", .require⟩
theorem cases_7cf02a14d973_20 : Cases norm_7cf02a14d973_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　工业企业应当加快实施设备数字化改造，升级各类信息系统，推动研发设计、生产制造、经营管理、运维服务等全流程数据采集。 -/
def norm_7cf02a14d973_22 : Norm := ⟨"工业企业", "加快实施设备数字化改造，升级各类信息系统，推动研发设计、生产制造、经营管理、运维服务等全流程数据采集", .require⟩
theorem cases_7cf02a14d973_22 : Cases norm_7cf02a14d973_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　工业企业应当加快工业大数据融合应用，建设数字工厂、智能车间等数字化单元，创新生产管理模式，优化业务流程，实现供应链持续优化和敏捷反应。 -/
def norm_7cf02a14d973_23 : Norm := ⟨"工业企业", "加快工业大数据融合应用，建设数字工厂、智能车间等数字化单元，创新生产管理模式，优化业务流程，实现供应链持续优化和敏捷反应", .require⟩
theorem cases_7cf02a14d973_23 : Cases norm_7cf02a14d973_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　具备条件的工业企业应当开展数据管理能力成熟度评估，建立工业数据分类分级管理体系，实行首席信息官制度，提升数据治理能力，实现数据可视、可管、可用、可信。 -/
def norm_7cf02a14d973_24 : Norm := ⟨"具备条件的工业企业", "开展数据管理能力成熟度评估，建立工业数据分类分级管理体系，实行首席信息官制度，提升数据治理能力，实现数据可视、可管、可用、可信", .require⟩
theorem cases_7cf02a14d973_24 : Cases norm_7cf02a14d973_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　工业企业应当加强工业数据安全防护，建立数据隐私保护和安全审查制度，提高设备、网络、业务系统的实时监测和安全检测能力。 -/
def norm_7cf02a14d973_25 : Norm := ⟨"工业企业", "加强工业数据安全防护，建立数据隐私保护和安全审查制度，提高设备、网络、业务系统的实时监测和安全检测能力", .require⟩
theorem cases_7cf02a14d973_25 : Cases norm_7cf02a14d973_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　工业和信息化主管部门应当支持建设和推广应用工业大数据平台，鼓励大中型企业将业务系统向平台迁移，推动优势企业建设行业数据资源平台，并向中小企业开放数据资源，构建数据生态体系。 -/
def norm_7cf02a14d973_27 : Norm := ⟨"工业和信息化主管部门", "支持建设和推广应用工业大数据平台，鼓励大中型企业将业务系统向平台迁移，推动优势企业建设行业数据资源平台，并向中小企业开放数据资源，构建数据生态体系", .require⟩
theorem cases_7cf02a14d973_27 : Cases norm_7cf02a14d973_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　省标准化主管部门应当会同有关部门，按照国家有关要求，推动建立完善全省数据基础性、通用性地方标准，加强数据标准体系的统筹建设和管理。 -/
def norm_7cf02a14d973_37 : Norm := ⟨"省标准化主管部门", "会同有关部门，按照国家有关要求，推动建立完善全省数据基础性、通用性地方标准，加强数据标准体系的统筹建设和管理", .require⟩
theorem cases_7cf02a14d973_37 : Cases norm_7cf02a14d973_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　省人民政府应当发挥产业投资引导基金作用，带动社会资本支持大数据发展应用。 -/
def norm_7cf02a14d973_46 : Norm := ⟨"省人民政府", "发挥产业投资引导基金作用，带动社会资本支持大数据发展应用", .require⟩
theorem cases_7cf02a14d973_46 : Cases norm_7cf02a14d973_46 .aligned .opposed := obligation _ _

/- 《辽宁省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a441018113ff782c0e65
-/
/- 原文节选　第九条　企业事业单位和其他生产经营者应当履行防治大气污染的法定义务，执行国家和省规定的大气污染物排放和控制标准，采取措施防治生产经营或者其他活动对大气环境造成的污染。 -/
def norm_c35d5f74b45e_9 : Norm := ⟨"企业事业单位和其他生产经营者", "履行防治大气污染的法定义务，执行国家和省规定的大气污染物排放和控制标准，采取措施防治生产经营或者其他活动对大气环境造成的污染", .require⟩
theorem cases_c35d5f74b45e_9 : Cases norm_c35d5f74b45e_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　未达到国家大气环境质量标准城市的人民政府应当依法及时编制大气环境质量限期达标规划并组织实施。 -/
def norm_c35d5f74b45e_12 : Norm := ⟨"未达到国家大气环境质量标准城市的人民政府", "依法及时编制大气环境质量限期达标规划并组织实施", .require⟩
theorem cases_c35d5f74b45e_12 : Cases norm_c35d5f74b45e_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　企业事业单位和其他生产经营者应当按照国家有关规定和监测规范，自行或者委托有资质的监测机构对其排放的工业废气和国家有毒有害大气污染物名录中的大气污染物实施监测。 -/
def norm_c35d5f74b45e_20 : Norm := ⟨"企业事业单位和其他生产经营者", "按照国家有关规定和监测规范，自行或者委托有资质的监测机构对其排放的工业废气和国家有毒有害大气污染物名录中的大气污染物实施监测", .require⟩
theorem cases_c35d5f74b45e_20 : Cases norm_c35d5f74b45e_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　省生态环境主管部门应当加强大气环境管理信息化建设，建立健全本省的环境空气质量、重点大气污染源监控、综合执法、应急管理、信息发布等为一体的大气环境保护工作数据管理平台，实现部门数据信息交换共享，为全省大气环境保护工作提供信息保障。 -/
def norm_c35d5f74b45e_23 : Norm := ⟨"省生态环境主管部门", "加强大气环境管理信息化建设，建立健全本省的环境空气质量、重点大气污染源监控、综合执法、应急管理、信息发布等为一体的大气环境保护工作数据管理平台，实现部门数据信息交换共享，为全省大气环境保护工作提供信息保障", .require⟩
theorem cases_c35d5f74b45e_23 : Cases norm_c35d5f74b45e_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　生态环境主管部门和其他负有监督管理职责的部门应当鼓励全社会积极参与大气污染防治工作，公布统一的举报电话、电子信箱等，保证举报渠道畅通。 -/
def norm_c35d5f74b45e_24 : Norm := ⟨"生态环境主管部门和其他负有监督管理职责的部门", "鼓励全社会积极参与大气污染防治工作，公布统一的举报电话、电子信箱等，保证举报渠道畅通", .require⟩
theorem cases_c35d5f74b45e_24 : Cases norm_c35d5f74b45e_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　省人民政府应当建立和完善大气环境保护督察制度，及时公开督察情况，强化责任追究，实现督察常态化。 -/
def norm_c35d5f74b45e_25 : Norm := ⟨"省人民政府", "建立和完善大气环境保护督察制度，及时公开督察情况，强化责任追究，实现督察常态化", .require⟩
theorem cases_c35d5f74b45e_25 : Cases norm_c35d5f74b45e_25 .aligned .opposed := obligation _ _

/- 原文节选　第六十六条　省人民政府及其有关部门应当根据《中华人民共和国大气污染防治法》和本条例规定，制定具体落实措施和行政处罚裁量标准。 -/
def norm_c35d5f74b45e_66 : Norm := ⟨"省人民政府及其有关部门", "根据《中华人民共和国大气污染防治法》和本条例规定，制定具体落实措施和行政处罚裁量标准", .require⟩
theorem cases_c35d5f74b45e_66 : Cases norm_c35d5f74b45e_66 .aligned .opposed := obligation _ _

/- 《辽宁省失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128641e392311
-/
/- 原文节选　第八条　破产企业应当优先从资产变现收益中清偿欠缴的失业保险费。 -/
def norm_3aadb7c6210c_8 : Norm := ⟨"破产企业", "优先从资产变现收益中清偿欠缴的失业保险费", .require⟩
theorem cases_3aadb7c6210c_8 : Cases norm_3aadb7c6210c_8 .aligned .opposed := obligation _ _

/- 《辽宁省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a6c0a6d57
-/
/- 原文节选　第四十条　教育主管部门应当与民政等有关部门建立生活困难家庭信息共享机制，将相关信息纳入学前教育信息管理系统，保证符合条件的生活困难家庭儿童获得政府在学前教育方面的资助。 -/
def norm_c9f258317277_40 : Norm := ⟨"教育主管部门", "与民政等有关部门建立生活困难家庭信息共享机制，将相关信息纳入学前教育信息管理系统，保证符合条件的生活困难家庭儿童获得政府在学前教育方面的资助", .require⟩
theorem cases_c9f258317277_40 : Cases norm_c9f258317277_40 .aligned .opposed := obligation _ _

/- 《辽宁省学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee237a2dee
-/
/- 原文节选　第十二条　学校主管部门应当指导和督促学校落实安全责任制，将学校安全工作列入学校目标管理的内容，定期进行考核。 -/
def norm_343cf70ce6f5_12 : Norm := ⟨"学校主管部门", "指导和督促学校落实安全责任制，将学校安全工作列入学校目标管理的内容，定期进行考核", .require⟩
theorem cases_343cf70ce6f5_12 : Cases norm_343cf70ce6f5_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　学校应当建立健全安全管理工作责任制，校长是学校安全的第一责任人。 -/
def norm_343cf70ce6f5_13 : Norm := ⟨"学校", "建立健全安全管理工作责任制，校长是学校安全的第一责任人", .require⟩
theorem cases_343cf70ce6f5_13 : Cases norm_343cf70ce6f5_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　学校应当对学生及教职工开展安全教育，培养学生及教职工的安全意识，针对可能出现的人为伤害和自然灾害开展安全知识和安全技能培训，提高学生及教职工的自救、自护和互救能力。 -/
def norm_343cf70ce6f5_14 : Norm := ⟨"学校", "对学生及教职工开展安全教育，培养学生及教职工的安全意识，针对可能出现的人为伤害和自然灾害开展安全知识和安全技能培训，提高学生及教职工的自救、自护和互救能力", .require⟩
theorem cases_343cf70ce6f5_14 : Cases norm_343cf70ce6f5_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　学校应当按照消防法律、法规的规定履行消防安全职责，实行防火责任制，配备消防设施和器材，定期组织检验、维修，确保消防设施和器材完好、有效。 -/
def norm_343cf70ce6f5_16 : Norm := ⟨"学校", "按照消防法律、法规的规定履行消防安全职责，实行防火责任制，配备消防设施和器材，定期组织检验、维修，确保消防设施和器材完好、有效", .require⟩
theorem cases_343cf70ce6f5_16 : Cases norm_343cf70ce6f5_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　学校应当建立外来人员进出学校的登记制度。 -/
def norm_343cf70ce6f5_17 : Norm := ⟨"学校", "建立外来人员进出学校的登记制度", .require⟩
theorem cases_343cf70ce6f5_17 : Cases norm_343cf70ce6f5_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　学校不得以任何形式和名义组织学生从事接触易燃、易爆、有毒、有害等危险品的劳动以及超越其行为能力或者自我保护能力的各类危险性活动。 -/
def norm_343cf70ce6f5_21 : Norm := ⟨"学校", "以任何形式和名义组织学生从事接触易燃、易爆、有毒、有害等危险品的劳动以及超越其行为能力或者自我保护能力的各类危险性活动", .forbid⟩
theorem cases_343cf70ce6f5_21 : Cases norm_343cf70ce6f5_21 .opposed .aligned := prohibition _ _

/- 原文节选　第二十二条　学校应当建立学生健康档案。 -/
def norm_343cf70ce6f5_22 : Norm := ⟨"学校", "建立学生健康档案", .require⟩
theorem cases_343cf70ce6f5_22 : Cases norm_343cf70ce6f5_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　提供学生住宿的学校应当配备专职教职工负责管理学生宿舍的安全，建立健全宿舍管理制度，落实夜间值班、巡查责任，并加强对宿舍用电和防火防盗设施的安全检查。 -/
def norm_343cf70ce6f5_23 : Norm := ⟨"提供学生住宿的学校", "配备专职教职工负责管理学生宿舍的安全，建立健全宿舍管理制度，落实夜间值班、巡查责任，并加强对宿舍用电和防火防盗设施的安全检查", .require⟩
theorem cases_343cf70ce6f5_23 : Cases norm_343cf70ce6f5_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　公安机关应当与学校建立治安管理联系制度。 -/
def norm_343cf70ce6f5_25 : Norm := ⟨"公安机关", "与学校建立治安管理联系制度", .require⟩
theorem cases_343cf70ce6f5_25 : Cases norm_343cf70ce6f5_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　文化行政部门应当对学校周边200米范围内的互联网上网服务营业场所予以取缔，对违法接纳未成年人进入的互联网上网服务营业场所和娱乐场所依法进行处理。 -/
def norm_343cf70ce6f5_28 : Norm := ⟨"文化行政部门", "对学校周边200米范围内的互联网上网服务营业场所予以取缔，对违法接纳未成年人进入的互联网上网服务营业场所和娱乐场所依法进行处理", .require⟩
theorem cases_343cf70ce6f5_28 : Cases norm_343cf70ce6f5_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　学校主管部门应当制定学校安全应急预案。 -/
def norm_343cf70ce6f5_32 : Norm := ⟨"学校主管部门", "制定学校安全应急预案", .require⟩
theorem cases_343cf70ce6f5_32 : Cases norm_343cf70ce6f5_32 .aligned .opposed := obligation _ _

/- 《辽宁省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197969709c85938
-/
/- 原文节选　第九条　各级人民政府及其有关部门应当加强安全生产培训的监督管理，加强全社会的安全生产宣传教育，开展安全文化、安全常识普及和事故警示教育活动，培养和提高全社会的安全生产、安全防护意识和能力。 -/
def norm_bc112a34703f_9 : Norm := ⟨"各级人民政府及其有关部门", "加强安全生产培训的监督管理，加强全社会的安全生产宣传教育，开展安全文化、安全常识普及和事故警示教育活动，培养和提高全社会的安全生产、安全防护意识和能力", .require⟩
theorem cases_bc112a34703f_9 : Cases norm_bc112a34703f_9 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　生产经营单位应当建立健全安全生产规章制度，落实全员安全生产责任制，明确各岗位的责任人员、责任范围和考核标准等内容，并加强监督考核，把安全生产工作纳入生产经营全过程。 -/
def norm_bc112a34703f_14 : Norm := ⟨"生产经营单位", "建立健全安全生产规章制度，落实全员安全生产责任制，明确各岗位的责任人员、责任范围和考核标准等内容，并加强监督考核，把安全生产工作纳入生产经营全过程", .require⟩
theorem cases_bc112a34703f_14 : Cases norm_bc112a34703f_14 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　生产经营单位的主要负责人和安全生产管理人员应当接受相应的安全生产知识和管理能力的培训，具备与本单位所从事的生产经营活动相应的安全生产知识和管理能力。 -/
def norm_bc112a34703f_19 : Norm := ⟨"生产经营单位的主要负责人和安全生产管理人员", "接受相应的安全生产知识和管理能力的培训，具备与本单位所从事的生产经营活动相应的安全生产知识和管理能力", .require⟩
theorem cases_bc112a34703f_19 : Cases norm_bc112a34703f_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　生产经营单位应当建立从业人员安全生产教育和全员培训制度，组织从业人员的岗前、在岗、转（返）岗等全程培训，并确保培训计划、机构（基地）、费用、教材、人员、考核、档案、制度的落实。 -/
def norm_bc112a34703f_20 : Norm := ⟨"生产经营单位", "建立从业人员安全生产教育和全员培训制度，组织从业人员的岗前、在岗、转（返）岗等全程培训，并确保培训计划、机构（基地）、费用、教材、人员、考核、档案、制度的落实", .require⟩
theorem cases_bc112a34703f_20 : Cases norm_bc112a34703f_20 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　生产经营单位应当建立健全劳动防护用品的采购、验收、保管、发放、使用和报废等管理制度，为从业人员无偿提供符合国家标准或者行业标准的劳动防护用品，监督、教育从业人员按照使用规则佩戴、使用，并如实记录。 -/
def norm_bc112a34703f_30 : Norm := ⟨"生产经营单位", "建立健全劳动防护用品的采购、验收、保管、发放、使用和报废等管理制度，为从业人员无偿提供符合国家标准或者行业标准的劳动防护用品，监督、教育从业人员按照使用规则佩戴、使用，并如实记录", .require⟩
theorem cases_bc112a34703f_30 : Cases norm_bc112a34703f_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　生产经营单位应当建立和实施对协作单位安全生产条件进行审查的制度。 -/
def norm_bc112a34703f_34 : Norm := ⟨"生产经营单位", "建立和实施对协作单位安全生产条件进行审查的制度", .require⟩
theorem cases_bc112a34703f_34 : Cases norm_bc112a34703f_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　省人民政府应当制定和实施安全生产工作考核办法，对市、县人民政府在安全生产监督管理的责任体系、依法治理、体制机制、安全预防、基础建设和事故防控等方面进行考核。 -/
def norm_bc112a34703f_37 : Norm := ⟨"省人民政府", "制定和实施安全生产工作考核办法，对市、县人民政府在安全生产监督管理的责任体系、依法治理、体制机制、安全预防、基础建设和事故防控等方面进行考核", .require⟩
theorem cases_bc112a34703f_37 : Cases norm_bc112a34703f_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　各级人民政府有关部门应当支持、监督各类职业技能教育（培训）学校、机构（基地）的安全生产教学、培训工作。 -/
def norm_bc112a34703f_41 : Norm := ⟨"各级人民政府有关部门", "支持、监督各类职业技能教育（培训）学校、机构（基地）的安全生产教学、培训工作", .require⟩
theorem cases_bc112a34703f_41 : Cases norm_bc112a34703f_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　自然资源主管部门不得在城镇人口密集区批准新建、改建、扩建生产和储存易燃易爆物品、危险化学品的工厂、仓库。 -/
def norm_bc112a34703f_44 : Norm := ⟨"自然资源主管部门", "在城镇人口密集区批准新建、改建、扩建生产和储存易燃易爆物品、危险化学品的工厂、仓库", .forbid⟩
theorem cases_bc112a34703f_44 : Cases norm_bc112a34703f_44 .opposed .aligned := prohibition _ _

/- 原文节选　第五十二条　生产经营单位应当按照规定建立生产安全风险警示和预防应急公告制度，完善风险排查、评估、预警和防控机制，加强风险预控管理。 -/
def norm_bc112a34703f_52 : Norm := ⟨"生产经营单位", "按照规定建立生产安全风险警示和预防应急公告制度，完善风险排查、评估、预警和防控机制，加强风险预控管理", .require⟩
theorem cases_bc112a34703f_52 : Cases norm_bc112a34703f_52 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　生产经营单位应当制定本单位生产安全事故应急救援预案，与所在地县以上人民政府组织制定的生产安全事故应急救援预案相衔接，并根据本单位存在的危险源和风险等因素制定并及时修订事故应急预案。 -/
def norm_bc112a34703f_53 : Norm := ⟨"生产经营单位", "制定本单位生产安全事故应急救援预案，与所在地县以上人民政府组织制定的生产安全事故应急救援预案相衔接，并根据本单位存在的危险源和风险等因素制定并及时修订事故应急预案", .require⟩
theorem cases_bc112a34703f_53 : Cases norm_bc112a34703f_53 .aligned .opposed := obligation _ _

/- 《辽宁省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1fe96b7364be
-/
/- 原文节选　第八条　各级人民政府应当加强本行政区域的宗教工作，建立健全宗教工作机制，保障工作力量和必要的工作条件，落实宗教工作责任制，推动联合执法和基层综合执法，提升宗教事务治理能力。 -/
def norm_882c7199b59d_8 : Norm := ⟨"各级人民政府", "加强本行政区域的宗教工作，建立健全宗教工作机制，保障工作力量和必要的工作条件，落实宗教工作责任制，推动联合执法和基层综合执法，提升宗教事务治理能力", .require⟩
theorem cases_882c7199b59d_8 : Cases norm_882c7199b59d_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　宗教团体应当建立健全规章制度，规范宗教教务活动，组织引导宗教院校、宗教活动场所、宗教教职人员依法开展活动，对宗教教职人员和信教公民进行爱国主义和法治教育，维护宗教教职人员和信教公民的合法权益。 -/
def norm_882c7199b59d_9 : Norm := ⟨"宗教团体", "建立健全规章制度，规范宗教教务活动，组织引导宗教院校、宗教活动场所、宗教教职人员依法开展活动，对宗教教职人员和信教公民进行爱国主义和法治教育，维护宗教教职人员和信教公民的合法权益", .require⟩
theorem cases_882c7199b59d_9 : Cases norm_882c7199b59d_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　宗教团体应当按照全国性宗教团体制定的宗教教职人员认定办法，认定宗教教职人员，并报宗教事务部门备案。 -/
def norm_882c7199b59d_10 : Norm := ⟨"宗教团体", "按照全国性宗教团体制定的宗教教职人员认定办法，认定宗教教职人员，并报宗教事务部门备案", .require⟩
theorem cases_882c7199b59d_10 : Cases norm_882c7199b59d_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　宗教团体应当进行宗教文化、宗教典籍研究，开展宗教思想建设，深入挖掘教义教规中有利于社会和谐、时代进步、健康文明的内容，对教义教规作出符合当代中国发展进步要求、符合中华优秀传统文化的阐释。 -/
def norm_882c7199b59d_11 : Norm := ⟨"宗教团体", "进行宗教文化、宗教典籍研究，开展宗教思想建设，深入挖掘教义教规中有利于社会和谐、时代进步、健康文明的内容，对教义教规作出符合当代中国发展进步要求、符合中华优秀传统文化的阐释", .require⟩
theorem cases_882c7199b59d_11 : Cases norm_882c7199b59d_11 .aligned .opposed := obligation _ _

/- 《辽宁省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fffe534141
-/
/- 原文节选　第二条　我省行政区域内的一切组织和个人必须遵守本办法。 -/
def norm_20e410d2e192_2 : Norm := ⟨"我省行政区域内的一切组织和个人", "遵守本办法", .require⟩
theorem cases_20e410d2e192_2 : Cases norm_20e410d2e192_2 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县以上人民政府和同级军事机关应当根据国家规定的城市防护类别和标准，实行分类防护。 -/
def norm_20e410d2e192_7 : Norm := ⟨"县以上人民政府和同级军事机关", "根据国家规定的城市防护类别和标准，实行分类防护", .require⟩
theorem cases_20e410d2e192_7 : Cases norm_20e410d2e192_7 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县以上人民政府应当根据人民防空需要，组织有关部门建立群众防空组织。 -/
def norm_20e410d2e192_16 : Norm := ⟨"县以上人民政府", "根据人民防空需要，组织有关部门建立群众防空组织", .require⟩
theorem cases_20e410d2e192_16 : Cases norm_20e410d2e192_16 .aligned .opposed := obligation _ _

/- 《辽宁省实施《中华人民共和国促进科技成果转化法》规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286130c3204f
-/
/- 原文节选　第六条　各级人民政府应当支持研究开发、分析测试、检测认证等公共技术服务平台建设，为科技成果转化提供技术集成、共性技术研究开发、中间试验和工业性试验、科技成果系统化和工程化开发、技术推广与示范等服务。 -/
def norm_41c39ffe8a20_6 : Norm := ⟨"各级人民政府", "支持研究开发、分析测试、检测认证等公共技术服务平台建设，为科技成果转化提供技术集成、共性技术研究开发、中间试验和工业性试验、科技成果系统化和工程化开发、技术推广与示范等服务", .require⟩
theorem cases_41c39ffe8a20_6 : Cases norm_41c39ffe8a20_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　省科技行政管理部门应当建立科技成果报告制度和全省统一的科技成果信息服务平台，及时向社会公布科技成果转化情况以及相关知识产权信息，提供科技成果查询、筛选、对接等公益服务。 -/
def norm_41c39ffe8a20_7 : Norm := ⟨"省科技行政管理部门", "建立科技成果报告制度和全省统一的科技成果信息服务平台，及时向社会公布科技成果转化情况以及相关知识产权信息，提供科技成果查询、筛选、对接等公益服务", .require⟩
theorem cases_41c39ffe8a20_7 : Cases norm_41c39ffe8a20_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　各级人民政府应当依照国家有关规定设立科技成果转化基金或者风险基金，其资金来源由各级人民政府、企业、事业单位以及其他组织和个人提供。 -/
def norm_41c39ffe8a20_10 : Norm := ⟨"各级人民政府", "依照国家有关规定设立科技成果转化基金或者风险基金，其资金来源由各级人民政府、企业、事业单位以及其他组织和个人提供", .require⟩
theorem cases_41c39ffe8a20_10 : Cases norm_41c39ffe8a20_10 .aligned .opposed := obligation _ _

/- 《辽宁省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094799925093f
-/
/- 原文节选　第四条　代表应当坚持以人民为中心，践行全过程人民民主，始终同人民群众保持密切联系，忠实代表人民的利益和意志，自觉接受人民监督。 -/
def norm_fb49ccef8641_4 : Norm := ⟨"代表", "坚持以人民为中心，践行全过程人民民主，始终同人民群众保持密切联系，忠实代表人民的利益和意志，自觉接受人民监督", .require⟩
theorem cases_fb49ccef8641_4 : Cases norm_fb49ccef8641_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　代表应当忠于宪法，弘扬宪法精神，维护宪法权威，维护社会主义法制的统一和尊严，为推进全面依法治国、建设更高水平的社会主义法治国家贡献力量。 -/
def norm_fb49ccef8641_5 : Norm := ⟨"代表", "忠于宪法，弘扬宪法精神，维护宪法权威，维护社会主义法制的统一和尊严，为推进全面依法治国、建设更高水平的社会主义法治国家贡献力量", .require⟩
theorem cases_fb49ccef8641_5 : Cases norm_fb49ccef8641_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　代表应当按时出席本级人民代表大会会议。 -/
def norm_fb49ccef8641_7 : Norm := ⟨"代表", "按时出席本级人民代表大会会议", .require⟩
theorem cases_fb49ccef8641_7 : Cases norm_fb49ccef8641_7 .aligned .opposed := obligation _ _

/- 《辽宁省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e4d471932ce
-/
/- 原文节选　第二十条　农村合作金融机构和农村经营管理机构应当建立农民专业合作社信用档案，开展信用评级、授信活动。 -/
def norm_7ce4974ab7a9_20 : Norm := ⟨"农村合作金融机构和农村经营管理机构", "建立农民专业合作社信用档案，开展信用评级、授信活动", .require⟩
theorem cases_7ce4974ab7a9_20 : Cases norm_7ce4974ab7a9_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　农业农村部门以及其他有关部门应当开展农民专业合作社示范工作，培育、推广农民专业合作社先进典型，规范、引导农民专业合作社的发展。 -/
def norm_7ce4974ab7a9_23 : Norm := ⟨"农业农村部门以及其他有关部门", "开展农民专业合作社示范工作，培育、推广农民专业合作社先进典型，规范、引导农民专业合作社的发展", .require⟩
theorem cases_7ce4974ab7a9_23 : Cases norm_7ce4974ab7a9_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　农业农村部门以及其他有关部门应当加强农民专业合作社信息服务网络和市场营销平台建设，提供公共政策咨询，收集和发布农产品价格、市场供求、科技服务等信息。 -/
def norm_7ce4974ab7a9_24 : Norm := ⟨"农业农村部门以及其他有关部门", "加强农民专业合作社信息服务网络和市场营销平台建设，提供公共政策咨询，收集和发布农产品价格、市场供求、科技服务等信息", .require⟩
theorem cases_7ce4974ab7a9_24 : Cases norm_7ce4974ab7a9_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　农业农村部门和其他有关部门及组织应当做好《农民专业合作社法》和相关法律、法规及政策的宣传工作，指导农民专业合作社制定章程，建立健全内部运行机制和财务会计管理等制度，为农民专业合作社免费培训管理人员和其他成员。 -/
def norm_7ce4974ab7a9_25 : Norm := ⟨"农业农村部门和其他有关部门及组织", "做好《农民专业合作社法》和相关法律、法规及政策的宣传工作，指导农民专业合作社制定章程，建立健全内部运行机制和财务会计管理等制度，为农民专业合作社免费培训管理人员和其他成员", .require⟩
theorem cases_7ce4974ab7a9_25 : Cases norm_7ce4974ab7a9_25 .aligned .opposed := obligation _ _

/- 《辽宁省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197968d33952f44
-/
/- 原文节选　第七条　常务委员会应当运用现代信息技术赋能监督工作，依托“辽宁数字人大”等平台，推进人大监督数字化应用，建立健全信息共享和工作协同机制，提高监督工作质量和效率。 -/
def norm_2f9819b82902_7 : Norm := ⟨"常务委员会", "运用现代信息技术赋能监督工作，依托“辽宁数字人大”等平台，推进人大监督数字化应用，建立健全信息共享和工作协同机制，提高监督工作质量和效率", .require⟩
theorem cases_2f9819b82902_7 : Cases norm_2f9819b82902_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　常务委员会应当制定年度监督工作计划，加强工作统筹，对听取和审议专项工作报告、执法检查、专题询问和专题调研等作出安排。 -/
def norm_2f9819b82902_8 : Norm := ⟨"常务委员会", "制定年度监督工作计划，加强工作统筹，对听取和审议专项工作报告、执法检查、专题询问和专题调研等作出安排", .require⟩
theorem cases_2f9819b82902_8 : Cases norm_2f9819b82902_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　常务委员会应当根据本行政区域的实际，围绕关系改革发展稳定大局和群众切身利益、社会普遍关注的重大问题，确定每年听取和审议专项工作报告、执法检查、专题询问、专题调研等监督议题。 -/
def norm_2f9819b82902_9 : Norm := ⟨"常务委员会", "根据本行政区域的实际，围绕关系改革发展稳定大局和群众切身利益、社会普遍关注的重大问题，确定每年听取和审议专项工作报告、执法检查、专题询问、专题调研等监督议题", .require⟩
theorem cases_2f9819b82902_9 : Cases norm_2f9819b82902_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　人民政府应当在每年六月至九月期间，向本级人民代表大会常务委员会报告本年度上一阶段国民经济和社会发展计划的执行情况。 -/
def norm_2f9819b82902_23 : Norm := ⟨"人民政府", "在每年六月至九月期间，向本级人民代表大会常务委员会报告本年度上一阶段国民经济和社会发展计划的执行情况", .require⟩
theorem cases_2f9819b82902_23 : Cases norm_2f9819b82902_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　人民政府发展和改革部门应当在本级人民代表大会常务委员会举行会议审查和批准国民经济和社会发展计划、规划纲要调整方案的一个月前，将国民经济和社会发展计划、规划纲要调整初步方案及说明送交本级人民代表大会有关专门委员会初步审查或者常务委员会有关工作机构征求意见。 -/
def norm_2f9819b82902_26 : Norm := ⟨"人民政府发展和改革部门", "在本级人民代表大会常务委员会举行会议审查和批准国民经济和社会发展计划、规划纲要调整方案的一个月前，将国民经济和社会发展计划、规划纲要调整初步方案及说明送交本级人民代表大会有关专门委员会初步审查或者常务委员会有关工作机构征求意见", .require⟩
theorem cases_2f9819b82902_26 : Cases norm_2f9819b82902_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　常务委员会应当加强对本级人民政府国有资产管理情况的监督，建立健全监督机制，实行全口径、全覆盖国有资产管理情况报告制度。 -/
def norm_2f9819b82902_27 : Norm := ⟨"常务委员会", "加强对本级人民政府国有资产管理情况的监督，建立健全监督机制，实行全口径、全覆盖国有资产管理情况报告制度", .require⟩
theorem cases_2f9819b82902_27 : Cases norm_2f9819b82902_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　人民政府应当采取综合报告与专项报告相结合的方式，每年向本级人民代表大会常务委员会报告上一年度国有资产管理情况。 -/
def norm_2f9819b82902_28 : Norm := ⟨"人民政府", "采取综合报告与专项报告相结合的方式，每年向本级人民代表大会常务委员会报告上一年度国有资产管理情况", .require⟩
theorem cases_2f9819b82902_28 : Cases norm_2f9819b82902_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　常务委员会应当加强对政府债务全口径和全过程监督，建立健全政府债务管理情况报告制度，每年定期听取和审议本级人民政府关于政府债务管理情况报告。 -/
def norm_2f9819b82902_29 : Norm := ⟨"常务委员会", "加强对政府债务全口径和全过程监督，建立健全政府债务管理情况报告制度，每年定期听取和审议本级人民政府关于政府债务管理情况报告", .require⟩
theorem cases_2f9819b82902_29 : Cases norm_2f9819b82902_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　人民政府财政部门应当在常务委员会举行会议的一个月前，将政府债务管理情况报告送交有关专门委员会初步审查或者常务委员会有关工作机构征求意见。 -/
def norm_2f9819b82902_30 : Norm := ⟨"人民政府财政部门", "在常务委员会举行会议的一个月前，将政府债务管理情况报告送交有关专门委员会初步审查或者常务委员会有关工作机构征求意见", .require⟩
theorem cases_2f9819b82902_30 : Cases norm_2f9819b82902_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　常务委员会应当围绕听取和审议政府债务管理情况报告，结合人民代表大会代表议案建议、审计查出的问题、人民群众反映的政府债务突出问题等，开展专题调研，形成政府债务监督调研报告，由常务委员会有关工作机构负责人向常务委员会报告。 -/
def norm_2f9819b82902_31 : Norm := ⟨"常务委员会", "围绕听取和审议政府债务管理情况报告，结合人民代表大会代表议案建议、审计查出的问题、人民群众反映的政府债务突出问题等，开展专题调研，形成政府债务监督调研报告，由常务委员会有关工作机构负责人向常务委员会报告", .require⟩
theorem cases_2f9819b82902_31 : Cases norm_2f9819b82902_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　常务委员会应当按照有关规定，对地方金融工作进行监督，建立健全金融工作情况报告制度。 -/
def norm_2f9819b82902_32 : Norm := ⟨"常务委员会", "按照有关规定，对地方金融工作进行监督，建立健全金融工作情况报告制度", .require⟩
theorem cases_2f9819b82902_32 : Cases norm_2f9819b82902_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　常务委员会应当运用现代信息技术开展财经联网监督，建立健全信息共享和工作贯通协调机制，提高财政经济工作监督效能。 -/
def norm_2f9819b82902_34 : Norm := ⟨"常务委员会", "运用现代信息技术开展财经联网监督，建立健全信息共享和工作贯通协调机制，提高财政经济工作监督效能", .require⟩
theorem cases_2f9819b82902_34 : Cases norm_2f9819b82902_34 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　常务委员会应当每年听取和审议备案审查工作情况报告。 -/
def norm_2f9819b82902_48 : Norm := ⟨"常务委员会", "每年听取和审议备案审查工作情况报告", .require⟩
theorem cases_2f9819b82902_48 : Cases norm_2f9819b82902_48 .aligned .opposed := obligation _ _

/- 原文节选　第六十一条　调查委员会成员应当不少于五人。 -/
def norm_2f9819b82902_61 : Norm := ⟨"调查委员会成员", "不少于五人", .require⟩
theorem cases_2f9819b82902_61 : Cases norm_2f9819b82902_61 .aligned .opposed := obligation _ _

/- 原文节选　第六十三条　调查委员会应当在调查结束后及时向产生它的常务委员会提出调查报告。 -/
def norm_2f9819b82902_63 : Norm := ⟨"调查委员会", "在调查结束后及时向产生它的常务委员会提出调查报告", .require⟩
theorem cases_2f9819b82902_63 : Cases norm_2f9819b82902_63 .aligned .opposed := obligation _ _

/- 《辽宁省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0991362e2058
-/
/- 原文节选　第二十八条　自然资源主管部门应当会同农业农村、生态环境等有关部门建立土地执法部门协作、区域协作机制，通过信息共享、情况通报、联合执法等形式进行监督检查。 -/
def norm_95eea9813571_28 : Norm := ⟨"自然资源主管部门", "会同农业农村、生态环境等有关部门建立土地执法部门协作、区域协作机制，通过信息共享、情况通报、联合执法等形式进行监督检查", .require⟩
theorem cases_95eea9813571_28 : Cases norm_95eea9813571_28 .aligned .opposed := obligation _ _

/- 《辽宁省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe2d133f4b
-/
/- 原文节选　第四十五条　城乡规划主管部门应当建立城乡规划监测系统，完善城乡规划信息平台，设立、公布监督举报电话和电子信箱，主动接受公众对城乡规划实施情况的监督。 -/
def norm_13dc0411ae5a_45 : Norm := ⟨"城乡规划主管部门", "建立城乡规划监测系统，完善城乡规划信息平台，设立、公布监督举报电话和电子信箱，主动接受公众对城乡规划实施情况的监督", .require⟩
theorem cases_13dc0411ae5a_45 : Cases norm_13dc0411ae5a_45 .aligned .opposed := obligation _ _

/- 《辽宁省实施《中华人民共和国工会法》规定》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a1b1376ce734f
-/
/- 原文节选　第十五条　企业应当依法建立职工代表大会制度。 -/
def norm_d70e081f13f4_15 : Norm := ⟨"企业", "依法建立职工代表大会制度", .require⟩
theorem cases_d70e081f13f4_15 : Cases norm_d70e081f13f4_15 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　县级以上各级人民政府人力资源社会保障行政部门应当会同同级工会和企业方面的代表，建立劳动关系三方协商机制。 -/
def norm_d70e081f13f4_34 : Norm := ⟨"县级以上各级人民政府人力资源社会保障行政部门", "会同同级工会和企业方面的代表，建立劳动关系三方协商机制", .require⟩
theorem cases_d70e081f13f4_34 : Cases norm_d70e081f13f4_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　县级以上各级人民政府和用人单位应当为工会提供办公、会议、文化、体育等活动的场所和设施，并负责其维修。 -/
def norm_d70e081f13f4_38 : Norm := ⟨"县级以上各级人民政府和用人单位", "为工会提供办公、会议、文化、体育等活动的场所和设施，并负责其维修", .require⟩
theorem cases_d70e081f13f4_38 : Cases norm_d70e081f13f4_38 .aligned .opposed := obligation _ _

/- 《辽宁省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286462152352
-/
/- 原文节选　第十三条　各级人民政府及有关部门应当把生活困难的归侨、侨眷纳入当地扶贫计划，优先扶持其发展生产，帮助解决生活困难，并在资金、技术等方面予以支持。 -/
def norm_81124c499603_13 : Norm := ⟨"各级人民政府及有关部门", "把生活困难的归侨、侨眷纳入当地扶贫计划，优先扶持其发展生产，帮助解决生活困难，并在资金、技术等方面予以支持", .require⟩
theorem cases_81124c499603_13 : Cases norm_81124c499603_13 .aligned .opposed := obligation _ _

/- 《辽宁省实施《中华人民共和国未成年人保护法》规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128097b3d4b58
-/
/- 原文节选　第九条　学校应当配备健康指导教师，对未成年学生进行生理和心理健康教育。 -/
def norm_af323d6bc0c2_9 : Norm := ⟨"学校", "配备健康指导教师，对未成年学生进行生理和心理健康教育", .require⟩
theorem cases_af323d6bc0c2_9 : Cases norm_af323d6bc0c2_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　食品安全监督管理和城市行政综合执法等部门应当对学校周围的食品销售、餐饮服务和文具、玩具用品的摊点，依法严格监督管理。 -/
def norm_af323d6bc0c2_22 : Norm := ⟨"食品安全监督管理和城市行政综合执法等部门", "对学校周围的食品销售、餐饮服务和文具、玩具用品的摊点，依法严格监督管理", .require⟩
theorem cases_af323d6bc0c2_22 : Cases norm_af323d6bc0c2_22 .aligned .opposed := obligation _ _

/- 《辽宁省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807eb3249ce
-/
/- 原文节选　第九条　省财政部门应当对自治县区域内农业产业化龙头企业和对自治县经济发展有带动作用的企业技术改造项目，给予贷款贴息支持。 -/
def norm_4d8ffbd0de34_9 : Norm := ⟨"省财政部门", "对自治县区域内农业产业化龙头企业和对自治县经济发展有带动作用的企业技术改造项目，给予贷款贴息支持", .require⟩
theorem cases_4d8ffbd0de34_9 : Cases norm_4d8ffbd0de34_9 .aligned .opposed := obligation _ _

/- 《辽宁省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a490319aa
-/
/- 原文节选　第五条　县级以上人民政府应当加强对气象工作的领导，将气象事业纳入本级国民经济和社会发展计划，应由地方承担的气象事业经费纳入本级财政预算。 -/
def norm_65e28550e7d9_5 : Norm := ⟨"县级以上人民政府", "加强对气象工作的领导，将气象事业纳入本级国民经济和社会发展计划，应由地方承担的气象事业经费纳入本级财政预算", .require⟩
theorem cases_65e28550e7d9_5 : Cases norm_65e28550e7d9_5 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　各级气象主管机构应当加强气象资料共享的管理工作。 -/
def norm_65e28550e7d9_14 : Norm := ⟨"各级气象主管机构", "加强气象资料共享的管理工作", .require⟩
theorem cases_65e28550e7d9_14 : Cases norm_65e28550e7d9_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级以上人民政府应当将人工影响天气工作纳入当地抗灾计划，加强基地建设，保障作业条件，根据实际情况有计划地开展人工影响天气工作。 -/
def norm_65e28550e7d9_16 : Norm := ⟨"县级以上人民政府", "将人工影响天气工作纳入当地抗灾计划，加强基地建设，保障作业条件，根据实际情况有计划地开展人工影响天气工作", .require⟩
theorem cases_65e28550e7d9_16 : Cases norm_65e28550e7d9_16 .aligned .opposed := obligation _ _

/- 《辽宁省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c1e1cb0018c1ff485120d87
-/
/- 原文节选　第五条　各级水行政主管部门应当建立水政监察制度。 -/
def norm_4f3523a4c652_5 : Norm := ⟨"各级水行政主管部门", "建立水政监察制度", .require⟩
theorem cases_4f3523a4c652_5 : Cases norm_4f3523a4c652_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　各级人民政府其他有关部门应当按照政府职责分工，协同水行政主管部门负责有关的水资源管理、保护和防治水害工作。 -/
def norm_4f3523a4c652_6 : Norm := ⟨"各级人民政府其他有关部门", "按照政府职责分工，协同水行政主管部门负责有关的水资源管理、保护和防治水害工作", .require⟩
theorem cases_4f3523a4c652_6 : Cases norm_4f3523a4c652_6 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　各单位应当加强水污染的防治工作，保护和改善水质。 -/
def norm_4f3523a4c652_13 : Norm := ⟨"各单位", "加强水污染的防治工作，保护和改善水质", .require⟩
theorem cases_4f3523a4c652_13 : Cases norm_4f3523a4c652_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　各级人民政府应当采取有力措施，做好防汛抗旱工作。 -/
def norm_4f3523a4c652_26 : Norm := ⟨"各级人民政府", "采取有力措施，做好防汛抗旱工作", .require⟩
theorem cases_4f3523a4c652_26 : Cases norm_4f3523a4c652_26 .aligned .opposed := obligation _ _

/- 《辽宁省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e474f2f2ce4
-/
/- 原文节选　第五条　各级人民政府应当广泛宣传献血的意义，普及献血的科学知识，开展预防和控制经血液途径传播的疾病的教育。 -/
def norm_cb6714bc0a13_5 : Norm := ⟨"各级人民政府", "广泛宣传献血的意义，普及献血的科学知识，开展预防和控制经血液途径传播的疾病的教育", .require⟩
theorem cases_cb6714bc0a13_5 : Cases norm_cb6714bc0a13_5 .aligned .opposed := obligation _ _

/- 《辽宁省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128681fac26d3
-/
/- 原文节选　第六条　各级人民政府应当加强对本行政区域内矿山安全生产工作的领导，将矿山安全生产科技攻关项目和重大安全技术措施纳入国民经济和社会发展计划，对矿山安全科学技术研究工作给予必要的支持。 -/
def norm_8b7aaf407bf8_6 : Norm := ⟨"各级人民政府", "加强对本行政区域内矿山安全生产工作的领导，将矿山安全生产科技攻关项目和重大安全技术措施纳入国民经济和社会发展计划，对矿山安全科学技术研究工作给予必要的支持", .require⟩
theorem cases_8b7aaf407bf8_6 : Cases norm_8b7aaf407bf8_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　矿山企业必须对机电设备及其防护装置、安全检测仪器定期检查、维修和按规定更新，并建立检查、维修档案。 -/
def norm_8b7aaf407bf8_21 : Norm := ⟨"矿山企业", "对机电设备及其防护装置、安全检测仪器定期检查、维修和按规定更新，并建立检查、维修档案", .require⟩
theorem cases_8b7aaf407bf8_21 : Cases norm_8b7aaf407bf8_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　矿山企业必须建立地面和井下防火制度，设置消防设施。 -/
def norm_8b7aaf407bf8_25 : Norm := ⟨"矿山企业", "建立地面和井下防火制度，设置消防设施", .require⟩
theorem cases_8b7aaf407bf8_25 : Cases norm_8b7aaf407bf8_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　矿山企业必须遵守有关安全生产的法律、法规，建立健全安全生产责任制。 -/
def norm_8b7aaf407bf8_35 : Norm := ⟨"矿山企业", "遵守有关安全生产的法律、法规，建立健全安全生产责任制", .require⟩
theorem cases_8b7aaf407bf8_35 : Cases norm_8b7aaf407bf8_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　矿山企业应当有与本企业安全管理工作相适应的机构和人员负责安全管理工作。 -/
def norm_8b7aaf407bf8_37 : Norm := ⟨"矿山企业", "有与本企业安全管理工作相适应的机构和人员负责安全管理工作", .require⟩
theorem cases_8b7aaf407bf8_37 : Cases norm_8b7aaf407bf8_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　矿山企业必须按《辽宁省城镇企业职工工伤保险规定》为职工办理工伤保险。 -/
def norm_8b7aaf407bf8_39 : Norm := ⟨"矿山企业", "按《辽宁省城镇企业职工工伤保险规定》为职工办理工伤保险", .require⟩
theorem cases_8b7aaf407bf8_39 : Cases norm_8b7aaf407bf8_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　矿山企业特种作业人员必须按照国家有关规定经过专业安全培训考核，取得相应的作业证书，方可上岗作业。 -/
def norm_8b7aaf407bf8_42 : Norm := ⟨"矿山企业特种作业人员", "按照国家有关规定经过专业安全培训考核，取得相应的作业证书，方可上岗作业", .require⟩
theorem cases_8b7aaf407bf8_42 : Cases norm_8b7aaf407bf8_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　矿山企业必须每年编制矿山灾害预防和处理计划。 -/
def norm_8b7aaf407bf8_44 : Norm := ⟨"矿山企业", "每年编制矿山灾害预防和处理计划", .require⟩
theorem cases_8b7aaf407bf8_44 : Cases norm_8b7aaf407bf8_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　矿山企业必须按规定向职工发放保障安全生产必需的劳动防护用品和安全防护装备。 -/
def norm_8b7aaf407bf8_45 : Norm := ⟨"矿山企业", "按规定向职工发放保障安全生产必需的劳动防护用品和安全防护装备", .require⟩
theorem cases_8b7aaf407bf8_45 : Cases norm_8b7aaf407bf8_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　矿山企业必须按国家规定提取安全技术措施专项费用，并列入年度财务计划。 -/
def norm_8b7aaf407bf8_46 : Norm := ⟨"矿山企业", "按国家规定提取安全技术措施专项费用，并列入年度财务计划", .require⟩
theorem cases_8b7aaf407bf8_46 : Cases norm_8b7aaf407bf8_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　劳动行政主管部门应当配备与矿山安全监督工作相适应的矿山安全监督员。 -/
def norm_8b7aaf407bf8_48 : Norm := ⟨"劳动行政主管部门", "配备与矿山安全监督工作相适应的矿山安全监督员", .require⟩
theorem cases_8b7aaf407bf8_48 : Cases norm_8b7aaf407bf8_48 .aligned .opposed := obligation _ _

/- 《辽宁省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a72572901
-/
/- 原文节选　第十三条　各级野生动物主管部门应当组织对野生动物资源的调查，建立野生动物资源档案，掌握野生动物资源增减情况。 -/
def norm_031e4642103b_13 : Norm := ⟨"各级野生动物主管部门", "组织对野生动物资源的调查，建立野生动物资源档案，掌握野生动物资源增减情况", .require⟩
theorem cases_031e4642103b_13 : Cases norm_031e4642103b_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　驯养繁殖野生动物的单位和个人必须持有驯养繁殖许可证。 -/
def norm_031e4642103b_14 : Norm := ⟨"驯养繁殖野生动物的单位和个人", "持有驯养繁殖许可证", .require⟩
theorem cases_031e4642103b_14 : Cases norm_031e4642103b_14 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县以上野生动物主管部门应当根据当地野生动物的资源情况和繁殖期，规定禁猎期，并报省野生动物主管部门备案。 -/
def norm_031e4642103b_18 : Norm := ⟨"县以上野生动物主管部门", "根据当地野生动物的资源情况和繁殖期，规定禁猎期，并报省野生动物主管部门备案", .require⟩
theorem cases_031e4642103b_18 : Cases norm_031e4642103b_18 .aligned .opposed := obligation _ _

/- 《辽宁省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723a6467775954
-/
/- 原文节选　第四条　各级人民政府必须认真贯彻安全第一、常备不懈、以防为主、全力抢险的防洪方针，制定措施，实行行政首长负责制和分级分部门责任制。 -/
def norm_74cae7631d21_4 : Norm := ⟨"各级人民政府", "认真贯彻安全第一、常备不懈、以防为主、全力抢险的防洪方针，制定措施，实行行政首长负责制和分级分部门责任制", .require⟩
theorem cases_74cae7631d21_4 : Cases norm_74cae7631d21_4 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县以上人民政府应当把山体滑坡、崩塌、泥石流的防治纳入区域性防洪规划，划定重点防治区，加强观测、预警、预报设施建设，制定和落实避险、逃险方案。 -/
def norm_74cae7631d21_9 : Norm := ⟨"县以上人民政府", "把山体滑坡、崩塌、泥石流的防治纳入区域性防洪规划，划定重点防治区，加强观测、预警、预报设施建设，制定和落实避险、逃险方案", .require⟩
theorem cases_74cae7631d21_9 : Cases norm_74cae7631d21_9 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县以上水行政主管部门和其他有关部门应当根据防洪规划，制定河道整治、涝区治理和城市排涝设施建设的年度计划，报本级人民政府批准后组织实施。 -/
def norm_74cae7631d21_15 : Norm := ⟨"县以上水行政主管部门和其他有关部门", "根据防洪规划，制定河道整治、涝区治理和城市排涝设施建设的年度计划，报本级人民政府批准后组织实施", .require⟩
theorem cases_74cae7631d21_15 : Cases norm_74cae7631d21_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　有防洪任务的县以上人民政府应当组织水行政主管部门、其他有关部门和地区在制定防洪规划或者防御洪水方案时划定洪泛区、蓄滞洪区和防洪保护区的范围，并报请省人民政府按照国务院规定的权限批准后予以公告。 -/
def norm_74cae7631d21_23 : Norm := ⟨"有防洪任务的县以上人民政府", "组织水行政主管部门、其他有关部门和地区在制定防洪规划或者防御洪水方案时划定洪泛区、蓄滞洪区和防洪保护区的范围，并报请省人民政府按照国务院规定的权限批准后予以公告", .require⟩
theorem cases_74cae7631d21_23 : Cases norm_74cae7631d21_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　蓄滞洪区所在地的县以上人民政府应当组织有关部门采取防洪避洪措施，编制并落实蓄滞洪区安全转移方案。 -/
def norm_74cae7631d21_24 : Norm := ⟨"蓄滞洪区所在地的县以上人民政府", "组织有关部门采取防洪避洪措施，编制并落实蓄滞洪区安全转移方案", .require⟩
theorem cases_74cae7631d21_24 : Cases norm_74cae7631d21_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县以上人民政府应当组织水行政主管部门、其他有关部门和地区，按照国家和省的规定，划定防洪工程设施的管理和保护范围。 -/
def norm_74cae7631d21_25 : Norm := ⟨"县以上人民政府", "组织水行政主管部门、其他有关部门和地区，按照国家和省的规定，划定防洪工程设施的管理和保护范围", .require⟩
theorem cases_74cae7631d21_25 : Cases norm_74cae7631d21_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　各级人民政府应当组织水行政主管部门和有关部门加强防洪工程设施的定期检查和监督管理。 -/
def norm_74cae7631d21_26 : Norm := ⟨"各级人民政府", "组织水行政主管部门和有关部门加强防洪工程设施的定期检查和监督管理", .require⟩
theorem cases_74cae7631d21_26 : Cases norm_74cae7631d21_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　各级人民政府应当组织有关部门做好防汛物资的储备工作。 -/
def norm_74cae7631d21_29 : Norm := ⟨"各级人民政府", "组织有关部门做好防汛物资的储备工作", .require⟩
theorem cases_74cae7631d21_29 : Cases norm_74cae7631d21_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　各级人民政府应当保证实施防洪规划和年度计划所需的资金。 -/
def norm_74cae7631d21_35 : Norm := ⟨"各级人民政府", "保证实施防洪规划和年度计划所需的资金", .require⟩
theorem cases_74cae7631d21_35 : Cases norm_74cae7631d21_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　县以上人民政府和有关部门应当根据国务院和省人民政府的规定筹集水利建设基金。 -/
def norm_74cae7631d21_36 : Norm := ⟨"县以上人民政府和有关部门", "根据国务院和省人民政府的规定筹集水利建设基金", .require⟩
theorem cases_74cae7631d21_36 : Cases norm_74cae7631d21_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　单位和个人应当按照国家和省的规定缴纳河道工程修建维护费。 -/
def norm_74cae7631d21_37 : Norm := ⟨"单位和个人", "按照国家和省的规定缴纳河道工程修建维护费", .require⟩
theorem cases_74cae7631d21_37 : Cases norm_74cae7631d21_37 .aligned .opposed := obligation _ _

/- 《辽宁省客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a3c75839
-/
/- 原文节选　第二十六条　巡游车经营者应当根据实际情况组建或者接入出租汽车电召服务平台，安装和使用经道路运输管理机构备案的运营商提供的电召服务终端软件，提供电召服务。 -/
def norm_88b55be550a7_26 : Norm := ⟨"巡游车经营者", "根据实际情况组建或者接入出租汽车电召服务平台，安装和使用经道路运输管理机构备案的运营商提供的电召服务终端软件，提供电召服务", .require⟩
theorem cases_88b55be550a7_26 : Cases norm_88b55be550a7_26 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　交通行政主管部门应当组织建立出租汽车服务管理信息系统，完善指挥调度、服务评价和监督管理体系，推动出租汽车服务管理信息系统与巡游车电召服务平台、网约车服务平台的信息互联互通，逐步实现对出租汽车运营服务的完整记录、及时跟踪和全过程监管。 -/
def norm_88b55be550a7_41 : Norm := ⟨"交通行政主管部门", "组织建立出租汽车服务管理信息系统，完善指挥调度、服务评价和监督管理体系，推动出租汽车服务管理信息系统与巡游车电召服务平台、网约车服务平台的信息互联互通，逐步实现对出租汽车运营服务的完整记录、及时跟踪和全过程监管", .require⟩
theorem cases_88b55be550a7_41 : Cases norm_88b55be550a7_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　价格行政主管部门应当会同交通行政主管部门，按照有关规定综合考虑巡游车行业定位、运营成本、居民和驾驶员收入水平、交通状况、服务质量等因素，制定、及时调整巡游车运价水平和结构,建立巡游车运价动态调整机制。 -/
def norm_88b55be550a7_42 : Norm := ⟨"价格行政主管部门", "会同交通行政主管部门，按照有关规定综合考虑巡游车行业定位、运营成本、居民和驾驶员收入水平、交通状况、服务质量等因素，制定、及时调整巡游车运价水平和结构,建立巡游车运价动态调整机制", .require⟩
theorem cases_88b55be550a7_42 : Cases norm_88b55be550a7_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　道路运输管理机构应当向社会宣传客运出租汽车发展政策，发布客运出租汽车运力投放、运力结构、车辆维修网点等信息，按照规定对出租汽车实施年度审验。 -/
def norm_88b55be550a7_43 : Norm := ⟨"道路运输管理机构", "向社会宣传客运出租汽车发展政策，发布客运出租汽车运力投放、运力结构、车辆维修网点等信息，按照规定对出租汽车实施年度审验", .require⟩
theorem cases_88b55be550a7_43 : Cases norm_88b55be550a7_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　道路运输管理机构应当对客运出租汽车经营活动进行监督检查，建立和完善出租汽车经营者和驾驶员服务质量信誉考核管理制度，定期向社会公布服务质量信誉考核结果,并将其作为经营延续、车辆更新和市场准入退出的重要依据。 -/
def norm_88b55be550a7_44 : Norm := ⟨"道路运输管理机构", "对客运出租汽车经营活动进行监督检查，建立和完善出租汽车经营者和驾驶员服务质量信誉考核管理制度，定期向社会公布服务质量信誉考核结果,并将其作为经营延续、车辆更新和市场准入退出的重要依据", .require⟩
theorem cases_88b55be550a7_44 : Cases norm_88b55be550a7_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　交通行政主管部门和道路运输管理机构及其工作人员不得参与客运出租汽车经营活动。 -/
def norm_88b55be550a7_48 : Norm := ⟨"交通行政主管部门和道路运输管理机构及其工作人员", "参与客运出租汽车经营活动", .forbid⟩
theorem cases_88b55be550a7_48 : Cases norm_88b55be550a7_48 .opposed .aligned := prohibition _ _

/- 原文节选　第四十九条　道路运输管理机构应当建立投诉举报制度，公开投诉举报方式，及时受理投诉、举报。 -/
def norm_88b55be550a7_49 : Norm := ⟨"道路运输管理机构", "建立投诉举报制度，公开投诉举报方式，及时受理投诉、举报", .require⟩
theorem cases_88b55be550a7_49 : Cases norm_88b55be550a7_49 .aligned .opposed := obligation _ _

end LocalLaw.Duty
