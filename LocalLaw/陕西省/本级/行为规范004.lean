import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《陕西省实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fa5e01d017fa6ccfe830636
-/
/- 原文节选　第四条　县级以上人民政府应当按照创新、协调、绿色、开放、共享的发展理念制定促进中小企业发展政策，将促进中小企业发展纳入国民经济和社会发展规划，建立中小企业促进工作协调机制。 -/
def norm_4bdb5d66fb2b_4 : Norm := ⟨"县级以上人民政府", "按照创新、协调、绿色、开放、共享的发展理念制定促进中小企业发展政策，将促进中小企业发展纳入国民经济和社会发展规划，建立中小企业促进工作协调机制", .require⟩
theorem cases_4bdb5d66fb2b_4 : Cases norm_4bdb5d66fb2b_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　县级以上人民政府应当推进中小企业信用制度建设，依托全国信用信息共享平台、国家企业信用信息公示系统，实现中小企业信用信息查询、交流和共享的社会化。 -/
def norm_4bdb5d66fb2b_6 : Norm := ⟨"县级以上人民政府", "推进中小企业信用制度建设，依托全国信用信息共享平台、国家企业信用信息公示系统，实现中小企业信用信息查询、交流和共享的社会化", .require⟩
theorem cases_4bdb5d66fb2b_6 : Cases norm_4bdb5d66fb2b_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级以上人民政府应当根据实际情况安排中小企业发展专项资金，通过贷款贴息、政府购买服务、资助、奖励等方式，重点用于支持中小企业公共服务体系和融资服务体系建设，引导和促进中小企业创业创新、技术改造、转型升级、开拓市场等。 -/
def norm_4bdb5d66fb2b_7 : Norm := ⟨"县级以上人民政府", "根据实际情况安排中小企业发展专项资金，通过贷款贴息、政府购买服务、资助、奖励等方式，重点用于支持中小企业公共服务体系和融资服务体系建设，引导和促进中小企业创业创新、技术改造、转型升级、开拓市场等", .require⟩
theorem cases_4bdb5d66fb2b_7 : Cases norm_4bdb5d66fb2b_7 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　金融机构应当根据国家金融政策，调整信贷结构，创新信贷方式，开发适合中小企业需求特点的金融产品，完善中小企业信用等级评估和授信制度，为中小企业提供信贷、结算、财务咨询、投资管理等方面的服务，改善中小企业的融资环境。 -/
def norm_4bdb5d66fb2b_13 : Norm := ⟨"金融机构", "根据国家金融政策，调整信贷结构，创新信贷方式，开发适合中小企业需求特点的金融产品，完善中小企业信用等级评估和授信制度，为中小企业提供信贷、结算、财务咨询、投资管理等方面的服务，改善中小企业的融资环境", .require⟩
theorem cases_4bdb5d66fb2b_13 : Cases norm_4bdb5d66fb2b_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级以上有关部门应当对涉及中小企业融资的担保、保险、评估、公证等事项进行规范，减少融资过程中的附加费用，降低融资成本。 -/
def norm_4bdb5d66fb2b_15 : Norm := ⟨"县级以上有关部门", "对涉及中小企业融资的担保、保险、评估、公证等事项进行规范，减少融资过程中的附加费用，降低融资成本", .require⟩
theorem cases_4bdb5d66fb2b_15 : Cases norm_4bdb5d66fb2b_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级以上人民政府应当支持中小企业通过发行企业债券、公司债券、非金融企业债券等法律、法规允许的方式直接融资。 -/
def norm_4bdb5d66fb2b_16 : Norm := ⟨"县级以上人民政府", "支持中小企业通过发行企业债券、公司债券、非金融企业债券等法律、法规允许的方式直接融资", .require⟩
theorem cases_4bdb5d66fb2b_16 : Cases norm_4bdb5d66fb2b_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　省负责中小企业促进工作综合管理的部门应当会同财政部门、金融监督管理部门建立信贷风险补偿和信贷奖励机制，鼓励和引导金融机构加大对中小企业的信贷支持。 -/
def norm_4bdb5d66fb2b_20 : Norm := ⟨"省负责中小企业促进工作综合管理的部门", "会同财政部门、金融监督管理部门建立信贷风险补偿和信贷奖励机制，鼓励和引导金融机构加大对中小企业的信贷支持", .require⟩
theorem cases_4bdb5d66fb2b_20 : Cases norm_4bdb5d66fb2b_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县级以上人民政府应当根据中小企业发展的需要，在国土空间规划中安排必要的用地和设施，支持创办中小企业。 -/
def norm_4bdb5d66fb2b_22 : Norm := ⟨"县级以上人民政府", "根据中小企业发展的需要，在国土空间规划中安排必要的用地和设施，支持创办中小企业", .require⟩
theorem cases_4bdb5d66fb2b_22 : Cases norm_4bdb5d66fb2b_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级以上人民政府及其有关部门应当支持建设和创办小型微型企业创业创新基地、孵化基地、原创品牌培育基地、众创空间等创业载体，为创业者提供经营场地和服务，促进科技成果转化，实现企业技术、产品升级。 -/
def norm_4bdb5d66fb2b_23 : Norm := ⟨"县级以上人民政府及其有关部门", "支持建设和创办小型微型企业创业创新基地、孵化基地、原创品牌培育基地、众创空间等创业载体，为创业者提供经营场地和服务，促进科技成果转化，实现企业技术、产品升级", .require⟩
theorem cases_4bdb5d66fb2b_23 : Cases norm_4bdb5d66fb2b_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县级以上人力资源和社会保障等部门应当加强创业指导，为创业人员提供政策咨询、创业培训等服务。 -/
def norm_4bdb5d66fb2b_24 : Norm := ⟨"县级以上人力资源和社会保障等部门", "加强创业指导，为创业人员提供政策咨询、创业培训等服务", .require⟩
theorem cases_4bdb5d66fb2b_24 : Cases norm_4bdb5d66fb2b_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　县级以上负责中小企业促进工作综合管理的部门应当会同有关部门定期组织中小企业创新推介活动，向创业投资机构、金融机构和融资担保机构推介中小企业自主知识产权项目、产学研合作项目、科技成果产业化项目等。 -/
def norm_4bdb5d66fb2b_36 : Norm := ⟨"县级以上负责中小企业促进工作综合管理的部门", "会同有关部门定期组织中小企业创新推介活动，向创业投资机构、金融机构和融资担保机构推介中小企业自主知识产权项目、产学研合作项目、科技成果产业化项目等", .require⟩
theorem cases_4bdb5d66fb2b_36 : Cases norm_4bdb5d66fb2b_36 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　县级以上人民政府有关部门应当严格执行全国统一的市场准入负面清单制度，实行统一的市场准入、市场监管和公平竞争审查制度，保护中小企业依法平等参与市场竞争。 -/
def norm_4bdb5d66fb2b_41 : Norm := ⟨"县级以上人民政府有关部门", "严格执行全国统一的市场准入负面清单制度，实行统一的市场准入、市场监管和公平竞争审查制度，保护中小企业依法平等参与市场竞争", .require⟩
theorem cases_4bdb5d66fb2b_41 : Cases norm_4bdb5d66fb2b_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　县级以上负责中小企业促进工作综合管理的部门应当会同发展改革、财政、国资监管、科技、商务等部门组织开展大型企业和中小企业之间的项目、技术、供需等交流活动，构建大型企业与中小企业协同创新、共享资源、融合发展的产业生态，促进中小企业的产品和服务进入大型企业的产业链或者采购系统。 -/
def norm_4bdb5d66fb2b_42 : Norm := ⟨"县级以上负责中小企业促进工作综合管理的部门", "会同发展改革、财政、国资监管、科技、商务等部门组织开展大型企业和中小企业之间的项目、技术、供需等交流活动，构建大型企业与中小企业协同创新、共享资源、融合发展的产业生态，促进中小企业的产品和服务进入大型企业的产业链或者采购系统", .require⟩
theorem cases_4bdb5d66fb2b_42 : Cases norm_4bdb5d66fb2b_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　县级以上人民政府及其有关部门应当为中小企业搭建展示、交易、交流、合作平台，帮助中小企业建立供需对接渠道，提高市场开拓能力。 -/
def norm_4bdb5d66fb2b_45 : Norm := ⟨"县级以上人民政府及其有关部门", "为中小企业搭建展示、交易、交流、合作平台，帮助中小企业建立供需对接渠道，提高市场开拓能力", .require⟩
theorem cases_4bdb5d66fb2b_45 : Cases norm_4bdb5d66fb2b_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　县级以上人民政府及其有关部门应当及时向社会公布涉企政策及其配套规定。 -/
def norm_4bdb5d66fb2b_46 : Norm := ⟨"县级以上人民政府及其有关部门", "及时向社会公布涉企政策及其配套规定", .require⟩
theorem cases_4bdb5d66fb2b_46 : Cases norm_4bdb5d66fb2b_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　县级以上人民政府及其有关部门应当引导和支持社会化服务机构的发展，采取资助、购买服务、奖励等方式，支持各类服务机构为中小企业提供知识产权保护、人才引进、财会税务、产权交易、技术支持、投资融资、创业培训与辅导、管理咨询、信息咨询、信用服务、市场营销、项目开发、对外合作、展览展销、法律咨询等服务。 -/
def norm_4bdb5d66fb2b_48 : Norm := ⟨"县级以上人民政府及其有关部门", "引导和支持社会化服务机构的发展，采取资助、购买服务、奖励等方式，支持各类服务机构为中小企业提供知识产权保护、人才引进、财会税务、产权交易、技术支持、投资融资、创业培训与辅导、管理咨询、信息咨询、信用服务、市场营销、项目开发、对外合作、展览展销、法律咨询等服务", .require⟩
theorem cases_4bdb5d66fb2b_48 : Cases norm_4bdb5d66fb2b_48 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　县级以上人民政府及其有关部门应当引导和支持科研机构、高等学校面向中小企业提供生产技术、经营管理等服务。 -/
def norm_4bdb5d66fb2b_50 : Norm := ⟨"县级以上人民政府及其有关部门", "引导和支持科研机构、高等学校面向中小企业提供生产技术、经营管理等服务", .require⟩
theorem cases_4bdb5d66fb2b_50 : Cases norm_4bdb5d66fb2b_50 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　县级以上人民政府及其有关部门应当制定扶持政策，为中小企业就业人员提供人才档案、户籍管理、住房、人才落户、职称评定、子女入学、社会保障等方面的支持。 -/
def norm_4bdb5d66fb2b_51 : Norm := ⟨"县级以上人民政府及其有关部门", "制定扶持政策，为中小企业就业人员提供人才档案、户籍管理、住房、人才落户、职称评定、子女入学、社会保障等方面的支持", .require⟩
theorem cases_4bdb5d66fb2b_51 : Cases norm_4bdb5d66fb2b_51 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　县级以上人民政府应当建立健全中小企业帮扶纾困和风险应对机制。 -/
def norm_4bdb5d66fb2b_55 : Norm := ⟨"县级以上人民政府", "建立健全中小企业帮扶纾困和风险应对机制", .require⟩
theorem cases_4bdb5d66fb2b_55 : Cases norm_4bdb5d66fb2b_55 .aligned .opposed := obligation _ _

/- 《陕西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841eb74016e
-/
/- 原文节选　第六条　县级以上人民政府和同级军事机关应当确定本行政区域内重点防护的经济目标。 -/
def norm_b125842349c3_6 : Norm := ⟨"县级以上人民政府和同级军事机关", "确定本行政区域内重点防护的经济目标", .require⟩
theorem cases_b125842349c3_6 : Cases norm_b125842349c3_6 .aligned .opposed := obligation _ _

/- 《陕西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e54a8366a3c09
-/
/- 原文节选　第四条　县级以上人民政府应当健全农村土地承包经营权信息应用平台，完善省、市、县、乡、村五级数据采集、传输、共享和隐私保护机制，提升农村土地承包经营数字化管理水平。 -/
def norm_f9e96bf302b1_4 : Norm := ⟨"县级以上人民政府", "健全农村土地承包经营权信息应用平台，完善省、市、县、乡、村五级数据采集、传输、共享和隐私保护机制，提升农村土地承包经营数字化管理水平", .require⟩
theorem cases_f9e96bf302b1_4 : Cases norm_f9e96bf302b1_4 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级以上人民政府及其有关行政主管部门应当推动建立土地经营权流转市场或者农村产权交易市场，加强业务指导，督促其建立健全运行规则，规范开展土地经营权流转政策咨询、信息发布、合同签订、交易鉴证、权益评估、融资担保、档案管理等服务。 -/
def norm_f9e96bf302b1_21 : Norm := ⟨"县级以上人民政府及其有关行政主管部门", "推动建立土地经营权流转市场或者农村产权交易市场，加强业务指导，督促其建立健全运行规则，规范开展土地经营权流转政策咨询、信息发布、合同签订、交易鉴证、权益评估、融资担保、档案管理等服务", .require⟩
theorem cases_f9e96bf302b1_21 : Cases norm_f9e96bf302b1_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　省农村土地承包主管部门应当按照国家和本省有关规定将工商企业等社会资本在土地经营中的失信行为纳入公共信用信息共享平台，依法对严重失信主体实施惩戒措施。 -/
def norm_f9e96bf302b1_24 : Norm := ⟨"省农村土地承包主管部门", "按照国家和本省有关规定将工商企业等社会资本在土地经营中的失信行为纳入公共信用信息共享平台，依法对严重失信主体实施惩戒措施", .require⟩
theorem cases_f9e96bf302b1_24 : Cases norm_f9e96bf302b1_24 .aligned .opposed := obligation _ _

/- 《陕西省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a2a619747bc
-/
/- 原文节选　第十条　省农业农村行政主管部门应当根据国家和省人民政府确定的强制免疫动物疫病病种和区域，制定并组织实施本省动物疫病强制免疫计划。 -/
def norm_ea4629deffd2_10 : Norm := ⟨"省农业农村行政主管部门", "根据国家和省人民政府确定的强制免疫动物疫病病种和区域，制定并组织实施本省动物疫病强制免疫计划", .require⟩
theorem cases_ea4629deffd2_10 : Cases norm_ea4629deffd2_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　饲养动物的单位和个人应当依法履行动物疫病强制免疫义务。 -/
def norm_ea4629deffd2_11 : Norm := ⟨"饲养动物的单位和个人", "依法履行动物疫病强制免疫义务", .require⟩
theorem cases_ea4629deffd2_11 : Cases norm_ea4629deffd2_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　省农业农村行政主管部门应当根据国家动物疫病监测计划，制定本省动物疫病监测计划。 -/
def norm_ea4629deffd2_13 : Norm := ⟨"省农业农村行政主管部门", "根据国家动物疫病监测计划，制定本省动物疫病监测计划", .require⟩
theorem cases_ea4629deffd2_13 : Cases norm_ea4629deffd2_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级以上人民政府及其农业农村行政主管部门应当建立区域防控、无规定动物疫病区、生物安全隔离区、动物疫病净化场等动物疫病分区管理制度，鼓励支持无规定动物疫病区和动物饲养场无规定动物疫病生物安全隔离区建设。 -/
def norm_ea4629deffd2_15 : Norm := ⟨"县级以上人民政府及其农业农村行政主管部门", "建立区域防控、无规定动物疫病区、生物安全隔离区、动物疫病净化场等动物疫病分区管理制度，鼓励支持无规定动物疫病区和动物饲养场无规定动物疫病生物安全隔离区建设", .require⟩
theorem cases_ea4629deffd2_15 : Cases norm_ea4629deffd2_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　饲养犬只的单位和个人应当按照犬只狂犬病免疫程序，定期到动物诊疗机构或者免疫接种点对犬只接种狂犬病疫苗，凭免疫证明向所在地养犬登记机关申请登记。 -/
def norm_ea4629deffd2_21 : Norm := ⟨"饲养犬只的单位和个人", "按照犬只狂犬病免疫程序，定期到动物诊疗机构或者免疫接种点对犬只接种狂犬病疫苗，凭免疫证明向所在地养犬登记机关申请登记", .require⟩
theorem cases_ea4629deffd2_21 : Cases norm_ea4629deffd2_21 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　省人民政府应当制定动物、动物产品集中无害化处理场所建设规划，建立政府主导、市场运作的无害化处理机制。 -/
def norm_ea4629deffd2_33 : Norm := ⟨"省人民政府", "制定动物、动物产品集中无害化处理场所建设规划，建立政府主导、市场运作的无害化处理机制", .require⟩
theorem cases_ea4629deffd2_33 : Cases norm_ea4629deffd2_33 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　县级以上农业农村行政主管部门应当按照国家有关规定加强官方兽医、乡村兽医业务知识、法律法规等培训，每年至少组织开展一次官方兽医培训，每两年至少开展一次乡村兽医培训。 -/
def norm_ea4629deffd2_41 : Norm := ⟨"县级以上农业农村行政主管部门", "按照国家有关规定加强官方兽医、乡村兽医业务知识、法律法规等培训，每年至少组织开展一次官方兽医培训，每两年至少开展一次乡村兽医培训", .require⟩
theorem cases_ea4629deffd2_41 : Cases norm_ea4629deffd2_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　县级以上人民政府应当将动物疫病的预防、控制、净化、消灭，动物、动物产品的检疫和病死动物的无害化处理以及监督管理所需经费纳入本级财政预算，并按照国家和本省有关规定储备动物疫情应急处置所需的疫苗、药品、设施设备和防护用品等防疫物资，保障动物防疫检疫工作需要。 -/
def norm_ea4629deffd2_45 : Norm := ⟨"县级以上人民政府", "将动物疫病的预防、控制、净化、消灭，动物、动物产品的检疫和病死动物的无害化处理以及监督管理所需经费纳入本级财政预算，并按照国家和本省有关规定储备动物疫情应急处置所需的疫苗、药品、设施设备和防护用品等防疫物资，保障动物防疫检疫工作需要", .require⟩
theorem cases_ea4629deffd2_45 : Cases norm_ea4629deffd2_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　县级人民政府应当为动物卫生监督机构配备与动物、动物产品检疫工作相适应的官方兽医。 -/
def norm_ea4629deffd2_46 : Norm := ⟨"县级人民政府", "为动物卫生监督机构配备与动物、动物产品检疫工作相适应的官方兽医", .require⟩
theorem cases_ea4629deffd2_46 : Cases norm_ea4629deffd2_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　省农业农村行政主管部门应当建立完善本省动物卫生监督管理平台，加强动物防疫信息化、数字化建设。 -/
def norm_ea4629deffd2_48 : Norm := ⟨"省农业农村行政主管部门", "建立完善本省动物卫生监督管理平台，加强动物防疫信息化、数字化建设", .require⟩
theorem cases_ea4629deffd2_48 : Cases norm_ea4629deffd2_48 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　县级以上人民政府应当对病死动物无害化处理给予补助。 -/
def norm_ea4629deffd2_51 : Norm := ⟨"县级以上人民政府", "对病死动物无害化处理给予补助", .require⟩
theorem cases_ea4629deffd2_51 : Cases norm_ea4629deffd2_51 .aligned .opposed := obligation _ _

/- 《陕西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a105a8842346
-/
/- 原文节选　第十一条　常务委员会应当向本级人民代表大会报告行使监督职权的情况，接受监督。 -/
def norm_221747cf4789_11 : Norm := ⟨"常务委员会", "向本级人民代表大会报告行使监督职权的情况，接受监督", .require⟩
theorem cases_221747cf4789_11 : Cases norm_221747cf4789_11 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级以上人民政府应当在每年六月至九月期间，向本级人民代表大会常务委员会报告本年度上一阶段国民经济和社会发展计划、预算的执行情况。 -/
def norm_221747cf4789_18 : Norm := ⟨"县级以上人民政府", "在每年六月至九月期间，向本级人民代表大会常务委员会报告本年度上一阶段国民经济和社会发展计划、预算的执行情况", .require⟩
theorem cases_221747cf4789_18 : Cases norm_221747cf4789_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　常务委员会应当按照全国人民代表大会常务委员会有关决定、《陕西省各级人民代表大会常务委员会国有资产管理情况监督条例》对国有资产管理情况进行监督，建立健全国有资产管理情况报告制度。 -/
def norm_221747cf4789_24 : Norm := ⟨"常务委员会", "按照全国人民代表大会常务委员会有关决定、《陕西省各级人民代表大会常务委员会国有资产管理情况监督条例》对国有资产管理情况进行监督，建立健全国有资产管理情况报告制度", .require⟩
theorem cases_221747cf4789_24 : Cases norm_221747cf4789_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　常务委员会应当对政府债务进行监督，建立健全政府债务管理情况报告制度。 -/
def norm_221747cf4789_25 : Norm := ⟨"常务委员会", "对政府债务进行监督，建立健全政府债务管理情况报告制度", .require⟩
theorem cases_221747cf4789_25 : Cases norm_221747cf4789_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　常务委员会应当对金融工作进行监督，建立健全金融工作情况报告制度。 -/
def norm_221747cf4789_26 : Norm := ⟨"常务委员会", "对金融工作进行监督，建立健全金融工作情况报告制度", .require⟩
theorem cases_221747cf4789_26 : Cases norm_221747cf4789_26 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　常务委员会应当每年听取和审议法制工作委员会作的备案审查工作情况报告。 -/
def norm_221747cf4789_42 : Norm := ⟨"常务委员会", "每年听取和审议法制工作委员会作的备案审查工作情况报告", .require⟩
theorem cases_221747cf4789_42 : Cases norm_221747cf4789_42 .aligned .opposed := obligation _ _

/- 原文节选　第五十四条　调查委员会应当在调查结束后向常务委员会提出调查报告。 -/
def norm_221747cf4789_54 : Norm := ⟨"调查委员会", "在调查结束后向常务委员会提出调查报告", .require⟩
theorem cases_221747cf4789_54 : Cases norm_221747cf4789_54 .aligned .opposed := obligation _ _

/- 《陕西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b0c6afd3ab6
-/
/- 原文节选　第三条　各级人民政府应当贯彻十分珍惜、合理利用土地和切实保护耕地的基本国策，落实土地用途管制制度，科学规划，严格管理，对耕地实行特殊保护，推动土地节约集约利用，制止非法占用土地和破坏土地资源的行为。 -/
def norm_1882bff3fd14_3 : Norm := ⟨"各级人民政府", "贯彻十分珍惜、合理利用土地和切实保护耕地的基本国策，落实土地用途管制制度，科学规划，严格管理，对耕地实行特殊保护，推动土地节约集约利用，制止非法占用土地和破坏土地资源的行为", .require⟩
theorem cases_1882bff3fd14_3 : Cases norm_1882bff3fd14_3 .aligned .opposed := obligation _ _

/- 原文节选　第五条　各级人民政府应当配合国家土地督察工作，支持自然资源督察机构依法履行职责。 -/
def norm_1882bff3fd14_5 : Norm := ⟨"各级人民政府", "配合国家土地督察工作，支持自然资源督察机构依法履行职责", .require⟩
theorem cases_1882bff3fd14_5 : Cases norm_1882bff3fd14_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级以上人民政府应当组织编制本行政区域的国土空间总体规划，经本级人民代表大会常务委员会审议后，按照法定程序报批。 -/
def norm_1882bff3fd14_7 : Norm := ⟨"县级以上人民政府", "组织编制本行政区域的国土空间总体规划，经本级人民代表大会常务委员会审议后，按照法定程序报批", .require⟩
theorem cases_1882bff3fd14_7 : Cases norm_1882bff3fd14_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县级以上自然资源行政主管部门应当会同发展改革行政主管部门制定本级国土空间专项规划的编制目录,报本级人民政府批准实施。 -/
def norm_1882bff3fd14_9 : Norm := ⟨"县级以上自然资源行政主管部门", "会同发展改革行政主管部门制定本级国土空间专项规划的编制目录,报本级人民政府批准实施", .require⟩
theorem cases_1882bff3fd14_9 : Cases norm_1882bff3fd14_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　各级人民政府应当加强对土地利用年度计划实施的管理，实行建设用地总量控制，统筹安排建设项目用地。 -/
def norm_1882bff3fd14_12 : Norm := ⟨"各级人民政府", "加强对土地利用年度计划实施的管理，实行建设用地总量控制，统筹安排建设项目用地", .require⟩
theorem cases_1882bff3fd14_12 : Cases norm_1882bff3fd14_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　县级以上自然资源行政主管部门应当加强土地管理数字化建设，依托国家统一国土空间基础信息平台，实行土地管理全流程信息化管理，对土地利用状况进行动态监测，与发展改革、住房和城乡建设等有关部门建立土地管理信息共享机制，实现数据共享和业务协同。 -/
def norm_1882bff3fd14_14 : Norm := ⟨"县级以上自然资源行政主管部门", "加强土地管理数字化建设，依托国家统一国土空间基础信息平台，实行土地管理全流程信息化管理，对土地利用状况进行动态监测，与发展改革、住房和城乡建设等有关部门建立土地管理信息共享机制，实现数据共享和业务协同", .require⟩
theorem cases_1882bff3fd14_14 : Cases norm_1882bff3fd14_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　各级人民政府应当采取综合措施，有计划地改造中低产田，维护排灌工程设施，预防和治理耕地土壤流失、污染，防止土地荒漠化、盐渍化。 -/
def norm_1882bff3fd14_20 : Norm := ⟨"各级人民政府", "采取综合措施，有计划地改造中低产田，维护排灌工程设施，预防和治理耕地土壤流失、污染，防止土地荒漠化、盐渍化", .require⟩
theorem cases_1882bff3fd14_20 : Cases norm_1882bff3fd14_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级以上自然资源行政主管部门应当加强对耕地耕作层剥离工作的管理和指导。 -/
def norm_1882bff3fd14_21 : Norm := ⟨"县级以上自然资源行政主管部门", "加强对耕地耕作层剥离工作的管理和指导", .require⟩
theorem cases_1882bff3fd14_21 : Cases norm_1882bff3fd14_21 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　县级以上自然资源行政主管部门应当将本级人民政府确定的年度建设用地供应总量、结构、时序、地块、用途等在政府网站上向社会公布，供社会公众查阅。 -/
def norm_1882bff3fd14_43 : Norm := ⟨"县级以上自然资源行政主管部门", "将本级人民政府确定的年度建设用地供应总量、结构、时序、地块、用途等在政府网站上向社会公布，供社会公众查阅", .require⟩
theorem cases_1882bff3fd14_43 : Cases norm_1882bff3fd14_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　省自然资源行政主管部门应当建立全省统一的建设用地使用权交易管理平台，实现国有和集体建设用地使用权交易信息发布、数据汇集、统计分析、信用管理等功能，加强建设用地使用权交易、税费缴纳、登记等业务协同，为交易各方提供便捷服务。 -/
def norm_1882bff3fd14_44 : Norm := ⟨"省自然资源行政主管部门", "建立全省统一的建设用地使用权交易管理平台，实现国有和集体建设用地使用权交易信息发布、数据汇集、统计分析、信用管理等功能，加强建设用地使用权交易、税费缴纳、登记等业务协同，为交易各方提供便捷服务", .require⟩
theorem cases_1882bff3fd14_44 : Cases norm_1882bff3fd14_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　县级以上人民政府应当统筹新增和存量建设用地使用，保障小微企业用地，优先支持通过工业用地整治改造、城乡低效用地再开发等方式建设小微企业产业园，促进小微企业集聚发展和转型提升。 -/
def norm_1882bff3fd14_47 : Norm := ⟨"县级以上人民政府", "统筹新增和存量建设用地使用，保障小微企业用地，优先支持通过工业用地整治改造、城乡低效用地再开发等方式建设小微企业产业园，促进小微企业集聚发展和转型提升", .require⟩
theorem cases_1882bff3fd14_47 : Cases norm_1882bff3fd14_47 .aligned .opposed := obligation _ _

/- 原文节选　第六十一条　县级以上自然资源行政主管部门应当加强土地执法监督检查队伍建设，强化监督检查人员培训，提高执法能力，规范执法行为。 -/
def norm_1882bff3fd14_61 : Norm := ⟨"县级以上自然资源行政主管部门", "加强土地执法监督检查队伍建设，强化监督检查人员培训，提高执法能力，规范执法行为", .require⟩
theorem cases_1882bff3fd14_61 : Cases norm_1882bff3fd14_61 .aligned .opposed := obligation _ _

/- 《陕西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019afd2238d66f74
-/
/- 原文节选　第十一条　县级以上人民政府应当加强男女平等和妇女权益保障工作数字化建设，推动保障妇女合法权益工作中数字化场景应用。 -/
def norm_14f4b20b85f3_11 : Norm := ⟨"县级以上人民政府", "加强男女平等和妇女权益保障工作数字化建设，推动保障妇女合法权益工作中数字化场景应用", .require⟩
theorem cases_14f4b20b85f3_11 : Cases norm_14f4b20b85f3_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级以上人民政府和有关部门应当加强对网络信息内容和服务的监督管理，保障妇女在网络空间的合法权益。 -/
def norm_14f4b20b85f3_12 : Norm := ⟨"县级以上人民政府和有关部门", "加强对网络信息内容和服务的监督管理，保障妇女在网络空间的合法权益", .require⟩
theorem cases_14f4b20b85f3_12 : Cases norm_14f4b20b85f3_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　学校应当根据女学生的年龄阶段，进行男女平等、生理卫生、心理健康和自我保护教育，在教育、管理、设施等方面采取措施，提高其自我保护意识和能力。 -/
def norm_14f4b20b85f3_20 : Norm := ⟨"学校", "根据女学生的年龄阶段，进行男女平等、生理卫生、心理健康和自我保护教育，在教育、管理、设施等方面采取措施，提高其自我保护意识和能力", .require⟩
theorem cases_14f4b20b85f3_20 : Cases norm_14f4b20b85f3_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级以上人民政府应当设立妇幼保健机构，建立健全妇女全生命周期健康服务体系，逐步健全妇女疾病普查制度，开展妇女乳腺癌、宫颈癌等常见病、多发病的预防、筛查、诊断、治疗和康复。 -/
def norm_14f4b20b85f3_21 : Norm := ⟨"县级以上人民政府", "设立妇幼保健机构，建立健全妇女全生命周期健康服务体系，逐步健全妇女疾病普查制度，开展妇女乳腺癌、宫颈癌等常见病、多发病的预防、筛查、诊断、治疗和康复", .require⟩
theorem cases_14f4b20b85f3_21 : Cases norm_14f4b20b85f3_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　各级人民政府和有关部门应当采取有效措施，组织和支持妇女接受职业教育和实用技术培训，并为妇女及其家庭提供家庭教育指导和服务。 -/
def norm_14f4b20b85f3_25 : Norm := ⟨"各级人民政府和有关部门", "采取有效措施，组织和支持妇女接受职业教育和实用技术培训，并为妇女及其家庭提供家庭教育指导和服务", .require⟩
theorem cases_14f4b20b85f3_25 : Cases norm_14f4b20b85f3_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　县级以上人民政府应当采取措施支持女性人才成长，注重女性人才的培养、引进、评价激励、成长发展和服务保障。 -/
def norm_14f4b20b85f3_26 : Norm := ⟨"县级以上人民政府", "采取措施支持女性人才成长，注重女性人才的培养、引进、评价激励、成长发展和服务保障", .require⟩
theorem cases_14f4b20b85f3_26 : Cases norm_14f4b20b85f3_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　各级人民政府和有关部门应当完善就业保障政策措施，防止和纠正就业性别歧视，为妇女创造公平的就业创业环境，为就业困难的妇女提供必要的扶持和援助。 -/
def norm_14f4b20b85f3_27 : Norm := ⟨"各级人民政府和有关部门", "完善就业保障政策措施，防止和纠正就业性别歧视，为妇女创造公平的就业创业环境，为就业困难的妇女提供必要的扶持和援助", .require⟩
theorem cases_14f4b20b85f3_27 : Cases norm_14f4b20b85f3_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县级以上人民政府应当建立健全危重孕产妇救治体系，完善救治协调机制，提升危重孕产妇救治能力。 -/
def norm_14f4b20b85f3_30 : Norm := ⟨"县级以上人民政府", "建立健全危重孕产妇救治体系，完善救治协调机制，提升危重孕产妇救治能力", .require⟩
theorem cases_14f4b20b85f3_30 : Cases norm_14f4b20b85f3_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　各级人民政府应当落实与生育相关的保障措施，完善生育支持政策和激励机制。 -/
def norm_14f4b20b85f3_31 : Norm := ⟨"各级人民政府", "落实与生育相关的保障措施，完善生育支持政策和激励机制", .require⟩
theorem cases_14f4b20b85f3_31 : Cases norm_14f4b20b85f3_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　人力资源社会保障部门应当将招聘、录取、晋职、晋级、评聘专业技术职称和职务、培训、辞退等过程中的性别歧视行为纳入劳动保障监察范围。 -/
def norm_14f4b20b85f3_33 : Norm := ⟨"人力资源社会保障部门", "将招聘、录取、晋职、晋级、评聘专业技术职称和职务、培训、辞退等过程中的性别歧视行为纳入劳动保障监察范围", .require⟩
theorem cases_14f4b20b85f3_33 : Cases norm_14f4b20b85f3_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　各级人民政府和有关部门应当建立健全婚姻家庭纠纷预防化解工作机制，加强婚姻家庭纠纷的源头预防和化解。 -/
def norm_14f4b20b85f3_38 : Norm := ⟨"各级人民政府和有关部门", "建立健全婚姻家庭纠纷预防化解工作机制，加强婚姻家庭纠纷的源头预防和化解", .require⟩
theorem cases_14f4b20b85f3_38 : Cases norm_14f4b20b85f3_38 .aligned .opposed := obligation _ _

/- 《陕西省实施《中华人民共和国家庭教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194e49fb0473dbf
-/
/- 原文节选　第四条　县级以上人民政府应当将家庭教育事业纳入国民经济和社会发展规划，制定家庭教育工作专项规划，构建覆盖城乡的家庭教育指导服务体系，将家庭教育指导服务纳入城乡公共服务体系和政府购买服务目录，将家庭教育工作经费列入本级财政预算。 -/
def norm_46d9e6c60d7d_4 : Norm := ⟨"县级以上人民政府", "将家庭教育事业纳入国民经济和社会发展规划，制定家庭教育工作专项规划，构建覆盖城乡的家庭教育指导服务体系，将家庭教育指导服务纳入城乡公共服务体系和政府购买服务目录，将家庭教育工作经费列入本级财政预算", .require⟩
theorem cases_46d9e6c60d7d_4 : Cases norm_46d9e6c60d7d_4 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　省人民政府应当组织教育行政、妇女联合会等部门和单位推进家庭教育信息化共享服务平台建设，通过开设公益性网上家长学校等方式，向家庭免费提供针对不同年龄段未成年人的家庭教育指导课程和资料，普及家庭教育知识，提供线上家庭教育指导服务。 -/
def norm_46d9e6c60d7d_18 : Norm := ⟨"省人民政府", "组织教育行政、妇女联合会等部门和单位推进家庭教育信息化共享服务平台建设，通过开设公益性网上家长学校等方式，向家庭免费提供针对不同年龄段未成年人的家庭教育指导课程和资料，普及家庭教育知识，提供线上家庭教育指导服务", .require⟩
theorem cases_46d9e6c60d7d_18 : Cases norm_46d9e6c60d7d_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　教育行政部门应当引导和支持中小学校、幼儿园将家庭教育指导服务纳入工作计划和教师业务培训，建立家长学校，根据不同年龄段未成年人的特点和家庭需求，定期对未成年人的父母或者其他监护人组织开展家庭教育指导服务和实践活动。 -/
def norm_46d9e6c60d7d_21 : Norm := ⟨"教育行政部门", "引导和支持中小学校、幼儿园将家庭教育指导服务纳入工作计划和教师业务培训，建立家长学校，根据不同年龄段未成年人的特点和家庭需求，定期对未成年人的父母或者其他监护人组织开展家庭教育指导服务和实践活动", .require⟩
theorem cases_46d9e6c60d7d_21 : Cases norm_46d9e6c60d7d_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县级以上人民政府及有关部门应当加强对本行政区域内托管机构的监管，落实托管机构管理责任。 -/
def norm_46d9e6c60d7d_22 : Norm := ⟨"县级以上人民政府及有关部门", "加强对本行政区域内托管机构的监管，落实托管机构管理责任", .require⟩
theorem cases_46d9e6c60d7d_22 : Cases norm_46d9e6c60d7d_22 .aligned .opposed := obligation _ _

/- 《陕西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975e8d591e7271
-/
/- 原文节选　第十七条　基层工会委员会应当每年至少组织召开一次会员大会或者会员代表大会，审议和批准基层工会委员会、经费审查委员会的工作报告、经费收支预算决算情况报告，选举、补选或者罢免基层工会委员会和经费审查委员会组成人员、会员代表，讨论决定基层工会工作其他重大事项。 -/
def norm_1e5dcf0eaa52_17 : Norm := ⟨"基层工会委员会", "每年至少组织召开一次会员大会或者会员代表大会，审议和批准基层工会委员会、经费审查委员会的工作报告、经费收支预算决算情况报告，选举、补选或者罢免基层工会委员会和经费审查委员会组成人员、会员代表，讨论决定基层工会工作其他重大事项", .require⟩
theorem cases_1e5dcf0eaa52_17 : Cases norm_1e5dcf0eaa52_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县级以上人力资源社会保障部门应当会同同级工会和企业方面代表，建立劳动关系三方协商机制，定期召开协商会议，就劳动法律法规的执行、政策的制定和调整、劳动标准的确定以及集体劳动争议等进行研究、分析，协商解决涉及劳动关系的各项重大问题。 -/
def norm_1e5dcf0eaa52_22 : Norm := ⟨"县级以上人力资源社会保障部门", "会同同级工会和企业方面代表，建立劳动关系三方协商机制，定期召开协商会议，就劳动法律法规的执行、政策的制定和调整、劳动标准的确定以及集体劳动争议等进行研究、分析，协商解决涉及劳动关系的各项重大问题", .require⟩
theorem cases_1e5dcf0eaa52_22 : Cases norm_1e5dcf0eaa52_22 .aligned .opposed := obligation _ _

/- 《陕西省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844caa00435
-/
/- 原文节选　第五条　县级以上人民政府应当重视和加强归侨、侨眷合法权益保护工作，将侨务工作经费纳入同级财政预算。 -/
def norm_00cac4a9806e_5 : Norm := ⟨"县级以上人民政府", "重视和加强归侨、侨眷合法权益保护工作，将侨务工作经费纳入同级财政预算", .require⟩
theorem cases_00cac4a9806e_5 : Cases norm_00cac4a9806e_5 .aligned .opposed := obligation _ _

/- 原文节选　第九条　各级人民政府应当根据当地实际情况，依法制定和落实优惠政策，鼓励和支持归侨、侨眷自主创业，引进资金、技术和人才。 -/
def norm_00cac4a9806e_9 : Norm := ⟨"各级人民政府", "根据当地实际情况，依法制定和落实优惠政策，鼓励和支持归侨、侨眷自主创业，引进资金、技术和人才", .require⟩
theorem cases_00cac4a9806e_9 : Cases norm_00cac4a9806e_9 .aligned .opposed := obligation _ _

/- 《陕西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171295dfc6e3abe
-/
/- 原文节选　第四条　县级以上人民政府应当将慈善事业发展作为社会保障体系建设和精神文明建设的重要内容，纳入国民经济和社会发展规划。 -/
def norm_ede803ddb212_4 : Norm := ⟨"县级以上人民政府", "将慈善事业发展作为社会保障体系建设和精神文明建设的重要内容，纳入国民经济和社会发展规划", .require⟩
theorem cases_ede803ddb212_4 : Cases norm_ede803ddb212_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　县级以上人民政府及其有关部门应当加强慈善文化建设，践行社会主义核心价值观，弘扬中华民族优秀慈善文化，借鉴国际先进慈善文化成果，培育公民慈善意识。 -/
def norm_ede803ddb212_6 : Norm := ⟨"县级以上人民政府及其有关部门", "加强慈善文化建设，践行社会主义核心价值观，弘扬中华民族优秀慈善文化，借鉴国际先进慈善文化成果，培育公民慈善意识", .require⟩
theorem cases_ede803ddb212_6 : Cases norm_ede803ddb212_6 .aligned .opposed := obligation _ _

/- 原文节选　第十条　慈善组织应当依法设立。 -/
def norm_ede803ddb212_10 : Norm := ⟨"慈善组织", "依法设立", .require⟩
theorem cases_ede803ddb212_10 : Cases norm_ede803ddb212_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　慈善组织应当根据法律、法规、规章和章程的规定开展慈善活动，设立决策、执行、监督机构，明确职责权限。 -/
def norm_ede803ddb212_11 : Norm := ⟨"慈善组织", "根据法律、法规、规章和章程的规定开展慈善活动，设立决策、执行、监督机构，明确职责权限", .require⟩
theorem cases_ede803ddb212_11 : Cases norm_ede803ddb212_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　慈善组织应当建立健全财务管理制度、会计核算和监督制度，按照规定开立银行结算账户，实行专户管理，保证会计信息真实完整。 -/
def norm_ede803ddb212_12 : Norm := ⟨"慈善组织", "建立健全财务管理制度、会计核算和监督制度，按照规定开立银行结算账户，实行专户管理，保证会计信息真实完整", .require⟩
theorem cases_ede803ddb212_12 : Cases norm_ede803ddb212_12 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　慈善组织应当在其网站上公布其章程及各项管理制度，法定代表人和理事会、监事会成员名单，办事机构负责人名单，公开募捐的方案，公开招募志愿者的要求，第三方的评估结果等信息。 -/
def norm_ede803ddb212_15 : Norm := ⟨"慈善组织", "在其网站上公布其章程及各项管理制度，法定代表人和理事会、监事会成员名单，办事机构负责人名单，公开募捐的方案，公开招募志愿者的要求，第三方的评估结果等信息", .require⟩
theorem cases_ede803ddb212_15 : Cases norm_ede803ddb212_15 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　慈善组织应当在开展公开募捐活动的十日前将募捐方案报送登记的民政部门备案。 -/
def norm_ede803ddb212_18 : Norm := ⟨"慈善组织", "在开展公开募捐活动的十日前将募捐方案报送登记的民政部门备案", .require⟩
theorem cases_ede803ddb212_18 : Cases norm_ede803ddb212_18 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　慈善组织应当为招募的志愿者参与慈善服务提供必要条件，并依照有关法律法规的规定，遵守慈善服务信息公示、服务协议签订、意外风险告知、志愿者实名登记、志愿服务记录、专门技能培训、人身意外伤害保险等制度。 -/
def norm_ede803ddb212_40 : Norm := ⟨"慈善组织", "为招募的志愿者参与慈善服务提供必要条件，并依照有关法律法规的规定，遵守慈善服务信息公示、服务协议签订、意外风险告知、志愿者实名登记、志愿服务记录、专门技能培训、人身意外伤害保险等制度", .require⟩
theorem cases_ede803ddb212_40 : Cases norm_ede803ddb212_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　县级以上民政部门应当建立慈善与社会救助工作衔接机制，实现民政部门与其他社会救助管理部门之间的信息共享以及与慈善组织之间的信息互通，促进慈善资源的合理配置。 -/
def norm_ede803ddb212_42 : Norm := ⟨"县级以上民政部门", "建立慈善与社会救助工作衔接机制，实现民政部门与其他社会救助管理部门之间的信息共享以及与慈善组织之间的信息互通，促进慈善资源的合理配置", .require⟩
theorem cases_ede803ddb212_42 : Cases norm_ede803ddb212_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　省民政部门应当建立全省统一的慈善信息公开和服务管理平台，提供法规政策宣传、慈善组织培育、慈善需求发布、慈善项目推介等综合性服务。 -/
def norm_ede803ddb212_44 : Norm := ⟨"省民政部门", "建立全省统一的慈善信息公开和服务管理平台，提供法规政策宣传、慈善组织培育、慈善需求发布、慈善项目推介等综合性服务", .require⟩
theorem cases_ede803ddb212_44 : Cases norm_ede803ddb212_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　县级以上人民政府应当建立慈善信息统计和发布制度，健全统计指标体系，提高慈善信息统计和发布的科学性，建立健全慈善统计信息共享机制。 -/
def norm_ede803ddb212_45 : Norm := ⟨"县级以上人民政府", "建立慈善信息统计和发布制度，健全统计指标体系，提高慈善信息统计和发布的科学性，建立健全慈善统计信息共享机制", .require⟩
theorem cases_ede803ddb212_45 : Cases norm_ede803ddb212_45 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　学校等教育机构应当将慈善文化纳入教育教学内容，鼓励青少年参与力所能及的慈善活动和志愿服务，培育青少年助人为乐、扶贫济困的道德风尚和社会责任感。 -/
def norm_ede803ddb212_51 : Norm := ⟨"学校等教育机构", "将慈善文化纳入教育教学内容，鼓励青少年参与力所能及的慈善活动和志愿服务，培育青少年助人为乐、扶贫济困的道德风尚和社会责任感", .require⟩
theorem cases_ede803ddb212_51 : Cases norm_ede803ddb212_51 .aligned .opposed := obligation _ _

/- 《陕西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4f42113f9
-/
/- 原文节选　第四十五条　评标委员会成员应当客观、公正地履行职责，遵守职业道德，对所提出的评审意见承担个人责任。 -/
def norm_cea0dbc5abea_45 : Norm := ⟨"评标委员会成员", "客观、公正地履行职责，遵守职业道德，对所提出的评审意见承担个人责任", .require⟩
theorem cases_cea0dbc5abea_45 : Cases norm_cea0dbc5abea_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　评标委员会应当根据招标文件规定的评标标准、原则和方法，对投标文件进行系统评审和比较。 -/
def norm_cea0dbc5abea_46 : Norm := ⟨"评标委员会", "根据招标文件规定的评标标准、原则和方法，对投标文件进行系统评审和比较", .require⟩
theorem cases_cea0dbc5abea_46 : Cases norm_cea0dbc5abea_46 .aligned .opposed := obligation _ _

/- 《陕西省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283606d275ec
-/
/- 原文节选　第三条　各级人民政府应当加强教师的思想政治教育和业务培训，改善教师的工作条件和生活条件，保障教师的合法权益，提高教师的社会地位。 -/
def norm_e0bc554e1d1d_3 : Norm := ⟨"各级人民政府", "加强教师的思想政治教育和业务培训，改善教师的工作条件和生活条件，保障教师的合法权益，提高教师的社会地位", .require⟩
theorem cases_e0bc554e1d1d_3 : Cases norm_e0bc554e1d1d_3 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　学校和其他教育机构应当逐步实行教师聘任制，具体步骤和办法依照国家规定执行。 -/
def norm_e0bc554e1d1d_13 : Norm := ⟨"学校和其他教育机构", "逐步实行教师聘任制，具体步骤和办法依照国家规定执行", .require⟩
theorem cases_e0bc554e1d1d_13 : Cases norm_e0bc554e1d1d_13 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　各级人民政府应当加强教师培训基地的建设，将教师培训经费列入各级教育经费预算。 -/
def norm_e0bc554e1d1d_19 : Norm := ⟨"各级人民政府", "加强教师培训基地的建设，将教师培训经费列入各级教育经费预算", .require⟩
theorem cases_e0bc554e1d1d_19 : Cases norm_e0bc554e1d1d_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　学校及其主管部门应当鼓励教师在职进修。 -/
def norm_e0bc554e1d1d_20 : Norm := ⟨"学校及其主管部门", "鼓励教师在职进修", .require⟩
theorem cases_e0bc554e1d1d_20 : Cases norm_e0bc554e1d1d_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　学校和其他教育机构应当根据教师的教学岗位责任目标和聘任合同，每学年对教师的政治思想、业务水平、工作态度和工作成绩进行全面考核，做出客观、公正、准确的评价。 -/
def norm_e0bc554e1d1d_21 : Norm := ⟨"学校和其他教育机构", "根据教师的教学岗位责任目标和聘任合同，每学年对教师的政治思想、业务水平、工作态度和工作成绩进行全面考核，做出客观、公正、准确的评价", .require⟩
theorem cases_e0bc554e1d1d_21 : Cases norm_e0bc554e1d1d_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　各级人民政府和有关部门应当在经济发展的基础上逐步提高教师工资，保证教师的平均工资水平不低于或者高于国家公务员的平均工资水平，并应按照国家规定对教师实行正常晋级增薪制度。 -/
def norm_e0bc554e1d1d_24 : Norm := ⟨"各级人民政府和有关部门", "在经济发展的基础上逐步提高教师工资，保证教师的平均工资水平不低于或者高于国家公务员的平均工资水平，并应按照国家规定对教师实行正常晋级增薪制度", .require⟩
theorem cases_e0bc554e1d1d_24 : Cases norm_e0bc554e1d1d_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　省人民政府应当逐步完善教师队伍专业技术职务结构，合理规定中小学高级教师专业技术职务的比例。 -/
def norm_e0bc554e1d1d_28 : Norm := ⟨"省人民政府", "逐步完善教师队伍专业技术职务结构，合理规定中小学高级教师专业技术职务的比例", .require⟩
theorem cases_e0bc554e1d1d_28 : Cases norm_e0bc554e1d1d_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　各级人民政府必须按时足额发放教师工资及政策性补贴。 -/
def norm_e0bc554e1d1d_33 : Norm := ⟨"各级人民政府", "按时足额发放教师工资及政策性补贴", .require⟩
theorem cases_e0bc554e1d1d_33 : Cases norm_e0bc554e1d1d_33 .aligned .opposed := obligation _ _

/- 《陕西省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019058903a5f3d34
-/
/- 原文节选　第三条　县级以上人民政府应当重视和加强未成年人保护工作，将未成年人保护工作纳入国民经济和社会发展规划，相关经费纳入本级政府预算。 -/
def norm_22c5cd8c48b6_3 : Norm := ⟨"县级以上人民政府", "重视和加强未成年人保护工作，将未成年人保护工作纳入国民经济和社会发展规划，相关经费纳入本级政府预算", .require⟩
theorem cases_22c5cd8c48b6_3 : Cases norm_22c5cd8c48b6_3 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　学校应当全面贯彻国家教育方针，坚持立德树人，实施素质教育，提高教育质量，注重培养未成年人认知能力、合作能力、创新能力和实践能力，进行社会公德、传统美德和良好行为习惯的养成教育，开展常态化法治宣传教育，促进未成年人全面发展。 -/
def norm_22c5cd8c48b6_12 : Norm := ⟨"学校", "全面贯彻国家教育方针，坚持立德树人，实施素质教育，提高教育质量，注重培养未成年人认知能力、合作能力、创新能力和实践能力，进行社会公德、传统美德和良好行为习惯的养成教育，开展常态化法治宣传教育，促进未成年人全面发展", .require⟩
theorem cases_22c5cd8c48b6_12 : Cases norm_22c5cd8c48b6_12 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　学校应当结合学生特点，制定、完善校规校纪，明确学生行为规范。 -/
def norm_22c5cd8c48b6_15 : Norm := ⟨"学校", "结合学生特点，制定、完善校规校纪，明确学生行为规范", .require⟩
theorem cases_22c5cd8c48b6_15 : Cases norm_22c5cd8c48b6_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　学校应当建立心理健康教育工作机制，将心理健康教育培训纳入教师全员培训和考核内容，提高教师关注未成年人心理健康状况的意识和能力，并按照规定配备专职或者兼职心理健康教育教师。 -/
def norm_22c5cd8c48b6_16 : Norm := ⟨"学校", "建立心理健康教育工作机制，将心理健康教育培训纳入教师全员培训和考核内容，提高教师关注未成年人心理健康状况的意识和能力，并按照规定配备专职或者兼职心理健康教育教师", .require⟩
theorem cases_22c5cd8c48b6_16 : Cases norm_22c5cd8c48b6_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　学校应当加强未成年人体质健康管理，在校期间开展各类体育教育活动，保障未成年人每天体育锻炼活动时间不少于一小时，培养未成年人的强健体魄和坚强意志。 -/
def norm_22c5cd8c48b6_17 : Norm := ⟨"学校", "加强未成年人体质健康管理，在校期间开展各类体育教育活动，保障未成年人每天体育锻炼活动时间不少于一小时，培养未成年人的强健体魄和坚强意志", .require⟩
theorem cases_22c5cd8c48b6_17 : Cases norm_22c5cd8c48b6_17 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　学校应当教育、支持学生主动、及时报告发现的欺凌情形，并对报告的学生予以保护。 -/
def norm_22c5cd8c48b6_19 : Norm := ⟨"学校", "教育、支持学生主动、及时报告发现的欺凌情形，并对报告的学生予以保护", .require⟩
theorem cases_22c5cd8c48b6_19 : Cases norm_22c5cd8c48b6_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　学校应当建立家长委员会、家长学校，健全家访制度，加强与未成年学生父母或者其他监护人的交流联系。 -/
def norm_22c5cd8c48b6_22 : Norm := ⟨"学校", "建立家长委员会、家长学校，健全家访制度，加强与未成年学生父母或者其他监护人的交流联系", .require⟩
theorem cases_22c5cd8c48b6_22 : Cases norm_22c5cd8c48b6_22 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　教育部门应当采取措施加强对中小学校未成年人保护工作的指导、监督、管理，将未成年人保护工作列入对学校、教师的考评内容。 -/
def norm_22c5cd8c48b6_45 : Norm := ⟨"教育部门", "采取措施加强对中小学校未成年人保护工作的指导、监督、管理，将未成年人保护工作列入对学校、教师的考评内容", .require⟩
theorem cases_22c5cd8c48b6_45 : Cases norm_22c5cd8c48b6_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　县级以上民政部门应当依托未成年人保护服务管理信息系统，开展未成年人保护工作相关数据收集、智能管理，并与教育、公安、卫生健康等部门实现信息共享，对未成年人信息动态监测、分析预警、转介处置，为未成年人提供精准、专业的服务。 -/
def norm_22c5cd8c48b6_49 : Norm := ⟨"县级以上民政部门", "依托未成年人保护服务管理信息系统，开展未成年人保护工作相关数据收集、智能管理，并与教育、公安、卫生健康等部门实现信息共享，对未成年人信息动态监测、分析预警、转介处置，为未成年人提供精准、专业的服务", .require⟩
theorem cases_22c5cd8c48b6_49 : Cases norm_22c5cd8c48b6_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十六条　法律援助机构应当建立专门办理未成年人案件的法律援助律师库，优先指派熟悉未成年人身心特点的律师为未成年人提供法律援助。 -/
def norm_22c5cd8c48b6_56 : Norm := ⟨"法律援助机构", "建立专门办理未成年人案件的法律援助律师库，优先指派熟悉未成年人身心特点的律师为未成年人提供法律援助", .require⟩
theorem cases_22c5cd8c48b6_56 : Cases norm_22c5cd8c48b6_56 .aligned .opposed := obligation _ _

/- 原文节选　第五十八条　县级以上人民政府及有关部门应当建立健全特殊未成年人群体的特别保护制度，依法为孤儿、事实无人抚养未成年人、流浪未成年人、残疾未成年人、受艾滋病影响未成年人等困境未成年人和留守未成年人在生活、教育、安全、医疗康复、住房等方面提供帮助。 -/
def norm_22c5cd8c48b6_58 : Norm := ⟨"县级以上人民政府及有关部门", "建立健全特殊未成年人群体的特别保护制度，依法为孤儿、事实无人抚养未成年人、流浪未成年人、残疾未成年人、受艾滋病影响未成年人等困境未成年人和留守未成年人在生活、教育、安全、医疗康复、住房等方面提供帮助", .require⟩
theorem cases_22c5cd8c48b6_58 : Cases norm_22c5cd8c48b6_58 .aligned .opposed := obligation _ _

/- 原文节选　第六十条　县级以上人民政府应当结合实际设置特殊教育学校（特教班），为残疾未成年人学习、生活、康复、医疗等提供保障，对其他学校招收残疾未成年人随班就读的，可根据具体情况给予补贴。 -/
def norm_22c5cd8c48b6_60 : Norm := ⟨"县级以上人民政府", "结合实际设置特殊教育学校（特教班），为残疾未成年人学习、生活、康复、医疗等提供保障，对其他学校招收残疾未成年人随班就读的，可根据具体情况给予补贴", .require⟩
theorem cases_22c5cd8c48b6_60 : Cases norm_22c5cd8c48b6_60 .aligned .opposed := obligation _ _

/- 原文节选　第六十一条　县级以上人民政府及其有关部门应当落实困境未成年人医疗保障制度，统筹实施城乡居民基本医疗保险、大病保险、医疗救助、疾病应急救助、慈善救助等政策，减轻困境未成年人医疗费用负担。 -/
def norm_22c5cd8c48b6_61 : Norm := ⟨"县级以上人民政府及其有关部门", "落实困境未成年人医疗保障制度，统筹实施城乡居民基本医疗保险、大病保险、医疗救助、疾病应急救助、慈善救助等政策，减轻困境未成年人医疗费用负担", .require⟩
theorem cases_22c5cd8c48b6_61 : Cases norm_22c5cd8c48b6_61 .aligned .opposed := obligation _ _

/- 《陕西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd50321f048a1
-/
/- 原文节选　第十一条　村民委员会及其成员应当积极带领村民建设新农村，带头遵守宪法、法律、法规和政策，遵守村民自治章程、村规民约，执行村民会议和村民代表会议的决定、决议，办事公道，廉洁奉公，热心为村民服务，自觉接受村民和村民监督委员会的监督。 -/
def norm_30bb1f1dd100_11 : Norm := ⟨"村民委员会及其成员", "积极带领村民建设新农村，带头遵守宪法、法律、法规和政策，遵守村民自治章程、村规民约，执行村民会议和村民代表会议的决定、决议，办事公道，廉洁奉公，热心为村民服务，自觉接受村民和村民监督委员会的监督", .require⟩
theorem cases_30bb1f1dd100_11 : Cases norm_30bb1f1dd100_11 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　村民委员会和村民监督委员会应当建立村务档案，由专人负责保管。 -/
def norm_30bb1f1dd100_36 : Norm := ⟨"村民委员会和村民监督委员会", "建立村务档案，由专人负责保管", .require⟩
theorem cases_30bb1f1dd100_36 : Cases norm_30bb1f1dd100_36 .aligned .opposed := obligation _ _

/- 《陕西省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a342a2b7d5136
-/
/- 原文节选　第二条　本省行政区域内从事母婴保健服务活动的机构及其人员应当遵守本办法。 -/
def norm_9bcc500c60e1_2 : Norm := ⟨"本省行政区域内从事母婴保健服务活动的机构及其人员", "遵守本办法", .require⟩
theorem cases_9bcc500c60e1_2 : Cases norm_9bcc500c60e1_2 .aligned .opposed := obligation _ _

/- 原文节选　第四条　各级人民政府应当将母婴保健事业纳入本地区国民经济和社会发展计划。 -/
def norm_9bcc500c60e1_4 : Norm := ⟨"各级人民政府", "将母婴保健事业纳入本地区国民经济和社会发展计划", .require⟩
theorem cases_9bcc500c60e1_4 : Cases norm_9bcc500c60e1_4 .aligned .opposed := obligation _ _

/- 原文节选　第十条　母婴保健服务机构应当按照检查的实际结果，向接受婚前医学检查的当事人出具婚前医学检查证明。 -/
def norm_9bcc500c60e1_10 : Norm := ⟨"母婴保健服务机构", "按照检查的实际结果，向接受婚前医学检查的当事人出具婚前医学检查证明", .require⟩
theorem cases_9bcc500c60e1_10 : Cases norm_9bcc500c60e1_10 .aligned .opposed := obligation _ _

/- 《陕西省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee0a3294716e2
-/
/- 原文节选　第六条　各级人民政府应当加强水资源开发、利用、节约、保护和管理工作，将水利基础设施建设纳入本级国民经济和社会发展规划，完善资金投入机制。 -/
def norm_c8ac1cd755d4_6 : Norm := ⟨"各级人民政府", "加强水资源开发、利用、节约、保护和管理工作，将水利基础设施建设纳入本级国民经济和社会发展规划，完善资金投入机制", .require⟩
theorem cases_c8ac1cd755d4_6 : Cases norm_c8ac1cd755d4_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　各级人民政府应当加强全社会保护水资源和节约用水的宣传教育，推进节约型社会建设。 -/
def norm_c8ac1cd755d4_7 : Norm := ⟨"各级人民政府", "加强全社会保护水资源和节约用水的宣传教育，推进节约型社会建设", .require⟩
theorem cases_c8ac1cd755d4_7 : Cases norm_c8ac1cd755d4_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　省人民政府应当根据经济社会发展需要和水资源开发利用现状编制全省水资源总体规划，对开发、利用、节约、保护水资源和防治水害作出总体部署。 -/
def norm_c8ac1cd755d4_9 : Norm := ⟨"省人民政府", "根据经济社会发展需要和水资源开发利用现状编制全省水资源总体规划，对开发、利用、节约、保护水资源和防治水害作出总体部署", .require⟩
theorem cases_c8ac1cd755d4_9 : Cases norm_c8ac1cd755d4_9 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　省水行政主管部门应当会同有关部门确定本省境内江河的合理流量和湖泊、水库、地下水的合理水位，防止对生态环境造成破坏。 -/
def norm_c8ac1cd755d4_19 : Norm := ⟨"省水行政主管部门", "会同有关部门确定本省境内江河的合理流量和湖泊、水库、地下水的合理水位，防止对生态环境造成破坏", .require⟩
theorem cases_c8ac1cd755d4_19 : Cases norm_c8ac1cd755d4_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级以上人民政府应当组织水利、自然资源、生态环境等行政主管部门开展区域地下水状况调查评价工作。 -/
def norm_c8ac1cd755d4_23 : Norm := ⟨"县级以上人民政府", "组织水利、自然资源、生态环境等行政主管部门开展区域地下水状况调查评价工作", .require⟩
theorem cases_c8ac1cd755d4_23 : Cases norm_c8ac1cd755d4_23 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　取水单位和个人应当依照国家技术标准安装计量设施，保证计量设施正常运行，按照要求提供有关取水统计资料，接受水行政主管部门的监督检查，按时、足额缴纳水资源税。 -/
def norm_c8ac1cd755d4_30 : Norm := ⟨"取水单位和个人", "依照国家技术标准安装计量设施，保证计量设施正常运行，按照要求提供有关取水统计资料，接受水行政主管部门的监督检查，按时、足额缴纳水资源税", .require⟩
theorem cases_c8ac1cd755d4_30 : Cases norm_c8ac1cd755d4_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　县级以上人民政府应当逐步建立水权分配和转让制度，利用宏观调控手段和市场机制优化水资源的合理配置，提高水资源的利用效率。 -/
def norm_c8ac1cd755d4_32 : Norm := ⟨"县级以上人民政府", "逐步建立水权分配和转让制度，利用宏观调控手段和市场机制优化水资源的合理配置，提高水资源的利用效率", .require⟩
theorem cases_c8ac1cd755d4_32 : Cases norm_c8ac1cd755d4_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　省人民政府应当根据国民经济和社会发展规划及水资源状况，制定全省节约用水规划。 -/
def norm_c8ac1cd755d4_33 : Norm := ⟨"省人民政府", "根据国民经济和社会发展规划及水资源状况，制定全省节约用水规划", .require⟩
theorem cases_c8ac1cd755d4_33 : Cases norm_c8ac1cd755d4_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　县级以上人民政府应当支持现有水利工程的节水改造，健全节水配套设施，推广节水栽培技术和节水灌溉，发展节水型农业和生态农业。 -/
def norm_c8ac1cd755d4_34 : Norm := ⟨"县级以上人民政府", "支持现有水利工程的节水改造，健全节水配套设施，推广节水栽培技术和节水灌溉，发展节水型农业和生态农业", .require⟩
theorem cases_c8ac1cd755d4_34 : Cases norm_c8ac1cd755d4_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　省人民政府应当建立有利于节约用水的水价调控机制，实行用水计量收费和超定额用水累进加价制度。 -/
def norm_c8ac1cd755d4_38 : Norm := ⟨"省人民政府", "建立有利于节约用水的水价调控机制，实行用水计量收费和超定额用水累进加价制度", .require⟩
theorem cases_c8ac1cd755d4_38 : Cases norm_c8ac1cd755d4_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　各级水行政主管部门应当建立健全水政监督检查制度，规范水政执法行为。 -/
def norm_c8ac1cd755d4_43 : Norm := ⟨"各级水行政主管部门", "建立健全水政监督检查制度，规范水政执法行为", .require⟩
theorem cases_c8ac1cd755d4_43 : Cases norm_c8ac1cd755d4_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　水政监察人员应当具备相应的水利业务知识和法律知识，经培训考试合格取得执法证件，方可从事水政监察工作。 -/
def norm_c8ac1cd755d4_44 : Norm := ⟨"水政监察人员", "具备相应的水利业务知识和法律知识，经培训考试合格取得执法证件，方可从事水政监察工作", .require⟩
theorem cases_c8ac1cd755d4_44 : Cases norm_c8ac1cd755d4_44 .aligned .opposed := obligation _ _

/- 《陕西省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018eb676a65a487c
-/
/- 原文节选　第十四条　县级以上渔业行政主管部门应当加强对水产苗种生产的管理。 -/
def norm_94e5dbdee1f6_14 : Norm := ⟨"县级以上渔业行政主管部门", "加强对水产苗种生产的管理", .require⟩
theorem cases_94e5dbdee1f6_14 : Cases norm_94e5dbdee1f6_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　省渔业行政主管部门应当会同省生态环境行政主管部门定期向社会公布渔业水域环境状况及水产养殖病害疫情。 -/
def norm_94e5dbdee1f6_24 : Norm := ⟨"省渔业行政主管部门", "会同省生态环境行政主管部门定期向社会公布渔业水域环境状况及水产养殖病害疫情", .require⟩
theorem cases_94e5dbdee1f6_24 : Cases norm_94e5dbdee1f6_24 .aligned .opposed := obligation _ _

/- 《陕西省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbb53e1a88
-/
/- 原文节选　第五条　各级人民政府应当加强对本行政区域内献血工作的领导，组织、协调有关部门共同做好献血工作。 -/
def norm_ab29e1352fde_5 : Norm := ⟨"各级人民政府", "加强对本行政区域内献血工作的领导，组织、协调有关部门共同做好献血工作", .require⟩
theorem cases_ab29e1352fde_5 : Cases norm_ab29e1352fde_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级以上人民政府应当组织有关部门和广播、电视、报刊等新闻媒介开展有关无偿献血、预防与控制经血液途径传播疾病知识的教育和公益性宣传。 -/
def norm_ab29e1352fde_7 : Norm := ⟨"县级以上人民政府", "组织有关部门和广播、电视、报刊等新闻媒介开展有关无偿献血、预防与控制经血液途径传播疾病知识的教育和公益性宣传", .require⟩
theorem cases_ab29e1352fde_7 : Cases norm_ab29e1352fde_7 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　血站对献血的公民必须查验居民身份证或者其他有效证件，按照国家规定的《献血者健康检查标准》进行免费健康检查。 -/
def norm_ab29e1352fde_16 : Norm := ⟨"血站对献血的公民", "查验居民身份证或者其他有效证件，按照国家规定的《献血者健康检查标准》进行免费健康检查", .require⟩
theorem cases_ab29e1352fde_16 : Cases norm_ab29e1352fde_16 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　血站的专业技术人员应当经过业务技术培训，取得输血业务知识技术考试合格证书后方可上岗。 -/
def norm_ab29e1352fde_19 : Norm := ⟨"血站的专业技术人员", "经过业务技术培训，取得输血业务知识技术考试合格证书后方可上岗", .require⟩
theorem cases_ab29e1352fde_19 : Cases norm_ab29e1352fde_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　任何单位和个人不得非法采集血液或者组织他人出卖血液。 -/
def norm_ab29e1352fde_21 : Norm := ⟨"任何单位和个人", "非法采集血液或者组织他人出卖血液", .forbid⟩
theorem cases_ab29e1352fde_21 : Cases norm_ab29e1352fde_21 .opposed .aligned := prohibition _ _

/- 原文节选　第二十三条　医疗机构应当定期向血站申报临床用血计划，配备符合国家标准的储血设施、设备，开展临床科学用血的教育培训。 -/
def norm_ab29e1352fde_23 : Norm := ⟨"医疗机构", "定期向血站申报临床用血计划，配备符合国家标准的储血设施、设备，开展临床科学用血的教育培训", .require⟩
theorem cases_ab29e1352fde_23 : Cases norm_ab29e1352fde_23 .aligned .opposed := obligation _ _

/- 《陕西省实施《中华人民共和国禁毒法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860af93dc438a0
-/
/- 原文节选　第七条　县级以上人民政府应当将禁毒经费列入本级财政预算，保障禁毒工作需要。 -/
def norm_22c99d627fbe_7 : Norm := ⟨"县级以上人民政府", "将禁毒经费列入本级财政预算，保障禁毒工作需要", .require⟩
theorem cases_22c99d627fbe_7 : Cases norm_22c99d627fbe_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　禁毒委员会应当推进禁毒信息化建设，健全毒品监测评估和毒品问题预警通报机制。 -/
def norm_22c99d627fbe_9 : Norm := ⟨"禁毒委员会", "推进禁毒信息化建设，健全毒品监测评估和毒品问题预警通报机制", .require⟩
theorem cases_22c99d627fbe_9 : Cases norm_22c99d627fbe_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上人民政府应当加强禁毒队伍建设和禁毒工作人员职业保护、医疗保障，定期开展职业培训，防范和减少禁毒工作职业风险。 -/
def norm_22c99d627fbe_10 : Norm := ⟨"县级以上人民政府", "加强禁毒队伍建设和禁毒工作人员职业保护、医疗保障，定期开展职业培训，防范和减少禁毒工作职业风险", .require⟩
theorem cases_22c99d627fbe_10 : Cases norm_22c99d627fbe_10 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　各级人民政府和有关部门应当采取多种形式开展全民禁毒宣传教育，将禁毒宣传教育与公民道德教育、普法教育、健康教育、科普教育、应急教育和预防艾滋病教育等相结合，增强公民自觉抵制毒品的意识，提升识毒、防毒、拒毒能力。 -/
def norm_22c99d627fbe_13 : Norm := ⟨"各级人民政府和有关部门", "采取多种形式开展全民禁毒宣传教育，将禁毒宣传教育与公民道德教育、普法教育、健康教育、科普教育、应急教育和预防艾滋病教育等相结合，增强公民自觉抵制毒品的意识，提升识毒、防毒、拒毒能力", .require⟩
theorem cases_22c99d627fbe_13 : Cases norm_22c99d627fbe_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　教育行政主管部门应当将禁毒知识纳入相关教育教学内容，对学校开展禁毒宣传教育情况进行监督指导。 -/
def norm_22c99d627fbe_15 : Norm := ⟨"教育行政主管部门", "将禁毒知识纳入相关教育教学内容，对学校开展禁毒宣传教育情况进行监督指导", .require⟩
theorem cases_22c99d627fbe_15 : Cases norm_22c99d627fbe_15 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　金融机构应当依法执行大额交易和可疑交易报告管理制度，加强毒品违法犯罪可疑资金监测，发现涉嫌毒品违法犯罪资金流动情况的，及时向反洗钱行政主管部门和所在地公安机关报告，配合公安机关调查取证。 -/
def norm_22c99d627fbe_30 : Norm := ⟨"金融机构", "依法执行大额交易和可疑交易报告管理制度，加强毒品违法犯罪可疑资金监测，发现涉嫌毒品违法犯罪资金流动情况的，及时向反洗钱行政主管部门和所在地公安机关报告，配合公安机关调查取证", .require⟩
theorem cases_22c99d627fbe_30 : Cases norm_22c99d627fbe_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　公安机关应当依法严格对吸毒人员进行确认登记，实行分类管理、动态管控。 -/
def norm_22c99d627fbe_32 : Norm := ⟨"公安机关", "依法严格对吸毒人员进行确认登记，实行分类管理、动态管控", .require⟩
theorem cases_22c99d627fbe_32 : Cases norm_22c99d627fbe_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　县级以上人民政府应当根据社区戒毒、社区康复工作需要，为乡（镇）人民政府、街道办事处配备与工作相适应的专职人员、办公场所，并保障工作经费。 -/
def norm_22c99d627fbe_36 : Norm := ⟨"县级以上人民政府", "根据社区戒毒、社区康复工作需要，为乡（镇）人民政府、街道办事处配备与工作相适应的专职人员、办公场所，并保障工作经费", .require⟩
theorem cases_22c99d627fbe_36 : Cases norm_22c99d627fbe_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　公安机关应当按照相关规定对社区戒毒、社区康复人员进行检测。 -/
def norm_22c99d627fbe_39 : Norm := ⟨"公安机关", "按照相关规定对社区戒毒、社区康复人员进行检测", .require⟩
theorem cases_22c99d627fbe_39 : Cases norm_22c99d627fbe_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　县级以上人民政府应当在有条件的医疗机构内开辟病残吸毒人员收治专门区域。 -/
def norm_22c99d627fbe_43 : Norm := ⟨"县级以上人民政府", "在有条件的医疗机构内开辟病残吸毒人员收治专门区域", .require⟩
theorem cases_22c99d627fbe_43 : Cases norm_22c99d627fbe_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　县级以上人民政府卫生健康行政主管部门应当会同同级公安机关、药品监督管理部门，按照有关规定设置戒毒药物维持治疗机构和延伸服药点。 -/
def norm_22c99d627fbe_49 : Norm := ⟨"县级以上人民政府卫生健康行政主管部门", "会同同级公安机关、药品监督管理部门，按照有关规定设置戒毒药物维持治疗机构和延伸服药点", .require⟩
theorem cases_22c99d627fbe_49 : Cases norm_22c99d627fbe_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　县级以上人民政府应当通过开展职业培训、职业介绍、就业援助、鼓励自主创业等方式，对戒毒康复人员进行就业帮扶。 -/
def norm_22c99d627fbe_50 : Norm := ⟨"县级以上人民政府", "通过开展职业培训、职业介绍、就业援助、鼓励自主创业等方式，对戒毒康复人员进行就业帮扶", .require⟩
theorem cases_22c99d627fbe_50 : Cases norm_22c99d627fbe_50 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　县级以上人民政府应当加强戒毒康复人员社会保障。 -/
def norm_22c99d627fbe_51 : Norm := ⟨"县级以上人民政府", "加强戒毒康复人员社会保障", .require⟩
theorem cases_22c99d627fbe_51 : Cases norm_22c99d627fbe_51 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　国家机关工作人员和参与戒毒工作的其他工作人员应当依法保护在工作中掌握的戒毒人员个人信息。 -/
def norm_22c99d627fbe_52 : Norm := ⟨"国家机关工作人员和参与戒毒工作的其他工作人员", "依法保护在工作中掌握的戒毒人员个人信息", .require⟩
theorem cases_22c99d627fbe_52 : Cases norm_22c99d627fbe_52 .aligned .opposed := obligation _ _

/- 《陕西省实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785e8fa1fd0363
-/
/- 原文节选　第四条　省人民政府应当根据现代农业、林业发展需要，编制种业发展规划，建立种业发展专项资金，用于农业、林业种质资源保护、植物新品种保护、品种选育审定、生产基地建设、良种繁育推广、质量监督检验、种子储备等工作。 -/
def norm_ca61f025824a_4 : Norm := ⟨"省人民政府", "根据现代农业、林业发展需要，编制种业发展规划，建立种业发展专项资金，用于农业、林业种质资源保护、植物新品种保护、品种选育审定、生产基地建设、良种繁育推广、质量监督检验、种子储备等工作", .require⟩
theorem cases_ca61f025824a_4 : Cases norm_ca61f025824a_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　县级以上人民政府及其有关部门应当采取措施，落实国家和本省有关基础设施建设、人才流动、利益分配、税费减免等优惠政策，扶持实行选育生产经营相结合的种子企业，支持科研院所、高等院校等科研机构开展育种公益性研究。 -/
def norm_ca61f025824a_5 : Norm := ⟨"县级以上人民政府及其有关部门", "采取措施，落实国家和本省有关基础设施建设、人才流动、利益分配、税费减免等优惠政策，扶持实行选育生产经营相结合的种子企业，支持科研院所、高等院校等科研机构开展育种公益性研究", .require⟩
theorem cases_ca61f025824a_5 : Cases norm_ca61f025824a_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　省人民政府应当建立种子储备制度，用于发生灾害时的生产需要和余缺调剂，保障农业和林业生产安全。 -/
def norm_ca61f025824a_6 : Norm := ⟨"省人民政府", "建立种子储备制度，用于发生灾害时的生产需要和余缺调剂，保障农业和林业生产安全", .require⟩
theorem cases_ca61f025824a_6 : Cases norm_ca61f025824a_6 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上人民政府应当采取措施，加强种业科技创新能力建设，鼓励支持科研机构、种子企业利用种质资源开展种质创新、新品种选育等工作，培育具有自主知识产权或者重大推广应用价值的优良品种，促进种业科技成果转化。 -/
def norm_ca61f025824a_10 : Norm := ⟨"县级以上人民政府", "采取措施，加强种业科技创新能力建设，鼓励支持科研机构、种子企业利用种质资源开展种质创新、新品种选育等工作，培育具有自主知识产权或者重大推广应用价值的优良品种，促进种业科技成果转化", .require⟩
theorem cases_ca61f025824a_10 : Cases norm_ca61f025824a_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县级以上人民政府应当鼓励支持种子企业与科研院所、高等院校联合育种，构建技术研发平台，建立以市场为导向、资本为纽带、利益共享、风险共担的产学研相结合的种业技术创新体系。 -/
def norm_ca61f025824a_11 : Norm := ⟨"县级以上人民政府", "鼓励支持种子企业与科研院所、高等院校联合育种，构建技术研发平台，建立以市场为导向、资本为纽带、利益共享、风险共担的产学研相结合的种业技术创新体系", .require⟩
theorem cases_ca61f025824a_11 : Cases norm_ca61f025824a_11 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级以上林业行政主管部门应当制定林木良种使用计划，提高林木良种使用率。 -/
def norm_ca61f025824a_18 : Norm := ⟨"县级以上林业行政主管部门", "制定林木良种使用计划，提高林木良种使用率", .require⟩
theorem cases_ca61f025824a_18 : Cases norm_ca61f025824a_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　种子生产经营者应当按照国家有关规定、行业标准建立包括种子生产、加工、包装、贮藏、销售等环节形成的原始记录或者凭证的种子生产经营档案。 -/
def norm_ca61f025824a_26 : Norm := ⟨"种子生产经营者", "按照国家有关规定、行业标准建立包括种子生产、加工、包装、贮藏、销售等环节形成的原始记录或者凭证的种子生产经营档案", .require⟩
theorem cases_ca61f025824a_26 : Cases norm_ca61f025824a_26 .aligned .opposed := obligation _ _

/- 《陕西省实施《中华人民共和国粮食安全保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a133e4312894
-/
/- 原文节选　第四条　国有粮食企业应当带头执行国家粮食政策，转变经营机制，增强市场竞争能力，在粮食流通中发挥主渠道作用。 -/
def norm_835ba899f1a9_4 : Norm := ⟨"国有粮食企业", "带头执行国家粮食政策，转变经营机制，增强市场竞争能力，在粮食流通中发挥主渠道作用", .require⟩
theorem cases_835ba899f1a9_4 : Cases norm_835ba899f1a9_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　县级以上人民政府应当加大科技投入，支持粮食领域基础研究、应用研究，加强粮食安全科技创新能力和信息化建设。 -/
def norm_835ba899f1a9_6 : Norm := ⟨"县级以上人民政府", "加大科技投入，支持粮食领域基础研究、应用研究，加强粮食安全科技创新能力和信息化建设", .require⟩
theorem cases_835ba899f1a9_6 : Cases norm_835ba899f1a9_6 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县级以上人民政府应当依法做好盐碱地综合利用工作。 -/
def norm_835ba899f1a9_11 : Norm := ⟨"县级以上人民政府", "依法做好盐碱地综合利用工作", .require⟩
theorem cases_835ba899f1a9_11 : Cases norm_835ba899f1a9_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　省人民政府应当建立种子储备制度，确保用种安全。 -/
def norm_835ba899f1a9_12 : Norm := ⟨"省人民政府", "建立种子储备制度，确保用种安全", .require⟩
theorem cases_835ba899f1a9_12 : Cases norm_835ba899f1a9_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　各级人民政府应当推进农业机械产业发展，加强农村机耕道路等农业机械化作业基础条件建设和维护，推广普及粮食生产机械化技术，鼓励使用绿色、智能、高效的农业机械，支持农机社会化服务组织发展，全面提升粮食作物耕种管收机械化水平。 -/
def norm_835ba899f1a9_13 : Norm := ⟨"各级人民政府", "推进农业机械产业发展，加强农村机耕道路等农业机械化作业基础条件建设和维护，推广普及粮食生产机械化技术，鼓励使用绿色、智能、高效的农业机械，支持农机社会化服务组织发展，全面提升粮食作物耕种管收机械化水平", .require⟩
theorem cases_835ba899f1a9_13 : Cases norm_835ba899f1a9_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级以上人民政府及其有关部门应当健全农业、生物、气象灾害监测体系和农业防灾减灾救灾长效机制。 -/
def norm_835ba899f1a9_15 : Norm := ⟨"县级以上人民政府及其有关部门", "健全农业、生物、气象灾害监测体系和农业防灾减灾救灾长效机制", .require⟩
theorem cases_835ba899f1a9_15 : Cases norm_835ba899f1a9_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级以上人民政府应当完善粮食生产扶持政策，落实粮食种植奖补、农业补贴以及粮食生产政策性保险制度，促进粮食生产者增收，保护粮食生产者的种粮积极性。 -/
def norm_835ba899f1a9_16 : Norm := ⟨"县级以上人民政府", "完善粮食生产扶持政策，落实粮食种植奖补、农业补贴以及粮食生产政策性保险制度，促进粮食生产者增收，保护粮食生产者的种粮积极性", .require⟩
theorem cases_835ba899f1a9_16 : Cases norm_835ba899f1a9_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　县级以上人民政府应当完善和落实粮食生产新型农业经营主体的支持制度。 -/
def norm_835ba899f1a9_17 : Norm := ⟨"县级以上人民政府", "完善和落实粮食生产新型农业经营主体的支持制度", .require⟩
theorem cases_835ba899f1a9_17 : Cases norm_835ba899f1a9_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级以上人民政府应当支持优质粮食生产、收购、储存、加工、销售，推进绿色优质粮食产业体系建设，增加绿色优质粮食产品供给。 -/
def norm_835ba899f1a9_18 : Norm := ⟨"县级以上人民政府", "支持优质粮食生产、收购、储存、加工、销售，推进绿色优质粮食产业体系建设，增加绿色优质粮食产品供给", .require⟩
theorem cases_835ba899f1a9_18 : Cases norm_835ba899f1a9_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　承储省级政府粮食储备的企业应当按照国家相关规定剥离粮食商业性经营业务。 -/
def norm_835ba899f1a9_20 : Norm := ⟨"承储省级政府粮食储备的企业", "按照国家相关规定剥离粮食商业性经营业务", .require⟩
theorem cases_835ba899f1a9_20 : Cases norm_835ba899f1a9_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县级以上人民政府应当根据本行政区域实际情况，指导规模以上粮食加工企业建立企业社会责任储备，具体标准按照省级有关部门规定执行。 -/
def norm_835ba899f1a9_22 : Norm := ⟨"县级以上人民政府", "根据本行政区域实际情况，指导规模以上粮食加工企业建立企业社会责任储备，具体标准按照省级有关部门规定执行", .require⟩
theorem cases_835ba899f1a9_22 : Cases norm_835ba899f1a9_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级以上人民政府应当加强粮食储备基础设施及质量检验能力建设，推广应用安全、绿色、智能、精细储粮新技术，并加强政府粮食储备管理信息化建设和运行维护。 -/
def norm_835ba899f1a9_23 : Norm := ⟨"县级以上人民政府", "加强粮食储备基础设施及质量检验能力建设，推广应用安全、绿色、智能、精细储粮新技术，并加强政府粮食储备管理信息化建设和运行维护", .require⟩
theorem cases_835ba899f1a9_23 : Cases norm_835ba899f1a9_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　省人民政府应当按照国家相关规定，建立健全政府粮食储备情况报告制度。 -/
def norm_835ba899f1a9_24 : Norm := ⟨"省人民政府", "按照国家相关规定，建立健全政府粮食储备情况报告制度", .require⟩
theorem cases_835ba899f1a9_24 : Cases norm_835ba899f1a9_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　县级以上人民政府应当支持和鼓励建设粮食仓储、加工、物流等综合产业园和批发市场、集结中心等粮食流通基础设施，引导社会资本投入粮食流通基础设施建设。 -/
def norm_835ba899f1a9_26 : Norm := ⟨"县级以上人民政府", "支持和鼓励建设粮食仓储、加工、物流等综合产业园和批发市场、集结中心等粮食流通基础设施，引导社会资本投入粮食流通基础设施建设", .require⟩
theorem cases_835ba899f1a9_26 : Cases norm_835ba899f1a9_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　县级以上人民政府应当采取措施确保国家粮食宏观调控政策的贯彻执行，完善粮食市场调节功能。 -/
def norm_835ba899f1a9_28 : Norm := ⟨"县级以上人民政府", "采取措施确保国家粮食宏观调控政策的贯彻执行，完善粮食市场调节功能", .require⟩
theorem cases_835ba899f1a9_28 : Cases norm_835ba899f1a9_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县级以上人民政府应当加强粮食应急体系建设，落实粮食应急粮源、应急加工企业、应急运输保障、应急供应网络，必要时建立粮食紧急疏运机制，确保具备与应急需求相适应的粮食应急能力。 -/
def norm_835ba899f1a9_30 : Norm := ⟨"县级以上人民政府", "加强粮食应急体系建设，落实粮食应急粮源、应急加工企业、应急运输保障、应急供应网络，必要时建立粮食紧急疏运机制，确保具备与应急需求相适应的粮食应急能力", .require⟩
theorem cases_835ba899f1a9_30 : Cases norm_835ba899f1a9_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　县级以上人民政府及其有关部门应当统筹推进粮食节约和反食品浪费工作。 -/
def norm_835ba899f1a9_33 : Norm := ⟨"县级以上人民政府及其有关部门", "统筹推进粮食节约和反食品浪费工作", .require⟩
theorem cases_835ba899f1a9_33 : Cases norm_835ba899f1a9_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　县级以上人民政府及其有关部门应当加强爱粮节粮、反对浪费宣传教育。 -/
def norm_835ba899f1a9_34 : Norm := ⟨"县级以上人民政府及其有关部门", "加强爱粮节粮、反对浪费宣传教育", .require⟩
theorem cases_835ba899f1a9_34 : Cases norm_835ba899f1a9_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　县级以上粮食和储备主管部门应当承担政府粮食储备监管主体责任，落实粮食流通监管职责，依法查处违法违规行为。 -/
def norm_835ba899f1a9_35 : Norm := ⟨"县级以上粮食和储备主管部门", "承担政府粮食储备监管主体责任，落实粮食流通监管职责，依法查处违法违规行为", .require⟩
theorem cases_835ba899f1a9_35 : Cases norm_835ba899f1a9_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　县级以上人民政府应当依法保障基层执法力量、执法装备和执法经费，加强跨区域、跨部门联合执法，维护市场秩序，提升粮食安全执法的能力和水平。 -/
def norm_835ba899f1a9_36 : Norm := ⟨"县级以上人民政府", "依法保障基层执法力量、执法装备和执法经费，加强跨区域、跨部门联合执法，维护市场秩序，提升粮食安全执法的能力和水平", .require⟩
theorem cases_835ba899f1a9_36 : Cases norm_835ba899f1a9_36 .aligned .opposed := obligation _ _

/- 《陕西省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b1090c73ae9
-/
/- 原文节选　第四条　县级以上人民政府应当将红十字事业纳入国民经济和社会发展规划，对红十字会依法开展工作给予支持和资助，保障红十字会依法履行职责。 -/
def norm_16098ed68b90_4 : Norm := ⟨"县级以上人民政府", "将红十字事业纳入国民经济和社会发展规划，对红十字会依法开展工作给予支持和资助，保障红十字会依法履行职责", .require⟩
theorem cases_16098ed68b90_4 : Cases norm_16098ed68b90_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　县级以上人民政府应当将红十字会的信息化建设纳入本地信息化建设总体规划，实现人道救助、备灾救灾等信息的互联互通和共享。 -/
def norm_16098ed68b90_6 : Norm := ⟨"县级以上人民政府", "将红十字会的信息化建设纳入本地信息化建设总体规划，实现人道救助、备灾救灾等信息的互联互通和共享", .require⟩
theorem cases_16098ed68b90_6 : Cases norm_16098ed68b90_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县级以上精神文明建设指导机构应当将红十字志愿服务等工作纳入精神文明建设整体规划和城市公共文明指数测评体系。 -/
def norm_16098ed68b90_9 : Norm := ⟨"县级以上精神文明建设指导机构", "将红十字志愿服务等工作纳入精神文明建设整体规划和城市公共文明指数测评体系", .require⟩
theorem cases_16098ed68b90_9 : Cases norm_16098ed68b90_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级以上人民政府应当将红十字应急救援工作纳入政府应急管理体系，根据工作需要将红十字仓储设施、物资储备、救援队伍、安全防灾教育培训基地、信息保障等列入当地应急保障体系建设规划。 -/
def norm_16098ed68b90_21 : Norm := ⟨"县级以上人民政府", "将红十字应急救援工作纳入政府应急管理体系，根据工作需要将红十字仓储设施、物资储备、救援队伍、安全防灾教育培训基地、信息保障等列入当地应急保障体系建设规划", .require⟩
theorem cases_16098ed68b90_21 : Cases norm_16098ed68b90_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级以上人民政府应当将红十字志愿服务纳入当地志愿服务工作整体规划，建立激励机制，为红十字志愿服务活动提供必要保障。 -/
def norm_16098ed68b90_25 : Norm := ⟨"县级以上人民政府", "将红十字志愿服务纳入当地志愿服务工作整体规划，建立激励机制，为红十字志愿服务活动提供必要保障", .require⟩
theorem cases_16098ed68b90_25 : Cases norm_16098ed68b90_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　县级以上有关部门应当会同红十字会制定落实对参加无偿献血、捐献造血干细胞的志愿者，遗体和人体器官（组织）捐献者的配偶和直系亲属、有较长志愿服务记录的红十字志愿者游览景区、乘坐公共交通工具等优待政策。 -/
def norm_16098ed68b90_26 : Norm := ⟨"县级以上有关部门", "会同红十字会制定落实对参加无偿献血、捐献造血干细胞的志愿者，遗体和人体器官（组织）捐献者的配偶和直系亲属、有较长志愿服务记录的红十字志愿者游览景区、乘坐公共交通工具等优待政策", .require⟩
theorem cases_16098ed68b90_26 : Cases norm_16098ed68b90_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　县级以上人民政府应当积极推动红十字青少年工作，支持学校普及红十字基本知识，开展志愿服务、普及应急救护知识等有益于青少年身心健康的红十字活动。 -/
def norm_16098ed68b90_27 : Norm := ⟨"县级以上人民政府", "积极推动红十字青少年工作，支持学校普及红十字基本知识，开展志愿服务、普及应急救护知识等有益于青少年身心健康的红十字活动", .require⟩
theorem cases_16098ed68b90_27 : Cases norm_16098ed68b90_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　县级以上人民政府应当扶持红十字会依法兴办或者参与医疗、康复、养老、护理等与其宗旨相符的公益事业，并依法给予土地、税收等政策优惠。 -/
def norm_16098ed68b90_29 : Norm := ⟨"县级以上人民政府", "扶持红十字会依法兴办或者参与医疗、康复、养老、护理等与其宗旨相符的公益事业，并依法给予土地、税收等政策优惠", .require⟩
theorem cases_16098ed68b90_29 : Cases norm_16098ed68b90_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　红十字会基层组织应当积极发展会员、志愿者，宣传普及红十字知识、群众性健康知识，举办应急救护培训、开展人道救助及其他符合红十字宗旨的活动。 -/
def norm_16098ed68b90_30 : Norm := ⟨"红十字会基层组织", "积极发展会员、志愿者，宣传普及红十字知识、群众性健康知识，举办应急救护培训、开展人道救助及其他符合红十字宗旨的活动", .require⟩
theorem cases_16098ed68b90_30 : Cases norm_16098ed68b90_30 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　任何组织和个人不得私分、挪用、截留或者侵占红十字会的财产。 -/
def norm_16098ed68b90_41 : Norm := ⟨"任何组织和个人", "私分、挪用、截留或者侵占红十字会的财产", .forbid⟩
theorem cases_16098ed68b90_41 : Cases norm_16098ed68b90_41 .opposed .aligned := prohibition _ _

/- 原文节选　第四十二条　财政部门应当对红十字会接受人民政府拨款的使用等情况依法开展监督。 -/
def norm_16098ed68b90_42 : Norm := ⟨"财政部门", "对红十字会接受人民政府拨款的使用等情况依法开展监督", .require⟩
theorem cases_16098ed68b90_42 : Cases norm_16098ed68b90_42 .aligned .opposed := obligation _ _

/- 《陕西省实施《中华人民共和国统计法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c510b105e5
-/
/- 原文节选　第五条　各级人民政府应当有计划地加强统计信息自动化建设，提高统计数据处理及统计分析水平，建立健全统计数据库体系。 -/
def norm_6130e969ab9d_5 : Norm := ⟨"各级人民政府", "有计划地加强统计信息自动化建设，提高统计数据处理及统计分析水平，建立健全统计数据库体系", .require⟩
theorem cases_6130e969ab9d_5 : Cases norm_6130e969ab9d_5 .aligned .opposed := obligation _ _

/- 《陕西省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0e26d1
-/
/- 原文节选　第五条　县级以上人民政府应当将草原的保护、建设和利用纳入国民经济和社会发展规划，并将草原保护、建设和管理资金列入本级财政预算。 -/
def norm_f7d01ea47b07_5 : Norm := ⟨"县级以上人民政府", "将草原的保护、建设和利用纳入国民经济和社会发展规划，并将草原保护、建设和管理资金列入本级财政预算", .require⟩
theorem cases_f7d01ea47b07_5 : Cases norm_f7d01ea47b07_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　省人民政府应当加强对榆林、延安以及渭北等草原建设保护重点区域的政策扶持和资金投入，促进生态环境保护与畜牧业协调发展。 -/
def norm_f7d01ea47b07_6 : Norm := ⟨"省人民政府", "加强对榆林、延安以及渭北等草原建设保护重点区域的政策扶持和资金投入，促进生态环境保护与畜牧业协调发展", .require⟩
theorem cases_f7d01ea47b07_6 : Cases norm_f7d01ea47b07_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上人民政府以及有关部门应当组织科学研究和技术推广部门，开展草原科学技术的研究、引进、试验及其推广工作。 -/
def norm_f7d01ea47b07_8 : Norm := ⟨"县级以上人民政府以及有关部门", "组织科学研究和技术推广部门，开展草原科学技术的研究、引进、试验及其推广工作", .require⟩
theorem cases_f7d01ea47b07_8 : Cases norm_f7d01ea47b07_8 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　省草原行政主管部门应当会同有关部门编制全省草原保护、建设、利用规划，报省人民政府批准后实施。 -/
def norm_f7d01ea47b07_15 : Norm := ⟨"省草原行政主管部门", "会同有关部门编制全省草原保护、建设、利用规划，报省人民政府批准后实施", .require⟩
theorem cases_f7d01ea47b07_15 : Cases norm_f7d01ea47b07_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　省草原行政主管部门应当会同统计部门制定草原统计办法。 -/
def norm_f7d01ea47b07_17 : Norm := ⟨"省草原行政主管部门", "会同统计部门制定草原统计办法", .require⟩
theorem cases_f7d01ea47b07_17 : Cases norm_f7d01ea47b07_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级以上草原行政主管部门应当建立健全草原生态监测网，对草原的面积、等级、植被构成、生产能力、自然灾害、生物灾害等草原基本状况实行动态监测，为本级人民政府及其有关部门提供动态监测和预警信息。 -/
def norm_f7d01ea47b07_18 : Norm := ⟨"县级以上草原行政主管部门", "建立健全草原生态监测网，对草原的面积、等级、植被构成、生产能力、自然灾害、生物灾害等草原基本状况实行动态监测，为本级人民政府及其有关部门提供动态监测和预警信息", .require⟩
theorem cases_f7d01ea47b07_18 : Cases norm_f7d01ea47b07_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县级以上人民政府应当鼓励、扶持单位和个人新建、改建、扩建牲畜棚圈、饲草饲料储备等生产设施，改良退化草原，提高草地生产能力。 -/
def norm_f7d01ea47b07_20 : Norm := ⟨"县级以上人民政府", "鼓励、扶持单位和个人新建、改建、扩建牲畜棚圈、饲草饲料储备等生产设施，改良退化草原，提高草地生产能力", .require⟩
theorem cases_f7d01ea47b07_20 : Cases norm_f7d01ea47b07_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级以上人民政府应当有计划地进行草原防灾物资储备和防灾设施建设，确保草原防火、鼠虫害等防治需要。 -/
def norm_f7d01ea47b07_21 : Norm := ⟨"县级以上人民政府", "有计划地进行草原防灾物资储备和防灾设施建设，确保草原防火、鼠虫害等防治需要", .require⟩
theorem cases_f7d01ea47b07_21 : Cases norm_f7d01ea47b07_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县级以上草原行政主管部门应当加强草种生产、加工、检疫、检验的监督管理，采取多种形式扶持草种基地建设，鼓励和支持繁育、选育、引进、推广适合本地条件的优良草品种。 -/
def norm_f7d01ea47b07_22 : Norm := ⟨"县级以上草原行政主管部门", "加强草种生产、加工、检疫、检验的监督管理，采取多种形式扶持草种基地建设，鼓励和支持繁育、选育、引进、推广适合本地条件的优良草品种", .require⟩
theorem cases_f7d01ea47b07_22 : Cases norm_f7d01ea47b07_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　县级以上草原行政主管部门应当加强对草种质量的监督检查，定期对草种质量抽检。 -/
def norm_f7d01ea47b07_29 : Norm := ⟨"县级以上草原行政主管部门", "加强对草种质量的监督检查，定期对草种质量抽检", .require⟩
theorem cases_f7d01ea47b07_29 : Cases norm_f7d01ea47b07_29 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　任何单位和个人不得破坏用于草原建设的围栏、引水工程和草原保护标志等设施。 -/
def norm_f7d01ea47b07_43 : Norm := ⟨"任何单位和个人", "破坏用于草原建设的围栏、引水工程和草原保护标志等设施", .forbid⟩
theorem cases_f7d01ea47b07_43 : Cases norm_f7d01ea47b07_43 .opposed .aligned := prohibition _ _

/- 原文节选　第四十五条　县级以上草原行政主管部门应当做好草原鼠害、病虫害和毒害草的监测预警、调查以及防治工作，组织研究和推广科学防治的办法。 -/
def norm_f7d01ea47b07_45 : Norm := ⟨"县级以上草原行政主管部门", "做好草原鼠害、病虫害和毒害草的监测预警、调查以及防治工作，组织研究和推广科学防治的办法", .require⟩
theorem cases_f7d01ea47b07_45 : Cases norm_f7d01ea47b07_45 .aligned .opposed := obligation _ _

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
-/
/- 原文节选　第十五条　任何单位和个人不得擅自生产、销售未经国家机动车产品主管部门许可生产的机动车型。 -/
def norm_d4eb0b0ee6bd_15 : Norm := ⟨"任何单位和个人", "擅自生产、销售未经国家机动车产品主管部门许可生产的机动车型", .forbid⟩
theorem cases_d4eb0b0ee6bd_15 : Cases norm_d4eb0b0ee6bd_15 .opposed .aligned := prohibition _ _

/- 原文节选　第十九条　单位和个人不得生产、销售设计最高时速、空车质量、外形尺寸不符合国家有关标准的电动自行车、残疾人机动轮椅车等非机动车。 -/
def norm_d4eb0b0ee6bd_19 : Norm := ⟨"单位和个人", "生产、销售设计最高时速、空车质量、外形尺寸不符合国家有关标准的电动自行车、残疾人机动轮椅车等非机动车", .forbid⟩
theorem cases_d4eb0b0ee6bd_19 : Cases norm_d4eb0b0ee6bd_19 .opposed .aligned := prohibition _ _

/- 原文节选　第二十六条　道路管理部门和道路经营单位应当保障道路完好，根据道路等级、交通流量、安全状况以及交通管理的需要，按照国家标准和技术规范的要求在道路上科学设置和完善交通设施，并保持清晰、醒目、完好。 -/
def norm_d4eb0b0ee6bd_26 : Norm := ⟨"道路管理部门和道路经营单位", "保障道路完好，根据道路等级、交通流量、安全状况以及交通管理的需要，按照国家标准和技术规范的要求在道路上科学设置和完善交通设施，并保持清晰、醒目、完好", .require⟩
theorem cases_d4eb0b0ee6bd_26 : Cases norm_d4eb0b0ee6bd_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　道路交通信号设置主管部门应当听取单位和个人的合理建议，定期对道路交通信号设置的科学性进行调研论证，及时更改、调整设置不科学的交通信号。 -/
def norm_d4eb0b0ee6bd_27 : Norm := ⟨"道路交通信号设置主管部门", "听取单位和个人的合理建议，定期对道路交通信号设置的科学性进行调研论证，及时更改、调整设置不科学的交通信号", .require⟩
theorem cases_d4eb0b0ee6bd_27 : Cases norm_d4eb0b0ee6bd_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　县级以上人民政府应当协调组织安全生产监督管理部门、道路管理部门和公安机关交通管理部门，对交通事故易发路段进行实地勘验，提出治理方案，由道路管理部门和道路经营单位进行治理。 -/
def norm_d4eb0b0ee6bd_37 : Norm := ⟨"县级以上人民政府", "协调组织安全生产监督管理部门、道路管理部门和公安机关交通管理部门，对交通事故易发路段进行实地勘验，提出治理方案，由道路管理部门和道路经营单位进行治理", .require⟩
theorem cases_d4eb0b0ee6bd_37 : Cases norm_d4eb0b0ee6bd_37 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　高速公路管理机构和经营单位应当保证高速公路安全防护设施齐全有效，及时清除路面影响交通安全的障碍物。 -/
def norm_d4eb0b0ee6bd_52 : Norm := ⟨"高速公路管理机构和经营单位", "保证高速公路安全防护设施齐全有效，及时清除路面影响交通安全的障碍物", .require⟩
theorem cases_d4eb0b0ee6bd_52 : Cases norm_d4eb0b0ee6bd_52 .aligned .opposed := obligation _ _

/- 原文节选　第七十四条　公安机关交通管理部门应当加强对交通警察的管理，提高交通警察的素质和管理道路交通的水平。 -/
def norm_d4eb0b0ee6bd_74 : Norm := ⟨"公安机关交通管理部门", "加强对交通警察的管理，提高交通警察的素质和管理道路交通的水平", .require⟩
theorem cases_d4eb0b0ee6bd_74 : Cases norm_d4eb0b0ee6bd_74 .aligned .opposed := obligation _ _

/- 《陕西省实施《中华人民共和国防沙治沙法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd5014bfe1497
-/
/- 原文节选　第七条　沙化土地所在地区的县级以上人民政府应当每年向同级人民代表大会或者人民代表大会常务委员会报告防沙治沙工作。 -/
def norm_b330a62c6896_7 : Norm := ⟨"沙化土地所在地区的县级以上人民政府", "每年向同级人民代表大会或者人民代表大会常务委员会报告防沙治沙工作", .require⟩
theorem cases_b330a62c6896_7 : Cases norm_b330a62c6896_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　沙化土地所在地区各级人民政府应当组织有关部门，采取多种形式，开展防沙治沙知识的宣传教育，增强公民的防沙治沙意识，提高公民防沙治沙的能力。 -/
def norm_b330a62c6896_8 : Norm := ⟨"沙化土地所在地区各级人民政府", "组织有关部门，采取多种形式，开展防沙治沙知识的宣传教育，增强公民的防沙治沙意识，提高公民防沙治沙的能力", .require⟩
theorem cases_b330a62c6896_8 : Cases norm_b330a62c6896_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　任何单位和个人不得随意变更经批准的防沙治沙规划。 -/
def norm_b330a62c6896_10 : Norm := ⟨"任何单位和个人", "随意变更经批准的防沙治沙规划", .forbid⟩
theorem cases_b330a62c6896_10 : Cases norm_b330a62c6896_10 .opposed .aligned := prohibition _ _

/- 原文节选　第十一条　沙化土地所在地区的县级以上林业行政主管部门应当建立土地沙化监测系统，按照土地沙化监测技术规程，分类布设监测站点，对沙化土地进行监测，并将监测结果报告本级人民政府和上级林业行政主管部门。 -/
def norm_b330a62c6896_11 : Norm := ⟨"沙化土地所在地区的县级以上林业行政主管部门", "建立土地沙化监测系统，按照土地沙化监测技术规程，分类布设监测站点，对沙化土地进行监测，并将监测结果报告本级人民政府和上级林业行政主管部门", .require⟩
theorem cases_b330a62c6896_11 : Cases norm_b330a62c6896_11 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　沙化土地所在地区的水行政主管部门应当建立沙化土地所在地水资源监测体系，动态监测水量和水质变化，加强对水资源的优化配置和管理，确保水资源高效永续利用。 -/
def norm_b330a62c6896_15 : Norm := ⟨"沙化土地所在地区的水行政主管部门", "建立沙化土地所在地水资源监测体系，动态监测水量和水质变化，加强对水资源的优化配置和管理，确保水资源高效永续利用", .require⟩
theorem cases_b330a62c6896_15 : Cases norm_b330a62c6896_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　沙化土地所在地区的各级人民政府应当鼓励开发利用沼气、太阳能、风能等资源。 -/
def norm_b330a62c6896_16 : Norm := ⟨"沙化土地所在地区的各级人民政府", "鼓励开发利用沼气、太阳能、风能等资源", .require⟩
theorem cases_b330a62c6896_16 : Cases norm_b330a62c6896_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　县级以上人民政府应当支持防沙治沙科学研究和技术推广工作，鼓励科研单位和科技人员开展防沙治沙科学技术研究、技术推广、技术咨询和技术服务。 -/
def norm_b330a62c6896_27 : Norm := ⟨"县级以上人民政府", "支持防沙治沙科学研究和技术推广工作，鼓励科研单位和科技人员开展防沙治沙科学技术研究、技术推广、技术咨询和技术服务", .require⟩
theorem cases_b330a62c6896_27 : Cases norm_b330a62c6896_27 .aligned .opposed := obligation _ _

/- 《陕西省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e3d767dba
-/
/- 原文节选　第三条　各级人民政府应当依照《集会游行示威法》和本办法，保障公民依法行使集会、游行、示威的权利。 -/
def norm_a67d45cffd37_3 : Norm := ⟨"各级人民政府", "依照《集会游行示威法》和本办法，保障公民依法行使集会、游行、示威的权利", .require⟩
theorem cases_a67d45cffd37_3 : Cases norm_a67d45cffd37_3 .aligned .opposed := obligation _ _

/- 《陕西省实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b266ce84b08b1
-/
/- 原文节选　第九条　省人民政府应当将专门教育发展和专门学校建设纳入经济社会发展规划，统筹专门学校规划和建设。 -/
def norm_77f92a76a749_9 : Norm := ⟨"省人民政府", "将专门教育发展和专门学校建设纳入经济社会发展规划，统筹专门学校规划和建设", .require⟩
theorem cases_77f92a76a749_9 : Cases norm_77f92a76a749_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上人民政府应当依法成立专门教育指导委员会，负责开展专门学校入校和离校评估，研究确定专门学校教学、管理等相关工作。 -/
def norm_77f92a76a749_10 : Norm := ⟨"县级以上人民政府", "依法成立专门教育指导委员会，负责开展专门学校入校和离校评估，研究确定专门学校教学、管理等相关工作", .require⟩
theorem cases_77f92a76a749_10 : Cases norm_77f92a76a749_10 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　学校应当配备专职或者兼职的心理健康教育教师，开设心理健康课程，对未成年学生进行心理健康教育与辅导。 -/
def norm_77f92a76a749_14 : Norm := ⟨"学校", "配备专职或者兼职的心理健康教育教师，开设心理健康课程，对未成年学生进行心理健康教育与辅导", .require⟩
theorem cases_77f92a76a749_14 : Cases norm_77f92a76a749_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　教育部门应当会同公安、司法行政等部门建立健全学生欺凌防控制度。 -/
def norm_77f92a76a749_15 : Norm := ⟨"教育部门", "会同公安、司法行政等部门建立健全学生欺凌防控制度", .require⟩
theorem cases_77f92a76a749_15 : Cases norm_77f92a76a749_15 .aligned .opposed := obligation _ _

/- 《陕西省封山禁牧条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201743438e3467a63
-/
/- 原文节选　第十七条　县级以上人民政府及其有关部门应当加强封山禁牧区域内农村产业结构调整，引导、扶持适宜当地发展的产业，促进农民增收和当地经济发展。 -/
def norm_75cde207c4a6_17 : Norm := ⟨"县级以上人民政府及其有关部门", "加强封山禁牧区域内农村产业结构调整，引导、扶持适宜当地发展的产业，促进农民增收和当地经济发展", .require⟩
theorem cases_75cde207c4a6_17 : Cases norm_75cde207c4a6_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级以上人民政府应当增加林地、草地等建设投入，支持、鼓励单位和个人采取补播、补种、围栏等措施，改良、培育林地和草地，恢复生态植被。 -/
def norm_75cde207c4a6_18 : Norm := ⟨"县级以上人民政府", "增加林地、草地等建设投入，支持、鼓励单位和个人采取补播、补种、围栏等措施，改良、培育林地和草地，恢复生态植被", .require⟩
theorem cases_75cde207c4a6_18 : Cases norm_75cde207c4a6_18 .aligned .opposed := obligation _ _

/- 《陕西省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd50af097164f
-/
/- 原文节选　第三条　各级人民政府应当实施积极的就业政策，坚持劳动者自主择业、市场调节就业、政府促进就业的方针，统筹城乡就业，以创业带动就业，扶持困难群体就业，多渠道扩大就业。 -/
def norm_561be661a124_3 : Norm := ⟨"各级人民政府", "实施积极的就业政策，坚持劳动者自主择业、市场调节就业、政府促进就业的方针，统筹城乡就业，以创业带动就业，扶持困难群体就业，多渠道扩大就业", .require⟩
theorem cases_561be661a124_3 : Cases norm_561be661a124_3 .aligned .opposed := obligation _ _

/- 原文节选　第四条　县级以上人民政府应当将扩大就业作为经济和社会发展的重要目标，纳入国民经济和社会发展规划，制定促进就业的中长期规划和年度工作计划并组织实施。 -/
def norm_561be661a124_4 : Norm := ⟨"县级以上人民政府", "将扩大就业作为经济和社会发展的重要目标，纳入国民经济和社会发展规划，制定促进就业的中长期规划和年度工作计划并组织实施", .require⟩
theorem cases_561be661a124_4 : Cases norm_561be661a124_4 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县级以上人民政府应当统筹协调产业政策和就业政策，通过发展经济和调整产业结构，鼓励发展劳动密集型产业、服务业，支持非公有制经济和中小企业发展，扩大国内外贸易和对外劳务合作，引导农村富余劳动力有序转移就业，促进城乡劳动者多渠道、多形式就业。 -/
def norm_561be661a124_9 : Norm := ⟨"县级以上人民政府", "统筹协调产业政策和就业政策，通过发展经济和调整产业结构，鼓励发展劳动密集型产业、服务业，支持非公有制经济和中小企业发展，扩大国内外贸易和对外劳务合作，引导农村富余劳动力有序转移就业，促进城乡劳动者多渠道、多形式就业", .require⟩
theorem cases_561be661a124_9 : Cases norm_561be661a124_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县级以上人民政府应当根据就业状况和就业工作目标，在财政预算中安排就业专项资金，加大资金投入，保证落实相应的配套资金。 -/
def norm_561be661a124_11 : Norm := ⟨"县级以上人民政府", "根据就业状况和就业工作目标，在财政预算中安排就业专项资金，加大资金投入，保证落实相应的配套资金", .require⟩
theorem cases_561be661a124_11 : Cases norm_561be661a124_11 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　各级人民政府应当统筹规划残疾人就业，为残疾人就业创造条件，保障残疾人的就业权利。 -/
def norm_561be661a124_17 : Norm := ⟨"各级人民政府", "统筹规划残疾人就业，为残疾人就业创造条件，保障残疾人的就业权利", .require⟩
theorem cases_561be661a124_17 : Cases norm_561be661a124_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级以上人民政府应当建立和完善统一开放、竞争有序的人力资源市场，规范人力资源市场秩序，为劳动者和用人单位提供服务。 -/
def norm_561be661a124_21 : Norm := ⟨"县级以上人民政府", "建立和完善统一开放、竞争有序的人力资源市场，规范人力资源市场秩序，为劳动者和用人单位提供服务", .require⟩
theorem cases_561be661a124_21 : Cases norm_561be661a124_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县级以上人民政府应当完善公共就业服务体系，规范人力资源市场中介服务，强化基层就业指导服务，鼓励社会各方面依法开展就业服务活动，建立覆盖城乡的就业服务体系。 -/
def norm_561be661a124_22 : Norm := ⟨"县级以上人民政府", "完善公共就业服务体系，规范人力资源市场中介服务，强化基层就业指导服务，鼓励社会各方面依法开展就业服务活动，建立覆盖城乡的就业服务体系", .require⟩
theorem cases_561be661a124_22 : Cases norm_561be661a124_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级以上人民政府应当建立统一规范的公共就业服务机构和场所，健全基层就业和社会保障工作机构，配备必要的工作人员和设备，推进公共就业服务信息化建设，并将所需经费纳入本级财政预算。 -/
def norm_561be661a124_23 : Norm := ⟨"县级以上人民政府", "建立统一规范的公共就业服务机构和场所，健全基层就业和社会保障工作机构，配备必要的工作人员和设备，推进公共就业服务信息化建设，并将所需经费纳入本级财政预算", .require⟩
theorem cases_561be661a124_23 : Cases norm_561be661a124_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　人力资源中介服务机构应当诚信服务，守法经营，在服务场所醒目位置放置许可证、营业执照等证件，标明服务项目、收费标准，公示从业人员姓名、照片等信息，公布投诉举报电话，并建立服务台账，记录服务对象、服务过程、服务结果和收费情况。 -/
def norm_561be661a124_29 : Norm := ⟨"人力资源中介服务机构", "诚信服务，守法经营，在服务场所醒目位置放置许可证、营业执照等证件，标明服务项目、收费标准，公示从业人员姓名、照片等信息，公布投诉举报电话，并建立服务台账，记录服务对象、服务过程、服务结果和收费情况", .require⟩
theorem cases_561be661a124_29 : Cases norm_561be661a124_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　县级以上人民政府应当建立失业预警制度，加强失业动态监测，制定应对规模失业的调控预案，及时采取专项政策措施，有效预防、调节和控制失业。 -/
def norm_561be661a124_32 : Norm := ⟨"县级以上人民政府", "建立失业预警制度，加强失业动态监测，制定应对规模失业的调控预案，及时采取专项政策措施，有效预防、调节和控制失业", .require⟩
theorem cases_561be661a124_32 : Cases norm_561be661a124_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　各级人民政府应当优化创业环境，落实相关优惠政策，简化办事程序，提高工作效率，为劳动者自主创业、自谋职业提供便利。 -/
def norm_561be661a124_33 : Norm := ⟨"各级人民政府", "优化创业环境，落实相关优惠政策，简化办事程序，提高工作效率，为劳动者自主创业、自谋职业提供便利", .require⟩
theorem cases_561be661a124_33 : Cases norm_561be661a124_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　县级以上人民政府应当积极筹措资金，建立创业促就业小额贷款担保基金制度，为创业人员贷款提供担保和贴息支持。 -/
def norm_561be661a124_36 : Norm := ⟨"县级以上人民政府", "积极筹措资金，建立创业促就业小额贷款担保基金制度，为创业人员贷款提供担保和贴息支持", .require⟩
theorem cases_561be661a124_36 : Cases norm_561be661a124_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　县级以上人力资源和社会保障行政部门和其他有关部门应当为创业人员提供法律政策咨询、市场信息、技术指导、创业培训、融资等服务。 -/
def norm_561be661a124_37 : Norm := ⟨"县级以上人力资源和社会保障行政部门和其他有关部门", "为创业人员提供法律政策咨询、市场信息、技术指导、创业培训、融资等服务", .require⟩
theorem cases_561be661a124_37 : Cases norm_561be661a124_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　县级以上人民政府应当依托本级公共就业服务机构，通过建立创业孵化基地、小额贷款信用社区、指导服务平台等措施，完善创业服务体系。 -/
def norm_561be661a124_38 : Norm := ⟨"县级以上人民政府", "依托本级公共就业服务机构，通过建立创业孵化基地、小额贷款信用社区、指导服务平台等措施，完善创业服务体系", .require⟩
theorem cases_561be661a124_38 : Cases norm_561be661a124_38 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　县级以上人民政府应当大力发展职业教育，鼓励和支持职业学校、职业培训机构和用人单位依法开展就业前培训、在职培训、再就业培训、创业培训，促进劳动者提高职业技能，增强就业能力和创业能力。 -/
def norm_561be661a124_39 : Norm := ⟨"县级以上人民政府", "大力发展职业教育，鼓励和支持职业学校、职业培训机构和用人单位依法开展就业前培训、在职培训、再就业培训、创业培训，促进劳动者提高职业技能，增强就业能力和创业能力", .require⟩
theorem cases_561be661a124_39 : Cases norm_561be661a124_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　县级以上人民政府应当根据当地经济社会发展和市场需求，制定并实施职业能力开发计划。 -/
def norm_561be661a124_40 : Norm := ⟨"县级以上人民政府", "根据当地经济社会发展和市场需求，制定并实施职业能力开发计划", .require⟩
theorem cases_561be661a124_40 : Cases norm_561be661a124_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　县级以上人民政府应当根据市场需求和产业发展方向，整合职业教育培训资源，合理利用和严格管理投入的职业培训财政资金，鼓励和支持有关职业学校、职业培训机构和用人单位横向联合，开展职业培训。 -/
def norm_561be661a124_41 : Norm := ⟨"县级以上人民政府", "根据市场需求和产业发展方向，整合职业教育培训资源，合理利用和严格管理投入的职业培训财政资金，鼓励和支持有关职业学校、职业培训机构和用人单位横向联合，开展职业培训", .require⟩
theorem cases_561be661a124_41 : Cases norm_561be661a124_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　县级以上人民政府应当建立完善就业见习制度，帮助高等院校离校未就业毕业生提升就业能力，实现就业。 -/
def norm_561be661a124_44 : Norm := ⟨"县级以上人民政府", "建立完善就业见习制度，帮助高等院校离校未就业毕业生提升就业能力，实现就业", .require⟩
theorem cases_561be661a124_44 : Cases norm_561be661a124_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　县级以上人力资源和社会保障行政部门应当根据本地区产业发展需要，多渠道筹集资金，建立布局合理、面向社会提供技能训练和技能鉴定服务的公共实训基地。 -/
def norm_561be661a124_45 : Norm := ⟨"县级以上人力资源和社会保障行政部门", "根据本地区产业发展需要，多渠道筹集资金，建立布局合理、面向社会提供技能训练和技能鉴定服务的公共实训基地", .require⟩
theorem cases_561be661a124_45 : Cases norm_561be661a124_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　县级以上人力资源和社会保障行政部门应当依法组织职业技能考核鉴定工作，为劳动者取得职业资格提供服务。 -/
def norm_561be661a124_46 : Norm := ⟨"县级以上人力资源和社会保障行政部门", "依法组织职业技能考核鉴定工作，为劳动者取得职业资格提供服务", .require⟩
theorem cases_561be661a124_46 : Cases norm_561be661a124_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　各级人民政府应当建立健全就业援助制度，采取税费减免、贷款贴息、社会保险补贴、岗位补贴和安置公益性岗位等办法和途径，对有就业愿望和劳动能力的就业困难人员实行优先扶持和重点帮助。 -/
def norm_561be661a124_48 : Norm := ⟨"各级人民政府", "建立健全就业援助制度，采取税费减免、贷款贴息、社会保险补贴、岗位补贴和安置公益性岗位等办法和途径，对有就业愿望和劳动能力的就业困难人员实行优先扶持和重点帮助", .require⟩
theorem cases_561be661a124_48 : Cases norm_561be661a124_48 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　各级人民政府应当采取政府出资、政策扶持或者社会筹资等多种形式开发公益性岗位，优先安排符合岗位要求的就业困难人员就业。 -/
def norm_561be661a124_51 : Norm := ⟨"各级人民政府", "采取政府出资、政策扶持或者社会筹资等多种形式开发公益性岗位，优先安排符合岗位要求的就业困难人员就业", .require⟩
theorem cases_561be661a124_51 : Cases norm_561be661a124_51 .aligned .opposed := obligation _ _

/- 原文节选　第五十四条　县级以上人民政府应当将城镇新增劳动力就业、高等院校毕业生就业、就业困难人员就业和农业富余劳动力转移就业，以及控制失业率、小额担保贷款工作等纳入政府目标责任考核的重要内容，对所属的有关部门和下级人民政府进行考核。 -/
def norm_561be661a124_54 : Norm := ⟨"县级以上人民政府", "将城镇新增劳动力就业、高等院校毕业生就业、就业困难人员就业和农业富余劳动力转移就业，以及控制失业率、小额担保贷款工作等纳入政府目标责任考核的重要内容，对所属的有关部门和下级人民政府进行考核", .require⟩
theorem cases_561be661a124_54 : Cases norm_561be661a124_54 .aligned .opposed := obligation _ _

/- 《陕西省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019347a4d6c67480
-/
/- 原文节选　第四条　县级以上人民政府应当把构建和谐劳动关系纳入国民经济和社会发展规划，支持工会依法实施工会劳动法律监督。 -/
def norm_30978083a6d0_4 : Norm := ⟨"县级以上人民政府", "把构建和谐劳动关系纳入国民经济和社会发展规划，支持工会依法实施工会劳动法律监督", .require⟩
theorem cases_30978083a6d0_4 : Cases norm_30978083a6d0_4 .aligned .opposed := obligation _ _

/- 原文节选　第八条　用人单位应当遵守劳动法律法规，自觉接受并配合工会依法实施劳动法律监督，完善劳动纠纷协商调解制度，加强对劳动纠纷的事前预防和协商解决。 -/
def norm_30978083a6d0_8 : Norm := ⟨"用人单位", "遵守劳动法律法规，自觉接受并配合工会依法实施劳动法律监督，完善劳动纠纷协商调解制度，加强对劳动纠纷的事前预防和协商解决", .require⟩
theorem cases_30978083a6d0_8 : Cases norm_30978083a6d0_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　用人单位应当保障本单位工会劳动法律监督员依法履行职责所需要的必要条件。 -/
def norm_30978083a6d0_22 : Norm := ⟨"用人单位", "保障本单位工会劳动法律监督员依法履行职责所需要的必要条件", .require⟩
theorem cases_30978083a6d0_22 : Cases norm_30978083a6d0_22 .aligned .opposed := obligation _ _

/- 《陕西省延安革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33012842859
-/
/- 原文节选　第六条　省人民政府应当对延安革命旧址保护给予经费支持。 -/
def norm_d3a5f625d69f_6 : Norm := ⟨"省人民政府", "对延安革命旧址保护给予经费支持", .require⟩
theorem cases_d3a5f625d69f_6 : Cases norm_d3a5f625d69f_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　各级人民政府应当加强对延安革命旧址思想内涵和时代价值的研究阐释，弘扬革命传统，传承革命文化。 -/
def norm_d3a5f625d69f_9 : Norm := ⟨"各级人民政府", "加强对延安革命旧址思想内涵和时代价值的研究阐释，弘扬革命传统，传承革命文化", .require⟩
theorem cases_d3a5f625d69f_9 : Cases norm_d3a5f625d69f_9 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　省文物行政主管部门应当将延安革命旧址纳入全省革命文物名录，向社会公布。 -/
def norm_d3a5f625d69f_13 : Norm := ⟨"省文物行政主管部门", "将延安革命旧址纳入全省革命文物名录，向社会公布", .require⟩
theorem cases_d3a5f625d69f_13 : Cases norm_d3a5f625d69f_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　各级人民政府及其有关部门应当加强对延安革命旧址及其承载的革命历史和革命文化的研究，梳理、编纂和出版延安革命旧址相关资料和书籍，挖掘延安革命旧址的价值内涵。 -/
def norm_d3a5f625d69f_28 : Norm := ⟨"各级人民政府及其有关部门", "加强对延安革命旧址及其承载的革命历史和革命文化的研究，梳理、编纂和出版延安革命旧址相关资料和书籍，挖掘延安革命旧址的价值内涵", .require⟩
theorem cases_d3a5f625d69f_28 : Cases norm_d3a5f625d69f_28 .aligned .opposed := obligation _ _

/- 《陕西省建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4f9bae2b2c35
-/
/- 原文节选　第四条　县级以上人民政府应当加强对本行政区域内的建筑保护工作的领导，完善保护制度和措施，落实保护责任，并将所需经费纳入财政预算。 -/
def norm_08393770acca_4 : Norm := ⟨"县级以上人民政府", "加强对本行政区域内的建筑保护工作的领导，完善保护制度和措施，落实保护责任，并将所需经费纳入财政预算", .require⟩
theorem cases_08393770acca_4 : Cases norm_08393770acca_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级以上人民政府及其有关部门应当加强对建筑保护的宣传。 -/
def norm_08393770acca_7 : Norm := ⟨"县级以上人民政府及其有关部门", "加强对建筑保护的宣传", .require⟩
theorem cases_08393770acca_7 : Cases norm_08393770acca_7 .aligned .opposed := obligation _ _

/- 《陕西省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb53d07f96
-/
/- 原文节选　第十条　建筑市场的各级行政管理部门及其工作人员应当认真履行职责，公正廉洁，秉公执法，提高效率，搞好服务。 -/
def norm_7e62a9b07b49_10 : Norm := ⟨"建筑市场的各级行政管理部门及其工作人员", "认真履行职责，公正廉洁，秉公执法，提高效率，搞好服务", .require⟩
theorem cases_7e62a9b07b49_10 : Cases norm_7e62a9b07b49_10 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　建筑施工企业应当对从事质检、安全、资料管理等人员进行岗前培训和考核。 -/
def norm_7e62a9b07b49_16 : Norm := ⟨"建筑施工企业", "对从事质检、安全、资料管理等人员进行岗前培训和考核", .require⟩
theorem cases_7e62a9b07b49_16 : Cases norm_7e62a9b07b49_16 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　监理单位不得与承包单位和材料、设备供应单位有隶属关系或者其他利害关系。 -/
def norm_7e62a9b07b49_41 : Norm := ⟨"监理单位", "与承包单位和材料、设备供应单位有隶属关系或者其他利害关系", .forbid⟩
theorem cases_7e62a9b07b49_41 : Cases norm_7e62a9b07b49_41 .opposed .aligned := prohibition _ _

end LocalLaw.Duty
