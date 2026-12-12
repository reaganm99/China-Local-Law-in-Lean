import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《安徽省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d01807428dbf70a75
-/
/- 原文节选　第五条　县级以上人民政府应当加强对教育督导工作的领导，将教育督导经费列入财政预算，并根据本行政区域教育规模和教育督导工作需求，保障教育督导工作人员配备和工作条件。 -/
def norm_96c7bb66ac1e_5 : Norm := ⟨"县级以上人民政府", "加强对教育督导工作的领导，将教育督导经费列入财政预算，并根据本行政区域教育规模和教育督导工作需求，保障教育督导工作人员配备和工作条件", .require⟩
theorem cases_96c7bb66ac1e_5 : Cases norm_96c7bb66ac1e_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　教育督导机构应当配备督学，包括专职督学和兼职督学。 -/
def norm_96c7bb66ac1e_7 : Norm := ⟨"教育督导机构", "配备督学，包括专职督学和兼职督学", .require⟩
theorem cases_96c7bb66ac1e_7 : Cases norm_96c7bb66ac1e_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　教育督导机构应当为督学开展工作提供必要的条件保障。 -/
def norm_96c7bb66ac1e_10 : Norm := ⟨"教育督导机构", "为督学开展工作提供必要的条件保障", .require⟩
theorem cases_96c7bb66ac1e_10 : Cases norm_96c7bb66ac1e_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　教育督导机构应当建立督学考核和激励机制，定期对督学履行职责情况进行考核。 -/
def norm_96c7bb66ac1e_11 : Norm := ⟨"教育督导机构", "建立督学考核和激励机制，定期对督学履行职责情况进行考核", .require⟩
theorem cases_96c7bb66ac1e_11 : Cases norm_96c7bb66ac1e_11 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　教育督导机构应当根据本行政区域内的教育发展现状和实际需要，建立教育评估监测机制，完善教育评估监测标准和规程，组织开展教育评估监测工作。 -/
def norm_96c7bb66ac1e_14 : Norm := ⟨"教育督导机构", "根据本行政区域内的教育发展现状和实际需要，建立教育评估监测机制，完善教育评估监测标准和规程，组织开展教育评估监测工作", .require⟩
theorem cases_96c7bb66ac1e_14 : Cases norm_96c7bb66ac1e_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　被督导单位应当根据督导意见书进行整改，并将整改情况报告教育督导机构。 -/
def norm_96c7bb66ac1e_23 : Norm := ⟨"被督导单位", "根据督导意见书进行整改，并将整改情况报告教育督导机构", .require⟩
theorem cases_96c7bb66ac1e_23 : Cases norm_96c7bb66ac1e_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　教育督导机构应当建立健全教育督导复查制度，对督导发现问题的整改情况及时进行复查，巩固督导成效。 -/
def norm_96c7bb66ac1e_24 : Norm := ⟨"教育督导机构", "建立健全教育督导复查制度，对督导发现问题的整改情况及时进行复查，巩固督导成效", .require⟩
theorem cases_96c7bb66ac1e_24 : Cases norm_96c7bb66ac1e_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　县级以上人民政府及其有关部门应当按照国家有关规定落实教育督导激励和问责制度。 -/
def norm_96c7bb66ac1e_26 : Norm := ⟨"县级以上人民政府及其有关部门", "按照国家有关规定落实教育督导激励和问责制度", .require⟩
theorem cases_96c7bb66ac1e_26 : Cases norm_96c7bb66ac1e_26 .aligned .opposed := obligation _ _

/- 《安徽省文化市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128472fa00645
-/
/- 原文节选　第四条　省人民政府文化行政部门应当制定全省文化市场发展的总体规划。 -/
def norm_fe34fe33036a_4 : Norm := ⟨"省人民政府文化行政部门", "制定全省文化市场发展的总体规划", .require⟩
theorem cases_fe34fe33036a_4 : Cases norm_fe34fe33036a_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　各级人民政府应当加强农村文化建设，制定优惠政策，扶持、培育农村文化市场发展，促进农村文化市场繁荣。 -/
def norm_fe34fe33036a_5 : Norm := ⟨"各级人民政府", "加强农村文化建设，制定优惠政策，扶持、培育农村文化市场发展，促进农村文化市场繁荣", .require⟩
theorem cases_fe34fe33036a_5 : Cases norm_fe34fe33036a_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　县级以上人民政府应当加强对文化市场管理工作的领导，保障文化市场管理工作所需经费。 -/
def norm_fe34fe33036a_6 : Norm := ⟨"县级以上人民政府", "加强对文化市场管理工作的领导，保障文化市场管理工作所需经费", .require⟩
theorem cases_fe34fe33036a_6 : Cases norm_fe34fe33036a_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　营业性演出场所经营单位不得为未经批准的营业性演出提供演出场地服务。 -/
def norm_fe34fe33036a_20 : Norm := ⟨"营业性演出场所经营单位", "为未经批准的营业性演出提供演出场地服务", .forbid⟩
theorem cases_fe34fe33036a_20 : Cases norm_fe34fe33036a_20 .opposed .aligned := prohibition _ _

/- 原文节选　第三十条　文化经营单位应当维护经营场所的正常秩序，保持经营场所的卫生条件符合标准，保障经营场所的消防等安全设施能够正常使用。 -/
def norm_fe34fe33036a_30 : Norm := ⟨"文化经营单位", "维护经营场所的正常秩序，保持经营场所的卫生条件符合标准，保障经营场所的消防等安全设施能够正常使用", .require⟩
theorem cases_fe34fe33036a_30 : Cases norm_fe34fe33036a_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　文化经营单位应当在核准的范围内开展经营活动，并对经营和服务的项目明码标价。 -/
def norm_fe34fe33036a_32 : Norm := ⟨"文化经营单位", "在核准的范围内开展经营活动，并对经营和服务的项目明码标价", .require⟩
theorem cases_fe34fe33036a_32 : Cases norm_fe34fe33036a_32 .aligned .opposed := obligation _ _

/- 《安徽省新就业形态劳动者劳动权益保障规定》
https://flk.npc.gov.cn/detail?id=ff808181987864eb01987e3a49802dee
-/
/- 原文节选　第三条　县级以上人民政府应当加强对新就业形态劳动者劳动权益保障工作的领导，建立畅通有效的沟通机制，听取平台企业、平台用工合作企业和新就业形态劳动者的意见，制定完善政策措施，协调解决重大问题，保障新就业形态劳动者劳动权益。 -/
def norm_e09639a590d7_3 : Norm := ⟨"县级以上人民政府", "加强对新就业形态劳动者劳动权益保障工作的领导，建立畅通有效的沟通机制，听取平台企业、平台用工合作企业和新就业形态劳动者的意见，制定完善政策措施，协调解决重大问题，保障新就业形态劳动者劳动权益", .require⟩
theorem cases_e09639a590d7_3 : Cases norm_e09639a590d7_3 .aligned .opposed := obligation _ _

/- 原文节选　第五条　县级以上人民政府有关部门应当建立健全劳动者权益保障联合激励惩戒机制，完善综合执法体制机制，加大监督检查力度，及时受理处置涉及侵害新就业形态劳动者劳动权益的投诉、申诉，约谈、警示、查处侵害新就业形态劳动者劳动权益的平台企业、平台用工合作企业。 -/
def norm_e09639a590d7_5 : Norm := ⟨"县级以上人民政府有关部门", "建立健全劳动者权益保障联合激励惩戒机制，完善综合执法体制机制，加大监督检查力度，及时受理处置涉及侵害新就业形态劳动者劳动权益的投诉、申诉，约谈、警示、查处侵害新就业形态劳动者劳动权益的平台企业、平台用工合作企业", .require⟩
theorem cases_e09639a590d7_5 : Cases norm_e09639a590d7_5 .aligned .opposed := obligation _ _

/- 《安徽省新能源汽车产业集群发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f4682982112
-/
/- 原文节选　第八条　省人民政府应当推动长三角地区共建新能源汽车产业链联盟，推动充换电等基础设施协调应用，鼓励政府、科研机构和企业开展新能源汽车产业集群发展的多层次全方位对接合作。 -/
def norm_935fed87757d_8 : Norm := ⟨"省人民政府", "推动长三角地区共建新能源汽车产业链联盟，推动充换电等基础设施协调应用，鼓励政府、科研机构和企业开展新能源汽车产业集群发展的多层次全方位对接合作", .require⟩
theorem cases_935fed87757d_8 : Cases norm_935fed87757d_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上人民政府科技等部门应当系统部署新能源汽车领域原创性引领性科技攻关。 -/
def norm_935fed87757d_10 : Norm := ⟨"县级以上人民政府科技等部门", "系统部署新能源汽车领域原创性引领性科技攻关", .require⟩
theorem cases_935fed87757d_10 : Cases norm_935fed87757d_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　省人民政府科技部门应当建立有利于促进新能源汽车先进科技成果转化的激励机制，支持新能源汽车领域国家科技重大专项和重点研发计划项目所取得的研究成果开展产业化应用，鼓励新能源汽车企业离岸创新成果转化。 -/
def norm_935fed87757d_12 : Norm := ⟨"省人民政府科技部门", "建立有利于促进新能源汽车先进科技成果转化的激励机制，支持新能源汽车领域国家科技重大专项和重点研发计划项目所取得的研究成果开展产业化应用，鼓励新能源汽车企业离岸创新成果转化", .require⟩
theorem cases_935fed87757d_12 : Cases norm_935fed87757d_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级以上人民政府市场监督管理部门应当加大新能源汽车领域知识产权保护力度，完善新能源汽车领域知识产权的协同保护和海外知识产权纠纷应对指导制度。 -/
def norm_935fed87757d_13 : Norm := ⟨"县级以上人民政府市场监督管理部门", "加大新能源汽车领域知识产权保护力度，完善新能源汽车领域知识产权的协同保护和海外知识产权纠纷应对指导制度", .require⟩
theorem cases_935fed87757d_13 : Cases norm_935fed87757d_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级以上人民政府应当推动科研项目立项和组织管理方式改革，赋予新能源汽车创新团队和领军人才更大技术路线决定权和经费使用权。 -/
def norm_935fed87757d_15 : Norm := ⟨"县级以上人民政府", "推动科研项目立项和组织管理方式改革，赋予新能源汽车创新团队和领军人才更大技术路线决定权和经费使用权", .require⟩
theorem cases_935fed87757d_15 : Cases norm_935fed87757d_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级以上人民政府市场监督管理部门应当会同科技、经济和信息化等部门统筹推进新能源汽车和智能网联汽车相关标准体系建设。 -/
def norm_935fed87757d_16 : Norm := ⟨"县级以上人民政府市场监督管理部门", "会同科技、经济和信息化等部门统筹推进新能源汽车和智能网联汽车相关标准体系建设", .require⟩
theorem cases_935fed87757d_16 : Cases norm_935fed87757d_16 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　省人民政府应当制定并公布新能源汽车产业发展导向目录，统筹协调新能源汽车产业链补链延链强链。 -/
def norm_935fed87757d_19 : Norm := ⟨"省人民政府", "制定并公布新能源汽车产业发展导向目录，统筹协调新能源汽车产业链补链延链强链", .require⟩
theorem cases_935fed87757d_19 : Cases norm_935fed87757d_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级以上人民政府应当推动绿色低碳理念贯穿新能源汽车产业全链条，支持建立新能源汽车领域绿色生产体系，鼓励新能源汽车企业加强绿色低碳技术创新应用和绿色化改造提升。 -/
def norm_935fed87757d_21 : Norm := ⟨"县级以上人民政府", "推动绿色低碳理念贯穿新能源汽车产业全链条，支持建立新能源汽车领域绿色生产体系，鼓励新能源汽车企业加强绿色低碳技术创新应用和绿色化改造提升", .require⟩
theorem cases_935fed87757d_21 : Cases norm_935fed87757d_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县级以上人民政府应当制定实施新能源汽车整零协同机制，推动整车与零部件企业开展多种模式合作，构建新型整零关系。 -/
def norm_935fed87757d_22 : Norm := ⟨"县级以上人民政府", "制定实施新能源汽车整零协同机制，推动整车与零部件企业开展多种模式合作，构建新型整零关系", .require⟩
theorem cases_935fed87757d_22 : Cases norm_935fed87757d_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县级以上人民政府应当鼓励在城市公交、出租车、物流配送、环卫、国企用车等领域优先推广使用新能源汽车，推动在港口、码头、工矿企业等固定路线和城市渣土运输、垃圾清运等场景推广使用新能源重型卡车，加快公共领域老旧车辆报废更新为新能源汽车。 -/
def norm_935fed87757d_24 : Norm := ⟨"县级以上人民政府", "鼓励在城市公交、出租车、物流配送、环卫、国企用车等领域优先推广使用新能源汽车，推动在港口、码头、工矿企业等固定路线和城市渣土运输、垃圾清运等场景推广使用新能源重型卡车，加快公共领域老旧车辆报废更新为新能源汽车", .require⟩
theorem cases_935fed87757d_24 : Cases norm_935fed87757d_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级以上人民政府应当鼓励开展智能有序充电、新能源汽车与可再生能源融合发展、城市基础设施与城际智能交通、异构多模式通信网络融合等综合示范。 -/
def norm_935fed87757d_25 : Norm := ⟨"县级以上人民政府", "鼓励开展智能有序充电、新能源汽车与可再生能源融合发展、城市基础设施与城际智能交通、异构多模式通信网络融合等综合示范", .require⟩
theorem cases_935fed87757d_25 : Cases norm_935fed87757d_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　县级以上人民政府应当制定智能网联汽车产业发展政策，优化智能网联汽车发展环境，支持智能网联汽车健康有序高质量发展。 -/
def norm_935fed87757d_26 : Norm := ⟨"县级以上人民政府", "制定智能网联汽车产业发展政策，优化智能网联汽车发展环境，支持智能网联汽车健康有序高质量发展", .require⟩
theorem cases_935fed87757d_26 : Cases norm_935fed87757d_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县级以上人民政府应当加快打造融入全球的开放生态，支持新能源汽车企业加强国际交流与合作，推动建立与国际贸易投资通行规则相衔接的制度和监管服务模式，营造市场化、法治化、国际化一流营商环境。 -/
def norm_935fed87757d_30 : Norm := ⟨"县级以上人民政府", "加快打造融入全球的开放生态，支持新能源汽车企业加强国际交流与合作，推动建立与国际贸易投资通行规则相衔接的制度和监管服务模式，营造市场化、法治化、国际化一流营商环境", .require⟩
theorem cases_935fed87757d_30 : Cases norm_935fed87757d_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　县级以上人民政府应当鼓励本行政区域内的汽车企业融入全球新能源汽车产业分工体系，设立境外生产和研发基地，建立全球营销网络及产业链体系，推进研发全球化、服务全球化、产能全球化。 -/
def norm_935fed87757d_31 : Norm := ⟨"县级以上人民政府", "鼓励本行政区域内的汽车企业融入全球新能源汽车产业分工体系，设立境外生产和研发基地，建立全球营销网络及产业链体系，推进研发全球化、服务全球化、产能全球化", .require⟩
theorem cases_935fed87757d_31 : Cases norm_935fed87757d_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　县级以上人民政府应当根据需要建设新能源汽车产业展示、交易、交流、合作平台，支持在本行政区域内举办新能源汽车产业领域的展览、赛事等活动，支持新能源汽车企业境外参展、产品国际认证、申请境外专利和商标国际注册等活动。 -/
def norm_935fed87757d_34 : Norm := ⟨"县级以上人民政府", "根据需要建设新能源汽车产业展示、交易、交流、合作平台，支持在本行政区域内举办新能源汽车产业领域的展览、赛事等活动，支持新能源汽车企业境外参展、产品国际认证、申请境外专利和商标国际注册等活动", .require⟩
theorem cases_935fed87757d_34 : Cases norm_935fed87757d_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　县级以上人民政府应当制定本行政区域内充换电基础设施建设规划，加强与城乡建设规划、电网规划及物业管理、城市停车等的统筹协调。 -/
def norm_935fed87757d_35 : Norm := ⟨"县级以上人民政府", "制定本行政区域内充换电基础设施建设规划，加强与城乡建设规划、电网规划及物业管理、城市停车等的统筹协调", .require⟩
theorem cases_935fed87757d_35 : Cases norm_935fed87757d_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　县级以上人民政府应当引导企业根据氢燃料供给、消费需求等合理布局加氢基础设施，提升安全运行水平。 -/
def norm_935fed87757d_36 : Norm := ⟨"县级以上人民政府", "引导企业根据氢燃料供给、消费需求等合理布局加氢基础设施，提升安全运行水平", .require⟩
theorem cases_935fed87757d_36 : Cases norm_935fed87757d_36 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　县级以上人民政府应当保障新能源汽车产业的用水、用电、用气、用地需求，统筹用好能耗指标、排放容量、用地指标。 -/
def norm_935fed87757d_40 : Norm := ⟨"县级以上人民政府", "保障新能源汽车产业的用水、用电、用气、用地需求，统筹用好能耗指标、排放容量、用地指标", .require⟩
theorem cases_935fed87757d_40 : Cases norm_935fed87757d_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　县级以上人民政府应当加强新能源汽车消防安全风险防控，建立健全工作机制，提升安全保障水平。 -/
def norm_935fed87757d_41 : Norm := ⟨"县级以上人民政府", "加强新能源汽车消防安全风险防控，建立健全工作机制，提升安全保障水平", .require⟩
theorem cases_935fed87757d_41 : Cases norm_935fed87757d_41 .aligned .opposed := obligation _ _

/- 《安徽省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891d3924876
-/
/- 原文节选　第四条　省人民政府应当推进旅游业供给侧结构性改革，加大对旅游业的政策支持和扶持力度，建设旅游特色精品景区，打造旅游精品线路，构建旅游新业态，发展特色旅游商品，培育旅游领军企业，构建全域旅游格局，将旅游业培育成战略性支柱产业。 -/
def norm_950f5ebbbdd9_4 : Norm := ⟨"省人民政府", "推进旅游业供给侧结构性改革，加大对旅游业的政策支持和扶持力度，建设旅游特色精品景区，打造旅游精品线路，构建旅游新业态，发展特色旅游商品，培育旅游领军企业，构建全域旅游格局，将旅游业培育成战略性支柱产业", .require⟩
theorem cases_950f5ebbbdd9_4 : Cases norm_950f5ebbbdd9_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　县级以上人民政府应当将旅游业发展纳入国民经济和社会发展规划，建立旅游业发展综合协调机制，统筹解决旅游业发展的重大问题。 -/
def norm_950f5ebbbdd9_5 : Norm := ⟨"县级以上人民政府", "将旅游业发展纳入国民经济和社会发展规划，建立旅游业发展综合协调机制，统筹解决旅游业发展的重大问题", .require⟩
theorem cases_950f5ebbbdd9_5 : Cases norm_950f5ebbbdd9_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　旅游行业组织应当完善行业自律制度，发挥服务、引导、规范、协调、监督作用，开展法治和诚信宣传教育，引导会员守法经营、诚信服务、公平竞争，维护会员合法权益。 -/
def norm_950f5ebbbdd9_6 : Norm := ⟨"旅游行业组织", "完善行业自律制度，发挥服务、引导、规范、协调、监督作用，开展法治和诚信宣传教育，引导会员守法经营、诚信服务、公平竞争，维护会员合法权益", .require⟩
theorem cases_950f5ebbbdd9_6 : Cases norm_950f5ebbbdd9_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级以上人民政府旅游主管部门应当会同有关部门对旅游资源进行普查、评价，建立旅游资源数据库，向社会公布旅游资源数据信息。 -/
def norm_950f5ebbbdd9_7 : Norm := ⟨"县级以上人民政府旅游主管部门", "会同有关部门对旅游资源进行普查、评价，建立旅游资源数据库，向社会公布旅游资源数据信息", .require⟩
theorem cases_950f5ebbbdd9_7 : Cases norm_950f5ebbbdd9_7 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级以上人民政府应当依据旅游发展规划和旅游业发展需要，安排旅游发展资金，加大对旅游基础设施建设、旅游公共服务、旅游形象推广的投入。 -/
def norm_950f5ebbbdd9_13 : Norm := ⟨"县级以上人民政府", "依据旅游发展规划和旅游业发展需要，安排旅游发展资金，加大对旅游基础设施建设、旅游公共服务、旅游形象推广的投入", .require⟩
theorem cases_950f5ebbbdd9_13 : Cases norm_950f5ebbbdd9_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　县级以上人民政府应当支持社会资本投资旅游业，扶持特色旅游企业，鼓励组建跨界融合的产业集团和产业联盟。 -/
def norm_950f5ebbbdd9_14 : Norm := ⟨"县级以上人民政府", "支持社会资本投资旅游业，扶持特色旅游企业，鼓励组建跨界融合的产业集团和产业联盟", .require⟩
theorem cases_950f5ebbbdd9_14 : Cases norm_950f5ebbbdd9_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级以上人民政府应当制定并组织实施有利于旅游业持续健康发展的产业政策，支持旅游业在要素资源配置、生态补偿等方面进行创新，促进旅游业与相关产业融合。 -/
def norm_950f5ebbbdd9_15 : Norm := ⟨"县级以上人民政府", "制定并组织实施有利于旅游业持续健康发展的产业政策，支持旅游业在要素资源配置、生态补偿等方面进行创新，促进旅游业与相关产业融合", .require⟩
theorem cases_950f5ebbbdd9_15 : Cases norm_950f5ebbbdd9_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级以上人民政府应当采取措施，鼓励跨区域旅游线路和产品开发，推动区域旅游合作，促进区域旅游一体化。 -/
def norm_950f5ebbbdd9_16 : Norm := ⟨"县级以上人民政府", "采取措施，鼓励跨区域旅游线路和产品开发，推动区域旅游合作，促进区域旅游一体化", .require⟩
theorem cases_950f5ebbbdd9_16 : Cases norm_950f5ebbbdd9_16 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县级以上人民政府应当采取措施，扶持革命老区、贫困地区、库区发展旅游业，并在新增建设用地计划指标和道路交通、环境卫生等基础设施建设方面给予重点支持。 -/
def norm_950f5ebbbdd9_19 : Norm := ⟨"县级以上人民政府", "采取措施，扶持革命老区、贫困地区、库区发展旅游业，并在新增建设用地计划指标和道路交通、环境卫生等基础设施建设方面给予重点支持", .require⟩
theorem cases_950f5ebbbdd9_19 : Cases norm_950f5ebbbdd9_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　省人民政府旅游主管部门应当建立标准统一、功能完善、衔接顺畅的智慧旅游综合服务平台。 -/
def norm_950f5ebbbdd9_21 : Norm := ⟨"省人民政府旅游主管部门", "建立标准统一、功能完善、衔接顺畅的智慧旅游综合服务平台", .require⟩
theorem cases_950f5ebbbdd9_21 : Cases norm_950f5ebbbdd9_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　省人民政府旅游主管部门应当会同有关部门组织开展安徽旅游形象、重要旅游线路宣传推广，组织协调重大旅游营销活动。 -/
def norm_950f5ebbbdd9_22 : Norm := ⟨"省人民政府旅游主管部门", "会同有关部门组织开展安徽旅游形象、重要旅游线路宣传推广，组织协调重大旅游营销活动", .require⟩
theorem cases_950f5ebbbdd9_22 : Cases norm_950f5ebbbdd9_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县级以上人民政府应当采取有效措施，推动国家机关、社会团体、企业事业单位和其他社会组织落实带薪年休假制度。 -/
def norm_950f5ebbbdd9_24 : Norm := ⟨"县级以上人民政府", "采取有效措施，推动国家机关、社会团体、企业事业单位和其他社会组织落实带薪年休假制度", .require⟩
theorem cases_950f5ebbbdd9_24 : Cases norm_950f5ebbbdd9_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级以上人民政府应当鼓励发展红色旅游，重点建设红色旅游经典景区，推广红色旅游精品线路，培育红色旅游品牌。 -/
def norm_950f5ebbbdd9_25 : Norm := ⟨"县级以上人民政府", "鼓励发展红色旅游，重点建设红色旅游经典景区，推广红色旅游精品线路，培育红色旅游品牌", .require⟩
theorem cases_950f5ebbbdd9_25 : Cases norm_950f5ebbbdd9_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　县级以上人民政府应当鼓励中医药资源丰富的地区开发中医药健康旅游服务产品，发展健身康体、特色医疗、疗养休养等旅游业态。 -/
def norm_950f5ebbbdd9_27 : Norm := ⟨"县级以上人民政府", "鼓励中医药资源丰富的地区开发中医药健康旅游服务产品，发展健身康体、特色医疗、疗养休养等旅游业态", .require⟩
theorem cases_950f5ebbbdd9_27 : Cases norm_950f5ebbbdd9_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　县级以上人民政府应当鼓励旅游经营者依托森林、温泉等自然资源，开发养生养老等旅游产品，推动旅游业与养生养老产业相结合。 -/
def norm_950f5ebbbdd9_28 : Norm := ⟨"县级以上人民政府", "鼓励旅游经营者依托森林、温泉等自然资源，开发养生养老等旅游产品，推动旅游业与养生养老产业相结合", .require⟩
theorem cases_950f5ebbbdd9_28 : Cases norm_950f5ebbbdd9_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　县级以上人民政府应当鼓励旅游经营者开发自驾旅游、徒步骑行等旅游产品。 -/
def norm_950f5ebbbdd9_29 : Norm := ⟨"县级以上人民政府", "鼓励旅游经营者开发自驾旅游、徒步骑行等旅游产品", .require⟩
theorem cases_950f5ebbbdd9_29 : Cases norm_950f5ebbbdd9_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　县级以上人民政府应当支持特色小镇建设，优先安排与乡村旅游配套的交通、通信、水电等基础设施建设，培育乡村旅游集聚区、环城市乡村旅游带。 -/
def norm_950f5ebbbdd9_31 : Norm := ⟨"县级以上人民政府", "支持特色小镇建设，优先安排与乡村旅游配套的交通、通信、水电等基础设施建设，培育乡村旅游集聚区、环城市乡村旅游带", .require⟩
theorem cases_950f5ebbbdd9_31 : Cases norm_950f5ebbbdd9_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　各级人民政府应当鼓励农村集体经济组织、农民专业合作社、土地流转经营者和农村居民利用自有住宅、宅基地和承包、流转的土地、山林、水面从事旅游餐饮、住宿和旅游休闲等旅游经营服务。 -/
def norm_950f5ebbbdd9_32 : Norm := ⟨"各级人民政府", "鼓励农村集体经济组织、农民专业合作社、土地流转经营者和农村居民利用自有住宅、宅基地和承包、流转的土地、山林、水面从事旅游餐饮、住宿和旅游休闲等旅游经营服务", .require⟩
theorem cases_950f5ebbbdd9_32 : Cases norm_950f5ebbbdd9_32 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　有条件的旅游经营者应当开展在线预订、互联网金融服务，拓宽移动支付在旅游业的应用。 -/
def norm_950f5ebbbdd9_49 : Norm := ⟨"有条件的旅游经营者", "开展在线预订、互联网金融服务，拓宽移动支付在旅游业的应用", .require⟩
theorem cases_950f5ebbbdd9_49 : Cases norm_950f5ebbbdd9_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　县级以上人民政府应当组织旅游主管部门会同有关部门对本行政区域的旅游安全风险进行监测评估，及时向社会发布旅游安全警示信息。 -/
def norm_950f5ebbbdd9_51 : Norm := ⟨"县级以上人民政府", "组织旅游主管部门会同有关部门对本行政区域的旅游安全风险进行监测评估，及时向社会发布旅游安全警示信息", .require⟩
theorem cases_950f5ebbbdd9_51 : Cases norm_950f5ebbbdd9_51 .aligned .opposed := obligation _ _

/- 原文节选　第五十四条　旅游经营者应当严格执行国家有关安全管理规定，配备安全保护设施。 -/
def norm_950f5ebbbdd9_54 : Norm := ⟨"旅游经营者", "严格执行国家有关安全管理规定，配备安全保护设施", .require⟩
theorem cases_950f5ebbbdd9_54 : Cases norm_950f5ebbbdd9_54 .aligned .opposed := obligation _ _

/- 原文节选　第五十八条　省人民政府旅游主管部门应当建立旅游标准化管理制度，开展旅游标准化宣传培训，推动旅游经营者实施旅游业国家标准、行业标准和地方标准。 -/
def norm_950f5ebbbdd9_58 : Norm := ⟨"省人民政府旅游主管部门", "建立旅游标准化管理制度，开展旅游标准化宣传培训，推动旅游经营者实施旅游业国家标准、行业标准和地方标准", .require⟩
theorem cases_950f5ebbbdd9_58 : Cases norm_950f5ebbbdd9_58 .aligned .opposed := obligation _ _

/- 《安徽省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b60e6324300c1
-/
/- 原文节选　第四条　省人民政府应当组织编制本省无线电事业发展规划，充分利用无线电频谱资源，促进经济和社会发展。 -/
def norm_679c8df46a00_4 : Norm := ⟨"省人民政府", "组织编制本省无线电事业发展规划，充分利用无线电频谱资源，促进经济和社会发展", .require⟩
theorem cases_679c8df46a00_4 : Cases norm_679c8df46a00_4 .aligned .opposed := obligation _ _

/- 《安徽省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a17d83e5144
-/
/- 原文节选　第四条　县级以上人民政府应当将未成年人保护工作纳入国民经济和社会发展规划以及年度计划，相关经费纳入本级政府预算，予以足额保障。 -/
def norm_c64f875be52e_4 : Norm := ⟨"县级以上人民政府", "将未成年人保护工作纳入国民经济和社会发展规划以及年度计划，相关经费纳入本级政府预算，予以足额保障", .require⟩
theorem cases_c64f875be52e_4 : Cases norm_c64f875be52e_4 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　学校应当根据未成年学生身心发展特点，进行社会生活指导、心理健康辅导、青春期教育和生命教育。 -/
def norm_c64f875be52e_17 : Norm := ⟨"学校", "根据未成年学生身心发展特点，进行社会生活指导、心理健康辅导、青春期教育和生命教育", .require⟩
theorem cases_c64f875be52e_17 : Cases norm_c64f875be52e_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　学校应当建立学生欺凌防控工作制度，制订学生欺凌防治工作责任清单，对教职员工、学生等开展防治学生欺凌的教育和培训。 -/
def norm_c64f875be52e_21 : Norm := ⟨"学校", "建立学生欺凌防控工作制度，制订学生欺凌防治工作责任清单，对教职员工、学生等开展防治学生欺凌的教育和培训", .require⟩
theorem cases_c64f875be52e_21 : Cases norm_c64f875be52e_21 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　各级人民政府应当将家庭教育指导服务纳入城乡公共服务体系，建立健全家庭学校社会协同育人机制。 -/
def norm_c64f875be52e_41 : Norm := ⟨"各级人民政府", "将家庭教育指导服务纳入城乡公共服务体系，建立健全家庭学校社会协同育人机制", .require⟩
theorem cases_c64f875be52e_41 : Cases norm_c64f875be52e_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　各级人民政府应当发展托育事业，推动建立普惠托育服务体系，办好婴幼儿照护服务机构，提高婴幼儿家庭获得服务的可及性和公平性。 -/
def norm_c64f875be52e_42 : Norm := ⟨"各级人民政府", "发展托育事业，推动建立普惠托育服务体系，办好婴幼儿照护服务机构，提高婴幼儿家庭获得服务的可及性和公平性", .require⟩
theorem cases_c64f875be52e_42 : Cases norm_c64f875be52e_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　县级以上人民政府及教育行政部门应当促进义务教育优质均衡发展，提升课堂教学质量，强化学校教育的主阵地作用。 -/
def norm_c64f875be52e_43 : Norm := ⟨"县级以上人民政府及教育行政部门", "促进义务教育优质均衡发展，提升课堂教学质量，强化学校教育的主阵地作用", .require⟩
theorem cases_c64f875be52e_43 : Cases norm_c64f875be52e_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　各级人民政府及有关部门应当采取措施，加强未成年人心理健康促进工作，提高未成年人心理健康水平。 -/
def norm_c64f875be52e_44 : Norm := ⟨"各级人民政府及有关部门", "采取措施，加强未成年人心理健康促进工作，提高未成年人心理健康水平", .require⟩
theorem cases_c64f875be52e_44 : Cases norm_c64f875be52e_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　县级以上人民政府及民政部门应当根据需要设立救助保护机构、儿童福利机构，负责收留、抚养由民政部门监护的未成年人。 -/
def norm_c64f875be52e_45 : Norm := ⟨"县级以上人民政府及民政部门", "根据需要设立救助保护机构、儿童福利机构，负责收留、抚养由民政部门监护的未成年人", .require⟩
theorem cases_c64f875be52e_45 : Cases norm_c64f875be52e_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　各级人民政府应当在城市建设中融入儿童友好理念，建立和改善适合未成年人的活动场所和设施，支持公益性未成年人活动场所和设施的建设和运行，推动儿童友好城市、儿童友好社区建设。 -/
def norm_c64f875be52e_46 : Norm := ⟨"各级人民政府", "在城市建设中融入儿童友好理念，建立和改善适合未成年人的活动场所和设施，支持公益性未成年人活动场所和设施的建设和运行，推动儿童友好城市、儿童友好社区建设", .require⟩
theorem cases_c64f875be52e_46 : Cases norm_c64f875be52e_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　县级以上人民政府应当将未成年人保护有关专业服务纳入政府购买服务目录，培育、引导和规范有关社会组织、社会工作者参与未成年人保护工作。 -/
def norm_c64f875be52e_48 : Norm := ⟨"县级以上人民政府", "将未成年人保护有关专业服务纳入政府购买服务目录，培育、引导和规范有关社会组织、社会工作者参与未成年人保护工作", .require⟩
theorem cases_c64f875be52e_48 : Cases norm_c64f875be52e_48 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　县级以上人民政府应当建立健全留守未成年人关爱保护和困境未成年人保障工作体系，健全工作机制，及时研究解决工作中的重大问题。 -/
def norm_c64f875be52e_53 : Norm := ⟨"县级以上人民政府", "建立健全留守未成年人关爱保护和困境未成年人保障工作体系，健全工作机制，及时研究解决工作中的重大问题", .require⟩
theorem cases_c64f875be52e_53 : Cases norm_c64f875be52e_53 .aligned .opposed := obligation _ _

/- 原文节选　第五十四条　各级人民政府和有关部门应当建立和完善残疾人康复服务体系，采取措施为残疾未成年人康复创造条件，分阶段实施重点康复项目，帮助残疾未成年人恢复或者补偿功能，增强其参与社会生活的能力。 -/
def norm_c64f875be52e_54 : Norm := ⟨"各级人民政府和有关部门", "建立和完善残疾人康复服务体系，采取措施为残疾未成年人康复创造条件，分阶段实施重点康复项目，帮助残疾未成年人恢复或者补偿功能，增强其参与社会生活的能力", .require⟩
theorem cases_c64f875be52e_54 : Cases norm_c64f875be52e_54 .aligned .opposed := obligation _ _

/- 原文节选　第五十六条　学校应当根据留守未成年学生、困境未成年学生、残疾未成年学生身心发展的特点，加强社会生活指导和心理健康教育。 -/
def norm_c64f875be52e_56 : Norm := ⟨"学校", "根据留守未成年学生、困境未成年学生、残疾未成年学生身心发展的特点，加强社会生活指导和心理健康教育", .require⟩
theorem cases_c64f875be52e_56 : Cases norm_c64f875be52e_56 .aligned .opposed := obligation _ _

/- 原文节选　第五十七条　县级以上人民政府应当完善困境未成年人医疗康复保障制度，统筹实施城乡居民基本医疗保险、大病保险、医疗救助、疾病应急救助和慈善救助等，减轻困境未成年人医疗康复费用负担。 -/
def norm_c64f875be52e_57 : Norm := ⟨"县级以上人民政府", "完善困境未成年人医疗康复保障制度，统筹实施城乡居民基本医疗保险、大病保险、医疗救助、疾病应急救助和慈善救助等，减轻困境未成年人医疗康复费用负担", .require⟩
theorem cases_c64f875be52e_57 : Cases norm_c64f875be52e_57 .aligned .opposed := obligation _ _

/- 原文节选　第五十八条　县级以上人民政府应当健全孤儿和事实无人抚养未成年人基本生活保障制度，建立基本生活最低养育标准自然增长机制。 -/
def norm_c64f875be52e_58 : Norm := ⟨"县级以上人民政府", "健全孤儿和事实无人抚养未成年人基本生活保障制度，建立基本生活最低养育标准自然增长机制", .require⟩
theorem cases_c64f875be52e_58 : Cases norm_c64f875be52e_58 .aligned .opposed := obligation _ _

/- 原文节选　第六十条　县级以上人民政府应当建立残疾未成年人康复救助制度，根据本地实际确定康复救助的基本服务项目、内容和保障标准。 -/
def norm_c64f875be52e_60 : Norm := ⟨"县级以上人民政府", "建立残疾未成年人康复救助制度，根据本地实际确定康复救助的基本服务项目、内容和保障标准", .require⟩
theorem cases_c64f875be52e_60 : Cases norm_c64f875be52e_60 .aligned .opposed := obligation _ _

/- 《安徽省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8becd8620f85
-/
/- 原文节选　第四条　县级以上人民政府应当推进本级机关运行保障工作的集中统一管理，健全保障机制，统筹保障资源，促进机关运行保障工作规范有序。 -/
def norm_2aa9dca3357f_4 : Norm := ⟨"县级以上人民政府", "推进本级机关运行保障工作的集中统一管理，健全保障机制，统筹保障资源，促进机关运行保障工作规范有序", .require⟩
theorem cases_2aa9dca3357f_4 : Cases norm_2aa9dca3357f_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　县级以上人民政府机关事务管理部门应当会同标准化主管部门建立健全机关运行保障标准体系，推进机关运行保障工作标准化。 -/
def norm_2aa9dca3357f_6 : Norm := ⟨"县级以上人民政府机关事务管理部门", "会同标准化主管部门建立健全机关运行保障标准体系，推进机关运行保障工作标准化", .require⟩
theorem cases_2aa9dca3357f_6 : Cases norm_2aa9dca3357f_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级以上人民政府机关事务管理部门应当会同数据资源、财政等部门完善机关运行保障信息平台，加强对办公用房、公务用车、公务接待、会议管理、公共机构节能等重点领域数据的分析、研判和应用，推进机关运行保障方式、业务流程和服务模式数字化、智能化，逐步实现跨部门、跨区域、跨系统平台保障，提升机关运行保障效能。 -/
def norm_2aa9dca3357f_7 : Norm := ⟨"县级以上人民政府机关事务管理部门", "会同数据资源、财政等部门完善机关运行保障信息平台，加强对办公用房、公务用车、公务接待、会议管理、公共机构节能等重点领域数据的分析、研判和应用，推进机关运行保障方式、业务流程和服务模式数字化、智能化，逐步实现跨部门、跨区域、跨系统平台保障，提升机关运行保障效能", .require⟩
theorem cases_2aa9dca3357f_7 : Cases norm_2aa9dca3357f_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县级以上人民政府应当对本级机关用地实行集中统一管理。 -/
def norm_2aa9dca3357f_9 : Norm := ⟨"县级以上人民政府", "对本级机关用地实行集中统一管理", .require⟩
theorem cases_2aa9dca3357f_9 : Cases norm_2aa9dca3357f_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县级以上人民政府机关事务管理部门应当根据有关规定，核定办公用房面积，配置办公用房，推进办公用房节约集约使用。 -/
def norm_2aa9dca3357f_11 : Norm := ⟨"县级以上人民政府机关事务管理部门", "根据有关规定，核定办公用房面积，配置办公用房，推进办公用房节约集约使用", .require⟩
theorem cases_2aa9dca3357f_11 : Cases norm_2aa9dca3357f_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级以上人民政府机关事务管理部门应当按照有关规定加强对办公用房使用安全工作的监督和指导，组织办公用房安全检查，统筹安排办公用房大中修项目。 -/
def norm_2aa9dca3357f_12 : Norm := ⟨"县级以上人民政府机关事务管理部门", "按照有关规定加强对办公用房使用安全工作的监督和指导，组织办公用房安全检查，统筹安排办公用房大中修项目", .require⟩
theorem cases_2aa9dca3357f_12 : Cases norm_2aa9dca3357f_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级以上人民政府机关事务管理部门应当根据职责分工，对公务用车实行统一编制、统一标准、统一购置经费、统一采购配备，推行公务用车集中使用管理。 -/
def norm_2aa9dca3357f_13 : Norm := ⟨"县级以上人民政府机关事务管理部门", "根据职责分工，对公务用车实行统一编制、统一标准、统一购置经费、统一采购配备，推行公务用车集中使用管理", .require⟩
theorem cases_2aa9dca3357f_13 : Cases norm_2aa9dca3357f_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　各级机关应当建立健全资产盘活工作机制。 -/
def norm_2aa9dca3357f_14 : Norm := ⟨"各级机关", "建立健全资产盘活工作机制", .require⟩
theorem cases_2aa9dca3357f_14 : Cases norm_2aa9dca3357f_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级以上人民政府机关事务管理部门应当会同财政部门，根据机关运行的基本需求，结合实际制定实物定额和服务标准，实行动态调整。 -/
def norm_2aa9dca3357f_15 : Norm := ⟨"县级以上人民政府机关事务管理部门", "会同财政部门，根据机关运行的基本需求，结合实际制定实物定额和服务标准，实行动态调整", .require⟩
theorem cases_2aa9dca3357f_15 : Cases norm_2aa9dca3357f_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　各级机关应当根据本级人民政府及其财政部门的要求，组织编制本机关运行经费预算，列入预算草案，并按照规定报同级财政部门审核。 -/
def norm_2aa9dca3357f_16 : Norm := ⟨"各级机关", "根据本级人民政府及其财政部门的要求，组织编制本机关运行经费预算，列入预算草案，并按照规定报同级财政部门审核", .require⟩
theorem cases_2aa9dca3357f_16 : Cases norm_2aa9dca3357f_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级以上人民政府机关事务管理部门应当在同级统计部门的指导下，执行国家规定的机关运行成本统计调查制度，定期组织开展机关运行成本统计、分析、评价等工作，并加强结果应用。 -/
def norm_2aa9dca3357f_18 : Norm := ⟨"县级以上人民政府机关事务管理部门", "在同级统计部门的指导下，执行国家规定的机关运行成本统计调查制度，定期组织开展机关运行成本统计、分析、评价等工作，并加强结果应用", .require⟩
theorem cases_2aa9dca3357f_18 : Cases norm_2aa9dca3357f_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县级以上人民政府机关事务管理部门应当确定服务项目和标准，合理配置和节约使用服务资源，会同有关部门推进机关服务的集约化管理。 -/
def norm_2aa9dca3357f_19 : Norm := ⟨"县级以上人民政府机关事务管理部门", "确定服务项目和标准，合理配置和节约使用服务资源，会同有关部门推进机关服务的集约化管理", .require⟩
theorem cases_2aa9dca3357f_19 : Cases norm_2aa9dca3357f_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　各级机关应当严格精简会议、节约办会，执行会议分类管理、分级审批制度，从严控制会议规模、会期。 -/
def norm_2aa9dca3357f_22 : Norm := ⟨"各级机关", "严格精简会议、节约办会，执行会议分类管理、分级审批制度，从严控制会议规模、会期", .require⟩
theorem cases_2aa9dca3357f_22 : Cases norm_2aa9dca3357f_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级以上人民政府机关事务管理部门应当推进本级机关集中办公或者相对集中办公。 -/
def norm_2aa9dca3357f_23 : Norm := ⟨"县级以上人民政府机关事务管理部门", "推进本级机关集中办公或者相对集中办公", .require⟩
theorem cases_2aa9dca3357f_23 : Cases norm_2aa9dca3357f_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县级以上人民政府机关事务管理部门应当根据职责，加强本级机关集中办公区的内部安全保卫工作，建立健全安全保卫协调机制，完善重点部位安全保卫技术防范设施，按照岗位需求合理配备安全保卫人员。 -/
def norm_2aa9dca3357f_24 : Norm := ⟨"县级以上人民政府机关事务管理部门", "根据职责，加强本级机关集中办公区的内部安全保卫工作，建立健全安全保卫协调机制，完善重点部位安全保卫技术防范设施，按照岗位需求合理配备安全保卫人员", .require⟩
theorem cases_2aa9dca3357f_24 : Cases norm_2aa9dca3357f_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级以上人民政府机关事务管理部门应当会同有关部门建立健全机关运行应急保障机制，指导有关机关制定应急保障预案。 -/
def norm_2aa9dca3357f_25 : Norm := ⟨"县级以上人民政府机关事务管理部门", "会同有关部门建立健全机关运行应急保障机制，指导有关机关制定应急保障预案", .require⟩
theorem cases_2aa9dca3357f_25 : Cases norm_2aa9dca3357f_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　各级机关应当践行绿色发展理念，倡导绿色低碳、简约适度的工作方式，加强节约型机关建设。 -/
def norm_2aa9dca3357f_27 : Norm := ⟨"各级机关", "践行绿色发展理念，倡导绿色低碳、简约适度的工作方式，加强节约型机关建设", .require⟩
theorem cases_2aa9dca3357f_27 : Cases norm_2aa9dca3357f_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　各级机关应当加强用能管理，优化能源消费结构，推广使用太阳能、风能、地热能等新能源和可再生能源。 -/
def norm_2aa9dca3357f_29 : Norm := ⟨"各级机关", "加强用能管理，优化能源消费结构，推广使用太阳能、风能、地热能等新能源和可再生能源", .require⟩
theorem cases_2aa9dca3357f_29 : Cases norm_2aa9dca3357f_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　各级机关应当优先采购和使用有利于保护生态环境的节能、节水、节材产品以及再生产品，带头参与再生资源回收体系建设。 -/
def norm_2aa9dca3357f_30 : Norm := ⟨"各级机关", "优先采购和使用有利于保护生态环境的节能、节水、节材产品以及再生产品，带头参与再生资源回收体系建设", .require⟩
theorem cases_2aa9dca3357f_30 : Cases norm_2aa9dca3357f_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　各级机关应当加强会议、培训、接待等公务活动用餐管理，防止餐饮浪费行为。 -/
def norm_2aa9dca3357f_31 : Norm := ⟨"各级机关", "加强会议、培训、接待等公务活动用餐管理，防止餐饮浪费行为", .require⟩
theorem cases_2aa9dca3357f_31 : Cases norm_2aa9dca3357f_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　县级以上人民政府机关事务管理部门和各级机关应当定期征求各方面意见建议，改进服务保障工作，并依法公开机关运行保障有关事项，接受社会监督。 -/
def norm_2aa9dca3357f_34 : Norm := ⟨"县级以上人民政府机关事务管理部门和各级机关", "定期征求各方面意见建议，改进服务保障工作，并依法公开机关运行保障有关事项，接受社会监督", .require⟩
theorem cases_2aa9dca3357f_34 : Cases norm_2aa9dca3357f_34 .aligned .opposed := obligation _ _

/- 《安徽省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b394db24272
-/
/- 原文节选　第十八条　村民选举委员会应当组织候选人与村民见面，由候选人介绍履行职责的设想，回答村民提出的问题。 -/
def norm_c9e3feb27a86_18 : Norm := ⟨"村民选举委员会", "组织候选人与村民见面，由候选人介绍履行职责的设想，回答村民提出的问题", .require⟩
theorem cases_c9e3feb27a86_18 : Cases norm_c9e3feb27a86_18 .aligned .opposed := obligation _ _

/- 《安徽省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827a2ed6a64
-/
/- 原文节选　第四条　县级以上人民政府应当加强对林业有害生物防治工作的领导，将林业有害生物防治纳入防灾减灾体系和林业发展规划，将林业有害生物防治经费纳入本级财政预算。 -/
def norm_60c97001bf12_4 : Norm := ⟨"县级以上人民政府", "加强对林业有害生物防治工作的领导，将林业有害生物防治纳入防灾减灾体系和林业发展规划，将林业有害生物防治经费纳入本级财政预算", .require⟩
theorem cases_60c97001bf12_4 : Cases norm_60c97001bf12_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　省人民政府及其林业行政主管部门应当组织开展松材线虫、美国白蛾等重大林业有害生物防治技术攻关，加强防治技术研究的交流与合作。 -/
def norm_60c97001bf12_7 : Norm := ⟨"省人民政府及其林业行政主管部门", "组织开展松材线虫、美国白蛾等重大林业有害生物防治技术攻关，加强防治技术研究的交流与合作", .require⟩
theorem cases_60c97001bf12_7 : Cases norm_60c97001bf12_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上人民政府及其林业行政主管部门应当采取多种形式，宣传普及林业有害生物防治知识，增强公众防治林业有害生物的意识和能力。 -/
def norm_60c97001bf12_8 : Norm := ⟨"县级以上人民政府及其林业行政主管部门", "采取多种形式，宣传普及林业有害生物防治知识，增强公众防治林业有害生物的意识和能力", .require⟩
theorem cases_60c97001bf12_8 : Cases norm_60c97001bf12_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县级以上人民政府林业行政主管部门应当会同有关部门根据森林资源分布状况、林业有害生物普查和专项调查结果，编制林业有害生物防治规划，报本级人民政府批准后组织实施。 -/
def norm_60c97001bf12_11 : Norm := ⟨"县级以上人民政府林业行政主管部门", "会同有关部门根据森林资源分布状况、林业有害生物普查和专项调查结果，编制林业有害生物防治规划，报本级人民政府批准后组织实施", .require⟩
theorem cases_60c97001bf12_11 : Cases norm_60c97001bf12_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级以上人民政府林业行政主管部门应当建立林业有害生物监测预警体系，加强林业有害生物防治基础设施建设，科学布局监测站点，确定监测对象，划定责任区，落实监测人员，推行监测网格化管理。 -/
def norm_60c97001bf12_12 : Norm := ⟨"县级以上人民政府林业行政主管部门", "建立林业有害生物监测预警体系，加强林业有害生物防治基础设施建设，科学布局监测站点，确定监测对象，划定责任区，落实监测人员，推行监测网格化管理", .require⟩
theorem cases_60c97001bf12_12 : Cases norm_60c97001bf12_12 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级以上人民政府林业行政主管部门应当组织建立无林业检疫性有害生物的苗圃和种子繁育基地，培育优质林木种苗。 -/
def norm_60c97001bf12_15 : Norm := ⟨"县级以上人民政府林业行政主管部门", "组织建立无林业检疫性有害生物的苗圃和种子繁育基地，培育优质林木种苗", .require⟩
theorem cases_60c97001bf12_15 : Cases norm_60c97001bf12_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级以上人民政府林业行政主管部门应当指导林业生产经营者将林业有害生物防治措施纳入造林绿化设计和森林经营方案，实施以营林措施为主的综合预防措施。 -/
def norm_60c97001bf12_16 : Norm := ⟨"县级以上人民政府林业行政主管部门", "指导林业生产经营者将林业有害生物防治措施纳入造林绿化设计和森林经营方案，实施以营林措施为主的综合预防措施", .require⟩
theorem cases_60c97001bf12_16 : Cases norm_60c97001bf12_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级以上人民政府林业行政主管部门应当制定突发林业有害生物事件应急预案，报本级人民政府批准后实施。 -/
def norm_60c97001bf12_18 : Norm := ⟨"县级以上人民政府林业行政主管部门", "制定突发林业有害生物事件应急预案，报本级人民政府批准后实施", .require⟩
theorem cases_60c97001bf12_18 : Cases norm_60c97001bf12_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　出入境检验检疫机构应当加强对入境的应检物品的检疫，防止外来林业有害生物传入。 -/
def norm_60c97001bf12_25 : Norm := ⟨"出入境检验检疫机构", "加强对入境的应检物品的检疫，防止外来林业有害生物传入", .require⟩
theorem cases_60c97001bf12_25 : Cases norm_60c97001bf12_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　省人民政府林业行政主管部门应当建立应检物品检疫追溯信息系统，实行检疫标识管理，实现生产、运输、销售、使用全过程监管。 -/
def norm_60c97001bf12_29 : Norm := ⟨"省人民政府林业行政主管部门", "建立应检物品检疫追溯信息系统，实行检疫标识管理，实现生产、运输、销售、使用全过程监管", .require⟩
theorem cases_60c97001bf12_29 : Cases norm_60c97001bf12_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县级以上人民政府应当落实林业有害生物防治的扶持政策，引导、支持林业生产经营者开展防治工作。 -/
def norm_60c97001bf12_30 : Norm := ⟨"县级以上人民政府", "落实林业有害生物防治的扶持政策，引导、支持林业生产经营者开展防治工作", .require⟩
theorem cases_60c97001bf12_30 : Cases norm_60c97001bf12_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　县级以上人民政府应当支持社会化防治组织开展林业有害生物调查监测、灾害鉴定、风险评估、疫情治理及其监理等活动。 -/
def norm_60c97001bf12_37 : Norm := ⟨"县级以上人民政府", "支持社会化防治组织开展林业有害生物调查监测、灾害鉴定、风险评估、疫情治理及其监理等活动", .require⟩
theorem cases_60c97001bf12_37 : Cases norm_60c97001bf12_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　县级以上人民政府应当建立林业有害生物防治工作协调机制，健全重大林业有害生物防治目标责任制，将控制林业有害生物成灾率和防治目标完成情况列入政府考核评价指标体系。 -/
def norm_60c97001bf12_38 : Norm := ⟨"县级以上人民政府", "建立林业有害生物防治工作协调机制，健全重大林业有害生物防治目标责任制，将控制林业有害生物成灾率和防治目标完成情况列入政府考核评价指标体系", .require⟩
theorem cases_60c97001bf12_38 : Cases norm_60c97001bf12_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　县级以上人民政府应当加大资金投入，保障林业有害生物普查、专项调查、预防监测、检验检疫、灾害除治等工作开展。 -/
def norm_60c97001bf12_40 : Norm := ⟨"县级以上人民政府", "加大资金投入，保障林业有害生物普查、专项调查、预防监测、检验检疫、灾害除治等工作开展", .require⟩
theorem cases_60c97001bf12_40 : Cases norm_60c97001bf12_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　县级以上人民政府应当加强林检机构队伍建设，合理配备专业技术人员，强化业务培训，提高防治业务水平。 -/
def norm_60c97001bf12_41 : Norm := ⟨"县级以上人民政府", "加强林检机构队伍建设，合理配备专业技术人员，强化业务培训，提高防治业务水平", .require⟩
theorem cases_60c97001bf12_41 : Cases norm_60c97001bf12_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　县级以上人民政府应当鼓励保险机构在林区推行林业有害生物灾害保险，支持林业生产经营者参加林业有害生物灾害保险。 -/
def norm_60c97001bf12_44 : Norm := ⟨"县级以上人民政府", "鼓励保险机构在林区推行林业有害生物灾害保险，支持林业生产经营者参加林业有害生物灾害保险", .require⟩
theorem cases_60c97001bf12_44 : Cases norm_60c97001bf12_44 .aligned .opposed := obligation _ _

/- 《安徽省林权管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a5034137d131c
-/
/- 原文节选　第三条　县级以上人民政府应当加强对林权管理工作的领导，培育林业发展的市场主体，明晰产权，规范流转，公平公正地调处林权争议，建立健全林权市场服务体系。 -/
def norm_bad1e7055965_3 : Norm := ⟨"县级以上人民政府", "加强对林权管理工作的领导，培育林业发展的市场主体，明晰产权，规范流转，公平公正地调处林权争议，建立健全林权市场服务体系", .require⟩
theorem cases_bad1e7055965_3 : Cases norm_bad1e7055965_3 .aligned .opposed := obligation _ _

/- 原文节选　第五条　县级以上人民政府应当建立林权登记制度。 -/
def norm_bad1e7055965_5 : Norm := ⟨"县级以上人民政府", "建立林权登记制度", .require⟩
theorem cases_bad1e7055965_5 : Cases norm_bad1e7055965_5 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县级以上人民政府不动产登记机构应当查验申请人提供的申请材料。 -/
def norm_bad1e7055965_11 : Norm := ⟨"县级以上人民政府不动产登记机构", "查验申请人提供的申请材料", .require⟩
theorem cases_bad1e7055965_11 : Cases norm_bad1e7055965_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级以上人民政府不动产登记机构应当制作林权登记簿，记录林权设立、变更、消灭状态。 -/
def norm_bad1e7055965_13 : Norm := ⟨"县级以上人民政府不动产登记机构", "制作林权登记簿，记录林权设立、变更、消灭状态", .require⟩
theorem cases_bad1e7055965_13 : Cases norm_bad1e7055965_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　县级以上人民政府不动产登记机构应当建立纸质和电子林权档案，定期向本级国家档案馆移交。 -/
def norm_bad1e7055965_14 : Norm := ⟨"县级以上人民政府不动产登记机构", "建立纸质和电子林权档案，定期向本级国家档案馆移交", .require⟩
theorem cases_bad1e7055965_14 : Cases norm_bad1e7055965_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　县级以上人民政府应当发挥林业补助、贴息等财政政策的引导、带动作用，加强与金融机构的协调，落实有关森林保险补贴、林业贷款贴息政策，为林权权利人融资提供服务。 -/
def norm_bad1e7055965_27 : Norm := ⟨"县级以上人民政府", "发挥林业补助、贴息等财政政策的引导、带动作用，加强与金融机构的协调，落实有关森林保险补贴、林业贷款贴息政策，为林权权利人融资提供服务", .require⟩
theorem cases_bad1e7055965_27 : Cases norm_bad1e7055965_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　县级以上人民政府应当规范林权流转森林资源调查、资产评估行为，维护林权流转各方合法权益。 -/
def norm_bad1e7055965_29 : Norm := ⟨"县级以上人民政府", "规范林权流转森林资源调查、资产评估行为，维护林权流转各方合法权益", .require⟩
theorem cases_bad1e7055965_29 : Cases norm_bad1e7055965_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县级以上人民政府林业行政主管部门应当支持抵押权人在林权抵押期间管理和培育森林、林木，防止森林、林木资源受到破坏。 -/
def norm_bad1e7055965_30 : Norm := ⟨"县级以上人民政府林业行政主管部门", "支持抵押权人在林权抵押期间管理和培育森林、林木，防止森林、林木资源受到破坏", .require⟩
theorem cases_bad1e7055965_30 : Cases norm_bad1e7055965_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　林权争议处理机构应当按照自愿、合法的原则先行调解。 -/
def norm_bad1e7055965_36 : Norm := ⟨"林权争议处理机构", "按照自愿、合法的原则先行调解", .require⟩
theorem cases_bad1e7055965_36 : Cases norm_bad1e7055965_36 .aligned .opposed := obligation _ _

/- 《安徽省林长制条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa28049322642
-/
/- 原文节选　第十条　县级以上人民政府应当制定支持实施林长制和林业高质量发展的政策措施，建立健全林长制工作机制。 -/
def norm_9cdf638a6ef6_10 : Norm := ⟨"县级以上人民政府", "制定支持实施林长制和林业高质量发展的政策措施，建立健全林长制工作机制", .require⟩
theorem cases_9cdf638a6ef6_10 : Cases norm_9cdf638a6ef6_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县级以上人民政府林业主管部门和其他有关部门应当依照职责，建立健全目标规划、科技服务、安全巡护、执法保障、信息管理等制度，保障林长制有效实施。 -/
def norm_9cdf638a6ef6_11 : Norm := ⟨"县级以上人民政府林业主管部门和其他有关部门", "依照职责，建立健全目标规划、科技服务、安全巡护、执法保障、信息管理等制度，保障林长制有效实施", .require⟩
theorem cases_9cdf638a6ef6_11 : Cases norm_9cdf638a6ef6_11 .aligned .opposed := obligation _ _

/- 《安徽省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284500890466
-/
/- 原文节选　第四条　县级以上人民政府应当将保护和发展森林公园纳入本地区国民经济和社会发展规划，增加对森林公园基础设施建设和森林资源保护的投入，组织协调、解决森林公园管理中的重大问题。 -/
def norm_e7ee7db05ead_4 : Norm := ⟨"县级以上人民政府", "将保护和发展森林公园纳入本地区国民经济和社会发展规划，增加对森林公园基础设施建设和森林资源保护的投入，组织协调、解决森林公园管理中的重大问题", .require⟩
theorem cases_e7ee7db05ead_4 : Cases norm_e7ee7db05ead_4 .aligned .opposed := obligation _ _

/- 原文节选　第八条　省人民政府林业行政主管部门应当会同有关部门，编制本省森林公园发展规划，报省人民政府批准后组织实施。 -/
def norm_e7ee7db05ead_8 : Norm := ⟨"省人民政府林业行政主管部门", "会同有关部门，编制本省森林公园发展规划，报省人民政府批准后组织实施", .require⟩
theorem cases_e7ee7db05ead_8 : Cases norm_e7ee7db05ead_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　森林公园管理机构应当培育具有地方特色的风景林木，保持当地森林景观优势特征，提高森林风景资源的观赏价值。 -/
def norm_e7ee7db05ead_22 : Norm := ⟨"森林公园管理机构", "培育具有地方特色的风景林木，保持当地森林景观优势特征，提高森林风景资源的观赏价值", .require⟩
theorem cases_e7ee7db05ead_22 : Cases norm_e7ee7db05ead_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　森林公园管理机构应当定期组织对森林公园内森林资源的清查，建立档案。 -/
def norm_e7ee7db05ead_23 : Norm := ⟨"森林公园管理机构", "定期组织对森林公园内森林资源的清查，建立档案", .require⟩
theorem cases_e7ee7db05ead_23 : Cases norm_e7ee7db05ead_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　森林公园管理机构应当配合县级以上人民政府有关行政主管部门对森林公园内的文物、寺庙等进行登记，建立档案，设置保护设施。 -/
def norm_e7ee7db05ead_25 : Norm := ⟨"森林公园管理机构", "配合县级以上人民政府有关行政主管部门对森林公园内的文物、寺庙等进行登记，建立档案，设置保护设施", .require⟩
theorem cases_e7ee7db05ead_25 : Cases norm_e7ee7db05ead_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　任何单位和个人不得擅自占用森林公园内的林地。 -/
def norm_e7ee7db05ead_30 : Norm := ⟨"任何单位和个人", "擅自占用森林公园内的林地", .forbid⟩
theorem cases_e7ee7db05ead_30 : Cases norm_e7ee7db05ead_30 .opposed .aligned := prohibition _ _

/- 原文节选　第三十三条　森林公园管理机构应当建立护林防火组织，落实防火责任制，配备必要的防火设施、设备，划定禁火区和防火责任区，定期开展防火检查，消除火灾隐患。 -/
def norm_e7ee7db05ead_33 : Norm := ⟨"森林公园管理机构", "建立护林防火组织，落实防火责任制，配备必要的防火设施、设备，划定禁火区和防火责任区，定期开展防火检查，消除火灾隐患", .require⟩
theorem cases_e7ee7db05ead_33 : Cases norm_e7ee7db05ead_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　森林公园经营者应当在林业行政主管部门的指导下，依法做好其经营区域内的环境保护、动植物保护、森林防火和病虫害防治等工作。 -/
def norm_e7ee7db05ead_35 : Norm := ⟨"森林公园经营者", "在林业行政主管部门的指导下，依法做好其经营区域内的环境保护、动植物保护、森林防火和病虫害防治等工作", .require⟩
theorem cases_e7ee7db05ead_35 : Cases norm_e7ee7db05ead_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　森林公园经营者应当根据森林公园总体规划,建设公共服务设施，向公众提供文明、健康、有益的生态旅游服务。 -/
def norm_e7ee7db05ead_36 : Norm := ⟨"森林公园经营者", "根据森林公园总体规划,建设公共服务设施，向公众提供文明、健康、有益的生态旅游服务", .require⟩
theorem cases_e7ee7db05ead_36 : Cases norm_e7ee7db05ead_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　森林公园管理机构应当加强安全管理，根据生态承载力确定游览接待容量，制定突发事件的应急预案和旅游旺季疏导游客的方案。 -/
def norm_e7ee7db05ead_39 : Norm := ⟨"森林公园管理机构", "加强安全管理，根据生态承载力确定游览接待容量，制定突发事件的应急预案和旅游旺季疏导游客的方案", .require⟩
theorem cases_e7ee7db05ead_39 : Cases norm_e7ee7db05ead_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　森林公园管理机构应当引导森林公园内的居民发展具有地方特色的、无污染的种植、养殖和林副产品加工业，从事与森林公园保护、开发利用相关的生产经营活动。 -/
def norm_e7ee7db05ead_40 : Norm := ⟨"森林公园管理机构", "引导森林公园内的居民发展具有地方特色的、无污染的种植、养殖和林副产品加工业，从事与森林公园保护、开发利用相关的生产经营活动", .require⟩
theorem cases_e7ee7db05ead_40 : Cases norm_e7ee7db05ead_40 .aligned .opposed := obligation _ _

/- 《安徽省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce58150e50
-/
/- 原文节选　第三条　县级以上人民政府应当加强对残疾人事业的领导，将残疾人事业纳入国民经济和社会发展规划，制定本行政区域的残疾人事业发展规划和年度计划，保障残疾人事业与经济、社会协调发展。 -/
def norm_37b92f9c4313_3 : Norm := ⟨"县级以上人民政府", "加强对残疾人事业的领导，将残疾人事业纳入国民经济和社会发展规划，制定本行政区域的残疾人事业发展规划和年度计划，保障残疾人事业与经济、社会协调发展", .require⟩
theorem cases_37b92f9c4313_3 : Cases norm_37b92f9c4313_3 .aligned .opposed := obligation _ _

/- 原文节选　第五条　地方国家机关应当尊重残疾人对公共政策和残疾人事务的知情权、参与权、表达权和监督权，依法保障残疾人参与民主选举、民主决策、民主管理和民主监督。 -/
def norm_37b92f9c4313_5 : Norm := ⟨"地方国家机关", "尊重残疾人对公共政策和残疾人事务的知情权、参与权、表达权和监督权，依法保障残疾人参与民主选举、民主决策、民主管理和民主监督", .require⟩
theorem cases_37b92f9c4313_5 : Cases norm_37b92f9c4313_5 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　各级人民政府应当将残疾人康复纳入基本医疗卫生服务体系，组织实施重点康复项目，帮助残疾人恢复或者补偿功能，增强其参与社会生活的能力。 -/
def norm_37b92f9c4313_11 : Norm := ⟨"各级人民政府", "将残疾人康复纳入基本医疗卫生服务体系，组织实施重点康复项目，帮助残疾人恢复或者补偿功能，增强其参与社会生活的能力", .require⟩
theorem cases_37b92f9c4313_11 : Cases norm_37b92f9c4313_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级以上人民政府和有关部门应当根据残疾人康复需求，举办残疾人康复机构，依托医疗机构设立康复医学科室，为残疾人提供康复服务。 -/
def norm_37b92f9c4313_12 : Norm := ⟨"县级以上人民政府和有关部门", "根据残疾人康复需求，举办残疾人康复机构，依托医疗机构设立康复医学科室，为残疾人提供康复服务", .require⟩
theorem cases_37b92f9c4313_12 : Cases norm_37b92f9c4313_12 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级以上人民政府应当将残疾人教育纳入教育事业发展总体规划和教育发展评价考核体系，保障残疾人享有平等接受教育的权利。 -/
def norm_37b92f9c4313_15 : Norm := ⟨"县级以上人民政府", "将残疾人教育纳入教育事业发展总体规划和教育发展评价考核体系，保障残疾人享有平等接受教育的权利", .require⟩
theorem cases_37b92f9c4313_15 : Cases norm_37b92f9c4313_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　县级以上人民政府应当根据残疾人的数量、分布状况和残疾类别等因素，合理设置特殊教育学校。 -/
def norm_37b92f9c4313_17 : Norm := ⟨"县级以上人民政府", "根据残疾人的数量、分布状况和残疾类别等因素，合理设置特殊教育学校", .require⟩
theorem cases_37b92f9c4313_17 : Cases norm_37b92f9c4313_17 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县级以上人民政府应当将残疾人职业教育纳入职业教育发展总体规划，设立残疾人职业教育培训机构或者在普通职业教育机构设置教育点，对残疾人进行职业技能培训，提高其就业和创业能力。 -/
def norm_37b92f9c4313_19 : Norm := ⟨"县级以上人民政府", "将残疾人职业教育纳入职业教育发展总体规划，设立残疾人职业教育培训机构或者在普通职业教育机构设置教育点，对残疾人进行职业技能培训，提高其就业和创业能力", .require⟩
theorem cases_37b92f9c4313_19 : Cases norm_37b92f9c4313_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级以上人民政府及其教育行政部门应当根据实际需要，有计划地举办特殊教育师资班或者开设特殊教育课程，培养、培训特殊教育师资。 -/
def norm_37b92f9c4313_21 : Norm := ⟨"县级以上人民政府及其教育行政部门", "根据实际需要，有计划地举办特殊教育师资班或者开设特殊教育课程，培养、培训特殊教育师资", .require⟩
theorem cases_37b92f9c4313_21 : Cases norm_37b92f9c4313_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县级以上人民政府应当支持社会力量举办各类残疾人教育机构，并在资金、场所、用地、人才等方面予以扶持。 -/
def norm_37b92f9c4313_22 : Norm := ⟨"县级以上人民政府", "支持社会力量举办各类残疾人教育机构，并在资金、场所、用地、人才等方面予以扶持", .require⟩
theorem cases_37b92f9c4313_22 : Cases norm_37b92f9c4313_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级以上人民政府应当将有就业愿望和劳动能力的残疾人纳入就业困难人员范围，加强对残疾人的就业前培训、在职培训、再就业培训和创业培训，采取税费减免、贷款贴息、社会保险补贴、岗位补贴等办法，对残疾人就业给予扶持和帮助。 -/
def norm_37b92f9c4313_23 : Norm := ⟨"县级以上人民政府", "将有就业愿望和劳动能力的残疾人纳入就业困难人员范围，加强对残疾人的就业前培训、在职培训、再就业培训和创业培训，采取税费减免、贷款贴息、社会保险补贴、岗位补贴等办法，对残疾人就业给予扶持和帮助", .require⟩
theorem cases_37b92f9c4313_23 : Cases norm_37b92f9c4313_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　用人单位应当根据残疾职工生理、心理情况，适当分配工种和岗位，合理确定劳动定额。 -/
def norm_37b92f9c4313_28 : Norm := ⟨"用人单位", "根据残疾职工生理、心理情况，适当分配工种和岗位，合理确定劳动定额", .require⟩
theorem cases_37b92f9c4313_28 : Cases norm_37b92f9c4313_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　县级以上人民政府民政部门应当采取措施，对流浪乞讨的残疾人按照规定给予及时救助和妥善安置。 -/
def norm_37b92f9c4313_35 : Norm := ⟨"县级以上人民政府民政部门", "采取措施，对流浪乞讨的残疾人按照规定给予及时救助和妥善安置", .require⟩
theorem cases_37b92f9c4313_35 : Cases norm_37b92f9c4313_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　各级人民政府应当为符合保障性住房申请条件的残疾人家庭优先安排保障性住房，在住房分配上对生活不便的残疾人给予照顾。 -/
def norm_37b92f9c4313_36 : Norm := ⟨"各级人民政府", "为符合保障性住房申请条件的残疾人家庭优先安排保障性住房，在住房分配上对生活不便的残疾人给予照顾", .require⟩
theorem cases_37b92f9c4313_36 : Cases norm_37b92f9c4313_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　提供公共服务的企业事业单位应当按照规定，减免贫困残疾人家庭生活使用的水、电、燃气、电话和有线电视收视等费用。 -/
def norm_37b92f9c4313_38 : Norm := ⟨"提供公共服务的企业事业单位", "按照规定，减免贫困残疾人家庭生活使用的水、电、燃气、电话和有线电视收视等费用", .require⟩
theorem cases_37b92f9c4313_38 : Cases norm_37b92f9c4313_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　县级以上人民政府应当建立健全以生活照料、医疗康复、社会保障、教育就业、文化体育、权益保护等为主要内容的残疾人服务体系。 -/
def norm_37b92f9c4313_40 : Norm := ⟨"县级以上人民政府", "建立健全以生活照料、医疗康复、社会保障、教育就业、文化体育、权益保护等为主要内容的残疾人服务体系", .require⟩
theorem cases_37b92f9c4313_40 : Cases norm_37b92f9c4313_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　各级人民政府应当对无障碍环境建设统筹规划，逐步完善无障碍设施。 -/
def norm_37b92f9c4313_42 : Norm := ⟨"各级人民政府", "对无障碍环境建设统筹规划，逐步完善无障碍设施", .require⟩
theorem cases_37b92f9c4313_42 : Cases norm_37b92f9c4313_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　县级以上人民政府应当鼓励研发、推广使用符合残疾人信息交流需要的通讯技术和产品设备，为残疾人信息交流无障碍创造条件。 -/
def norm_37b92f9c4313_44 : Norm := ⟨"县级以上人民政府", "鼓励研发、推广使用符合残疾人信息交流需要的通讯技术和产品设备，为残疾人信息交流无障碍创造条件", .require⟩
theorem cases_37b92f9c4313_44 : Cases norm_37b92f9c4313_44 .aligned .opposed := obligation _ _

/- 《安徽省民族工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1133910bc
-/
/- 原文节选　第三条　各级人民政府应当将少数民族和民族聚居地区经济社会发展纳入国民经济和社会发展规划，促进少数民族和民族聚居地区加快发展。 -/
def norm_0c2e78fc951c_3 : Norm := ⟨"各级人民政府", "将少数民族和民族聚居地区经济社会发展纳入国民经济和社会发展规划，促进少数民族和民族聚居地区加快发展", .require⟩
theorem cases_0c2e78fc951c_3 : Cases norm_0c2e78fc951c_3 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级以上人民政府及其有关部门应当对在民族团结进步事业中取得显著成绩的单位和个人给予表彰和奖励。 -/
def norm_0c2e78fc951c_7 : Norm := ⟨"县级以上人民政府及其有关部门", "对在民族团结进步事业中取得显著成绩的单位和个人给予表彰和奖励", .require⟩
theorem cases_0c2e78fc951c_7 : Cases norm_0c2e78fc951c_7 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县级以上人民政府应当制定并组织实施培养、选拔、使用少数民族干部和各类专业人才的规划，加强少数民族干部、专业技术人才、企业经营管理人才、高技能人才和农村实用人才的队伍建设。 -/
def norm_0c2e78fc951c_11 : Norm := ⟨"县级以上人民政府", "制定并组织实施培养、选拔、使用少数民族干部和各类专业人才的规划，加强少数民族干部、专业技术人才、企业经营管理人才、高技能人才和农村实用人才的队伍建设", .require⟩
theorem cases_0c2e78fc951c_11 : Cases norm_0c2e78fc951c_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　各级人民政府应当落实国家和省对少数民族经济发展的优惠政策，扶持和帮助少数民族发展经济。 -/
def norm_0c2e78fc951c_13 : Norm := ⟨"各级人民政府", "落实国家和省对少数民族经济发展的优惠政策，扶持和帮助少数民族发展经济", .require⟩
theorem cases_0c2e78fc951c_13 : Cases norm_0c2e78fc951c_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　县级以上人民政府及其有关部门应当引导少数民族聚居地区制定经济发展规划，合理开发利用资源，培育特色明显、带动力强的产业。 -/
def norm_0c2e78fc951c_14 : Norm := ⟨"县级以上人民政府及其有关部门", "引导少数民族聚居地区制定经济发展规划，合理开发利用资源，培育特色明显、带动力强的产业", .require⟩
theorem cases_0c2e78fc951c_14 : Cases norm_0c2e78fc951c_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级以上人民政府及其有关部门应当加强民族乡、少数民族聚居村的科技兴农工作，组织科研单位和科技人员开展科技活动，加强民族乡、少数民族聚居村农业技术力量。 -/
def norm_0c2e78fc951c_16 : Norm := ⟨"县级以上人民政府及其有关部门", "加强民族乡、少数民族聚居村的科技兴农工作，组织科研单位和科技人员开展科技活动，加强民族乡、少数民族聚居村农业技术力量", .require⟩
theorem cases_0c2e78fc951c_16 : Cases norm_0c2e78fc951c_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　各级人民政府和县级以上人民政府有关部门应当采取调派、聘任、定期交流、对口支援、培训等办法，组织教师、医疗卫生人员、科技人员和其他基层需要的人员到民族乡、少数民族聚居村工作，帮助其发展社会事业。 -/
def norm_0c2e78fc951c_22 : Norm := ⟨"各级人民政府和县级以上人民政府有关部门", "采取调派、聘任、定期交流、对口支援、培训等办法，组织教师、医疗卫生人员、科技人员和其他基层需要的人员到民族乡、少数民族聚居村工作，帮助其发展社会事业", .require⟩
theorem cases_0c2e78fc951c_22 : Cases norm_0c2e78fc951c_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级以上人民政府及其有关部门应当扶持具有民族特点的文化和体育事业，保护和传承少数民族优秀的传统习俗、传统节庆、传统文艺、传统工艺、传统体育，保护和发展少数民族特色村寨，发掘和保护少数民族的非物质文化遗产，加强少数民族聚居地区的文化、体育设施建设，丰富少数民族公民文化生活。 -/
def norm_0c2e78fc951c_23 : Norm := ⟨"县级以上人民政府及其有关部门", "扶持具有民族特点的文化和体育事业，保护和传承少数民族优秀的传统习俗、传统节庆、传统文艺、传统工艺、传统体育，保护和发展少数民族特色村寨，发掘和保护少数民族的非物质文化遗产，加强少数民族聚居地区的文化、体育设施建设，丰富少数民族公民文化生活", .require⟩
theorem cases_0c2e78fc951c_23 : Cases norm_0c2e78fc951c_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县级以上人民政府及其有关部门应当加强少数民族聚居地区基层医疗卫生服务机构、设施的建设和管理，提高基层医疗服务能力。 -/
def norm_0c2e78fc951c_24 : Norm := ⟨"县级以上人民政府及其有关部门", "加强少数民族聚居地区基层医疗卫生服务机构、设施的建设和管理，提高基层医疗服务能力", .require⟩
theorem cases_0c2e78fc951c_24 : Cases norm_0c2e78fc951c_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级以上人民政府及其有关部门应当通过完善就业服务、加强职业教育和培训、提供就业援助等措施，帮助少数民族公民扩大就业。 -/
def norm_0c2e78fc951c_25 : Norm := ⟨"县级以上人民政府及其有关部门", "通过完善就业服务、加强职业教育和培训、提供就业援助等措施，帮助少数民族公民扩大就业", .require⟩
theorem cases_0c2e78fc951c_25 : Cases norm_0c2e78fc951c_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　县级以上人民政府及其有关部门应当加强少数民族流动人员的服务和管理，维护少数民族流动人员社会保障、劳动保护、随迁子女入学等方面权益，及时妥善处理涉及少数民族流动人员的纠纷。 -/
def norm_0c2e78fc951c_28 : Norm := ⟨"县级以上人民政府及其有关部门", "加强少数民族流动人员的服务和管理，维护少数民族流动人员社会保障、劳动保护、随迁子女入学等方面权益，及时妥善处理涉及少数民族流动人员的纠纷", .require⟩
theorem cases_0c2e78fc951c_28 : Cases norm_0c2e78fc951c_28 .aligned .opposed := obligation _ _

/- 《安徽省气候资源开发利用和保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecece4bba0930
-/
/- 原文节选　第四条　县级以上人民政府应当加强对气候资源开发利用和保护工作的领导与协调，将其纳入本级国民经济和社会发展规划。 -/
def norm_5c471251fbd6_4 : Norm := ⟨"县级以上人民政府", "加强对气候资源开发利用和保护工作的领导与协调，将其纳入本级国民经济和社会发展规划", .require⟩
theorem cases_5c471251fbd6_4 : Cases norm_5c471251fbd6_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级以上人民政府应当根据需要加强气候资源监测基础设施建设，为气候资源监测提供必要保障。 -/
def norm_5c471251fbd6_7 : Norm := ⟨"县级以上人民政府", "根据需要加强气候资源监测基础设施建设，为气候资源监测提供必要保障", .require⟩
theorem cases_5c471251fbd6_7 : Cases norm_5c471251fbd6_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上气象主管机构应当加强气候资源监测，建立和完善气候资源监测站网和公共信息平台，实现信息的社会共享共用。 -/
def norm_5c471251fbd6_8 : Norm := ⟨"县级以上气象主管机构", "加强气候资源监测，建立和完善气候资源监测站网和公共信息平台，实现信息的社会共享共用", .require⟩
theorem cases_5c471251fbd6_8 : Cases norm_5c471251fbd6_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　省气象主管机构应当加强气候变化影响的评估和预测，编制气候变化影响年度报告。 -/
def norm_5c471251fbd6_11 : Norm := ⟨"省气象主管机构", "加强气候变化影响的评估和预测，编制气候变化影响年度报告", .require⟩
theorem cases_5c471251fbd6_11 : Cases norm_5c471251fbd6_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级以上气象主管机构应当组织开展本行政区域内的气候资源调查，调查结果报本级人民政府和上级气象主管机构。 -/
def norm_5c471251fbd6_12 : Norm := ⟨"县级以上气象主管机构", "组织开展本行政区域内的气候资源调查，调查结果报本级人民政府和上级气象主管机构", .require⟩
theorem cases_5c471251fbd6_12 : Cases norm_5c471251fbd6_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级以上人民政府应当根据国家和省气候资源区划，组织编制并实施气候资源开发利用和保护规划。 -/
def norm_5c471251fbd6_13 : Norm := ⟨"县级以上人民政府", "根据国家和省气候资源区划，组织编制并实施气候资源开发利用和保护规划", .require⟩
theorem cases_5c471251fbd6_13 : Cases norm_5c471251fbd6_13 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　县级以上人民政府应当在农村地区因地制宜地推广户用太阳能、小型风能等技术，并对农村地区的户用太阳能、小型风能等利用项目提供财政支持。 -/
def norm_5c471251fbd6_17 : Norm := ⟨"县级以上人民政府", "在农村地区因地制宜地推广户用太阳能、小型风能等技术，并对农村地区的户用太阳能、小型风能等利用项目提供财政支持", .require⟩
theorem cases_5c471251fbd6_17 : Cases norm_5c471251fbd6_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级以上人民政府应当充分利用气候资源条件，指导农业生产，调整种植结构，发展高产、优质、高效、生态、安全农业，促进农业可持续发展。 -/
def norm_5c471251fbd6_18 : Norm := ⟨"县级以上人民政府", "充分利用气候资源条件，指导农业生产，调整种植结构，发展高产、优质、高效、生态、安全农业，促进农业可持续发展", .require⟩
theorem cases_5c471251fbd6_18 : Cases norm_5c471251fbd6_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县级以上人民政府应当统筹有关农业项目，引导、支持农民合作社、家庭农场、农业企业等农业经营主体建设温室、大棚等农业设施，合理开发利用热量资源。 -/
def norm_5c471251fbd6_19 : Norm := ⟨"县级以上人民政府", "统筹有关农业项目，引导、支持农民合作社、家庭农场、农业企业等农业经营主体建设温室、大棚等农业设施，合理开发利用热量资源", .require⟩
theorem cases_5c471251fbd6_19 : Cases norm_5c471251fbd6_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县级以上人民政府应当加强人工影响天气作业单位、作业站点设施和装备建设，提高云水资源开发利用和调控能力。 -/
def norm_5c471251fbd6_20 : Norm := ⟨"县级以上人民政府", "加强人工影响天气作业单位、作业站点设施和装备建设，提高云水资源开发利用和调控能力", .require⟩
theorem cases_5c471251fbd6_20 : Cases norm_5c471251fbd6_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县级以上人民政府应当采取节能减排、造林绿化等措施，加强对森林、草场、江河、湖泊、湿地等生态环境的保护与修复，优化气候资源环境。 -/
def norm_5c471251fbd6_24 : Norm := ⟨"县级以上人民政府", "采取节能减排、造林绿化等措施，加强对森林、草场、江河、湖泊、湿地等生态环境的保护与修复，优化气候资源环境", .require⟩
theorem cases_5c471251fbd6_24 : Cases norm_5c471251fbd6_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级以上人民政府应当在气候资源丰富区域或者气候敏感区域，划定气候资源保护范围。 -/
def norm_5c471251fbd6_25 : Norm := ⟨"县级以上人民政府", "在气候资源丰富区域或者气候敏感区域，划定气候资源保护范围", .require⟩
theorem cases_5c471251fbd6_25 : Cases norm_5c471251fbd6_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　县级以上气象主管机构应当对城乡规划编制组织开展气候可行性论证。 -/
def norm_5c471251fbd6_29 : Norm := ⟨"县级以上气象主管机构", "对城乡规划编制组织开展气候可行性论证", .require⟩
theorem cases_5c471251fbd6_29 : Cases norm_5c471251fbd6_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　省发展改革部门和省气象主管机构应当对与气候资源环境密切相关的重点建设工程、重大区域性经济开发项目以及大型太阳能、风能等气候资源开发利用项目，编制需要进行气候可行性论证的建设项目目录。 -/
def norm_5c471251fbd6_30 : Norm := ⟨"省发展改革部门和省气象主管机构", "对与气候资源环境密切相关的重点建设工程、重大区域性经济开发项目以及大型太阳能、风能等气候资源开发利用项目，编制需要进行气候可行性论证的建设项目目录", .require⟩
theorem cases_5c471251fbd6_30 : Cases norm_5c471251fbd6_30 .aligned .opposed := obligation _ _

/- 《安徽省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eced22df4098e
-/
/- 原文节选　第四条　县级以上人民政府应当加强对气象灾害防御工作的组织、领导和协调，将气象灾害的防御纳入本级国民经济和社会发展规划，所需经费纳入本级财政预算。 -/
def norm_bbd810c42320_4 : Norm := ⟨"县级以上人民政府", "加强对气象灾害防御工作的组织、领导和协调，将气象灾害的防御纳入本级国民经济和社会发展规划，所需经费纳入本级财政预算", .require⟩
theorem cases_bbd810c42320_4 : Cases norm_bbd810c42320_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　县级以上人民政府应当鼓励和支持气象灾害防御的科学技术研究和先进技术推广，将气象灾害防御的科学技术研究纳入科技发展规划。 -/
def norm_bbd810c42320_6 : Norm := ⟨"县级以上人民政府", "鼓励和支持气象灾害防御的科学技术研究和先进技术推广，将气象灾害防御的科学技术研究纳入科技发展规划", .require⟩
theorem cases_bbd810c42320_6 : Cases norm_bbd810c42320_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　气象主管机构应当会同有关部门开展气象灾害防御法律、法规和防灾减灾知识宣传，增强社会防御气象灾害的意识，提高公众自救互救能力。 -/
def norm_bbd810c42320_7 : Norm := ⟨"气象主管机构", "会同有关部门开展气象灾害防御法律、法规和防灾减灾知识宣传，增强社会防御气象灾害的意识，提高公众自救互救能力", .require⟩
theorem cases_bbd810c42320_7 : Cases norm_bbd810c42320_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上人民政府应当组织气象主管机构和有关部门，编制本行政区域内气象灾害防御规划。 -/
def norm_bbd810c42320_8 : Norm := ⟨"县级以上人民政府", "组织气象主管机构和有关部门，编制本行政区域内气象灾害防御规划", .require⟩
theorem cases_bbd810c42320_8 : Cases norm_bbd810c42320_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　气象主管机构应当组织对城市规划编制、重大基础设施建设、重大区域性经济开发项目，以及大型太阳能、风能等气候资源开发利用项目，进行气候可行性论证，对气象灾害风险作出评估。 -/
def norm_bbd810c42320_10 : Norm := ⟨"气象主管机构", "组织对城市规划编制、重大基础设施建设、重大区域性经济开发项目，以及大型太阳能、风能等气候资源开发利用项目，进行气候可行性论证，对气象灾害风险作出评估", .require⟩
theorem cases_bbd810c42320_10 : Cases norm_bbd810c42320_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　气象主管机构应当建立城市气象灾害监测预警系统，实现气象灾害的动态监测，及时发布城市气象灾害信息。 -/
def norm_bbd810c42320_11 : Norm := ⟨"气象主管机构", "建立城市气象灾害监测预警系统，实现气象灾害的动态监测，及时发布城市气象灾害信息", .require⟩
theorem cases_bbd810c42320_11 : Cases norm_bbd810c42320_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　气象主管机构应当会同农业、水利等部门，建立农业气象灾害预警、评估体系和粮食安全气象预警系统。 -/
def norm_bbd810c42320_12 : Norm := ⟨"气象主管机构", "会同农业、水利等部门，建立农业气象灾害预警、评估体系和粮食安全气象预警系统", .require⟩
theorem cases_bbd810c42320_12 : Cases norm_bbd810c42320_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　气象主管机构应当会同交通、公安、国土资源、林业等部门，建立专业气象监测网和气象灾害预警系统，为道路交通安全、水上交通和水上作业安全、地质灾害防治、森林防火、森林病虫害防治等提供气象实时服务。 -/
def norm_bbd810c42320_13 : Norm := ⟨"气象主管机构", "会同交通、公安、国土资源、林业等部门，建立专业气象监测网和气象灾害预警系统，为道路交通安全、水上交通和水上作业安全、地质灾害防治、森林防火、森林病虫害防治等提供气象实时服务", .require⟩
theorem cases_bbd810c42320_13 : Cases norm_bbd810c42320_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　气象主管机构应当会同卫生、环境保护等部门，建立气象变化对疾病、疫情、环境质量影响的气象预警系统，为突发公共卫生事件、环境事件等应急处置提供气象实时服务。 -/
def norm_bbd810c42320_14 : Norm := ⟨"气象主管机构", "会同卫生、环境保护等部门，建立气象变化对疾病、疫情、环境质量影响的气象预警系统，为突发公共卫生事件、环境事件等应急处置提供气象实时服务", .require⟩
theorem cases_bbd810c42320_14 : Cases norm_bbd810c42320_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级以上人民政府有关部门应当按照各自职责，做好因气象因素引发的地质灾害、洪涝灾害、森林火灾、植物病虫害、环境污染、流行疾病、疫情等次生、衍生灾害的防御工作。 -/
def norm_bbd810c42320_15 : Norm := ⟨"县级以上人民政府有关部门", "按照各自职责，做好因气象因素引发的地质灾害、洪涝灾害、森林火灾、植物病虫害、环境污染、流行疾病、疫情等次生、衍生灾害的防御工作", .require⟩
theorem cases_bbd810c42320_15 : Cases norm_bbd810c42320_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级以上人民政府应当按照合理布局、有效利用的原则，组织建立本行政区域气象灾害监测网络。 -/
def norm_bbd810c42320_16 : Norm := ⟨"县级以上人民政府", "按照合理布局、有效利用的原则，组织建立本行政区域气象灾害监测网络", .require⟩
theorem cases_bbd810c42320_16 : Cases norm_bbd810c42320_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　县级以上人民政府应当组织气象主管机构和有关部门加强气象预警基础设施建设，畅通预警信息发布与传播渠道。 -/
def norm_bbd810c42320_17 : Norm := ⟨"县级以上人民政府", "组织气象主管机构和有关部门加强气象预警基础设施建设，畅通预警信息发布与传播渠道", .require⟩
theorem cases_bbd810c42320_17 : Cases norm_bbd810c42320_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级以上人民政府应当按照国家标准划定气象探测环境保护范围，并纳入城市规划或者乡规划、镇规划和村庄规划。 -/
def norm_bbd810c42320_18 : Norm := ⟨"县级以上人民政府", "按照国家标准划定气象探测环境保护范围，并纳入城市规划或者乡规划、镇规划和村庄规划", .require⟩
theorem cases_bbd810c42320_18 : Cases norm_bbd810c42320_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县级以上人民政府应当组织有关部门和单位建立气象灾害监测信息共享机制，建设监测信息共享数据库。 -/
def norm_bbd810c42320_20 : Norm := ⟨"县级以上人民政府", "组织有关部门和单位建立气象灾害监测信息共享机制，建设监测信息共享数据库", .require⟩
theorem cases_bbd810c42320_20 : Cases norm_bbd810c42320_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　气象主管机构应当组织对重大灾害性天气的跨地区、跨部门的联合监测、预报，及时提供重大灾害性天气预报、警报和旱涝趋势气候预测，并向本级人民政府报告，同时通报有关部门。 -/
def norm_bbd810c42320_21 : Norm := ⟨"气象主管机构", "组织对重大灾害性天气的跨地区、跨部门的联合监测、预报，及时提供重大灾害性天气预报、警报和旱涝趋势气候预测，并向本级人民政府报告，同时通报有关部门", .require⟩
theorem cases_bbd810c42320_21 : Cases norm_bbd810c42320_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县级以上人民政府应当组织有关部门制定本行政区域重大气象灾害防御应急预案，建立重大气象灾害应急机制和预警应急系统。 -/
def norm_bbd810c42320_24 : Norm := ⟨"县级以上人民政府", "组织有关部门制定本行政区域重大气象灾害防御应急预案，建立重大气象灾害应急机制和预警应急系统", .require⟩
theorem cases_bbd810c42320_24 : Cases norm_bbd810c42320_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　县级以上人民政府应当加强气象灾害应急救援队伍建设，逐步设立乡村气象灾害义务信息员。 -/
def norm_bbd810c42320_27 : Norm := ⟨"县级以上人民政府", "加强气象灾害应急救援队伍建设，逐步设立乡村气象灾害义务信息员", .require⟩
theorem cases_bbd810c42320_27 : Cases norm_bbd810c42320_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县级以上人民政府应当加强对人工影响天气工作的领导和协调，完善人工影响天气的基础设施，健全人工影响天气作业体系。 -/
def norm_bbd810c42320_30 : Norm := ⟨"县级以上人民政府", "加强对人工影响天气工作的领导和协调，完善人工影响天气的基础设施，健全人工影响天气作业体系", .require⟩
theorem cases_bbd810c42320_30 : Cases norm_bbd810c42320_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　县级以上人民政府应当组织气象主管机构和有关部门，在大型水库、城市供水和工农业用水紧缺地区的水源区域，森林火灾频发区，干旱和冰雹灾害高发区域建立专项人工影响天气作业点，并适时组织作业。 -/
def norm_bbd810c42320_31 : Norm := ⟨"县级以上人民政府", "组织气象主管机构和有关部门，在大型水库、城市供水和工农业用水紧缺地区的水源区域，森林火灾频发区，干旱和冰雹灾害高发区域建立专项人工影响天气作业点，并适时组织作业", .require⟩
theorem cases_bbd810c42320_31 : Cases norm_bbd810c42320_31 .aligned .opposed := obligation _ _

/- 《安徽省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca10aa0aca
-/
/- 原文节选　第四条　县级以上人民政府应当加强本行政区域内水上交通安全管理工作，建立水上交通安全管理责任制，将水上交通安全管理经费纳入财政预算。 -/
def norm_43af8a84b3e8_4 : Norm := ⟨"县级以上人民政府", "加强本行政区域内水上交通安全管理工作，建立水上交通安全管理责任制，将水上交通安全管理经费纳入财政预算", .require⟩
theorem cases_43af8a84b3e8_4 : Cases norm_43af8a84b3e8_4 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　渡口工作人员应当经培训、考试合格，取得渡口所在地县级人民政府交通运输行政主管部门颁发的合格证书。 -/
def norm_43af8a84b3e8_21 : Norm := ⟨"渡口工作人员", "经培训、考试合格，取得渡口所在地县级人民政府交通运输行政主管部门颁发的合格证书", .require⟩
theorem cases_43af8a84b3e8_21 : Cases norm_43af8a84b3e8_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级以上人民政府应当安排财政资金保障公益性渡口渡船和安全设施的维护、更新。 -/
def norm_43af8a84b3e8_23 : Norm := ⟨"县级以上人民政府", "安排财政资金保障公益性渡口渡船和安全设施的维护、更新", .require⟩
theorem cases_43af8a84b3e8_23 : Cases norm_43af8a84b3e8_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县级以上人民政府应当加强对水上救助工作的领导，根据实际需要组建专业水上搜救队伍，并将水上救助纳入政府应急保障体系。 -/
def norm_43af8a84b3e8_24 : Norm := ⟨"县级以上人民政府", "加强对水上救助工作的领导，根据实际需要组建专业水上搜救队伍，并将水上救助纳入政府应急保障体系", .require⟩
theorem cases_43af8a84b3e8_24 : Cases norm_43af8a84b3e8_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　县级以上人民政府应当加强水上交通安全管理，督促有关部门认真落实水上交通安全管理责任制，协调解决水上交通安全管理工作中的重大问题，打击各种危害水上交通的违法行为。 -/
def norm_43af8a84b3e8_33 : Norm := ⟨"县级以上人民政府", "加强水上交通安全管理，督促有关部门认真落实水上交通安全管理责任制，协调解决水上交通安全管理工作中的重大问题，打击各种危害水上交通的违法行为", .require⟩
theorem cases_43af8a84b3e8_33 : Cases norm_43af8a84b3e8_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　海事管理机构应当建立水上交通安全监督检查制度，并组织落实。 -/
def norm_43af8a84b3e8_34 : Norm := ⟨"海事管理机构", "建立水上交通安全监督检查制度，并组织落实", .require⟩
theorem cases_43af8a84b3e8_34 : Cases norm_43af8a84b3e8_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　海事管理机构应当建立举报投诉制度，公开举报电话号码、通信地址或者电子邮件信箱。 -/
def norm_43af8a84b3e8_38 : Norm := ⟨"海事管理机构", "建立举报投诉制度，公开举报电话号码、通信地址或者电子邮件信箱", .require⟩
theorem cases_43af8a84b3e8_38 : Cases norm_43af8a84b3e8_38 .aligned .opposed := obligation _ _

/- 《安徽省水工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180745981410ce2
-/
/- 原文节选　第三条　各级人民政府应当加强对水工程管理和保护工作的领导，加大经费投入，保障水工程的安全，组织有关部门、单位积极推广和应用先进科学技术，提高科学管理水平。 -/
def norm_8c4a1da34f05_3 : Norm := ⟨"各级人民政府", "加强对水工程管理和保护工作的领导，加大经费投入，保障水工程的安全，组织有关部门、单位积极推广和应用先进科学技术，提高科学管理水平", .require⟩
theorem cases_8c4a1da34f05_3 : Cases norm_8c4a1da34f05_3 .aligned .opposed := obligation _ _

/- 《安徽省水文条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0552e2a788b
-/
/- 原文节选　第七条　县级以上人民政府应当加强水文队伍建设，改善水文测站的工作条件，保持水文队伍的稳定。 -/
def norm_bca1ff00ceb9_7 : Norm := ⟨"县级以上人民政府", "加强水文队伍建设，改善水文测站的工作条件，保持水文队伍的稳定", .require⟩
theorem cases_bca1ff00ceb9_7 : Cases norm_bca1ff00ceb9_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　省人民政府水行政主管部门应当根据国家、流域水文事业发展规划和本省经济社会发展需要，编制全省水文事业发展规划，经征求省人民政府有关部门意见后，报省人民政府批准实施，并报国务院水行政主管部门备案。 -/
def norm_bca1ff00ceb9_8 : Norm := ⟨"省人民政府水行政主管部门", "根据国家、流域水文事业发展规划和本省经济社会发展需要，编制全省水文事业发展规划，经征求省人民政府有关部门意见后，报省人民政府批准实施，并报国务院水行政主管部门备案", .require⟩
theorem cases_bca1ff00ceb9_8 : Cases norm_bca1ff00ceb9_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　省水文机构应当根据全省水文事业发展规划，按照合理布局、有效利用、防止重复，兼顾当前和长远需要的原则，编制全省水文站网建设规划，经省人民政府水、发展改革行政主管部门批准后实施。 -/
def norm_bca1ff00ceb9_9 : Norm := ⟨"省水文机构", "根据全省水文事业发展规划，按照合理布局、有效利用、防止重复，兼顾当前和长远需要的原则，编制全省水文站网建设规划，经省人民政府水、发展改革行政主管部门批准后实施", .require⟩
theorem cases_bca1ff00ceb9_9 : Cases norm_bca1ff00ceb9_9 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　水文机构应当建立健全水文监测应急机制，加快水文自动监测和快速反应能力建设，提高监测水平。 -/
def norm_bca1ff00ceb9_15 : Norm := ⟨"水文机构", "建立健全水文监测应急机制，加快水文自动监测和快速反应能力建设，提高监测水平", .require⟩
theorem cases_bca1ff00ceb9_15 : Cases norm_bca1ff00ceb9_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　水文机构应当对水资源进行动态监测，为防汛抗旱、水资源管理与保护、水生态修复、水环境治理等提供监测资料。 -/
def norm_bca1ff00ceb9_16 : Norm := ⟨"水文机构", "对水资源进行动态监测，为防汛抗旱、水资源管理与保护、水生态修复、水环境治理等提供监测资料", .require⟩
theorem cases_bca1ff00ceb9_16 : Cases norm_bca1ff00ceb9_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　县级以上人民政府应当加强水情信息监测系统和洪水预警预报系统建设。 -/
def norm_bca1ff00ceb9_17 : Norm := ⟨"县级以上人民政府", "加强水情信息监测系统和洪水预警预报系统建设", .require⟩
theorem cases_bca1ff00ceb9_17 : Cases norm_bca1ff00ceb9_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　县级以上人民政府应当加强水文监测设施及监测环境的保护工作。 -/
def norm_bca1ff00ceb9_27 : Norm := ⟨"县级以上人民政府", "加强水文监测设施及监测环境的保护工作", .require⟩
theorem cases_bca1ff00ceb9_27 : Cases norm_bca1ff00ceb9_27 .aligned .opposed := obligation _ _

/- 《安徽省水路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e9f267205
-/
/- 原文节选　第四条　县级以上人民政府应当加强对水路运输工作的领导，将水路运输业纳入国民经济和社会发展规划，加大对水路运输基础设施建设和维护的投入，积极引导社会资本投资水路运输基础设施建设和维护。 -/
def norm_ecdabc431c35_4 : Norm := ⟨"县级以上人民政府", "加强对水路运输工作的领导，将水路运输业纳入国民经济和社会发展规划，加大对水路运输基础设施建设和维护的投入，积极引导社会资本投资水路运输基础设施建设和维护", .require⟩
theorem cases_ecdabc431c35_4 : Cases norm_ecdabc431c35_4 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县级以上人民政府应当根据航道规划，增强干线航运能力，改善支流通航条件，促进长江、淮河、新安江等流域干支航道跨省跨流域联动发展，推进连接长江三角洲主要港区的高等级航道网络建设。 -/
def norm_ecdabc431c35_9 : Norm := ⟨"县级以上人民政府", "根据航道规划，增强干线航运能力，改善支流通航条件，促进长江、淮河、新安江等流域干支航道跨省跨流域联动发展，推进连接长江三角洲主要港区的高等级航道网络建设", .require⟩
theorem cases_ecdabc431c35_9 : Cases norm_ecdabc431c35_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　省人民政府交通运输主管部门应当会同发展和改革、水行政、国土资源等部门，统筹港口岸线资源开发，优化港口布局，促进港口公共资源共享。 -/
def norm_ecdabc431c35_12 : Norm := ⟨"省人民政府交通运输主管部门", "会同发展和改革、水行政、国土资源等部门，统筹港口岸线资源开发，优化港口布局，促进港口公共资源共享", .require⟩
theorem cases_ecdabc431c35_12 : Cases norm_ecdabc431c35_12 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级以上人民政府应当制定并组织实施有利于水路运输业持续健康发展的产业政策和措施，促进水路运输与相关产业融合发展，加强跨区域合作，实现信息互通、资源共享与优势互补。 -/
def norm_ecdabc431c35_15 : Norm := ⟨"县级以上人民政府", "制定并组织实施有利于水路运输业持续健康发展的产业政策和措施，促进水路运输与相关产业融合发展，加强跨区域合作，实现信息互通、资源共享与优势互补", .require⟩
theorem cases_ecdabc431c35_15 : Cases norm_ecdabc431c35_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级以上人民政府应当根据水路运输发展需要，依托长江、淮河等干线航道，加强各种运输方式的衔接和综合交通枢纽建设，推进连接港区与空港、铁路站场、开发区、物流园区的公路、铁路、管道以及港口、航道配套的公共基础设施建设。 -/
def norm_ecdabc431c35_16 : Norm := ⟨"县级以上人民政府", "根据水路运输发展需要，依托长江、淮河等干线航道，加强各种运输方式的衔接和综合交通枢纽建设，推进连接港区与空港、铁路站场、开发区、物流园区的公路、铁路、管道以及港口、航道配套的公共基础设施建设", .require⟩
theorem cases_ecdabc431c35_16 : Cases norm_ecdabc431c35_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　县级以上人民政府应当采取措施，鼓励发展干支直达运输、江海直达运输和多式联运。 -/
def norm_ecdabc431c35_17 : Norm := ⟨"县级以上人民政府", "采取措施，鼓励发展干支直达运输、江海直达运输和多式联运", .require⟩
theorem cases_ecdabc431c35_17 : Cases norm_ecdabc431c35_17 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县级以上人民政府应当加强水路运输专业人才队伍建设，发展水路运输相关职业教育，培养各类、各层次水路运输专业人才。 -/
def norm_ecdabc431c35_19 : Norm := ⟨"县级以上人民政府", "加强水路运输专业人才队伍建设，发展水路运输相关职业教育，培养各类、各层次水路运输专业人才", .require⟩
theorem cases_ecdabc431c35_19 : Cases norm_ecdabc431c35_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　设区的市人民政府应当依托水运优势，推动开展水路运输金融、保险、船舶交易、船舶租赁等业务，促进现代水路运输服务业发展。 -/
def norm_ecdabc431c35_20 : Norm := ⟨"设区的市人民政府", "依托水运优势，推动开展水路运输金融、保险、船舶交易、船舶租赁等业务，促进现代水路运输服务业发展", .require⟩
theorem cases_ecdabc431c35_20 : Cases norm_ecdabc431c35_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级以上水路运输管理机构应当做好水路运输运力统计和调查分析工作，提升信息化服务水平，建立水路运输信息共享机制，向社会公布水路运输运力供需信息。 -/
def norm_ecdabc431c35_21 : Norm := ⟨"县级以上水路运输管理机构", "做好水路运输运力统计和调查分析工作，提升信息化服务水平，建立水路运输信息共享机制，向社会公布水路运输运力供需信息", .require⟩
theorem cases_ecdabc431c35_21 : Cases norm_ecdabc431c35_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　水路运输经营者应当使用符合国家规定条件、配备合格船员的船舶，并保证船舶处于安全适航状态。 -/
def norm_ecdabc431c35_28 : Norm := ⟨"水路运输经营者", "使用符合国家规定条件、配备合格船员的船舶，并保证船舶处于安全适航状态", .require⟩
theorem cases_ecdabc431c35_28 : Cases norm_ecdabc431c35_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　水路运输经营者应当按照国家规定的标准配备安全生产管理人员和安全设施，定期对从业人员进行安全生产教育和培训。 -/
def norm_ecdabc431c35_31 : Norm := ⟨"水路运输经营者", "按照国家规定的标准配备安全生产管理人员和安全设施，定期对从业人员进行安全生产教育和培训", .require⟩
theorem cases_ecdabc431c35_31 : Cases norm_ecdabc431c35_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　县级以上水路运输管理机构应当建立水路运输监督管理机制，查处无证经营等危害水路运输的违法行为，保障水路运输安全、有序、畅通。 -/
def norm_ecdabc431c35_35 : Norm := ⟨"县级以上水路运输管理机构", "建立水路运输监督管理机制，查处无证经营等危害水路运输的违法行为，保障水路运输安全、有序、畅通", .require⟩
theorem cases_ecdabc431c35_35 : Cases norm_ecdabc431c35_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　县级以上人民政府交通运输主管部门及水路运输管理机构应当加强对乡镇客运渡船运输的指导，对乡镇客运渡船运输的人员培训、设施设备维护、安全管理等予以支持。 -/
def norm_ecdabc431c35_36 : Norm := ⟨"县级以上人民政府交通运输主管部门及水路运输管理机构", "加强对乡镇客运渡船运输的指导，对乡镇客运渡船运输的人员培训、设施设备维护、安全管理等予以支持", .require⟩
theorem cases_ecdabc431c35_36 : Cases norm_ecdabc431c35_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　县级以上水路运输管理机构应当依法对水路运输经营活动实施监督检查。 -/
def norm_ecdabc431c35_37 : Norm := ⟨"县级以上水路运输管理机构", "依法对水路运输经营活动实施监督检查", .require⟩
theorem cases_ecdabc431c35_37 : Cases norm_ecdabc431c35_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　县级以上水路运输管理机构应当建立健全工作制度，公开办事程序，规范执法行为，提高工作效率和管理水平。 -/
def norm_ecdabc431c35_39 : Norm := ⟨"县级以上水路运输管理机构", "建立健全工作制度，公开办事程序，规范执法行为，提高工作效率和管理水平", .require⟩
theorem cases_ecdabc431c35_39 : Cases norm_ecdabc431c35_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　设区的市水路运输管理机构应当建立水路运输经营者、水路运输辅助业务经营者诚信档案，如实记录经营者及其从业人员信用信息，并按照国家有关规定惩戒失信经营者，定期向社会公布监督检查、惩戒结果和经营者诚信档案。 -/
def norm_ecdabc431c35_41 : Norm := ⟨"设区的市水路运输管理机构", "建立水路运输经营者、水路运输辅助业务经营者诚信档案，如实记录经营者及其从业人员信用信息，并按照国家有关规定惩戒失信经营者，定期向社会公布监督检查、惩戒结果和经营者诚信档案", .require⟩
theorem cases_ecdabc431c35_41 : Cases norm_ecdabc431c35_41 .aligned .opposed := obligation _ _

/- 《安徽省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc39391b05
-/
/- 原文节选　第十五条　新建收费公路的经营者应当在收费公路入口处安装超限超载检测装置。 -/
def norm_63873c4e4175_15 : Norm := ⟨"新建收费公路的经营者", "在收费公路入口处安装超限超载检测装置", .require⟩
theorem cases_63873c4e4175_15 : Cases norm_63873c4e4175_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级以上人民政府货运车辆超限超载治理工作协调机构应当组织超限超载治理工作的督查，对严重超限超载或者因超限超载造成严重后果的货运车辆进行责任倒查。 -/
def norm_63873c4e4175_23 : Norm := ⟨"县级以上人民政府货运车辆超限超载治理工作协调机构", "组织超限超载治理工作的督查，对严重超限超载或者因超限超载造成严重后果的货运车辆进行责任倒查", .require⟩
theorem cases_63873c4e4175_23 : Cases norm_63873c4e4175_23 .aligned .opposed := obligation _ _

/- 《安徽省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966160b0f942fa
-/
/- 原文节选　第三条　县级以上人民政府应当将法律援助工作纳入国民经济和社会发展规划、基本公共服务体系，保障法律援助事业与经济社会协调发展。 -/
def norm_fedb2f4f837a_3 : Norm := ⟨"县级以上人民政府", "将法律援助工作纳入国民经济和社会发展规划、基本公共服务体系，保障法律援助事业与经济社会协调发展", .require⟩
theorem cases_fedb2f4f837a_3 : Cases norm_fedb2f4f837a_3 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上人民政府司法行政部门应当依法设立法律援助机构。 -/
def norm_fedb2f4f837a_8 : Norm := ⟨"县级以上人民政府司法行政部门", "依法设立法律援助机构", .require⟩
theorem cases_fedb2f4f837a_8 : Cases norm_fedb2f4f837a_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上人民政府以及司法行政等有关部门和单位应当加强法律援助信息化建设，综合运用互联网、大数据、人工智能等现代信息技术手段，方便当事人申请和获得法律援助，推动法律援助机构与有关部门和单位实现信息共享和工作协同。 -/
def norm_fedb2f4f837a_10 : Norm := ⟨"县级以上人民政府以及司法行政等有关部门和单位", "加强法律援助信息化建设，综合运用互联网、大数据、人工智能等现代信息技术手段，方便当事人申请和获得法律援助，推动法律援助机构与有关部门和单位实现信息共享和工作协同", .require⟩
theorem cases_fedb2f4f837a_10 : Cases norm_fedb2f4f837a_10 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县级以上人民政府司法行政部门应当依据国家和省法律援助服务质量标准加强对法律援助服务的监督，通过第三方评估、质量评查、同行评估等方式定期进行质量考核评估，向社会公开考核评估结果。 -/
def norm_fedb2f4f837a_30 : Norm := ⟨"县级以上人民政府司法行政部门", "依据国家和省法律援助服务质量标准加强对法律援助服务的监督，通过第三方评估、质量评查、同行评估等方式定期进行质量考核评估，向社会公开考核评估结果", .require⟩
theorem cases_fedb2f4f837a_30 : Cases norm_fedb2f4f837a_30 .aligned .opposed := obligation _ _

/- 《安徽省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51ee27de705e
-/
/- 原文节选　第三条　县级以上人民政府应当加强对测绘地理信息工作的领导，将测绘地理信息事业纳入国民经济和社会发展规划，将基础性、公益性测绘地理信息工作所需经费列入本级政府预算。 -/
def norm_90df118e1e40_3 : Norm := ⟨"县级以上人民政府", "加强对测绘地理信息工作的领导，将测绘地理信息事业纳入国民经济和社会发展规划，将基础性、公益性测绘地理信息工作所需经费列入本级政府预算", .require⟩
theorem cases_90df118e1e40_3 : Cases norm_90df118e1e40_3 .aligned .opposed := obligation _ _

/- 原文节选　第六条　县级以上人民政府和有关部门应当采取措施，促进测绘地理信息成果的推广和应用，服务地方经济发展。 -/
def norm_90df118e1e40_6 : Norm := ⟨"县级以上人民政府和有关部门", "采取措施，促进测绘地理信息成果的推广和应用，服务地方经济发展", .require⟩
theorem cases_90df118e1e40_6 : Cases norm_90df118e1e40_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　各级人民政府以及自然资源等有关部门和单位应当加强对国家版图意识的宣传教育，增强公民的国家版图意识，维护国家主权、安全和利益。 -/
def norm_90df118e1e40_7 : Norm := ⟨"各级人民政府以及自然资源等有关部门和单位", "加强对国家版图意识的宣传教育，增强公民的国家版图意识，维护国家主权、安全和利益", .require⟩
theorem cases_90df118e1e40_7 : Cases norm_90df118e1e40_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　省人民政府自然资源主管部门应当会同有关部门，按照统筹建设、资源共享的原则，建立统一的卫星导航定位基准服务系统，提供导航定位基准信息公共服务。 -/
def norm_90df118e1e40_8 : Norm := ⟨"省人民政府自然资源主管部门", "会同有关部门，按照统筹建设、资源共享的原则，建立统一的卫星导航定位基准服务系统，提供导航定位基准信息公共服务", .require⟩
theorem cases_90df118e1e40_8 : Cases norm_90df118e1e40_8 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　测绘地理信息项目的发包单位不得向不具有相应测绘资质等级的单位发包。 -/
def norm_90df118e1e40_19 : Norm := ⟨"测绘地理信息项目的发包单位", "向不具有相应测绘资质等级的单位发包", .forbid⟩
theorem cases_90df118e1e40_19 : Cases norm_90df118e1e40_19 .opposed .aligned := prohibition _ _

/- 原文节选　第二十四条　测绘地理信息成果保管单位应当建立健全测绘地理信息成果资料保管制度和基础测绘成果资料的异地备份存放制度。 -/
def norm_90df118e1e40_24 : Norm := ⟨"测绘地理信息成果保管单位", "建立健全测绘地理信息成果资料保管制度和基础测绘成果资料的异地备份存放制度", .require⟩
theorem cases_90df118e1e40_24 : Cases norm_90df118e1e40_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　县级以上人民政府自然资源主管部门应当组织推动地理信息数据开放共享，促进测绘地理信息成果的社会化应用，提升测绘地理信息公共服务水平。 -/
def norm_90df118e1e40_31 : Norm := ⟨"县级以上人民政府自然资源主管部门", "组织推动地理信息数据开放共享，促进测绘地理信息成果的社会化应用，提升测绘地理信息公共服务水平", .require⟩
theorem cases_90df118e1e40_31 : Cases norm_90df118e1e40_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　县级以上人民政府应当加强地理信息公共服务平台建设，加工和编制多尺度、多类型的公众版测绘成果，拓展综合地理信息服务，提升在线地理信息公共服务能力。 -/
def norm_90df118e1e40_32 : Norm := ⟨"县级以上人民政府", "加强地理信息公共服务平台建设，加工和编制多尺度、多类型的公众版测绘成果，拓展综合地理信息服务，提升在线地理信息公共服务能力", .require⟩
theorem cases_90df118e1e40_32 : Cases norm_90df118e1e40_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　县级以上人民政府应当结合本地实际建立资金、土地、科技、人才等方面的激励机制，完善地理信息产业布局，优化产业发展环境，引导企业加大科技创新投入，鼓励测绘地理信息新技术、新产品的研发创新，推广使用安全可信的地理信息技术和设备，丰富测绘地理信息高附加值产品的供给。 -/
def norm_90df118e1e40_33 : Norm := ⟨"县级以上人民政府", "结合本地实际建立资金、土地、科技、人才等方面的激励机制，完善地理信息产业布局，优化产业发展环境，引导企业加大科技创新投入，鼓励测绘地理信息新技术、新产品的研发创新，推广使用安全可信的地理信息技术和设备，丰富测绘地理信息高附加值产品的供给", .require⟩
theorem cases_90df118e1e40_33 : Cases norm_90df118e1e40_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　县级以上人民政府应当支持和鼓励社会力量依法依规采集、处理测绘地理信息数据，支持利用测绘地理信息技术，开发基于时空大数据的即需即供、主动服务、个性服务新模式，打造智慧便民生活圈，拓展购物消费、居家生活、养老托育、家政服务等数字化应用场景。 -/
def norm_90df118e1e40_34 : Norm := ⟨"县级以上人民政府", "支持和鼓励社会力量依法依规采集、处理测绘地理信息数据，支持利用测绘地理信息技术，开发基于时空大数据的即需即供、主动服务、个性服务新模式，打造智慧便民生活圈，拓展购物消费、居家生活、养老托育、家政服务等数字化应用场景", .require⟩
theorem cases_90df118e1e40_34 : Cases norm_90df118e1e40_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　县级以上人民政府应当结合实际采取措施，吸引社会资金投资地理信息产业，推进数字地图、导航定位、遥感、实景三维等地理信息数据与现代物流、共享经济、低空经济、智慧出行等新产业融合，推动地理信息产业结构调整、优化升级。 -/
def norm_90df118e1e40_35 : Norm := ⟨"县级以上人民政府", "结合实际采取措施，吸引社会资金投资地理信息产业，推进数字地图、导航定位、遥感、实景三维等地理信息数据与现代物流、共享经济、低空经济、智慧出行等新产业融合，推动地理信息产业结构调整、优化升级", .require⟩
theorem cases_90df118e1e40_35 : Cases norm_90df118e1e40_35 .aligned .opposed := obligation _ _

/- 《安徽省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834a96f74b3
-/
/- 原文节选　第四条　国家机关应当根据各自职责采取措施，依法保障消费者合法权益不受损害。 -/
def norm_eb3019d1c5c5_4 : Norm := ⟨"国家机关", "根据各自职责采取措施，依法保障消费者合法权益不受损害", .require⟩
theorem cases_eb3019d1c5c5_4 : Cases norm_eb3019d1c5c5_4 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　旅游服务的经营者应当遵守旅游法以及相关法律、法规规定，保障旅游者人身、财产安全等合法权益。 -/
def norm_eb3019d1c5c5_31 : Norm := ⟨"旅游服务的经营者", "遵守旅游法以及相关法律、法规规定，保障旅游者人身、财产安全等合法权益", .require⟩
theorem cases_eb3019d1c5c5_31 : Cases norm_eb3019d1c5c5_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　医疗机构及其医务人员应当依法维护患者在接受医疗服务中的知情权、隐私权，为患者查阅、复印处方笺、入院记录、医嘱单、检验检查报告、手术以及麻醉记录单等病历资料提供方便。 -/
def norm_eb3019d1c5c5_32 : Norm := ⟨"医疗机构及其医务人员", "依法维护患者在接受医疗服务中的知情权、隐私权，为患者查阅、复印处方笺、入院记录、医嘱单、检验检查报告、手术以及麻醉记录单等病历资料提供方便", .require⟩
theorem cases_eb3019d1c5c5_32 : Cases norm_eb3019d1c5c5_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　养老机构的经营者应当与接受服务的老年人或者其代理人签订服务协议，明确双方的权利、义务。 -/
def norm_eb3019d1c5c5_34 : Norm := ⟨"养老机构的经营者", "与接受服务的老年人或者其代理人签订服务协议，明确双方的权利、义务", .require⟩
theorem cases_eb3019d1c5c5_34 : Cases norm_eb3019d1c5c5_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　通信服务经营者应当提供月度不清零、包季、包半年等流量计费服务套餐供消费者选择。 -/
def norm_eb3019d1c5c5_36 : Norm := ⟨"通信服务经营者", "提供月度不清零、包季、包半年等流量计费服务套餐供消费者选择", .require⟩
theorem cases_eb3019d1c5c5_36 : Cases norm_eb3019d1c5c5_36 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　消费者权益保护委员会应当定期发布消费者投诉分析报告，向社会披露经核实的消费者投诉情况。 -/
def norm_eb3019d1c5c5_49 : Norm := ⟨"消费者权益保护委员会", "定期发布消费者投诉分析报告，向社会披露经核实的消费者投诉情况", .require⟩
theorem cases_eb3019d1c5c5_49 : Cases norm_eb3019d1c5c5_49 .aligned .opposed := obligation _ _

/- 《安徽省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831becf3f46010
-/
/- 原文节选　第四条　县级以上人民政府应当建立消防工作协调机制，设立消防安全委员会，负责协调解决消防工作重大问题，组织开展消防安全专项治理。 -/
def norm_797aea3f5e44_4 : Norm := ⟨"县级以上人民政府", "建立消防工作协调机制，设立消防安全委员会，负责协调解决消防工作重大问题，组织开展消防安全专项治理", .require⟩
theorem cases_797aea3f5e44_4 : Cases norm_797aea3f5e44_4 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　各级人民政府应当依法落实消防工作责任制。 -/
def norm_797aea3f5e44_11 : Norm := ⟨"各级人民政府", "依法落实消防工作责任制", .require⟩
theorem cases_797aea3f5e44_11 : Cases norm_797aea3f5e44_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　个人应当遵守消防法律、法规，积极接受消防安全宣传教育，学习安全用火、用电、用气等消防知识，参加消防演练，提高防火、灭火和逃生自救能力。 -/
def norm_797aea3f5e44_27 : Norm := ⟨"个人", "遵守消防法律、法规，积极接受消防安全宣传教育，学习安全用火、用电、用气等消防知识，参加消防演练，提高防火、灭火和逃生自救能力", .require⟩
theorem cases_797aea3f5e44_27 : Cases norm_797aea3f5e44_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　各级人民政府应当制定并组织实施消防安全宣传教育计划，建立健全消防宣传网络和工作机制，全面开展多种形式的经常性宣传教育。 -/
def norm_797aea3f5e44_28 : Norm := ⟨"各级人民政府", "制定并组织实施消防安全宣传教育计划，建立健全消防宣传网络和工作机制，全面开展多种形式的经常性宣传教育", .require⟩
theorem cases_797aea3f5e44_28 : Cases norm_797aea3f5e44_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　各级人民政府应当根据当地经济发展和公共消防安全需要，合理规划建设小型消防站。 -/
def norm_797aea3f5e44_33 : Norm := ⟨"各级人民政府", "根据当地经济发展和公共消防安全需要，合理规划建设小型消防站", .require⟩
theorem cases_797aea3f5e44_33 : Cases norm_797aea3f5e44_33 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　各级人民政府应当加强城乡消防组织建设，根据经济和社会发展的需要，建立多种形式的消防组织，培养消防技术人才，增强火灾预防、扑救和应急救援的能力。 -/
def norm_797aea3f5e44_46 : Norm := ⟨"各级人民政府", "加强城乡消防组织建设，根据经济和社会发展的需要，建立多种形式的消防组织，培养消防技术人才，增强火灾预防、扑救和应急救援的能力", .require⟩
theorem cases_797aea3f5e44_46 : Cases norm_797aea3f5e44_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　专职消防队的组建单位应当依法与消防员签订劳动或者聘用合同，保障消防员依法享受保险和工资、福利待遇。 -/
def norm_797aea3f5e44_49 : Norm := ⟨"专职消防队的组建单位", "依法与消防员签订劳动或者聘用合同，保障消防员依法享受保险和工资、福利待遇", .require⟩
theorem cases_797aea3f5e44_49 : Cases norm_797aea3f5e44_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　消防救援机构应当对各类消防组织进行培训和业务指导，制定相应培训计划，注重消防救援专业知识和消防员自身安全知识培训，明确培训标准和要求。 -/
def norm_797aea3f5e44_51 : Norm := ⟨"消防救援机构", "对各类消防组织进行培训和业务指导，制定相应培训计划，注重消防救援专业知识和消防员自身安全知识培训，明确培训标准和要求", .require⟩
theorem cases_797aea3f5e44_51 : Cases norm_797aea3f5e44_51 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　县级以上人民政府应当组织有关部门开展重大危险源火灾风险和危害评估，针对本行政区域内的火灾特点，制定应急预案，建立应急反应和处置机制，为火灾扑救和应急救援工作提供人员、救火防护装备等保障，开展必要的演练，提高火灾扑救和应急救援的专业性、科学性。 -/
def norm_797aea3f5e44_52 : Norm := ⟨"县级以上人民政府", "组织有关部门开展重大危险源火灾风险和危害评估，针对本行政区域内的火灾特点，制定应急预案，建立应急反应和处置机制，为火灾扑救和应急救援工作提供人员、救火防护装备等保障，开展必要的演练，提高火灾扑救和应急救援的专业性、科学性", .require⟩
theorem cases_797aea3f5e44_52 : Cases norm_797aea3f5e44_52 .aligned .opposed := obligation _ _

/- 原文节选　第六十三条　县级以上人民政府应当与本级人民政府有关部门和下一级人民政府签订消防工作目标责任书，对本级人民政府有关部门、下一级人民政府履行消防安全职责的情况进行监督检查和考核。 -/
def norm_797aea3f5e44_63 : Norm := ⟨"县级以上人民政府", "与本级人民政府有关部门和下一级人民政府签订消防工作目标责任书，对本级人民政府有关部门、下一级人民政府履行消防安全职责的情况进行监督检查和考核", .require⟩
theorem cases_797aea3f5e44_63 : Cases norm_797aea3f5e44_63 .aligned .opposed := obligation _ _

/- 原文节选　第六十四条　消防救援机构应当对单位遵守消防法律、法规的情况进行监督检查。 -/
def norm_797aea3f5e44_64 : Norm := ⟨"消防救援机构", "对单位遵守消防法律、法规的情况进行监督检查", .require⟩
theorem cases_797aea3f5e44_64 : Cases norm_797aea3f5e44_64 .aligned .opposed := obligation _ _

end LocalLaw.Duty
