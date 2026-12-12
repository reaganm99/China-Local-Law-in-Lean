import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《吉林省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451c64d680f91
-/
/- 原文节选　第六条　县级以上人民政府应当将多元化解纠纷工作纳入国民经济和社会发展规划，提供必要的公共财政支持，促进各类纠纷化解组织发展。 -/
def norm_7e9aa5386f95_6 : Norm := ⟨"县级以上人民政府", "将多元化解纠纷工作纳入国民经济和社会发展规划，提供必要的公共财政支持，促进各类纠纷化解组织发展", .require⟩
theorem cases_7e9aa5386f95_6 : Cases norm_7e9aa5386f95_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　各级人民政府应当统筹推进多元化解纠纷机制建设，督促各有关部门和单位落实好纠纷化解责任，组织动员各方面力量参与纠纷化解。 -/
def norm_7e9aa5386f95_8 : Norm := ⟨"各级人民政府", "统筹推进多元化解纠纷机制建设，督促各有关部门和单位落实好纠纷化解责任，组织动员各方面力量参与纠纷化解", .require⟩
theorem cases_7e9aa5386f95_8 : Cases norm_7e9aa5386f95_8 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　公安机关应当加强对治安、交通事故等案件的调解工作。 -/
def norm_7e9aa5386f95_12 : Norm := ⟨"公安机关", "加强对治安、交通事故等案件的调解工作", .require⟩
theorem cases_7e9aa5386f95_12 : Cases norm_7e9aa5386f95_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　县级以上人民政府信访工作机构应当畅通信访渠道，结合本地实际，健全与调解、仲裁、行政裁决、行政复议和诉讼的衔接机制，通过法定途径分类处理信访事项，促进纠纷依法、及时化解。 -/
def norm_7e9aa5386f95_14 : Norm := ⟨"县级以上人民政府信访工作机构", "畅通信访渠道，结合本地实际，健全与调解、仲裁、行政裁决、行政复议和诉讼的衔接机制，通过法定途径分类处理信访事项，促进纠纷依法、及时化解", .require⟩
theorem cases_7e9aa5386f95_14 : Cases norm_7e9aa5386f95_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　人民调解委员会应当健全纠纷受理、调解等各项工作制度，完善与相关单位间的纠纷移交委托、信息反馈等衔接制度，及时、有效化解民间纠纷。 -/
def norm_7e9aa5386f95_16 : Norm := ⟨"人民调解委员会", "健全纠纷受理、调解等各项工作制度，完善与相关单位间的纠纷移交委托、信息反馈等衔接制度，及时、有效化解民间纠纷", .require⟩
theorem cases_7e9aa5386f95_16 : Cases norm_7e9aa5386f95_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　村（居）民委员会应当坚持村（居）民会议、村（居）民代表会议制度，以自治为基础、法治为保障、德治为先导，优化基层社会治理体系，畅通群众参与纠纷多元化解的渠道。 -/
def norm_7e9aa5386f95_20 : Norm := ⟨"村（居）民委员会", "坚持村（居）民会议、村（居）民代表会议制度，以自治为基础、法治为保障、德治为先导，优化基层社会治理体系，畅通群众参与纠纷多元化解的渠道", .require⟩
theorem cases_7e9aa5386f95_20 : Cases norm_7e9aa5386f95_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　企事业单位应当加强劳动、人事等纠纷的预防和化解工作，促进纠纷在单位内部化解。 -/
def norm_7e9aa5386f95_21 : Norm := ⟨"企事业单位", "加强劳动、人事等纠纷的预防和化解工作，促进纠纷在单位内部化解", .require⟩
theorem cases_7e9aa5386f95_21 : Cases norm_7e9aa5386f95_21 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　各级统筹协调社会治安综合治理的部门应当将多元化解纠纷工作机制纳入平安建设考评体系，将考评结果作为对领导班子和领导干部考核评价的参考。 -/
def norm_7e9aa5386f95_53 : Norm := ⟨"各级统筹协调社会治安综合治理的部门", "将多元化解纠纷工作机制纳入平安建设考评体系，将考评结果作为对领导班子和领导干部考核评价的参考", .require⟩
theorem cases_7e9aa5386f95_53 : Cases norm_7e9aa5386f95_53 .aligned .opposed := obligation _ _

/- 《吉林省大数据条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a31c6946943
-/
/- 原文节选　第四条　省人民政府应当加强对大数据工作的组织领导，建立健全大数据工作协调机制，统筹推进全省数据基础制度建设、数字基础设施建设、数据资源管理、数字产业发展和数据安全保障等工作，制定完善政策措施，督促检查政策落实，协调解决工作中的重大问题。 -/
def norm_d64efb7df639_4 : Norm := ⟨"省人民政府", "加强对大数据工作的组织领导，建立健全大数据工作协调机制，统筹推进全省数据基础制度建设、数字基础设施建设、数据资源管理、数字产业发展和数据安全保障等工作，制定完善政策措施，督促检查政策落实，协调解决工作中的重大问题", .require⟩
theorem cases_d64efb7df639_4 : Cases norm_d64efb7df639_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　县级以上人民政府应当将大数据工作纳入国民经济和社会发展规划以及相关专项规划。 -/
def norm_d64efb7df639_5 : Norm := ⟨"县级以上人民政府", "将大数据工作纳入国民经济和社会发展规划以及相关专项规划", .require⟩
theorem cases_d64efb7df639_5 : Cases norm_d64efb7df639_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　省人民政府及其有关部门应当推动公共数据领域省际交流合作，加强公共数据共享交换、数据融合发展应用等机制对接，发挥大数据在跨区域协同发展中的创新驱动作用。 -/
def norm_d64efb7df639_7 : Norm := ⟨"省人民政府及其有关部门", "推动公共数据领域省际交流合作，加强公共数据共享交换、数据融合发展应用等机制对接，发挥大数据在跨区域协同发展中的创新驱动作用", .require⟩
theorem cases_d64efb7df639_7 : Cases norm_d64efb7df639_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　省人民政府及其有关部门应当组织进行数据处理与大数据发展应用地方标准研究，推动标准制定和实施。 -/
def norm_d64efb7df639_8 : Norm := ⟨"省人民政府及其有关部门", "组织进行数据处理与大数据发展应用地方标准研究，推动标准制定和实施", .require⟩
theorem cases_d64efb7df639_8 : Cases norm_d64efb7df639_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县级以上大数据主管部门及有关部门应当加强对大数据法律法规以及相关知识的宣传教育，营造促进大数据发展的良好氛围。 -/
def norm_d64efb7df639_9 : Norm := ⟨"县级以上大数据主管部门及有关部门", "加强对大数据法律法规以及相关知识的宣传教育，营造促进大数据发展的良好氛围", .require⟩
theorem cases_d64efb7df639_9 : Cases norm_d64efb7df639_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　省人民政府应当统筹部署数字基础设施建设工作，组织有关部门编制数字基础设施建设规划并实施，推动构建高效协同、智能融合的数字基础设施体系。 -/
def norm_d64efb7df639_11 : Norm := ⟨"省人民政府", "统筹部署数字基础设施建设工作，组织有关部门编制数字基础设施建设规划并实施，推动构建高效协同、智能融合的数字基础设施体系", .require⟩
theorem cases_d64efb7df639_11 : Cases norm_d64efb7df639_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级以上人民政府及其有关部门应当统筹推进网络基础设施建设，支持新一代固定宽带网络和移动通信网络建设，加强骨干网、城域网、接入网和基站、管线等信息通信网络建设，构建高速泛在、天地一体、云网融合、智能敏捷、绿色低碳、安全可控的网络服务体系。 -/
def norm_d64efb7df639_13 : Norm := ⟨"县级以上人民政府及其有关部门", "统筹推进网络基础设施建设，支持新一代固定宽带网络和移动通信网络建设，加强骨干网、城域网、接入网和基站、管线等信息通信网络建设，构建高速泛在、天地一体、云网融合、智能敏捷、绿色低碳、安全可控的网络服务体系", .require⟩
theorem cases_d64efb7df639_13 : Cases norm_d64efb7df639_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　省人民政府及其有关部门应当结合数据应用、产业等发展需求，优化数据中心等存储和计算基础设施建设布局，强化算力统筹和智能调度，推动多元计算协同发展。 -/
def norm_d64efb7df639_14 : Norm := ⟨"省人民政府及其有关部门", "结合数据应用、产业等发展需求，优化数据中心等存储和计算基础设施建设布局，强化算力统筹和智能调度，推动多元计算协同发展", .require⟩
theorem cases_d64efb7df639_14 : Cases norm_d64efb7df639_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级以上人民政府及其有关部门应当推进物联网建设，鼓励引导基础设施、城市治理、物流仓储、生产制造、生活服务等领域建设应用智能感知系统，推动各类感知系统互联互通和数据共享。 -/
def norm_d64efb7df639_15 : Norm := ⟨"县级以上人民政府及其有关部门", "推进物联网建设，鼓励引导基础设施、城市治理、物流仓储、生产制造、生活服务等领域建设应用智能感知系统，推动各类感知系统互联互通和数据共享", .require⟩
theorem cases_d64efb7df639_15 : Cases norm_d64efb7df639_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级以上人民政府及其有关部门应当结合实际推动车联网部署应用，扩大车联网覆盖范围，加速交通基础设施网、运输服务网、能源网与信息网络融合发展。 -/
def norm_d64efb7df639_16 : Norm := ⟨"县级以上人民政府及其有关部门", "结合实际推动车联网部署应用，扩大车联网覆盖范围，加速交通基础设施网、运输服务网、能源网与信息网络融合发展", .require⟩
theorem cases_d64efb7df639_16 : Cases norm_d64efb7df639_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　县级以上人民政府及其有关部门应当推进工业互联网建设，建立和完善工业互联网标识解析体系，鼓励各行业龙头企业建立多层次、系统化的工业互联网平台体系，培育企业级、区域级、行业级平台，引导中小企业上云、上平台，推动新型工业网络部署。 -/
def norm_d64efb7df639_17 : Norm := ⟨"县级以上人民政府及其有关部门", "推进工业互联网建设，建立和完善工业互联网标识解析体系，鼓励各行业龙头企业建立多层次、系统化的工业互联网平台体系，培育企业级、区域级、行业级平台，引导中小企业上云、上平台，推动新型工业网络部署", .require⟩
theorem cases_d64efb7df639_17 : Cases norm_d64efb7df639_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级以上人民政府及其有关部门应当加强农村地区数字基础设施建设，完善智慧农业、农村电商基础设施，推动农村信息服务供给和基础设施数字化转型，促进乡村振兴。 -/
def norm_d64efb7df639_18 : Norm := ⟨"县级以上人民政府及其有关部门", "加强农村地区数字基础设施建设，完善智慧农业、农村电商基础设施，推动农村信息服务供给和基础设施数字化转型，促进乡村振兴", .require⟩
theorem cases_d64efb7df639_18 : Cases norm_d64efb7df639_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县级以上人民政府及其有关部门应当推动制造、能源、市政、交通等领域传统基础设施和教育、卫生健康、文化旅游、社会保障等领域公共服务设施智能化升级、数字化转型，加强泛在感知、终端联网、智能调度体系建设。 -/
def norm_d64efb7df639_19 : Norm := ⟨"县级以上人民政府及其有关部门", "推动制造、能源、市政、交通等领域传统基础设施和教育、卫生健康、文化旅游、社会保障等领域公共服务设施智能化升级、数字化转型，加强泛在感知、终端联网、智能调度体系建设", .require⟩
theorem cases_d64efb7df639_19 : Cases norm_d64efb7df639_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　省大数据主管部门应当建立公共数据治理工作机制，加强公共数据全生存周期管理，健全公共数据管理和使用制度，推动公共数据整合共享与开发开放。 -/
def norm_d64efb7df639_25 : Norm := ⟨"省大数据主管部门", "建立公共数据治理工作机制，加强公共数据全生存周期管理，健全公共数据管理和使用制度，推动公共数据整合共享与开发开放", .require⟩
theorem cases_d64efb7df639_25 : Cases norm_d64efb7df639_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　省大数据主管部门会同数据提供部门应当以需求为导向，遵循统一标准、便捷高效、安全可控的原则，依法有序推进公共数据面向自然人、法人和其他组织开放。 -/
def norm_d64efb7df639_34 : Norm := ⟨"省大数据主管部门会同数据提供部门", "以需求为导向，遵循统一标准、便捷高效、安全可控的原则，依法有序推进公共数据面向自然人、法人和其他组织开放", .require⟩
theorem cases_d64efb7df639_34 : Cases norm_d64efb7df639_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　县级以上人民政府及其有关部门应当鼓励引导市场主体提升企业数据管理能力，规范企业数据的采集汇聚、共享开放、开发应用等工作，促进企业数据科学管理。 -/
def norm_d64efb7df639_37 : Norm := ⟨"县级以上人民政府及其有关部门", "鼓励引导市场主体提升企业数据管理能力，规范企业数据的采集汇聚、共享开放、开发应用等工作，促进企业数据科学管理", .require⟩
theorem cases_d64efb7df639_37 : Cases norm_d64efb7df639_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　省人民政府应当统筹部署大数据发展应用工作，发挥大数据在数字经济、数字政务、数字文化、数字社会、数字生态文明等方面的支撑作用，以数字化驱动生产、生活和治理方式变革，推动高质量发展。 -/
def norm_d64efb7df639_45 : Norm := ⟨"省人民政府", "统筹部署大数据发展应用工作，发挥大数据在数字经济、数字政务、数字文化、数字社会、数字生态文明等方面的支撑作用，以数字化驱动生产、生活和治理方式变革，推动高质量发展", .require⟩
theorem cases_d64efb7df639_45 : Cases norm_d64efb7df639_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　省人民政府应当优化全省大数据产业布局。 -/
def norm_d64efb7df639_46 : Norm := ⟨"省人民政府", "优化全省大数据产业布局", .require⟩
theorem cases_d64efb7df639_46 : Cases norm_d64efb7df639_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　县级以上人民政府及其有关部门应当支持生成式人工智能创新发展和应用，对生成式人工智能服务实行包容审慎和分类分级监管，引导生成积极健康的优质内容，探索优化应用场景，构建应用生态体系。 -/
def norm_d64efb7df639_48 : Norm := ⟨"县级以上人民政府及其有关部门", "支持生成式人工智能创新发展和应用，对生成式人工智能服务实行包容审慎和分类分级监管，引导生成积极健康的优质内容，探索优化应用场景，构建应用生态体系", .require⟩
theorem cases_d64efb7df639_48 : Cases norm_d64efb7df639_48 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　县级以上人民政府及其有关部门应当结合本地区发展实际，鼓励引导数字经济核心产业建设，促进产业间合作联通，推动大数据与人工智能、区块链等新兴数字产业集成创新，构建基于新一代移动通信技术的应用场景和产业生态，推动数字产业创新发展。 -/
def norm_d64efb7df639_49 : Norm := ⟨"县级以上人民政府及其有关部门", "结合本地区发展实际，鼓励引导数字经济核心产业建设，促进产业间合作联通，推动大数据与人工智能、区块链等新兴数字产业集成创新，构建基于新一代移动通信技术的应用场景和产业生态，推动数字产业创新发展", .require⟩
theorem cases_d64efb7df639_49 : Cases norm_d64efb7df639_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　县级以上人民政府及其有关部门应当推进能源全产业链数字化升级，深化新一代信息技术与能源行业融合，加快传统能源和新型能源生产数字化转型，加强能源数据资源开发应用。 -/
def norm_d64efb7df639_50 : Norm := ⟨"县级以上人民政府及其有关部门", "推进能源全产业链数字化升级，深化新一代信息技术与能源行业融合，加快传统能源和新型能源生产数字化转型，加强能源数据资源开发应用", .require⟩
theorem cases_d64efb7df639_50 : Cases norm_d64efb7df639_50 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　县级以上人民政府及其有关部门应当立足当地产业特色优势，推动发展智能制造装备，加快新兴产业与传统产业的深度融合，加快传统制造业数字化、网络化、智能化改造，推动产业链向上下游延伸，形成较为完善的产业链和产业集群。 -/
def norm_d64efb7df639_51 : Norm := ⟨"县级以上人民政府及其有关部门", "立足当地产业特色优势，推动发展智能制造装备，加快新兴产业与传统产业的深度融合，加快传统制造业数字化、网络化、智能化改造，推动产业链向上下游延伸，形成较为完善的产业链和产业集群", .require⟩
theorem cases_d64efb7df639_51 : Cases norm_d64efb7df639_51 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　县级以上人民政府及其有关部门应当推进数字技术与农业生产经营深度融合应用，引导智能农机装备投入农业生产，加快构建以数字化为引领的现代农业产业体系、生产体系和经营体系，推进农业农村现代化。 -/
def norm_d64efb7df639_52 : Norm := ⟨"县级以上人民政府及其有关部门", "推进数字技术与农业生产经营深度融合应用，引导智能农机装备投入农业生产，加快构建以数字化为引领的现代农业产业体系、生产体系和经营体系，推进农业农村现代化", .require⟩
theorem cases_d64efb7df639_52 : Cases norm_d64efb7df639_52 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　县级以上人民政府及其有关部门应当推动发展智慧旅游，培育旅游产业发展新业态新模式。 -/
def norm_d64efb7df639_53 : Norm := ⟨"县级以上人民政府及其有关部门", "推动发展智慧旅游，培育旅游产业发展新业态新模式", .require⟩
theorem cases_d64efb7df639_53 : Cases norm_d64efb7df639_53 .aligned .opposed := obligation _ _

/- 原文节选　第五十四条　县级以上人民政府及其有关部门应当推动数字技术在新电商全产业链应用，结合地域特点和产业特色，引导促进服务贸易和数字贸易相关业态发展。 -/
def norm_d64efb7df639_54 : Norm := ⟨"县级以上人民政府及其有关部门", "推动数字技术在新电商全产业链应用，结合地域特点和产业特色，引导促进服务贸易和数字贸易相关业态发展", .require⟩
theorem cases_d64efb7df639_54 : Cases norm_d64efb7df639_54 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　县级以上人民政府及其有关部门应当按照国家部署推动金融领域数字化转型，推进数字金融与产业链、供应链融合。 -/
def norm_d64efb7df639_55 : Norm := ⟨"县级以上人民政府及其有关部门", "按照国家部署推动金融领域数字化转型，推进数字金融与产业链、供应链融合", .require⟩
theorem cases_d64efb7df639_55 : Cases norm_d64efb7df639_55 .aligned .opposed := obligation _ _

/- 原文节选　第五十六条　县级以上人民政府及其有关部门应当推动大数据在工业领域的发展应用，支持工业企业实施智能化改造和数字化转型。 -/
def norm_d64efb7df639_56 : Norm := ⟨"县级以上人民政府及其有关部门", "推动大数据在工业领域的发展应用，支持工业企业实施智能化改造和数字化转型", .require⟩
theorem cases_d64efb7df639_56 : Cases norm_d64efb7df639_56 .aligned .opposed := obligation _ _

/- 原文节选　第五十七条　县级以上人民政府及其有关部门应当加强数字技术在政府管理服务中的应用，全面推进政府履职和政务运行数字化转型，以数字化推动服务型政府建设，助力营商环境优化。 -/
def norm_d64efb7df639_57 : Norm := ⟨"县级以上人民政府及其有关部门", "加强数字技术在政府管理服务中的应用，全面推进政府履职和政务运行数字化转型，以数字化推动服务型政府建设，助力营商环境优化", .require⟩
theorem cases_d64efb7df639_57 : Cases norm_d64efb7df639_57 .aligned .opposed := obligation _ _

/- 原文节选　第五十八条　县级以上人民政府及其有关部门应当推进文化数字化发展，提高文化场馆的数字化水平，加强公共数字文化资源建设，促进公共数字文化资源社会化开放利用。 -/
def norm_d64efb7df639_58 : Norm := ⟨"县级以上人民政府及其有关部门", "推进文化数字化发展，提高文化场馆的数字化水平，加强公共数字文化资源建设，促进公共数字文化资源社会化开放利用", .require⟩
theorem cases_d64efb7df639_58 : Cases norm_d64efb7df639_58 .aligned .opposed := obligation _ _

/- 原文节选　第五十九条　县级以上人民政府及其有关部门应当加快推动公共服务资源数字化供给和网络化服务，打造数字化社会治理新模式，提升社会服务数字化普惠水平。 -/
def norm_d64efb7df639_59 : Norm := ⟨"县级以上人民政府及其有关部门", "加快推动公共服务资源数字化供给和网络化服务，打造数字化社会治理新模式，提升社会服务数字化普惠水平", .require⟩
theorem cases_d64efb7df639_59 : Cases norm_d64efb7df639_59 .aligned .opposed := obligation _ _

/- 原文节选　第六十条　县级以上人民政府及其有关部门应当深化大数据在自然资源管理、生态环境保护等领域的应用，建设智慧高效的生态环境信息化体系，加强自然资源和生态环境监测预警，推进生态环境智慧治理。 -/
def norm_d64efb7df639_60 : Norm := ⟨"县级以上人民政府及其有关部门", "深化大数据在自然资源管理、生态环境保护等领域的应用，建设智慧高效的生态环境信息化体系，加强自然资源和生态环境监测预警，推进生态环境智慧治理", .require⟩
theorem cases_d64efb7df639_60 : Cases norm_d64efb7df639_60 .aligned .opposed := obligation _ _

/- 原文节选　第六十一条　省人民政府应当统筹规划，加快培育安全可信、包容创新、公平开放、监管有效的数据要素市场，推动建立市场运营体系，完善数据要素市场化配置机制。 -/
def norm_d64efb7df639_61 : Norm := ⟨"省人民政府", "统筹规划，加快培育安全可信、包容创新、公平开放、监管有效的数据要素市场，推动建立市场运营体系，完善数据要素市场化配置机制", .require⟩
theorem cases_d64efb7df639_61 : Cases norm_d64efb7df639_61 .aligned .opposed := obligation _ _

/- 原文节选　第六十二条　省人民政府及其有关部门应当加强数据确权、定价、交易、监管等制度规则研究，推进数据分类分级确权授权使用和有序流通，依法保障数据要素各参与方合法权益，探索建立数据要素登记制度。 -/
def norm_d64efb7df639_62 : Norm := ⟨"省人民政府及其有关部门", "加强数据确权、定价、交易、监管等制度规则研究，推进数据分类分级确权授权使用和有序流通，依法保障数据要素各参与方合法权益，探索建立数据要素登记制度", .require⟩
theorem cases_d64efb7df639_62 : Cases norm_d64efb7df639_62 .aligned .opposed := obligation _ _

/- 原文节选　第六十六条　省人民政府统计部门应当依照法律和相关规定探索建立数据要素统计核算制度，明确统计范围、统计指标和统计方法，准确反映数据要素的资产价值，推动数据生产要素资本化核算，并纳入国民经济核算体系。 -/
def norm_d64efb7df639_66 : Norm := ⟨"省人民政府统计部门", "依照法律和相关规定探索建立数据要素统计核算制度，明确统计范围、统计指标和统计方法，准确反映数据要素的资产价值，推动数据生产要素资本化核算，并纳入国民经济核算体系", .require⟩
theorem cases_d64efb7df639_66 : Cases norm_d64efb7df639_66 .aligned .opposed := obligation _ _

/- 原文节选　第七十一条　省人民政府应当加强政策引导，制定支持大数据工作的相关政策措施，为科研人员、大学生在大数据产业创业就业和科研成果转化等方面提供相应的优惠政策，为大数据产品应用提供数据资源和应用场景。 -/
def norm_d64efb7df639_71 : Norm := ⟨"省人民政府", "加强政策引导，制定支持大数据工作的相关政策措施，为科研人员、大学生在大数据产业创业就业和科研成果转化等方面提供相应的优惠政策，为大数据产品应用提供数据资源和应用场景", .require⟩
theorem cases_d64efb7df639_71 : Cases norm_d64efb7df639_71 .aligned .opposed := obligation _ _

/- 原文节选　第七十四条　县级以上人民政府应当将大数据发展应用项目纳入国土空间规划，优先安排年度用地计划指标，落实降低企业土地使用成本的相关政策。 -/
def norm_d64efb7df639_74 : Norm := ⟨"县级以上人民政府", "将大数据发展应用项目纳入国土空间规划，优先安排年度用地计划指标，落实降低企业土地使用成本的相关政策", .require⟩
theorem cases_d64efb7df639_74 : Cases norm_d64efb7df639_74 .aligned .opposed := obligation _ _

/- 原文节选　第七十六条　县级以上人民政府应当支持高等学校、科研机构、行业协会、企业开展产学研合作，通过搭建大数据研究平台、产业联盟、创新创业平台、产业学院等方式，推进大数据技术创新与产业发展融合，推动大数据产业研发、投资、孵化一体化发展。 -/
def norm_d64efb7df639_76 : Norm := ⟨"县级以上人民政府", "支持高等学校、科研机构、行业协会、企业开展产学研合作，通过搭建大数据研究平台、产业联盟、创新创业平台、产业学院等方式，推进大数据技术创新与产业发展融合，推动大数据产业研发、投资、孵化一体化发展", .require⟩
theorem cases_d64efb7df639_76 : Cases norm_d64efb7df639_76 .aligned .opposed := obligation _ _

/- 原文节选　第七十九条　省大数据主管部门应当加强对公共数据平台的安全管理，建立实施公共数据管控体系，指导督促大数据开发应用的安全保障工作。 -/
def norm_d64efb7df639_79 : Norm := ⟨"省大数据主管部门", "加强对公共数据平台的安全管理，建立实施公共数据管控体系，指导督促大数据开发应用的安全保障工作", .require⟩
theorem cases_d64efb7df639_79 : Cases norm_d64efb7df639_79 .aligned .opposed := obligation _ _

/- 原文节选　第八十二条　县级以上人民政府及其有关部门应当按照国家规定完善数据分类分级保护制度，推动本行政区域数据安全保障工作。 -/
def norm_d64efb7df639_82 : Norm := ⟨"县级以上人民政府及其有关部门", "按照国家规定完善数据分类分级保护制度，推动本行政区域数据安全保障工作", .require⟩
theorem cases_d64efb7df639_82 : Cases norm_d64efb7df639_82 .aligned .opposed := obligation _ _

/- 《吉林省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841754c1f72cb7
-/
/- 原文节选　第四条　县级以上人民政府应当根据实际工作需要，依据法律、行政法规和国家有关规定，明确有关部门大气污染防治责任。 -/
def norm_0ca52f429a69_4 : Norm := ⟨"县级以上人民政府", "根据实际工作需要，依据法律、行政法规和国家有关规定，明确有关部门大气污染防治责任", .require⟩
theorem cases_0ca52f429a69_4 : Cases norm_0ca52f429a69_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　县级以上人民政府应当鼓励和支持大气污染防治科学技术研发，加强大气污染监测预报预警能力建设，推广资源利用率高、污染物排放量少的清洁生产工艺技术和先进适用的大气污染防治装备。 -/
def norm_0ca52f429a69_5 : Norm := ⟨"县级以上人民政府", "鼓励和支持大气污染防治科学技术研发，加强大气污染监测预报预警能力建设，推广资源利用率高、污染物排放量少的清洁生产工艺技术和先进适用的大气污染防治装备", .require⟩
theorem cases_0ca52f429a69_5 : Cases norm_0ca52f429a69_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　地方各级人民政府应当加强大气环境保护宣传教育，普及大气污染防治相关法律法规和大气污染防治知识，提高公众大气环境保护意识，推动公众参与大气环境保护。 -/
def norm_0ca52f429a69_6 : Norm := ⟨"地方各级人民政府", "加强大气环境保护宣传教育，普及大气污染防治相关法律法规和大气污染防治知识，提高公众大气环境保护意识，推动公众参与大气环境保护", .require⟩
theorem cases_0ca52f429a69_6 : Cases norm_0ca52f429a69_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　重点排污单位应当按照国家有关规定和监测规范的要求，对其所排放的大气污染物进行自行监测或者委托有环境监测资质的单位监测。 -/
def norm_0ca52f429a69_9 : Norm := ⟨"重点排污单位", "按照国家有关规定和监测规范的要求，对其所排放的大气污染物进行自行监测或者委托有环境监测资质的单位监测", .require⟩
theorem cases_0ca52f429a69_9 : Cases norm_0ca52f429a69_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　城市人民政府应当划定并逐步扩展高污染燃料禁燃区，并报省人民政府生态环境主管部门备案。 -/
def norm_0ca52f429a69_11 : Norm := ⟨"城市人民政府", "划定并逐步扩展高污染燃料禁燃区，并报省人民政府生态环境主管部门备案", .require⟩
theorem cases_0ca52f429a69_11 : Cases norm_0ca52f429a69_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　燃煤电厂和其他燃煤单位应当采用清洁生产工艺，配套建设除尘、脱硫、脱硝等装置，或者采取技术改造等其他控制大气污染物排放的措施。 -/
def norm_0ca52f429a69_13 : Norm := ⟨"燃煤电厂和其他燃煤单位", "采用清洁生产工艺，配套建设除尘、脱硫、脱硝等装置，或者采取技术改造等其他控制大气污染物排放的措施", .require⟩
theorem cases_0ca52f429a69_13 : Cases norm_0ca52f429a69_13 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　建设单位应当将防治扬尘污染的费用列入工程造价，并在施工承包合同中明确施工单位扬尘污染防治责任。 -/
def norm_0ca52f429a69_16 : Norm := ⟨"建设单位", "将防治扬尘污染的费用列入工程造价，并在施工承包合同中明确施工单位扬尘污染防治责任", .require⟩
theorem cases_0ca52f429a69_16 : Cases norm_0ca52f429a69_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　县级以上人民政府应当加强对大气污染防治工作的领导，将大气污染防治工作纳入国民经济和社会发展规划，加大财政投入。 -/
def norm_0ca52f429a69_26 : Norm := ⟨"县级以上人民政府", "加强对大气污染防治工作的领导，将大气污染防治工作纳入国民经济和社会发展规划，加大财政投入", .require⟩
theorem cases_0ca52f429a69_26 : Cases norm_0ca52f429a69_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　县级以上人民政府应当根据资源环境承载能力和国土空间开发适宜性，科学合理规划城市空间布局，形成有利于大气污染物扩散的城市和区域空间格局。 -/
def norm_0ca52f429a69_27 : Norm := ⟨"县级以上人民政府", "根据资源环境承载能力和国土空间开发适宜性，科学合理规划城市空间布局，形成有利于大气污染物扩散的城市和区域空间格局", .require⟩
theorem cases_0ca52f429a69_27 : Cases norm_0ca52f429a69_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县级以上人民政府应当将重污染天气应急响应纳入突发事件应急管理体系，制定和完善重污染天气应急预案，并向社会公布。 -/
def norm_0ca52f429a69_30 : Norm := ⟨"县级以上人民政府", "将重污染天气应急响应纳入突发事件应急管理体系，制定和完善重污染天气应急预案，并向社会公布", .require⟩
theorem cases_0ca52f429a69_30 : Cases norm_0ca52f429a69_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　省人民政府应当根据国家有关规定，划定大气污染防治重点区域，制定重点区域大气污染防治行动计划，建立重点区域大气污染联防联控机制，统筹协调重点区域内的大气污染防治工作。 -/
def norm_0ca52f429a69_31 : Norm := ⟨"省人民政府", "根据国家有关规定，划定大气污染防治重点区域，制定重点区域大气污染防治行动计划，建立重点区域大气污染联防联控机制，统筹协调重点区域内的大气污染防治工作", .require⟩
theorem cases_0ca52f429a69_31 : Cases norm_0ca52f429a69_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　生态环境主管部门应当按照上级政府下达的重点大气污染物排放总量控制指标，拟定本行政区域重点大气污染物总量控制计划，报同级人民政府批准后组织实施。 -/
def norm_0ca52f429a69_34 : Norm := ⟨"生态环境主管部门", "按照上级政府下达的重点大气污染物排放总量控制指标，拟定本行政区域重点大气污染物总量控制计划，报同级人民政府批准后组织实施", .require⟩
theorem cases_0ca52f429a69_34 : Cases norm_0ca52f429a69_34 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　生态环境主管部门应当建立统一举报平台，公布举报电话、电子邮箱等联系方式。 -/
def norm_0ca52f429a69_43 : Norm := ⟨"生态环境主管部门", "建立统一举报平台，公布举报电话、电子邮箱等联系方式", .require⟩
theorem cases_0ca52f429a69_43 : Cases norm_0ca52f429a69_43 .aligned .opposed := obligation _ _

/- 《吉林省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f27d903254
-/
/- 原文节选　第八条　县级以上人民政府应当将学前教育机构布局纳入城乡规划，预留符合规定要求的学前教育机构建设用地。 -/
def norm_fa9cb7ce2361_8 : Norm := ⟨"县级以上人民政府", "将学前教育机构布局纳入城乡规划，预留符合规定要求的学前教育机构建设用地", .require⟩
theorem cases_fa9cb7ce2361_8 : Cases norm_fa9cb7ce2361_8 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级以上人民政府应当将学前教育经费纳入财政预算，并保证财政性学前教育经费在同级财政性教育经费中所占比例不低于3％。 -/
def norm_fa9cb7ce2361_12 : Norm := ⟨"县级以上人民政府", "将学前教育经费纳入财政预算，并保证财政性学前教育经费在同级财政性教育经费中所占比例不低于3％", .require⟩
theorem cases_fa9cb7ce2361_12 : Cases norm_fa9cb7ce2361_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　各级人民政府应当建立学前教育资助制度，资助家庭困难的儿童、孤儿和残疾儿童接受普惠性学前教育。 -/
def norm_fa9cb7ce2361_13 : Norm := ⟨"各级人民政府", "建立学前教育资助制度，资助家庭困难的儿童、孤儿和残疾儿童接受普惠性学前教育", .require⟩
theorem cases_fa9cb7ce2361_13 : Cases norm_fa9cb7ce2361_13 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　各级人民政府应当鼓励、扶持并依法规范学前教育机构的发展。 -/
def norm_fa9cb7ce2361_18 : Norm := ⟨"各级人民政府", "鼓励、扶持并依法规范学前教育机构的发展", .require⟩
theorem cases_fa9cb7ce2361_18 : Cases norm_fa9cb7ce2361_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县级以上财政部门应当会同同级教育主管部门根据本地区经济社会发展水平，制定公办学前教育机构的人均经费标准、人均财政拨款标准等。 -/
def norm_fa9cb7ce2361_19 : Norm := ⟨"县级以上财政部门", "会同同级教育主管部门根据本地区经济社会发展水平，制定公办学前教育机构的人均经费标准、人均财政拨款标准等", .require⟩
theorem cases_fa9cb7ce2361_19 : Cases norm_fa9cb7ce2361_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县级以上价格主管部门应当规范学前教育机构的收费行为，对学前教育机构的收费实施监管。 -/
def norm_fa9cb7ce2361_20 : Norm := ⟨"县级以上价格主管部门", "规范学前教育机构的收费行为，对学前教育机构的收费实施监管", .require⟩
theorem cases_fa9cb7ce2361_20 : Cases norm_fa9cb7ce2361_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　审计部门应当对公办学前教育经费的使用和管理进行审计。 -/
def norm_fa9cb7ce2361_21 : Norm := ⟨"审计部门", "对公办学前教育经费的使用和管理进行审计", .require⟩
theorem cases_fa9cb7ce2361_21 : Cases norm_fa9cb7ce2361_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　机构编制部门应当会同教育、财政等部门根据国家有关规定，核定公办学前教育机构的人员编制。 -/
def norm_fa9cb7ce2361_22 : Norm := ⟨"机构编制部门", "会同教育、财政等部门根据国家有关规定，核定公办学前教育机构的人员编制", .require⟩
theorem cases_fa9cb7ce2361_22 : Cases norm_fa9cb7ce2361_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　卫生和计划生育部门应当监督和指导学前教育机构开展卫生保健、疾病防治等方面的工作。 -/
def norm_fa9cb7ce2361_23 : Norm := ⟨"卫生和计划生育部门", "监督和指导学前教育机构开展卫生保健、疾病防治等方面的工作", .require⟩
theorem cases_fa9cb7ce2361_23 : Cases norm_fa9cb7ce2361_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　国土资源部门应当会同教育、规划部门、乡镇人民政府落实城镇居民区和新农村配套学前教育机构的建设用地。 -/
def norm_fa9cb7ce2361_25 : Norm := ⟨"国土资源部门", "会同教育、规划部门、乡镇人民政府落实城镇居民区和新农村配套学前教育机构的建设用地", .require⟩
theorem cases_fa9cb7ce2361_25 : Cases norm_fa9cb7ce2361_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　公安机关应当加强对学前教育机构内部安全保卫工作的指导，整治、净化学前教育机构周边的治安环境。 -/
def norm_fa9cb7ce2361_26 : Norm := ⟨"公安机关", "加强对学前教育机构内部安全保卫工作的指导，整治、净化学前教育机构周边的治安环境", .require⟩
theorem cases_fa9cb7ce2361_26 : Cases norm_fa9cb7ce2361_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　学前教育机构应当为儿童提供健康安全的生活、教育条件与环境。 -/
def norm_fa9cb7ce2361_34 : Norm := ⟨"学前教育机构", "为儿童提供健康安全的生活、教育条件与环境", .require⟩
theorem cases_fa9cb7ce2361_34 : Cases norm_fa9cb7ce2361_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　学前教育机构应当遵循学前教育规律开展教育活动，科学安排儿童生活，为儿童创设多种区域活动空间，提供游戏条件和时间，满足儿童游戏、探索、感知、体验等需要。 -/
def norm_fa9cb7ce2361_36 : Norm := ⟨"学前教育机构", "遵循学前教育规律开展教育活动，科学安排儿童生活，为儿童创设多种区域活动空间，提供游戏条件和时间，满足儿童游戏、探索、感知、体验等需要", .require⟩
theorem cases_fa9cb7ce2361_36 : Cases norm_fa9cb7ce2361_36 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　学前教育机构应当按照国家和本省的规定控制班级人数。 -/
def norm_fa9cb7ce2361_40 : Norm := ⟨"学前教育机构", "按照国家和本省的规定控制班级人数", .require⟩
theorem cases_fa9cb7ce2361_40 : Cases norm_fa9cb7ce2361_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　学前教育机构应当按照物价部门的有关规定收取保育教育费、住宿费、餐饮费、服务费和代收费，并严格执行收费项目、标准和要求。 -/
def norm_fa9cb7ce2361_41 : Norm := ⟨"学前教育机构", "按照物价部门的有关规定收取保育教育费、住宿费、餐饮费、服务费和代收费，并严格执行收费项目、标准和要求", .require⟩
theorem cases_fa9cb7ce2361_41 : Cases norm_fa9cb7ce2361_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　学前教育机构的从业人员应当热爱学前教育事业，尊重、爱护、平等对待儿童，保护儿童的身心健康和安全。 -/
def norm_fa9cb7ce2361_42 : Norm := ⟨"学前教育机构的从业人员", "热爱学前教育事业，尊重、爱护、平等对待儿童，保护儿童的身心健康和安全", .require⟩
theorem cases_fa9cb7ce2361_42 : Cases norm_fa9cb7ce2361_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　县级以上教育主管部门应当制定学前教育教师的培养、培训计划，并组织实施。 -/
def norm_fa9cb7ce2361_43 : Norm := ⟨"县级以上教育主管部门", "制定学前教育教师的培养、培训计划，并组织实施", .require⟩
theorem cases_fa9cb7ce2361_43 : Cases norm_fa9cb7ce2361_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　学前教育机构聘用的从业人员应当到县级以上卫生和计划生育部门指定的医疗机构进行健康检查，取得健康合格证后方可上岗，并每年进行一次健康体检。 -/
def norm_fa9cb7ce2361_45 : Norm := ⟨"学前教育机构聘用的从业人员", "到县级以上卫生和计划生育部门指定的医疗机构进行健康检查，取得健康合格证后方可上岗，并每年进行一次健康体检", .require⟩
theorem cases_fa9cb7ce2361_45 : Cases norm_fa9cb7ce2361_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　学前教育机构应当建立并执行入园离园接送交接制度，食品药品管理制度和安全防护等制度。 -/
def norm_fa9cb7ce2361_47 : Norm := ⟨"学前教育机构", "建立并执行入园离园接送交接制度，食品药品管理制度和安全防护等制度", .require⟩
theorem cases_fa9cb7ce2361_47 : Cases norm_fa9cb7ce2361_47 .aligned .opposed := obligation _ _

/- 《吉林省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017738cd39d242fb
-/
/- 原文节选　第六条　各级人民政府应当建立健全宗教工作机制，保障工作力量和必要的工作条件。 -/
def norm_60fdad97aa85_6 : Norm := ⟨"各级人民政府", "建立健全宗教工作机制，保障工作力量和必要的工作条件", .require⟩
theorem cases_60fdad97aa85_6 : Cases norm_60fdad97aa85_6 .aligned .opposed := obligation _ _

/- 《吉林省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500401150bc1
-/
/- 原文节选　第六条　县级以上人民政府人民防空主管部门应当组织化学事故救援工作以及其他与人民防空性质相近的城市抢险救灾工作。 -/
def norm_1ad0fbf75278_6 : Norm := ⟨"县级以上人民政府人民防空主管部门", "组织化学事故救援工作以及其他与人民防空性质相近的城市抢险救灾工作", .require⟩
theorem cases_1ad0fbf75278_6 : Cases norm_1ad0fbf75278_6 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　任何组织和个人不得擅自拆除人民防空工程。 -/
def norm_1ad0fbf75278_16 : Norm := ⟨"任何组织和个人", "擅自拆除人民防空工程", .forbid⟩
theorem cases_1ad0fbf75278_16 : Cases norm_1ad0fbf75278_16 .opposed .aligned := prohibition _ _

/- 《吉林省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f271883245
-/
/- 原文节选　第五条　代表应当参加本级人民代表大会全体会议、代表团全体会议、小组会议，审议列入代表大会议程的各项议案、报告和其他议题。 -/
def norm_1ff4c66268bc_5 : Norm := ⟨"代表", "参加本级人民代表大会全体会议、代表团全体会议、小组会议，审议列入代表大会议程的各项议案、报告和其他议题", .require⟩
theorem cases_1ff4c66268bc_5 : Cases norm_1ff4c66268bc_5 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　代表应当按照本级人民代表大会常务委员会或者乡、镇人民代表大会主席、副主席的统一安排，围绕本级人民代表大会会议审议的各项议题，对本级或者下级国家机关和有关单位的工作进行视察。 -/
def norm_1ff4c66268bc_27 : Norm := ⟨"代表", "按照本级人民代表大会常务委员会或者乡、镇人民代表大会主席、副主席的统一安排，围绕本级人民代表大会会议审议的各项议题，对本级或者下级国家机关和有关单位的工作进行视察", .require⟩
theorem cases_1ff4c66268bc_27 : Cases norm_1ff4c66268bc_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　代表应当向本级人民代表大会常务委员会或者乡、镇人民代表大会主席、副主席提交视察报告。 -/
def norm_1ff4c66268bc_28 : Norm := ⟨"代表", "向本级人民代表大会常务委员会或者乡、镇人民代表大会主席、副主席提交视察报告", .require⟩
theorem cases_1ff4c66268bc_28 : Cases norm_1ff4c66268bc_28 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　各级人民代表大会代表应当加强与原选区选民或者原选举单位和群众的密切联系，采取多种形式，听取和反映群众的意见和要求，协助本级人民政府推行工作。 -/
def norm_1ff4c66268bc_47 : Norm := ⟨"各级人民代表大会代表", "加强与原选区选民或者原选举单位和群众的密切联系，采取多种形式，听取和反映群众的意见和要求，协助本级人民政府推行工作", .require⟩
theorem cases_1ff4c66268bc_47 : Cases norm_1ff4c66268bc_47 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　代表应当按时出席本级人民代表大会会议，积极参加闭会期间统一组织的活动。 -/
def norm_1ff4c66268bc_50 : Norm := ⟨"代表", "按时出席本级人民代表大会会议，积极参加闭会期间统一组织的活动", .require⟩
theorem cases_1ff4c66268bc_50 : Cases norm_1ff4c66268bc_50 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　代表应当采取多种方式向原选区选民或者原选举单位报告履职情况，回答原选区选民或者原选举单位对执行职务情况的询问，接受原选区选民或者原选举单位的监督。 -/
def norm_1ff4c66268bc_51 : Norm := ⟨"代表", "采取多种方式向原选区选民或者原选举单位报告履职情况，回答原选区选民或者原选举单位对执行职务情况的询问，接受原选区选民或者原选举单位的监督", .require⟩
theorem cases_1ff4c66268bc_51 : Cases norm_1ff4c66268bc_51 .aligned .opposed := obligation _ _

/- 《吉林省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef3f841a727ef
-/
/- 原文节选　第二条　县级以上人民政府应当将反恐怖主义工作纳入国民经济和社会发展规划以及平安建设内容，将反恐怖主义工作经费列入同级财政预算，保障反恐怖主义工作的人员配置、基础设施建设、信息化建设、装备物资、表彰奖励等的需要。 -/
def norm_78b7ebe0ec96_2 : Norm := ⟨"县级以上人民政府", "将反恐怖主义工作纳入国民经济和社会发展规划以及平安建设内容，将反恐怖主义工作经费列入同级财政预算，保障反恐怖主义工作的人员配置、基础设施建设、信息化建设、装备物资、表彰奖励等的需要", .require⟩
theorem cases_78b7ebe0ec96_2 : Cases norm_78b7ebe0ec96_2 .aligned .opposed := obligation _ _

/- 原文节选　第五条　各级人民政府及有关部门应当加强爱国主义国家安全教育，通过多种形式普及反恐怖主义相关法律、法规和知识，组织开展反恐怖主义宣传教育，提高公民的反恐怖主义意识。 -/
def norm_78b7ebe0ec96_5 : Norm := ⟨"各级人民政府及有关部门", "加强爱国主义国家安全教育，通过多种形式普及反恐怖主义相关法律、法规和知识，组织开展反恐怖主义宣传教育，提高公民的反恐怖主义意识", .require⟩
theorem cases_78b7ebe0ec96_5 : Cases norm_78b7ebe0ec96_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　省反恐怖主义工作领导机构应当按照国家以及本省有关规定，组织制定反恐怖主义安全防范规范。 -/
def norm_78b7ebe0ec96_6 : Norm := ⟨"省反恐怖主义工作领导机构", "按照国家以及本省有关规定，组织制定反恐怖主义安全防范规范", .require⟩
theorem cases_78b7ebe0ec96_6 : Cases norm_78b7ebe0ec96_6 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　金融机构和特定非金融机构应当加强资金监测，发现涉嫌恐怖活动的，及时向公安机关、国家安全机关和反洗钱行政主管部门报告，对恐怖活动组织和人员的资金或者其他资产依法予以冻结，协助公安机关、国家安全机关和有关部门开展调查。 -/
def norm_78b7ebe0ec96_11 : Norm := ⟨"金融机构和特定非金融机构", "加强资金监测，发现涉嫌恐怖活动的，及时向公安机关、国家安全机关和反洗钱行政主管部门报告，对恐怖活动组织和人员的资金或者其他资产依法予以冻结，协助公安机关、国家安全机关和有关部门开展调查", .require⟩
theorem cases_78b7ebe0ec96_11 : Cases norm_78b7ebe0ec96_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　成品油和燃气经营者应当对散装汽油、瓶装燃气购买人的单位、身份信息、通信方式、购买数量以及用途等如实登记，录入相关单位信息管理系统。 -/
def norm_78b7ebe0ec96_12 : Norm := ⟨"成品油和燃气经营者", "对散装汽油、瓶装燃气购买人的单位、身份信息、通信方式、购买数量以及用途等如实登记，录入相关单位信息管理系统", .require⟩
theorem cases_78b7ebe0ec96_12 : Cases norm_78b7ebe0ec96_12 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　各级各类学校应当建立内部安全管理制度，加强人力防范、技术防范、实体防范等校园安全保卫工作，排查、整治校园安全隐患，落实反恐怖主义安全防范措施。 -/
def norm_78b7ebe0ec96_16 : Norm := ⟨"各级各类学校", "建立内部安全管理制度，加强人力防范、技术防范、实体防范等校园安全保卫工作，排查、整治校园安全隐患，落实反恐怖主义安全防范措施", .require⟩
theorem cases_78b7ebe0ec96_16 : Cases norm_78b7ebe0ec96_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　省反恐怖主义工作领导机构应当建立跨部门跨地区情报信息工作机制，依托省反恐怖主义情报信息平台，统筹全省反恐怖主义情报信息工作。 -/
def norm_78b7ebe0ec96_17 : Norm := ⟨"省反恐怖主义工作领导机构", "建立跨部门跨地区情报信息工作机制，依托省反恐怖主义情报信息平台，统筹全省反恐怖主义情报信息工作", .require⟩
theorem cases_78b7ebe0ec96_17 : Cases norm_78b7ebe0ec96_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级以上反恐怖主义工作领导机构有关部门和单位应当采取必要措施，确保反恐怖主义工作相关信息数据的安全。 -/
def norm_78b7ebe0ec96_18 : Norm := ⟨"县级以上反恐怖主义工作领导机构有关部门和单位", "采取必要措施，确保反恐怖主义工作相关信息数据的安全", .require⟩
theorem cases_78b7ebe0ec96_18 : Cases norm_78b7ebe0ec96_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县级以上反恐怖主义工作领导机构应当根据恐怖主义事件的规律、特点和可能造成的社会危害，结合实际情况制定并实时更新应对处置预案。 -/
def norm_78b7ebe0ec96_19 : Norm := ⟨"县级以上反恐怖主义工作领导机构", "根据恐怖主义事件的规律、特点和可能造成的社会危害，结合实际情况制定并实时更新应对处置预案", .require⟩
theorem cases_78b7ebe0ec96_19 : Cases norm_78b7ebe0ec96_19 .aligned .opposed := obligation _ _

/- 《吉林省实施《中华人民共和国工会法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01377d55b15b2
-/
/- 原文节选　第七条　用人单位应当自开办或者设立之日起一年内依法建立工会。 -/
def norm_bef7a32f49c4_7 : Norm := ⟨"用人单位", "自开办或者设立之日起一年内依法建立工会", .require⟩
theorem cases_bef7a32f49c4_7 : Cases norm_bef7a32f49c4_7 .aligned .opposed := obligation _ _

/- 《吉林省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177394a59d143b7
-/
/- 原文节选　第二十条　村民委员会应当实行少数服从多数的民主决策机制和公开透明的工作原则，建立健全各项工作制度。 -/
def norm_0b03233960e6_20 : Norm := ⟨"村民委员会", "实行少数服从多数的民主决策机制和公开透明的工作原则，建立健全各项工作制度", .require⟩
theorem cases_0b03233960e6_20 : Cases norm_0b03233960e6_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　村民委员会和村务监督委员会应当建立村务档案。 -/
def norm_0b03233960e6_28 : Norm := ⟨"村民委员会和村务监督委员会", "建立村务档案", .require⟩
theorem cases_0b03233960e6_28 : Cases norm_0b03233960e6_28 .aligned .opposed := obligation _ _

/- 《吉林省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f2ef56099
-/
/- 原文节选　第三条　民族自治地方的自治机关应当保证宪法、法律在本区域的贯彻执行，依法行使自治权。 -/
def norm_a412bed22c86_3 : Norm := ⟨"民族自治地方的自治机关", "保证宪法、法律在本区域的贯彻执行，依法行使自治权", .require⟩
theorem cases_a412bed22c86_3 : Cases norm_a412bed22c86_3 .aligned .opposed := obligation _ _

/- 原文节选　第四条　各级国家机关应当加强民族区域自治相关法律、法规和民族政策的宣传教育。 -/
def norm_a412bed22c86_4 : Norm := ⟨"各级国家机关", "加强民族区域自治相关法律、法规和民族政策的宣传教育", .require⟩
theorem cases_a412bed22c86_4 : Cases norm_a412bed22c86_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　各级人民政府应当广泛开展民族团结进步宣传教育活动和民族团结进步创建活动。 -/
def norm_a412bed22c86_6 : Norm := ⟨"各级人民政府", "广泛开展民族团结进步宣传教育活动和民族团结进步创建活动", .require⟩
theorem cases_a412bed22c86_6 : Cases norm_a412bed22c86_6 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　省人民政府应当加大对民族自治地方的财政转移支付力度，通过一般性财政转移支付、专项财政转移支付，以及国家和省确定的其他方式，增加对民族自治地方的资金投入。 -/
def norm_a412bed22c86_11 : Norm := ⟨"省人民政府", "加大对民族自治地方的财政转移支付力度，通过一般性财政转移支付、专项财政转移支付，以及国家和省确定的其他方式，增加对民族自治地方的资金投入", .require⟩
theorem cases_a412bed22c86_11 : Cases norm_a412bed22c86_11 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　省人民政府应当积极扶持民族贸易企业和少数民族特需商品定点生产企业发展，在财政贴息、税收减免、银行贷款等方面给予政策扶持。 -/
def norm_a412bed22c86_19 : Norm := ⟨"省人民政府", "积极扶持民族贸易企业和少数民族特需商品定点生产企业发展，在财政贴息、税收减免、银行贷款等方面给予政策扶持", .require⟩
theorem cases_a412bed22c86_19 : Cases norm_a412bed22c86_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　各级人民政府应当支持、帮助做好少数民族语言文字的使用、保护和发展工作，制定相关政策，扶持少数民族语言文字出版物的翻译、整理、出版和信息化建设。 -/
def norm_a412bed22c86_24 : Norm := ⟨"各级人民政府", "支持、帮助做好少数民族语言文字的使用、保护和发展工作，制定相关政策，扶持少数民族语言文字出版物的翻译、整理、出版和信息化建设", .require⟩
theorem cases_a412bed22c86_24 : Cases norm_a412bed22c86_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　民族自治地方国家机关应当依法配备实行区域自治的民族和其他民族领导干部。 -/
def norm_a412bed22c86_27 : Norm := ⟨"民族自治地方国家机关", "依法配备实行区域自治的民族和其他民族领导干部", .require⟩
theorem cases_a412bed22c86_27 : Cases norm_a412bed22c86_27 .aligned .opposed := obligation _ _

/- 《吉林省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69c10fed381f
-/
/- 原文节选　第四条　县级以上人民政府应当加强水利基础设施建设，并将其纳入本级国民经济和社会发展计划。 -/
def norm_417957edae3a_4 : Norm := ⟨"县级以上人民政府", "加强水利基础设施建设，并将其纳入本级国民经济和社会发展计划", .require⟩
theorem cases_417957edae3a_4 : Cases norm_417957edae3a_4 .aligned .opposed := obligation _ _

/- 原文节选　第十条　各级人民政府应当根据当地水资源状况，加强地表水蓄水工程、外调地表水工程和地下水库工程建设，鼓励开发、利用中水、雨（洪）水等资源，加强湿地保护，采取措施改善湿地生态环境。 -/
def norm_417957edae3a_10 : Norm := ⟨"各级人民政府", "根据当地水资源状况，加强地表水蓄水工程、外调地表水工程和地下水库工程建设，鼓励开发、利用中水、雨（洪）水等资源，加强湿地保护，采取措施改善湿地生态环境", .require⟩
theorem cases_417957edae3a_10 : Cases norm_417957edae3a_10 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　省人民政府应当划定饮用水水源保护区，加强饮用水水源管理，保证城乡居民饮用水安全。 -/
def norm_417957edae3a_13 : Norm := ⟨"省人民政府", "划定饮用水水源保护区，加强饮用水水源管理，保证城乡居民饮用水安全", .require⟩
theorem cases_417957edae3a_13 : Cases norm_417957edae3a_13 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　省人民政府水行政主管部门应当组织开展地下水资源动态监测站网建设。 -/
def norm_417957edae3a_18 : Norm := ⟨"省人民政府水行政主管部门", "组织开展地下水资源动态监测站网建设", .require⟩
theorem cases_417957edae3a_18 : Cases norm_417957edae3a_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　水工程管理单位应当设立明显标志，明示水工程管理和保护范围及有关规定。 -/
def norm_417957edae3a_23 : Norm := ⟨"水工程管理单位", "设立明显标志，明示水工程管理和保护范围及有关规定", .require⟩
theorem cases_417957edae3a_23 : Cases norm_417957edae3a_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　本办法第二十八条以外的取水单位和个人应当安装经检定合格的取水计量设施。 -/
def norm_417957edae3a_29 : Norm := ⟨"本办法第二十八条以外的取水单位和个人", "安装经检定合格的取水计量设施", .require⟩
theorem cases_417957edae3a_29 : Cases norm_417957edae3a_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　各级人民政府应当加强节约用水宣传教育工作，建立节约用水科学研究和技术推广体系，培育和发展节约用水产业，鼓励社会各界积极参与节水型社会建设。 -/
def norm_417957edae3a_30 : Norm := ⟨"各级人民政府", "加强节约用水宣传教育工作，建立节约用水科学研究和技术推广体系，培育和发展节约用水产业，鼓励社会各界积极参与节水型社会建设", .require⟩
theorem cases_417957edae3a_30 : Cases norm_417957edae3a_30 .aligned .opposed := obligation _ _

/- 《吉林省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e23c4c212c
-/
/- 原文节选　第三条　各级人民政府应当对本行政区域内的矿山安全工作加强领导，全面负责。 -/
def norm_6661b50fcd3a_3 : Norm := ⟨"各级人民政府", "对本行政区域内的矿山安全工作加强领导，全面负责", .require⟩
theorem cases_6661b50fcd3a_3 : Cases norm_6661b50fcd3a_3 .aligned .opposed := obligation _ _

/- 《吉林省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284817ce0729
-/
/- 原文节选　第四条　县级以上人民政府应当加强对道路交通安全管理工作的领导，保障道路交通安全管理工作与经济建设和社会发展相适应，满足城乡交通需求，合理配置道路资源，完善交通基础设施，促进道路交通安全工作现代化。 -/
def norm_cf489207f45e_4 : Norm := ⟨"县级以上人民政府", "加强对道路交通安全管理工作的领导，保障道路交通安全管理工作与经济建设和社会发展相适应，满足城乡交通需求，合理配置道路资源，完善交通基础设施，促进道路交通安全工作现代化", .require⟩
theorem cases_cf489207f45e_4 : Cases norm_cf489207f45e_4 .aligned .opposed := obligation _ _

/- 原文节选　第八条　省公安机关应当建立道路交通诚信信息系统平台。 -/
def norm_cf489207f45e_8 : Norm := ⟨"省公安机关", "建立道路交通诚信信息系统平台", .require⟩
theorem cases_cf489207f45e_8 : Cases norm_cf489207f45e_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　公安机关交通管理部门应当依法实施机动车登记和机动车驾驶人考核发证管理，维护道路交通秩序，依法查处道路交通安全违法行为，处理交通事故，按规定公开各类道路交通管理信息，做好道路交通安全管理和相关服务工作。 -/
def norm_cf489207f45e_9 : Norm := ⟨"公安机关交通管理部门", "依法实施机动车登记和机动车驾驶人考核发证管理，维护道路交通秩序，依法查处道路交通安全违法行为，处理交通事故，按规定公开各类道路交通管理信息，做好道路交通安全管理和相关服务工作", .require⟩
theorem cases_cf489207f45e_9 : Cases norm_cf489207f45e_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　农业（农业机械）主管部门应当依法实施上道路行驶的拖拉机登记和拖拉机驾驶人考核、发证管理，加强对拖拉机驾驶人培训学校的资格管理，以及对拖拉机驾驶人的安全教育和安全管理。 -/
def norm_cf489207f45e_10 : Norm := ⟨"农业（农业机械）主管部门", "依法实施上道路行驶的拖拉机登记和拖拉机驾驶人考核、发证管理，加强对拖拉机驾驶人培训学校的资格管理，以及对拖拉机驾驶人的安全教育和安全管理", .require⟩
theorem cases_cf489207f45e_10 : Cases norm_cf489207f45e_10 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　公安机关交通管理部门应当对办理机动车登记、机动车驾驶人考核发证、查处道路交通安全违法行为、处理道路交通事故等事项建立公开办事制度，强化执法责任制度、执法质量考核评议制度和执法过错追究制度，并接受社会和公众的监督。 -/
def norm_cf489207f45e_13 : Norm := ⟨"公安机关交通管理部门", "对办理机动车登记、机动车驾驶人考核发证、查处道路交通安全违法行为、处理道路交通事故等事项建立公开办事制度，强化执法责任制度、执法质量考核评议制度和执法过错追究制度，并接受社会和公众的监督", .require⟩
theorem cases_cf489207f45e_13 : Cases norm_cf489207f45e_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　公安机关交通管理部门应当与本行政区域内的部队建立抄告机制，及时通报部队车辆的交通违法情况以及处理情况。 -/
def norm_cf489207f45e_14 : Norm := ⟨"公安机关交通管理部门", "与本行政区域内的部队建立抄告机制，及时通报部队车辆的交通违法情况以及处理情况", .require⟩
theorem cases_cf489207f45e_14 : Cases norm_cf489207f45e_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　各级人民政府应当鼓励发展校车，建立政府扶持、社会参与、市场运作、管理规范的校车运营与管理机制。 -/
def norm_cf489207f45e_24 : Norm := ⟨"各级人民政府", "鼓励发展校车，建立政府扶持、社会参与、市场运作、管理规范的校车运营与管理机制", .require⟩
theorem cases_cf489207f45e_24 : Cases norm_cf489207f45e_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　任何单位和个人不得擅自设置、移动、占用、损毁交通信号灯、交通标志、交通标线及其他道路交通安全设施。 -/
def norm_cf489207f45e_31 : Norm := ⟨"任何单位和个人", "擅自设置、移动、占用、损毁交通信号灯、交通标志、交通标线及其他道路交通安全设施", .forbid⟩
theorem cases_cf489207f45e_31 : Cases norm_cf489207f45e_31 .opposed .aligned := prohibition _ _

/- 原文节选　第四十七条　县级以上人民政府及有关部门应当根据城乡发展和居民交通需求，制定和实施公交发展规划，采取有效措施优先发展公共交通。 -/
def norm_cf489207f45e_47 : Norm := ⟨"县级以上人民政府及有关部门", "根据城乡发展和居民交通需求，制定和实施公交发展规划，采取有效措施优先发展公共交通", .require⟩
theorem cases_cf489207f45e_47 : Cases norm_cf489207f45e_47 .aligned .opposed := obligation _ _

/- 原文节选　第六十七条　各级人民政府应当制定自然灾害、恶劣气象条件以及其他影响道路交通安全的突发事件的应急预案。 -/
def norm_cf489207f45e_67 : Norm := ⟨"各级人民政府", "制定自然灾害、恶劣气象条件以及其他影响道路交通安全的突发事件的应急预案", .require⟩
theorem cases_cf489207f45e_67 : Cases norm_cf489207f45e_67 .aligned .opposed := obligation _ _

/- 原文节选　第六十八条　各级公安机关交通管理部门应当定期向社会公布辖区内发生的交通事故情况和政府及其职能部门预防交通事故的措施、完成道路交通安全目标情况等。 -/
def norm_cf489207f45e_68 : Norm := ⟨"各级公安机关交通管理部门", "定期向社会公布辖区内发生的交通事故情况和政府及其职能部门预防交通事故的措施、完成道路交通安全目标情况等", .require⟩
theorem cases_cf489207f45e_68 : Cases norm_cf489207f45e_68 .aligned .opposed := obligation _ _

/- 原文节选　第七十二条　公安机关应当依据法律、法规及有关规定，确定交通事故责任认定标准，并向社会公布。 -/
def norm_cf489207f45e_72 : Norm := ⟨"公安机关", "依据法律、法规及有关规定，确定交通事故责任认定标准，并向社会公布", .require⟩
theorem cases_cf489207f45e_72 : Cases norm_cf489207f45e_72 .aligned .opposed := obligation _ _

/- 《吉林省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade61b526246
-/
/- 原文节选　第三条　各级人民政府应当依法保障公民行使集会、游行、示威的权利。 -/
def norm_2a25dc7ad2b1_3 : Norm := ⟨"各级人民政府", "依法保障公民行使集会、游行、示威的权利", .require⟩
theorem cases_2a25dc7ad2b1_3 : Cases norm_2a25dc7ad2b1_3 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　公民不得在其居住地以外的城市发动、组织、参加当地公民举行的集会、游行、示威。 -/
def norm_2a25dc7ad2b1_13 : Norm := ⟨"公民", "在其居住地以外的城市发动、组织、参加当地公民举行的集会、游行、示威", .forbid⟩
theorem cases_2a25dc7ad2b1_13 : Cases norm_2a25dc7ad2b1_13 .opposed .aligned := prohibition _ _

/- 原文节选　第十四条　国家机关工作人员不得发动、组织、参加违背有关法律、法规规定的国家机关工作人员职责、义务的集会、游行、示威。 -/
def norm_2a25dc7ad2b1_14 : Norm := ⟨"国家机关工作人员", "发动、组织、参加违背有关法律、法规规定的国家机关工作人员职责、义务的集会、游行、示威", .forbid⟩
theorem cases_2a25dc7ad2b1_14 : Cases norm_2a25dc7ad2b1_14 .opposed .aligned := prohibition _ _

/- 《吉林省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666823e2d77bf
-/
/- 原文节选　第七条　县级以上人民政府应当制定家庭教育工作专项规划，将家庭教育指导服务纳入城乡公共服务体系和政府购买服务目录，将相关经费列入财政预算，鼓励和支持以政府购买服务的方式提供家庭教育指导。 -/
def norm_2c2c9f7ed72f_7 : Norm := ⟨"县级以上人民政府", "制定家庭教育工作专项规划，将家庭教育指导服务纳入城乡公共服务体系和政府购买服务目录，将相关经费列入财政预算，鼓励和支持以政府购买服务的方式提供家庭教育指导", .require⟩
theorem cases_2c2c9f7ed72f_7 : Cases norm_2c2c9f7ed72f_7 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级以上人民政府应当加强监督管理，减轻义务教育阶段学生的作业负担和校外培训负担，畅通学校家庭沟通渠道，推进学校教育和家庭教育相互配合。 -/
def norm_2c2c9f7ed72f_13 : Norm := ⟨"县级以上人民政府", "加强监督管理，减轻义务教育阶段学生的作业负担和校外培训负担，畅通学校家庭沟通渠道，推进学校教育和家庭教育相互配合", .require⟩
theorem cases_2c2c9f7ed72f_13 : Cases norm_2c2c9f7ed72f_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　各级人民政府应当开展家庭教育知识宣传，在全国家庭教育宣传周期间，集中开展公益讲座、咨询辅导、亲子实践等多种形式的家庭教育宣传和法治宣传活动。 -/
def norm_2c2c9f7ed72f_14 : Norm := ⟨"各级人民政府", "开展家庭教育知识宣传，在全国家庭教育宣传周期间，集中开展公益讲座、咨询辅导、亲子实践等多种形式的家庭教育宣传和法治宣传活动", .require⟩
theorem cases_2c2c9f7ed72f_14 : Cases norm_2c2c9f7ed72f_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　省人民政府应当组织教育、卫生健康、公安、民政、政务服务和数字化等有关部门和妇女联合会，统筹建设家庭教育信息化共享服务平台，开设公益性网上家长学校和网络课程，开通服务热线，提供线上家庭教育指导服务。 -/
def norm_2c2c9f7ed72f_20 : Norm := ⟨"省人民政府", "组织教育、卫生健康、公安、民政、政务服务和数字化等有关部门和妇女联合会，统筹建设家庭教育信息化共享服务平台，开设公益性网上家长学校和网络课程，开通服务热线，提供线上家庭教育指导服务", .require⟩
theorem cases_2c2c9f7ed72f_20 : Cases norm_2c2c9f7ed72f_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　各级人民政府应当促进乡村和城市家庭教育互联互助，丰富乡村家庭教育形式，构建城乡社区家庭教育沟通交流机制，推动城乡家庭教育均衡发展。 -/
def norm_2c2c9f7ed72f_21 : Norm := ⟨"各级人民政府", "促进乡村和城市家庭教育互联互助，丰富乡村家庭教育形式，构建城乡社区家庭教育沟通交流机制，推动城乡家庭教育均衡发展", .require⟩
theorem cases_2c2c9f7ed72f_21 : Cases norm_2c2c9f7ed72f_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　网信部门及其他有关部门应当加强对未成年人网络保护工作的监督检查，依法惩处利用网络从事危害未成年人身心健康的活动，为未成年人提供安全、健康的网络环境。 -/
def norm_2c2c9f7ed72f_29 : Norm := ⟨"网信部门及其他有关部门", "加强对未成年人网络保护工作的监督检查，依法惩处利用网络从事危害未成年人身心健康的活动，为未成年人提供安全、健康的网络环境", .require⟩
theorem cases_2c2c9f7ed72f_29 : Cases norm_2c2c9f7ed72f_29 .aligned .opposed := obligation _ _

/- 《吉林省就业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c13deb920534
-/
/- 原文节选　第三条　各级人民政府应当实施积极的就业政策，坚持劳动者自主择业、市场调节就业、政府促进就业的方针，以创业带动就业，统筹城乡就业，扶持困难群体就业，多渠道扩大就业。 -/
def norm_e90f7417c287_3 : Norm := ⟨"各级人民政府", "实施积极的就业政策，坚持劳动者自主择业、市场调节就业、政府促进就业的方针，以创业带动就业，统筹城乡就业，扶持困难群体就业，多渠道扩大就业", .require⟩
theorem cases_e90f7417c287_3 : Cases norm_e90f7417c287_3 .aligned .opposed := obligation _ _

/- 原文节选　第四条　县级以上人民政府应当把扩大就业作为经济和社会发展的重要目标纳入国民经济和社会发展规划，并制定促进就业的中长期规划和年度工作计划。 -/
def norm_e90f7417c287_4 : Norm := ⟨"县级以上人民政府", "把扩大就业作为经济和社会发展的重要目标纳入国民经济和社会发展规划，并制定促进就业的中长期规划和年度工作计划", .require⟩
theorem cases_e90f7417c287_4 : Cases norm_e90f7417c287_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　县级以上人民政府应当鼓励劳动者自主创业、自谋职业，倡导劳动者树立与社会主义市场经济相适应的择业观念和积极的就业观念，加强职业技能学习，提高就业、创业能力。 -/
def norm_e90f7417c287_5 : Norm := ⟨"县级以上人民政府", "鼓励劳动者自主创业、自谋职业，倡导劳动者树立与社会主义市场经济相适应的择业观念和积极的就业观念，加强职业技能学习，提高就业、创业能力", .require⟩
theorem cases_e90f7417c287_5 : Cases norm_e90f7417c287_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　县级以上人民政府应当建立促进就业工作协调机制，统筹规划促进就业工作，提出相关就业政策，统一协调解决本行政区域促进就业工作中的重大问题。 -/
def norm_e90f7417c287_6 : Norm := ⟨"县级以上人民政府", "建立促进就业工作协调机制，统筹规划促进就业工作，提出相关就业政策，统一协调解决本行政区域促进就业工作中的重大问题", .require⟩
theorem cases_e90f7417c287_6 : Cases norm_e90f7417c287_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　各级人民政府应当结合本地促进就业工作实际，把扩大就业、提供就业援助、控制失业率作为促进就业主要内容，以高校毕业生就业、农业富余劳动力转移就业、困难人员就业作为促进就业重点，制定本行政区域促进就业工作目标责任制，并接受上级人民政府定期督查考核。 -/
def norm_e90f7417c287_7 : Norm := ⟨"各级人民政府", "结合本地促进就业工作实际，把扩大就业、提供就业援助、控制失业率作为促进就业主要内容，以高校毕业生就业、农业富余劳动力转移就业、困难人员就业作为促进就业重点，制定本行政区域促进就业工作目标责任制，并接受上级人民政府定期督查考核", .require⟩
theorem cases_e90f7417c287_7 : Cases norm_e90f7417c287_7 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级以上人民政府应当统筹协调产业和就业政策，在安排公共投资和重大建设项目建设时，鼓励支持有利于扩大就业的中小企业、劳动密集型企业和服务型企业，增加就业岗位。 -/
def norm_e90f7417c287_12 : Norm := ⟨"县级以上人民政府", "统筹协调产业和就业政策，在安排公共投资和重大建设项目建设时，鼓励支持有利于扩大就业的中小企业、劳动密集型企业和服务型企业，增加就业岗位", .require⟩
theorem cases_e90f7417c287_12 : Cases norm_e90f7417c287_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级以上人民政府应当根据本行政区域经济发展和财政收入状况及就业工作实际需要，在年度财政预算中安排就业专项资金。 -/
def norm_e90f7417c287_13 : Norm := ⟨"县级以上人民政府", "根据本行政区域经济发展和财政收入状况及就业工作实际需要，在年度财政预算中安排就业专项资金", .require⟩
theorem cases_e90f7417c287_13 : Cases norm_e90f7417c287_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级以上人民政府应当建立小额担保贷款服务体系和诚信机制，逐步完善小额担保贷款的风险补偿、贷款奖励、微利项目贴息，降低贷款条件，提高还贷率，完善担保手续。 -/
def norm_e90f7417c287_15 : Norm := ⟨"县级以上人民政府", "建立小额担保贷款服务体系和诚信机制，逐步完善小额担保贷款的风险补偿、贷款奖励、微利项目贴息，降低贷款条件，提高还贷率，完善担保手续", .require⟩
theorem cases_e90f7417c287_15 : Cases norm_e90f7417c287_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级以上人民政府应当根据当地情况设立创业园区或者创业孵化基地。 -/
def norm_e90f7417c287_16 : Norm := ⟨"县级以上人民政府", "根据当地情况设立创业园区或者创业孵化基地", .require⟩
theorem cases_e90f7417c287_16 : Cases norm_e90f7417c287_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　县级以上人民政府及有关部门应当建立和完善促进高校毕业生就业服务体系，引导和鼓励高校毕业生面向城乡基层就业，自主创业。 -/
def norm_e90f7417c287_17 : Norm := ⟨"县级以上人民政府及有关部门", "建立和完善促进高校毕业生就业服务体系，引导和鼓励高校毕业生面向城乡基层就业，自主创业", .require⟩
theorem cases_e90f7417c287_17 : Cases norm_e90f7417c287_17 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县级以上人民政府应当统筹城乡就业，保障城乡劳动者平等就业，逐步完善进城就业农村劳动者户籍迁移、子女就学、公共卫生、住房租购和社会保障等政策措施，推进跨区域、跨境劳务协作，引导农业富余劳动力转移就业。 -/
def norm_e90f7417c287_19 : Norm := ⟨"县级以上人民政府", "统筹城乡就业，保障城乡劳动者平等就业，逐步完善进城就业农村劳动者户籍迁移、子女就学、公共卫生、住房租购和社会保障等政策措施，推进跨区域、跨境劳务协作，引导农业富余劳动力转移就业", .require⟩
theorem cases_e90f7417c287_19 : Cases norm_e90f7417c287_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　省人民政府及其有关部门应当按照国家规定，健全完善失业保险制度，保障失业人员基本生活，并促进其积极实现就业。 -/
def norm_e90f7417c287_20 : Norm := ⟨"省人民政府及其有关部门", "按照国家规定，健全完善失业保险制度，保障失业人员基本生活，并促进其积极实现就业", .require⟩
theorem cases_e90f7417c287_20 : Cases norm_e90f7417c287_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级以上人民政府应当支持失业人员以非全日制临时性、季节性和小时工等弹性工作形式灵活就业，并建立健全与灵活就业相适应的劳动和社会保险等政策，为灵活就业人员提供帮助和服务。 -/
def norm_e90f7417c287_21 : Norm := ⟨"县级以上人民政府", "支持失业人员以非全日制临时性、季节性和小时工等弹性工作形式灵活就业，并建立健全与灵活就业相适应的劳动和社会保险等政策，为灵活就业人员提供帮助和服务", .require⟩
theorem cases_e90f7417c287_21 : Cases norm_e90f7417c287_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　各级人民政府应当创造公平就业环境，消除就业歧视，保障劳动者享有平等的劳动权利和公平的就业机会。 -/
def norm_e90f7417c287_22 : Norm := ⟨"各级人民政府", "创造公平就业环境，消除就业歧视，保障劳动者享有平等的劳动权利和公平的就业机会", .require⟩
theorem cases_e90f7417c287_22 : Cases norm_e90f7417c287_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　用人单位对录用人员不得因性别、户籍等原因设置不同的薪酬标准。 -/
def norm_e90f7417c287_25 : Norm := ⟨"用人单位对录用人员", "因性别、户籍等原因设置不同的薪酬标准", .forbid⟩
theorem cases_e90f7417c287_25 : Cases norm_e90f7417c287_25 .opposed .aligned := prohibition _ _

/- 原文节选　第二十七条　县级以上人民政府应当培育和完善统一开放、竞争有序、城乡一体化的人力资源市场，加强对人力资源市场秩序管理，规范公共就业服务、职业中介、用人单位招用人员等行为，促进劳动者通过市场实现就业。 -/
def norm_e90f7417c287_27 : Norm := ⟨"县级以上人民政府", "培育和完善统一开放、竞争有序、城乡一体化的人力资源市场，加强对人力资源市场秩序管理，规范公共就业服务、职业中介、用人单位招用人员等行为，促进劳动者通过市场实现就业", .require⟩
theorem cases_e90f7417c287_27 : Cases norm_e90f7417c287_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　县级以上人民政府及其有关部门应当利用政务网络平台，建立互联互通、完整统一的人力资源市场信息网络，实现人力资源信息共享。 -/
def norm_e90f7417c287_28 : Norm := ⟨"县级以上人民政府及其有关部门", "利用政务网络平台，建立互联互通、完整统一的人力资源市场信息网络，实现人力资源信息共享", .require⟩
theorem cases_e90f7417c287_28 : Cases norm_e90f7417c287_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　县级以上人民政府应当建立完善覆盖城乡的公共就业服务体系，按照人口比例和实际工作需要合理确定公共就业服务机构，加大人力资源市场基础设施建设，为劳动者提供公共就业服务、社会保险、劳动关系等功能完善、便捷的一体化服务。 -/
def norm_e90f7417c287_29 : Norm := ⟨"县级以上人民政府", "建立完善覆盖城乡的公共就业服务体系，按照人口比例和实际工作需要合理确定公共就业服务机构，加大人力资源市场基础设施建设，为劳动者提供公共就业服务、社会保险、劳动关系等功能完善、便捷的一体化服务", .require⟩
theorem cases_e90f7417c287_29 : Cases norm_e90f7417c287_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　人力资源和社会保障行政部门应当逐步建立以市场需求为导向的职业资格证书、职业技能考核、职业素质测评等职业能力社会评价体系，定期在新闻媒体或者人力资源市场公布不同行业工种的职业评价结果。 -/
def norm_e90f7417c287_30 : Norm := ⟨"人力资源和社会保障行政部门", "逐步建立以市场需求为导向的职业资格证书、职业技能考核、职业素质测评等职业能力社会评价体系，定期在新闻媒体或者人力资源市场公布不同行业工种的职业评价结果", .require⟩
theorem cases_e90f7417c287_30 : Cases norm_e90f7417c287_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　设立职业中介机构应当在工商行政管理部门办理登记后，向人力资源和社会保障行政部门申请行政许可。 -/
def norm_e90f7417c287_33 : Norm := ⟨"设立职业中介机构", "在工商行政管理部门办理登记后，向人力资源和社会保障行政部门申请行政许可", .require⟩
theorem cases_e90f7417c287_33 : Cases norm_e90f7417c287_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　商务行政部门应当对境外就业经营资格企业加强监管，会同省内相关部门依法取缔非法从事境外就业的中介机构，为合法到境外求职就业人员提供岗位信息、协助办理出入境手续、协助办理与境外就业相关公证、认证和其他事项服务等。 -/
def norm_e90f7417c287_37 : Norm := ⟨"商务行政部门", "对境外就业经营资格企业加强监管，会同省内相关部门依法取缔非法从事境外就业的中介机构，为合法到境外求职就业人员提供岗位信息、协助办理出入境手续、协助办理与境外就业相关公证、认证和其他事项服务等", .require⟩
theorem cases_e90f7417c287_37 : Cases norm_e90f7417c287_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　县级以上人民政府应当建立失业预警制度，确定失业预警线，制定应急预案，完善失业调控制度，对可能出现的较大规模的失业，实施预防、调节和控制。 -/
def norm_e90f7417c287_39 : Norm := ⟨"县级以上人民政府", "建立失业预警制度，确定失业预警线，制定应急预案，完善失业调控制度，对可能出现的较大规模的失业，实施预防、调节和控制", .require⟩
theorem cases_e90f7417c287_39 : Cases norm_e90f7417c287_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　县级以上人民政府应当合理安排失业保险基金用途，充分发挥失业保险基金保障生活、促进就业、调控失业的作用。 -/
def norm_e90f7417c287_40 : Norm := ⟨"县级以上人民政府", "合理安排失业保险基金用途，充分发挥失业保险基金保障生活、促进就业、调控失业的作用", .require⟩
theorem cases_e90f7417c287_40 : Cases norm_e90f7417c287_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　各级人民政府应当支持各类职业院校、职业技能培训机构和用人单位依法开展就业前培训、在职培训、再就业培训、创业培训和农业富余劳动力转移就业技能培训，鼓励劳动者参加各种形式的培训。 -/
def norm_e90f7417c287_43 : Norm := ⟨"各级人民政府", "支持各类职业院校、职业技能培训机构和用人单位依法开展就业前培训、在职培训、再就业培训、创业培训和农业富余劳动力转移就业技能培训，鼓励劳动者参加各种形式的培训", .require⟩
theorem cases_e90f7417c287_43 : Cases norm_e90f7417c287_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　县级以上人民政府应当鼓励和支持高等院校、职业院校及有关单位根据市场需求和产业发展方向，整合培训资源，建立用于提高劳动者职业技能的公共培训基地。 -/
def norm_e90f7417c287_44 : Norm := ⟨"县级以上人民政府", "鼓励和支持高等院校、职业院校及有关单位根据市场需求和产业发展方向，整合培训资源，建立用于提高劳动者职业技能的公共培训基地", .require⟩
theorem cases_e90f7417c287_44 : Cases norm_e90f7417c287_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　县级以上人民政府应当建立健全劳动预备制度，根据社会对不同行业类别、工种和职业技能人员的需要，对有就业要求的初高中毕业生和退役军人，进行最低不少于一个月的职业教育和培训，帮助其取得相应的职业资格或者掌握一定的职业技能。 -/
def norm_e90f7417c287_47 : Norm := ⟨"县级以上人民政府", "建立健全劳动预备制度，根据社会对不同行业类别、工种和职业技能人员的需要，对有就业要求的初高中毕业生和退役军人，进行最低不少于一个月的职业教育和培训，帮助其取得相应的职业资格或者掌握一定的职业技能", .require⟩
theorem cases_e90f7417c287_47 : Cases norm_e90f7417c287_47 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　企业应当建立职工培训制度，有计划地对职工进行职业技能培训和继续教育培训，按照国家规定的比例提取职工教育经费，用于职工教育培训。 -/
def norm_e90f7417c287_48 : Norm := ⟨"企业", "建立职工培训制度，有计划地对职工进行职业技能培训和继续教育培训，按照国家规定的比例提取职工教育经费，用于职工教育培训", .require⟩
theorem cases_e90f7417c287_48 : Cases norm_e90f7417c287_48 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　县级以上人民政府应当采取多种就业形式，开发公共服务类、便民类和其他公益性就业岗位，拓宽公益性岗位范围，确保城镇有就业需求的零就业家庭至少有一人实现就业。 -/
def norm_e90f7417c287_51 : Norm := ⟨"县级以上人民政府", "采取多种就业形式，开发公共服务类、便民类和其他公益性就业岗位，拓宽公益性岗位范围，确保城镇有就业需求的零就业家庭至少有一人实现就业", .require⟩
theorem cases_e90f7417c287_51 : Cases norm_e90f7417c287_51 .aligned .opposed := obligation _ _

/- 《吉林省广播电视设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174526a0485103e
-/
/- 原文节选　第四条　县级以上人民政府应当将广播电视设施的规划和保护纳入国土空间规划。 -/
def norm_68763c07e918_4 : Norm := ⟨"县级以上人民政府", "将广播电视设施的规划和保护纳入国土空间规划", .require⟩
theorem cases_68763c07e918_4 : Cases norm_68763c07e918_4 .aligned .opposed := obligation _ _

/- 原文节选　第八条　广播电视设施管理单位应当在广播电视设施周围设立保护标志，明示保护要求。 -/
def norm_68763c07e918_8 : Norm := ⟨"广播电视设施管理单位", "在广播电视设施周围设立保护标志，明示保护要求", .require⟩
theorem cases_68763c07e918_8 : Cases norm_68763c07e918_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　广播电视设施管理单位应当加强日常维护，保障广播电视设施正常运行，在国家规定的时间内及时修复损毁的广播电视设施，维护用户收听收看广播电视权益。 -/
def norm_68763c07e918_20 : Norm := ⟨"广播电视设施管理单位", "加强日常维护，保障广播电视设施正常运行，在国家规定的时间内及时修复损毁的广播电视设施，维护用户收听收看广播电视权益", .require⟩
theorem cases_68763c07e918_20 : Cases norm_68763c07e918_20 .aligned .opposed := obligation _ _

/- 《吉林省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a009aea2a4d7d
-/
/- 原文节选　第五条　县级以上人民政府及其有关部门应当制定激励政策，培育建筑市场，规范评先创优活动，鼓励和支持新技术、新工艺、新材料、新设备的研发应用，提倡采用现代化管理方式，发展智能建造，培育现代化建筑产业链，加快推动建筑业转型升级。 -/
def norm_251b2e9bf458_5 : Norm := ⟨"县级以上人民政府及其有关部门", "制定激励政策，培育建筑市场，规范评先创优活动，鼓励和支持新技术、新工艺、新材料、新设备的研发应用，提倡采用现代化管理方式，发展智能建造，培育现代化建筑产业链，加快推动建筑业转型升级", .require⟩
theorem cases_251b2e9bf458_5 : Cases norm_251b2e9bf458_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　建筑市场相关行业协会应当加强行业自律，引导行业健康发展，督促会员依法从事建筑市场活动。 -/
def norm_251b2e9bf458_6 : Norm := ⟨"建筑市场相关行业协会", "加强行业自律，引导行业健康发展，督促会员依法从事建筑市场活动", .require⟩
theorem cases_251b2e9bf458_6 : Cases norm_251b2e9bf458_6 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　建设单位应当将施工图设计文件送施工图审查机构审查。 -/
def norm_251b2e9bf458_17 : Norm := ⟨"建设单位", "将施工图设计文件送施工图审查机构审查", .require⟩
theorem cases_251b2e9bf458_17 : Cases norm_251b2e9bf458_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　施工单位应当加强施工现场管理，安全、文明施工。 -/
def norm_251b2e9bf458_23 : Norm := ⟨"施工单位", "加强施工现场管理，安全、文明施工", .require⟩
theorem cases_251b2e9bf458_23 : Cases norm_251b2e9bf458_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　监理单位应当依照法律法规的规定以及相关技术标准、设计文件和工程承包合同，代表建设单位对工程施工质量、建设工期、建设资金使用和施工安全等进行监理。 -/
def norm_251b2e9bf458_26 : Norm := ⟨"监理单位", "依照法律法规的规定以及相关技术标准、设计文件和工程承包合同，代表建设单位对工程施工质量、建设工期、建设资金使用和施工安全等进行监理", .require⟩
theorem cases_251b2e9bf458_26 : Cases norm_251b2e9bf458_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　发包单位应当按照法律规定和合同约定，进行工程预付款、工程进度款、工程竣工价款的结算、支付。 -/
def norm_251b2e9bf458_32 : Norm := ⟨"发包单位", "按照法律规定和合同约定，进行工程预付款、工程进度款、工程竣工价款的结算、支付", .require⟩
theorem cases_251b2e9bf458_32 : Cases norm_251b2e9bf458_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　建设单位应当严格按照国家有关档案管理的规定，及时收集、整理工程项目各环节的文件资料，建立、健全工程档案。 -/
def norm_251b2e9bf458_34 : Norm := ⟨"建设单位", "严格按照国家有关档案管理的规定，及时收集、整理工程项目各环节的文件资料，建立、健全工程档案", .require⟩
theorem cases_251b2e9bf458_34 : Cases norm_251b2e9bf458_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　省人民政府住房和城乡建设主管部门和其他有关部门应当推进建筑市场信用体系建设，健全完善建筑市场信用信息数据库，在省建筑市场监管公共服务平台记载建筑市场活动中各单位和注册执业人员的信用信息，并依法向社会公布。 -/
def norm_251b2e9bf458_35 : Norm := ⟨"省人民政府住房和城乡建设主管部门和其他有关部门", "推进建筑市场信用体系建设，健全完善建筑市场信用信息数据库，在省建筑市场监管公共服务平台记载建筑市场活动中各单位和注册执业人员的信用信息，并依法向社会公布", .require⟩
theorem cases_251b2e9bf458_35 : Cases norm_251b2e9bf458_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　政府投资建设工程的建设单位应当在招标投标活动中使用建筑市场信用信息。 -/
def norm_251b2e9bf458_36 : Norm := ⟨"政府投资建设工程的建设单位", "在招标投标活动中使用建筑市场信用信息", .require⟩
theorem cases_251b2e9bf458_36 : Cases norm_251b2e9bf458_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　县级以上人民政府住房和城乡建设主管部门应当建立健全建筑市场活动的监督检查制度，履行监督检查职责，依法查处建筑市场活动中的违法违规行为，并将监督检查情况向社会公布。 -/
def norm_251b2e9bf458_37 : Norm := ⟨"县级以上人民政府住房和城乡建设主管部门", "建立健全建筑市场活动的监督检查制度，履行监督检查职责，依法查处建筑市场活动中的违法违规行为，并将监督检查情况向社会公布", .require⟩
theorem cases_251b2e9bf458_37 : Cases norm_251b2e9bf458_37 .aligned .opposed := obligation _ _

/- 《吉林省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a4f6d7c56d9
-/
/- 原文节选　第六条　勘察设计单位应当依法取得国家或者省人民政府住房和城乡建设主管部门核发的资质证书，并在资质等级规定范围内承揽业务。 -/
def norm_35b941641280_6 : Norm := ⟨"勘察设计单位", "依法取得国家或者省人民政府住房和城乡建设主管部门核发的资质证书，并在资质等级规定范围内承揽业务", .require⟩
theorem cases_35b941641280_6 : Cases norm_35b941641280_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　建设单位不得将勘察设计业务发包给不具有相应资质等级的勘察设计单位。 -/
def norm_35b941641280_8 : Norm := ⟨"建设单位", "将勘察设计业务发包给不具有相应资质等级的勘察设计单位", .forbid⟩
theorem cases_35b941641280_8 : Cases norm_35b941641280_8 .opposed .aligned := prohibition _ _

/- 原文节选　第二十九条　勘察设计单位应当配合施工，负责说明设计意图，解决施工过程中因勘察设计而产生的问题，并参加投产试运行和竣工验收。 -/
def norm_35b941641280_29 : Norm := ⟨"勘察设计单位", "配合施工，负责说明设计意图，解决施工过程中因勘察设计而产生的问题，并参加投产试运行和竣工验收", .require⟩
theorem cases_35b941641280_29 : Cases norm_35b941641280_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　县级以上人民政府住房和城乡建设主管部门应当对本行政区域内建设工程项目的勘察设计质量进行监督检查。 -/
def norm_35b941641280_35 : Norm := ⟨"县级以上人民政府住房和城乡建设主管部门", "对本行政区域内建设工程项目的勘察设计质量进行监督检查", .require⟩
theorem cases_35b941641280_35 : Cases norm_35b941641280_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　县级以上人民政府住房和城乡建设主管部门应当建立勘察设计单位、施工图审查机构及从业人员的诚信管理机制，开展信用评价，实行守信激励、失信惩戒及质量终身责任制度，定期将勘察设计单位、施工图审查机构及从业人员的资质资格等信息和诚信记录向社会公布。 -/
def norm_35b941641280_39 : Norm := ⟨"县级以上人民政府住房和城乡建设主管部门", "建立勘察设计单位、施工图审查机构及从业人员的诚信管理机制，开展信用评价，实行守信激励、失信惩戒及质量终身责任制度，定期将勘察设计单位、施工图审查机构及从业人员的资质资格等信息和诚信记录向社会公布", .require⟩
theorem cases_35b941641280_39 : Cases norm_35b941641280_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　省人民政府住房和城乡建设主管部门应当组织勘察设计技术人员技能培训考核，健全勘察设计项目评优和学科带头人选拔培养机制，建立勘察设计行业信息平台，促进科技创新。 -/
def norm_35b941641280_41 : Norm := ⟨"省人民政府住房和城乡建设主管部门", "组织勘察设计技术人员技能培训考核，健全勘察设计项目评优和学科带头人选拔培养机制，建立勘察设计行业信息平台，促进科技创新", .require⟩
theorem cases_35b941641280_41 : Cases norm_35b941641280_41 .aligned .opposed := obligation _ _

/- 《吉林省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019174183dae617c
-/
/- 原文节选　第四条　县级以上人民政府应当将慈善事业作为社会保障体系建设和精神文明建设的重要内容，纳入国民经济和社会发展规划。 -/
def norm_5fa4f7e55716_4 : Norm := ⟨"县级以上人民政府", "将慈善事业作为社会保障体系建设和精神文明建设的重要内容，纳入国民经济和社会发展规划", .require⟩
theorem cases_5fa4f7e55716_4 : Cases norm_5fa4f7e55716_4 .aligned .opposed := obligation _ _

/- 原文节选　第八条　慈善组织应当根据法律、法规、规章和章程的规定设立决策、执行、监督机构，明确职责权限，开展慈善活动。 -/
def norm_5fa4f7e55716_8 : Norm := ⟨"慈善组织", "根据法律、法规、规章和章程的规定设立决策、执行、监督机构，明确职责权限，开展慈善活动", .require⟩
theorem cases_5fa4f7e55716_8 : Cases norm_5fa4f7e55716_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　慈善组织应当建立健全财产接收使用、价值评估、保值增值、项目管理、专项基金、剩余资产处置、年度慈善活动支出和管理费用等制度。 -/
def norm_5fa4f7e55716_10 : Norm := ⟨"慈善组织", "建立健全财产接收使用、价值评估、保值增值、项目管理、专项基金、剩余资产处置、年度慈善活动支出和管理费用等制度", .require⟩
theorem cases_5fa4f7e55716_10 : Cases norm_5fa4f7e55716_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　具有公开募捐资格的慈善组织应当依法定期向社会公开其募捐情况和慈善项目实施情况。 -/
def norm_5fa4f7e55716_20 : Norm := ⟨"具有公开募捐资格的慈善组织", "依法定期向社会公开其募捐情况和慈善项目实施情况", .require⟩
theorem cases_5fa4f7e55716_20 : Cases norm_5fa4f7e55716_20 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　县级以上人民政府应当将应急慈善活动纳入突发事件应对体系，健全慈善领域应急预警响应机制，明确政府有关部门在应急慈善工作中的各自职责，及时有序引导慈善组织、志愿者等社会力量开展募捐和救助活动，提升突发事件应急慈善活动的效率。 -/
def norm_5fa4f7e55716_32 : Norm := ⟨"县级以上人民政府", "将应急慈善活动纳入突发事件应对体系，健全慈善领域应急预警响应机制，明确政府有关部门在应急慈善工作中的各自职责，及时有序引导慈善组织、志愿者等社会力量开展募捐和救助活动，提升突发事件应急慈善活动的效率", .require⟩
theorem cases_5fa4f7e55716_32 : Cases norm_5fa4f7e55716_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　县级以上人民政府及其有关部门应当为捐赠款物分配送达提供便利条件，简化相关程序，提高捐赠物资分配送达效率。 -/
def norm_5fa4f7e55716_36 : Norm := ⟨"县级以上人民政府及其有关部门", "为捐赠款物分配送达提供便利条件，简化相关程序，提高捐赠物资分配送达效率", .require⟩
theorem cases_5fa4f7e55716_36 : Cases norm_5fa4f7e55716_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　县级以上人民政府民政部门应当建立健全政府救助与慈善帮扶在政策、对象、信息、资源等方面衔接工作机制，发挥社会救助站（点）、社区服务中心等发现救助需求、链接慈善资源的作用，促进公益慈善力量与救助需求精准对接，满足困难群众多层次、多样化、差异性救助需求。 -/
def norm_5fa4f7e55716_38 : Norm := ⟨"县级以上人民政府民政部门", "建立健全政府救助与慈善帮扶在政策、对象、信息、资源等方面衔接工作机制，发挥社会救助站（点）、社区服务中心等发现救助需求、链接慈善资源的作用，促进公益慈善力量与救助需求精准对接，满足困难群众多层次、多样化、差异性救助需求", .require⟩
theorem cases_5fa4f7e55716_38 : Cases norm_5fa4f7e55716_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　县级以上人民政府有关部门应当加大对开展慈善活动税费减免等法律、法规及相关政策的宣传，优化办理流程，提高服务效率。 -/
def norm_5fa4f7e55716_44 : Norm := ⟨"县级以上人民政府有关部门", "加大对开展慈善活动税费减免等法律、法规及相关政策的宣传，优化办理流程，提高服务效率", .require⟩
theorem cases_5fa4f7e55716_44 : Cases norm_5fa4f7e55716_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　县级以上人民政府应当加强慈善事业人才专业化建设，建立健全以慈善从业人员职称评定、信用记录、社会保险等为主要内容的人力资源管理体系，建立完善慈善事业人才队伍的培养激励制度、薪酬管理制度。 -/
def norm_5fa4f7e55716_46 : Norm := ⟨"县级以上人民政府", "加强慈善事业人才专业化建设，建立健全以慈善从业人员职称评定、信用记录、社会保险等为主要内容的人力资源管理体系，建立完善慈善事业人才队伍的培养激励制度、薪酬管理制度", .require⟩
theorem cases_5fa4f7e55716_46 : Cases norm_5fa4f7e55716_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　县级以上人民政府民政部门应当依法履行职责，对慈善活动进行监督检查，对慈善行业组织进行指导。 -/
def norm_5fa4f7e55716_49 : Norm := ⟨"县级以上人民政府民政部门", "依法履行职责，对慈善活动进行监督检查，对慈善行业组织进行指导", .require⟩
theorem cases_5fa4f7e55716_49 : Cases norm_5fa4f7e55716_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　县级以上人民政府民政部门应当在国家统一的慈善信息平台及时向社会公开慈善信息。 -/
def norm_5fa4f7e55716_51 : Norm := ⟨"县级以上人民政府民政部门", "在国家统一的慈善信息平台及时向社会公开慈善信息", .require⟩
theorem cases_5fa4f7e55716_51 : Cases norm_5fa4f7e55716_51 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　县级以上人民政府民政部门应当会同有关部门建立慈善组织及其负责人、慈善信托的受托人信用记录制度，将信用记录纳入省社会信用综合服务平台，并依法向社会公布。 -/
def norm_5fa4f7e55716_52 : Norm := ⟨"县级以上人民政府民政部门", "会同有关部门建立慈善组织及其负责人、慈善信托的受托人信用记录制度，将信用记录纳入省社会信用综合服务平台，并依法向社会公布", .require⟩
theorem cases_5fa4f7e55716_52 : Cases norm_5fa4f7e55716_52 .aligned .opposed := obligation _ _

/- 《吉林省技术市场条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166bec2895a09be
-/
/- 原文节选　第三条　县级以上人民政府应当将技术市场建设和发展纳入国民经济和社会发展中长期规划及年度计划，落实国家和本省有关技术市场的各项优惠政策，制定促进技术转移与科技成果转化的激励措施，加大对技术市场建设和发展的财政投入，鼓励民间投资，加强对技术市场的培育和扶持，推动技术市场健康发展。 -/
def norm_aa89eb196cb2_3 : Norm := ⟨"县级以上人民政府", "将技术市场建设和发展纳入国民经济和社会发展中长期规划及年度计划，落实国家和本省有关技术市场的各项优惠政策，制定促进技术转移与科技成果转化的激励措施，加大对技术市场建设和发展的财政投入，鼓励民间投资，加强对技术市场的培育和扶持，推动技术市场健康发展", .require⟩
theorem cases_aa89eb196cb2_3 : Cases norm_aa89eb196cb2_3 .aligned .opposed := obligation _ _

/- 原文节选　第四条　县级以上人民政府应当建立科技、发展改革、税务、市场监管、工业信息化、金融等部门的工作协调机制，统筹协调技术市场服务和管理工作。 -/
def norm_aa89eb196cb2_4 : Norm := ⟨"县级以上人民政府", "建立科技、发展改革、税务、市场监管、工业信息化、金融等部门的工作协调机制，统筹协调技术市场服务和管理工作", .require⟩
theorem cases_aa89eb196cb2_4 : Cases norm_aa89eb196cb2_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　县级以上人民政府应当通过已有技术市场的辐射、带动，发挥农村劳动力、土地、资本、技术等生产要素作用，培育和壮大农村技术市场。 -/
def norm_aa89eb196cb2_5 : Norm := ⟨"县级以上人民政府", "通过已有技术市场的辐射、带动，发挥农村劳动力、土地、资本、技术等生产要素作用，培育和壮大农村技术市场", .require⟩
theorem cases_aa89eb196cb2_5 : Cases norm_aa89eb196cb2_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　省人民政府科学技术行政部门应当通过省科技发展计划等，加大对农村技术转移和科技成果转化的资金扶持。 -/
def norm_aa89eb196cb2_8 : Norm := ⟨"省人民政府科学技术行政部门", "通过省科技发展计划等，加大对农村技术转移和科技成果转化的资金扶持", .require⟩
theorem cases_aa89eb196cb2_8 : Cases norm_aa89eb196cb2_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县级以上人民政府科学技术行政部门应当统筹推动建立健全具有信息共享、成果转化、政策咨询、交易服务等功能的技术市场网络服务平台，促进技术信息资源的整合和利用，提高社会化服务水平。 -/
def norm_aa89eb196cb2_24 : Norm := ⟨"县级以上人民政府科学技术行政部门", "统筹推动建立健全具有信息共享、成果转化、政策咨询、交易服务等功能的技术市场网络服务平台，促进技术信息资源的整合和利用，提高社会化服务水平", .require⟩
theorem cases_aa89eb196cb2_24 : Cases norm_aa89eb196cb2_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级以上人民政府科学技术行政部门应当鼓励科技类社会组织、行业协会等为科技人员和创业企业提供服务,依法开展各种形式的科技活动。 -/
def norm_aa89eb196cb2_25 : Norm := ⟨"县级以上人民政府科学技术行政部门", "鼓励科技类社会组织、行业协会等为科技人员和创业企业提供服务,依法开展各种形式的科技活动", .require⟩
theorem cases_aa89eb196cb2_25 : Cases norm_aa89eb196cb2_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　县级以上人民政府科学技术行政部门应当优先支持技术交易服务机构提高科技服务能力的基础条件建设，鼓励和引导技术交易服务机构为技术交易提供场所、信息共享、技术论证、技术评估、技术经纪、技术招标代理等服务。 -/
def norm_aa89eb196cb2_26 : Norm := ⟨"县级以上人民政府科学技术行政部门", "优先支持技术交易服务机构提高科技服务能力的基础条件建设，鼓励和引导技术交易服务机构为技术交易提供场所、信息共享、技术论证、技术评估、技术经纪、技术招标代理等服务", .require⟩
theorem cases_aa89eb196cb2_26 : Cases norm_aa89eb196cb2_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　技术市场行业协会应当依据协会章程，对会员的职业道德、行为规范以及执业技能等进行自律性管理，提供技术交易信用服务，定期公布会员的信用信息。 -/
def norm_aa89eb196cb2_30 : Norm := ⟨"技术市场行业协会", "依据协会章程，对会员的职业道德、行为规范以及执业技能等进行自律性管理，提供技术交易信用服务，定期公布会员的信用信息", .require⟩
theorem cases_aa89eb196cb2_30 : Cases norm_aa89eb196cb2_30 .aligned .opposed := obligation _ _

/- 《吉林省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f63dd936ff4
-/
/- 原文节选　第十三条　各级人民政府应当依据《吉林省少数民族教育条例》做好散居少数民族教育工作。 -/
def norm_510bd08061f5_13 : Norm := ⟨"各级人民政府", "依据《吉林省少数民族教育条例》做好散居少数民族教育工作", .require⟩
theorem cases_510bd08061f5_13 : Cases norm_510bd08061f5_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　各级人民政府应当帮助散居少数民族发展科学技术事业。 -/
def norm_510bd08061f5_14 : Norm := ⟨"各级人民政府", "帮助散居少数民族发展科学技术事业", .require⟩
theorem cases_510bd08061f5_14 : Cases norm_510bd08061f5_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　各级人民政府应当帮助散居少数民族发展文化、艺术和体育事业。 -/
def norm_510bd08061f5_15 : Norm := ⟨"各级人民政府", "帮助散居少数民族发展文化、艺术和体育事业", .require⟩
theorem cases_510bd08061f5_15 : Cases norm_510bd08061f5_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　各级人民政府应当帮助散居少数民族发展医疗卫生事业。 -/
def norm_510bd08061f5_16 : Norm := ⟨"各级人民政府", "帮助散居少数民族发展医疗卫生事业", .require⟩
theorem cases_510bd08061f5_16 : Cases norm_510bd08061f5_16 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　各级人民政府应当对民族乡（镇）内的企业发展在政策和资金上给予积极扶持。 -/
def norm_510bd08061f5_19 : Norm := ⟨"各级人民政府", "对民族乡（镇）内的企业发展在政策和资金上给予积极扶持", .require⟩
theorem cases_510bd08061f5_19 : Cases norm_510bd08061f5_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　城市人民政府应当在城市建设和管理中，尊重散居少数民族的生活习俗，照顾散居少数民族的特点和需要。 -/
def norm_510bd08061f5_29 : Norm := ⟨"城市人民政府", "在城市建设和管理中，尊重散居少数民族的生活习俗，照顾散居少数民族的特点和需要", .require⟩
theorem cases_510bd08061f5_29 : Cases norm_510bd08061f5_29 .aligned .opposed := obligation _ _

/- 《吉林省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f6293556fe6
-/
/- 原文节选　第七条　省人民政府文物行政部门应当在市、县级文物保护单位中，选择具有重要历史、艺术、科学价值的建议确定为省级文物保护单位，或者直接建议确定为省级文物保护单位，报省人民政府核定公布。 -/
def norm_79b0a8d5c013_7 : Norm := ⟨"省人民政府文物行政部门", "在市、县级文物保护单位中，选择具有重要历史、艺术、科学价值的建议确定为省级文物保护单位，或者直接建议确定为省级文物保护单位，报省人民政府核定公布", .require⟩
theorem cases_79b0a8d5c013_7 : Cases norm_79b0a8d5c013_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　任何单位和个人不得损毁或者擅自移动文物保护单位的标志说明和界桩以及其他保护设施。 -/
def norm_79b0a8d5c013_10 : Norm := ⟨"任何单位和个人", "损毁或者擅自移动文物保护单位的标志说明和界桩以及其他保护设施", .forbid⟩
theorem cases_79b0a8d5c013_10 : Cases norm_79b0a8d5c013_10 .opposed .aligned := prohibition _ _

/- 原文节选　第十五条　有关地方人民政府应当加强本行政区域内的世界文化遗产的保护。 -/
def norm_79b0a8d5c013_15 : Norm := ⟨"有关地方人民政府", "加强本行政区域内的世界文化遗产的保护", .require⟩
theorem cases_79b0a8d5c013_15 : Cases norm_79b0a8d5c013_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　省人民政府文物行政部门应当建立馆藏文物核查、鉴定制度。 -/
def norm_79b0a8d5c013_22 : Norm := ⟨"省人民政府文物行政部门", "建立馆藏文物核查、鉴定制度", .require⟩
theorem cases_79b0a8d5c013_22 : Cases norm_79b0a8d5c013_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　文物收藏单位应当建立、健全文物的收藏、保护、研究、展示等规章制度。 -/
def norm_79b0a8d5c013_24 : Norm := ⟨"文物收藏单位", "建立、健全文物的收藏、保护、研究、展示等规章制度", .require⟩
theorem cases_79b0a8d5c013_24 : Cases norm_79b0a8d5c013_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　任何单位和个人不得向国外提供我省尚未公开发表的文物拓片、照片、图纸、古墓壁画摹本及文字资料。 -/
def norm_79b0a8d5c013_26 : Norm := ⟨"任何单位和个人", "向国外提供我省尚未公开发表的文物拓片、照片、图纸、古墓壁画摹本及文字资料", .forbid⟩
theorem cases_79b0a8d5c013_26 : Cases norm_79b0a8d5c013_26 .opposed .aligned := prohibition _ _

/- 《吉林省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941f6336b27495
-/
/- 原文节选　第六条　旅游行业组织应当制定行业经营自律规范和相关服务规范，引导企业诚信经营，依法开展活动。 -/
def norm_919056f00d1e_6 : Norm := ⟨"旅游行业组织", "制定行业经营自律规范和相关服务规范，引导企业诚信经营，依法开展活动", .require⟩
theorem cases_919056f00d1e_6 : Cases norm_919056f00d1e_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级以上人民政府应当将旅游业发展纳入国民经济和社会发展规划。 -/
def norm_919056f00d1e_7 : Norm := ⟨"县级以上人民政府", "将旅游业发展纳入国民经济和社会发展规划", .require⟩
theorem cases_919056f00d1e_7 : Cases norm_919056f00d1e_7 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级以上人民政府应当根据当地旅游业发展情况，在年度财政预算中安排旅游产业发展引导资金，支持旅游业发展。 -/
def norm_919056f00d1e_12 : Norm := ⟨"县级以上人民政府", "根据当地旅游业发展情况，在年度财政预算中安排旅游产业发展引导资金，支持旅游业发展", .require⟩
theorem cases_919056f00d1e_12 : Cases norm_919056f00d1e_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级以上人民政府应当按照旅游发展规划合理安排旅游项目建设用地供给，保障全省旅游重大、重点项目用地需求。 -/
def norm_919056f00d1e_13 : Norm := ⟨"县级以上人民政府", "按照旅游发展规划合理安排旅游项目建设用地供给，保障全省旅游重大、重点项目用地需求", .require⟩
theorem cases_919056f00d1e_13 : Cases norm_919056f00d1e_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　县级以上人民政府应当培育壮大旅游市场主体，扶持特色旅游企业，鼓励发展专业旅游经营机构，促进组建跨界融合的产业集团和产业联盟，支持发展具有自主知识产权、民族品牌的旅游企业。 -/
def norm_919056f00d1e_14 : Norm := ⟨"县级以上人民政府", "培育壮大旅游市场主体，扶持特色旅游企业，鼓励发展专业旅游经营机构，促进组建跨界融合的产业集团和产业联盟，支持发展具有自主知识产权、民族品牌的旅游企业", .require⟩
theorem cases_919056f00d1e_14 : Cases norm_919056f00d1e_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级以上人民政府应当引导金融机构创新发展符合旅游业特点的金融产品和服务，加大对旅游业的金融支持力度。 -/
def norm_919056f00d1e_15 : Norm := ⟨"县级以上人民政府", "引导金融机构创新发展符合旅游业特点的金融产品和服务，加大对旅游业的金融支持力度", .require⟩
theorem cases_919056f00d1e_15 : Cases norm_919056f00d1e_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　县级以上人民政府应当加强与周边地区的旅游经济合作，实现信息互通、交通互联、资源共享、优势互补，推进区域旅游一体化。 -/
def norm_919056f00d1e_17 : Norm := ⟨"县级以上人民政府", "加强与周边地区的旅游经济合作，实现信息互通、交通互联、资源共享、优势互补，推进区域旅游一体化", .require⟩
theorem cases_919056f00d1e_17 : Cases norm_919056f00d1e_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　省人民政府旅游主管部门应当统筹组织全省旅游形象的宣传推广工作，制定旅游市场开发总体方案，组织和协调重大旅游宣传促销活动和大型旅游活动，指导市（州）、县（市、区）人民政府旅游主管部门做好旅游形象宣传推广工作。 -/
def norm_919056f00d1e_18 : Norm := ⟨"省人民政府旅游主管部门", "统筹组织全省旅游形象的宣传推广工作，制定旅游市场开发总体方案，组织和协调重大旅游宣传促销活动和大型旅游活动，指导市（州）、县（市、区）人民政府旅游主管部门做好旅游形象宣传推广工作", .require⟩
theorem cases_919056f00d1e_18 : Cases norm_919056f00d1e_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县级以上人民政府应当按照旅游发展规划，完善旅游公共服务体系，统筹规划和建设旅游营地、主要景区停车场、厕所、游客集散中心等旅游公共服务设施。 -/
def norm_919056f00d1e_19 : Norm := ⟨"县级以上人民政府", "按照旅游发展规划，完善旅游公共服务体系，统筹规划和建设旅游营地、主要景区停车场、厕所、游客集散中心等旅游公共服务设施", .require⟩
theorem cases_919056f00d1e_19 : Cases norm_919056f00d1e_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　交通主管部门应当在高速公路服务区规划建设中增加旅游服务功能，逐步实现高速公路、国道、省道上的旅游标识全覆盖。 -/
def norm_919056f00d1e_20 : Norm := ⟨"交通主管部门", "在高速公路服务区规划建设中增加旅游服务功能，逐步实现高速公路、国道、省道上的旅游标识全覆盖", .require⟩
theorem cases_919056f00d1e_20 : Cases norm_919056f00d1e_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级以上人民政府旅游主管部门应当开展旅游统计分析，建立旅游信息管理系统，实现区域间旅游信息互通。 -/
def norm_919056f00d1e_21 : Norm := ⟨"县级以上人民政府旅游主管部门", "开展旅游统计分析，建立旅游信息管理系统，实现区域间旅游信息互通", .require⟩
theorem cases_919056f00d1e_21 : Cases norm_919056f00d1e_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级以上人民政府旅游主管部门和有关部门应当为旅游电子商务提供相应的保障和公共服务，鼓励企业建立旅游电子商务平台，开发网上信息查询、预订和支付等服务功能，实现网上旅游交易。 -/
def norm_919056f00d1e_23 : Norm := ⟨"县级以上人民政府旅游主管部门和有关部门", "为旅游电子商务提供相应的保障和公共服务，鼓励企业建立旅游电子商务平台，开发网上信息查询、预订和支付等服务功能，实现网上旅游交易", .require⟩
theorem cases_919056f00d1e_23 : Cases norm_919056f00d1e_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县级以上人民政府应当根据旅游市场的发展以及旅游者需求，通过政策扶持、提供信息、协调指导等措施，鼓励支持开发具有地方特点、民族特色和文化内涵的旅游商品。 -/
def norm_919056f00d1e_24 : Norm := ⟨"县级以上人民政府", "根据旅游市场的发展以及旅游者需求，通过政策扶持、提供信息、协调指导等措施，鼓励支持开发具有地方特点、民族特色和文化内涵的旅游商品", .require⟩
theorem cases_919056f00d1e_24 : Cases norm_919056f00d1e_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级以上人民政府应当制定少数民族地区旅游业发展的扶持政策，挖掘少数民族历史文化资源，发展少数民族旅游项目，开发少数民族地区旅游线路，创建少数民族旅游品牌。 -/
def norm_919056f00d1e_25 : Norm := ⟨"县级以上人民政府", "制定少数民族地区旅游业发展的扶持政策，挖掘少数民族历史文化资源，发展少数民族旅游项目，开发少数民族地区旅游线路，创建少数民族旅游品牌", .require⟩
theorem cases_919056f00d1e_25 : Cases norm_919056f00d1e_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　县级以上人民政府应当组织旅游、工商行政、价格、质量技术监督、食品药品监督等有关部门加强对旅游商品经营活动的监督管理，健全完善质量承诺、消费者权益保护等管理制度。 -/
def norm_919056f00d1e_26 : Norm := ⟨"县级以上人民政府", "组织旅游、工商行政、价格、质量技术监督、食品药品监督等有关部门加强对旅游商品经营活动的监督管理，健全完善质量承诺、消费者权益保护等管理制度", .require⟩
theorem cases_919056f00d1e_26 : Cases norm_919056f00d1e_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　县级以上人民政府旅游主管部门应当会同有关部门，对本行政区域内的旅游资源进行普查、评估，建立旅游资源档案，指导旅游资源保护和利用。 -/
def norm_919056f00d1e_32 : Norm := ⟨"县级以上人民政府旅游主管部门", "会同有关部门，对本行政区域内的旅游资源进行普查、评估，建立旅游资源档案，指导旅游资源保护和利用", .require⟩
theorem cases_919056f00d1e_32 : Cases norm_919056f00d1e_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　县级以上人民政府应当发挥本地森林、草原、湿地、黑土地、冰雪等生态资源优势，促进旅游与农业、工业、文化等领域的融合，发展生态旅游、冰雪旅游、边境旅游、历史文化旅游、民族民俗旅游、乡村旅游、工业旅游、红色旅游和休闲娱乐旅游等旅游产品，鼓励发展新业态旅游产品。 -/
def norm_919056f00d1e_33 : Norm := ⟨"县级以上人民政府", "发挥本地森林、草原、湿地、黑土地、冰雪等生态资源优势，促进旅游与农业、工业、文化等领域的融合，发展生态旅游、冰雪旅游、边境旅游、历史文化旅游、民族民俗旅游、乡村旅游、工业旅游、红色旅游和休闲娱乐旅游等旅游产品，鼓励发展新业态旅游产品", .require⟩
theorem cases_919056f00d1e_33 : Cases norm_919056f00d1e_33 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　旅游经营者应当按照国家规定，依法取得营业执照。 -/
def norm_919056f00d1e_40 : Norm := ⟨"旅游经营者", "按照国家规定，依法取得营业执照", .require⟩
theorem cases_919056f00d1e_40 : Cases norm_919056f00d1e_40 .aligned .opposed := obligation _ _

/- 原文节选　第六十条　作出许可的旅游主管部门应当将取得边境旅游业务经营许可的旅行社予以公布，并逐级报国务院旅游主管部门备案。 -/
def norm_919056f00d1e_60 : Norm := ⟨"作出许可的旅游主管部门", "将取得边境旅游业务经营许可的旅行社予以公布，并逐级报国务院旅游主管部门备案", .require⟩
theorem cases_919056f00d1e_60 : Cases norm_919056f00d1e_60 .aligned .opposed := obligation _ _

/- 原文节选　第六十九条　旅游经营者应当严格执行国家有关安全的相关法律法规和标准，建立健全安全管理制度，设置内部安全管理机构或者专门人员，配备必要的安全设备设施并加强维护和保养。 -/
def norm_919056f00d1e_69 : Norm := ⟨"旅游经营者", "严格执行国家有关安全的相关法律法规和标准，建立健全安全管理制度，设置内部安全管理机构或者专门人员，配备必要的安全设备设施并加强维护和保养", .require⟩
theorem cases_919056f00d1e_69 : Cases norm_919056f00d1e_69 .aligned .opposed := obligation _ _

/- 原文节选　第七十条　旅游经营者应当制定相应的旅游高峰安全运行预案，及时向社会公布游客流量占景区最大接待容量的信息，合理疏导游客。 -/
def norm_919056f00d1e_70 : Norm := ⟨"旅游经营者", "制定相应的旅游高峰安全运行预案，及时向社会公布游客流量占景区最大接待容量的信息，合理疏导游客", .require⟩
theorem cases_919056f00d1e_70 : Cases norm_919056f00d1e_70 .aligned .opposed := obligation _ _

/- 原文节选　第七十二条　县级以上人民政府旅游主管部门和有关部门应当按照职责分工，对旅游发展规划、旅游资源保护、旅游项目建设、旅游安全等进行监督检查。 -/
def norm_919056f00d1e_72 : Norm := ⟨"县级以上人民政府旅游主管部门和有关部门", "按照职责分工，对旅游发展规划、旅游资源保护、旅游项目建设、旅游安全等进行监督检查", .require⟩
theorem cases_919056f00d1e_72 : Cases norm_919056f00d1e_72 .aligned .opposed := obligation _ _

/- 原文节选　第七十四条　县级以上人民政府旅游主管部门应当建立旅游经营服务不良信息管理制度以及游客不文明行为记录档案，具体办法由省人民政府旅游主管部门制定。 -/
def norm_919056f00d1e_74 : Norm := ⟨"县级以上人民政府旅游主管部门", "建立旅游经营服务不良信息管理制度以及游客不文明行为记录档案，具体办法由省人民政府旅游主管部门制定", .require⟩
theorem cases_919056f00d1e_74 : Cases norm_919056f00d1e_74 .aligned .opposed := obligation _ _

/- 《吉林省无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a5745a90b35
-/
/- 原文节选　第十条　各级人民政府及其有关部门应当采取多种形式，广泛宣传无规定动物疫病区建设管理和动物防疫相关法律法规，鼓励、支持社会组织、企事业单位等社会各方面参与无规定动物疫病区建设管理和动物防疫相关活动。 -/
def norm_788e56ce49a4_10 : Norm := ⟨"各级人民政府及其有关部门", "采取多种形式，广泛宣传无规定动物疫病区建设管理和动物防疫相关法律法规，鼓励、支持社会组织、企事业单位等社会各方面参与无规定动物疫病区建设管理和动物防疫相关活动", .require⟩
theorem cases_788e56ce49a4_10 : Cases norm_788e56ce49a4_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　省人民政府应当编制全省无规定动物疫病区建设规划，具体由省人民政府畜牧兽医主管部门组织开展。 -/
def norm_788e56ce49a4_11 : Norm := ⟨"省人民政府", "编制全省无规定动物疫病区建设规划，具体由省人民政府畜牧兽医主管部门组织开展", .require⟩
theorem cases_788e56ce49a4_11 : Cases norm_788e56ce49a4_11 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　饲养动物的单位和个人应当依法履行规定动物疫病的强制免疫义务。 -/
def norm_788e56ce49a4_19 : Norm := ⟨"饲养动物的单位和个人", "依法履行规定动物疫病的强制免疫义务", .require⟩
theorem cases_788e56ce49a4_19 : Cases norm_788e56ce49a4_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县级以上人民政府应当根据上级重大动物疫情应急预案和本地实际情况，制定本行政区域的重大动物疫情应急预案，报上一级人民政府畜牧兽医主管部门备案，并抄送上一级人民政府应急管理部门。 -/
def norm_788e56ce49a4_24 : Norm := ⟨"县级以上人民政府", "根据上级重大动物疫情应急预案和本地实际情况，制定本行政区域的重大动物疫情应急预案，报上一级人民政府畜牧兽医主管部门备案，并抄送上一级人民政府应急管理部门", .require⟩
theorem cases_788e56ce49a4_24 : Cases norm_788e56ce49a4_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　患有人畜共患传染病的人员不得直接从事动物疫病监测、检测、检验检疫、诊疗以及易感染动物的饲养、屠宰、经营、隔离、运输等活动。 -/
def norm_788e56ce49a4_29 : Norm := ⟨"患有人畜共患传染病的人员", "直接从事动物疫病监测、检测、检验检疫、诊疗以及易感染动物的饲养、屠宰、经营、隔离、运输等活动", .forbid⟩
theorem cases_788e56ce49a4_29 : Cases norm_788e56ce49a4_29 .opposed .aligned := prohibition _ _

/- 原文节选　第五十条　动物诊疗机构应当于每年3月底前将上年度的内部管理制度执行、使用兽药、病历、诊疗废弃物及病死动物处理等动物诊疗活动情况向发证机关报告。 -/
def norm_788e56ce49a4_50 : Norm := ⟨"动物诊疗机构", "于每年3月底前将上年度的内部管理制度执行、使用兽药、病历、诊疗废弃物及病死动物处理等动物诊疗活动情况向发证机关报告", .require⟩
theorem cases_788e56ce49a4_50 : Cases norm_788e56ce49a4_50 .aligned .opposed := obligation _ _

/- 原文节选　第六十三条　动物卫生监督机构应当使用国务院农业农村主管部门统一制作的检疫证明和检疫标志。 -/
def norm_788e56ce49a4_63 : Norm := ⟨"动物卫生监督机构", "使用国务院农业农村主管部门统一制作的检疫证明和检疫标志", .require⟩
theorem cases_788e56ce49a4_63 : Cases norm_788e56ce49a4_63 .aligned .opposed := obligation _ _

/- 原文节选　第六十五条　县级以上人民政府应当将动物防疫工作纳入本级国民经济和社会发展规划及年度计划。 -/
def norm_788e56ce49a4_65 : Norm := ⟨"县级以上人民政府", "将动物防疫工作纳入本级国民经济和社会发展规划及年度计划", .require⟩
theorem cases_788e56ce49a4_65 : Cases norm_788e56ce49a4_65 .aligned .opposed := obligation _ _

/- 《吉林省机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301841886bc7c3bfa
-/
/- 原文节选　第九条　县级以上人民政府应当鼓励生产、销售、使用节能环保型和新能源机动车、非道路移动机械。 -/
def norm_d42be48565b9_9 : Norm := ⟨"县级以上人民政府", "鼓励生产、销售、使用节能环保型和新能源机动车、非道路移动机械", .require⟩
theorem cases_d42be48565b9_9 : Cases norm_d42be48565b9_9 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　省人民政府应当根据国家有关规定，确定统一的在用机动车排放检验方法和技术规范，并公布实施。 -/
def norm_d42be48565b9_19 : Norm := ⟨"省人民政府", "根据国家有关规定，确定统一的在用机动车排放检验方法和技术规范，并公布实施", .require⟩
theorem cases_d42be48565b9_19 : Cases norm_d42be48565b9_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　县级以上人民政府应当将机动车和非道路移动机械排放污染防治工作纳入本行政区域环境保护目标责任制，建立污染防治协调机制和联防联控管理机制，加强对污染防治工作落实情况的监督。 -/
def norm_d42be48565b9_28 : Norm := ⟨"县级以上人民政府", "将机动车和非道路移动机械排放污染防治工作纳入本行政区域环境保护目标责任制，建立污染防治协调机制和联防联控管理机制，加强对污染防治工作落实情况的监督", .require⟩
theorem cases_d42be48565b9_28 : Cases norm_d42be48565b9_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　生态环境主管部门应当通过现场检查、网络监控等方式，对机动车排放检验机构检验行为的准确性等进行监督检查，并将监督检查结果向社会公布。 -/
def norm_d42be48565b9_31 : Norm := ⟨"生态环境主管部门", "通过现场检查、网络监控等方式，对机动车排放检验机构检验行为的准确性等进行监督检查，并将监督检查结果向社会公布", .require⟩
theorem cases_d42be48565b9_31 : Cases norm_d42be48565b9_31 .aligned .opposed := obligation _ _

/- 《吉林省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738d85273591c
-/
/- 原文节选　第十条　村民选举委员会成员应当遵守法律、法规和国家政策，倾听村民意见，办事公道，廉洁自律，作风正派，热心为村民服务。 -/
def norm_7844bf58a150_10 : Norm := ⟨"村民选举委员会成员", "遵守法律、法规和国家政策，倾听村民意见，办事公道，廉洁自律，作风正派，热心为村民服务", .require⟩
theorem cases_7844bf58a150_10 : Cases norm_7844bf58a150_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　村民选举委员会应当在正式选举日的三日前张榜公布村民委员会成员候选人名单，并公布选举地点和时间。 -/
def norm_7844bf58a150_22 : Norm := ⟨"村民选举委员会", "在正式选举日的三日前张榜公布村民委员会成员候选人名单，并公布选举地点和时间", .require⟩
theorem cases_7844bf58a150_22 : Cases norm_7844bf58a150_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　村民选举委员会应当组织候选人在指定场所与村民见面，向村民作竞职演讲，介绍履行职责的设想，回答村民提出的问题。 -/
def norm_7844bf58a150_26 : Norm := ⟨"村民选举委员会", "组织候选人在指定场所与村民见面，向村民作竞职演讲，介绍履行职责的设想，回答村民提出的问题", .require⟩
theorem cases_7844bf58a150_26 : Cases norm_7844bf58a150_26 .aligned .opposed := obligation _ _

/- 《吉林省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285660bc15b6
-/
/- 原文节选　第二十条　任何单位和个人不得伪造、涂改、租借、买卖和转让村镇规划选址意见书、确定建设位置通知书等文书。 -/
def norm_19385eb33238_20 : Norm := ⟨"任何单位和个人", "伪造、涂改、租借、买卖和转让村镇规划选址意见书、确定建设位置通知书等文书", .forbid⟩
theorem cases_19385eb33238_20 : Cases norm_19385eb33238_20 .opposed .aligned := prohibition _ _

/- 原文节选　第二十四条　施工单位必须按照设计图纸施工。 -/
def norm_19385eb33238_24 : Norm := ⟨"施工单位", "按照设计图纸施工", .require⟩
theorem cases_19385eb33238_24 : Cases norm_19385eb33238_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　乡（镇）人民政府应当按照档案管理的有关规定，对村镇规划建设管理中形成的具有保存价值的文件、图纸、资料等及时整理归档，并妥善保管。 -/
def norm_19385eb33238_32 : Norm := ⟨"乡（镇）人民政府", "按照档案管理的有关规定，对村镇规划建设管理中形成的具有保存价值的文件、图纸、资料等及时整理归档，并妥善保管", .require⟩
theorem cases_19385eb33238_32 : Cases norm_19385eb33238_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　乡（镇）人民政府和村民委员会应当采取措施，保护村镇的饮用水源。 -/
def norm_19385eb33238_36 : Norm := ⟨"乡（镇）人民政府和村民委员会", "采取措施，保护村镇的饮用水源", .require⟩
theorem cases_19385eb33238_36 : Cases norm_19385eb33238_36 .aligned .opposed := obligation _ _

/- 《吉林省松花江三湖保护区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d51be11420
-/
/- 原文节选　第五条　各级人民政府应当认真宣传贯彻保护自然资源和环境的法律、法规，采取有效措施，制止破坏自然资源的行为，确保保护区内自然资源的安全，防治水土流失和环境污染，改善生态环境，提高保护区的生态效益、社会效益和经济效益。 -/
def norm_bed2be018281_5 : Norm := ⟨"各级人民政府", "认真宣传贯彻保护自然资源和环境的法律、法规，采取有效措施，制止破坏自然资源的行为，确保保护区内自然资源的安全，防治水土流失和环境污染，改善生态环境，提高保护区的生态效益、社会效益和经济效益", .require⟩
theorem cases_bed2be018281_5 : Cases norm_bed2be018281_5 .aligned .opposed := obligation _ _

end LocalLaw.Duty
