import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《河南省测绘条例》
https://flk.npc.gov.cn/detail?id=ff8081819951068f0199516af1670720
-/
/- 原文节选　第四条　县级以上人民政府应当加强对测绘工作的领导，将测绘事业纳入本级国民经济和社会发展规划，推动测绘数据资源共享和应用，推进地理信息产业发展，协调解决测绘事业发展中的重大问题。 -/
def norm_8d56befcd458_4 : Norm := ⟨"县级以上人民政府", "加强对测绘工作的领导，将测绘事业纳入本级国民经济和社会发展规划，推动测绘数据资源共享和应用，推进地理信息产业发展，协调解决测绘事业发展中的重大问题", .require⟩
theorem cases_8d56befcd458_4 : Cases norm_8d56befcd458_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级以上人民政府及其有关部门应当加强对测绘工作的宣传，营造全社会支持、关心、配合测绘工作的良好氛围，提升测绘工作的社会认知度和影响力。 -/
def norm_8d56befcd458_7 : Norm := ⟨"县级以上人民政府及其有关部门", "加强对测绘工作的宣传，营造全社会支持、关心、配合测绘工作的良好氛围，提升测绘工作的社会认知度和影响力", .require⟩
theorem cases_8d56befcd458_7 : Cases norm_8d56befcd458_7 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　省人民政府测绘地理信息主管部门应当会同本级人民政府其他有关部门，按照统筹建设、资源共享的原则，建立统一的卫星导航定位基准服务系统，并向社会免费提供导航定位基准信息公共服务。 -/
def norm_8d56befcd458_12 : Norm := ⟨"省人民政府测绘地理信息主管部门", "会同本级人民政府其他有关部门，按照统筹建设、资源共享的原则，建立统一的卫星导航定位基准服务系统，并向社会免费提供导航定位基准信息公共服务", .require⟩
theorem cases_8d56befcd458_12 : Cases norm_8d56befcd458_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级以上人民政府测绘地理信息主管部门应当会同其他有关部门，根据国家和上一级人民政府的基础测绘规划、国土空间总体规划，组织编制本行政区域的基础测绘规划，报本级人民政府批准后实施。 -/
def norm_8d56befcd458_21 : Norm := ⟨"县级以上人民政府测绘地理信息主管部门", "会同其他有关部门，根据国家和上一级人民政府的基础测绘规划、国土空间总体规划，组织编制本行政区域的基础测绘规划，报本级人民政府批准后实施", .require⟩
theorem cases_8d56befcd458_21 : Cases norm_8d56befcd458_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县级以上人民政府发展改革部门应当会同测绘地理信息主管部门，根据本行政区域的基础测绘规划编制本级基础测绘年度计划，纳入本级国民经济和社会发展年度计划，并分别报上一级部门备案。 -/
def norm_8d56befcd458_22 : Norm := ⟨"县级以上人民政府发展改革部门", "会同测绘地理信息主管部门，根据本行政区域的基础测绘规划编制本级基础测绘年度计划，纳入本级国民经济和社会发展年度计划，并分别报上一级部门备案", .require⟩
theorem cases_8d56befcd458_22 : Cases norm_8d56befcd458_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县级以上人民政府测绘地理信息主管部门应当建立基础测绘成果更新需求评估机制，定期收集相关部门和公众对基础测绘成果更新的需求，根据评估结果动态调整更新计划。 -/
def norm_8d56befcd458_24 : Norm := ⟨"县级以上人民政府测绘地理信息主管部门", "建立基础测绘成果更新需求评估机制，定期收集相关部门和公众对基础测绘成果更新的需求，根据评估结果动态调整更新计划", .require⟩
theorem cases_8d56befcd458_24 : Cases norm_8d56befcd458_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　县级以上人民政府测绘地理信息主管部门应当建立健全应急测绘保障机制，制定应急测绘保障预案，开展应急测绘保障演练，并根据应急工作需要及时提供测绘成果和应急测绘保障。 -/
def norm_8d56befcd458_26 : Norm := ⟨"县级以上人民政府测绘地理信息主管部门", "建立健全应急测绘保障机制，制定应急测绘保障预案，开展应急测绘保障演练，并根据应急工作需要及时提供测绘成果和应急测绘保障", .require⟩
theorem cases_8d56befcd458_26 : Cases norm_8d56befcd458_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　测绘成果保管单位应当采取措施保障测绘成果资料的完整和安全，对基础测绘成果资料实行异地备份存放制度，并按照国家有关规定向社会公开和提供利用。 -/
def norm_8d56befcd458_33 : Norm := ⟨"测绘成果保管单位", "采取措施保障测绘成果资料的完整和安全，对基础测绘成果资料实行异地备份存放制度，并按照国家有关规定向社会公开和提供利用", .require⟩
theorem cases_8d56befcd458_33 : Cases norm_8d56befcd458_33 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　县级以上人民政府应当支持测绘地理信息主管部门加快建设高速泛在、天地一体、云网融合、安全可控的新型测绘地理信息基础设施和网络，推进测绘事业转型升级和地理信息产业发展，推动构建以测绘地理信息为时空基底的数字政府、数字经济、数字社会体系，为数智强省建设提供支撑。 -/
def norm_8d56befcd458_40 : Norm := ⟨"县级以上人民政府", "支持测绘地理信息主管部门加快建设高速泛在、天地一体、云网融合、安全可控的新型测绘地理信息基础设施和网络，推进测绘事业转型升级和地理信息产业发展，推动构建以测绘地理信息为时空基底的数字政府、数字经济、数字社会体系，为数智强省建设提供支撑", .require⟩
theorem cases_8d56befcd458_40 : Cases norm_8d56befcd458_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　县级以上人民政府应当加强对测绘地理信息数据资源共享和交换工作的领导，建立健全政府部门间地理信息资源共建共享机制，提高数据资源共享水平。 -/
def norm_8d56befcd458_41 : Norm := ⟨"县级以上人民政府", "加强对测绘地理信息数据资源共享和交换工作的领导，建立健全政府部门间地理信息资源共建共享机制，提高数据资源共享水平", .require⟩
theorem cases_8d56befcd458_41 : Cases norm_8d56befcd458_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　县级以上人民政府测绘地理信息主管部门应当组织编制和加工多尺度、多类型的公众版测绘成果，推动测绘地理信息数据安全有序开放和高效流通，促进测绘地理信息在位置服务、精准农业、低空经济、平台经济、智能网联汽车等新业态中应用。 -/
def norm_8d56befcd458_44 : Norm := ⟨"县级以上人民政府测绘地理信息主管部门", "组织编制和加工多尺度、多类型的公众版测绘成果，推动测绘地理信息数据安全有序开放和高效流通，促进测绘地理信息在位置服务、精准农业、低空经济、平台经济、智能网联汽车等新业态中应用", .require⟩
theorem cases_8d56befcd458_44 : Cases norm_8d56befcd458_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　县级以上人民政府测绘地理信息主管部门应当完善北斗导航、实景三维等低空基础设施建设，推动测绘地理信息数据与低空经济相关数据融合，为低空飞行器的航路规划、设施布局、导航定位、运行监管等提供精准地理信息服务，助力低空经济高质量发展。 -/
def norm_8d56befcd458_45 : Norm := ⟨"县级以上人民政府测绘地理信息主管部门", "完善北斗导航、实景三维等低空基础设施建设，推动测绘地理信息数据与低空经济相关数据融合，为低空飞行器的航路规划、设施布局、导航定位、运行监管等提供精准地理信息服务，助力低空经济高质量发展", .require⟩
theorem cases_8d56befcd458_45 : Cases norm_8d56befcd458_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　县级以上人民政府测绘地理信息主管部门应当加快建设新一代地理信息公共服务平台，提升地理信息开放水平。 -/
def norm_8d56befcd458_46 : Norm := ⟨"县级以上人民政府测绘地理信息主管部门", "加快建设新一代地理信息公共服务平台，提升地理信息开放水平", .require⟩
theorem cases_8d56befcd458_46 : Cases norm_8d56befcd458_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　县级以上人民政府及其有关部门应当在数字政府、智慧城市等建设中加大地理信息新技术、新产品、新服务的推广应用力度，推动地理信息科学技术的创新和进步。 -/
def norm_8d56befcd458_47 : Norm := ⟨"县级以上人民政府及其有关部门", "在数字政府、智慧城市等建设中加大地理信息新技术、新产品、新服务的推广应用力度，推动地理信息科学技术的创新和进步", .require⟩
theorem cases_8d56befcd458_47 : Cases norm_8d56befcd458_47 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　县级以上人民政府测绘地理信息主管部门应当会同保密、国家安全等有关部门建立地理信息安全管理制度和技术防控体系，并加强对地理信息安全的监督管理。 -/
def norm_8d56befcd458_48 : Norm := ⟨"县级以上人民政府测绘地理信息主管部门", "会同保密、国家安全等有关部门建立地理信息安全管理制度和技术防控体系，并加强对地理信息安全的监督管理", .require⟩
theorem cases_8d56befcd458_48 : Cases norm_8d56befcd458_48 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　县级以上人民政府测绘地理信息主管部门应当建立测绘成果质量监督检查制度，制定随机抽查事项清单，每年按比例随机抽查测绘成果质量，并向社会公布监督检查结果。 -/
def norm_8d56befcd458_51 : Norm := ⟨"县级以上人民政府测绘地理信息主管部门", "建立测绘成果质量监督检查制度，制定随机抽查事项清单，每年按比例随机抽查测绘成果质量，并向社会公布监督检查结果", .require⟩
theorem cases_8d56befcd458_51 : Cases norm_8d56befcd458_51 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　县级以上人民政府测绘地理信息主管部门应当对测绘单位实行信用管理，强化信用监管，及时归集测绘单位信用信息，共享至同级信用信息平台，并依法予以公示。 -/
def norm_8d56befcd458_53 : Norm := ⟨"县级以上人民政府测绘地理信息主管部门", "对测绘单位实行信用管理，强化信用监管，及时归集测绘单位信用信息，共享至同级信用信息平台，并依法予以公示", .require⟩
theorem cases_8d56befcd458_53 : Cases norm_8d56befcd458_53 .aligned .opposed := obligation _ _

/- 《河南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d360fc1293
-/
/- 原文节选　第二十条　装饰装修业的经营者应当与消费者约定装饰装修材料、施工时限、施工质量、保修期限、费用结算、违约责任等内容。 -/
def norm_c45a9b0f604d_20 : Norm := ⟨"装饰装修业的经营者", "与消费者约定装饰装修材料、施工时限、施工质量、保修期限、费用结算、违约责任等内容", .require⟩
theorem cases_c45a9b0f604d_20 : Cases norm_c45a9b0f604d_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　汽车经营者应当与消费者约定维护、修理、更换、退货以及损失赔偿等事项，建立与销售规模相适应的、具备相应资质的维修服务组织。 -/
def norm_c45a9b0f604d_21 : Norm := ⟨"汽车经营者", "与消费者约定维护、修理、更换、退货以及损失赔偿等事项，建立与销售规模相适应的、具备相应资质的维修服务组织", .require⟩
theorem cases_c45a9b0f604d_21 : Cases norm_c45a9b0f604d_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　食品经营者应当具备法律、法规规定的食品安全条件，按照国家食品安全标准和要求向消费者提供食品。 -/
def norm_c45a9b0f604d_25 : Norm := ⟨"食品经营者", "具备法律、法规规定的食品安全条件，按照国家食品安全标准和要求向消费者提供食品", .require⟩
theorem cases_c45a9b0f604d_25 : Cases norm_c45a9b0f604d_25 .aligned .opposed := obligation _ _

/- 《河南省消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e38867db6
-/
/- 原文节选　第五条　各级人民政府应当组织开展经常性的消防法律、法规宣传教育，普及消防知识，增强公民的消防安全意识和消防法制观念。 -/
def norm_c61207ddad50_5 : Norm := ⟨"各级人民政府", "组织开展经常性的消防法律、法规宣传教育，普及消防知识，增强公民的消防安全意识和消防法制观念", .require⟩
theorem cases_c61207ddad50_5 : Cases norm_c61207ddad50_5 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级以上人民政府有关部门应当加强本部门、本系统消防安全管理，定期组织消防安全检查，依法督促所属单位消除火灾隐患。 -/
def norm_c61207ddad50_12 : Norm := ⟨"县级以上人民政府有关部门", "加强本部门、本系统消防安全管理，定期组织消防安全检查，依法督促所属单位消除火灾隐患", .require⟩
theorem cases_c61207ddad50_12 : Cases norm_c61207ddad50_12 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　各级人民政府应当根据本地经济社会发展和消防工作的实际需要，将包括消防安全布局、消防站、消防供水、消防通信、消防车通道、消防装备等内容的消防规划纳入城乡规划，并负责组织实施。 -/
def norm_c61207ddad50_18 : Norm := ⟨"各级人民政府", "根据本地经济社会发展和消防工作的实际需要，将包括消防安全布局、消防站、消防供水、消防通信、消防车通道、消防装备等内容的消防规划纳入城乡规划，并负责组织实施", .require⟩
theorem cases_c61207ddad50_18 : Cases norm_c61207ddad50_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　城市供水单位应当保证消防用水，定期维护市政公共消火栓、消防水池等消防供水设施。 -/
def norm_c61207ddad50_22 : Norm := ⟨"城市供水单位", "保证消防用水，定期维护市政公共消火栓、消防水池等消防供水设施", .require⟩
theorem cases_c61207ddad50_22 : Cases norm_c61207ddad50_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　建设工程的施工单位应当按照国家工程建设消防技术标准和经公安机关消防机构审核合格或者备案的消防设计进行施工。 -/
def norm_c61207ddad50_26 : Norm := ⟨"建设工程的施工单位", "按照国家工程建设消防技术标准和经公安机关消防机构审核合格或者备案的消防设计进行施工", .require⟩
theorem cases_c61207ddad50_26 : Cases norm_c61207ddad50_26 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　县级以上人民政府应当加强消防组织建设，根据经济社会发展的需要，按照国家规定建立公安消防队、专职消防队等消防组织，承担防火、灭火和应急救援工作。 -/
def norm_c61207ddad50_45 : Norm := ⟨"县级以上人民政府", "加强消防组织建设，根据经济社会发展的需要，按照国家规定建立公安消防队、专职消防队等消防组织，承担防火、灭火和应急救援工作", .require⟩
theorem cases_c61207ddad50_45 : Cases norm_c61207ddad50_45 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　县级以上人民政府应当依托公安消防队、政府专职消防队建立综合性应急救援队，建设灭火和应急救援训练设施，按照国家有关标准配备应急救援器材、装备，承担重大灾害事故和其他以抢救人员生命为主的应急救援工作。 -/
def norm_c61207ddad50_50 : Norm := ⟨"县级以上人民政府", "依托公安消防队、政府专职消防队建立综合性应急救援队，建设灭火和应急救援训练设施，按照国家有关标准配备应急救援器材、装备，承担重大灾害事故和其他以抢救人员生命为主的应急救援工作", .require⟩
theorem cases_c61207ddad50_50 : Cases norm_c61207ddad50_50 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　县级以上人民政府应当根据本行政区域灭火和应急救援工作的需要，建设消防应急救援调度指挥中心，建立消防与公安、安全生产监管、供水、供电、供气、通信、医疗救护、交通运输、环境保护、气象等有关单位和其他应急救援队伍的应急联动机制，提高消防应急救援能力。 -/
def norm_c61207ddad50_51 : Norm := ⟨"县级以上人民政府", "根据本行政区域灭火和应急救援工作的需要，建设消防应急救援调度指挥中心，建立消防与公安、安全生产监管、供水、供电、供气、通信、医疗救护、交通运输、环境保护、气象等有关单位和其他应急救援队伍的应急联动机制，提高消防应急救援能力", .require⟩
theorem cases_c61207ddad50_51 : Cases norm_c61207ddad50_51 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　县级以上人民政府应当建立应急救援装备和物资储备制度。 -/
def norm_c61207ddad50_52 : Norm := ⟨"县级以上人民政府", "建立应急救援装备和物资储备制度", .require⟩
theorem cases_c61207ddad50_52 : Cases norm_c61207ddad50_52 .aligned .opposed := obligation _ _

/- 原文节选　第五十七条　各级人民政府应当根据本地的火灾形势和特点，定期组织公安、安全生产监管、住房城乡建设、工商、质量技术监督、文化等部门开展消防安全检查，督促整改火灾隐患。 -/
def norm_c61207ddad50_57 : Norm := ⟨"各级人民政府", "根据本地的火灾形势和特点，定期组织公安、安全生产监管、住房城乡建设、工商、质量技术监督、文化等部门开展消防安全检查，督促整改火灾隐患", .require⟩
theorem cases_c61207ddad50_57 : Cases norm_c61207ddad50_57 .aligned .opposed := obligation _ _

/- 《河南省涉案财物管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef848ba456f2
-/
/- 原文节选　第五条　县级以上人民政府应当建立涉案财物统一管理制度，设置涉案财物集中统一保管场所，实现涉案财物集中存储、移送顺畅、规范处置、监管透明。 -/
def norm_7a7a9e3bc31f_5 : Norm := ⟨"县级以上人民政府", "建立涉案财物统一管理制度，设置涉案财物集中统一保管场所，实现涉案财物集中存储、移送顺畅、规范处置、监管透明", .require⟩
theorem cases_7a7a9e3bc31f_5 : Cases norm_7a7a9e3bc31f_5 .aligned .opposed := obligation _ _

/- 原文节选　第九条　涉案财物集中统一保管场所的管理部门应当按照法律、法规以及有关规定，制定接收、保管、调用、维护和出库等管理制度。 -/
def norm_7a7a9e3bc31f_9 : Norm := ⟨"涉案财物集中统一保管场所的管理部门", "按照法律、法规以及有关规定，制定接收、保管、调用、维护和出库等管理制度", .require⟩
theorem cases_7a7a9e3bc31f_9 : Cases norm_7a7a9e3bc31f_9 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　县级以上人民政府应当加强价格认定机构建设，配备一定数量的具有价格认定专业知识和实际工作经验的人员以及相应的设施装备。 -/
def norm_7a7a9e3bc31f_32 : Norm := ⟨"县级以上人民政府", "加强价格认定机构建设，配备一定数量的具有价格认定专业知识和实际工作经验的人员以及相应的设施装备", .require⟩
theorem cases_7a7a9e3bc31f_32 : Cases norm_7a7a9e3bc31f_32 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　县级以上人民政府价格主管部门应当对涉案财物价格认定工作进行指导、协调和监督管理，发现问题及时处理。 -/
def norm_7a7a9e3bc31f_40 : Norm := ⟨"县级以上人民政府价格主管部门", "对涉案财物价格认定工作进行指导、协调和监督管理，发现问题及时处理", .require⟩
theorem cases_7a7a9e3bc31f_40 : Cases norm_7a7a9e3bc31f_40 .aligned .opposed := obligation _ _

/- 《河南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040de5e004692
-/
/- 原文节选　第五条　县级以上人民政府应当加强对湿地保护工作的领导，将湿地保护工作纳入国民经济和社会发展规划，建立健全湿地保护工作机制，将湿地保护经费列入同级财政预算。 -/
def norm_759913f3cad4_5 : Norm := ⟨"县级以上人民政府", "加强对湿地保护工作的领导，将湿地保护工作纳入国民经济和社会发展规划，建立健全湿地保护工作机制，将湿地保护经费列入同级财政预算", .require⟩
theorem cases_759913f3cad4_5 : Cases norm_759913f3cad4_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级以上人民政府应当采取措施，鼓励和支持退耕还湿、新建湿地以及对退化的湿地进行恢复改造。 -/
def norm_759913f3cad4_7 : Norm := ⟨"县级以上人民政府", "采取措施，鼓励和支持退耕还湿、新建湿地以及对退化的湿地进行恢复改造", .require⟩
theorem cases_759913f3cad4_7 : Cases norm_759913f3cad4_7 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　省人民政府林业部门应当会同有关部门编制有关湿地保护的标准和技术规范。 -/
def norm_759913f3cad4_12 : Norm := ⟨"省人民政府林业部门", "会同有关部门编制有关湿地保护的标准和技术规范", .require⟩
theorem cases_759913f3cad4_12 : Cases norm_759913f3cad4_12 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级以上人民政府应当建立湿地生态效益补偿机制，逐步增加湿地自然保护区、湿地公园的建设投入，建立政府投入和社会各界共同参与的多层次、多渠道湿地保护资金投入机制。 -/
def norm_759913f3cad4_16 : Norm := ⟨"县级以上人民政府", "建立湿地生态效益补偿机制，逐步增加湿地自然保护区、湿地公园的建设投入，建立政府投入和社会各界共同参与的多层次、多渠道湿地保护资金投入机制", .require⟩
theorem cases_759913f3cad4_16 : Cases norm_759913f3cad4_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　县级以上人民政府应当采取围堵、引水治沙、种草、退耕、生态移民等措施对退化湿地进行恢复改造。 -/
def norm_759913f3cad4_28 : Norm := ⟨"县级以上人民政府", "采取围堵、引水治沙、种草、退耕、生态移民等措施对退化湿地进行恢复改造", .require⟩
theorem cases_759913f3cad4_28 : Cases norm_759913f3cad4_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　省人民政府林业部门应当会同河南黄河河务局、沿黄河区域有关市人民政府组织编制黄河湿地保护规划，列入全省湿地保护规划。 -/
def norm_759913f3cad4_31 : Norm := ⟨"省人民政府林业部门", "会同河南黄河河务局、沿黄河区域有关市人民政府组织编制黄河湿地保护规划，列入全省湿地保护规划", .require⟩
theorem cases_759913f3cad4_31 : Cases norm_759913f3cad4_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　沿黄河区域县级以上人民政府应当组织同级黄河河务、发展改革、财政、水利、农业、林业、国土资源、住房和城乡建设、环境保护、卫生和计划生育、旅游等有关部门建立健全黄河湿地保护联席会议制度，研究、协调涉及黄河湿地保护重大事项及相关工作。 -/
def norm_759913f3cad4_33 : Norm := ⟨"沿黄河区域县级以上人民政府", "组织同级黄河河务、发展改革、财政、水利、农业、林业、国土资源、住房和城乡建设、环境保护、卫生和计划生育、旅游等有关部门建立健全黄河湿地保护联席会议制度，研究、协调涉及黄河湿地保护重大事项及相关工作", .require⟩
theorem cases_759913f3cad4_33 : Cases norm_759913f3cad4_33 .aligned .opposed := obligation _ _

/- 《河南省烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b67e8821b2408
-/
/- 原文节选　第六条　县级以上人民政府应当建立健全烟草专卖监督管理协作联动机制，支持烟草科学研究和产业发展，营造良好发展环境。 -/
def norm_c80d7d012819_6 : Norm := ⟨"县级以上人民政府", "建立健全烟草专卖监督管理协作联动机制，支持烟草科学研究和产业发展，营造良好发展环境", .require⟩
theorem cases_c80d7d012819_6 : Cases norm_c80d7d012819_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　烟叶产区人民政府应当统筹烟叶产业发展与粮食安全，建立优质烟田保护制度，积极推动烟草制品生产企业与烟叶产地联合发展烟叶种植基地，助力烟农共享产业收益。 -/
def norm_c80d7d012819_9 : Norm := ⟨"烟叶产区人民政府", "统筹烟叶产业发展与粮食安全，建立优质烟田保护制度，积极推动烟草制品生产企业与烟叶产地联合发展烟叶种植基地，助力烟农共享产业收益", .require⟩
theorem cases_c80d7d012819_9 : Cases norm_c80d7d012819_9 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　各级人民政府和烟草专卖行政主管部门应当支持烟草科研单位强化基础研究和技术攻关，提升创新能力，推进烟草产学研深度融合，促进科研成果转化利用。 -/
def norm_c80d7d012819_15 : Norm := ⟨"各级人民政府和烟草专卖行政主管部门", "支持烟草科研单位强化基础研究和技术攻关，提升创新能力，推进烟草产学研深度融合，促进科研成果转化利用", .require⟩
theorem cases_c80d7d012819_15 : Cases norm_c80d7d012819_15 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　烟草制品生产企业必须严格执行国家质量标准，加强技术研发，降低焦油及其他有害成分，提高烟草制品质量。 -/
def norm_c80d7d012819_18 : Norm := ⟨"烟草制品生产企业", "严格执行国家质量标准，加强技术研发，降低焦油及其他有害成分，提高烟草制品质量", .require⟩
theorem cases_c80d7d012819_18 : Cases norm_c80d7d012819_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县级以上烟草专卖行政主管部门应当加强对类烟制品的监督管理，维护烟草市场秩序。 -/
def norm_c80d7d012819_24 : Norm := ⟨"县级以上烟草专卖行政主管部门", "加强对类烟制品的监督管理，维护烟草市场秩序", .require⟩
theorem cases_c80d7d012819_24 : Cases norm_c80d7d012819_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　任何单位和个人不得为非法生产经营烟草专卖品活动提供场所。 -/
def norm_c80d7d012819_27 : Norm := ⟨"任何单位和个人", "为非法生产经营烟草专卖品活动提供场所", .forbid⟩
theorem cases_c80d7d012819_27 : Cases norm_c80d7d012819_27 .opposed .aligned := prohibition _ _

/- 《河南省煤炭条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847c7a406d9
-/
/- 原文节选　第六条　煤矿企业必须坚持安全第一、预防为主的安全生产方针，建立健全安全生产的责任制度和群防群治制度。 -/
def norm_8ea8d7d183af_6 : Norm := ⟨"煤矿企业", "坚持安全第一、预防为主的安全生产方针，建立健全安全生产的责任制度和群防群治制度", .require⟩
theorem cases_8ea8d7d183af_6 : Cases norm_8ea8d7d183af_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　各级人民政府及其有关部门应当加强对煤矿矿区的保护。 -/
def norm_8ea8d7d183af_7 : Norm := ⟨"各级人民政府及其有关部门", "加强对煤矿矿区的保护", .require⟩
theorem cases_8ea8d7d183af_7 : Cases norm_8ea8d7d183af_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上人民政府煤炭管理部门和有关部门应当加强对煤矿企业和煤炭经营企业执行煤炭法律、法规情况的监督检查，依法查处煤炭生产、经营中的违法行为。 -/
def norm_8ea8d7d183af_8 : Norm := ⟨"县级以上人民政府煤炭管理部门和有关部门", "加强对煤矿企业和煤炭经营企业执行煤炭法律、法规情况的监督检查，依法查处煤炭生产、经营中的违法行为", .require⟩
theorem cases_8ea8d7d183af_8 : Cases norm_8ea8d7d183af_8 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　煤矿矿长和特种作业人员应当持证上岗。 -/
def norm_8ea8d7d183af_14 : Norm := ⟨"煤矿矿长和特种作业人员", "持证上岗", .require⟩
theorem cases_8ea8d7d183af_14 : Cases norm_8ea8d7d183af_14 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　煤矿企业应当按照国家和省有关规定提取维持简单再生产费用，专款专用。 -/
def norm_8ea8d7d183af_19 : Norm := ⟨"煤矿企业", "按照国家和省有关规定提取维持简单再生产费用，专款专用", .require⟩
theorem cases_8ea8d7d183af_19 : Cases norm_8ea8d7d183af_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级以上人民政府应当加强对煤矿安全生产工作的领导，支持、督促各有关部门依法履行煤矿安全生产监督管理职责。 -/
def norm_8ea8d7d183af_21 : Norm := ⟨"县级以上人民政府", "加强对煤矿安全生产工作的领导，支持、督促各有关部门依法履行煤矿安全生产监督管理职责", .require⟩
theorem cases_8ea8d7d183af_21 : Cases norm_8ea8d7d183af_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县级以上人民政府应当鼓励和支持煤矿安全生产科学技术研究和煤矿安全生产先进技术的推广应用，提高煤矿安全生产水平。 -/
def norm_8ea8d7d183af_22 : Norm := ⟨"县级以上人民政府", "鼓励和支持煤矿安全生产科学技术研究和煤矿安全生产先进技术的推广应用，提高煤矿安全生产水平", .require⟩
theorem cases_8ea8d7d183af_22 : Cases norm_8ea8d7d183af_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级以上人民政府应当按照企业负责、政府支持的原则，完善政府和企业共同增加煤矿安全投入的机制，加大对煤矿安全生产的投入。 -/
def norm_8ea8d7d183af_23 : Norm := ⟨"县级以上人民政府", "按照企业负责、政府支持的原则，完善政府和企业共同增加煤矿安全投入的机制，加大对煤矿安全生产的投入", .require⟩
theorem cases_8ea8d7d183af_23 : Cases norm_8ea8d7d183af_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　煤矿企业应当按照国家规定，为从业人员缴纳工伤、医疗、失业、养老、生育等社会保险费用。 -/
def norm_8ea8d7d183af_27 : Norm := ⟨"煤矿企业", "按照国家规定，为从业人员缴纳工伤、医疗、失业、养老、生育等社会保险费用", .require⟩
theorem cases_8ea8d7d183af_27 : Cases norm_8ea8d7d183af_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　省煤炭管理部门应当根据全省煤矿分布、生产规模和自然条件，对全省煤矿救护队进行统一规划，合理布局，建立救护网络。 -/
def norm_8ea8d7d183af_31 : Norm := ⟨"省煤炭管理部门", "根据全省煤矿分布、生产规模和自然条件，对全省煤矿救护队进行统一规划，合理布局，建立救护网络", .require⟩
theorem cases_8ea8d7d183af_31 : Cases norm_8ea8d7d183af_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　县级以上人民政府应当组织有关部门制定本行政区域内煤矿重特大生产安全事故应急救援预案，建立应急救援体系。 -/
def norm_8ea8d7d183af_32 : Norm := ⟨"县级以上人民政府", "组织有关部门制定本行政区域内煤矿重特大生产安全事故应急救援预案，建立应急救援体系", .require⟩
theorem cases_8ea8d7d183af_32 : Cases norm_8ea8d7d183af_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　省煤炭管理部门应当按照国家政策和本省煤炭资源供需情况，对全省煤炭企业产、运、需进行平衡，组织协调外销、外运和全省煤炭行业对外协作。 -/
def norm_8ea8d7d183af_35 : Norm := ⟨"省煤炭管理部门", "按照国家政策和本省煤炭资源供需情况，对全省煤炭企业产、运、需进行平衡，组织协调外销、外运和全省煤炭行业对外协作", .require⟩
theorem cases_8ea8d7d183af_35 : Cases norm_8ea8d7d183af_35 .aligned .opposed := obligation _ _

/- 《河南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194024608a42082
-/
/- 原文节选　第四条　县级以上人民政府应当加强对燃气工作的领导，将燃气工作纳入国民经济和社会发展、安全生产等规划，建立部门协同、职责清晰、监管有力、安全高效的燃气管理运行机制，及时协调处理燃气管理工作中的重大问题。 -/
def norm_1132a22bf4fd_4 : Norm := ⟨"县级以上人民政府", "加强对燃气工作的领导，将燃气工作纳入国民经济和社会发展、安全生产等规划，建立部门协同、职责清晰、监管有力、安全高效的燃气管理运行机制，及时协调处理燃气管理工作中的重大问题", .require⟩
theorem cases_1132a22bf4fd_4 : Cases norm_1132a22bf4fd_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　县级以上人民政府及其有关部门应当采取多种形式普及燃气相关法律、法规和安全知识，提高全民燃气安全意识。 -/
def norm_1132a22bf4fd_6 : Norm := ⟨"县级以上人民政府及其有关部门", "采取多种形式普及燃气相关法律、法规和安全知识，提高全民燃气安全意识", .require⟩
theorem cases_1132a22bf4fd_6 : Cases norm_1132a22bf4fd_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　燃气行业协会应当建立行业自律机制，依法制定行业行为准则和服务规范，维护燃气经营者和燃气用户的合法权益，引导燃气经营者守法经营，提高燃气行业服务质量和技术水平。 -/
def norm_1132a22bf4fd_7 : Norm := ⟨"燃气行业协会", "建立行业自律机制，依法制定行业行为准则和服务规范，维护燃气经营者和燃气用户的合法权益，引导燃气经营者守法经营，提高燃气行业服务质量和技术水平", .require⟩
theorem cases_1132a22bf4fd_7 : Cases norm_1132a22bf4fd_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县级以上人民政府燃气管理部门应当会同有关部门，依据国民经济和社会发展规划、国土空间总体规划、能源规划以及上一级燃气发展规划，组织编制本行政区域的燃气发展规划，经本级人民政府批准后组织实施，并报上一级人民政府燃气管理部门备案。 -/
def norm_1132a22bf4fd_9 : Norm := ⟨"县级以上人民政府燃气管理部门", "会同有关部门，依据国民经济和社会发展规划、国土空间总体规划、能源规划以及上一级燃气发展规划，组织编制本行政区域的燃气发展规划，经本级人民政府批准后组织实施，并报上一级人民政府燃气管理部门备案", .require⟩
theorem cases_1132a22bf4fd_9 : Cases norm_1132a22bf4fd_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　燃气设施建设工程的建设单位应当严格执行有关法律、法规规定，遵守工程建设相关技术标准，履行工程建设审批程序，确保燃气设施建设工程质量和安全。 -/
def norm_1132a22bf4fd_12 : Norm := ⟨"燃气设施建设工程的建设单位", "严格执行有关法律、法规规定，遵守工程建设相关技术标准，履行工程建设审批程序，确保燃气设施建设工程质量和安全", .require⟩
theorem cases_1132a22bf4fd_12 : Cases norm_1132a22bf4fd_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　燃气经营者不得滥用市场支配地位垄断经营范围内工程安装业务，或者指定利益相关方从事燃气设施建设工程安装，妨碍市场公平竞争。 -/
def norm_1132a22bf4fd_14 : Norm := ⟨"燃气经营者", "滥用市场支配地位垄断经营范围内工程安装业务，或者指定利益相关方从事燃气设施建设工程安装，妨碍市场公平竞争", .forbid⟩
theorem cases_1132a22bf4fd_14 : Cases norm_1132a22bf4fd_14 .opposed .aligned := prohibition _ _

/- 原文节选　第十五条　县级以上人民政府应当建立健全燃气应急储备制度，履行政府储气责任，组织有关部门和单位依法编制燃气供应应急预案，采取综合措施提高燃气应急保障能力。 -/
def norm_1132a22bf4fd_15 : Norm := ⟨"县级以上人民政府", "建立健全燃气应急储备制度，履行政府储气责任，组织有关部门和单位依法编制燃气供应应急预案，采取综合措施提高燃气应急保障能力", .require⟩
theorem cases_1132a22bf4fd_15 : Cases norm_1132a22bf4fd_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级以上人民政府及其有关部门应当按照绿色低碳、节能环保、循环利用、持续发展的原则，积极利用公共资源交易平台探索完善新型燃气利用、碳排放交易等机制。 -/
def norm_1132a22bf4fd_16 : Norm := ⟨"县级以上人民政府及其有关部门", "按照绿色低碳、节能环保、循环利用、持续发展的原则，积极利用公共资源交易平台探索完善新型燃气利用、碳排放交易等机制", .require⟩
theorem cases_1132a22bf4fd_16 : Cases norm_1132a22bf4fd_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　燃气经营企业应当依照许可的经营类别、区域和期限等从事燃气经营活动。 -/
def norm_1132a22bf4fd_20 : Norm := ⟨"燃气经营企业", "依照许可的经营类别、区域和期限等从事燃气经营活动", .require⟩
theorem cases_1132a22bf4fd_20 : Cases norm_1132a22bf4fd_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　管道燃气经营企业应当每年为燃气用户免费提供至少一次入户安全检查服务，建立完整的检查服务档案，并将检查结果书面告知燃气用户。 -/
def norm_1132a22bf4fd_26 : Norm := ⟨"管道燃气经营企业", "每年为燃气用户免费提供至少一次入户安全检查服务，建立完整的检查服务档案，并将检查结果书面告知燃气用户", .require⟩
theorem cases_1132a22bf4fd_26 : Cases norm_1132a22bf4fd_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县级以上人民政府燃气管理部门应当建立健全监督管理制度，对燃气经营企业的经营活动、服务情况、安全管理状况等进行监督检查，并定期开展企业安全服务质量考核评价，督促不符合要求的企业对存在问题进行限期整改。 -/
def norm_1132a22bf4fd_30 : Norm := ⟨"县级以上人民政府燃气管理部门", "建立健全监督管理制度，对燃气经营企业的经营活动、服务情况、安全管理状况等进行监督检查，并定期开展企业安全服务质量考核评价，督促不符合要求的企业对存在问题进行限期整改", .require⟩
theorem cases_1132a22bf4fd_30 : Cases norm_1132a22bf4fd_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　燃气经营企业应当按照核准的燃气价格、燃气计量装置的记录向燃气用户收取燃气使用费，并与燃气用户约定支付期限。 -/
def norm_1132a22bf4fd_32 : Norm := ⟨"燃气经营企业", "按照核准的燃气价格、燃气计量装置的记录向燃气用户收取燃气使用费，并与燃气用户约定支付期限", .require⟩
theorem cases_1132a22bf4fd_32 : Cases norm_1132a22bf4fd_32 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　县级以上人民政府燃气管理部门应当会同自然资源等有关部门按照国家有关标准和规定划定燃气设施保护范围，并向社会公布。 -/
def norm_1132a22bf4fd_41 : Norm := ⟨"县级以上人民政府燃气管理部门", "会同自然资源等有关部门按照国家有关标准和规定划定燃气设施保护范围，并向社会公布", .require⟩
theorem cases_1132a22bf4fd_41 : Cases norm_1132a22bf4fd_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　燃气经营企业应当按照国家有关工程建设标准和安全生产管理的规定，设置燃气设施防腐、绝缘、防雷、降压、隔离等保护装置和统一样式的安全警示标志，定期进行巡查、检测、维修和维护，并做好记录和留档，确保燃气设施的安全运行。 -/
def norm_1132a22bf4fd_42 : Norm := ⟨"燃气经营企业", "按照国家有关工程建设标准和安全生产管理的规定，设置燃气设施防腐、绝缘、防雷、降压、隔离等保护装置和统一样式的安全警示标志，定期进行巡查、检测、维修和维护，并做好记录和留档，确保燃气设施的安全运行", .require⟩
theorem cases_1132a22bf4fd_42 : Cases norm_1132a22bf4fd_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　县级以上人民政府应当组织燃气管理、应急管理、公安、交通运输、市场监管、消防救援等部门和单位，建立燃气安全监管及预警联动机制。 -/
def norm_1132a22bf4fd_46 : Norm := ⟨"县级以上人民政府", "组织燃气管理、应急管理、公安、交通运输、市场监管、消防救援等部门和单位，建立燃气安全监管及预警联动机制", .require⟩
theorem cases_1132a22bf4fd_46 : Cases norm_1132a22bf4fd_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　县级以上人民政府燃气管理部门应当建立健全举报制度。 -/
def norm_1132a22bf4fd_48 : Norm := ⟨"县级以上人民政府燃气管理部门", "建立健全举报制度", .require⟩
theorem cases_1132a22bf4fd_48 : Cases norm_1132a22bf4fd_48 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　县级以上人民政府应当建立健全燃气安全事故报告制度。 -/
def norm_1132a22bf4fd_50 : Norm := ⟨"县级以上人民政府", "建立健全燃气安全事故报告制度", .require⟩
theorem cases_1132a22bf4fd_50 : Cases norm_1132a22bf4fd_50 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　县级以上人民政府应当按照监管部门共用共享、分级管理的原则，建立燃气信息化监管平台，与燃气经营企业的用户服务信息系统相互联通，实现燃气安全全程监管。 -/
def norm_1132a22bf4fd_51 : Norm := ⟨"县级以上人民政府", "按照监管部门共用共享、分级管理的原则，建立燃气信息化监管平台，与燃气经营企业的用户服务信息系统相互联通，实现燃气安全全程监管", .require⟩
theorem cases_1132a22bf4fd_51 : Cases norm_1132a22bf4fd_51 .aligned .opposed := obligation _ _

/- 《河南省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bdd366c0031
-/
/- 原文节选　第四条　各级人民政府应当加强对爱国卫生工作的领导，把爱国卫生工作纳入国民经济和社会发展的总体规划，按照国家和本省的有关规定，制定本地区的爱国卫生发展规划。 -/
def norm_7c426a115fcb_4 : Norm := ⟨"各级人民政府", "加强对爱国卫生工作的领导，把爱国卫生工作纳入国民经济和社会发展的总体规划，按照国家和本省的有关规定，制定本地区的爱国卫生发展规划", .require⟩
theorem cases_7c426a115fcb_4 : Cases norm_7c426a115fcb_4 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　县级以上人民政府应当开展创建卫生城市、卫生县城活动，按照有关标准，健全、落实各项卫生管理制度，提高城市、县城卫生水平。 -/
def norm_7c426a115fcb_14 : Norm := ⟨"县级以上人民政府", "开展创建卫生城市、卫生县城活动，按照有关标准，健全、落实各项卫生管理制度，提高城市、县城卫生水平", .require⟩
theorem cases_7c426a115fcb_14 : Cases norm_7c426a115fcb_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　单位和个人应当按照国家和省规定的标准，搞好室内卫生和规定范围内的室外环境卫生。 -/
def norm_7c426a115fcb_15 : Norm := ⟨"单位和个人", "按照国家和省规定的标准，搞好室内卫生和规定范围内的室外环境卫生", .require⟩
theorem cases_7c426a115fcb_15 : Cases norm_7c426a115fcb_15 .aligned .opposed := obligation _ _

/- 《河南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b3356cd8c0612
-/
/- 原文节选　第六条　县级以上人民政府应当加强对物业管理工作的领导，将物业管理纳入本地现代服务业发展规划、城乡建设和社会治理体系，制定扶持政策和激励措施,建立物业管理综合协调机制，促进物业服务行业发展和文明小区建设。 -/
def norm_f97e84ca3def_6 : Norm := ⟨"县级以上人民政府", "加强对物业管理工作的领导，将物业管理纳入本地现代服务业发展规划、城乡建设和社会治理体系，制定扶持政策和激励措施,建立物业管理综合协调机制，促进物业服务行业发展和文明小区建设", .require⟩
theorem cases_f97e84ca3def_6 : Cases norm_f97e84ca3def_6 .aligned .opposed := obligation _ _

/- 原文节选　第十条　物业管理行业组织应当在主管部门的指导和监督下，履行联络、协调和服务职责，加强行业自律，规范行业行为，提高物业服务水平。 -/
def norm_f97e84ca3def_10 : Norm := ⟨"物业管理行业组织", "在主管部门的指导和监督下，履行联络、协调和服务职责，加强行业自律，规范行业行为，提高物业服务水平", .require⟩
theorem cases_f97e84ca3def_10 : Cases norm_f97e84ca3def_10 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　物业服务企业应当按照法律、法规规定及物业服务合同约定落实安全防范措施，并协助公安等相关部门做好物业管理区域内的安全防范工作。 -/
def norm_f97e84ca3def_44 : Norm := ⟨"物业服务企业", "按照法律、法规规定及物业服务合同约定落实安全防范措施，并协助公安等相关部门做好物业管理区域内的安全防范工作", .require⟩
theorem cases_f97e84ca3def_44 : Cases norm_f97e84ca3def_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　建设单位应当按照国家有关规定和商品房买卖合同约定，向物业服务企业移交权属明确、资料完整、质量合格、功能完备、配套齐全的物业。 -/
def norm_f97e84ca3def_49 : Norm := ⟨"建设单位", "按照国家有关规定和商品房买卖合同约定，向物业服务企业移交权属明确、资料完整、质量合格、功能完备、配套齐全的物业", .require⟩
theorem cases_f97e84ca3def_49 : Cases norm_f97e84ca3def_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　建设单位应当按照国家规定的保修期限和保修范围，承担物业的保修责任。 -/
def norm_f97e84ca3def_51 : Norm := ⟨"建设单位", "按照国家规定的保修期限和保修范围，承担物业的保修责任", .require⟩
theorem cases_f97e84ca3def_51 : Cases norm_f97e84ca3def_51 .aligned .opposed := obligation _ _

/- 原文节选　第六十二条　电梯维护保养单位应当加强电梯日常运行的检查、保养和维护。 -/
def norm_f97e84ca3def_62 : Norm := ⟨"电梯维护保养单位", "加强电梯日常运行的检查、保养和维护", .require⟩
theorem cases_f97e84ca3def_62 : Cases norm_f97e84ca3def_62 .aligned .opposed := obligation _ _

/- 原文节选　第六十四条　城乡规划主管部门应当将规划用于停放汽车的车位、车库在建设工程规划许可证的附件中予以注明，同时明确物业管理区域内车位、车库的配置比例。 -/
def norm_f97e84ca3def_64 : Norm := ⟨"城乡规划主管部门", "将规划用于停放汽车的车位、车库在建设工程规划许可证的附件中予以注明，同时明确物业管理区域内车位、车库的配置比例", .require⟩
theorem cases_f97e84ca3def_64 : Cases norm_f97e84ca3def_64 .aligned .opposed := obligation _ _

/- 原文节选　第六十五条　建设单位应当将规划车位、车库的处置方式向物业买受人明示，并在商品房买卖合同中予以约定。 -/
def norm_f97e84ca3def_65 : Norm := ⟨"建设单位", "将规划车位、车库的处置方式向物业买受人明示，并在商品房买卖合同中予以约定", .require⟩
theorem cases_f97e84ca3def_65 : Cases norm_f97e84ca3def_65 .aligned .opposed := obligation _ _

/- 原文节选　第六十九条　业主应当按照国家和省有关规定，将首期专项维修资金存入物业管理行政主管部门设立的专项维修资金专户。 -/
def norm_f97e84ca3def_69 : Norm := ⟨"业主", "按照国家和省有关规定，将首期专项维修资金存入物业管理行政主管部门设立的专项维修资金专户", .require⟩
theorem cases_f97e84ca3def_69 : Cases norm_f97e84ca3def_69 .aligned .opposed := obligation _ _

/- 原文节选　第七十六条　省物业管理行政主管部门应当制定全省物业服务市场主体和从业人员信用标准，建立全省统一的物业服务市场诚信体系和信用平台，公开物业服务项目信息和信用信息，并会同相关部门及有关单位对失信物业服务市场主体实施联合惩戒。 -/
def norm_f97e84ca3def_76 : Norm := ⟨"省物业管理行政主管部门", "制定全省物业服务市场主体和从业人员信用标准，建立全省统一的物业服务市场诚信体系和信用平台，公开物业服务项目信息和信用信息，并会同相关部门及有关单位对失信物业服务市场主体实施联合惩戒", .require⟩
theorem cases_f97e84ca3def_76 : Cases norm_f97e84ca3def_76 .aligned .opposed := obligation _ _

/- 《河南省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d993323e518e0
-/
/- 原文节选　第四条　县级以上人民政府应当加强对献血工作的领导，统一规划并负责组织、协调有关部门共同做好献血工作。 -/
def norm_0b11df94ac09_4 : Norm := ⟨"县级以上人民政府", "加强对献血工作的领导，统一规划并负责组织、协调有关部门共同做好献血工作", .require⟩
theorem cases_0b11df94ac09_4 : Cases norm_0b11df94ac09_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　省人民政府卫生健康部门应当推进全民健康数智化建设，建立完善全省统一的血液管理信息系统，实现卫生健康部门、医疗机构、血站、疾病预防控制机构等单位之间信息互联互通，血液全程可追溯，质量可监控。 -/
def norm_0b11df94ac09_7 : Norm := ⟨"省人民政府卫生健康部门", "推进全民健康数智化建设，建立完善全省统一的血液管理信息系统，实现卫生健康部门、医疗机构、血站、疾病预防控制机构等单位之间信息互联互通，血液全程可追溯，质量可监控", .require⟩
theorem cases_0b11df94ac09_7 : Cases norm_0b11df94ac09_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县级以上人民政府应当组织有关部门、群团组织、医疗机构、血站、疾病预防控制机构、学校、媒体等开展献血公益宣传活动，营造关心、支持献血的良好社会氛围。 -/
def norm_0b11df94ac09_9 : Norm := ⟨"县级以上人民政府", "组织有关部门、群团组织、医疗机构、血站、疾病预防控制机构、学校、媒体等开展献血公益宣传活动，营造关心、支持献血的良好社会氛围", .require⟩
theorem cases_0b11df94ac09_9 : Cases norm_0b11df94ac09_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上人民政府卫生健康部门应当加强献血法律、法规和政策等方面的宣传教育，指导、协调有关部门和单位开展献血宣传。 -/
def norm_0b11df94ac09_10 : Norm := ⟨"县级以上人民政府卫生健康部门", "加强献血法律、法规和政策等方面的宣传教育，指导、协调有关部门和单位开展献血宣传", .require⟩
theorem cases_0b11df94ac09_10 : Cases norm_0b11df94ac09_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级以上人民政府卫生健康部门应当根据本行政区域内医疗用血需求和适龄公民人数等情况，拟定年度无偿献血计划或者实施方案，报同级人民政府批准后实施。 -/
def norm_0b11df94ac09_12 : Norm := ⟨"县级以上人民政府卫生健康部门", "根据本行政区域内医疗用血需求和适龄公民人数等情况，拟定年度无偿献血计划或者实施方案，报同级人民政府批准后实施", .require⟩
theorem cases_0b11df94ac09_12 : Cases norm_0b11df94ac09_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　县级以上人民政府教育部门应当指导学校将血液和献血的科学知识纳入学生健康教育内容。 -/
def norm_0b11df94ac09_14 : Norm := ⟨"县级以上人民政府教育部门", "指导学校将血液和献血的科学知识纳入学生健康教育内容", .require⟩
theorem cases_0b11df94ac09_14 : Cases norm_0b11df94ac09_14 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级以上人民政府卫生健康部门应当会同公安、城市管理等部门确定流动献血车停放点，并规范设置专属停车位标志、标线。 -/
def norm_0b11df94ac09_18 : Norm := ⟨"县级以上人民政府卫生健康部门", "会同公安、城市管理等部门确定流动献血车停放点，并规范设置专属停车位标志、标线", .require⟩
theorem cases_0b11df94ac09_18 : Cases norm_0b11df94ac09_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　县级以上人民政府卫生健康部门应当加强医疗机构临床用血质量控制管理，建立医疗机构临床用血评价制度，定期对医疗机构临床用血情况进行评价，将医疗机构临床用血情况纳入医疗机构考核指标体系，作为医疗机构评审、评价的重要指标。 -/
def norm_0b11df94ac09_27 : Norm := ⟨"县级以上人民政府卫生健康部门", "加强医疗机构临床用血质量控制管理，建立医疗机构临床用血评价制度，定期对医疗机构临床用血情况进行评价，将医疗机构临床用血情况纳入医疗机构考核指标体系，作为医疗机构评审、评价的重要指标", .require⟩
theorem cases_0b11df94ac09_27 : Cases norm_0b11df94ac09_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　省人民政府卫生健康部门应当建立全省血液调配和联动保障机制，会同公安、交通运输、民航、铁路等部门建立血液调配“绿色”通道协调机制，保障血液调配“绿色”通道便捷、畅通。 -/
def norm_0b11df94ac09_29 : Norm := ⟨"省人民政府卫生健康部门", "建立全省血液调配和联动保障机制，会同公安、交通运输、民航、铁路等部门建立血液调配“绿色”通道协调机制，保障血液调配“绿色”通道便捷、畅通", .require⟩
theorem cases_0b11df94ac09_29 : Cases norm_0b11df94ac09_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县级以上人民政府应当将血液应急保障纳入当地应急保障体系。 -/
def norm_0b11df94ac09_30 : Norm := ⟨"县级以上人民政府", "将血液应急保障纳入当地应急保障体系", .require⟩
theorem cases_0b11df94ac09_30 : Cases norm_0b11df94ac09_30 .aligned .opposed := obligation _ _

/- 《河南省电信条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bd8da6d000a
-/
/- 原文节选　第四条　县级以上人民政府应当将电信业的发展纳入国民经济和社会发展规划，加强对电信工作的组织领导，建立综合协调机制，统筹解决电信管理中的重大问题。 -/
def norm_c2668f00ea28_4 : Norm := ⟨"县级以上人民政府", "将电信业的发展纳入国民经济和社会发展规划，加强对电信工作的组织领导，建立综合协调机制，统筹解决电信管理中的重大问题", .require⟩
theorem cases_c2668f00ea28_4 : Cases norm_c2668f00ea28_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　任何单位和个人不得利用电信网络从事危害国家安全、社会公共利益或者侵害他人合法权益的活动。 -/
def norm_c2668f00ea28_7 : Norm := ⟨"任何单位和个人", "利用电信网络从事危害国家安全、社会公共利益或者侵害他人合法权益的活动", .forbid⟩
theorem cases_c2668f00ea28_7 : Cases norm_c2668f00ea28_7 .opposed .aligned := prohibition _ _

/- 原文节选　第九条　县级以上人民政府应当将电信基础设施建设纳入本行政区域国民经济和社会发展规划、国土空间规划。 -/
def norm_c2668f00ea28_9 : Norm := ⟨"县级以上人民政府", "将电信基础设施建设纳入本行政区域国民经济和社会发展规划、国土空间规划", .require⟩
theorem cases_c2668f00ea28_9 : Cases norm_c2668f00ea28_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　省电信管理机构应当会同有关部门根据本省国民经济和社会发展规划编制电信业发展规划，报省人民政府批准后实施。 -/
def norm_c2668f00ea28_10 : Norm := ⟨"省电信管理机构", "会同有关部门根据本省国民经济和社会发展规划编制电信业发展规划，报省人民政府批准后实施", .require⟩
theorem cases_c2668f00ea28_10 : Cases norm_c2668f00ea28_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县级以上人民政府应当加强电信基础设施建设用地保障，依法办理电信基础设施建设项目涉及的土地征收、划拨、出让等审批手续，为电信基础设施建设提供便利条件。 -/
def norm_c2668f00ea28_11 : Norm := ⟨"县级以上人民政府", "加强电信基础设施建设用地保障，依法办理电信基础设施建设项目涉及的土地征收、划拨、出让等审批手续，为电信基础设施建设提供便利条件", .require⟩
theorem cases_c2668f00ea28_11 : Cases norm_c2668f00ea28_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　电信业务经营者应当按照国家规定履行电信普遍服务义务，加大对农村地区、贫困地区、偏远地区的电信基础设施投资和建设力度。 -/
def norm_c2668f00ea28_12 : Norm := ⟨"电信业务经营者", "按照国家规定履行电信普遍服务义务，加大对农村地区、贫困地区、偏远地区的电信基础设施投资和建设力度", .require⟩
theorem cases_c2668f00ea28_12 : Cases norm_c2668f00ea28_12 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　任何单位和个人不得擅自改动或者迁移他人的电信线路、杆塔等电信基础设施。 -/
def norm_c2668f00ea28_16 : Norm := ⟨"任何单位和个人", "擅自改动或者迁移他人的电信线路、杆塔等电信基础设施", .forbid⟩
theorem cases_c2668f00ea28_16 : Cases norm_c2668f00ea28_16 .opposed .aligned := prohibition _ _

/- 原文节选　第十九条　电信业务经营者应当按照国家有关规定依法办理环保手续，保证基站等设施的电磁辐射符合国家标准，并在其官方网站和基站上公布电磁辐射检测数值和国家标准数值等信息，提供免费便利的查询服务。 -/
def norm_c2668f00ea28_19 : Norm := ⟨"电信业务经营者", "按照国家有关规定依法办理环保手续，保证基站等设施的电磁辐射符合国家标准，并在其官方网站和基站上公布电磁辐射检测数值和国家标准数值等信息，提供免费便利的查询服务", .require⟩
theorem cases_c2668f00ea28_19 : Cases norm_c2668f00ea28_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　基础电信业务经营者应当为其他电信业务经营者提供平等的网络接入和数据传送服务。 -/
def norm_c2668f00ea28_22 : Norm := ⟨"基础电信业务经营者", "为其他电信业务经营者提供平等的网络接入和数据传送服务", .require⟩
theorem cases_c2668f00ea28_22 : Cases norm_c2668f00ea28_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　电信业务经营者应当按照与用户约定的时间和方式，对费用逾期支付情况使用统一服务号码提示到用户。 -/
def norm_c2668f00ea28_24 : Norm := ⟨"电信业务经营者", "按照与用户约定的时间和方式，对费用逾期支付情况使用统一服务号码提示到用户", .require⟩
theorem cases_c2668f00ea28_24 : Cases norm_c2668f00ea28_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　电信业务经营者应当规范主叫号码真实传送，采取必要的技术和管理措施防范、打击利用电信网络实施的诈骗行为。 -/
def norm_c2668f00ea28_34 : Norm := ⟨"电信业务经营者", "规范主叫号码真实传送，采取必要的技术和管理措施防范、打击利用电信网络实施的诈骗行为", .require⟩
theorem cases_c2668f00ea28_34 : Cases norm_c2668f00ea28_34 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　电信业务经营者应当定期委托有资质的第三方检测机构对计费系统进行检测，向社会公布检测结果并向省电信管理机构备案。 -/
def norm_c2668f00ea28_40 : Norm := ⟨"电信业务经营者", "定期委托有资质的第三方检测机构对计费系统进行检测，向社会公布检测结果并向省电信管理机构备案", .require⟩
theorem cases_c2668f00ea28_40 : Cases norm_c2668f00ea28_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　电信业务经营者应当按照国家网络安全等级保护制度的要求，保障网络免受干扰、破坏或者未经授权的访问，防止网络数据泄露或者被窃取、篡改等。 -/
def norm_c2668f00ea28_43 : Norm := ⟨"电信业务经营者", "按照国家网络安全等级保护制度的要求，保障网络免受干扰、破坏或者未经授权的访问，防止网络数据泄露或者被窃取、篡改等", .require⟩
theorem cases_c2668f00ea28_43 : Cases norm_c2668f00ea28_43 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　电信基础设施产权人应当加强对电信基础设施的日常维护和管理，及时维修更换破损、毁坏或者存在安全隐患的电信基础设施。 -/
def norm_c2668f00ea28_51 : Norm := ⟨"电信基础设施产权人", "加强对电信基础设施的日常维护和管理，及时维修更换破损、毁坏或者存在安全隐患的电信基础设施", .require⟩
theorem cases_c2668f00ea28_51 : Cases norm_c2668f00ea28_51 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　电信业务经营者应当为国家安全、抢险救灾、突发性事件等提供应急通信保障。 -/
def norm_c2668f00ea28_52 : Norm := ⟨"电信业务经营者", "为国家安全、抢险救灾、突发性事件等提供应急通信保障", .require⟩
theorem cases_c2668f00ea28_52 : Cases norm_c2668f00ea28_52 .aligned .opposed := obligation _ _

/- 《河南省畜牧条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192acdaa0677fea
-/
/- 原文节选　第四条　县级以上人民政府应当加强对畜牧业的领导，协调解决畜牧业发展中的重大问题，将畜牧业发展纳入国民经济和社会发展规划，支持构建现代畜禽养殖、动物防疫和加工流通体系，提高畜牧业综合生产能力。 -/
def norm_f4d2cdaac189_4 : Norm := ⟨"县级以上人民政府", "加强对畜牧业的领导，协调解决畜牧业发展中的重大问题，将畜牧业发展纳入国民经济和社会发展规划，支持构建现代畜禽养殖、动物防疫和加工流通体系，提高畜牧业综合生产能力", .require⟩
theorem cases_f4d2cdaac189_4 : Cases norm_f4d2cdaac189_4 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县级以上人民政府应当按照本行政区域确定的发展目标、国土空间规划和地方资源禀赋，制定本行政区域畜牧业发展规划，统筹畜牧业发展，优化产业结构，保障畜禽产品供给，构建现代畜牧业生产体系、经营体系和产业体系。 -/
def norm_f4d2cdaac189_9 : Norm := ⟨"县级以上人民政府", "按照本行政区域确定的发展目标、国土空间规划和地方资源禀赋，制定本行政区域畜牧业发展规划，统筹畜牧业发展，优化产业结构，保障畜禽产品供给，构建现代畜牧业生产体系、经营体系和产业体系", .require⟩
theorem cases_f4d2cdaac189_9 : Cases norm_f4d2cdaac189_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上人民政府应当根据本地实际推行规模化养殖、养殖专业合作社和现代家庭牧场等发展模式，推进畜牧业布局区域化、生产标准化、经营规模化、发展产业化、产品绿色化。 -/
def norm_f4d2cdaac189_10 : Norm := ⟨"县级以上人民政府", "根据本地实际推行规模化养殖、养殖专业合作社和现代家庭牧场等发展模式，推进畜牧业布局区域化、生产标准化、经营规模化、发展产业化、产品绿色化", .require⟩
theorem cases_f4d2cdaac189_10 : Cases norm_f4d2cdaac189_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县级以上人民政府应当支持畜牧业品牌建设，引导畜牧业生产经营者研发差异化、特色化产品，保证产品安全，提升产品质量，提高优质、特色、高端畜禽产品的比重和供应能力。 -/
def norm_f4d2cdaac189_11 : Norm := ⟨"县级以上人民政府", "支持畜牧业品牌建设，引导畜牧业生产经营者研发差异化、特色化产品，保证产品安全，提升产品质量，提高优质、特色、高端畜禽产品的比重和供应能力", .require⟩
theorem cases_f4d2cdaac189_11 : Cases norm_f4d2cdaac189_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　省人民政府及其有关部门应当重点培育畜禽产品精深加工龙头企业和现代化冷链物流企业，发挥龙头企业带动作用，提高畜禽产品精深加工、冷链物流服务水平。 -/
def norm_f4d2cdaac189_12 : Norm := ⟨"省人民政府及其有关部门", "重点培育畜禽产品精深加工龙头企业和现代化冷链物流企业，发挥龙头企业带动作用，提高畜禽产品精深加工、冷链物流服务水平", .require⟩
theorem cases_f4d2cdaac189_12 : Cases norm_f4d2cdaac189_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级以上人民政府应当逐步提高对畜牧业投入的总体水平，在预算内安排支持畜牧业高质量发展的良种补贴、贴息补助、保费补贴等资金和畜禽遗传资源保护经费。 -/
def norm_f4d2cdaac189_13 : Norm := ⟨"县级以上人民政府", "逐步提高对畜牧业投入的总体水平，在预算内安排支持畜牧业高质量发展的良种补贴、贴息补助、保费补贴等资金和畜禽遗传资源保护经费", .require⟩
theorem cases_f4d2cdaac189_13 : Cases norm_f4d2cdaac189_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　省人民政府农业农村主管部门应当根据全国畜禽遗传资源保护和利用规划以及本行政区域内的畜禽遗传资源状况，制定、调整并公布省级畜禽遗传资源保护名录，并报国务院农业农村主管部门备案，加强对地方畜禽遗传资源的保护。 -/
def norm_f4d2cdaac189_14 : Norm := ⟨"省人民政府农业农村主管部门", "根据全国畜禽遗传资源保护和利用规划以及本行政区域内的畜禽遗传资源状况，制定、调整并公布省级畜禽遗传资源保护名录，并报国务院农业农村主管部门备案，加强对地方畜禽遗传资源的保护", .require⟩
theorem cases_f4d2cdaac189_14 : Cases norm_f4d2cdaac189_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　省人民政府农业农村主管部门应当根据省级畜禽遗传资源保护名录，建立或者确定省级畜禽遗传资源保种场、保护区和基因库，承担畜禽遗传资源保护任务。 -/
def norm_f4d2cdaac189_16 : Norm := ⟨"省人民政府农业农村主管部门", "根据省级畜禽遗传资源保护名录，建立或者确定省级畜禽遗传资源保种场、保护区和基因库，承担畜禽遗传资源保护任务", .require⟩
theorem cases_f4d2cdaac189_16 : Cases norm_f4d2cdaac189_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　县级以上人民政府应当保障畜禽遗传资源保种场和基因库用地需求。 -/
def norm_f4d2cdaac189_17 : Norm := ⟨"县级以上人民政府", "保障畜禽遗传资源保种场和基因库用地需求", .require⟩
theorem cases_f4d2cdaac189_17 : Cases norm_f4d2cdaac189_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　省人民政府农业农村主管部门应当设立由专业人员组成的畜禽遗传资源委员会，完善畜禽遗传资源保护制度，负责畜禽遗传资源相关技术支持和咨询工作。 -/
def norm_f4d2cdaac189_18 : Norm := ⟨"省人民政府农业农村主管部门", "设立由专业人员组成的畜禽遗传资源委员会，完善畜禽遗传资源保护制度，负责畜禽遗传资源相关技术支持和咨询工作", .require⟩
theorem cases_f4d2cdaac189_18 : Cases norm_f4d2cdaac189_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　省人民政府农业农村主管部门应当建立健全畜禽良种繁育体系，组织实施省级畜禽遗传改良计划，支持畜禽核心育种场、种公畜站、良种繁育基地建设以及地方特色畜禽品种选育和优良品种推广使用。 -/
def norm_f4d2cdaac189_19 : Norm := ⟨"省人民政府农业农村主管部门", "建立健全畜禽良种繁育体系，组织实施省级畜禽遗传改良计划，支持畜禽核心育种场、种公畜站、良种繁育基地建设以及地方特色畜禽品种选育和优良品种推广使用", .require⟩
theorem cases_f4d2cdaac189_19 : Cases norm_f4d2cdaac189_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县级以上人民政府畜牧业主管部门应当采取措施在本行政区域内推广优良种畜品种，指导育种场、种公畜站和良种繁育基地建设，改善畜禽繁育条件，建立区域性共享种畜站，为养殖企业和农户提供服务。 -/
def norm_f4d2cdaac189_20 : Norm := ⟨"县级以上人民政府畜牧业主管部门", "采取措施在本行政区域内推广优良种畜品种，指导育种场、种公畜站和良种繁育基地建设，改善畜禽繁育条件，建立区域性共享种畜站，为养殖企业和农户提供服务", .require⟩
theorem cases_f4d2cdaac189_20 : Cases norm_f4d2cdaac189_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县级以上人民政府畜牧业主管部门应当根据畜牧业发展规划和市场需求，引导和支持畜牧业结构调整，扶持优质草畜生产，发展优势和特色畜禽生产，提高畜禽产品市场竞争力。 -/
def norm_f4d2cdaac189_22 : Norm := ⟨"县级以上人民政府畜牧业主管部门", "根据畜牧业发展规划和市场需求，引导和支持畜牧业结构调整，扶持优质草畜生产，发展优势和特色畜禽生产，提高畜禽产品市场竞争力", .require⟩
theorem cases_f4d2cdaac189_22 : Cases norm_f4d2cdaac189_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　各级人民政府应当保障畜禽养殖用地合理需求。 -/
def norm_f4d2cdaac189_24 : Norm := ⟨"各级人民政府", "保障畜禽养殖用地合理需求", .require⟩
theorem cases_f4d2cdaac189_24 : Cases norm_f4d2cdaac189_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级以上人民政府应当加强畜禽产品基地建设，引导养殖、加工企业与中小养殖场（户）建立稳定的合作关系，形成利益共享、风险共担的经营机制。 -/
def norm_f4d2cdaac189_25 : Norm := ⟨"县级以上人民政府", "加强畜禽产品基地建设，引导养殖、加工企业与中小养殖场（户）建立稳定的合作关系，形成利益共享、风险共担的经营机制", .require⟩
theorem cases_f4d2cdaac189_25 : Cases norm_f4d2cdaac189_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　县级以上人民政府应当组织有关部门加强畜禽养殖业污染防治工作，督促畜禽养殖场（户）做好畜禽养殖废弃物的无害化处理和综合利用工作。 -/
def norm_f4d2cdaac189_31 : Norm := ⟨"县级以上人民政府", "组织有关部门加强畜禽养殖业污染防治工作，督促畜禽养殖场（户）做好畜禽养殖废弃物的无害化处理和综合利用工作", .require⟩
theorem cases_f4d2cdaac189_31 : Cases norm_f4d2cdaac189_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　县级以上人民政府及有关部门应当科学规划畜禽交易市场，规范市场交易秩序，营造良好交易环境，建设统一开放、竞争有序、安全便捷的畜禽交易市场体系。 -/
def norm_f4d2cdaac189_34 : Norm := ⟨"县级以上人民政府及有关部门", "科学规划畜禽交易市场，规范市场交易秩序，营造良好交易环境，建设统一开放、竞争有序、安全便捷的畜禽交易市场体系", .require⟩
theorem cases_f4d2cdaac189_34 : Cases norm_f4d2cdaac189_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　县级以上人民政府应当根据农产品批发市场发展规划，对在畜禽集散地建立畜禽批发市场给予扶持。 -/
def norm_f4d2cdaac189_35 : Norm := ⟨"县级以上人民政府", "根据农产品批发市场发展规划，对在畜禽集散地建立畜禽批发市场给予扶持", .require⟩
theorem cases_f4d2cdaac189_35 : Cases norm_f4d2cdaac189_35 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　县级以上人民政府畜牧业主管部门应当加强对畜禽质量安全的监督管理，制定畜禽质量安全监督抽查和畜禽产品质量安全风险监测计划，按照计划开展抽查和监测工作。 -/
def norm_f4d2cdaac189_47 : Norm := ⟨"县级以上人民政府畜牧业主管部门", "加强对畜禽质量安全的监督管理，制定畜禽质量安全监督抽查和畜禽产品质量安全风险监测计划，按照计划开展抽查和监测工作", .require⟩
theorem cases_f4d2cdaac189_47 : Cases norm_f4d2cdaac189_47 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　县级以上人民政府畜牧业主管部门应当做好本行政区域内的畜牧业信息数据管理工作，健全畜牧业信息收集和资源整合制度，构建全产业链信息化监管模式，提升畜牧业智能监管水平。 -/
def norm_f4d2cdaac189_50 : Norm := ⟨"县级以上人民政府畜牧业主管部门", "做好本行政区域内的畜牧业信息数据管理工作，健全畜牧业信息收集和资源整合制度，构建全产业链信息化监管模式，提升畜牧业智能监管水平", .require⟩
theorem cases_f4d2cdaac189_50 : Cases norm_f4d2cdaac189_50 .aligned .opposed := obligation _ _

/- 《河南省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180506950253cae
-/
/- 原文节选　第六条　县级以上人民政府应当将矛盾纠纷多元预防化解工作纳入国民经济和社会发展规划，列入法治政府建设规划，注重预防化解矛盾纠纷能力建设，培育各类化解矛盾纠纷组织，建立多元化解矛盾纠纷工作培训机制，督促有关部门落实多元预防化解矛盾纠纷工作职责。 -/
def norm_2b4ffb3c0643_6 : Norm := ⟨"县级以上人民政府", "将矛盾纠纷多元预防化解工作纳入国民经济和社会发展规划，列入法治政府建设规划，注重预防化解矛盾纠纷能力建设，培育各类化解矛盾纠纷组织，建立多元化解矛盾纠纷工作培训机制，督促有关部门落实多元预防化解矛盾纠纷工作职责", .require⟩
theorem cases_2b4ffb3c0643_6 : Cases norm_2b4ffb3c0643_6 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　各级人民政府及其有关部门应当坚持严格规范公正文明执法，全面推行行政执法公示制度、执法全过程记录制度、重大执法决定法制审核制度，加强行政执法监督，依法及时纠正下级的违法或者不适当行政执法行为，预防和减少行政争议的发生。 -/
def norm_2b4ffb3c0643_15 : Norm := ⟨"各级人民政府及其有关部门", "坚持严格规范公正文明执法，全面推行行政执法公示制度、执法全过程记录制度、重大执法决定法制审核制度，加强行政执法监督，依法及时纠正下级的违法或者不适当行政执法行为，预防和减少行政争议的发生", .require⟩
theorem cases_2b4ffb3c0643_15 : Cases norm_2b4ffb3c0643_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　司法行政部门应当加强人民调解网络体系建设，推动县（市、区）、乡镇（街道）、村（居）民委员会、企业事业单位、社会团体和其他组织健全人民调解组织，推动行业主管部门在矛盾纠纷易发多发领域设立行业性、专业性人民调解组织。 -/
def norm_2b4ffb3c0643_23 : Norm := ⟨"司法行政部门", "加强人民调解网络体系建设，推动县（市、区）、乡镇（街道）、村（居）民委员会、企业事业单位、社会团体和其他组织健全人民调解组织，推动行业主管部门在矛盾纠纷易发多发领域设立行业性、专业性人民调解组织", .require⟩
theorem cases_2b4ffb3c0643_23 : Cases norm_2b4ffb3c0643_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　司法行政部门应当指导人民调解组织，发挥人民调解员遍布基层、贴近群众的优势，开展矛盾纠纷化解工作。 -/
def norm_2b4ffb3c0643_25 : Norm := ⟨"司法行政部门", "指导人民调解组织，发挥人民调解员遍布基层、贴近群众的优势，开展矛盾纠纷化解工作", .require⟩
theorem cases_2b4ffb3c0643_25 : Cases norm_2b4ffb3c0643_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　仲裁机构应当拓宽仲裁员聘任渠道，依法探索聘任有较高威望、善于调处民间矛盾纠纷的人士参与仲裁调解工作，引导当事人和解或者调解。 -/
def norm_2b4ffb3c0643_30 : Norm := ⟨"仲裁机构", "拓宽仲裁员聘任渠道，依法探索聘任有较高威望、善于调处民间矛盾纠纷的人士参与仲裁调解工作，引导当事人和解或者调解", .require⟩
theorem cases_2b4ffb3c0643_30 : Cases norm_2b4ffb3c0643_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　信访工作机构应当健全工作机制，充分发挥信访化解矛盾纠纷作用，畅通信访渠道，加强网上信访建设，推行下基层接访工作制度，及时有效化解重大、疑难信访积案，推动解决群众合理合法诉求。 -/
def norm_2b4ffb3c0643_32 : Norm := ⟨"信访工作机构", "健全工作机制，充分发挥信访化解矛盾纠纷作用，畅通信访渠道，加强网上信访建设，推行下基层接访工作制度，及时有效化解重大、疑难信访积案，推动解决群众合理合法诉求", .require⟩
theorem cases_2b4ffb3c0643_32 : Cases norm_2b4ffb3c0643_32 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　司法行政部门应当加强公共法律服务平台建设，引导律师事务所、法律援助机构、基层法律服务机构、公证机构、司法鉴定机构、仲裁机构及其人员参与矛盾纠纷化解工作。 -/
def norm_2b4ffb3c0643_43 : Norm := ⟨"司法行政部门", "加强公共法律服务平台建设，引导律师事务所、法律援助机构、基层法律服务机构、公证机构、司法鉴定机构、仲裁机构及其人员参与矛盾纠纷化解工作", .require⟩
theorem cases_2b4ffb3c0643_43 : Cases norm_2b4ffb3c0643_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　司法行政部门应当会同民政部门，指导调解组织、调解员依法自愿成立调解协会。 -/
def norm_2b4ffb3c0643_45 : Norm := ⟨"司法行政部门", "会同民政部门，指导调解组织、调解员依法自愿成立调解协会", .require⟩
theorem cases_2b4ffb3c0643_45 : Cases norm_2b4ffb3c0643_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　各级人民政府应当将多元预防化解矛盾纠纷相关经费列入同级财政预算。 -/
def norm_2b4ffb3c0643_47 : Norm := ⟨"各级人民政府", "将多元预防化解矛盾纠纷相关经费列入同级财政预算", .require⟩
theorem cases_2b4ffb3c0643_47 : Cases norm_2b4ffb3c0643_47 .aligned .opposed := obligation _ _

/- 《河南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c89826c17b46
-/
/- 原文节选　第八条　各级国家机关应当加强诚信建设。 -/
def norm_d26d6050f7b1_8 : Norm := ⟨"各级国家机关", "加强诚信建设", .require⟩
theorem cases_d26d6050f7b1_8 : Cases norm_d26d6050f7b1_8 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　公共信用信息提供单位应当按照公共信用信息目录记录信用主体的公共信用信息。 -/
def norm_d26d6050f7b1_12 : Norm := ⟨"公共信用信息提供单位", "按照公共信用信息目录记录信用主体的公共信用信息", .require⟩
theorem cases_d26d6050f7b1_12 : Cases norm_d26d6050f7b1_12 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市场信用信息提供单位应当按照市场信用信息目录依法记录、采集市场信用信息。 -/
def norm_d26d6050f7b1_15 : Norm := ⟨"市场信用信息提供单位", "按照市场信用信息目录依法记录、采集市场信用信息", .require⟩
theorem cases_d26d6050f7b1_15 : Cases norm_d26d6050f7b1_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　社会信用信息提供单位应当建立健全社会信用信息审核机制，并对其提供的社会信用信息的合法性、真实性、准确性负责。 -/
def norm_d26d6050f7b1_17 : Norm := ⟨"社会信用信息提供单位", "建立健全社会信用信息审核机制，并对其提供的社会信用信息的合法性、真实性、准确性负责", .require⟩
theorem cases_d26d6050f7b1_17 : Cases norm_d26d6050f7b1_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　省社会信用工作主管部门应当制定并公布社会信用信息查询服务规范，通过平台网站、移动终端、服务窗口等途径向社会提供便捷的查询服务。 -/
def norm_d26d6050f7b1_21 : Norm := ⟨"省社会信用工作主管部门", "制定并公布社会信用信息查询服务规范，通过平台网站、移动终端、服务窗口等途径向社会提供便捷的查询服务", .require⟩
theorem cases_d26d6050f7b1_21 : Cases norm_d26d6050f7b1_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　省人民政府应当加强组织协调，推动省信用信息共享平台与金融信用信息基础数据库合作开放，与省网上政务服务平台、国家企业信用信息公示系统（河南）以及省级其他重要业务应用系统实现互联互通、信息共享。 -/
def norm_d26d6050f7b1_23 : Norm := ⟨"省人民政府", "加强组织协调，推动省信用信息共享平台与金融信用信息基础数据库合作开放，与省网上政务服务平台、国家企业信用信息公示系统（河南）以及省级其他重要业务应用系统实现互联互通、信息共享", .require⟩
theorem cases_d26d6050f7b1_23 : Cases norm_d26d6050f7b1_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　县级以上人民政府应当会同同级监察机关、审判机关、检察机关建立跨部门、跨领域、跨地区的守信联合激励和失信联合惩戒机制，加强信用分级分类监管，营造社会诚信环境。 -/
def norm_d26d6050f7b1_26 : Norm := ⟨"县级以上人民政府", "会同同级监察机关、审判机关、检察机关建立跨部门、跨领域、跨地区的守信联合激励和失信联合惩戒机制，加强信用分级分类监管，营造社会诚信环境", .require⟩
theorem cases_d26d6050f7b1_26 : Cases norm_d26d6050f7b1_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　省社会信用工作主管部门应当会同有关部门依照法律、法规和国家有关规定，编制信用激励和惩戒措施清单，明确守信联合激励和失信联合惩戒的具体事项、实施对象、实施手段、实施主体、实施依据等内容，并向社会公布。 -/
def norm_d26d6050f7b1_29 : Norm := ⟨"省社会信用工作主管部门", "会同有关部门依照法律、法规和国家有关规定，编制信用激励和惩戒措施清单，明确守信联合激励和失信联合惩戒的具体事项、实施对象、实施手段、实施主体、实施依据等内容，并向社会公布", .require⟩
theorem cases_d26d6050f7b1_29 : Cases norm_d26d6050f7b1_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　省社会信用工作主管部门应当会同有关部门建立健全信用主体权益保护制度，建立责任追究机制、异议处理机制和信用修复机制。 -/
def norm_d26d6050f7b1_38 : Norm := ⟨"省社会信用工作主管部门", "会同有关部门建立健全信用主体权益保护制度，建立责任追究机制、异议处理机制和信用修复机制", .require⟩
theorem cases_d26d6050f7b1_38 : Cases norm_d26d6050f7b1_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　县级以上人民政府应当制定相关信用服务行业发展规划及政策，培育、规范信用服务行业健康有序发展。 -/
def norm_d26d6050f7b1_47 : Norm := ⟨"县级以上人民政府", "制定相关信用服务行业发展规划及政策，培育、规范信用服务行业健康有序发展", .require⟩
theorem cases_d26d6050f7b1_47 : Cases norm_d26d6050f7b1_47 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　各级国家机关应当健全权力运行制约和监督体系，加强自身信用建设和对本单位工作人员的守信教育，建立国家机关工作人员信用档案制度。 -/
def norm_d26d6050f7b1_52 : Norm := ⟨"各级国家机关", "健全权力运行制约和监督体系，加强自身信用建设和对本单位工作人员的守信教育，建立国家机关工作人员信用档案制度", .require⟩
theorem cases_d26d6050f7b1_52 : Cases norm_d26d6050f7b1_52 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　县级以上人民政府应当加强信用监管，创新监管机制，提高监管能力，建立健全以信用为基础的新型监管机制。 -/
def norm_d26d6050f7b1_53 : Norm := ⟨"县级以上人民政府", "加强信用监管，创新监管机制，提高监管能力，建立健全以信用为基础的新型监管机制", .require⟩
theorem cases_d26d6050f7b1_53 : Cases norm_d26d6050f7b1_53 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　各级监察机关应当依法公开监察工作信息，加强对监察人员执行职务和遵守法律情况的监督，并接受法律监督、民主监督和社会监督。 -/
def norm_d26d6050f7b1_55 : Norm := ⟨"各级监察机关", "依法公开监察工作信息，加强对监察人员执行职务和遵守法律情况的监督，并接受法律监督、民主监督和社会监督", .require⟩
theorem cases_d26d6050f7b1_55 : Cases norm_d26d6050f7b1_55 .aligned .opposed := obligation _ _

/- 原文节选　第六十条　省社会信用工作主管部门应当组织有关部门制定公共信用综合评价办法，报省人民政府批准后公布实施。 -/
def norm_d26d6050f7b1_60 : Norm := ⟨"省社会信用工作主管部门", "组织有关部门制定公共信用综合评价办法，报省人民政府批准后公布实施", .require⟩
theorem cases_d26d6050f7b1_60 : Cases norm_d26d6050f7b1_60 .aligned .opposed := obligation _ _

/- 原文节选　第六十三条　县级以上人民政府应当制定诚信教育发展规划，在全社会开展社会公德、职业道德、家庭美德和个人品德教育。 -/
def norm_d26d6050f7b1_63 : Norm := ⟨"县级以上人民政府", "制定诚信教育发展规划，在全社会开展社会公德、职业道德、家庭美德和个人品德教育", .require⟩
theorem cases_d26d6050f7b1_63 : Cases norm_d26d6050f7b1_63 .aligned .opposed := obligation _ _

/- 《河南省社会治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0499b95062df
-/
/- 原文节选　第五条　县级以上人民政府应当将社会治理纳入国民经济和社会发展规划，统筹推动社会治理与经济社会协调发展，定期研究社会治理工作中的重大事项，并将社会治理所需经费纳入本级财政预算。 -/
def norm_414b8e932f98_5 : Norm := ⟨"县级以上人民政府", "将社会治理纳入国民经济和社会发展规划，统筹推动社会治理与经济社会协调发展，定期研究社会治理工作中的重大事项，并将社会治理所需经费纳入本级财政预算", .require⟩
theorem cases_414b8e932f98_5 : Cases norm_414b8e932f98_5 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　各级人民政府应当立足更好服务群众，加强基本公共服务、基础民生服务、多样化社会服务体系建设，统筹配置养老、托幼、助残、教育、医疗、文体、商业、交通等公共服务设施，推动服务资源向基层下沉，促进基本公共服务均等化、普惠化、便捷化、优质化。 -/
def norm_414b8e932f98_11 : Norm := ⟨"各级人民政府", "立足更好服务群众，加强基本公共服务、基础民生服务、多样化社会服务体系建设，统筹配置养老、托幼、助残、教育、医疗、文体、商业、交通等公共服务设施，推动服务资源向基层下沉，促进基本公共服务均等化、普惠化、便捷化、优质化", .require⟩
theorem cases_414b8e932f98_11 : Cases norm_414b8e932f98_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　各级人民政府应当健全覆盖全民、统筹城乡、公平统一、安全规范、可持续的多层次社会保障体系，完善教育、养老和医疗保障体系，健全灵活就业人员、农民工、新就业形态人员社会保障制度，扩大失业、工伤、生育保险覆盖面，为人民群众提供更加充分、更加可靠、更加公平的社会保障。 -/
def norm_414b8e932f98_12 : Norm := ⟨"各级人民政府", "健全覆盖全民、统筹城乡、公平统一、安全规范、可持续的多层次社会保障体系，完善教育、养老和医疗保障体系，健全灵活就业人员、农民工、新就业形态人员社会保障制度，扩大失业、工伤、生育保险覆盖面，为人民群众提供更加充分、更加可靠、更加公平的社会保障", .require⟩
theorem cases_414b8e932f98_12 : Cases norm_414b8e932f98_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　各级人民政府应当实施就业优先战略，健全就业公共服务体系，支持各类经营主体稳岗扩岗，加强对高校毕业生、农民工、就业困难人员等重点群体的就业支持，促进高质量充分就业。 -/
def norm_414b8e932f98_13 : Norm := ⟨"各级人民政府", "实施就业优先战略，健全就业公共服务体系，支持各类经营主体稳岗扩岗，加强对高校毕业生、农民工、就业困难人员等重点群体的就业支持，促进高质量充分就业", .require⟩
theorem cases_414b8e932f98_13 : Cases norm_414b8e932f98_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　司法行政部门应当优化法律援助、人民调解、仲裁、公证、司法鉴定、法治宣传等法律服务，引导社会组织、法律服务机构、法律工作者及具有法律专长的人员参与公共法律服务，推进现代公共法律服务体系建设。 -/
def norm_414b8e932f98_14 : Norm := ⟨"司法行政部门", "优化法律援助、人民调解、仲裁、公证、司法鉴定、法治宣传等法律服务，引导社会组织、法律服务机构、法律工作者及具有法律专长的人员参与公共法律服务，推进现代公共法律服务体系建设", .require⟩
theorem cases_414b8e932f98_14 : Cases norm_414b8e932f98_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　卫生健康部门应当会同教育、公安、民政、司法行政等部门和工会、共青团、妇联等人民团体建立健全社会心理服务体系和危机干预机制，加强心理健康知识宣传、指导、咨询服务等工作，防范化解因心理问题引发的个人极端行为风险。 -/
def norm_414b8e932f98_15 : Norm := ⟨"卫生健康部门", "会同教育、公安、民政、司法行政等部门和工会、共青团、妇联等人民团体建立健全社会心理服务体系和危机干预机制，加强心理健康知识宣传、指导、咨询服务等工作，防范化解因心理问题引发的个人极端行为风险", .require⟩
theorem cases_414b8e932f98_15 : Cases norm_414b8e932f98_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　各级人民政府及有关单位应当畅通群众诉求表达、利益协调、权益救济通道，用好12345政务服务便民热线等载体平台，及时回应群众的利益诉求，妥善解决群众反映的问题。 -/
def norm_414b8e932f98_16 : Norm := ⟨"各级人民政府及有关单位", "畅通群众诉求表达、利益协调、权益救济通道，用好12345政务服务便民热线等载体平台，及时回应群众的利益诉求，妥善解决群众反映的问题", .require⟩
theorem cases_414b8e932f98_16 : Cases norm_414b8e932f98_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　县级以上人民政府及有关单位应当推动数字智能技术与公共服务深度融合，加快信息数据依法互通共享，运用数字技术创新治理和服务模式，加强交通、医疗、康养、食品安全、教育、城管、安防、生态环境监控等“智慧＋”建设，扩大优质数字公共服务资源覆盖面，提升社会治理体系和治理能力现代化水平。 -/
def norm_414b8e932f98_17 : Norm := ⟨"县级以上人民政府及有关单位", "推动数字智能技术与公共服务深度融合，加快信息数据依法互通共享，运用数字技术创新治理和服务模式，加强交通、医疗、康养、食品安全、教育、城管、安防、生态环境监控等“智慧＋”建设，扩大优质数字公共服务资源覆盖面，提升社会治理体系和治理能力现代化水平", .require⟩
theorem cases_414b8e932f98_17 : Cases norm_414b8e932f98_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　村（居）民委员会应当实行民主协商、民主决策、民主管理和民主监督，建立健全议事协商制度，组织村（居）民协商解决涉及城乡社区公共利益的重大决策事项，以及村（居）民反映强烈、迫切要求解决的实际困难和矛盾纠纷等，支持、引导群众依靠自身力量解决基层治理中的问题。 -/
def norm_414b8e932f98_23 : Norm := ⟨"村（居）民委员会", "实行民主协商、民主决策、民主管理和民主监督，建立健全议事协商制度，组织村（居）民协商解决涉及城乡社区公共利益的重大决策事项，以及村（居）民反映强烈、迫切要求解决的实际困难和矛盾纠纷等，支持、引导群众依靠自身力量解决基层治理中的问题", .require⟩
theorem cases_414b8e932f98_23 : Cases norm_414b8e932f98_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　村（居）民委员会应当协助乡镇人民政府、街道办事处开展基层治理工作，充分发挥维护社会稳定、化解矛盾纠纷第一道防线作用，依法组织和动员村（居）民参与社会治安巡防、安全隐患排查、矛盾纠纷化解、政策法规宣传等工作，将基层治理相关内容依法纳入村规民约、居民公约。 -/
def norm_414b8e932f98_24 : Norm := ⟨"村（居）民委员会", "协助乡镇人民政府、街道办事处开展基层治理工作，充分发挥维护社会稳定、化解矛盾纠纷第一道防线作用，依法组织和动员村（居）民参与社会治安巡防、安全隐患排查、矛盾纠纷化解、政策法规宣传等工作，将基层治理相关内容依法纳入村规民约、居民公约", .require⟩
theorem cases_414b8e932f98_24 : Cases norm_414b8e932f98_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　社区居民委员会应当加强对业主委员会的指导，对住宅小区内的社会治理事项进行民主协商，共同推进平安小区建设，化解邻里矛盾纠纷，维护社区治安秩序和业主合法权益。 -/
def norm_414b8e932f98_26 : Norm := ⟨"社区居民委员会", "加强对业主委员会的指导，对住宅小区内的社会治理事项进行民主协商，共同推进平安小区建设，化解邻里矛盾纠纷，维护社区治安秩序和业主合法权益", .require⟩
theorem cases_414b8e932f98_26 : Cases norm_414b8e932f98_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　各级人民政府应当加强公益性、行业性、枢纽型社会组织和社区社会组织建设，加大对社会组织的政策支持和资金扶持力度，通过购买服务等方式支持、引导社会组织参与基层治理和社会服务，增强社会组织化解矛盾、提供服务、参与治理的能力。 -/
def norm_414b8e932f98_27 : Norm := ⟨"各级人民政府", "加强公益性、行业性、枢纽型社会组织和社区社会组织建设，加大对社会组织的政策支持和资金扶持力度，通过购买服务等方式支持、引导社会组织参与基层治理和社会服务，增强社会组织化解矛盾、提供服务、参与治理的能力", .require⟩
theorem cases_414b8e932f98_27 : Cases norm_414b8e932f98_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　各级人民政府及有关部门应当运用法治思维和法治方式，充分发挥调解、公证、仲裁、行政裁决、行政复议、诉讼等作用，并建立健全各类解纷方式之间的衔接联动机制，依法化解矛盾纠纷。 -/
def norm_414b8e932f98_36 : Norm := ⟨"各级人民政府及有关部门", "运用法治思维和法治方式，充分发挥调解、公证、仲裁、行政裁决、行政复议、诉讼等作用，并建立健全各类解纷方式之间的衔接联动机制，依法化解矛盾纠纷", .require⟩
theorem cases_414b8e932f98_36 : Cases norm_414b8e932f98_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　省人民政府及有关部门应当建立行政调解工作机制，明确行政调解范围，规范行政调解程序。 -/
def norm_414b8e932f98_38 : Norm := ⟨"省人民政府及有关部门", "建立行政调解工作机制，明确行政调解范围，规范行政调解程序", .require⟩
theorem cases_414b8e932f98_38 : Cases norm_414b8e932f98_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　信访部门应当深入推进信访工作法治化，畅通信访渠道，依法规范信访秩序，督促化解信访突出问题，推动解决群众合法合理诉求。 -/
def norm_414b8e932f98_41 : Norm := ⟨"信访部门", "深入推进信访工作法治化，畅通信访渠道，依法规范信访秩序，督促化解信访突出问题，推动解决群众合法合理诉求", .require⟩
theorem cases_414b8e932f98_41 : Cases norm_414b8e932f98_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　各级人民政府及有关部门应当按照打防结合、整体防控、专群结合、群防群治的原则，建立健全立体化、法治化、专业化、智能化的社会治安整体防控体系。 -/
def norm_414b8e932f98_42 : Norm := ⟨"各级人民政府及有关部门", "按照打防结合、整体防控、专群结合、群防群治的原则，建立健全立体化、法治化、专业化、智能化的社会治安整体防控体系", .require⟩
theorem cases_414b8e932f98_42 : Cases norm_414b8e932f98_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　县级以上人民政府应当依法推进公共安全视频监控系统建设，建立健全信息共享和管理机制，整合各类视频图像和数字化资源，强化系统联网、应用和安全防护。 -/
def norm_414b8e932f98_43 : Norm := ⟨"县级以上人民政府", "依法推进公共安全视频监控系统建设，建立健全信息共享和管理机制，整合各类视频图像和数字化资源，强化系统联网、应用和安全防护", .require⟩
theorem cases_414b8e932f98_43 : Cases norm_414b8e932f98_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　县级以上人民政府应当建立健全反电信网络诈骗协调工作制度，组织领导本行政区域内反电信网络诈骗工作。 -/
def norm_414b8e932f98_45 : Norm := ⟨"县级以上人民政府", "建立健全反电信网络诈骗协调工作制度，组织领导本行政区域内反电信网络诈骗工作", .require⟩
theorem cases_414b8e932f98_45 : Cases norm_414b8e932f98_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　县级以上人民政府应当加强对流动人口服务和管理工作的领导，组织公安、民政、人力资源社会保障、自然资源、住房城乡建设、卫生健康等部门完善流动人口综合服务管理信息，实现信息共享。 -/
def norm_414b8e932f98_47 : Norm := ⟨"县级以上人民政府", "加强对流动人口服务和管理工作的领导，组织公安、民政、人力资源社会保障、自然资源、住房城乡建设、卫生健康等部门完善流动人口综合服务管理信息，实现信息共享", .require⟩
theorem cases_414b8e932f98_47 : Cases norm_414b8e932f98_47 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　教育部门应当会同有关部门依法建立校园欺凌防控制度。 -/
def norm_414b8e932f98_50 : Norm := ⟨"教育部门", "会同有关部门依法建立校园欺凌防控制度", .require⟩
theorem cases_414b8e932f98_50 : Cases norm_414b8e932f98_50 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　县级以上人民政府应当建立健全地方金融风险防范化解工作机制，制定金融突发事件应急预案，依法打击非法金融活动，及时稳妥处置金融风险。 -/
def norm_414b8e932f98_53 : Norm := ⟨"县级以上人民政府", "建立健全地方金融风险防范化解工作机制，制定金融突发事件应急预案，依法打击非法金融活动，及时稳妥处置金融风险", .require⟩
theorem cases_414b8e932f98_53 : Cases norm_414b8e932f98_53 .aligned .opposed := obligation _ _

/- 原文节选　第五十四条　县级人民政府应当对本行政区域内容易引发自然灾害、事故灾难和公共卫生事件的危险源、危险区域进行调查、登记、风险评估，定期进行检查、监控，并责令有关单位采取安全防范措施。 -/
def norm_414b8e932f98_54 : Norm := ⟨"县级人民政府", "对本行政区域内容易引发自然灾害、事故灾难和公共卫生事件的危险源、危险区域进行调查、登记、风险评估，定期进行检查、监控，并责令有关单位采取安全防范措施", .require⟩
theorem cases_414b8e932f98_54 : Cases norm_414b8e932f98_54 .aligned .opposed := obligation _ _

/- 原文节选　第五十六条　县级以上人民政府应当建立健全突发公共卫生事件监测预警处置机制，加强疾病预防控制、医疗救治和相关科技支撑、物资保障体系建设，完善风险评估、流行病学调查、检验检测、疫情报告、应急处置、联防联控等制度，提高应对和防范化解突发公共卫生事件的能力。 -/
def norm_414b8e932f98_56 : Norm := ⟨"县级以上人民政府", "建立健全突发公共卫生事件监测预警处置机制，加强疾病预防控制、医疗救治和相关科技支撑、物资保障体系建设，完善风险评估、流行病学调查、检验检测、疫情报告、应急处置、联防联控等制度，提高应对和防范化解突发公共卫生事件的能力", .require⟩
theorem cases_414b8e932f98_56 : Cases norm_414b8e932f98_56 .aligned .opposed := obligation _ _

/- 原文节选　第五十七条　县级以上人民政府应当加强对安全生产工作的领导，建立健全安全生产工作协调机制。 -/
def norm_414b8e932f98_57 : Norm := ⟨"县级以上人民政府", "加强对安全生产工作的领导，建立健全安全生产工作协调机制", .require⟩
theorem cases_414b8e932f98_57 : Cases norm_414b8e932f98_57 .aligned .opposed := obligation _ _

/- 原文节选　第五十八条　县级以上人民政府应当加强对大型群众性活动安全管理工作的领导，建立工作协调机制，采取必要保障措施，组织有关部门做好安全管理工作。 -/
def norm_414b8e932f98_58 : Norm := ⟨"县级以上人民政府", "加强对大型群众性活动安全管理工作的领导，建立工作协调机制，采取必要保障措施，组织有关部门做好安全管理工作", .require⟩
theorem cases_414b8e932f98_58 : Cases norm_414b8e932f98_58 .aligned .opposed := obligation _ _

/- 原文节选　第六十二条　县级以上人民政府及有关部门应当加强对人工智能、大数据等新技术和网络直播、数字经济、共享经济、低空经济等新业态的安全监督管理。 -/
def norm_414b8e932f98_62 : Norm := ⟨"县级以上人民政府及有关部门", "加强对人工智能、大数据等新技术和网络直播、数字经济、共享经济、低空经济等新业态的安全监督管理", .require⟩
theorem cases_414b8e932f98_62 : Cases norm_414b8e932f98_62 .aligned .opposed := obligation _ _

/- 原文节选　第六十四条　各级人民政府应当依法履职、诚信施政，增强决策透明度，加强公职人员诚信管理和教育，提升政府公信力。 -/
def norm_414b8e932f98_64 : Norm := ⟨"各级人民政府", "依法履职、诚信施政，增强决策透明度，加强公职人员诚信管理和教育，提升政府公信力", .require⟩
theorem cases_414b8e932f98_64 : Cases norm_414b8e932f98_64 .aligned .opposed := obligation _ _

/- 原文节选　第六十五条　县级以上人民政府应当加强社会诚信建设，建立以信用为基础的监管机制，加强分级分类监管。 -/
def norm_414b8e932f98_65 : Norm := ⟨"县级以上人民政府", "加强社会诚信建设，建立以信用为基础的监管机制，加强分级分类监管", .require⟩
theorem cases_414b8e932f98_65 : Cases norm_414b8e932f98_65 .aligned .opposed := obligation _ _

/- 原文节选　第六十六条　司法机关应当依法履行职能，严格公正司法，推进司法公开，提高司法工作的科学化、制度化、规范化水平，维护公平正义，增强司法公信力。 -/
def norm_414b8e932f98_66 : Norm := ⟨"司法机关", "依法履行职能，严格公正司法，推进司法公开，提高司法工作的科学化、制度化、规范化水平，维护公平正义，增强司法公信力", .require⟩
theorem cases_414b8e932f98_66 : Cases norm_414b8e932f98_66 .aligned .opposed := obligation _ _

/- 原文节选　第六十九条　县级以上人民政府应当会同同级监察委员会、人民法院、人民检察院依法建立完善跨部门、跨领域、跨地区的守信联合激励和失信联合惩戒机制。 -/
def norm_414b8e932f98_69 : Norm := ⟨"县级以上人民政府", "会同同级监察委员会、人民法院、人民检察院依法建立完善跨部门、跨领域、跨地区的守信联合激励和失信联合惩戒机制", .require⟩
theorem cases_414b8e932f98_69 : Cases norm_414b8e932f98_69 .aligned .opposed := obligation _ _

/- 原文节选　第七十三条　县级以上人民代表大会常务委员会应当加强对社会治理工作的监督。 -/
def norm_414b8e932f98_73 : Norm := ⟨"县级以上人民代表大会常务委员会", "加强对社会治理工作的监督", .require⟩
theorem cases_414b8e932f98_73 : Cases norm_414b8e932f98_73 .aligned .opposed := obligation _ _

/- 《河南省禁止和限制不可降解一次性塑料制品规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e0e7157f18
-/
/- 原文节选　第五条　省人民政府工业和信息化主管部门应当会同有关部门制定可降解替代材料产业发展规划，报省人民政府批准后实施。 -/
def norm_ac3f254e8c13_5 : Norm := ⟨"省人民政府工业和信息化主管部门", "会同有关部门制定可降解替代材料产业发展规划，报省人民政府批准后实施", .require⟩
theorem cases_ac3f254e8c13_5 : Cases norm_ac3f254e8c13_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上人民政府应当采取措施，支持全生物降解农用地膜的技术创新、产品研发和示范推广。 -/
def norm_ac3f254e8c13_8 : Norm := ⟨"县级以上人民政府", "采取措施，支持全生物降解农用地膜的技术创新、产品研发和示范推广", .require⟩
theorem cases_ac3f254e8c13_8 : Cases norm_ac3f254e8c13_8 .aligned .opposed := obligation _ _

/- 《河南省禁止赌博条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f03c51c414ab0
-/
/- 原文节选　第五条　各级人民政府应当加强对查禁赌博工作的领导，组织、协调有关部门按照各自职责落实查禁赌博工作的综合治理责任制。 -/
def norm_0c0869e07a9b_5 : Norm := ⟨"各级人民政府", "加强对查禁赌博工作的领导，组织、协调有关部门按照各自职责落实查禁赌博工作的综合治理责任制", .require⟩
theorem cases_0c0869e07a9b_5 : Cases norm_0c0869e07a9b_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　公民不得参与赌博活动，并有权制止、检举、控告赌博违法犯罪行为。 -/
def norm_0c0869e07a9b_6 : Norm := ⟨"公民", "参与赌博活动，并有权制止、检举、控告赌博违法犯罪行为", .forbid⟩
theorem cases_0c0869e07a9b_6 : Cases norm_0c0869e07a9b_6 .opposed .aligned := prohibition _ _

/- 《河南省禁止非医学需要胎儿性别鉴定和选择性别人工终止妊娠条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594c95f892c35
-/
/- 原文节选　第十四条　任何单位和个人不得组织、介绍妊娠妇女进行非医学需要的胎儿性别鉴定或者选择性别人工终止妊娠手术。 -/
def norm_009fc2d4fca4_14 : Norm := ⟨"任何单位和个人", "组织、介绍妊娠妇女进行非医学需要的胎儿性别鉴定或者选择性别人工终止妊娠手术", .forbid⟩
theorem cases_009fc2d4fca4_14 : Cases norm_009fc2d4fca4_14 .opposed .aligned := prohibition _ _

/- 《河南省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca70f41140fa2
-/
/- 原文节选　第四条　县级以上人民政府应当加强对禁毒工作的领导，实行禁毒工作责任制，将禁毒工作纳入国民经济和社会发展规划、纳入精神文明建设和平安建设考核，并将禁毒经费列入本级财政预算。 -/
def norm_cfdbd5f9f651_4 : Norm := ⟨"县级以上人民政府", "加强对禁毒工作的领导，实行禁毒工作责任制，将禁毒工作纳入国民经济和社会发展规划、纳入精神文明建设和平安建设考核，并将禁毒经费列入本级财政预算", .require⟩
theorem cases_cfdbd5f9f651_4 : Cases norm_cfdbd5f9f651_4 .aligned .opposed := obligation _ _

/- 原文节选　第八条　各级人民政府及有关部门应当采取多种形式开展禁毒宣传教育，将禁毒宣传教育与法治宣传教育、道德教育、健康教育、科普教育、职业教育等相结合，增强公民的禁毒意识，提高公民自觉抵制毒品的能力。 -/
def norm_cfdbd5f9f651_8 : Norm := ⟨"各级人民政府及有关部门", "采取多种形式开展禁毒宣传教育，将禁毒宣传教育与法治宣传教育、道德教育、健康教育、科普教育、职业教育等相结合，增强公民的禁毒意识，提高公民自觉抵制毒品的能力", .require⟩
theorem cases_cfdbd5f9f651_8 : Cases norm_cfdbd5f9f651_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　公安机关应当会同有关部门加强对国家机关、社会团体、企业事业单位和其他组织从事禁毒工作相关人员的教育培训。 -/
def norm_cfdbd5f9f651_9 : Norm := ⟨"公安机关", "会同有关部门加强对国家机关、社会团体、企业事业单位和其他组织从事禁毒工作相关人员的教育培训", .require⟩
theorem cases_cfdbd5f9f651_9 : Cases norm_cfdbd5f9f651_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　教育部门应当将禁毒知识纳入学校教育教学内容，指导和督促学校落实禁毒知识教学任务。 -/
def norm_cfdbd5f9f651_10 : Norm := ⟨"教育部门", "将禁毒知识纳入学校教育教学内容，指导和督促学校落实禁毒知识教学任务", .require⟩
theorem cases_cfdbd5f9f651_10 : Cases norm_cfdbd5f9f651_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　村（居）民委员会应当协助乡镇人民政府、街道办事处以及公安机关等部门，加强对村民、居民和流动人口的禁毒宣传教育，落实禁毒防范措施。 -/
def norm_cfdbd5f9f651_12 : Norm := ⟨"村（居）民委员会", "协助乡镇人民政府、街道办事处以及公安机关等部门，加强对村民、居民和流动人口的禁毒宣传教育，落实禁毒防范措施", .require⟩
theorem cases_cfdbd5f9f651_12 : Cases norm_cfdbd5f9f651_12 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县级以上人民政府卫生健康部门应当会同公安、药品监督管理等部门，合理布局、科学设置药物维持治疗门诊和服药点，方便戒毒人员就近治疗。 -/
def norm_cfdbd5f9f651_30 : Norm := ⟨"县级以上人民政府卫生健康部门", "会同公安、药品监督管理等部门，合理布局、科学设置药物维持治疗门诊和服药点，方便戒毒人员就近治疗", .require⟩
theorem cases_cfdbd5f9f651_30 : Cases norm_cfdbd5f9f651_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　县级以上人民政府应当加强禁毒队伍和专业力量建设，保障禁毒工作需要。 -/
def norm_cfdbd5f9f651_38 : Norm := ⟨"县级以上人民政府", "加强禁毒队伍和专业力量建设，保障禁毒工作需要", .require⟩
theorem cases_cfdbd5f9f651_38 : Cases norm_cfdbd5f9f651_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　县级以上禁毒委员会应当加强禁毒工作信息化建设，建立禁毒信息综合管理平台，依托互联网、大数据等技术，开展毒品预警、毒品监测和禁毒信息的收集、分析、使用、交流工作。 -/
def norm_cfdbd5f9f651_40 : Norm := ⟨"县级以上禁毒委员会", "加强禁毒工作信息化建设，建立禁毒信息综合管理平台，依托互联网、大数据等技术，开展毒品预警、毒品监测和禁毒信息的收集、分析、使用、交流工作", .require⟩
theorem cases_cfdbd5f9f651_40 : Cases norm_cfdbd5f9f651_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　县级以上人民政府公安机关应当建立健全毒品违法犯罪行为的常态化查处机制。 -/
def norm_cfdbd5f9f651_42 : Norm := ⟨"县级以上人民政府公安机关", "建立健全毒品违法犯罪行为的常态化查处机制", .require⟩
theorem cases_cfdbd5f9f651_42 : Cases norm_cfdbd5f9f651_42 .aligned .opposed := obligation _ _

/- 《河南省科学院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182eea8229f010b
-/
/- 原文节选　第六条　省人民政府应当将河南省科学院的建设发展纳入国民经济和社会发展规划，制定发展促进政策措施，提供要素资源和经费保障，建立综合协调机制，及时解决河南省科学院发展中的重大问题。 -/
def norm_beedab703199_6 : Norm := ⟨"省人民政府", "将河南省科学院的建设发展纳入国民经济和社会发展规划，制定发展促进政策措施，提供要素资源和经费保障，建立综合协调机制，及时解决河南省科学院发展中的重大问题", .require⟩
theorem cases_beedab703199_6 : Cases norm_beedab703199_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县级以上人民政府应当对在河南省科学院重建重振、融合发展、科技合作等工作中做出突出贡献的组织或者个人，按照国家和省有关规定给予表彰和奖励。 -/
def norm_beedab703199_9 : Norm := ⟨"县级以上人民政府", "对在河南省科学院重建重振、融合发展、科技合作等工作中做出突出贡献的组织或者个人，按照国家和省有关规定给予表彰和奖励", .require⟩
theorem cases_beedab703199_9 : Cases norm_beedab703199_9 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　省人民政府应当采取措施，支持河南省科学院创新管理体制和运行机制，保障河南省科学院依法行使自主权和决策权。 -/
def norm_beedab703199_18 : Norm := ⟨"省人民政府", "采取措施，支持河南省科学院创新管理体制和运行机制，保障河南省科学院依法行使自主权和决策权", .require⟩
theorem cases_beedab703199_18 : Cases norm_beedab703199_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　省人民政府应当支持河南省科学院、中原科技城、国家技术转移郑州中心融合发展，推动三方在空间布局、科创体系、人才机制、金融资本、产业发展、管理队伍、服务保障等方面的深度融合，打造创新高峰。 -/
def norm_beedab703199_24 : Norm := ⟨"省人民政府", "支持河南省科学院、中原科技城、国家技术转移郑州中心融合发展，推动三方在空间布局、科创体系、人才机制、金融资本、产业发展、管理队伍、服务保障等方面的深度融合，打造创新高峰", .require⟩
theorem cases_beedab703199_24 : Cases norm_beedab703199_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　省人民政府应当将河南省科学院事业发展专项经费纳入财政预算，实行分类管理，长期稳定支持。 -/
def norm_beedab703199_34 : Norm := ⟨"省人民政府", "将河南省科学院事业发展专项经费纳入财政预算，实行分类管理，长期稳定支持", .require⟩
theorem cases_beedab703199_34 : Cases norm_beedab703199_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　省人民政府应当支持河南省科学院与河南省新兴产业投资引导基金、创业投资引导基金合作设立投资基金，带动社会资本参与投资处于孵化期、种子期、成长期的成果转化项目和初创企业。 -/
def norm_beedab703199_35 : Norm := ⟨"省人民政府", "支持河南省科学院与河南省新兴产业投资引导基金、创业投资引导基金合作设立投资基金，带动社会资本参与投资处于孵化期、种子期、成长期的成果转化项目和初创企业", .require⟩
theorem cases_beedab703199_35 : Cases norm_beedab703199_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　省人民政府应当制定扶持政策，通过财政资金引导、贷款贴息、风险投资、保费补贴等方式，鼓励各类金融机构支持河南省科学院科技成果转化和产业化。 -/
def norm_beedab703199_36 : Norm := ⟨"省人民政府", "制定扶持政策，通过财政资金引导、贷款贴息、风险投资、保费补贴等方式，鼓励各类金融机构支持河南省科学院科技成果转化和产业化", .require⟩
theorem cases_beedab703199_36 : Cases norm_beedab703199_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　省人民政府及其相关部门应当根据发展需要，将河南省科学院基础设施建设列入省发展建设规划，制定年度投资计划，在项目审批、规划选址、土地报批、资金安排等方面优先保障。 -/
def norm_beedab703199_37 : Norm := ⟨"省人民政府及其相关部门", "根据发展需要，将河南省科学院基础设施建设列入省发展建设规划，制定年度投资计划，在项目审批、规划选址、土地报批、资金安排等方面优先保障", .require⟩
theorem cases_beedab703199_37 : Cases norm_beedab703199_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　省人民政府发展改革部门应当支持河南省科学院研发基地、中试基地、孵化载体、科研平台和大科学装置等符合条件的基础设施建设，并将其纳入省重点项目管理。 -/
def norm_beedab703199_38 : Norm := ⟨"省人民政府发展改革部门", "支持河南省科学院研发基地、中试基地、孵化载体、科研平台和大科学装置等符合条件的基础设施建设，并将其纳入省重点项目管理", .require⟩
theorem cases_beedab703199_38 : Cases norm_beedab703199_38 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　省人民政府应当支持河南省科学院参与政府间对外科技合作。 -/
def norm_beedab703199_39 : Norm := ⟨"省人民政府", "支持河南省科学院参与政府间对外科技合作", .require⟩
theorem cases_beedab703199_39 : Cases norm_beedab703199_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　省人民政府应当保障河南省科学院人才引进自主权。 -/
def norm_beedab703199_41 : Norm := ⟨"省人民政府", "保障河南省科学院人才引进自主权", .require⟩
theorem cases_beedab703199_41 : Cases norm_beedab703199_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　省人民政府应当就河南省科学院引进人才的配偶就业、子女入学制定相关政策。 -/
def norm_beedab703199_42 : Norm := ⟨"省人民政府", "就河南省科学院引进人才的配偶就业、子女入学制定相关政策", .require⟩
theorem cases_beedab703199_42 : Cases norm_beedab703199_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　省机关事务管理部门和河南省科学院研究机构所在地人民政府应当保障河南省科学院人才住房安置，满足高层次人才住房需求。 -/
def norm_beedab703199_43 : Norm := ⟨"省机关事务管理部门和河南省科学院研究机构所在地人民政府", "保障河南省科学院人才住房安置，满足高层次人才住房需求", .require⟩
theorem cases_beedab703199_43 : Cases norm_beedab703199_43 .aligned .opposed := obligation _ _

/- 《河南省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a049ca7a77274
-/
/- 原文节选　第五条　县级以上人民政府应当建立健全粮食安全保障投入机制，采取财政、金融等支持政策加强粮食安全保障，完善粮食生产、收购、储存、运输、加工、销售协同保障机制。 -/
def norm_0ff8642d12ef_5 : Norm := ⟨"县级以上人民政府", "建立健全粮食安全保障投入机制，采取财政、金融等支持政策加强粮食安全保障，完善粮食生产、收购、储存、运输、加工、销售协同保障机制", .require⟩
theorem cases_0ff8642d12ef_5 : Cases norm_0ff8642d12ef_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　县级以上人民政府应当加强粮食安全科技创新和信息化建设，加大科技研发投入，支持粮食领域基础研究、关键技术研发和人才培养，促进粮食科技成果转化和先进技术、设备推广应用，推动产学研深度融合，提高粮食生产、储备、流通、加工的科技支撑能力和应用水平。 -/
def norm_0ff8642d12ef_6 : Norm := ⟨"县级以上人民政府", "加强粮食安全科技创新和信息化建设，加大科技研发投入，支持粮食领域基础研究、关键技术研发和人才培养，促进粮食科技成果转化和先进技术、设备推广应用，推动产学研深度融合，提高粮食生产、储备、流通、加工的科技支撑能力和应用水平", .require⟩
theorem cases_0ff8642d12ef_6 : Cases norm_0ff8642d12ef_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　各级人民政府以及有关部门应当加强粮食安全宣传教育，厉行节约、反对浪费，推进生产、收购、储存、运输、加工、销售、消费全链条节约减损，提升全社会粮食安全意识，促进形成爱惜粮食、节约粮食的良好风尚。 -/
def norm_0ff8642d12ef_7 : Norm := ⟨"各级人民政府以及有关部门", "加强粮食安全宣传教育，厉行节约、反对浪费，推进生产、收购、储存、运输、加工、销售、消费全链条节约减损，提升全社会粮食安全意识，促进形成爱惜粮食、节约粮食的良好风尚", .require⟩
theorem cases_0ff8642d12ef_7 : Cases norm_0ff8642d12ef_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　各级人民政府应当执行最严格的耕地保护制度，落实国土空间规划明确的耕地和永久基本农田保护任务，对耕地数量、质量和生态实行全面保护，严守耕地和永久基本农田保护红线以及粮食安全底线，严格落实耕地占补平衡，确保耕地长期稳定和永久基本农田总量不减少、质量有提高和生态功能稳定。 -/
def norm_0ff8642d12ef_9 : Norm := ⟨"各级人民政府", "执行最严格的耕地保护制度，落实国土空间规划明确的耕地和永久基本农田保护任务，对耕地数量、质量和生态实行全面保护，严守耕地和永久基本农田保护红线以及粮食安全底线，严格落实耕地占补平衡，确保耕地长期稳定和永久基本农田总量不减少、质量有提高和生态功能稳定", .require⟩
theorem cases_0ff8642d12ef_9 : Cases norm_0ff8642d12ef_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上人民政府应当以粮食生产功能区、重要农产品生产保护区等为重点，坚持新建和改造并重、数量和质量并重、建设和管护并重，分类、分区域开展高标准农田建设和提质改造，逐步把具备条件的永久基本农田建成高标准农田。 -/
def norm_0ff8642d12ef_10 : Norm := ⟨"县级以上人民政府", "以粮食生产功能区、重要农产品生产保护区等为重点，坚持新建和改造并重、数量和质量并重、建设和管护并重，分类、分区域开展高标准农田建设和提质改造，逐步把具备条件的永久基本农田建成高标准农田", .require⟩
theorem cases_0ff8642d12ef_10 : Cases norm_0ff8642d12ef_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县级以上人民政府及其有关部门应当加强农田水利设施、大中型灌区等基础设施建设和运行养护，统筹推进涝区治理、沟渠整治和坑塘水面保护利用，保护和完善灌溉排水体系，保障粮食生产合理用水需求。 -/
def norm_0ff8642d12ef_11 : Norm := ⟨"县级以上人民政府及其有关部门", "加强农田水利设施、大中型灌区等基础设施建设和运行养护，统筹推进涝区治理、沟渠整治和坑塘水面保护利用，保护和完善灌溉排水体系，保障粮食生产合理用水需求", .require⟩
theorem cases_0ff8642d12ef_11 : Cases norm_0ff8642d12ef_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级以上人民政府应当加强耕地种植用途管控，落实耕地利用优先序，调整优化种植结构，按照规定组织划定粮食生产功能区、重要农产品生产保护区并加强建设和管理，引导区内粮食生产者种植目标作物。 -/
def norm_0ff8642d12ef_12 : Norm := ⟨"县级以上人民政府", "加强耕地种植用途管控，落实耕地利用优先序，调整优化种植结构，按照规定组织划定粮食生产功能区、重要农产品生产保护区并加强建设和管理，引导区内粮食生产者种植目标作物", .require⟩
theorem cases_0ff8642d12ef_12 : Cases norm_0ff8642d12ef_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级以上人民政府及其有关部门应当加强对污染源的监控，推进受污染耕地安全利用与治理修复。 -/
def norm_0ff8642d12ef_13 : Norm := ⟨"县级以上人民政府及其有关部门", "加强对污染源的监控，推进受污染耕地安全利用与治理修复", .require⟩
theorem cases_0ff8642d12ef_13 : Cases norm_0ff8642d12ef_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级以上人民政府应当统筹做好粮食生产资料稳定供应工作，指导粮食生产者科学使用农药、肥料、农用薄膜等农业投入品，引导种植优质高产的粮食品种，提高粮食单产和综合生产效益。 -/
def norm_0ff8642d12ef_15 : Norm := ⟨"县级以上人民政府", "统筹做好粮食生产资料稳定供应工作，指导粮食生产者科学使用农药、肥料、农用薄膜等农业投入品，引导种植优质高产的粮食品种，提高粮食单产和综合生产效益", .require⟩
theorem cases_0ff8642d12ef_15 : Cases norm_0ff8642d12ef_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级以上人民政府应当加大对粮食生产的科技投入，加强先进适用的粮食生产技术试验示范和推广应用，鼓励农业信息化建设，提高粮食生产信息化、智能化水平，推进智慧农业发展。 -/
def norm_0ff8642d12ef_16 : Norm := ⟨"县级以上人民政府", "加大对粮食生产的科技投入，加强先进适用的粮食生产技术试验示范和推广应用，鼓励农业信息化建设，提高粮食生产信息化、智能化水平，推进智慧农业发展", .require⟩
theorem cases_0ff8642d12ef_16 : Cases norm_0ff8642d12ef_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　各级人民政府应当扶持和培育家庭农场、农民专业合作社等新型农业经营主体从事粮食生产，发展龙头企业带动、农民专业合作社和家庭农场跟进、农户参与的农业产业化联合体，完善土地经营权流转管理和服务，鼓励和引导粮食生产适度规模经营，支持粮食生产集约化。 -/
def norm_0ff8642d12ef_17 : Norm := ⟨"各级人民政府", "扶持和培育家庭农场、农民专业合作社等新型农业经营主体从事粮食生产，发展龙头企业带动、农民专业合作社和家庭农场跟进、农户参与的农业产业化联合体，完善土地经营权流转管理和服务，鼓励和引导粮食生产适度规模经营，支持粮食生产集约化", .require⟩
theorem cases_0ff8642d12ef_17 : Cases norm_0ff8642d12ef_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级以上人民政府应当加强农业机械化作业基础条件建设和维护，改善农业机械作业条件，推广普及粮食生产机械化技术，鼓励研发和使用符合本地粮食生产特点的绿色、智能、高效农业机械设备，促进粮食生产全程机械化，提高粮食生产效率。 -/
def norm_0ff8642d12ef_18 : Norm := ⟨"县级以上人民政府", "加强农业机械化作业基础条件建设和维护，改善农业机械作业条件，推广普及粮食生产机械化技术，鼓励研发和使用符合本地粮食生产特点的绿色、智能、高效农业机械设备，促进粮食生产全程机械化，提高粮食生产效率", .require⟩
theorem cases_0ff8642d12ef_18 : Cases norm_0ff8642d12ef_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县级以上人民政府应当建立健全农业自然灾害和生物灾害监测预警体系、防灾减灾救灾工作机制，加强干旱、洪涝、低温、高温、风雹、台风等灾害防御防控技术研究应用和安全生产管理，加强粮食作物病虫草害监测、防治和植物检疫工作，完善相关信息报告制度，落实灾害防治属地责任。 -/
def norm_0ff8642d12ef_19 : Norm := ⟨"县级以上人民政府", "建立健全农业自然灾害和生物灾害监测预警体系、防灾减灾救灾工作机制，加强干旱、洪涝、低温、高温、风雹、台风等灾害防御防控技术研究应用和安全生产管理，加强粮食作物病虫草害监测、防治和植物检疫工作，完善相关信息报告制度，落实灾害防治属地责任", .require⟩
theorem cases_0ff8642d12ef_19 : Cases norm_0ff8642d12ef_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　省人民政府应当通过预算安排资金支持粮食生产，建立对产粮大县的利益补偿机制，提高粮食安全保障相关指标在产粮大县经济社会发展综合考核中的比重，调动产粮大县种粮积极性。 -/
def norm_0ff8642d12ef_20 : Norm := ⟨"省人民政府", "通过预算安排资金支持粮食生产，建立对产粮大县的利益补偿机制，提高粮食安全保障相关指标在产粮大县经济社会发展综合考核中的比重，调动产粮大县种粮积极性", .require⟩
theorem cases_0ff8642d12ef_20 : Cases norm_0ff8642d12ef_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县级以上人民政府应当完成上级下达的政府粮食储备计划，持续优化区域布局、品种结构和管理方式，确保政府粮食储备数量充足、结构合理、质量良好、储存安全、调用高效。 -/
def norm_0ff8642d12ef_22 : Norm := ⟨"县级以上人民政府", "完成上级下达的政府粮食储备计划，持续优化区域布局、品种结构和管理方式，确保政府粮食储备数量充足、结构合理、质量良好、储存安全、调用高效", .require⟩
theorem cases_0ff8642d12ef_22 : Cases norm_0ff8642d12ef_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级以上人民政府应当按照政策性职能与经营性职能分开的原则，完善地方政府粮食储备运营管理机制。 -/
def norm_0ff8642d12ef_23 : Norm := ⟨"县级以上人民政府", "按照政策性职能与经营性职能分开的原则，完善地方政府粮食储备运营管理机制", .require⟩
theorem cases_0ff8642d12ef_23 : Cases norm_0ff8642d12ef_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　县级以上人民政府应当加强粮食储备基础设施和智能化监管平台建设，强化质量检验新技术应用，推进仓储科技创新，运用绿色智能储粮技术，降本增效，减少粮食储备损耗，提高政府粮食储备科学管理水平。 -/
def norm_0ff8642d12ef_26 : Norm := ⟨"县级以上人民政府", "加强粮食储备基础设施和智能化监管平台建设，强化质量检验新技术应用，推进仓储科技创新，运用绿色智能储粮技术，降本增效，减少粮食储备损耗，提高政府粮食储备科学管理水平", .require⟩
theorem cases_0ff8642d12ef_26 : Cases norm_0ff8642d12ef_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　县级以上人民政府应当将政府粮食储备情况列为年度国有资产报告内容，向本级人民代表大会常务委员会报告。 -/
def norm_0ff8642d12ef_28 : Norm := ⟨"县级以上人民政府", "将政府粮食储备情况列为年度国有资产报告内容，向本级人民代表大会常务委员会报告", .require⟩
theorem cases_0ff8642d12ef_28 : Cases norm_0ff8642d12ef_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　县级以上人民政府应当采取措施确保国家粮食宏观调控政策的贯彻执行，维护粮食流通秩序，依法保障粮食经营者公平参与市场竞争，培育和发展统一、开放、竞争、有序的粮食市场。 -/
def norm_0ff8642d12ef_29 : Norm := ⟨"县级以上人民政府", "采取措施确保国家粮食宏观调控政策的贯彻执行，维护粮食流通秩序，依法保障粮食经营者公平参与市场竞争，培育和发展统一、开放、竞争、有序的粮食市场", .require⟩
theorem cases_0ff8642d12ef_29 : Cases norm_0ff8642d12ef_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县级以上人民政府应当组织建设与本行政区域粮食收储规模和保障供应要求相匹配，布局合理、功能齐全的粮食仓储、物流等粮食流通基础设施，并引导支持社会资本投入建设。 -/
def norm_0ff8642d12ef_30 : Norm := ⟨"县级以上人民政府", "组织建设与本行政区域粮食收储规模和保障供应要求相匹配，布局合理、功能齐全的粮食仓储、物流等粮食流通基础设施，并引导支持社会资本投入建设", .require⟩
theorem cases_0ff8642d12ef_30 : Cases norm_0ff8642d12ef_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　县级以上人民政府粮食和储备主管部门应当落实国家粮食收购政策，鼓励和引导多元市场主体开展粮食收购，加强粮食收购管理，规范收购秩序，优化收购服务。 -/
def norm_0ff8642d12ef_31 : Norm := ⟨"县级以上人民政府粮食和储备主管部门", "落实国家粮食收购政策，鼓励和引导多元市场主体开展粮食收购，加强粮食收购管理，规范收购秩序，优化收购服务", .require⟩
theorem cases_0ff8642d12ef_31 : Cases norm_0ff8642d12ef_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　粮食经营者应当严格遵守有关法律、法规规定，执行有关标准和技术规范，确保粮食质量安全。 -/
def norm_0ff8642d12ef_32 : Norm := ⟨"粮食经营者", "严格遵守有关法律、法规规定，执行有关标准和技术规范，确保粮食质量安全", .require⟩
theorem cases_0ff8642d12ef_32 : Cases norm_0ff8642d12ef_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　县级以上人民政府应当加强粮食质量安全监督管理工作，建立粮食质量安全追溯体系，完善粮食质量安全风险监测和检验制度，建立健全被污染粮食收购处置长效机制，防止被污染或者不符合食品安全标准的粮食流入口粮市场和食品生产企业。 -/
def norm_0ff8642d12ef_33 : Norm := ⟨"县级以上人民政府", "加强粮食质量安全监督管理工作，建立粮食质量安全追溯体系，完善粮食质量安全风险监测和检验制度，建立健全被污染粮食收购处置长效机制，防止被污染或者不符合食品安全标准的粮食流入口粮市场和食品生产企业", .require⟩
theorem cases_0ff8642d12ef_33 : Cases norm_0ff8642d12ef_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　县级以上人民政府应当培育和发展粮食市场信息服务体系，支持各类组织开展粮食市场信息服务，为粮食生产者和经营者提供产销合作平台，引导本地粮食企业与国内外粮食企业建立长期稳定的合作关系，鼓励企业建设粮源基地、加工基地、仓储物流设施和产业园区。 -/
def norm_0ff8642d12ef_36 : Norm := ⟨"县级以上人民政府", "培育和发展粮食市场信息服务体系，支持各类组织开展粮食市场信息服务，为粮食生产者和经营者提供产销合作平台，引导本地粮食企业与国内外粮食企业建立长期稳定的合作关系，鼓励企业建设粮源基地、加工基地、仓储物流设施和产业园区", .require⟩
theorem cases_0ff8642d12ef_36 : Cases norm_0ff8642d12ef_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　县级以上人民政府应当统筹保障粮食运输能力。 -/
def norm_0ff8642d12ef_38 : Norm := ⟨"县级以上人民政府", "统筹保障粮食运输能力", .require⟩
theorem cases_0ff8642d12ef_38 : Cases norm_0ff8642d12ef_38 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　县级以上人民政府应当立足本地资源优势，引导粮食生产功能区、重要农产品生产保护区发展粮食产业，促进粮食就地就近转化，形成与粮食生产、粮食储备和口粮需求相匹配的粮食产业布局。 -/
def norm_0ff8642d12ef_39 : Norm := ⟨"县级以上人民政府", "立足本地资源优势，引导粮食生产功能区、重要农产品生产保护区发展粮食产业，促进粮食就地就近转化，形成与粮食生产、粮食储备和口粮需求相匹配的粮食产业布局", .require⟩
theorem cases_0ff8642d12ef_39 : Cases norm_0ff8642d12ef_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　县级以上人民政府应当支持粮食产业科技研发和成果转化，引导粮食企业使用新技术、新工艺、新设备，促进节粮减损，优化粮食产品结构，增加优质、营养以及功能性特色产品供给，因地制宜发展全谷物产业，满足多元化粮食需求。 -/
def norm_0ff8642d12ef_40 : Norm := ⟨"县级以上人民政府", "支持粮食产业科技研发和成果转化，引导粮食企业使用新技术、新工艺、新设备，促进节粮减损，优化粮食产品结构，增加优质、营养以及功能性特色产品供给，因地制宜发展全谷物产业，满足多元化粮食需求", .require⟩
theorem cases_0ff8642d12ef_40 : Cases norm_0ff8642d12ef_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　县级以上人民政府应当围绕延伸粮食产业链、提升价值链、打造供应链，引导粮食企业通过基地建设、订单收购等方式，与农户、家庭农场、农民专业合作社等经营主体建立利益联结机制，支持粮食企业生产、收购、储存、加工、销售一体化发展，促进农业增效和农民增收。 -/
def norm_0ff8642d12ef_41 : Norm := ⟨"县级以上人民政府", "围绕延伸粮食产业链、提升价值链、打造供应链，引导粮食企业通过基地建设、订单收购等方式，与农户、家庭农场、农民专业合作社等经营主体建立利益联结机制，支持粮食企业生产、收购、储存、加工、销售一体化发展，促进农业增效和农民增收", .require⟩
theorem cases_0ff8642d12ef_41 : Cases norm_0ff8642d12ef_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　县级以上人民政府应当加大粮食文化资源的保护和开发利用力度，鼓励粮食种植、加工与旅游、教育、文化、科普、休闲、养生养老等产业深度融合，发展粮食产业新业态、新模式。 -/
def norm_0ff8642d12ef_42 : Norm := ⟨"县级以上人民政府", "加大粮食文化资源的保护和开发利用力度，鼓励粮食种植、加工与旅游、教育、文化、科普、休闲、养生养老等产业深度融合，发展粮食产业新业态、新模式", .require⟩
theorem cases_0ff8642d12ef_42 : Cases norm_0ff8642d12ef_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　县级以上人民政府应当落实粮食产业财税、金融、保险、用地等支持政策，并统筹利用涉农政策、资金引导支持粮食产业发展。 -/
def norm_0ff8642d12ef_44 : Norm := ⟨"县级以上人民政府", "落实粮食产业财税、金融、保险、用地等支持政策，并统筹利用涉农政策、资金引导支持粮食产业发展", .require⟩
theorem cases_0ff8642d12ef_44 : Cases norm_0ff8642d12ef_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　县级以上人民政府应当建立粮食风险基金，粮食风险基金中地方财政分担的部分纳入同级财政预算。 -/
def norm_0ff8642d12ef_47 : Norm := ⟨"县级以上人民政府", "建立粮食风险基金，粮食风险基金中地方财政分担的部分纳入同级财政预算", .require⟩
theorem cases_0ff8642d12ef_47 : Cases norm_0ff8642d12ef_47 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　省人民政府及其有关部门应当推进粮食现货、期货市场发展，支持粮食批发市场、粮食交割仓库等建设，鼓励粮食期货品种上市、交易，建设全球粮食交易和期货价格中心。 -/
def norm_0ff8642d12ef_48 : Norm := ⟨"省人民政府及其有关部门", "推进粮食现货、期货市场发展，支持粮食批发市场、粮食交割仓库等建设，鼓励粮食期货品种上市、交易，建设全球粮食交易和期货价格中心", .require⟩
theorem cases_0ff8642d12ef_48 : Cases norm_0ff8642d12ef_48 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　县级以上人民政府应当按照统一领导、分级负责、属地管理的粮食应急管理体制要求，加强粮食应急体系建设，健全粮食应急工作指挥机制，组织协调本行政区域粮食应急工作。 -/
def norm_0ff8642d12ef_49 : Norm := ⟨"县级以上人民政府", "按照统一领导、分级负责、属地管理的粮食应急管理体制要求，加强粮食应急体系建设，健全粮食应急工作指挥机制，组织协调本行政区域粮食应急工作", .require⟩
theorem cases_0ff8642d12ef_49 : Cases norm_0ff8642d12ef_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　省人民政府应当根据本行政区域的实际情况，制定粮食应急预案。 -/
def norm_0ff8642d12ef_50 : Norm := ⟨"省人民政府", "根据本行政区域的实际情况，制定粮食应急预案", .require⟩
theorem cases_0ff8642d12ef_50 : Cases norm_0ff8642d12ef_50 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　县级以上人民政府粮食和储备主管部门应当会同有关部门落实应急粮源及其仓储、加工、运输和供应等应急保障措施，定期组织开展应急演练和培训，加强应急保障能力建设。 -/
def norm_0ff8642d12ef_52 : Norm := ⟨"县级以上人民政府粮食和储备主管部门", "会同有关部门落实应急粮源及其仓储、加工、运输和供应等应急保障措施，定期组织开展应急演练和培训，加强应急保障能力建设", .require⟩
theorem cases_0ff8642d12ef_52 : Cases norm_0ff8642d12ef_52 .aligned .opposed := obligation _ _

/- 原文节选　第五十七条　县级以上人民政府应当加强粮食安全保障监管能力建设，配备与工作相适应的执法人员、设备，保障执法效能。 -/
def norm_0ff8642d12ef_57 : Norm := ⟨"县级以上人民政府", "加强粮食安全保障监管能力建设，配备与工作相适应的执法人员、设备，保障执法效能", .require⟩
theorem cases_0ff8642d12ef_57 : Cases norm_0ff8642d12ef_57 .aligned .opposed := obligation _ _

/- 《河南省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975dddc9ae02da
-/
/- 原文节选　第六条　县级以上人民政府统计机构应当建立统计信用制度，将统计调查对象履行统计义务的信用信息纳入相关信用体系，供社会公众查询。 -/
def norm_13b32714f667_6 : Norm := ⟨"县级以上人民政府统计机构", "建立统计信用制度，将统计调查对象履行统计义务的信用信息纳入相关信用体系，供社会公众查询", .require⟩
theorem cases_13b32714f667_6 : Cases norm_13b32714f667_6 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级以上人民政府统计机构和有关部门应当加强对统计人员的专业培训和职业道德教育。 -/
def norm_13b32714f667_16 : Norm := ⟨"县级以上人民政府统计机构和有关部门", "加强对统计人员的专业培训和职业道德教育", .require⟩
theorem cases_13b32714f667_16 : Cases norm_13b32714f667_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　县级以上人民政府统计机构应当加强对统计调查对象统计基础工作的指导和管理。 -/
def norm_13b32714f667_29 : Norm := ⟨"县级以上人民政府统计机构", "加强对统计调查对象统计基础工作的指导和管理", .require⟩
theorem cases_13b32714f667_29 : Cases norm_13b32714f667_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县级以上人民政府统计机构应当按照国家规定定期公布统计资料。 -/
def norm_13b32714f667_30 : Norm := ⟨"县级以上人民政府统计机构", "按照国家规定定期公布统计资料", .require⟩
theorem cases_13b32714f667_30 : Cases norm_13b32714f667_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　县级以上人民政府应当加强对下级人民政府、本级人民政府统计机构和有关部门执行统计法律、法规情况的监督检查。 -/
def norm_13b32714f667_34 : Norm := ⟨"县级以上人民政府", "加强对下级人民政府、本级人民政府统计机构和有关部门执行统计法律、法规情况的监督检查", .require⟩
theorem cases_13b32714f667_34 : Cases norm_13b32714f667_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　县级以上人民政府有关部门应当协助本级人民政府统计机构查处统计违法行为，及时向本级人民政府统计机构移送有关统计违法案件材料。 -/
def norm_13b32714f667_36 : Norm := ⟨"县级以上人民政府有关部门", "协助本级人民政府统计机构查处统计违法行为，及时向本级人民政府统计机构移送有关统计违法案件材料", .require⟩
theorem cases_13b32714f667_36 : Cases norm_13b32714f667_36 .aligned .opposed := obligation _ _

end LocalLaw.Duty
