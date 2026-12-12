import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《四川省《中华人民共和国中小企业促进法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c84c831859ed
-/
/- 原文节选　第七条　省人民政府统计部门应当会同其他相关部门完善中小企业统计监测制度，为中小企业扶持政策的制定与调整提供决策参考。 -/
def norm_34ba5e16deec_7 : Norm := ⟨"省人民政府统计部门", "会同其他相关部门完善中小企业统计监测制度，为中小企业扶持政策的制定与调整提供决策参考", .require⟩
theorem cases_34ba5e16deec_7 : Cases norm_34ba5e16deec_7 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　税务部门应当按照国家规定优化税收征管和纳税服务，全面落实有关税收优惠政策，减轻小型微型企业税收负担。 -/
def norm_34ba5e16deec_15 : Norm := ⟨"税务部门", "按照国家规定优化税收征管和纳税服务，全面落实有关税收优惠政策，减轻小型微型企业税收负担", .require⟩
theorem cases_34ba5e16deec_15 : Cases norm_34ba5e16deec_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　省人民政府应当建立并完善中小企业政府性融资担保体系。 -/
def norm_34ba5e16deec_17 : Norm := ⟨"省人民政府", "建立并完善中小企业政府性融资担保体系", .require⟩
theorem cases_34ba5e16deec_17 : Cases norm_34ba5e16deec_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　金融管理部门应当落实国家制定的小型微型企业金融服务差异化监管政策，合理提高小型微型企业不良贷款容忍度，引导金融机构增加小型微型企业融资规模和比重。 -/
def norm_34ba5e16deec_24 : Norm := ⟨"金融管理部门", "落实国家制定的小型微型企业金融服务差异化监管政策，合理提高小型微型企业不良贷款容忍度，引导金融机构增加小型微型企业融资规模和比重", .require⟩
theorem cases_34ba5e16deec_24 : Cases norm_34ba5e16deec_24 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　地方各级人民政府应当根据中小企业发展的需要，在国土空间规划中为其安排必要的用地和设施。 -/
def norm_34ba5e16deec_45 : Norm := ⟨"地方各级人民政府", "根据中小企业发展的需要，在国土空间规划中为其安排必要的用地和设施", .require⟩
theorem cases_34ba5e16deec_45 : Cases norm_34ba5e16deec_45 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　省人民政府应当委托第三方机构定期开展中小企业发展环境评估，推动建立健全中小企业发展评估指标体系。 -/
def norm_34ba5e16deec_53 : Norm := ⟨"省人民政府", "委托第三方机构定期开展中小企业发展环境评估，推动建立健全中小企业发展评估指标体系", .require⟩
theorem cases_34ba5e16deec_53 : Cases norm_34ba5e16deec_53 .aligned .opposed := obligation _ _

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016436069cac5eb8
-/
/- 原文节选　第八条　代表应当按时出席本级人民代表大会会议。 -/
def norm_2b47bed82cb9_8 : Norm := ⟨"代表", "按时出席本级人民代表大会会议", .require⟩
theorem cases_2b47bed82cb9_8 : Cases norm_2b47bed82cb9_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　代表应当依法履行代表职责、执行代表职务，充分发挥代表作用。 -/
def norm_2b47bed82cb9_25 : Norm := ⟨"代表", "依法履行代表职责、执行代表职务，充分发挥代表作用", .require⟩
theorem cases_2b47bed82cb9_25 : Cases norm_2b47bed82cb9_25 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　县级以上的地方各级人民代表大会常务委员会应当采取多种方式同本级人民代表大会代表保持联系，扩大代表对本级人民代表大会常务委员会活动的参与。 -/
def norm_2b47bed82cb9_43 : Norm := ⟨"县级以上的地方各级人民代表大会常务委员会", "采取多种方式同本级人民代表大会代表保持联系，扩大代表对本级人民代表大会常务委员会活动的参与", .require⟩
theorem cases_2b47bed82cb9_43 : Cases norm_2b47bed82cb9_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　县级以上的地方各级人民代表大会常务委员会应当有计划地组织代表参加履职学习，协助代表全面熟悉人民代表大会制度、掌握履行代表职务所需的法律知识和其他专业知识。 -/
def norm_2b47bed82cb9_46 : Norm := ⟨"县级以上的地方各级人民代表大会常务委员会", "有计划地组织代表参加履职学习，协助代表全面熟悉人民代表大会制度、掌握履行代表职务所需的法律知识和其他专业知识", .require⟩
theorem cases_2b47bed82cb9_46 : Cases norm_2b47bed82cb9_46 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　代表应当采取多种方式经常听取人民群众对代表履职的意见，回答原选区选民或者原选举单位对代表工作和代表活动的询问，接受监督。 -/
def norm_2b47bed82cb9_52 : Norm := ⟨"代表", "采取多种方式经常听取人民群众对代表履职的意见，回答原选区选民或者原选举单位对代表工作和代表活动的询问，接受监督", .require⟩
theorem cases_2b47bed82cb9_52 : Cases norm_2b47bed82cb9_52 .aligned .opposed := obligation _ _

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd8a122c4f8d
-/
/- 原文节选　第五十二条　公民不得同时担任两个以上无隶属关系的行政区域的人民代表大会代表。 -/
def norm_9dd5f7b353fc_52 : Norm := ⟨"公民", "同时担任两个以上无隶属关系的行政区域的人民代表大会代表", .forbid⟩
theorem cases_9dd5f7b353fc_52 : Cases norm_9dd5f7b353fc_52 .opposed .aligned := prohibition _ _

/- 《四川省《中华人民共和国公路法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823a91065ca
-/
/- 原文节选　第七条　交通行政主管部门应当将依法批准的公路规划及其实施情况向社会公开，自觉接受社会监督。 -/
def norm_2767d51d3de0_7 : Norm := ⟨"交通行政主管部门", "将依法批准的公路规划及其实施情况向社会公开，自觉接受社会监督", .require⟩
theorem cases_2767d51d3de0_7 : Cases norm_2767d51d3de0_7 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级以上地方人民政府交通行政主管部门和有关监督管理部门应当加强公路建设的监督管理，维护公路建设市场秩序，依法查处公路建设中的违法、违规行为。 -/
def norm_2767d51d3de0_12 : Norm := ⟨"县级以上地方人民政府交通行政主管部门和有关监督管理部门", "加强公路建设的监督管理，维护公路建设市场秩序，依法查处公路建设中的违法、违规行为", .require⟩
theorem cases_2767d51d3de0_12 : Cases norm_2767d51d3de0_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　公路管理机构应当按照国务院交通行政主管部门规定的技术规范和操作规程要求，及时组织对公路进行养护。 -/
def norm_2767d51d3de0_21 : Norm := ⟨"公路管理机构", "按照国务院交通行政主管部门规定的技术规范和操作规程要求，及时组织对公路进行养护", .require⟩
theorem cases_2767d51d3de0_21 : Cases norm_2767d51d3de0_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　公路管理机构应当按照国家和省有关标准规范，建立公路养护巡查制度和养护维修信息档案，设立养护公示牌，公示养护责任单位名称、养护路段以及报修和投诉电话。 -/
def norm_2767d51d3de0_23 : Norm := ⟨"公路管理机构", "按照国家和省有关标准规范，建立公路养护巡查制度和养护维修信息档案，设立养护公示牌，公示养护责任单位名称、养护路段以及报修和投诉电话", .require⟩
theorem cases_2767d51d3de0_23 : Cases norm_2767d51d3de0_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　公路管理机构应当向社会公示公路养护大修、中修等工程作业及路况信息。 -/
def norm_2767d51d3de0_24 : Norm := ⟨"公路管理机构", "向社会公示公路养护大修、中修等工程作业及路况信息", .require⟩
theorem cases_2767d51d3de0_24 : Cases norm_2767d51d3de0_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　公路管理机构应当定期组织对养护的公路桥梁进行检查。 -/
def norm_2767d51d3de0_25 : Norm := ⟨"公路管理机构", "定期组织对养护的公路桥梁进行检查", .require⟩
theorem cases_2767d51d3de0_25 : Cases norm_2767d51d3de0_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　交通行政主管部门和审计部门应当依法加强对经营性收费公路经营者的管理和财务收支状况的监督检查，督促其履行公路养护义务，提高服务水平。 -/
def norm_2767d51d3de0_33 : Norm := ⟨"交通行政主管部门和审计部门", "依法加强对经营性收费公路经营者的管理和财务收支状况的监督检查，督促其履行公路养护义务，提高服务水平", .require⟩
theorem cases_2767d51d3de0_33 : Cases norm_2767d51d3de0_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　交通行政主管部门应当建立健全收费公路路况考核和监管机制。 -/
def norm_2767d51d3de0_38 : Norm := ⟨"交通行政主管部门", "建立健全收费公路路况考核和监管机制", .require⟩
theorem cases_2767d51d3de0_38 : Cases norm_2767d51d3de0_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　县级以上地方人民政府交通行政主管部门及其公路管理机构应当对可能引发公路突发事件的危险源、危险区域进行调查、登记、风险评估，定期进行检查、监控，并及时采取或通知有关单位采取安全防范措施。 -/
def norm_2767d51d3de0_43 : Norm := ⟨"县级以上地方人民政府交通行政主管部门及其公路管理机构", "对可能引发公路突发事件的危险源、危险区域进行调查、登记、风险评估，定期进行检查、监控，并及时采取或通知有关单位采取安全防范措施", .require⟩
theorem cases_2767d51d3de0_43 : Cases norm_2767d51d3de0_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　县级以上地方人民政府交通行政主管部门及其公路管理机构应当定期组织公路建设、养护和经营管理单位进行公路突发事件应急预案演练。 -/
def norm_2767d51d3de0_44 : Norm := ⟨"县级以上地方人民政府交通行政主管部门及其公路管理机构", "定期组织公路建设、养护和经营管理单位进行公路突发事件应急预案演练", .require⟩
theorem cases_2767d51d3de0_44 : Cases norm_2767d51d3de0_44 .aligned .opposed := obligation _ _

/- 《四川省《中华人民共和国农村土地承包法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5b4a552f95
-/
/- 原文节选　第四条　县级以上地方人民政府应当加强对农村土地承包管理工作的领导，依法维护农村土地承包关系的长期稳定，保护农村土地承包当事人的合法权益。 -/
def norm_80fe59cdfa5f_4 : Norm := ⟨"县级以上地方人民政府", "加强对农村土地承包管理工作的领导，依法维护农村土地承包关系的长期稳定，保护农村土地承包当事人的合法权益", .require⟩
theorem cases_80fe59cdfa5f_4 : Cases norm_80fe59cdfa5f_4 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　县级以上地方人民政府应当按照国家有关规定，建立工商企业等社会资本通过流转取得土地经营权的资格审查、项目审核和风险防范制度，并实行分级审批。 -/
def norm_80fe59cdfa5f_34 : Norm := ⟨"县级以上地方人民政府", "按照国家有关规定，建立工商企业等社会资本通过流转取得土地经营权的资格审查、项目审核和风险防范制度，并实行分级审批", .require⟩
theorem cases_80fe59cdfa5f_34 : Cases norm_80fe59cdfa5f_34 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　县级以上地方人民政府应当支持建立健全土地经营权流转市场或者农村产权交易市场，及时公布流转供求信息，提供业务指导和服务，引导土地经营权依法有序流转。 -/
def norm_80fe59cdfa5f_40 : Norm := ⟨"县级以上地方人民政府", "支持建立健全土地经营权流转市场或者农村产权交易市场，及时公布流转供求信息，提供业务指导和服务，引导土地经营权依法有序流转", .require⟩
theorem cases_80fe59cdfa5f_40 : Cases norm_80fe59cdfa5f_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　县级以上地方人民政府应当建立完善农村土地承包合同、土地经营权流转、不动产登记等相关信息采集、传输、共享机制，加强数据安全和隐私保护，提升农村土地承包经营管理工作数字化、信息化水平。 -/
def norm_80fe59cdfa5f_42 : Norm := ⟨"县级以上地方人民政府", "建立完善农村土地承包合同、土地经营权流转、不动产登记等相关信息采集、传输、共享机制，加强数据安全和隐私保护，提升农村土地承包经营管理工作数字化、信息化水平", .require⟩
theorem cases_80fe59cdfa5f_42 : Cases norm_80fe59cdfa5f_42 .aligned .opposed := obligation _ _

/- 《四川省《中华人民共和国农民专业合作社法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2925a4ca33b1
-/
/- 原文节选　第六条　县级以上地方人民政府应当建立农民专业合作社工作综合协调机制，制定并落实扶持政策措施，统筹指导、协调、推动农民专业合作社的建设和发展。 -/
def norm_9c84d3cee64d_6 : Norm := ⟨"县级以上地方人民政府", "建立农民专业合作社工作综合协调机制，制定并落实扶持政策措施，统筹指导、协调、推动农民专业合作社的建设和发展", .require⟩
theorem cases_9c84d3cee64d_6 : Cases norm_9c84d3cee64d_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　地方各级人民政府应当指导农民专业合作社规范发展，健全运行管理制度，提高民主管理水平，完善与其成员的利益联结机制，提升农民专业合作社服务带动能力。 -/
def norm_9c84d3cee64d_8 : Norm := ⟨"地方各级人民政府", "指导农民专业合作社规范发展，健全运行管理制度，提高民主管理水平，完善与其成员的利益联结机制，提升农民专业合作社服务带动能力", .require⟩
theorem cases_9c84d3cee64d_8 : Cases norm_9c84d3cee64d_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县级以上地方人民政府农业农村主管部门应当建立健全农民专业合作社辅导员制度，规范辅导员选聘、培训、考核等工作。 -/
def norm_9c84d3cee64d_9 : Norm := ⟨"县级以上地方人民政府农业农村主管部门", "建立健全农民专业合作社辅导员制度，规范辅导员选聘、培训、考核等工作", .require⟩
theorem cases_9c84d3cee64d_9 : Cases norm_9c84d3cee64d_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　农民专业合作社行业协会应当加强行业自律和诚信建设，为农民专业合作社提供培训、咨询、维权等服务，引导其规范运行、健康发展。 -/
def norm_9c84d3cee64d_10 : Norm := ⟨"农民专业合作社行业协会", "加强行业自律和诚信建设，为农民专业合作社提供培训、咨询、维权等服务，引导其规范运行、健康发展", .require⟩
theorem cases_9c84d3cee64d_10 : Cases norm_9c84d3cee64d_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县级以上地方人民政府农业农村等主管部门应当加强农民专业合作社信息服务网络建设，提供公共政策咨询，收集和发布农产品价格、市场供求、科技服务等信息。 -/
def norm_9c84d3cee64d_22 : Norm := ⟨"县级以上地方人民政府农业农村等主管部门", "加强农民专业合作社信息服务网络建设，提供公共政策咨询，收集和发布农产品价格、市场供求、科技服务等信息", .require⟩
theorem cases_9c84d3cee64d_22 : Cases norm_9c84d3cee64d_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级以上地方人民政府农业农村等主管部门应当将农民专业合作社人才队伍建设纳入乡村人才队伍建设工程和农村实用人才建设规划，定期组织农民专业合作社负责人及骨干成员进行相关产业政策、法律知识、生产技术、经营管理知识的培训。 -/
def norm_9c84d3cee64d_25 : Norm := ⟨"县级以上地方人民政府农业农村等主管部门", "将农民专业合作社人才队伍建设纳入乡村人才队伍建设工程和农村实用人才建设规划，定期组织农民专业合作社负责人及骨干成员进行相关产业政策、法律知识、生产技术、经营管理知识的培训", .require⟩
theorem cases_9c84d3cee64d_25 : Cases norm_9c84d3cee64d_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　县级以上地方人民政府农业农村等主管部门应当鼓励农民专业合作社发展现代农业，参与农业园区建设，结合本地粮油、生猪、果菜茶、中药材、特色种养殖等优势产业研发新产品及加工品，延伸产业链，提高产品附加值。 -/
def norm_9c84d3cee64d_27 : Norm := ⟨"县级以上地方人民政府农业农村等主管部门", "鼓励农民专业合作社发展现代农业，参与农业园区建设，结合本地粮油、生猪、果菜茶、中药材、特色种养殖等优势产业研发新产品及加工品，延伸产业链，提高产品附加值", .require⟩
theorem cases_9c84d3cee64d_27 : Cases norm_9c84d3cee64d_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县级以上地方人民政府应当安排财政资金，支持农民专业合作社开展信息、培训、农产品标准与认证、农业生产基础设施建设、市场营销和技术推广等服务。 -/
def norm_9c84d3cee64d_30 : Norm := ⟨"县级以上地方人民政府", "安排财政资金，支持农民专业合作社开展信息、培训、农产品标准与认证、农业生产基础设施建设、市场营销和技术推广等服务", .require⟩
theorem cases_9c84d3cee64d_30 : Cases norm_9c84d3cee64d_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　政策性金融机构应当按照国家有关规定，采取多种形式，为农民专业合作社提供资金支持和金融服务。 -/
def norm_9c84d3cee64d_31 : Norm := ⟨"政策性金融机构", "按照国家有关规定，采取多种形式，为农民专业合作社提供资金支持和金融服务", .require⟩
theorem cases_9c84d3cee64d_31 : Cases norm_9c84d3cee64d_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　政府性融资担保机构应当为符合条件的农民专业合作社申请贷款提供担保服务。 -/
def norm_9c84d3cee64d_32 : Norm := ⟨"政府性融资担保机构", "为符合条件的农民专业合作社申请贷款提供担保服务", .require⟩
theorem cases_9c84d3cee64d_32 : Cases norm_9c84d3cee64d_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　县级以上地方人民政府有关部门应当依法加强对财政补助资金使用情况的监督。 -/
def norm_9c84d3cee64d_37 : Norm := ⟨"县级以上地方人民政府有关部门", "依法加强对财政补助资金使用情况的监督", .require⟩
theorem cases_9c84d3cee64d_37 : Cases norm_9c84d3cee64d_37 .aligned .opposed := obligation _ _

/- 《四川省《中华人民共和国动物防疫法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128869a303e2b
-/
/- 原文节选　第九条　县级以上地方人民政府应当加强无规定动物疫病区或者无规定动物疫病生物安全隔离区建设,实行动物疫病的区域化管理。 -/
def norm_971ca9ff90e5_9 : Norm := ⟨"县级以上地方人民政府", "加强无规定动物疫病区或者无规定动物疫病生物安全隔离区建设,实行动物疫病的区域化管理", .require⟩
theorem cases_971ca9ff90e5_9 : Cases norm_971ca9ff90e5_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上地方人民政府兽医主管部门和卫生主管部门应当建立人畜共患传染病防控合作机制,共同制订人畜共患传染病防治方案,组织对易感动物和相关职业人群进行人畜共患传染病的监测,及时通报信息,按照职能分工开展防控工作。 -/
def norm_971ca9ff90e5_10 : Norm := ⟨"县级以上地方人民政府兽医主管部门和卫生主管部门", "建立人畜共患传染病防控合作机制,共同制订人畜共患传染病防治方案,组织对易感动物和相关职业人群进行人畜共患传染病的监测,及时通报信息,按照职能分工开展防控工作", .require⟩
theorem cases_971ca9ff90e5_10 : Cases norm_971ca9ff90e5_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县级以上地方人民政府兽医主管部门应当组织做好基层动物防疫人员的技术培训工作,加强动物防疫知识的宣传普及。 -/
def norm_971ca9ff90e5_11 : Norm := ⟨"县级以上地方人民政府兽医主管部门", "组织做好基层动物防疫人员的技术培训工作,加强动物防疫知识的宣传普及", .require⟩
theorem cases_971ca9ff90e5_11 : Cases norm_971ca9ff90e5_11 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　农村散养户和城镇居民应当向无害化处理运营单位报告病害动物和病害动物产品信息。 -/
def norm_971ca9ff90e5_18 : Norm := ⟨"农村散养户和城镇居民", "向无害化处理运营单位报告病害动物和病害动物产品信息", .require⟩
theorem cases_971ca9ff90e5_18 : Cases norm_971ca9ff90e5_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县级以上人民政府应当通过财政补贴等方式鼓励饲养动物的单位和个人参加政策性农业保险。 -/
def norm_971ca9ff90e5_20 : Norm := ⟨"县级以上人民政府", "通过财政补贴等方式鼓励饲养动物的单位和个人参加政策性农业保险", .require⟩
theorem cases_971ca9ff90e5_20 : Cases norm_971ca9ff90e5_20 .aligned .opposed := obligation _ _

/- 《四川省《中华人民共和国反恐怖主义法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181c848b64d3bdb
-/
/- 原文节选　第十四条　省反恐怖主义工作领导机构应当明确反恐怖主义情报机构，建立省、市（州）、县（市、区）情报工作机制和信息化工作平台。 -/
def norm_2734ba00ba2a_14 : Norm := ⟨"省反恐怖主义工作领导机构", "明确反恐怖主义情报机构，建立省、市（州）、县（市、区）情报工作机制和信息化工作平台", .require⟩
theorem cases_2734ba00ba2a_14 : Cases norm_2734ba00ba2a_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　反恐怖主义工作领导机构应当对反恐怖主义工作领导机构成员单位、工作联系单位以及其他有关单位和下级反恐怖主义工作领导机构履行反恐怖主义工作职责的情况开展督导检查，发现问题的，责令改正，视情予以约谈、通报。 -/
def norm_2734ba00ba2a_15 : Norm := ⟨"反恐怖主义工作领导机构", "对反恐怖主义工作领导机构成员单位、工作联系单位以及其他有关单位和下级反恐怖主义工作领导机构履行反恐怖主义工作职责的情况开展督导检查，发现问题的，责令改正，视情予以约谈、通报", .require⟩
theorem cases_2734ba00ba2a_15 : Cases norm_2734ba00ba2a_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　反恐怖主义工作领导机构和有关部门应当根据国家有关规定，督促落实反恐怖主义安全防范规范。 -/
def norm_2734ba00ba2a_16 : Norm := ⟨"反恐怖主义工作领导机构和有关部门", "根据国家有关规定，督促落实反恐怖主义安全防范规范", .require⟩
theorem cases_2734ba00ba2a_16 : Cases norm_2734ba00ba2a_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　反恐怖主义工作领导机构和有关部门应当指导大数据所有者、管理使用者、服务提供者落实大数据领域反恐怖主义工作措施，防范利用大数据泄露、篡改、盗用和非法使用等手段制造恐怖事件。 -/
def norm_2734ba00ba2a_17 : Norm := ⟨"反恐怖主义工作领导机构和有关部门", "指导大数据所有者、管理使用者、服务提供者落实大数据领域反恐怖主义工作措施，防范利用大数据泄露、篡改、盗用和非法使用等手段制造恐怖事件", .require⟩
theorem cases_2734ba00ba2a_17 : Cases norm_2734ba00ba2a_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　地方各级人民政府和有关部门应当组织开展反恐怖主义宣传教育，提高公民的反恐怖主义意识。 -/
def norm_2734ba00ba2a_18 : Norm := ⟨"地方各级人民政府和有关部门", "组织开展反恐怖主义宣传教育，提高公民的反恐怖主义意识", .require⟩
theorem cases_2734ba00ba2a_18 : Cases norm_2734ba00ba2a_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　相关行业主管部门应当开展信息化建设，加强对散装汽油、瓶装燃气市场的监管。 -/
def norm_2734ba00ba2a_25 : Norm := ⟨"相关行业主管部门", "开展信息化建设，加强对散装汽油、瓶装燃气市场的监管", .require⟩
theorem cases_2734ba00ba2a_25 : Cases norm_2734ba00ba2a_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　公安机关应当会同交通运输主管部门制定城市轨道交通反恐怖主义安全防范规范并监督实施。 -/
def norm_2734ba00ba2a_28 : Norm := ⟨"公安机关", "会同交通运输主管部门制定城市轨道交通反恐怖主义安全防范规范并监督实施", .require⟩
theorem cases_2734ba00ba2a_28 : Cases norm_2734ba00ba2a_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　金融机构和特定非金融机构应当加强资金监测，发现涉嫌恐怖活动的，及时向公安机关、国家安全机关和反洗钱主管部门报告，协助公安机关、国家安全机关和有关部门开展调查并依法采取相应措施。 -/
def norm_2734ba00ba2a_29 : Norm := ⟨"金融机构和特定非金融机构", "加强资金监测，发现涉嫌恐怖活动的，及时向公安机关、国家安全机关和反洗钱主管部门报告，协助公安机关、国家安全机关和有关部门开展调查并依法采取相应措施", .require⟩
theorem cases_2734ba00ba2a_29 : Cases norm_2734ba00ba2a_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　公安机关应当会同有关部门，按照国家有关规定，将遭受恐怖袭击的可能性较大以及遭受恐怖袭击可能造成重大人员伤亡、财产损失或者社会影响的单位、场所、活动、设施等确定为防范恐怖袭击的重点目标，并明确重点目标等级。 -/
def norm_2734ba00ba2a_30 : Norm := ⟨"公安机关", "会同有关部门，按照国家有关规定，将遭受恐怖袭击的可能性较大以及遭受恐怖袭击可能造成重大人员伤亡、财产损失或者社会影响的单位、场所、活动、设施等确定为防范恐怖袭击的重点目标，并明确重点目标等级", .require⟩
theorem cases_2734ba00ba2a_30 : Cases norm_2734ba00ba2a_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　重点目标的管理单位应当制定应对处置恐怖活动预案，落实出入登记、值班、巡逻、监控、守卫检查等反恐怖主义安全防范措施，定期开展反恐怖主义工作培训和演练。 -/
def norm_2734ba00ba2a_32 : Norm := ⟨"重点目标的管理单位", "制定应对处置恐怖活动预案，落实出入登记、值班、巡逻、监控、守卫检查等反恐怖主义安全防范措施，定期开展反恐怖主义工作培训和演练", .require⟩
theorem cases_2734ba00ba2a_32 : Cases norm_2734ba00ba2a_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　县级以上反恐怖主义工作领导机构应当制定恐怖事件应对处置预案。 -/
def norm_2734ba00ba2a_35 : Norm := ⟨"县级以上反恐怖主义工作领导机构", "制定恐怖事件应对处置预案", .require⟩
theorem cases_2734ba00ba2a_35 : Cases norm_2734ba00ba2a_35 .aligned .opposed := obligation _ _

/- 《四川省《中华人民共和国台湾同胞投资保护法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837c7dbecf5641
-/
/- 原文节选　第二十一条　县级以上地方人民政府应当优化投资环境，鼓励台湾同胞在本行政区域内投资，建立健全台湾同胞投资权益保护机制，保护台湾同胞投资者的合法权益。 -/
def norm_831bb188b522_21 : Norm := ⟨"县级以上地方人民政府", "优化投资环境，鼓励台湾同胞在本行政区域内投资，建立健全台湾同胞投资权益保护机制，保护台湾同胞投资者的合法权益", .require⟩
theorem cases_831bb188b522_21 : Cases norm_831bb188b522_21 .aligned .opposed := obligation _ _

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
-/
/- 原文节选　第十一条　常务委员会应当根据本行政区域的实际，围绕关系改革发展稳定大局和群众切身利益、社会普遍关注的重大问题，按照有关法律、法规的规定和监督法第十二条规定的途径，确定每年听取和审议专项工作报告与执法检查等监督议题。 -/
def norm_c8f68368cb0a_11 : Norm := ⟨"常务委员会", "根据本行政区域的实际，围绕关系改革发展稳定大局和群众切身利益、社会普遍关注的重大问题，按照有关法律、法规的规定和监督法第十二条规定的途径，确定每年听取和审议专项工作报告与执法检查等监督议题", .require⟩
theorem cases_c8f68368cb0a_11 : Cases norm_c8f68368cb0a_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　常务委员会有关办事机构应当对监督议题的建议进行汇总，在本级人民代表大会召开后提出年度监督工作计划的方案，提请主任会议决定。 -/
def norm_c8f68368cb0a_13 : Norm := ⟨"常务委员会有关办事机构", "对监督议题的建议进行汇总，在本级人民代表大会召开后提出年度监督工作计划的方案，提请主任会议决定", .require⟩
theorem cases_c8f68368cb0a_13 : Cases norm_c8f68368cb0a_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　报告机关应当在审议意见规定的期限内，向常务委员会提出研究处理情况的报告。 -/
def norm_c8f68368cb0a_23 : Norm := ⟨"报告机关", "在审议意见规定的期限内，向常务委员会提出研究处理情况的报告", .require⟩
theorem cases_c8f68368cb0a_23 : Cases norm_c8f68368cb0a_23 .aligned .opposed := obligation _ _

/- 原文节选　第六十四条　常务委员会应当每年听取和审议备案审查工作情况报告。 -/
def norm_c8f68368cb0a_64 : Norm := ⟨"常务委员会", "每年听取和审议备案审查工作情况报告", .require⟩
theorem cases_c8f68368cb0a_64 : Cases norm_c8f68368cb0a_64 .aligned .opposed := obligation _ _

/- 原文节选　第八十条　调查委员会成员应当不少于五人。 -/
def norm_c8f68368cb0a_80 : Norm := ⟨"调查委员会成员", "不少于五人", .require⟩
theorem cases_c8f68368cb0a_80 : Cases norm_c8f68368cb0a_80 .aligned .opposed := obligation _ _

/- 原文节选　第八十一条　调查委员会应当根据调查事项制定工作方案。 -/
def norm_c8f68368cb0a_81 : Norm := ⟨"调查委员会", "根据调查事项制定工作方案", .require⟩
theorem cases_c8f68368cb0a_81 : Cases norm_c8f68368cb0a_81 .aligned .opposed := obligation _ _

/- 《四川省《中华人民共和国土地管理法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859aff76d93de9
-/
/- 原文节选　第四十八条　地方各级人民政府应当控制建设用地总量。 -/
def norm_151546df6503_48 : Norm := ⟨"地方各级人民政府", "控制建设用地总量", .require⟩
theorem cases_151546df6503_48 : Cases norm_151546df6503_48 .aligned .opposed := obligation _ _

/- 《四川省《中华人民共和国工会法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2183aabf161b
-/
/- 原文节选　第十二条　各级工会组织应当建立经费审查委员会，对本级工会及所属企业、事业单位工会的经费收支和财产管理实行审查监督。 -/
def norm_77dc3832dd4d_12 : Norm := ⟨"各级工会组织", "建立经费审查委员会，对本级工会及所属企业、事业单位工会的经费收支和财产管理实行审查监督", .require⟩
theorem cases_77dc3832dd4d_12 : Cases norm_77dc3832dd4d_12 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　各级工会组织应当在银行单独开列工会经费账户，依法独立管理工会经费。 -/
def norm_77dc3832dd4d_46 : Norm := ⟨"各级工会组织", "在银行单独开列工会经费账户，依法独立管理工会经费", .require⟩
theorem cases_77dc3832dd4d_46 : Cases norm_77dc3832dd4d_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　各级工会的经费审查委员会应当依法对同级工会经费的预算、决算报告、经费收支情况、财产管理情况和工会举办的企业、事业单位的经济活动实行审查监督。 -/
def norm_77dc3832dd4d_47 : Norm := ⟨"各级工会的经费审查委员会", "依法对同级工会经费的预算、决算报告、经费收支情况、财产管理情况和工会举办的企业、事业单位的经济活动实行审查监督", .require⟩
theorem cases_77dc3832dd4d_47 : Cases norm_77dc3832dd4d_47 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　各级人民政府应当为同级工会组织无偿提供用于办公、生活和开展活动的房屋、场地和设施。 -/
def norm_77dc3832dd4d_49 : Norm := ⟨"各级人民政府", "为同级工会组织无偿提供用于办公、生活和开展活动的房屋、场地和设施", .require⟩
theorem cases_77dc3832dd4d_49 : Cases norm_77dc3832dd4d_49 .aligned .opposed := obligation _ _

/- 《四川省《中华人民共和国文物保护法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656af59e8207e9
-/
/- 原文节选　第三条　县级以上地方人民政府应当将文物保护事业经费列入财政预算，并随着财政收入的增长而增加。 -/
def norm_3c5f79f45f1b_3 : Norm := ⟨"县级以上地方人民政府", "将文物保护事业经费列入财政预算，并随着财政收入的增长而增加", .require⟩
theorem cases_3c5f79f45f1b_3 : Cases norm_3c5f79f45f1b_3 .aligned .opposed := obligation _ _

/- 原文节选　第六条　地方各级人民政府应当组织制定和实施重大文物安全事故的防范和应急预案，建立定期检查、定期报告制度和文物安全责任制度，及时消除文物安全隐患，避免重大文物安全事故的发生。 -/
def norm_3c5f79f45f1b_6 : Norm := ⟨"地方各级人民政府", "组织制定和实施重大文物安全事故的防范和应急预案，建立定期检查、定期报告制度和文物安全责任制度，及时消除文物安全隐患，避免重大文物安全事故的发生", .require⟩
theorem cases_3c5f79f45f1b_6 : Cases norm_3c5f79f45f1b_6 .aligned .opposed := obligation _ _

/- 《四川省《中华人民共和国母婴保健法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656ae7444b0802
-/
/- 原文节选　第十二条　医疗保健机构应当提供婚前卫生指导、卫生咨询和医学检查服务。 -/
def norm_9d360930a176_12 : Norm := ⟨"医疗保健机构", "提供婚前卫生指导、卫生咨询和医学检查服务", .require⟩
theorem cases_9d360930a176_12 : Cases norm_9d360930a176_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　医疗保健机构应当为孕产妇提供孕产期医疗保健服务。 -/
def norm_9d360930a176_14 : Norm := ⟨"医疗保健机构", "为孕产妇提供孕产期医疗保健服务", .require⟩
theorem cases_9d360930a176_14 : Cases norm_9d360930a176_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　医疗保健机构应当为七周岁以下儿童提供医疗保健服务。 -/
def norm_9d360930a176_25 : Norm := ⟨"医疗保健机构", "为七周岁以下儿童提供医疗保健服务", .require⟩
theorem cases_9d360930a176_25 : Cases norm_9d360930a176_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　医疗保健机构应当按照国家有关规定逐步开展新生儿先天性、遗传性代谢病筛查、诊断、治疗和监测。 -/
def norm_9d360930a176_26 : Norm := ⟨"医疗保健机构", "按照国家有关规定逐步开展新生儿先天性、遗传性代谢病筛查、诊断、治疗和监测", .require⟩
theorem cases_9d360930a176_26 : Cases norm_9d360930a176_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　医疗保健机构应当对托幼园、所卫生保健工作进行业务技术指导，对从事婴幼儿看护、保教的人员进行业务培训。 -/
def norm_9d360930a176_27 : Norm := ⟨"医疗保健机构", "对托幼园、所卫生保健工作进行业务技术指导，对从事婴幼儿看护、保教的人员进行业务培训", .require⟩
theorem cases_9d360930a176_27 : Cases norm_9d360930a176_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　母婴保健医学技术鉴定委员会成员必须是具有临床经验和医学遗传学知识、具备主治医师以上技术职务的专业技术人员。 -/
def norm_9d360930a176_29 : Norm := ⟨"母婴保健医学技术鉴定委员会成员", "是具有临床经验和医学遗传学知识、具备主治医师以上技术职务的专业技术人员", .require⟩
theorem cases_9d360930a176_29 : Cases norm_9d360930a176_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　县级以上卫生部门应当建立孕产妇、婴儿死亡和新生儿出生缺陷监测统计报告制度，并组织做好孕产妇和婴儿死亡原因的评审。 -/
def norm_9d360930a176_39 : Norm := ⟨"县级以上卫生部门", "建立孕产妇、婴儿死亡和新生儿出生缺陷监测统计报告制度，并组织做好孕产妇和婴儿死亡原因的评审", .require⟩
theorem cases_9d360930a176_39 : Cases norm_9d360930a176_39 .aligned .opposed := obligation _ _

/- 《四川省《中华人民共和国气象法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813163953a1
-/
/- 原文节选　第六条　县级以上地方人民政府应当关心和支持少数民族地区、边远贫困地区、艰苦地区的气象台站的建设和运行，涉及工作和生活设施的建设、社会保障制度和福利待遇的落实，由当地人民政府根据国家和省的有关规定统筹解决。 -/
def norm_d23a15aa40df_6 : Norm := ⟨"县级以上地方人民政府", "关心和支持少数民族地区、边远贫困地区、艰苦地区的气象台站的建设和运行，涉及工作和生活设施的建设、社会保障制度和福利待遇的落实，由当地人民政府根据国家和省的有关规定统筹解决", .require⟩
theorem cases_d23a15aa40df_6 : Cases norm_d23a15aa40df_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　各级人民政府应当依法保护气象探测环境和气象设施。 -/
def norm_d23a15aa40df_8 : Norm := ⟨"各级人民政府", "依法保护气象探测环境和气象设施", .require⟩
theorem cases_d23a15aa40df_8 : Cases norm_d23a15aa40df_8 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级以上地方人民政府应当根据当地防御气象灾害的需要，组织有关部门编制气象灾害防御规划，加强气象防灾减灾工程和基础设施建设，健全气象灾害防御体系。 -/
def norm_d23a15aa40df_15 : Norm := ⟨"县级以上地方人民政府", "根据当地防御气象灾害的需要，组织有关部门编制气象灾害防御规划，加强气象防灾减灾工程和基础设施建设，健全气象灾害防御体系", .require⟩
theorem cases_d23a15aa40df_15 : Cases norm_d23a15aa40df_15 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　各级气象主管机构应当加强对雷电灾害防御工作的组织管理。 -/
def norm_d23a15aa40df_19 : Norm := ⟨"各级气象主管机构", "加强对雷电灾害防御工作的组织管理", .require⟩
theorem cases_d23a15aa40df_19 : Cases norm_d23a15aa40df_19 .aligned .opposed := obligation _ _

/- 《四川省《中华人民共和国水法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a3689484f
-/
/- 原文节选　第四条　县级以上地方人民政府应当编制城乡水利基础设施建设规划，并将其纳入本级国民经济和社会发展计划。 -/
def norm_86573cdf3649_4 : Norm := ⟨"县级以上地方人民政府", "编制城乡水利基础设施建设规划，并将其纳入本级国民经济和社会发展计划", .require⟩
theorem cases_86573cdf3649_4 : Cases norm_86573cdf3649_4 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　省水行政主管部门应当会同省环境保护行政主管部门、有关部门和有关市、州人民政府，拟定省管的重要江河、湖泊的水功能区划，报省人民政府批准。 -/
def norm_86573cdf3649_13 : Norm := ⟨"省水行政主管部门", "会同省环境保护行政主管部门、有关部门和有关市、州人民政府，拟定省管的重要江河、湖泊的水功能区划，报省人民政府批准", .require⟩
theorem cases_86573cdf3649_13 : Cases norm_86573cdf3649_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　省水行政主管部门应当加强水文和本系统的水质监测站网的规划和建设，加强全省水文和水资源动态监测的管理和监督。 -/
def norm_86573cdf3649_14 : Norm := ⟨"省水行政主管部门", "加强水文和本系统的水质监测站网的规划和建设，加强全省水文和水资源动态监测的管理和监督", .require⟩
theorem cases_86573cdf3649_14 : Cases norm_86573cdf3649_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　省有关行政主管部门应当制订本行政区域内的行业用水定额，报同级水行政主管部门和质量监督检验行政主管部门审核同意后，由省人民政府公布施行。 -/
def norm_86573cdf3649_25 : Norm := ⟨"省有关行政主管部门", "制订本行政区域内的行业用水定额，报同级水行政主管部门和质量监督检验行政主管部门审核同意后，由省人民政府公布施行", .require⟩
theorem cases_86573cdf3649_25 : Cases norm_86573cdf3649_25 .aligned .opposed := obligation _ _

/- 《四川省《中华人民共和国草原法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7ae7ec4866
-/
/- 原文节选　第四条　县级以上地方人民政府应当加强对草原保护、修复和利用的管理，将草原的保护、修复和利用纳入国民经济和社会发展规划，安排资金用于草原改良、人工种草和草种生产等。 -/
def norm_ab01a316147c_4 : Norm := ⟨"县级以上地方人民政府", "加强对草原保护、修复和利用的管理，将草原的保护、修复和利用纳入国民经济和社会发展规划，安排资金用于草原改良、人工种草和草种生产等", .require⟩
theorem cases_ab01a316147c_4 : Cases norm_ab01a316147c_4 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县级以上地方人民政府林业草原主管部门应当推广先进实用技术，指导草原承包方通过采取改良牲畜和牧草品种、优化畜群结构、提高出栏率、增加饲草饲料供应等措施，调整载畜量，实现草畜平衡。 -/
def norm_ab01a316147c_9 : Norm := ⟨"县级以上地方人民政府林业草原主管部门", "推广先进实用技术，指导草原承包方通过采取改良牲畜和牧草品种、优化畜群结构、提高出栏率、增加饲草饲料供应等措施，调整载畜量，实现草畜平衡", .require⟩
theorem cases_ab01a316147c_9 : Cases norm_ab01a316147c_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　地方各级人民政府应当将草原生态修复、治理列入国土整治规划和计划。 -/
def norm_ab01a316147c_11 : Norm := ⟨"地方各级人民政府", "将草原生态修复、治理列入国土整治规划和计划", .require⟩
theorem cases_ab01a316147c_11 : Cases norm_ab01a316147c_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　地方各级人民政府应当支持开展草原调查。 -/
def norm_ab01a316147c_12 : Norm := ⟨"地方各级人民政府", "支持开展草原调查", .require⟩
theorem cases_ab01a316147c_12 : Cases norm_ab01a316147c_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级以上地方人民政府林业草原主管部门应当建立健全草原生产、生态监测预警体系，对本行政区域内草原的面积、等级、类型、植被构成、生产能力、载畜量、灾害等实行动态监测，及时为本级政府和有关部门提供动态监测和预警信息服务。 -/
def norm_ab01a316147c_13 : Norm := ⟨"县级以上地方人民政府林业草原主管部门", "建立健全草原生产、生态监测预警体系，对本行政区域内草原的面积、等级、类型、植被构成、生产能力、载畜量、灾害等实行动态监测，及时为本级政府和有关部门提供动态监测和预警信息服务", .require⟩
theorem cases_ab01a316147c_13 : Cases norm_ab01a316147c_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　省人民政府林业草原主管部门应当会同统计部门制定草原统计办法。 -/
def norm_ab01a316147c_14 : Norm := ⟨"省人民政府林业草原主管部门", "会同统计部门制定草原统计办法", .require⟩
theorem cases_ab01a316147c_14 : Cases norm_ab01a316147c_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级以上地方人民政府林业草原主管部门应当加强草种基地建设。 -/
def norm_ab01a316147c_15 : Norm := ⟨"县级以上地方人民政府林业草原主管部门", "加强草种基地建设", .require⟩
theorem cases_ab01a316147c_15 : Cases norm_ab01a316147c_15 .aligned .opposed := obligation _ _

/- 《四川省《中华人民共和国道路交通安全法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f08d35f06a3
-/
/- 原文节选　第五条　县级以上地方人民政府其他相关主管部门应当依据各自职责，负责有关的道路交通安全工作。 -/
def norm_89eb25c392be_5 : Norm := ⟨"县级以上地方人民政府其他相关主管部门", "依据各自职责，负责有关的道路交通安全工作", .require⟩
theorem cases_89eb25c392be_5 : Cases norm_89eb25c392be_5 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　机动车修理单位应当建立承修登记、查验制度，确保承修质量，并使修理的项目达到国家相关机动车安全技术标准。 -/
def norm_89eb25c392be_12 : Norm := ⟨"机动车修理单位", "建立承修登记、查验制度，确保承修质量，并使修理的项目达到国家相关机动车安全技术标准", .require⟩
theorem cases_89eb25c392be_12 : Cases norm_89eb25c392be_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　机动车安全技术检验机构应当按照国家相关安全技术标准进行检验，出具真实检验结果，依法建立受检车辆安全技术检验档案和信息共享平台，并接受公安机关交通管理部门监督。 -/
def norm_89eb25c392be_20 : Norm := ⟨"机动车安全技术检验机构", "按照国家相关安全技术标准进行检验，出具真实检验结果，依法建立受检车辆安全技术检验档案和信息共享平台，并接受公安机关交通管理部门监督", .require⟩
theorem cases_89eb25c392be_20 : Cases norm_89eb25c392be_20 .aligned .opposed := obligation _ _

/- 原文节选　第六十条　公安机关交通管理部门和公安机关监督部门应当做好受处罚当事人的信访申诉接待工作。 -/
def norm_89eb25c392be_60 : Norm := ⟨"公安机关交通管理部门和公安机关监督部门", "做好受处罚当事人的信访申诉接待工作", .require⟩
theorem cases_89eb25c392be_60 : Cases norm_89eb25c392be_60 .aligned .opposed := obligation _ _

/- 《四川省《中华人民共和国野生动物保护法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba76e16f609ff
-/
/- 原文节选　第五条　县级以上地方人民政府及其野生动物保护主管部门应当加强与毗邻地区的沟通协调和信息共享，协同开展野生动物资源调查、栖息地巡护、致害防控、疫源疫病监测、收容救护和应急处置等野生动物保护管理工作。 -/
def norm_03e2e02345c9_5 : Norm := ⟨"县级以上地方人民政府及其野生动物保护主管部门", "加强与毗邻地区的沟通协调和信息共享，协同开展野生动物资源调查、栖息地巡护、致害防控、疫源疫病监测、收容救护和应急处置等野生动物保护管理工作", .require⟩
theorem cases_03e2e02345c9_5 : Cases norm_03e2e02345c9_5 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县级以上地方人民政府野生动物保护主管部门应当按照国家和省有关规定，定期组织或者委托有关科学研究机构对野生动物及其栖息地状况进行调查、监测和评估，建立健全野生动物及其栖息地档案。 -/
def norm_03e2e02345c9_11 : Norm := ⟨"县级以上地方人民政府野生动物保护主管部门", "按照国家和省有关规定，定期组织或者委托有关科学研究机构对野生动物及其栖息地状况进行调查、监测和评估，建立健全野生动物及其栖息地档案", .require⟩
theorem cases_03e2e02345c9_11 : Cases norm_03e2e02345c9_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级以上地方人民政府及其野生动物保护主管部门应当加强对野生动物栖息地的保护、修复和改善，提升野生动物生存环境质量，在野生动物重要栖息地、迁徙区设置保护、宣传、警示标识以及必要的保护、监测等设施设备，并根据需要设置科普设施。 -/
def norm_03e2e02345c9_12 : Norm := ⟨"县级以上地方人民政府及其野生动物保护主管部门", "加强对野生动物栖息地的保护、修复和改善，提升野生动物生存环境质量，在野生动物重要栖息地、迁徙区设置保护、宣传、警示标识以及必要的保护、监测等设施设备，并根据需要设置科普设施", .require⟩
theorem cases_03e2e02345c9_12 : Cases norm_03e2e02345c9_12 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级以上地方人民政府野生动物保护主管部门应当强化野生动物收容救护能力建设，组织开展野生动物收容救护工作，加强对社会组织开展野生动物收容救护工作的规范和指导。 -/
def norm_03e2e02345c9_15 : Norm := ⟨"县级以上地方人民政府野生动物保护主管部门", "强化野生动物收容救护能力建设，组织开展野生动物收容救护工作，加强对社会组织开展野生动物收容救护工作的规范和指导", .require⟩
theorem cases_03e2e02345c9_15 : Cases norm_03e2e02345c9_15 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　省人民政府野生动物保护主管部门应当会同有关部门，按照国家规定加强对野生动物遗传资源的保护，采取栖息地保护修复、监测巡护、人工繁育、野化放归等措施，对大熊猫、川金丝猴、绿尾虹雉、四川山鹧鸪、川陕哲罗鲑等珍贵、濒危野生动物实施重点保护。 -/
def norm_03e2e02345c9_18 : Norm := ⟨"省人民政府野生动物保护主管部门", "会同有关部门，按照国家规定加强对野生动物遗传资源的保护，采取栖息地保护修复、监测巡护、人工繁育、野化放归等措施，对大熊猫、川金丝猴、绿尾虹雉、四川山鹧鸪、川陕哲罗鲑等珍贵、濒危野生动物实施重点保护", .require⟩
theorem cases_03e2e02345c9_18 : Cases norm_03e2e02345c9_18 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　县级以上地方人民政府野生动物保护主管部门应当会同有关部门按照国家有关规定加强对放生野生动物活动的规范和引导。 -/
def norm_03e2e02345c9_32 : Norm := ⟨"县级以上地方人民政府野生动物保护主管部门", "会同有关部门按照国家有关规定加强对放生野生动物活动的规范和引导", .require⟩
theorem cases_03e2e02345c9_32 : Cases norm_03e2e02345c9_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　县级以上地方人民政府野生动物保护主管部门应当加强对科学研究、人工繁育、公众展示展演等利用野生动物及其制品的活动的规范和监督管理。 -/
def norm_03e2e02345c9_33 : Norm := ⟨"县级以上地方人民政府野生动物保护主管部门", "加强对科学研究、人工繁育、公众展示展演等利用野生动物及其制品的活动的规范和监督管理", .require⟩
theorem cases_03e2e02345c9_33 : Cases norm_03e2e02345c9_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　有关县级人民政府应当结合本行政区域实际情况，建立野生动物保护巡护制度，组织开展野生动物保护巡护工作。 -/
def norm_03e2e02345c9_34 : Norm := ⟨"有关县级人民政府", "结合本行政区域实际情况，建立野生动物保护巡护制度，组织开展野生动物保护巡护工作", .require⟩
theorem cases_03e2e02345c9_34 : Cases norm_03e2e02345c9_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　野生动物保护主管部门应当会同司法机关，加强野生动物保护行政执法与刑事司法衔接，依法加强野生动物保护。 -/
def norm_03e2e02345c9_36 : Norm := ⟨"野生动物保护主管部门", "会同司法机关，加强野生动物保护行政执法与刑事司法衔接，依法加强野生动物保护", .require⟩
theorem cases_03e2e02345c9_36 : Cases norm_03e2e02345c9_36 .aligned .opposed := obligation _ _

/- 《四川省《中华人民共和国防沙治沙法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7b23413ea7
-/
/- 原文节选　第十一条　县级以上地方人民政府林业草原主管部门应当严格控制防风固沙林网、林带的更新采伐。 -/
def norm_5b0557a60770_11 : Norm := ⟨"县级以上地方人民政府林业草原主管部门", "严格控制防风固沙林网、林带的更新采伐", .require⟩
theorem cases_5b0557a60770_11 : Cases norm_5b0557a60770_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　沙化土地所在地区的县级以上地方人民政府应当加强牧草资源管理，依据当地牧草资源数量以及载畜能力，统一规划，以草定畜，制定草畜平衡方案，推行草畜平衡制度。 -/
def norm_5b0557a60770_13 : Norm := ⟨"沙化土地所在地区的县级以上地方人民政府", "加强牧草资源管理，依据当地牧草资源数量以及载畜能力，统一规划，以草定畜，制定草畜平衡方案，推行草畜平衡制度", .require⟩
theorem cases_5b0557a60770_13 : Cases norm_5b0557a60770_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　沙化土地所在地区的县级以上地方人民政府水行政主管部门和流域管理机构应当对本地区水资源状况进行监测，加强水资源的配置和管理，发展节水型产业，防止因水资源的过度开发利用，导致植被退化、天然湿地退化和土地沙化。 -/
def norm_5b0557a60770_15 : Norm := ⟨"沙化土地所在地区的县级以上地方人民政府水行政主管部门和流域管理机构", "对本地区水资源状况进行监测，加强水资源的配置和管理，发展节水型产业，防止因水资源的过度开发利用，导致植被退化、天然湿地退化和土地沙化", .require⟩
theorem cases_5b0557a60770_15 : Cases norm_5b0557a60770_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　沙化土地所在地区的县级以上地方人民政府应当按照防沙治沙规划，组织有关部门、单位和个人，因地制宜地采取人工造林种草、飞机播种造林种草、封沙育林育草、填沟堵渠、合理调配生态用水和人工影响天气等措施，恢复和增加植被，治理已经沙化的土地。 -/
def norm_5b0557a60770_16 : Norm := ⟨"沙化土地所在地区的县级以上地方人民政府", "按照防沙治沙规划，组织有关部门、单位和个人，因地制宜地采取人工造林种草、飞机播种造林种草、封沙育林育草、填沟堵渠、合理调配生态用水和人工影响天气等措施，恢复和增加植被，治理已经沙化的土地", .require⟩
theorem cases_5b0557a60770_16 : Cases norm_5b0557a60770_16 .aligned .opposed := obligation _ _

/- 《四川省《中华人民共和国防洪法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7a59b53e93
-/
/- 原文节选　第十条　任何单位和个人不得破坏、侵占、毁损防洪排涝设施。 -/
def norm_45377f78dd0a_10 : Norm := ⟨"任何单位和个人", "破坏、侵占、毁损防洪排涝设施", .forbid⟩
theorem cases_45377f78dd0a_10 : Cases norm_45377f78dd0a_10 .opposed .aligned := prohibition _ _

/- 原文节选　第十三条　有防汛抗洪任务的县级以上地方人民政府应当设立防汛指挥机构，负责领导、组织本行政区域的防汛抗洪工作。 -/
def norm_45377f78dd0a_13 : Norm := ⟨"有防汛抗洪任务的县级以上地方人民政府", "设立防汛指挥机构，负责领导、组织本行政区域的防汛抗洪工作", .require⟩
theorem cases_45377f78dd0a_13 : Cases norm_45377f78dd0a_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　各级防汛指挥机构的组成部门和单位应当按照各自的职责分工承担相应的防汛任务。 -/
def norm_45377f78dd0a_14 : Norm := ⟨"各级防汛指挥机构的组成部门和单位", "按照各自的职责分工承担相应的防汛任务", .require⟩
theorem cases_45377f78dd0a_14 : Cases norm_45377f78dd0a_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　各级人民政府应当逐步提高防汛投入的总体水平，将防汛经费纳入地方财政预算，安排资金用于本行政区域内的抗洪抢险、水毁工程修复、防洪非工程措施建设等。 -/
def norm_45377f78dd0a_24 : Norm := ⟨"各级人民政府", "逐步提高防汛投入的总体水平，将防汛经费纳入地方财政预算，安排资金用于本行政区域内的抗洪抢险、水毁工程修复、防洪非工程措施建设等", .require⟩
theorem cases_45377f78dd0a_24 : Cases norm_45377f78dd0a_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　防洪保护区范围内受益的工商企业等单位应当缴纳河道工程修建维护管理费。 -/
def norm_45377f78dd0a_26 : Norm := ⟨"防洪保护区范围内受益的工商企业等单位", "缴纳河道工程修建维护管理费", .require⟩
theorem cases_45377f78dd0a_26 : Cases norm_45377f78dd0a_26 .aligned .opposed := obligation _ _

/- 《四川省《中华人民共和国集会游行示威法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a152fd1e802f6c
-/
/- 原文节选　第三条　地方各级人民政府应当依法保障公民行使集会、游行、示威的权利，维护社会安定和公共秩序，保障依法举行的集会、游行、示威不受任何人以暴力、胁迫或者其他非法手段进行扰乱、冲击和破坏。 -/
def norm_0e2e798f30d7_3 : Norm := ⟨"地方各级人民政府", "依法保障公民行使集会、游行、示威的权利，维护社会安定和公共秩序，保障依法举行的集会、游行、示威不受任何人以暴力、胁迫或者其他非法手段进行扰乱、冲击和破坏", .require⟩
theorem cases_0e2e798f30d7_3 : Cases norm_0e2e798f30d7_3 .aligned .opposed := obligation _ _

/- 《四川省三星堆遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017bde266b4c2af4
-/
/- 原文节选　第四条　省人民政府应当加强领导，统筹协调解决三星堆遗址保护管理工作中的重大问题。 -/
def norm_510d09dfe268_4 : Norm := ⟨"省人民政府", "加强领导，统筹协调解决三星堆遗址保护管理工作中的重大问题", .require⟩
theorem cases_510d09dfe268_4 : Cases norm_510d09dfe268_4 .aligned .opposed := obligation _ _

/- 原文节选　第八条　三星堆遗址保护管理机构应当建立健全与三星堆遗址所在地的村（居）民委员会的协调机制，提供必要条件，加强培训指导，促进村（居）民依法有序参与遗址保护和区域发展。 -/
def norm_510d09dfe268_8 : Norm := ⟨"三星堆遗址保护管理机构", "建立健全与三星堆遗址所在地的村（居）民委员会的协调机制，提供必要条件，加强培训指导，促进村（居）民依法有序参与遗址保护和区域发展", .require⟩
theorem cases_510d09dfe268_8 : Cases norm_510d09dfe268_8 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　广汉市人民政府应当根据三星堆遗址保护规划，合理调控保护范围内常驻人口数量，以满足文物保护的要求。 -/
def norm_510d09dfe268_18 : Norm := ⟨"广汉市人民政府", "根据三星堆遗址保护规划，合理调控保护范围内常驻人口数量，以满足文物保护的要求", .require⟩
theorem cases_510d09dfe268_18 : Cases norm_510d09dfe268_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　三星堆遗址保护管理机构应当按照遗址保护要求，建立健全安全制度，落实安全责任，配备防火、防盗、防洪、防破坏、防自然损坏等设施设备并保持完好，开展经常性安全检查，及时消除安全隐患。 -/
def norm_510d09dfe268_24 : Norm := ⟨"三星堆遗址保护管理机构", "按照遗址保护要求，建立健全安全制度，落实安全责任，配备防火、防盗、防洪、防破坏、防自然损坏等设施设备并保持完好，开展经常性安全检查，及时消除安全隐患", .require⟩
theorem cases_510d09dfe268_24 : Cases norm_510d09dfe268_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　三星堆遗址保护管理机构应当会同有关部门制定三星堆遗址保护应急预案，报广汉市人民政府批准，并组织开展应急演练。 -/
def norm_510d09dfe268_25 : Norm := ⟨"三星堆遗址保护管理机构", "会同有关部门制定三星堆遗址保护应急预案，报广汉市人民政府批准，并组织开展应急演练", .require⟩
theorem cases_510d09dfe268_25 : Cases norm_510d09dfe268_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　三星堆遗址保护管理机构应当建立监测制度，对三星堆遗址进行日常监测，形成日志记录档案并长期保存，按照规定报送监测报告。 -/
def norm_510d09dfe268_26 : Norm := ⟨"三星堆遗址保护管理机构", "建立监测制度，对三星堆遗址进行日常监测，形成日志记录档案并长期保存，按照规定报送监测报告", .require⟩
theorem cases_510d09dfe268_26 : Cases norm_510d09dfe268_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　三星堆遗址保护管理机构应当科学核定游客最大承载量，制定游客流量控制预案，优化参观线路，确保游客和文物安全。 -/
def norm_510d09dfe268_33 : Norm := ⟨"三星堆遗址保护管理机构", "科学核定游客最大承载量，制定游客流量控制预案，优化参观线路，确保游客和文物安全", .require⟩
theorem cases_510d09dfe268_33 : Cases norm_510d09dfe268_33 .aligned .opposed := obligation _ _

/- 《四川省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128224611642f
-/
/- 原文节选　第七条　省级有关行政部门应当促进继续教育服务体系建设，组织编写继续教育科目指南，评估培训质量，开展继续教育科学研究，推动继续教育的合作与交流。 -/
def norm_0330694142d5_7 : Norm := ⟨"省级有关行政部门", "促进继续教育服务体系建设，组织编写继续教育科目指南，评估培训质量，开展继续教育科学研究，推动继续教育的合作与交流", .require⟩
theorem cases_0330694142d5_7 : Cases norm_0330694142d5_7 .aligned .opposed := obligation _ _

/- 《四川省专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288657783df3
-/
/- 原文节选　第四条　县级以上人民政府应当加强对专利工作的领导，支持和促进专利技术产业化。 -/
def norm_f1f6318e690d_4 : Norm := ⟨"县级以上人民政府", "加强对专利工作的领导，支持和促进专利技术产业化", .require⟩
theorem cases_f1f6318e690d_4 : Cases norm_f1f6318e690d_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　县级以上人民政府应当设立专利资助资金，用于扶助本行政区域内单位和个人申请专利、实施专利技术、开展专利维权。 -/
def norm_f1f6318e690d_6 : Norm := ⟨"县级以上人民政府", "设立专利资助资金，用于扶助本行政区域内单位和个人申请专利、实施专利技术、开展专利维权", .require⟩
theorem cases_f1f6318e690d_6 : Cases norm_f1f6318e690d_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　管理专利工作的部门应当建立知识产权公共信息平台和重点行业产业专利数据库，提供专利等知识产权信息服务，促进专利信息的传播、开发和利用。 -/
def norm_f1f6318e690d_8 : Norm := ⟨"管理专利工作的部门", "建立知识产权公共信息平台和重点行业产业专利数据库，提供专利等知识产权信息服务，促进专利信息的传播、开发和利用", .require⟩
theorem cases_f1f6318e690d_8 : Cases norm_f1f6318e690d_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县级以上人民政府及其有关部门应当加强专利知识的宣传和普及。 -/
def norm_f1f6318e690d_9 : Norm := ⟨"县级以上人民政府及其有关部门", "加强专利知识的宣传和普及", .require⟩
theorem cases_f1f6318e690d_9 : Cases norm_f1f6318e690d_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　任何单位和个人不得有为他人侵犯专利权、假冒专利提供制造、许诺销售、销售、使用、展示、广告、仓储、运输、隐匿等条件的行为。 -/
def norm_f1f6318e690d_24 : Norm := ⟨"任何单位和个人", "有为他人侵犯专利权、假冒专利提供制造、许诺销售、销售、使用、展示、广告、仓储、运输、隐匿等条件的行为", .forbid⟩
theorem cases_f1f6318e690d_24 : Cases norm_f1f6318e690d_24 .opposed .aligned := prohibition _ _

/- 原文节选　第二十七条　展会的相关管理部门应当加强展会期间的专利保护指导、协调和监督工作。 -/
def norm_f1f6318e690d_27 : Norm := ⟨"展会的相关管理部门", "加强展会期间的专利保护指导、协调和监督工作", .require⟩
theorem cases_f1f6318e690d_27 : Cases norm_f1f6318e690d_27 .aligned .opposed := obligation _ _

/- 《四川省世界遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190398c98a071f6
-/
/- 原文节选　第四条　省人民政府应当加强对世界遗产保护管理工作的领导，建立健全世界遗产保护管理协调机制，解决世界遗产保护中的重大问题。 -/
def norm_bd567fc22f64_4 : Norm := ⟨"省人民政府", "加强对世界遗产保护管理工作的领导，建立健全世界遗产保护管理协调机制，解决世界遗产保护中的重大问题", .require⟩
theorem cases_bd567fc22f64_4 : Cases norm_bd567fc22f64_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　世界遗产所在地县级以上地方人民政府应当将世界遗产的保护管理纳入本级国民经济和社会发展规划，所需经费列入本级预算。 -/
def norm_bd567fc22f64_6 : Norm := ⟨"世界遗产所在地县级以上地方人民政府", "将世界遗产的保护管理纳入本级国民经济和社会发展规划，所需经费列入本级预算", .require⟩
theorem cases_bd567fc22f64_6 : Cases norm_bd567fc22f64_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　世界遗产主管部门应当加强世界遗产保护人才队伍建设，对世界遗产保护管理机构的管理人员和专业技术人员进行培训。 -/
def norm_bd567fc22f64_7 : Norm := ⟨"世界遗产主管部门", "加强世界遗产保护人才队伍建设，对世界遗产保护管理机构的管理人员和专业技术人员进行培训", .require⟩
theorem cases_bd567fc22f64_7 : Cases norm_bd567fc22f64_7 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　世界遗产所在地市（州）人民政府应当组织编制世界遗产保护管理规划。 -/
def norm_bd567fc22f64_14 : Norm := ⟨"世界遗产所在地市（州）人民政府", "组织编制世界遗产保护管理规划", .require⟩
theorem cases_bd567fc22f64_14 : Cases norm_bd567fc22f64_14 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　世界遗产保护管理机构应当在确保世界遗产地真实性、完整性前提下，按照世界遗产保护管理规划科学合理划定自然和历史文化教育、生态科普、森林康养、休闲度假、野生动植物观赏等活动的区域、线路，建设科研科普、自然教育、生态体验、文化展示等基地，为社会提供生态产品和公共服务。 -/
def norm_bd567fc22f64_19 : Norm := ⟨"世界遗产保护管理机构", "在确保世界遗产地真实性、完整性前提下，按照世界遗产保护管理规划科学合理划定自然和历史文化教育、生态科普、森林康养、休闲度假、野生动植物观赏等活动的区域、线路，建设科研科普、自然教育、生态体验、文化展示等基地，为社会提供生态产品和公共服务", .require⟩
theorem cases_bd567fc22f64_19 : Cases norm_bd567fc22f64_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　省人民政府世界遗产主管部门应当建立世界遗产动态监测预警系统和监测管理、信息报告制度。 -/
def norm_bd567fc22f64_21 : Norm := ⟨"省人民政府世界遗产主管部门", "建立世界遗产动态监测预警系统和监测管理、信息报告制度", .require⟩
theorem cases_bd567fc22f64_21 : Cases norm_bd567fc22f64_21 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　世界遗产所在地县级以上地方人民政府应当支持和鼓励世界遗产保护管理科学研究，加强世界遗产标识传播、品牌建设和知识产权保护，推动世界遗产数字化保护和应用。 -/
def norm_bd567fc22f64_40 : Norm := ⟨"世界遗产所在地县级以上地方人民政府", "支持和鼓励世界遗产保护管理科学研究，加强世界遗产标识传播、品牌建设和知识产权保护，推动世界遗产数字化保护和应用", .require⟩
theorem cases_bd567fc22f64_40 : Cases norm_bd567fc22f64_40 .aligned .opposed := obligation _ _

/- 《四川省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd0c329ac2641
-/
/- 原文节选　第四条　县级以上地方人民政府应当坚持中西医并重的方针，将中医药发展纳入国民经济和社会发展规划，统筹中医药区域发展布局，健全预防保健、疾病治疗和康复相结合的中医药服务体系，完善管理体制和政策机制，传承发展川派中医药，推进中医药与经济社会协调发展。 -/
def norm_269e820c5cf3_4 : Norm := ⟨"县级以上地方人民政府", "坚持中西医并重的方针，将中医药发展纳入国民经济和社会发展规划，统筹中医药区域发展布局，健全预防保健、疾病治疗和康复相结合的中医药服务体系，完善管理体制和政策机制，传承发展川派中医药，推进中医药与经济社会协调发展", .require⟩
theorem cases_269e820c5cf3_4 : Cases norm_269e820c5cf3_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　县级以上地方人民政府应当建立健全中医药宣传工作机制，加大中医药文化宣传力度，加强和规范中医药防病治病知识传播普及。 -/
def norm_269e820c5cf3_6 : Norm := ⟨"县级以上地方人民政府", "建立健全中医药宣传工作机制，加大中医药文化宣传力度，加强和规范中医药防病治病知识传播普及", .require⟩
theorem cases_269e820c5cf3_6 : Cases norm_269e820c5cf3_6 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上地方人民政府应当制定措施，鼓励高等、中等中医药院（校）毕业生和取得中医类别执业医（药）师资格的医（药）学人员到基层和艰苦边远地区从事中医药工作。 -/
def norm_269e820c5cf3_10 : Norm := ⟨"县级以上地方人民政府", "制定措施，鼓励高等、中等中医药院（校）毕业生和取得中医类别执业医（药）师资格的医（药）学人员到基层和艰苦边远地区从事中医药工作", .require⟩
theorem cases_269e820c5cf3_10 : Cases norm_269e820c5cf3_10 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级以上地方人民政府应当将中医药统筹纳入本地区重大疾病和传染病防治体系，依托中医医疗机构和中医药防治机构建立临床治疗与预防保健融合机制。 -/
def norm_269e820c5cf3_13 : Norm := ⟨"县级以上地方人民政府", "将中医药统筹纳入本地区重大疾病和传染病防治体系，依托中医医疗机构和中医药防治机构建立临床治疗与预防保健融合机制", .require⟩
theorem cases_269e820c5cf3_13 : Cases norm_269e820c5cf3_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　县级以上地方人民政府应当将中医药服务纳入公共医疗卫生服务体系，发挥中医药在疾病预防与控制、应对突发公共卫生事件中的作用。 -/
def norm_269e820c5cf3_14 : Norm := ⟨"县级以上地方人民政府", "将中医药服务纳入公共医疗卫生服务体系，发挥中医药在疾病预防与控制、应对突发公共卫生事件中的作用", .require⟩
theorem cases_269e820c5cf3_14 : Cases norm_269e820c5cf3_14 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　县级以上地方人民政府应当发展中医药预防、保健服务，并按照国家有关规定将其纳入基本公共卫生服务项目统筹实施，扩大中医药在基本公共卫生服务中的服务范围。 -/
def norm_269e820c5cf3_17 : Norm := ⟨"县级以上地方人民政府", "发展中医药预防、保健服务，并按照国家有关规定将其纳入基本公共卫生服务项目统筹实施，扩大中医药在基本公共卫生服务中的服务范围", .require⟩
theorem cases_269e820c5cf3_17 : Cases norm_269e820c5cf3_17 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县级以上地方人民政府应当充分发挥当地中医药资源优势，发展中医药健康服务业，推动中医药与健康和养老服务、旅游、文化等产业融合发展。 -/
def norm_269e820c5cf3_19 : Norm := ⟨"县级以上地方人民政府", "充分发挥当地中医药资源优势，发展中医药健康服务业，推动中医药与健康和养老服务、旅游、文化等产业融合发展", .require⟩
theorem cases_269e820c5cf3_19 : Cases norm_269e820c5cf3_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　省人民政府应当组织开展中药材资源普查，建立中药材数据库、特有药材种质资源基因库等，完善中药材资源分级保护、野生中药材物种分级保护制度。 -/
def norm_269e820c5cf3_20 : Norm := ⟨"省人民政府", "组织开展中药材资源普查，建立中药材数据库、特有药材种质资源基因库等，完善中药材资源分级保护、野生中药材物种分级保护制度", .require⟩
theorem cases_269e820c5cf3_20 : Cases norm_269e820c5cf3_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级以上地方人民政府有关部门应当支持依法开展珍稀濒危野生药用动植物资源的保护、繁育以及研究、开发和利用，完善中药材良种繁育体系，推动规范化基地建设。 -/
def norm_269e820c5cf3_21 : Norm := ⟨"县级以上地方人民政府有关部门", "支持依法开展珍稀濒危野生药用动植物资源的保护、繁育以及研究、开发和利用，完善中药材良种繁育体系，推动规范化基地建设", .require⟩
theorem cases_269e820c5cf3_21 : Cases norm_269e820c5cf3_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　省人民政府有关部门应当建立川产道地中药材保护体系和质量评价体系，制定并发布川产道地中药材目录和具有川产道地特色的省级中药材标准，支持川产道地中药材品种选育和产地保护，确定川产道地中药材适宜种植、养殖区域，建立川产道地中药材质量溯源体系。 -/
def norm_269e820c5cf3_22 : Norm := ⟨"省人民政府有关部门", "建立川产道地中药材保护体系和质量评价体系，制定并发布川产道地中药材目录和具有川产道地特色的省级中药材标准，支持川产道地中药材品种选育和产地保护，确定川产道地中药材适宜种植、养殖区域，建立川产道地中药材质量溯源体系", .require⟩
theorem cases_269e820c5cf3_22 : Cases norm_269e820c5cf3_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县级以上地方人民政府有关部门应当加强中药质量管理，推动建立中药材、中药饮片、中成药生产流通使用全过程追溯体系，推动中药企业诚信体系建设。 -/
def norm_269e820c5cf3_24 : Norm := ⟨"县级以上地方人民政府有关部门", "加强中药质量管理，推动建立中药材、中药饮片、中成药生产流通使用全过程追溯体系，推动中药企业诚信体系建设", .require⟩
theorem cases_269e820c5cf3_24 : Cases norm_269e820c5cf3_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　县级以上地方人民政府应当注重名中医（药）专家的培养工作，培养和引进知名中医（药）、中西医结合学科带头人。 -/
def norm_269e820c5cf3_33 : Norm := ⟨"县级以上地方人民政府", "注重名中医（药）专家的培养工作，培养和引进知名中医（药）、中西医结合学科带头人", .require⟩
theorem cases_269e820c5cf3_33 : Cases norm_269e820c5cf3_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　县级以上地方人民政府应当支持中医药科技工作，组织有关部门和单位加强中医药理论、临床技术、中医中药标准和规范、中药新药的研究，以及中医药在预防保健、重大疾病、疑难疾病、突发公共卫生事件等方面的应用研究，推广应用中医药适宜技术，促进中医药事业发展。 -/
def norm_269e820c5cf3_34 : Norm := ⟨"县级以上地方人民政府", "支持中医药科技工作，组织有关部门和单位加强中医药理论、临床技术、中医中药标准和规范、中药新药的研究，以及中医药在预防保健、重大疾病、疑难疾病、突发公共卫生事件等方面的应用研究，推广应用中医药适宜技术，促进中医药事业发展", .require⟩
theorem cases_269e820c5cf3_34 : Cases norm_269e820c5cf3_34 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　县级以上地方人民政府文化和旅游主管部门应当加强中医药非物质文化遗产的保护与传承，鼓励具有传统川派特色的中医药项目申报非物质文化遗产和认定代表性传承人，并为传承活动提供必要条件。 -/
def norm_269e820c5cf3_41 : Norm := ⟨"县级以上地方人民政府文化和旅游主管部门", "加强中医药非物质文化遗产的保护与传承，鼓励具有传统川派特色的中医药项目申报非物质文化遗产和认定代表性传承人，并为传承活动提供必要条件", .require⟩
theorem cases_269e820c5cf3_41 : Cases norm_269e820c5cf3_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　县级以上地方人民政府应当为中医药事业发展提供政策支持和条件保障，将中医药事业发展经费纳入预算。 -/
def norm_269e820c5cf3_44 : Norm := ⟨"县级以上地方人民政府", "为中医药事业发展提供政策支持和条件保障，将中医药事业发展经费纳入预算", .require⟩
theorem cases_269e820c5cf3_44 : Cases norm_269e820c5cf3_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　县级以上地方人民政府医疗保障主管部门应当按照国家规定，将符合条件的中医医疗机构纳入基本医疗保险定点医疗机构范围，将符合基本医疗需求的中医诊疗项目、中成药、中药饮片和医疗机构中药制剂纳入基本医疗保险支付范围。 -/
def norm_269e820c5cf3_47 : Norm := ⟨"县级以上地方人民政府医疗保障主管部门", "按照国家规定，将符合条件的中医医疗机构纳入基本医疗保险定点医疗机构范围，将符合基本医疗需求的中医诊疗项目、中成药、中药饮片和医疗机构中药制剂纳入基本医疗保险支付范围", .require⟩
theorem cases_269e820c5cf3_47 : Cases norm_269e820c5cf3_47 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　市州以上地方人民政府医疗保障主管部门应当建立中医诊疗项目动态调整机制，规范中医特色服务项目、中医医疗技术项目使用频次和使用范围。 -/
def norm_269e820c5cf3_48 : Norm := ⟨"市州以上地方人民政府医疗保障主管部门", "建立中医诊疗项目动态调整机制，规范中医特色服务项目、中医医疗技术项目使用频次和使用范围", .require⟩
theorem cases_269e820c5cf3_48 : Cases norm_269e820c5cf3_48 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　县级以上地方人民政府卫生监督执法机构应当配备中医药执法人员，加强中医药监督管理。 -/
def norm_269e820c5cf3_53 : Norm := ⟨"县级以上地方人民政府卫生监督执法机构", "配备中医药执法人员，加强中医药监督管理", .require⟩
theorem cases_269e820c5cf3_53 : Cases norm_269e820c5cf3_53 .aligned .opposed := obligation _ _

/- 原文节选　第五十四条　省人民政府应当采取措施支持少数民族医药事业的发展，加大对少数民族医药的传承创新、应用发展和人才培养的扶持力度，推进少数民族医药科研和资源保护开发，加强少数民族医药文献整理工作，提高少数民族医药服务能力。 -/
def norm_269e820c5cf3_54 : Norm := ⟨"省人民政府", "采取措施支持少数民族医药事业的发展，加大对少数民族医药的传承创新、应用发展和人才培养的扶持力度，推进少数民族医药科研和资源保护开发，加强少数民族医药文献整理工作，提高少数民族医药服务能力", .require⟩
theorem cases_269e820c5cf3_54 : Cases norm_269e820c5cf3_54 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　省人民政府应当将中医药发展与农村扶贫开发工作相结合，加大对贫困地区中医药发展的扶持力度，优先保障贫困地区的资金、项目、技术、服务等需要。 -/
def norm_269e820c5cf3_55 : Norm := ⟨"省人民政府", "将中医药发展与农村扶贫开发工作相结合，加大对贫困地区中医药发展的扶持力度，优先保障贫困地区的资金、项目、技术、服务等需要", .require⟩
theorem cases_269e820c5cf3_55 : Cases norm_269e820c5cf3_55 .aligned .opposed := obligation _ _

/- 原文节选　第五十六条　县级以上地方人民政府及有关部门应当结合川产道地中药材适宜种植、养殖区域，将中药材产业发展纳入本行政区域乡村特色产业规划，加强川产道地中药材基地建设，科学合理开发利用中医药资源，支持开展区域中医药合作。 -/
def norm_269e820c5cf3_56 : Norm := ⟨"县级以上地方人民政府及有关部门", "结合川产道地中药材适宜种植、养殖区域，将中药材产业发展纳入本行政区域乡村特色产业规划，加强川产道地中药材基地建设，科学合理开发利用中医药资源，支持开展区域中医药合作", .require⟩
theorem cases_269e820c5cf3_56 : Cases norm_269e820c5cf3_56 .aligned .opposed := obligation _ _

/- 《四川省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8ef0a3f51d49
-/
/- 原文节选　第六条　地方各级人民政府应当统筹推进本行政区域内乡村振兴工作，将乡村振兴工作纳入国民经济和社会发展规划，将巩固拓展脱贫攻坚成果同乡村振兴有效衔接，并建立乡村振兴考核评价制度、工作年度报告制度和监督检查制度。 -/
def norm_4f55605d201f_6 : Norm := ⟨"地方各级人民政府", "统筹推进本行政区域内乡村振兴工作，将乡村振兴工作纳入国民经济和社会发展规划，将巩固拓展脱贫攻坚成果同乡村振兴有效衔接，并建立乡村振兴考核评价制度、工作年度报告制度和监督检查制度", .require⟩
theorem cases_4f55605d201f_6 : Cases norm_4f55605d201f_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　地方各级人民政府及其有关部门应当采取多种形式，广泛宣传乡村振兴促进相关法律法规和政策，鼓励、支持人民团体、社会组织、企事业单位等社会各方面参与乡村振兴促进相关活动。 -/
def norm_4f55605d201f_7 : Norm := ⟨"地方各级人民政府及其有关部门", "采取多种形式，广泛宣传乡村振兴促进相关法律法规和政策，鼓励、支持人民团体、社会组织、企事业单位等社会各方面参与乡村振兴促进相关活动", .require⟩
theorem cases_4f55605d201f_7 : Cases norm_4f55605d201f_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　省人民政府应当根据国家乡村振兴战略规划，结合省国民经济和社会发展规划、国土空间规划编制全省乡村振兴战略规划。 -/
def norm_4f55605d201f_8 : Norm := ⟨"省人民政府", "根据国家乡村振兴战略规划，结合省国民经济和社会发展规划、国土空间规划编制全省乡村振兴战略规划", .require⟩
theorem cases_4f55605d201f_8 : Cases norm_4f55605d201f_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县级以上地方人民政府应当统筹各类空间性规划，统筹布局农业、生态、城镇等功能空间，科学划定永久基本农田、生态保护红线和城镇开发边界。 -/
def norm_4f55605d201f_9 : Norm := ⟨"县级以上地方人民政府", "统筹各类空间性规划，统筹布局农业、生态、城镇等功能空间，科学划定永久基本农田、生态保护红线和城镇开发边界", .require⟩
theorem cases_4f55605d201f_9 : Cases norm_4f55605d201f_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县级以上地方人民政府应当统筹利用生产空间，科学划分乡村经济发展片区，统筹推进农业园区建设。 -/
def norm_4f55605d201f_11 : Norm := ⟨"县级以上地方人民政府", "统筹利用生产空间，科学划分乡村经济发展片区，统筹推进农业园区建设", .require⟩
theorem cases_4f55605d201f_11 : Cases norm_4f55605d201f_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级以上地方人民政府应当根据本地资源禀赋，发展壮大中心镇，规范发展特色小镇，增强其承载能力和人口吸引力、集聚力，赋予相应管理权，创新投融资机制和服务管理机制，实现以城带乡、镇村联动发展。 -/
def norm_4f55605d201f_13 : Norm := ⟨"县级以上地方人民政府", "根据本地资源禀赋，发展壮大中心镇，规范发展特色小镇，增强其承载能力和人口吸引力、集聚力，赋予相应管理权，创新投融资机制和服务管理机制，实现以城带乡、镇村联动发展", .require⟩
theorem cases_4f55605d201f_13 : Cases norm_4f55605d201f_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　地方各级人民政府应当坚持以农民为主体，以乡村优势特色资源为依托，支持、促进农村一二三产业融合发展，推动建立现代农业产业体系、生产体系和经营体系，推进数字乡村建设，培育新产业、新业态、新模式和新型农业经营主体，促进农户和现代农业发展有机衔接。 -/
def norm_4f55605d201f_14 : Norm := ⟨"地方各级人民政府", "坚持以农民为主体，以乡村优势特色资源为依托，支持、促进农村一二三产业融合发展，推动建立现代农业产业体系、生产体系和经营体系，推进数字乡村建设，培育新产业、新业态、新模式和新型农业经营主体，促进农户和现代农业发展有机衔接", .require⟩
theorem cases_4f55605d201f_14 : Cases norm_4f55605d201f_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　省人民政府应当采取措施确保耕地总量不减少、质量有提高。 -/
def norm_4f55605d201f_16 : Norm := ⟨"省人民政府", "采取措施确保耕地总量不减少、质量有提高", .require⟩
theorem cases_4f55605d201f_16 : Cases norm_4f55605d201f_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　地方各级人民政府应当建立健全农产品质量和食品安全监管体系。 -/
def norm_4f55605d201f_18 : Norm := ⟨"地方各级人民政府", "建立健全农产品质量和食品安全监管体系", .require⟩
theorem cases_4f55605d201f_18 : Cases norm_4f55605d201f_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　地方各级人民政府及其有关部门应当支持农户之间、农户与新型农业经营主体之间开展合作与联合，建立利益联结机制，健全农户生产社会化服务机制，提高农户抵御风险能力和自我发展能力，让农户共享产业链增值收益。 -/
def norm_4f55605d201f_20 : Norm := ⟨"地方各级人民政府及其有关部门", "支持农户之间、农户与新型农业经营主体之间开展合作与联合，建立利益联结机制，健全农户生产社会化服务机制，提高农户抵御风险能力和自我发展能力，让农户共享产业链增值收益", .require⟩
theorem cases_4f55605d201f_20 : Cases norm_4f55605d201f_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　省人民政府应当加快农业科技创新体系建设，深化农业产业技术创新，加强农业科技成果转化，构建农业科技创新创业平台。 -/
def norm_4f55605d201f_21 : Norm := ⟨"省人民政府", "加快农业科技创新体系建设，深化农业产业技术创新，加强农业科技成果转化，构建农业科技创新创业平台", .require⟩
theorem cases_4f55605d201f_21 : Cases norm_4f55605d201f_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　地方各级人民政府应当建设农产品公共服务平台，建立完善农村电商公共服务体系，推动农产品流通企业与新型农业经营主体对接。 -/
def norm_4f55605d201f_24 : Norm := ⟨"地方各级人民政府", "建设农产品公共服务平台，建立完善农村电商公共服务体系，推动农产品流通企业与新型农业经营主体对接", .require⟩
theorem cases_4f55605d201f_24 : Cases norm_4f55605d201f_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　地方各级人民政府应当加强国有农（林、牧、渔）场规划建设，推进国有农（林、牧、渔）场现代农业发展，鼓励国有农（林、牧、渔）场在农业农村现代化建设中发挥示范引领作用。 -/
def norm_4f55605d201f_25 : Norm := ⟨"地方各级人民政府", "加强国有农（林、牧、渔）场规划建设，推进国有农（林、牧、渔）场现代农业发展，鼓励国有农（林、牧、渔）场在农业农村现代化建设中发挥示范引领作用", .require⟩
theorem cases_4f55605d201f_25 : Cases norm_4f55605d201f_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　地方各级人民政府应当持续深化供销合作社综合改革，支持基层供销社建设，强化为农服务功能，鼓励供销合作社与农村集体经济组织、农民专业合作社融合发展，加强与农民利益联结，发挥其为农服务综合性合作经济组织的作用。 -/
def norm_4f55605d201f_26 : Norm := ⟨"地方各级人民政府", "持续深化供销合作社综合改革，支持基层供销社建设，强化为农服务功能，鼓励供销合作社与农村集体经济组织、农民专业合作社融合发展，加强与农民利益联结，发挥其为农服务综合性合作经济组织的作用", .require⟩
theorem cases_4f55605d201f_26 : Cases norm_4f55605d201f_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　地方各级人民政府及其有关部门应当推进产学研合作，培育以企业为主导的农业产业技术创新战略联盟，带动和支持返乡入乡人员依托相关产业链创业发展，兴办各类经济实体。 -/
def norm_4f55605d201f_27 : Norm := ⟨"地方各级人民政府及其有关部门", "推进产学研合作，培育以企业为主导的农业产业技术创新战略联盟，带动和支持返乡入乡人员依托相关产业链创业发展，兴办各类经济实体", .require⟩
theorem cases_4f55605d201f_27 : Cases norm_4f55605d201f_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　地方各级人民政府应当加快新型职业农民培育和普通话推广，支持新型职业农民参加中高等农业职业教育，支持符合条件的职业农民参加职业技能鉴定、职业技能等级认定、职业技能专项能力考核和专业技术职称评定。 -/
def norm_4f55605d201f_28 : Norm := ⟨"地方各级人民政府", "加快新型职业农民培育和普通话推广，支持新型职业农民参加中高等农业职业教育，支持符合条件的职业农民参加职业技能鉴定、职业技能等级认定、职业技能专项能力考核和专业技术职称评定", .require⟩
theorem cases_4f55605d201f_28 : Cases norm_4f55605d201f_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　县级以上地方人民政府应当建立县域专业人才统筹使用制度，实施农业科研杰出人才计划和杰出青年农业科学家项目及农技推广服务特聘计划，提高农村专业人才服务保障能力。 -/
def norm_4f55605d201f_29 : Norm := ⟨"县级以上地方人民政府", "建立县域专业人才统筹使用制度，实施农业科研杰出人才计划和杰出青年农业科学家项目及农技推广服务特聘计划，提高农村专业人才服务保障能力", .require⟩
theorem cases_4f55605d201f_29 : Cases norm_4f55605d201f_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　地方各级人民政府应当实施乡土人才培育行动，培育乡村实用技术人才和产业发展带头人及农村电商人才，扶持农业职业经理人、经纪人，培养生产能手、经营能手、能工巧匠、文化能人和非遗传承人。 -/
def norm_4f55605d201f_30 : Norm := ⟨"地方各级人民政府", "实施乡土人才培育行动，培育乡村实用技术人才和产业发展带头人及农村电商人才，扶持农业职业经理人、经纪人，培养生产能手、经营能手、能工巧匠、文化能人和非遗传承人", .require⟩
theorem cases_4f55605d201f_30 : Cases norm_4f55605d201f_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　县级以上地方人民政府应当制定财政投入、金融服务、用地用电等方面的优惠政策，支持各类人才到乡村创业就业。 -/
def norm_4f55605d201f_31 : Norm := ⟨"县级以上地方人民政府", "制定财政投入、金融服务、用地用电等方面的优惠政策，支持各类人才到乡村创业就业", .require⟩
theorem cases_4f55605d201f_31 : Cases norm_4f55605d201f_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　地方各级人民政府应当坚持以社会主义核心价值观为引领，保护乡村优秀传统文化，推进农村公共文化服务体系建设和农村文化市场繁荣，繁荣发展乡村文化。 -/
def norm_4f55605d201f_33 : Norm := ⟨"地方各级人民政府", "坚持以社会主义核心价值观为引领，保护乡村优秀传统文化，推进农村公共文化服务体系建设和农村文化市场繁荣，繁荣发展乡村文化", .require⟩
theorem cases_4f55605d201f_33 : Cases norm_4f55605d201f_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　地方各级人民政府应当加强农村精神文明建设，推进移风易俗，破除陈规陋习，建设乡风文明新村，培育文明乡风、良好家风、淳朴民风，不断提高乡村社会文明程度。 -/
def norm_4f55605d201f_34 : Norm := ⟨"地方各级人民政府", "加强农村精神文明建设，推进移风易俗，破除陈规陋习，建设乡风文明新村，培育文明乡风、良好家风、淳朴民风，不断提高乡村社会文明程度", .require⟩
theorem cases_4f55605d201f_34 : Cases norm_4f55605d201f_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　地方各级人民政府应当采取措施做好农业文化遗产和非物质文化遗产的保护和传承工作，挖掘优秀农业文化深厚内涵，加强红色文化和爱国主义、集体主义、社会主义教育，推进民族团结进步教育，弘扬民族精神和时代精神。 -/
def norm_4f55605d201f_35 : Norm := ⟨"地方各级人民政府", "采取措施做好农业文化遗产和非物质文化遗产的保护和传承工作，挖掘优秀农业文化深厚内涵，加强红色文化和爱国主义、集体主义、社会主义教育，推进民族团结进步教育，弘扬民族精神和时代精神", .require⟩
theorem cases_4f55605d201f_35 : Cases norm_4f55605d201f_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　地方各级人民政府应当坚持保护与开发有机结合，实施乡村历史文化展示工程，推进特色文化产业乡镇、村和文化产业群建设，打造民族团结进步示范村。 -/
def norm_4f55605d201f_38 : Norm := ⟨"地方各级人民政府", "坚持保护与开发有机结合，实施乡村历史文化展示工程，推进特色文化产业乡镇、村和文化产业群建设，打造民族团结进步示范村", .require⟩
theorem cases_4f55605d201f_38 : Cases norm_4f55605d201f_38 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　省人民政府应当统筹山水林田湖草沙冰系统治理，推动实施重大生态保护和修复工程，重点加强对黄河、长江流域和重要生态区域保护修复，加强农村生态建设。 -/
def norm_4f55605d201f_39 : Norm := ⟨"省人民政府", "统筹山水林田湖草沙冰系统治理，推动实施重大生态保护和修复工程，重点加强对黄河、长江流域和重要生态区域保护修复，加强农村生态建设", .require⟩
theorem cases_4f55605d201f_39 : Cases norm_4f55605d201f_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　地方各级人民政府应当建立政府、村级组织、企业、农民等各方面参与的共建共管共享机制，鼓励和支持使用清洁能源、可再生能源，持续改善农村人居环境。 -/
def norm_4f55605d201f_41 : Norm := ⟨"地方各级人民政府", "建立政府、村级组织、企业、农民等各方面参与的共建共管共享机制，鼓励和支持使用清洁能源、可再生能源，持续改善农村人居环境", .require⟩
theorem cases_4f55605d201f_41 : Cases norm_4f55605d201f_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　县级以上地方人民政府及其有关部门应当推广绿色防控技术，指导农业生产经营者科学使用农药、兽药、化肥、饲料等农业投入品。 -/
def norm_4f55605d201f_42 : Norm := ⟨"县级以上地方人民政府及其有关部门", "推广绿色防控技术，指导农业生产经营者科学使用农药、兽药、化肥、饲料等农业投入品", .require⟩
theorem cases_4f55605d201f_42 : Cases norm_4f55605d201f_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　地方各级人民政府应当构建简约高效的基层管理体制，科学设置乡镇机构，加强乡村干部培训，健全农村基层服务体系，夯实乡村治理基础。 -/
def norm_4f55605d201f_47 : Norm := ⟨"地方各级人民政府", "构建简约高效的基层管理体制，科学设置乡镇机构，加强乡村干部培训，健全农村基层服务体系，夯实乡村治理基础", .require⟩
theorem cases_4f55605d201f_47 : Cases norm_4f55605d201f_47 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　地方各级人民政府应当加强基层执法队伍建设、法治宣传教育和人民调解工作，健全乡村矛盾纠纷调处化解机制和社会治安风险隐患信息化排查处置体系，建立完善乡村涉疫、涉诈等重点群体排查管控、精准劝阻长效机制，推进法治乡村建设。 -/
def norm_4f55605d201f_49 : Norm := ⟨"地方各级人民政府", "加强基层执法队伍建设、法治宣传教育和人民调解工作，健全乡村矛盾纠纷调处化解机制和社会治安风险隐患信息化排查处置体系，建立完善乡村涉疫、涉诈等重点群体排查管控、精准劝阻长效机制，推进法治乡村建设", .require⟩
theorem cases_4f55605d201f_49 : Cases norm_4f55605d201f_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　地方各级人民政府应当健全落实社会治安综合治理领导责任制，完善农村社会治安防控体系，加强农村综治中心和群防群治队伍规范化建设，深化拓展农村网格化服务管理，加强农村警务工作，推进平安四川建设。 -/
def norm_4f55605d201f_50 : Norm := ⟨"地方各级人民政府", "健全落实社会治安综合治理领导责任制，完善农村社会治安防控体系，加强农村综治中心和群防群治队伍规范化建设，深化拓展农村网格化服务管理，加强农村警务工作，推进平安四川建设", .require⟩
theorem cases_4f55605d201f_50 : Cases norm_4f55605d201f_50 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　地方各级人民政府应当加强社会公德、职业道德、家庭美德、个人品德教育，建立道德激励约束机制。 -/
def norm_4f55605d201f_51 : Norm := ⟨"地方各级人民政府", "加强社会公德、职业道德、家庭美德、个人品德教育，建立道德激励约束机制", .require⟩
theorem cases_4f55605d201f_51 : Cases norm_4f55605d201f_51 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　地方各级人民政府应当加强城乡交通物流、客运、水利、能源、信息网络、广播电视、消防和防灾减灾等公共基础设施和新型基础设施的统筹规划、建设、管护，促进城乡基础设施互联互通，保障乡村发展能源需求，保障农村饮用水安全，满足农民生产生活需要。 -/
def norm_4f55605d201f_53 : Norm := ⟨"地方各级人民政府", "加强城乡交通物流、客运、水利、能源、信息网络、广播电视、消防和防灾减灾等公共基础设施和新型基础设施的统筹规划、建设、管护，促进城乡基础设施互联互通，保障乡村发展能源需求，保障农村饮用水安全，满足农民生产生活需要", .require⟩
theorem cases_4f55605d201f_53 : Cases norm_4f55605d201f_53 .aligned .opposed := obligation _ _

/- 原文节选　第五十七条　地方各级人民政府及其有关部门应当采取措施增加农民收入，鼓励农民进城务工，拓宽增收渠道，全面落实城乡劳动者平等就业、同工同酬制度，建立健全有利于农民收入持续稳定增长的机制。 -/
def norm_4f55605d201f_57 : Norm := ⟨"地方各级人民政府及其有关部门", "采取措施增加农民收入，鼓励农民进城务工，拓宽增收渠道，全面落实城乡劳动者平等就业、同工同酬制度，建立健全有利于农民收入持续稳定增长的机制", .require⟩
theorem cases_4f55605d201f_57 : Cases norm_4f55605d201f_57 .aligned .opposed := obligation _ _

/- 原文节选　第五十八条　县级以上地方人民政府应当优先保障乡村振兴的财政投入，确保投入力度不断增强、总量持续增加、与乡村振兴目标任务相适应。 -/
def norm_4f55605d201f_58 : Norm := ⟨"县级以上地方人民政府", "优先保障乡村振兴的财政投入，确保投入力度不断增强、总量持续增加、与乡村振兴目标任务相适应", .require⟩
theorem cases_4f55605d201f_58 : Cases norm_4f55605d201f_58 .aligned .opposed := obligation _ _

/- 原文节选　第五十九条　地方各级人民政府应当采取措施巩固拓展脱贫攻坚成果，持续推动脱贫地区发展，增强脱贫地区内生发展能力。 -/
def norm_4f55605d201f_59 : Norm := ⟨"地方各级人民政府", "采取措施巩固拓展脱贫攻坚成果，持续推动脱贫地区发展，增强脱贫地区内生发展能力", .require⟩
theorem cases_4f55605d201f_59 : Cases norm_4f55605d201f_59 .aligned .opposed := obligation _ _

/- 原文节选　第六十条　县级以上地方人民政府应当深化放管服改革，优化乡村营商环境，鼓励和支持社会资本参与乡村振兴。 -/
def norm_4f55605d201f_60 : Norm := ⟨"县级以上地方人民政府", "深化放管服改革，优化乡村营商环境，鼓励和支持社会资本参与乡村振兴", .require⟩
theorem cases_4f55605d201f_60 : Cases norm_4f55605d201f_60 .aligned .opposed := obligation _ _

/- 原文节选　第六十一条　地方各级人民政府及其有关部门应当鼓励和引导各类金融服务机构将农业农村作为优先服务领域，创新金融产品和服务方式，满足乡村振兴融资需求。 -/
def norm_4f55605d201f_61 : Norm := ⟨"地方各级人民政府及其有关部门", "鼓励和引导各类金融服务机构将农业农村作为优先服务领域，创新金融产品和服务方式，满足乡村振兴融资需求", .require⟩
theorem cases_4f55605d201f_61 : Cases norm_4f55605d201f_61 .aligned .opposed := obligation _ _

/- 原文节选　第六十四条　地方各级人民政府应当实行乡村振兴战略实施目标责任制和考核评价制度。 -/
def norm_4f55605d201f_64 : Norm := ⟨"地方各级人民政府", "实行乡村振兴战略实施目标责任制和考核评价制度", .require⟩
theorem cases_4f55605d201f_64 : Cases norm_4f55605d201f_64 .aligned .opposed := obligation _ _

/- 原文节选　第六十五条　地方各级人民政府应当向上一级人民政府和同级人民代表大会或者常务委员会报告年度乡村振兴工作情况。 -/
def norm_4f55605d201f_65 : Norm := ⟨"地方各级人民政府", "向上一级人民政府和同级人民代表大会或者常务委员会报告年度乡村振兴工作情况", .require⟩
theorem cases_4f55605d201f_65 : Cases norm_4f55605d201f_65 .aligned .opposed := obligation _ _

/- 《四川省交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7533746815cf
-/
/- 原文节选　第九条　县级以上地方人民政府交通运输主管部门和交通运输综合行政执法机构应当运用广播电视、报刊和互联网等多种形式，加强交通运输领域法治宣传，营造全社会依法维护交通运输秩序的氛围。 -/
def norm_97e1d47f77c0_9 : Norm := ⟨"县级以上地方人民政府交通运输主管部门和交通运输综合行政执法机构", "运用广播电视、报刊和互联网等多种形式，加强交通运输领域法治宣传，营造全社会依法维护交通运输秩序的氛围", .require⟩
theorem cases_97e1d47f77c0_9 : Cases norm_97e1d47f77c0_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县级以上地方人民政府交通运输主管部门应当根据法律、法规、规章规定，建立交通运输综合行政执法事项目录，并进行动态调整。 -/
def norm_97e1d47f77c0_11 : Norm := ⟨"县级以上地方人民政府交通运输主管部门", "根据法律、法规、规章规定，建立交通运输综合行政执法事项目录，并进行动态调整", .require⟩
theorem cases_97e1d47f77c0_11 : Cases norm_97e1d47f77c0_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　省人民政府交通运输主管部门应当制定交通运输行政处罚裁量基准并向社会公布，规范行使行政处罚裁量权。 -/
def norm_97e1d47f77c0_12 : Norm := ⟨"省人民政府交通运输主管部门", "制定交通运输行政处罚裁量基准并向社会公布，规范行使行政处罚裁量权", .require⟩
theorem cases_97e1d47f77c0_12 : Cases norm_97e1d47f77c0_12 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　交通运输综合行政执法机构应当依法以文字、音像等形式，对交通运输综合行政执法的启动、调查取证、审核、决定、送达、执行等进行全过程记录并归档保存。 -/
def norm_97e1d47f77c0_15 : Norm := ⟨"交通运输综合行政执法机构", "依法以文字、音像等形式，对交通运输综合行政执法的启动、调查取证、审核、决定、送达、执行等进行全过程记录并归档保存", .require⟩
theorem cases_97e1d47f77c0_15 : Cases norm_97e1d47f77c0_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　交通运输综合行政执法机构应当合法、及时、客观、全面地收集证据材料。 -/
def norm_97e1d47f77c0_17 : Norm := ⟨"交通运输综合行政执法机构", "合法、及时、客观、全面地收集证据材料", .require⟩
theorem cases_97e1d47f77c0_17 : Cases norm_97e1d47f77c0_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　交通运输主管部门应当与相关部门或者单位建立执法联动机制，加强信息共享和执法协作。 -/
def norm_97e1d47f77c0_22 : Norm := ⟨"交通运输主管部门", "与相关部门或者单位建立执法联动机制，加强信息共享和执法协作", .require⟩
theorem cases_97e1d47f77c0_22 : Cases norm_97e1d47f77c0_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　交通运输主管部门应当与公安、应急管理、农业农村、市场监管、城市管理、综合执法等相关部门加强协作配合，在重点领域推行联合执法，减少多头执法、避免重复执法。 -/
def norm_97e1d47f77c0_23 : Norm := ⟨"交通运输主管部门", "与公安、应急管理、农业农村、市场监管、城市管理、综合执法等相关部门加强协作配合，在重点领域推行联合执法，减少多头执法、避免重复执法", .require⟩
theorem cases_97e1d47f77c0_23 : Cases norm_97e1d47f77c0_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　交通运输主管部门应当与司法机关加强协调配合，完善交通运输综合行政执法和刑事司法衔接机制，建立健全案件移送程序和标准，推进信息共享、案情通报制度化。 -/
def norm_97e1d47f77c0_25 : Norm := ⟨"交通运输主管部门", "与司法机关加强协调配合，完善交通运输综合行政执法和刑事司法衔接机制，建立健全案件移送程序和标准，推进信息共享、案情通报制度化", .require⟩
theorem cases_97e1d47f77c0_25 : Cases norm_97e1d47f77c0_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　交通运输主管部门应当建立以信用为基础的新型监管机制，按照规定开展信用奖惩，依法依规实施联合惩戒。 -/
def norm_97e1d47f77c0_26 : Norm := ⟨"交通运输主管部门", "建立以信用为基础的新型监管机制，按照规定开展信用奖惩，依法依规实施联合惩戒", .require⟩
theorem cases_97e1d47f77c0_26 : Cases norm_97e1d47f77c0_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　交通运输主管部门应当加强与相邻省（区、市）交通运输主管部门的沟通衔接，加强交通运输领域执法协作。 -/
def norm_97e1d47f77c0_27 : Norm := ⟨"交通运输主管部门", "加强与相邻省（区、市）交通运输主管部门的沟通衔接，加强交通运输领域执法协作", .require⟩
theorem cases_97e1d47f77c0_27 : Cases norm_97e1d47f77c0_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　交通运输主管部门应当建立执法培训、岗位交流、督查考核和责任追究等制度，通过暗访督查、案卷评查、组织考试、受理投诉举报等方式，加强对交通运输综合行政执法机构以及乡镇人民政府、街道办事处交通运输综合行政执法业务工作的指导、监督和执法人员的培训。 -/
def norm_97e1d47f77c0_28 : Norm := ⟨"交通运输主管部门", "建立执法培训、岗位交流、督查考核和责任追究等制度，通过暗访督查、案卷评查、组织考试、受理投诉举报等方式，加强对交通运输综合行政执法机构以及乡镇人民政府、街道办事处交通运输综合行政执法业务工作的指导、监督和执法人员的培训", .require⟩
theorem cases_97e1d47f77c0_28 : Cases norm_97e1d47f77c0_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　交通运输主管部门应当定期开展执法机构和执法人员评议考核，通过座谈、现场测评、问卷调查等多种形式广泛听取社会各界意见，加强行政执法职权行使和监管责任履行情况的检查、评价和结果运用。 -/
def norm_97e1d47f77c0_29 : Norm := ⟨"交通运输主管部门", "定期开展执法机构和执法人员评议考核，通过座谈、现场测评、问卷调查等多种形式广泛听取社会各界意见，加强行政执法职权行使和监管责任履行情况的检查、评价和结果运用", .require⟩
theorem cases_97e1d47f77c0_29 : Cases norm_97e1d47f77c0_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县级以上地方人民政府行政执法监督机关应当加强对本级交通运输综合行政执法工作的监督检查。 -/
def norm_97e1d47f77c0_30 : Norm := ⟨"县级以上地方人民政府行政执法监督机关", "加强对本级交通运输综合行政执法工作的监督检查", .require⟩
theorem cases_97e1d47f77c0_30 : Cases norm_97e1d47f77c0_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　交通运输主管部门应当自觉接受人大代表、政协委员、企事业单位、群众代表、媒体等对交通运输综合行政执法工作的监督。 -/
def norm_97e1d47f77c0_31 : Norm := ⟨"交通运输主管部门", "自觉接受人大代表、政协委员、企事业单位、群众代表、媒体等对交通运输综合行政执法工作的监督", .require⟩
theorem cases_97e1d47f77c0_31 : Cases norm_97e1d47f77c0_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　县级以上地方人民政府应当将交通运输综合行政执法经费列入同级预算，保障交通运输综合行政执法工作所需经费。 -/
def norm_97e1d47f77c0_33 : Norm := ⟨"县级以上地方人民政府", "将交通运输综合行政执法经费列入同级预算，保障交通运输综合行政执法工作所需经费", .require⟩
theorem cases_97e1d47f77c0_33 : Cases norm_97e1d47f77c0_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　县级以上地方人民政府及其相关部门应当按照国家和省有关规定和标准，配置交通运输综合行政执法工作所需办公场所和设施以及执法车辆（船艇）、执法服装、执法装备等。 -/
def norm_97e1d47f77c0_34 : Norm := ⟨"县级以上地方人民政府及其相关部门", "按照国家和省有关规定和标准，配置交通运输综合行政执法工作所需办公场所和设施以及执法车辆（船艇）、执法服装、执法装备等", .require⟩
theorem cases_97e1d47f77c0_34 : Cases norm_97e1d47f77c0_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　县级以上地方人民政府应当根据区域面积、人口数量、路网规模、管理车船量等因素，配备适应工作需要的交通运输综合行政执法人员。 -/
def norm_97e1d47f77c0_35 : Norm := ⟨"县级以上地方人民政府", "根据区域面积、人口数量、路网规模、管理车船量等因素，配备适应工作需要的交通运输综合行政执法人员", .require⟩
theorem cases_97e1d47f77c0_35 : Cases norm_97e1d47f77c0_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　交通运输主管部门应当加强执法人员职业道德教育和业务能力培训，提升执法人员业务水平和综合素质。 -/
def norm_97e1d47f77c0_36 : Norm := ⟨"交通运输主管部门", "加强执法人员职业道德教育和业务能力培训，提升执法人员业务水平和综合素质", .require⟩
theorem cases_97e1d47f77c0_36 : Cases norm_97e1d47f77c0_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　县级以上地方人民政府应当推动交通运输执法力量向基层倾斜，加强基层执法队伍建设，推进交通运输基层执法队伍职业化、基层执法站所标准化、基层管理制度规范化、基层执法工作信息化。 -/
def norm_97e1d47f77c0_37 : Norm := ⟨"县级以上地方人民政府", "推动交通运输执法力量向基层倾斜，加强基层执法队伍建设，推进交通运输基层执法队伍职业化、基层执法站所标准化、基层管理制度规范化、基层执法工作信息化", .require⟩
theorem cases_97e1d47f77c0_37 : Cases norm_97e1d47f77c0_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　交通运输综合行政执法人员应当依法履行职责，依照相关规定实行失职问责、尽职免责。 -/
def norm_97e1d47f77c0_41 : Norm := ⟨"交通运输综合行政执法人员", "依法履行职责，依照相关规定实行失职问责、尽职免责", .require⟩
theorem cases_97e1d47f77c0_41 : Cases norm_97e1d47f77c0_41 .aligned .opposed := obligation _ _

/- 《四川省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873e92931d9
-/
/- 原文节选　第十条　产品质量检验机构必须具备相应的检测条件和能力，经国家和省产品质量监督部门或其授权的部门考核合格后，方可承担产品质量检验工作。 -/
def norm_cbb4cd943c9c_10 : Norm := ⟨"产品质量检验机构", "具备相应的检测条件和能力，经国家和省产品质量监督部门或其授权的部门考核合格后，方可承担产品质量检验工作", .require⟩
theorem cases_cbb4cd943c9c_10 : Cases norm_cbb4cd943c9c_10 .aligned .opposed := obligation _ _

/- 《四川省人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b14f6133e6c
-/
/- 原文节选　第七条　代表应当坚持以人民为中心的发展思想，忠实代表人民的利益和意志，通过走访群众和参加专题调研、视察、代表小组活动、座谈交流等多种形式，深入实际，深入基层，了解全省和本行政区域内的情况和问题，听取原选举单位和人民群众的意见和要求，在此基础上认真提出建议、批评和意见。 -/
def norm_fd90b509d8b8_7 : Norm := ⟨"代表", "坚持以人民为中心的发展思想，忠实代表人民的利益和意志，通过走访群众和参加专题调研、视察、代表小组活动、座谈交流等多种形式，深入实际，深入基层，了解全省和本行政区域内的情况和问题，听取原选举单位和人民群众的意见和要求，在此基础上认真提出建议、批评和意见", .require⟩
theorem cases_fd90b509d8b8_7 : Cases norm_fd90b509d8b8_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　代表应当主要围绕全省工作大局，关系改革发展稳定和人民群众切身利益、社会普遍关注的问题，对省人民代表大会及其常务委员会、省人民政府及其工作部门、省监察委员会、省高级人民法院、省人民检察院和其他机关、组织的工作提出建议、批评和意见。 -/
def norm_fd90b509d8b8_8 : Norm := ⟨"代表", "主要围绕全省工作大局，关系改革发展稳定和人民群众切身利益、社会普遍关注的问题，对省人民代表大会及其常务委员会、省人民政府及其工作部门、省监察委员会、省高级人民法院、省人民检察院和其他机关、组织的工作提出建议、批评和意见", .require⟩
theorem cases_fd90b509d8b8_8 : Cases norm_fd90b509d8b8_8 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　省人民代表大会常务委员会代表工作机构应当会同有关方面建立代表提出建议、批评和意见的沟通协调机制，健全代表信息化工作平台，开展代表履职学习培训，拓宽代表知情知政渠道，协助代表了解有关法律规定和提出建议、批评和意见的基本要求。 -/
def norm_fd90b509d8b8_15 : Norm := ⟨"省人民代表大会常务委员会代表工作机构", "会同有关方面建立代表提出建议、批评和意见的沟通协调机制，健全代表信息化工作平台，开展代表履职学习培训，拓宽代表知情知政渠道，协助代表了解有关法律规定和提出建议、批评和意见的基本要求", .require⟩
theorem cases_fd90b509d8b8_15 : Cases norm_fd90b509d8b8_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　省人民代表大会常务委员会代表工作机构应当向代表及代表原选举单位通报代表建议、批评和意见的交办情况。 -/
def norm_fd90b509d8b8_21 : Norm := ⟨"省人民代表大会常务委员会代表工作机构", "向代表及代表原选举单位通报代表建议、批评和意见的交办情况", .require⟩
theorem cases_fd90b509d8b8_21 : Cases norm_fd90b509d8b8_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　承办单位应当将办理代表建议、批评和意见与转变工作作风和推动改进工作有效结合起来，加强同代表的联系，加强同人民群众的联系，了解民情，汇集民意，集中民智，认真研究、积极采纳代表合理意见，充分发挥代表建议、批评和意见在推动科学决策、民主决策、依法决策方面的重要作用。 -/
def norm_fd90b509d8b8_22 : Norm := ⟨"承办单位", "将办理代表建议、批评和意见与转变工作作风和推动改进工作有效结合起来，加强同代表的联系，加强同人民群众的联系，了解民情，汇集民意，集中民智，认真研究、积极采纳代表合理意见，充分发挥代表建议、批评和意见在推动科学决策、民主决策、依法决策方面的重要作用", .require⟩
theorem cases_fd90b509d8b8_22 : Cases norm_fd90b509d8b8_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　承办单位应当建立和健全办理代表建议、批评和意见的工作制度，实行单位主要负责人、分管负责人、内设机构负责人、具体承办人员分级负责制，规范办理程序，强化逐件办结，加强对办理过程和结果的督导，努力提高办理工作质效。 -/
def norm_fd90b509d8b8_23 : Norm := ⟨"承办单位", "建立和健全办理代表建议、批评和意见的工作制度，实行单位主要负责人、分管负责人、内设机构负责人、具体承办人员分级负责制，规范办理程序，强化逐件办结，加强对办理过程和结果的督导，努力提高办理工作质效", .require⟩
theorem cases_fd90b509d8b8_23 : Cases norm_fd90b509d8b8_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　承办单位应当自代表建议、批评和意见交办之日起三个月内将办理结果答复代表并办结。 -/
def norm_fd90b509d8b8_28 : Norm := ⟨"承办单位", "自代表建议、批评和意见交办之日起三个月内将办理结果答复代表并办结", .require⟩
theorem cases_fd90b509d8b8_28 : Cases norm_fd90b509d8b8_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　承办单位应当建立代表建议、批评和意见办理答复承诺解决事项台账，抓好跟踪落实工作，确保按时兑现承诺。 -/
def norm_fd90b509d8b8_33 : Norm := ⟨"承办单位", "建立代表建议、批评和意见办理答复承诺解决事项台账，抓好跟踪落实工作，确保按时兑现承诺", .require⟩
theorem cases_fd90b509d8b8_33 : Cases norm_fd90b509d8b8_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　省人民代表大会常务委员会代表工作机构应当对重点督办建议、批评和意见办理工作情况进行综合分析。 -/
def norm_fd90b509d8b8_39 : Norm := ⟨"省人民代表大会常务委员会代表工作机构", "对重点督办建议、批评和意见办理工作情况进行综合分析", .require⟩
theorem cases_fd90b509d8b8_39 : Cases norm_fd90b509d8b8_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　省人民代表大会常务委员会代表工作机构应当加强与承办单位及相关工作统筹协调机构（部门）的沟通联系，掌握办理工作进度，督促代表建议、批评和意见办理工作的落实。 -/
def norm_fd90b509d8b8_41 : Norm := ⟨"省人民代表大会常务委员会代表工作机构", "加强与承办单位及相关工作统筹协调机构（部门）的沟通联系，掌握办理工作进度，督促代表建议、批评和意见办理工作的落实", .require⟩
theorem cases_fd90b509d8b8_41 : Cases norm_fd90b509d8b8_41 .aligned .opposed := obligation _ _

/- 《四川省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc028d4f20157
-/
/- 原文节选　第八条　省人民代表大会及其常务委员会应当发挥在地方立法工作中的主导作用，加强对立法工作的组织协调。 -/
def norm_1760ab9b4aa8_8 : Norm := ⟨"省人民代表大会及其常务委员会", "发挥在地方立法工作中的主导作用，加强对立法工作的组织协调", .require⟩
theorem cases_1760ab9b4aa8_8 : Cases norm_1760ab9b4aa8_8 .aligned .opposed := obligation _ _

/- 《四川省人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a74c47dd7060f
-/
/- 原文节选　第三十四条　人民调解委员会应当积极配合人民法院审理涉及人民调解的案件。 -/
def norm_93e482a949c5_34 : Norm := ⟨"人民调解委员会", "积极配合人民法院审理涉及人民调解的案件", .require⟩
theorem cases_93e482a949c5_34 : Cases norm_93e482a949c5_34 .aligned .opposed := obligation _ _

/- 《四川省价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288359213bdf
-/
/- 原文节选　第五条　县级以上各级人民政府应当加强价格调控、管理和监督，建立健全必要的价格调控体系，维护正常的市场价格秩序和市场价格总水平的基本稳定。 -/
def norm_b18bf3acba7a_5 : Norm := ⟨"县级以上各级人民政府", "加强价格调控、管理和监督，建立健全必要的价格调控体系，维护正常的市场价格秩序和市场价格总水平的基本稳定", .require⟩
theorem cases_b18bf3acba7a_5 : Cases norm_b18bf3acba7a_5 .aligned .opposed := obligation _ _

/- 《四川省企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601734c16c8eb1b45
-/
/- 原文节选　第四条　县级以上地方人民政府应当加强对企业和企业经营者权益保护工作的领导，组织、协调和督促有关部门依法做好企业和企业经营者权益保护工作。 -/
def norm_858059421c4d_4 : Norm := ⟨"县级以上地方人民政府", "加强对企业和企业经营者权益保护工作的领导，组织、协调和督促有关部门依法做好企业和企业经营者权益保护工作", .require⟩
theorem cases_858059421c4d_4 : Cases norm_858059421c4d_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　省人民政府应当建立全省统一的企业维权服务平台，受理涉及企业和企业经营者权益的投诉、举报，实行统一受理、按责转办，统一督办、限时办结，统一考核、严格问责。 -/
def norm_858059421c4d_6 : Norm := ⟨"省人民政府", "建立全省统一的企业维权服务平台，受理涉及企业和企业经营者权益的投诉、举报，实行统一受理、按责转办，统一督办、限时办结，统一考核、严格问责", .require⟩
theorem cases_858059421c4d_6 : Cases norm_858059421c4d_6 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级以上地方人民政府及其部门应当加强政务诚信建设，强化对政府采购、政府和社会资本合作、招标投标、招商引资、地方政府债务的诚信管理，建立政务领域诚信记录制度。 -/
def norm_858059421c4d_12 : Norm := ⟨"县级以上地方人民政府及其部门", "加强政务诚信建设，强化对政府采购、政府和社会资本合作、招标投标、招商引资、地方政府债务的诚信管理，建立政务领域诚信记录制度", .require⟩
theorem cases_858059421c4d_12 : Cases norm_858059421c4d_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　行政机关应当依照法律、法规规定的条件、程序、期限实施行政许可。 -/
def norm_858059421c4d_13 : Norm := ⟨"行政机关", "依照法律、法规规定的条件、程序、期限实施行政许可", .require⟩
theorem cases_858059421c4d_13 : Cases norm_858059421c4d_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　任何单位和个人不得通过威胁、恐吓、人身攻击、人身伤害、非法限制人身自由等违法行为解决涉企经济纠纷。 -/
def norm_858059421c4d_15 : Norm := ⟨"任何单位和个人", "通过威胁、恐吓、人身攻击、人身伤害、非法限制人身自由等违法行为解决涉企经济纠纷", .forbid⟩
theorem cases_858059421c4d_15 : Cases norm_858059421c4d_15 .opposed .aligned := prohibition _ _

/- 原文节选　第二十三条　县级以上地方人民政府人力资源社会保障部门应当会同同级工会和工商业联合会、企业联合会建立、完善劳动关系三方协商机制，对劳动争议预防、集体劳动争议和劳动关系突发事件处理等依法提出合理解决措施，促进劳动关系和谐。 -/
def norm_858059421c4d_23 : Norm := ⟨"县级以上地方人民政府人力资源社会保障部门", "会同同级工会和工商业联合会、企业联合会建立、完善劳动关系三方协商机制，对劳动争议预防、集体劳动争议和劳动关系突发事件处理等依法提出合理解决措施，促进劳动关系和谐", .require⟩
theorem cases_858059421c4d_23 : Cases norm_858059421c4d_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　相关国家机关应当建立和完善企业自主创新、技术改造、人才培养和品牌培育的引导、支持机制，设立知识产权快速维权援助平台，依法保护企业知识产权。 -/
def norm_858059421c4d_24 : Norm := ⟨"相关国家机关", "建立和完善企业自主创新、技术改造、人才培养和品牌培育的引导、支持机制，设立知识产权快速维权援助平台，依法保护企业知识产权", .require⟩
theorem cases_858059421c4d_24 : Cases norm_858059421c4d_24 .aligned .opposed := obligation _ _

/- 《四川省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd77c8394e85
-/
/- 原文节选　第四条　县级以上地方人民政府应当加强对本行政区域内优化营商环境工作的组织领导，建立健全统筹推进、督促落实优化营商环境工作的相关机制，及时协调、解决优化营商环境工作中的重大问题。 -/
def norm_09cb5b8524e2_4 : Norm := ⟨"县级以上地方人民政府", "加强对本行政区域内优化营商环境工作的组织领导，建立健全统筹推进、督促落实优化营商环境工作的相关机制，及时协调、解决优化营商环境工作中的重大问题", .require⟩
theorem cases_09cb5b8524e2_4 : Cases norm_09cb5b8524e2_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　省人民政府发展改革部门应当按照国家营商环境评价体系要求，建立营商环境评价制度，运用第三方评估等方式开展评价工作并公布评价结果，发挥营商环境评价制度对优化营商环境的引领和督促作用。 -/
def norm_09cb5b8524e2_7 : Norm := ⟨"省人民政府发展改革部门", "按照国家营商环境评价体系要求，建立营商环境评价制度，运用第三方评估等方式开展评价工作并公布评价结果，发挥营商环境评价制度对优化营商环境的引领和督促作用", .require⟩
theorem cases_09cb5b8524e2_7 : Cases norm_09cb5b8524e2_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县级以上地方人民政府及其有关部门应当结合实际，探索具体可行的优化营商环境新经验、新做法，并复制推广行之有效的改革措施。 -/
def norm_09cb5b8524e2_9 : Norm := ⟨"县级以上地方人民政府及其有关部门", "结合实际，探索具体可行的优化营商环境新经验、新做法，并复制推广行之有效的改革措施", .require⟩
theorem cases_09cb5b8524e2_9 : Cases norm_09cb5b8524e2_9 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级以上地方人民政府及其有关部门应当建立公共资源交易制度，加快推进公共资源电子化交易。 -/
def norm_09cb5b8524e2_15 : Norm := ⟨"县级以上地方人民政府及其有关部门", "建立公共资源交易制度，加快推进公共资源电子化交易", .require⟩
theorem cases_09cb5b8524e2_15 : Cases norm_09cb5b8524e2_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　公用企事业单位应当公开服务范围、标准、收费、流程、完成时限等信息，简化报装程序、压缩报装时间、降低报装成本。 -/
def norm_09cb5b8524e2_17 : Norm := ⟨"公用企事业单位", "公开服务范围、标准、收费、流程、完成时限等信息，简化报装程序、压缩报装时间、降低报装成本", .require⟩
theorem cases_09cb5b8524e2_17 : Cases norm_09cb5b8524e2_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级以上地方人民政府及其有关部门应当制定鼓励措施，引导金融机构为市场主体提供优质金融服务。 -/
def norm_09cb5b8524e2_18 : Norm := ⟨"县级以上地方人民政府及其有关部门", "制定鼓励措施，引导金融机构为市场主体提供优质金融服务", .require⟩
theorem cases_09cb5b8524e2_18 : Cases norm_09cb5b8524e2_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　税务部门应当公布税收优惠项目清单，确保市场主体及时享受减税、免税、出口退税等有关税收优惠。 -/
def norm_09cb5b8524e2_20 : Norm := ⟨"税务部门", "公布税收优惠项目清单，确保市场主体及时享受减税、免税、出口退税等有关税收优惠", .require⟩
theorem cases_09cb5b8524e2_20 : Cases norm_09cb5b8524e2_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　县级以上地方人民政府有关部门应当加大反垄断和反不正当竞争执法力度，有效预防和制止市场经济活动中的垄断行为、不正当竞争行为以及滥用行政权力排除、限制竞争的行为。 -/
def norm_09cb5b8524e2_27 : Norm := ⟨"县级以上地方人民政府有关部门", "加大反垄断和反不正当竞争执法力度，有效预防和制止市场经济活动中的垄断行为、不正当竞争行为以及滥用行政权力排除、限制竞争的行为", .require⟩
theorem cases_09cb5b8524e2_27 : Cases norm_09cb5b8524e2_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　县级以上地方人民政府及其有关部门应当完善政策措施、强化创新服务，鼓励和支持市场主体拓展创新空间，持续推进产品、技术、商业模式、管理等创新。 -/
def norm_09cb5b8524e2_29 : Norm := ⟨"县级以上地方人民政府及其有关部门", "完善政策措施、强化创新服务，鼓励和支持市场主体拓展创新空间，持续推进产品、技术、商业模式、管理等创新", .require⟩
theorem cases_09cb5b8524e2_29 : Cases norm_09cb5b8524e2_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　地方各级人民政府及其有关部门应当构建亲清新型政商关系，建立政企沟通机制，及时倾听和回应市场主体的合理建议与诉求，依法解决市场主体生产经营中遇到的困难和问题。 -/
def norm_09cb5b8524e2_35 : Norm := ⟨"地方各级人民政府及其有关部门", "构建亲清新型政商关系，建立政企沟通机制，及时倾听和回应市场主体的合理建议与诉求，依法解决市场主体生产经营中遇到的困难和问题", .require⟩
theorem cases_09cb5b8524e2_35 : Cases norm_09cb5b8524e2_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　县级以上地方人民政府应当定期编制并向社会公布行政审批中介服务事项清单，明确中介服务事项及其法律、法规或者国务院决定依据。 -/
def norm_09cb5b8524e2_36 : Norm := ⟨"县级以上地方人民政府", "定期编制并向社会公布行政审批中介服务事项清单，明确中介服务事项及其法律、法规或者国务院决定依据", .require⟩
theorem cases_09cb5b8524e2_36 : Cases norm_09cb5b8524e2_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　县级以上地方人民政府及其有关部门应当培育和发展各类行业协会商会，依法规范和监督行业协会商会的收费、评比、认证等行为，支持成渝地区行业协会商会沟通交流互认。 -/
def norm_09cb5b8524e2_38 : Norm := ⟨"县级以上地方人民政府及其有关部门", "培育和发展各类行业协会商会，依法规范和监督行业协会商会的收费、评比、认证等行为，支持成渝地区行业协会商会沟通交流互认", .require⟩
theorem cases_09cb5b8524e2_38 : Cases norm_09cb5b8524e2_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　县级以上地方人民政府及其有关部门应当统一政务服务标准，创新政务服务方式，推动区块链、人工智能、大数据、物联网等新一代信息技术在政务服务领域的应用，不断提高政务服务质量，为市场主体提供规范、便利、高效的政务服务。 -/
def norm_09cb5b8524e2_40 : Norm := ⟨"县级以上地方人民政府及其有关部门", "统一政务服务标准，创新政务服务方式，推动区块链、人工智能、大数据、物联网等新一代信息技术在政务服务领域的应用，不断提高政务服务质量，为市场主体提供规范、便利、高效的政务服务", .require⟩
theorem cases_09cb5b8524e2_40 : Cases norm_09cb5b8524e2_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　省人民政府应当按照减环节、减材料、减时限要求和国家标准规范，组织编制全省统一的政务服务事项清单，逐项明确事项名称、设定依据、实施机关、实施范围、申请材料、办理程序、办理时限、有效期等并向社会公开。 -/
def norm_09cb5b8524e2_41 : Norm := ⟨"省人民政府", "按照减环节、减材料、减时限要求和国家标准规范，组织编制全省统一的政务服务事项清单，逐项明确事项名称、设定依据、实施机关、实施范围、申请材料、办理程序、办理时限、有效期等并向社会公开", .require⟩
theorem cases_09cb5b8524e2_41 : Cases norm_09cb5b8524e2_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　县级以上地方人民政府应当强化跨地区、跨部门、跨层级协同审批和并联审批，提高涉企事项办理效率。 -/
def norm_09cb5b8524e2_43 : Norm := ⟨"县级以上地方人民政府", "强化跨地区、跨部门、跨层级协同审批和并联审批，提高涉企事项办理效率", .require⟩
theorem cases_09cb5b8524e2_43 : Cases norm_09cb5b8524e2_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　县级以上地方人民政府应当深化投资审批制度改革，分类精简审批要件，优化技术审查，规范投资审批程序，协同项目决策与用地、规划等建设条件的落实，实行相关审批在线并联办理。 -/
def norm_09cb5b8524e2_49 : Norm := ⟨"县级以上地方人民政府", "深化投资审批制度改革，分类精简审批要件，优化技术审查，规范投资审批程序，协同项目决策与用地、规划等建设条件的落实，实行相关审批在线并联办理", .require⟩
theorem cases_09cb5b8524e2_49 : Cases norm_09cb5b8524e2_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　县级以上地方人民政府应当公布依法保留的证明事项清单，逐项列明设定依据、开具单位、办事指南等。 -/
def norm_09cb5b8524e2_53 : Norm := ⟨"县级以上地方人民政府", "公布依法保留的证明事项清单，逐项列明设定依据、开具单位、办事指南等", .require⟩
theorem cases_09cb5b8524e2_53 : Cases norm_09cb5b8524e2_53 .aligned .opposed := obligation _ _

/- 原文节选　第五十六条　县级以上地方人民政府及其有关部门应当推行政策兑现事项集成服务模式，全面梳理需要使用财政资金支付的行政奖励、资助、补贴等各项惠企政策，编制政策兑现事项清单，并完善政府网站、政务新媒体的惠企政策集中发布、归类展示、查询搜索等功能，为市场主体提供统一便捷的获取渠道，提高市场主体对惠企政策的知晓度。 -/
def norm_09cb5b8524e2_56 : Norm := ⟨"县级以上地方人民政府及其有关部门", "推行政策兑现事项集成服务模式，全面梳理需要使用财政资金支付的行政奖励、资助、补贴等各项惠企政策，编制政策兑现事项清单，并完善政府网站、政务新媒体的惠企政策集中发布、归类展示、查询搜索等功能，为市场主体提供统一便捷的获取渠道，提高市场主体对惠企政策的知晓度", .require⟩
theorem cases_09cb5b8524e2_56 : Cases norm_09cb5b8524e2_56 .aligned .opposed := obligation _ _

/- 原文节选　第五十七条　县级以上地方人民政府及其有关部门应当创新制度机制，完善人才引进、培养、激励、保障等政策措施，为优化营商环境提供人力资源支撑。 -/
def norm_09cb5b8524e2_57 : Norm := ⟨"县级以上地方人民政府及其有关部门", "创新制度机制，完善人才引进、培养、激励、保障等政策措施，为优化营商环境提供人力资源支撑", .require⟩
theorem cases_09cb5b8524e2_57 : Cases norm_09cb5b8524e2_57 .aligned .opposed := obligation _ _

/- 原文节选　第七十条　省人民政府有关部门应当按照职责分工加强对司法鉴定、资产评估等专业机构的监督、指导，督促专业机构优化工作流程、压缩工作时限，提高鉴定评估质量。 -/
def norm_09cb5b8524e2_70 : Norm := ⟨"省人民政府有关部门", "按照职责分工加强对司法鉴定、资产评估等专业机构的监督、指导，督促专业机构优化工作流程、压缩工作时限，提高鉴定评估质量", .require⟩
theorem cases_09cb5b8524e2_70 : Cases norm_09cb5b8524e2_70 .aligned .opposed := obligation _ _

end LocalLaw.Duty
