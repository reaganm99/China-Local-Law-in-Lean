import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《中关村国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ca8784d22
-/
/- 原文节选　第二十九条　市科技行政管理部门应当将符合条件的示范区创新创业主体的创新产品纳入本市自主创新产品目录，推荐示范区创新创业主体的创新产品纳入国家自主创新产品目录。 -/
def norm_735b9808b856_29 : Norm := ⟨"市科技行政管理部门", "将符合条件的示范区创新创业主体的创新产品纳入本市自主创新产品目录，推荐示范区创新创业主体的创新产品纳入国家自主创新产品目录", .require⟩
theorem cases_735b9808b856_29 : Cases norm_735b9808b856_29 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　市人民政府应当对在示范区创新创业、为示范区建设做出突出贡献的人员给予表彰和奖励。 -/
def norm_735b9808b856_42 : Norm := ⟨"市人民政府", "对在示范区创新创业、为示范区建设做出突出贡献的人员给予表彰和奖励", .require⟩
theorem cases_735b9808b856_42 : Cases norm_735b9808b856_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　政府有关行政管理部门应当支持商业银行、担保机构、保险机构为示范区内的中小企业投标承担国家和地方人民政府立项的重大建设工程提供优惠、便捷的金融服务，对由此产生的相关费用，给予一定比例的补贴或者其他资金支持。 -/
def norm_735b9808b856_46 : Norm := ⟨"政府有关行政管理部门", "支持商业银行、担保机构、保险机构为示范区内的中小企业投标承担国家和地方人民政府立项的重大建设工程提供优惠、便捷的金融服务，对由此产生的相关费用，给予一定比例的补贴或者其他资金支持", .require⟩
theorem cases_735b9808b856_46 : Cases norm_735b9808b856_46 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　示范区管理机构应当会同市人民政府有关行政管理部门、有关区县人民政府，建立对企业使用示范区建设用地的联审机制，制定示范区的产业目录和项目入驻标准、程序，统筹企业、项目的进入、调整和迁出。 -/
def norm_735b9808b856_51 : Norm := ⟨"示范区管理机构", "会同市人民政府有关行政管理部门、有关区县人民政府，建立对企业使用示范区建设用地的联审机制，制定示范区的产业目录和项目入驻标准、程序，统筹企业、项目的进入、调整和迁出", .require⟩
theorem cases_735b9808b856_51 : Cases norm_735b9808b856_51 .aligned .opposed := obligation _ _

/- 原文节选　第五十八条　市统计行政管理部门应当设立示范区统计机构，建立并完善符合示范区发展特点的统计指标体系，负责组织实施统计调查，对示范区建设情况进行监测、分析、预警和评价，组织编制并定期发布中关村指数。 -/
def norm_735b9808b856_58 : Norm := ⟨"市统计行政管理部门", "设立示范区统计机构，建立并完善符合示范区发展特点的统计指标体系，负责组织实施统计调查，对示范区建设情况进行监测、分析、预警和评价，组织编制并定期发布中关村指数", .require⟩
theorem cases_735b9808b856_58 : Cases norm_735b9808b856_58 .aligned .opposed := obligation _ _

/- 原文节选　第六十三条　市人民政府应当通过划分管理权限、简化管理程序、直接委托等方式，推进核心区行政审批改革。 -/
def norm_735b9808b856_63 : Norm := ⟨"市人民政府", "通过划分管理权限、简化管理程序、直接委托等方式，推进核心区行政审批改革", .require⟩
theorem cases_735b9808b856_63 : Cases norm_735b9808b856_63 .aligned .opposed := obligation _ _

/- 原文节选　第六十四条　核心区所在地的区人民政府应当根据示范区发展规划纲要和核心区的实际需要，研究制定和实施有利于组织和个人在核心区创新创业的政策和措施。 -/
def norm_735b9808b856_64 : Norm := ⟨"核心区所在地的区人民政府", "根据示范区发展规划纲要和核心区的实际需要，研究制定和实施有利于组织和个人在核心区创新创业的政策和措施", .require⟩
theorem cases_735b9808b856_64 : Cases norm_735b9808b856_64 .aligned .opposed := obligation _ _

/- 原文节选　第六十五条　核心区所在地的区人民政府应当根据示范区发展规划纲要，通过规划实施、环境建设、业态调整等方式，推动核心区的土地、资金、人才、技术等资源的统筹配置，吸引创新要素在核心区聚集，建设高端产业集群。 -/
def norm_735b9808b856_65 : Norm := ⟨"核心区所在地的区人民政府", "根据示范区发展规划纲要，通过规划实施、环境建设、业态调整等方式，推动核心区的土地、资金、人才、技术等资源的统筹配置，吸引创新要素在核心区聚集，建设高端产业集群", .require⟩
theorem cases_735b9808b856_65 : Cases norm_735b9808b856_65 .aligned .opposed := obligation _ _

/- 《北京中轴线世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977ccc43836f4b
-/
/- 原文节选　第十三条　市文物部门应当组织编制北京中轴线保护管理规划，经市人民政府批准后公布实施。 -/
def norm_b7cac74d8305_13 : Norm := ⟨"市文物部门", "组织编制北京中轴线保护管理规划，经市人民政府批准后公布实施", .require⟩
theorem cases_b7cac74d8305_13 : Cases norm_b7cac74d8305_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市文物部门应当定期对北京中轴线保护管理规划的执行情况，以及北京中轴线保护、管理、展示、宣传等情况进行全面监测。 -/
def norm_b7cac74d8305_15 : Norm := ⟨"市文物部门", "定期对北京中轴线保护管理规划的执行情况，以及北京中轴线保护、管理、展示、宣传等情况进行全面监测", .require⟩
theorem cases_b7cac74d8305_15 : Cases norm_b7cac74d8305_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　市文物部门应当建立北京中轴线保护志愿者工作制度，开展志愿者的组织、指导和培训工作。 -/
def norm_b7cac74d8305_27 : Norm := ⟨"市文物部门", "建立北京中轴线保护志愿者工作制度，开展志愿者的组织、指导和培训工作", .require⟩
theorem cases_b7cac74d8305_27 : Cases norm_b7cac74d8305_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　市人民政府和保护对象所在地的区人民政府应当统筹协调北京中轴线保护与城市发展、民生改善的关系，按照相关规划的要求，完善基础设施、公共服务设施，改善人居环境，促进遗产保护共治、成果共享。 -/
def norm_b7cac74d8305_29 : Norm := ⟨"市人民政府和保护对象所在地的区人民政府", "统筹协调北京中轴线保护与城市发展、民生改善的关系，按照相关规划的要求，完善基础设施、公共服务设施，改善人居环境，促进遗产保护共治、成果共享", .require⟩
theorem cases_b7cac74d8305_29 : Cases norm_b7cac74d8305_29 .aligned .opposed := obligation _ _

/- 《北京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786859faa717f1
-/
/- 原文节选　第二十条　区人民政府应当按照北京历史文化名城保护委员会的年度工作计划，对历史建筑和革命史迹，历史文化街区、名镇、名村和传统村落，历史河湖水系，传统胡同，历史街巷，历史名园等保护对象组织开展普查工作。 -/
def norm_dfbd274d6aa0_20 : Norm := ⟨"区人民政府", "按照北京历史文化名城保护委员会的年度工作计划，对历史建筑和革命史迹，历史文化街区、名镇、名村和传统村落，历史河湖水系，传统胡同，历史街巷，历史名园等保护对象组织开展普查工作", .require⟩
theorem cases_dfbd274d6aa0_20 : Cases norm_dfbd274d6aa0_20 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　市规划和自然资源主管部门应当会同相关部门根据保护规划编制历史文化街区、名镇、名村、传统村落和成片传统平房区、特色地区内建设项目的规划综合实施方案。 -/
def norm_dfbd274d6aa0_31 : Norm := ⟨"市规划和自然资源主管部门", "会同相关部门根据保护规划编制历史文化街区、名镇、名村、传统村落和成片传统平房区、特色地区内建设项目的规划综合实施方案", .require⟩
theorem cases_dfbd274d6aa0_31 : Cases norm_dfbd274d6aa0_31 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　市规划和自然资源主管部门应当会同市住房和城乡建设、农业农村、文物、经济信息化等主管部门编制历史建筑保护图则。 -/
def norm_dfbd274d6aa0_46 : Norm := ⟨"市规划和自然资源主管部门", "会同市住房和城乡建设、农业农村、文物、经济信息化等主管部门编制历史建筑保护图则", .require⟩
theorem cases_dfbd274d6aa0_46 : Cases norm_dfbd274d6aa0_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　任何单位和个人不得损坏或者擅自迁移、拆除历史建筑。 -/
def norm_dfbd274d6aa0_49 : Norm := ⟨"任何单位和个人", "损坏或者擅自迁移、拆除历史建筑", .forbid⟩
theorem cases_dfbd274d6aa0_49 : Cases norm_dfbd274d6aa0_49 .opposed .aligned := prohibition _ _

/- 原文节选　第五十二条　区人民政府应当自市人民政府公布保护名录之日起六个月内，在保护对象主要出入口等具有标志意义的地点设置保护标志。 -/
def norm_dfbd274d6aa0_52 : Norm := ⟨"区人民政府", "自市人民政府公布保护名录之日起六个月内，在保护对象主要出入口等具有标志意义的地点设置保护标志", .require⟩
theorem cases_dfbd274d6aa0_52 : Cases norm_dfbd274d6aa0_52 .aligned .opposed := obligation _ _

/- 原文节选　第五十九条　市人民政府应当组织编制保护对象腾退规划和实施计划，做好与非首都功能疏解计划的衔接。 -/
def norm_dfbd274d6aa0_59 : Norm := ⟨"市人民政府", "组织编制保护对象腾退规划和实施计划，做好与非首都功能疏解计划的衔接", .require⟩
theorem cases_dfbd274d6aa0_59 : Cases norm_dfbd274d6aa0_59 .aligned .opposed := obligation _ _

/- 原文节选　第六十二条　公房管理机构应当按照风貌保护要求，对受托管理、申请腾退的直管公房进行保护性修缮，逐步恢复原有院落格局，完善市政基础设施，合理使用腾退空间。 -/
def norm_dfbd274d6aa0_62 : Norm := ⟨"公房管理机构", "按照风貌保护要求，对受托管理、申请腾退的直管公房进行保护性修缮，逐步恢复原有院落格局，完善市政基础设施，合理使用腾退空间", .require⟩
theorem cases_dfbd274d6aa0_62 : Cases norm_dfbd274d6aa0_62 .aligned .opposed := obligation _ _

/- 《北京国际科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d71e96fbb09bb
-/
/- 原文节选　第十四条　市人民政府应当编制北京国际科技创新中心建设规划，明确北京国际科技创新中心建设的空间布局、阶段目标、重大任务、工作措施。 -/
def norm_a06ed38236a5_14 : Norm := ⟨"市人民政府", "编制北京国际科技创新中心建设规划，明确北京国际科技创新中心建设的空间布局、阶段目标、重大任务、工作措施", .require⟩
theorem cases_a06ed38236a5_14 : Cases norm_a06ed38236a5_14 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市人民政府及其有关部门应当规划部署基础研究，发挥基础研究对科技创新的源头供给和引领作用，推动自由探索与目标导向有机结合，系统布局基础研究重点领域，推进战略导向的体系化基础研究、前沿导向的探索性基础研究、市场导向的应用性基础研究。 -/
def norm_a06ed38236a5_19 : Norm := ⟨"市人民政府及其有关部门", "规划部署基础研究，发挥基础研究对科技创新的源头供给和引领作用，推动自由探索与目标导向有机结合，系统布局基础研究重点领域，推进战略导向的体系化基础研究、前沿导向的探索性基础研究、市场导向的应用性基础研究", .require⟩
theorem cases_a06ed38236a5_19 : Cases norm_a06ed38236a5_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　科技服务机构应当遵守行业规范，强化诚信管理，优化服务流程和服务环境，在科技成果筛选、市场化评估、融资服务、成果推介等方面发挥作用。 -/
def norm_a06ed38236a5_26 : Norm := ⟨"科技服务机构", "遵守行业规范，强化诚信管理，优化服务流程和服务环境，在科技成果筛选、市场化评估、融资服务、成果推介等方面发挥作用", .require⟩
theorem cases_a06ed38236a5_26 : Cases norm_a06ed38236a5_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　市人民政府应当加大对基础研究的财政支持力度，完善基础研究的稳定支持机制，建立稳定性经费与竞争性经费相结合的投入机制，健全基础研究多元化投入机制，逐步提高基础研究经费占全社会研发经费比重。 -/
def norm_a06ed38236a5_28 : Norm := ⟨"市人民政府", "加大对基础研究的财政支持力度，完善基础研究的稳定支持机制，建立稳定性经费与竞争性经费相结合的投入机制，健全基础研究多元化投入机制，逐步提高基础研究经费占全社会研发经费比重", .require⟩
theorem cases_a06ed38236a5_28 : Cases norm_a06ed38236a5_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　市科学技术部门应当会同有关部门完善政府、社会组织、企业、投融资机构等共同参与的科技成果多元评价体系，以科技创新质量、贡献、绩效为导向，对基础研究成果、应用研究成果、技术开发和产业化成果实行分类评价。 -/
def norm_a06ed38236a5_31 : Norm := ⟨"市科学技术部门", "会同有关部门完善政府、社会组织、企业、投融资机构等共同参与的科技成果多元评价体系，以科技创新质量、贡献、绩效为导向，对基础研究成果、应用研究成果、技术开发和产业化成果实行分类评价", .require⟩
theorem cases_a06ed38236a5_31 : Cases norm_a06ed38236a5_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　市人民政府应当建立应用场景建设统筹协调机制，加强应用场景布局，定期发布应用场景建设需求清单，向社会征集应用场景解决方案，为技术创新应用提供场景条件。 -/
def norm_a06ed38236a5_35 : Norm := ⟨"市人民政府", "建立应用场景建设统筹协调机制，加强应用场景布局，定期发布应用场景建设需求清单，向社会征集应用场景解决方案，为技术创新应用提供场景条件", .require⟩
theorem cases_a06ed38236a5_35 : Cases norm_a06ed38236a5_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　市科学技术等有关部门应当制定促进技术市场发展的政策措施，完善技术交易服务体系，建立技术交易规范，促进科技成果应用与推广。 -/
def norm_a06ed38236a5_36 : Norm := ⟨"市科学技术等有关部门", "制定促进技术市场发展的政策措施，完善技术交易服务体系，建立技术交易规范，促进科技成果应用与推广", .require⟩
theorem cases_a06ed38236a5_36 : Cases norm_a06ed38236a5_36 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　市人才工作部门应当会同科学技术、人力资源和社会保障等部门建立青年科技人才长期稳定支持和接力培养机制，提高其参与或者主持科技项目的比例，支持其开展国际科技交流合作。 -/
def norm_a06ed38236a5_45 : Norm := ⟨"市人才工作部门", "会同科学技术、人力资源和社会保障等部门建立青年科技人才长期稳定支持和接力培养机制，提高其参与或者主持科技项目的比例，支持其开展国际科技交流合作", .require⟩
theorem cases_a06ed38236a5_45 : Cases norm_a06ed38236a5_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　市人民政府应当加大财政性资金投入，统筹科技创新全过程，保持财政用于科学技术经费的增长幅度高于财政经常性收入的增长幅度。 -/
def norm_a06ed38236a5_49 : Norm := ⟨"市人民政府", "加大财政性资金投入，统筹科技创新全过程，保持财政用于科学技术经费的增长幅度高于财政经常性收入的增长幅度", .require⟩
theorem cases_a06ed38236a5_49 : Cases norm_a06ed38236a5_49 .aligned .opposed := obligation _ _

/- 原文节选　第六十一条　市科学技术部门应当会同教育、卫生健康、经济和信息化等部门健全科技伦理工作协调机制，完善科技伦理管理制度。 -/
def norm_a06ed38236a5_61 : Norm := ⟨"市科学技术部门", "会同教育、卫生健康、经济和信息化等部门健全科技伦理工作协调机制，完善科技伦理管理制度", .require⟩
theorem cases_a06ed38236a5_61 : Cases norm_a06ed38236a5_61 .aligned .opposed := obligation _ _

/- 《北京市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197d4627e80563e
-/
/- 原文节选　第四条　市和区人民政府应当按照首都知识产权战略制定专利保护和促进规划，将专利工作纳入国民经济和社会发展规划并组织实施，保障专利事业发展需要的经费和投入，加强体制机制创新和政策环境建设，建立和完善专利发展评价指标，提升社会的专利创造、运用、保护和管理能力。 -/
def norm_a8bf81800eda_4 : Norm := ⟨"市和区人民政府", "按照首都知识产权战略制定专利保护和促进规划，将专利工作纳入国民经济和社会发展规划并组织实施，保障专利事业发展需要的经费和投入，加强体制机制创新和政策环境建设，建立和完善专利发展评价指标，提升社会的专利创造、运用、保护和管理能力", .require⟩
theorem cases_a8bf81800eda_4 : Cases norm_a8bf81800eda_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　市和区人民政府有关部门应当指导企业、事业单位开展专利工作，引导企业、事业单位建立健全专利管理体系和管理制度。 -/
def norm_a8bf81800eda_6 : Norm := ⟨"市和区人民政府有关部门", "指导企业、事业单位开展专利工作，引导企业、事业单位建立健全专利管理体系和管理制度", .require⟩
theorem cases_a8bf81800eda_6 : Cases norm_a8bf81800eda_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市和区人民政府有关部门及有关单位应当加强专利宣传教育，在法制宣传教育计划和公务员培训体系中纳入专利知识的内容，加强对企业、事业单位人员的培训，鼓励高等院校开设专利课程，提高全社会的专利意识，营造专利保护和促进的良好环境。 -/
def norm_a8bf81800eda_7 : Norm := ⟨"市和区人民政府有关部门及有关单位", "加强专利宣传教育，在法制宣传教育计划和公务员培训体系中纳入专利知识的内容，加强对企业、事业单位人员的培训，鼓励高等院校开设专利课程，提高全社会的专利意识，营造专利保护和促进的良好环境", .require⟩
theorem cases_a8bf81800eda_7 : Cases norm_a8bf81800eda_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市和区人民政府有关部门应当加强对专利信息发布、新闻报道工作的组织、协调，对重大专利事件新闻报道和舆情进行收集、分析、通报。 -/
def norm_a8bf81800eda_8 : Norm := ⟨"市和区人民政府有关部门", "加强对专利信息发布、新闻报道工作的组织、协调，对重大专利事件新闻报道和舆情进行收集、分析、通报", .require⟩
theorem cases_a8bf81800eda_8 : Cases norm_a8bf81800eda_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　本市知识产权维权援助机构应当积极开展专利维权援助工作，重点援助、扶持困难人员和中小企业，实现维权援助的公益化、专业化、规范化。 -/
def norm_a8bf81800eda_21 : Norm := ⟨"本市知识产权维权援助机构", "积极开展专利维权援助工作，重点援助、扶持困难人员和中小企业，实现维权援助的公益化、专业化、规范化", .require⟩
theorem cases_a8bf81800eda_21 : Cases norm_a8bf81800eda_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市专利管理及相关部门应当指导企业、行业协会建立专利海外援助机制，鼓励行业协会、服务机构为企业提供应对海外专利纠纷、争端和突发事件的服务。 -/
def norm_a8bf81800eda_22 : Norm := ⟨"市专利管理及相关部门", "指导企业、行业协会建立专利海外援助机制，鼓励行业协会、服务机构为企业提供应对海外专利纠纷、争端和突发事件的服务", .require⟩
theorem cases_a8bf81800eda_22 : Cases norm_a8bf81800eda_22 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　被授予专利权的单位应当按照规定和约定给予职务发明创造的发明人、设计人以及对专利的实施、转让、许可做出实质贡献的专利管理、技术转移人员奖金和报酬。 -/
def norm_a8bf81800eda_39 : Norm := ⟨"被授予专利权的单位", "按照规定和约定给予职务发明创造的发明人、设计人以及对专利的实施、转让、许可做出实质贡献的专利管理、技术转移人员奖金和报酬", .require⟩
theorem cases_a8bf81800eda_39 : Cases norm_a8bf81800eda_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　本市有关行业协会应当开展专利知识的宣传和培训，增强会员专利意识，规范会员行为，指导支持会员建立专利联盟和专利池，为会员提供专利信息咨询、预警、维权援助等服务。 -/
def norm_a8bf81800eda_46 : Norm := ⟨"本市有关行业协会", "开展专利知识的宣传和培训，增强会员专利意识，规范会员行为，指导支持会员建立专利联盟和专利池，为会员提供专利信息咨询、预警、维权援助等服务", .require⟩
theorem cases_a8bf81800eda_46 : Cases norm_a8bf81800eda_46 .aligned .opposed := obligation _ _

/- 《北京市中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176fe718eb40c3b
-/
/- 原文节选　第二十六条　市药品监督管理部门应当会同中医药、农业农村等部门加强中药材质量监督管理，支持和引导药品生产企业、中药材经营者等应用大数据、区块链等新技术开展中药材流通追溯。 -/
def norm_45fd5cbb52ca_26 : Norm := ⟨"市药品监督管理部门", "会同中医药、农业农村等部门加强中药材质量监督管理，支持和引导药品生产企业、中药材经营者等应用大数据、区块链等新技术开展中药材流通追溯", .require⟩
theorem cases_45fd5cbb52ca_26 : Cases norm_45fd5cbb52ca_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　市药品监督管理部门应当完善中药饮片质量检验制度，推动建立中药饮片生产、流通、使用全链条的质量控制体系。 -/
def norm_45fd5cbb52ca_27 : Norm := ⟨"市药品监督管理部门", "完善中药饮片质量检验制度，推动建立中药饮片生产、流通、使用全链条的质量控制体系", .require⟩
theorem cases_45fd5cbb52ca_27 : Cases norm_45fd5cbb52ca_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　市人民政府应当制定中医药人才教育发展规划，建立健全中医药学校教育、毕业后教育、继续教育有机衔接，师承教育贯穿始终的中医药人才培养体系。 -/
def norm_45fd5cbb52ca_32 : Norm := ⟨"市人民政府", "制定中医药人才教育发展规划，建立健全中医药学校教育、毕业后教育、继续教育有机衔接，师承教育贯穿始终的中医药人才培养体系", .require⟩
theorem cases_45fd5cbb52ca_32 : Cases norm_45fd5cbb52ca_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　市人民政府应当完善中西医结合教育的政策措施，鼓励临床类别医师及其他学科人员学习、研究中医药，培养高层次中西医结合人才。 -/
def norm_45fd5cbb52ca_37 : Norm := ⟨"市人民政府", "完善中西医结合教育的政策措施，鼓励临床类别医师及其他学科人员学习、研究中医药，培养高层次中西医结合人才", .require⟩
theorem cases_45fd5cbb52ca_37 : Cases norm_45fd5cbb52ca_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　市科技部门应当会同卫生健康、中医药等部门建立中医药科研规划和管理机制，建立健全符合中医药特点的科学研究组织、验收和评价体系，支持开展中医药理论研究，重大疑难疾病、急危重症和新发突发传染病等临床研究，以及中药新药、现代中医器械和中药制药设备研发。 -/
def norm_45fd5cbb52ca_44 : Norm := ⟨"市科技部门", "会同卫生健康、中医药等部门建立中医药科研规划和管理机制，建立健全符合中医药特点的科学研究组织、验收和评价体系，支持开展中医药理论研究，重大疑难疾病、急危重症和新发突发传染病等临床研究，以及中药新药、现代中医器械和中药制药设备研发", .require⟩
theorem cases_45fd5cbb52ca_44 : Cases norm_45fd5cbb52ca_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　市中医药主管部门应当会同相关部门建设和完善中医药科技管理平台，汇集中医药科研课题和成果资源，组织中医药科技成果推介。 -/
def norm_45fd5cbb52ca_45 : Norm := ⟨"市中医药主管部门", "会同相关部门建设和完善中医药科技管理平台，汇集中医药科研课题和成果资源，组织中医药科技成果推介", .require⟩
theorem cases_45fd5cbb52ca_45 : Cases norm_45fd5cbb52ca_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　市药品监督管理部门应当会同中医药、科技、经济和信息化等部门促进中医医疗器械科技创新，鼓励研发具有中医特色的诊疗设备和康复器械。 -/
def norm_45fd5cbb52ca_48 : Norm := ⟨"市药品监督管理部门", "会同中医药、科技、经济和信息化等部门促进中医医疗器械科技创新，鼓励研发具有中医特色的诊疗设备和康复器械", .require⟩
theorem cases_45fd5cbb52ca_48 : Cases norm_45fd5cbb52ca_48 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　市中医药主管部门应当会同卫生健康、药品监督管理、统计、经济和信息化等部门建立中医药产业统计监测体系，完善中医药产业统计制度，加强对中医药产业发展水平的监测。 -/
def norm_45fd5cbb52ca_51 : Norm := ⟨"市中医药主管部门", "会同卫生健康、药品监督管理、统计、经济和信息化等部门建立中医药产业统计监测体系，完善中医药产业统计制度，加强对中医药产业发展水平的监测", .require⟩
theorem cases_45fd5cbb52ca_51 : Cases norm_45fd5cbb52ca_51 .aligned .opposed := obligation _ _

/- 《北京市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197d45c36740e25
-/
/- 原文节选　第六条　市和区教育部门应当组织学校投保校方责任保险及附加无过失责任保险。 -/
def norm_d83eea7a6cd1_6 : Norm := ⟨"市和区教育部门", "组织学校投保校方责任保险及附加无过失责任保险", .require⟩
theorem cases_d83eea7a6cd1_6 : Cases norm_d83eea7a6cd1_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　教育部门应当制定学校安全工作和事故预防的管理规范，并组织实施和检查。 -/
def norm_d83eea7a6cd1_7 : Norm := ⟨"教育部门", "制定学校安全工作和事故预防的管理规范，并组织实施和检查", .require⟩
theorem cases_d83eea7a6cd1_7 : Cases norm_d83eea7a6cd1_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　卫生健康部门应当对学校的教育教学设施、教学用具、食品和饮用水的卫生状况依法进行监督和检查，指导学校改进卫生工作。 -/
def norm_d83eea7a6cd1_8 : Norm := ⟨"卫生健康部门", "对学校的教育教学设施、教学用具、食品和饮用水的卫生状况依法进行监督和检查，指导学校改进卫生工作", .require⟩
theorem cases_d83eea7a6cd1_8 : Cases norm_d83eea7a6cd1_8 .aligned .opposed := obligation _ _

/- 《北京市乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056e039c642af
-/
/- 原文节选　第八条　市和区人民代表大会常务委员会应当建立健全工作机制，加强对乡、民族乡、镇人民代表大会工作指导，支持其依法开展工作。 -/
def norm_e99c62bae113_8 : Norm := ⟨"市和区人民代表大会常务委员会", "建立健全工作机制，加强对乡、民族乡、镇人民代表大会工作指导，支持其依法开展工作", .require⟩
theorem cases_e99c62bae113_8 : Cases norm_e99c62bae113_8 .aligned .opposed := obligation _ _

/- 《北京市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048e80f985422
-/
/- 原文节选　第六条　各级人民政府和有关部门应当开展乡村振兴促进相关法律法规、政策措施和典型经验的宣传，营造良好社会氛围。 -/
def norm_9233738b5baf_6 : Norm := ⟨"各级人民政府和有关部门", "开展乡村振兴促进相关法律法规、政策措施和典型经验的宣传，营造良好社会氛围", .require⟩
theorem cases_9233738b5baf_6 : Cases norm_9233738b5baf_6 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　涉农区人民政府应当推动城镇开发边界内现状村庄相关控制性详细规划的编制和实施。 -/
def norm_9233738b5baf_16 : Norm := ⟨"涉农区人民政府", "推动城镇开发边界内现状村庄相关控制性详细规划的编制和实施", .require⟩
theorem cases_9233738b5baf_16 : Cases norm_9233738b5baf_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市人民政府应当健全市级统筹协调机制，将农业科技创新纳入北京国际科技创新中心建设，加强与国家有关部委合作，建设农业中关村和种业之都。 -/
def norm_9233738b5baf_18 : Norm := ⟨"市人民政府", "健全市级统筹协调机制，将农业科技创新纳入北京国际科技创新中心建设，加强与国家有关部委合作，建设农业中关村和种业之都", .require⟩
theorem cases_9233738b5baf_18 : Cases norm_9233738b5baf_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　涉农区人民政府及其有关部门应当完善农文旅融合发展政策措施，支持乡村民宿、田园观光、农耕体验、乡村康养、科普实践等业态发展。 -/
def norm_9233738b5baf_24 : Norm := ⟨"涉农区人民政府及其有关部门", "完善农文旅融合发展政策措施，支持乡村民宿、田园观光、农耕体验、乡村康养、科普实践等业态发展", .require⟩
theorem cases_9233738b5baf_24 : Cases norm_9233738b5baf_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　农业农村部门应当会同人力资源和社会保障、教育等部门制定高素质农民培育计划，举办农业技能、职业技能、创业就业培训和交流等活动，培养农业生产经营、农村电商、家庭农场主和农民专业合作社带头人等人才。 -/
def norm_9233738b5baf_31 : Norm := ⟨"农业农村部门", "会同人力资源和社会保障、教育等部门制定高素质农民培育计划，举办农业技能、职业技能、创业就业培训和交流等活动，培养农业生产经营、农村电商、家庭农场主和农民专业合作社带头人等人才", .require⟩
theorem cases_9233738b5baf_31 : Cases norm_9233738b5baf_31 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　涉农区人民政府应当制定农村公共基础设施管护责任清单并向社会公示，明确设施的产权归属、管护主体、管护责任、管护方式和管护经费来源。 -/
def norm_9233738b5baf_44 : Norm := ⟨"涉农区人民政府", "制定农村公共基础设施管护责任清单并向社会公示，明确设施的产权归属、管护主体、管护责任、管护方式和管护经费来源", .require⟩
theorem cases_9233738b5baf_44 : Cases norm_9233738b5baf_44 .aligned .opposed := obligation _ _

/- 原文节选　第五十四条　涉农区人民政府应当建立乡村振兴项目储备机制，完善项目论证、评审和动态管理措施。 -/
def norm_9233738b5baf_54 : Norm := ⟨"涉农区人民政府", "建立乡村振兴项目储备机制，完善项目论证、评审和动态管理措施", .require⟩
theorem cases_9233738b5baf_54 : Cases norm_9233738b5baf_54 .aligned .opposed := obligation _ _

/- 原文节选　第五十八条　农业农村部门应当会同规划和自然资源部门推进宅基地制度改革，健全宅基地依法管理相关制度。 -/
def norm_9233738b5baf_58 : Norm := ⟨"农业农村部门", "会同规划和自然资源部门推进宅基地制度改革，健全宅基地依法管理相关制度", .require⟩
theorem cases_9233738b5baf_58 : Cases norm_9233738b5baf_58 .aligned .opposed := obligation _ _

/- 原文节选　第六十条　农业农村部门应当会同发展改革、财政、规划和自然资源、地方金融监管等部门健全农村产权流转交易服务体系。 -/
def norm_9233738b5baf_60 : Norm := ⟨"农业农村部门", "会同发展改革、财政、规划和自然资源、地方金融监管等部门健全农村产权流转交易服务体系", .require⟩
theorem cases_9233738b5baf_60 : Cases norm_9233738b5baf_60 .aligned .opposed := obligation _ _

/- 《北京市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017db82d98345523
-/
/- 原文节选　第二条　本市各级人民政府应当采取综合措施，调控人口数量，提高人口素质，推动实现适度生育水平，优化人口结构，促进人口长期均衡发展。 -/
def norm_5640cfd8d364_2 : Norm := ⟨"本市各级人民政府", "采取综合措施，调控人口数量，提高人口素质，推动实现适度生育水平，优化人口结构，促进人口长期均衡发展", .require⟩
theorem cases_5640cfd8d364_2 : Cases norm_5640cfd8d364_2 .aligned .opposed := obligation _ _

/- 原文节选　第五条　本市各级人民政府应当把人口与计划生育经费纳入财政预算，逐步提高人口与计划生育经费投入，保证人口与计划生育工作的开展。 -/
def norm_5640cfd8d364_5 : Norm := ⟨"本市各级人民政府", "把人口与计划生育经费纳入财政预算，逐步提高人口与计划生育经费投入，保证人口与计划生育工作的开展", .require⟩
theorem cases_5640cfd8d364_5 : Cases norm_5640cfd8d364_5 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　公安部门应当根据人口与计划生育工作的要求，做好户籍人口和流动人口的管理工作。 -/
def norm_5640cfd8d364_12 : Norm := ⟨"公安部门", "根据人口与计划生育工作的要求，做好户籍人口和流动人口的管理工作", .require⟩
theorem cases_5640cfd8d364_12 : Cases norm_5640cfd8d364_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　本市各级人民政府和各有关部门应当制定和完善有利于独生子女父母的老年保障制度和措施。 -/
def norm_5640cfd8d364_25 : Norm := ⟨"本市各级人民政府和各有关部门", "制定和完善有利于独生子女父母的老年保障制度和措施", .require⟩
theorem cases_5640cfd8d364_25 : Cases norm_5640cfd8d364_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　医疗卫生机构应当针对育龄人群开展优生优育知识宣传教育，对育龄妇女开展围孕期、孕产期保健服务，承担计划生育、优生优育、生殖保健的咨询、指导和技术服务，规范开展不孕不育症诊疗。 -/
def norm_5640cfd8d364_32 : Norm := ⟨"医疗卫生机构", "针对育龄人群开展优生优育知识宣传教育，对育龄妇女开展围孕期、孕产期保健服务，承担计划生育、优生优育、生殖保健的咨询、指导和技术服务，规范开展不孕不育症诊疗", .require⟩
theorem cases_5640cfd8d364_32 : Cases norm_5640cfd8d364_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　本市各级人民政府应当创造条件，保障公民享有计划生育服务，保障公民知情选择安全、有效、适宜的避孕节育措施。 -/
def norm_5640cfd8d364_34 : Norm := ⟨"本市各级人民政府", "创造条件，保障公民享有计划生育服务，保障公民知情选择安全、有效、适宜的避孕节育措施", .require⟩
theorem cases_5640cfd8d364_34 : Cases norm_5640cfd8d364_34 .aligned .opposed := obligation _ _

/- 《北京市人大常委会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee9db53967cc8
-/
/- 原文节选　第六条　常委会组成人员应当积极行使法律赋予的提议案权、询问权、质询权和提出建议、批评、意见等权利。 -/
def norm_bca6aa589918_6 : Norm := ⟨"常委会组成人员", "积极行使法律赋予的提议案权、询问权、质询权和提出建议、批评、意见等权利", .require⟩
theorem cases_bca6aa589918_6 : Cases norm_bca6aa589918_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　常委会组成人员必须遵守民主集中制的原则和议事规则的规定。 -/
def norm_bca6aa589918_7 : Norm := ⟨"常委会组成人员", "遵守民主集中制的原则和议事规则的规定", .require⟩
theorem cases_bca6aa589918_7 : Cases norm_bca6aa589918_7 .aligned .opposed := obligation _ _

/- 《北京市人民代表大会代表建议、批评和意见办理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056ac27793ec1
-/
/- 原文节选　第七条　市人民代表大会常务委员会应当加强组织协调，服务保障代表提出建议、批评和意见，全面履行对办理工作的监督职责。 -/
def norm_c744bcdb48a6_7 : Norm := ⟨"市人民代表大会常务委员会", "加强组织协调，服务保障代表提出建议、批评和意见，全面履行对办理工作的监督职责", .require⟩
theorem cases_c744bcdb48a6_7 : Cases norm_c744bcdb48a6_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　常务委员会应当推进代表工作信息化建设和应用，提高代表建议、批评和意见工作信息化水平。 -/
def norm_c744bcdb48a6_8 : Norm := ⟨"常务委员会", "推进代表工作信息化建设和应用，提高代表建议、批评和意见工作信息化水平", .require⟩
theorem cases_c744bcdb48a6_8 : Cases norm_c744bcdb48a6_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　代表应当与原选举单位和人民群众保持密切联系，了解有关机关、组织的工作情况，使提出的建议、批评和意见反映人民群众的意愿和客观实际情况。 -/
def norm_c744bcdb48a6_9 : Norm := ⟨"代表", "与原选举单位和人民群众保持密切联系，了解有关机关、组织的工作情况，使提出的建议、批评和意见反映人民群众的意愿和客观实际情况", .require⟩
theorem cases_c744bcdb48a6_9 : Cases norm_c744bcdb48a6_9 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　常务委员会应当对代表在市人民代表大会会议期间提出的建议、批评和意见进行整体研究，加强综合分析和专项分析，确定办理责任，提出办理要求。 -/
def norm_c744bcdb48a6_17 : Norm := ⟨"常务委员会", "对代表在市人民代表大会会议期间提出的建议、批评和意见进行整体研究，加强综合分析和专项分析，确定办理责任，提出办理要求", .require⟩
theorem cases_c744bcdb48a6_17 : Cases norm_c744bcdb48a6_17 .aligned .opposed := obligation _ _

/- 《北京市人民代表大会代表视察办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f008e2d30
-/
/- 原文节选　第八条　代表应当积极参加视察。 -/
def norm_18a44c7ae0a5_8 : Norm := ⟨"代表", "积极参加视察", .require⟩
theorem cases_18a44c7ae0a5_8 : Cases norm_18a44c7ae0a5_8 .aligned .opposed := obligation _ _

/- 《北京市人民代表大会常务委员会财政经济工作监督办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056eea2e53688
-/
/- 原文节选　第八条　常务委员会应当建立健全符合人大监督特点的财经监督指标体系。 -/
def norm_c1a93b6a9d2c_8 : Norm := ⟨"常务委员会", "建立健全符合人大监督特点的财经监督指标体系", .require⟩
theorem cases_c1a93b6a9d2c_8 : Cases norm_c1a93b6a9d2c_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　常务委员会应当运用现代信息技术开展财经联网监督，建立健全数据信息共享和工作贯通协调机制，加强数智赋能应用，提升财政经济工作监督效能。 -/
def norm_c1a93b6a9d2c_9 : Norm := ⟨"常务委员会", "运用现代信息技术开展财经联网监督，建立健全数据信息共享和工作贯通协调机制，加强数智赋能应用，提升财政经济工作监督效能", .require⟩
theorem cases_c1a93b6a9d2c_9 : Cases norm_c1a93b6a9d2c_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　常务委员会应当按照规定将财政经济工作监督的有关情况向社会公开，推动市人民政府及其有关部门依法及时、准确地将相关财政经济工作信息向社会公开。 -/
def norm_c1a93b6a9d2c_11 : Norm := ⟨"常务委员会", "按照规定将财政经济工作监督的有关情况向社会公开，推动市人民政府及其有关部门依法及时、准确地将相关财政经济工作信息向社会公开", .require⟩
theorem cases_c1a93b6a9d2c_11 : Cases norm_c1a93b6a9d2c_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　常务委员会应当促进财政经济工作监督与纪检监察监督、审计监督、财会监督、统计监督等各类监督的贯通协同，加强信息共享，形成监督合力。 -/
def norm_c1a93b6a9d2c_13 : Norm := ⟨"常务委员会", "促进财政经济工作监督与纪检监察监督、审计监督、财会监督、统计监督等各类监督的贯通协同，加强信息共享，形成监督合力", .require⟩
theorem cases_c1a93b6a9d2c_13 : Cases norm_c1a93b6a9d2c_13 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　市人民政府应当在每年七月底前，将计划、预算上半年执行情况提请常务委员会审议。 -/
def norm_c1a93b6a9d2c_31 : Norm := ⟨"市人民政府", "在每年七月底前，将计划、预算上半年执行情况提请常务委员会审议", .require⟩
theorem cases_c1a93b6a9d2c_31 : Cases norm_c1a93b6a9d2c_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　财政经济委员会应当在每年四月、七月和十月召开会议，分别听取市发展改革部门关于计划一季度、上半年和前三季度执行情况的报告，听取市财政部门关于预算一季度、上半年和前三季度执行情况的报告，听取市统计等部门关于季度经济运行情况的报告，听取市税务部门关于季度税收分析的报告。 -/
def norm_c1a93b6a9d2c_32 : Norm := ⟨"财政经济委员会", "在每年四月、七月和十月召开会议，分别听取市发展改革部门关于计划一季度、上半年和前三季度执行情况的报告，听取市财政部门关于预算一季度、上半年和前三季度执行情况的报告，听取市统计等部门关于季度经济运行情况的报告，听取市税务部门关于季度税收分析的报告", .require⟩
theorem cases_c1a93b6a9d2c_32 : Cases norm_c1a93b6a9d2c_32 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　市人民政府应当在预算调整方案中说明预算调整的理由、项目和数额。 -/
def norm_c1a93b6a9d2c_42 : Norm := ⟨"市人民政府", "在预算调整方案中说明预算调整的理由、项目和数额", .require⟩
theorem cases_c1a93b6a9d2c_42 : Cases norm_c1a93b6a9d2c_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　市人民政府应当在每年七月底前，将上年度的市级决算草案提请常务委员会审查和批准。 -/
def norm_c1a93b6a9d2c_49 : Norm := ⟨"市人民政府", "在每年七月底前，将上年度的市级决算草案提请常务委员会审查和批准", .require⟩
theorem cases_c1a93b6a9d2c_49 : Cases norm_c1a93b6a9d2c_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　市审计部门应当对市级决算草案进行审计。 -/
def norm_c1a93b6a9d2c_51 : Norm := ⟨"市审计部门", "对市级决算草案进行审计", .require⟩
theorem cases_c1a93b6a9d2c_51 : Cases norm_c1a93b6a9d2c_51 .aligned .opposed := obligation _ _

/- 原文节选　第五十九条　常务委员会应当制定国有资产监督工作五年规划，对本届常务委员会任期内国有资产监督、听取和审议国有资产管理情况报告工作作出统筹安排。 -/
def norm_c1a93b6a9d2c_59 : Norm := ⟨"常务委员会", "制定国有资产监督工作五年规划，对本届常务委员会任期内国有资产监督、听取和审议国有资产管理情况报告工作作出统筹安排", .require⟩
theorem cases_c1a93b6a9d2c_59 : Cases norm_c1a93b6a9d2c_59 .aligned .opposed := obligation _ _

/- 原文节选　第六十四条　财政经济委员会应当在常务委员会会议举行二十日前，结合专项审计工作报告，对国有资产管理情况报告进行初步审议，提出意见和建议，并向常务委员会报告。 -/
def norm_c1a93b6a9d2c_64 : Norm := ⟨"财政经济委员会", "在常务委员会会议举行二十日前，结合专项审计工作报告，对国有资产管理情况报告进行初步审议，提出意见和建议，并向常务委员会报告", .require⟩
theorem cases_c1a93b6a9d2c_64 : Cases norm_c1a93b6a9d2c_64 .aligned .opposed := obligation _ _

/- 原文节选　第七十条　财政经济委员会应当在常务委员会会议举行三十日前召开会议，对政府债务管理情况报告进行初步审议，提出意见和建议，并向常务委员会报告。 -/
def norm_c1a93b6a9d2c_70 : Norm := ⟨"财政经济委员会", "在常务委员会会议举行三十日前召开会议，对政府债务管理情况报告进行初步审议，提出意见和建议，并向常务委员会报告", .require⟩
theorem cases_c1a93b6a9d2c_70 : Cases norm_c1a93b6a9d2c_70 .aligned .opposed := obligation _ _

/- 原文节选　第七十二条　市人民政府及其有关部门应当建立健全报告编报机制，依法依规编制政府债务管理情况报告、相关情况说明、报表等附件或者子报告，定期向财政经济工作机构（预算工作委员会）报送有关数据资料，及时提供有关情况。 -/
def norm_c1a93b6a9d2c_72 : Norm := ⟨"市人民政府及其有关部门", "建立健全报告编报机制，依法依规编制政府债务管理情况报告、相关情况说明、报表等附件或者子报告，定期向财政经济工作机构（预算工作委员会）报送有关数据资料，及时提供有关情况", .require⟩
theorem cases_c1a93b6a9d2c_72 : Cases norm_c1a93b6a9d2c_72 .aligned .opposed := obligation _ _

/- 原文节选　第七十三条　常务委员会应当加强对市人民政府债务风险管控的监督。 -/
def norm_c1a93b6a9d2c_73 : Norm := ⟨"常务委员会", "加强对市人民政府债务风险管控的监督", .require⟩
theorem cases_c1a93b6a9d2c_73 : Cases norm_c1a93b6a9d2c_73 .aligned .opposed := obligation _ _

/- 《北京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e768578017e7687758400de
-/
/- 原文节选　第五十八条　调查委员会应当向市人民代表大会提出调查报告。 -/
def norm_0c0e9e376f6f_58 : Norm := ⟨"调查委员会", "向市人民代表大会提出调查报告", .require⟩
theorem cases_0c0e9e376f6f_58 : Cases norm_0c0e9e376f6f_58 .aligned .opposed := obligation _ _

/- 《北京市人民防空条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dd4aa4e42
-/
/- 原文节选　第十一条　重要经济目标的单位应当制定防护方案和应急抢险抢修方案，并向所在地区、县人民防空主管部门备案。 -/
def norm_233cc09763ac_11 : Norm := ⟨"重要经济目标的单位", "制定防护方案和应急抢险抢修方案，并向所在地区、县人民防空主管部门备案", .require⟩
theorem cases_233cc09763ac_11 : Cases norm_233cc09763ac_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　重要经济目标的单位应当在人民防空主管部门指导下，按照战时防空袭实际需要，建设本单位的防空警报设施。 -/
def norm_233cc09763ac_28 : Norm := ⟨"重要经济目标的单位", "在人民防空主管部门指导下，按照战时防空袭实际需要，建设本单位的防空警报设施", .require⟩
theorem cases_233cc09763ac_28 : Cases norm_233cc09763ac_28 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　本市教育行政主管部门应当将人民防空教育纳入学校教学计划，由各级教育主管部门和人民防空主管部门组织实施。 -/
def norm_233cc09763ac_41 : Norm := ⟨"本市教育行政主管部门", "将人民防空教育纳入学校教学计划，由各级教育主管部门和人民防空主管部门组织实施", .require⟩
theorem cases_233cc09763ac_41 : Cases norm_233cc09763ac_41 .aligned .opposed := obligation _ _

/- 《北京市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b49e40ac64ed
-/
/- 原文节选　第十六条　知识产权等有关政府部门应当健全知识产权保护的举报、投诉、维权和援助平台，完善行政机关之间、行政机关与司法机关之间的案件移送和线索通报制度。 -/
def norm_00d0640f5c72_16 : Norm := ⟨"知识产权等有关政府部门", "健全知识产权保护的举报、投诉、维权和援助平台，完善行政机关之间、行政机关与司法机关之间的案件移送和线索通报制度", .require⟩
theorem cases_00d0640f5c72_16 : Cases norm_00d0640f5c72_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　政府及有关部门应当严格落实国家各项减税降费政策，及时研究解决政策落实中的具体问题，确保减税降费政策全面、及时惠及经营主体。 -/
def norm_00d0640f5c72_23 : Norm := ⟨"政府及有关部门", "严格落实国家各项减税降费政策，及时研究解决政策落实中的具体问题，确保减税降费政策全面、及时惠及经营主体", .require⟩
theorem cases_00d0640f5c72_23 : Cases norm_00d0640f5c72_23 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　政府及有关部门应当统一政务服务标准，创新政务服务方式，推动区块链、人工智能、大数据、物联网等新一代信息技术在政务服务领域的应用，不断提高政务服务质量，为经营主体提供规范、便利、高效的政务服务。 -/
def norm_00d0640f5c72_30 : Norm := ⟨"政府及有关部门", "统一政务服务标准，创新政务服务方式，推动区块链、人工智能、大数据、物联网等新一代信息技术在政务服务领域的应用，不断提高政务服务质量，为经营主体提供规范、便利、高效的政务服务", .require⟩
theorem cases_00d0640f5c72_30 : Cases norm_00d0640f5c72_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　政务服务部门应当在政务服务大厅或者站点设置综合窗口，集中受理政务服务事项。 -/
def norm_00d0640f5c72_35 : Norm := ⟨"政务服务部门", "在政务服务大厅或者站点设置综合窗口，集中受理政务服务事项", .require⟩
theorem cases_00d0640f5c72_35 : Cases norm_00d0640f5c72_35 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　政府及有关部门应当建立常态化的政企沟通机制，听取意见建议，提供政策信息，协调解决经营主体的困难和问题。 -/
def norm_00d0640f5c72_53 : Norm := ⟨"政府及有关部门", "建立常态化的政企沟通机制，听取意见建议，提供政策信息，协调解决经营主体的困难和问题", .require⟩
theorem cases_00d0640f5c72_53 : Cases norm_00d0640f5c72_53 .aligned .opposed := obligation _ _

/- 原文节选　第五十四条　市政务服务和数据管理部门应当会同有关部门建设全市政策服务平台。 -/
def norm_00d0640f5c72_54 : Norm := ⟨"市政务服务和数据管理部门", "会同有关部门建设全市政策服务平台", .require⟩
theorem cases_00d0640f5c72_54 : Cases norm_00d0640f5c72_54 .aligned .opposed := obligation _ _

/- 原文节选　第五十九条　政府及有关部门应当依法履行监管职责，创新监管方式，坚持公平公正监管、信用监管、综合监管，做到严格规范、公正文明执法。 -/
def norm_00d0640f5c72_59 : Norm := ⟨"政府及有关部门", "依法履行监管职责，创新监管方式，坚持公平公正监管、信用监管、综合监管，做到严格规范、公正文明执法", .require⟩
theorem cases_00d0640f5c72_59 : Cases norm_00d0640f5c72_59 .aligned .opposed := obligation _ _

/- 原文节选　第六十四条　有关政府部门应当按照鼓励创新和发展、确保质量和安全的原则，针对新技术、新产业、新业态、新模式的性质和特点，制定临时性、过渡性监管规则和措施，实行包容审慎监管，引导其健康规范发展。 -/
def norm_00d0640f5c72_64 : Norm := ⟨"有关政府部门", "按照鼓励创新和发展、确保质量和安全的原则，针对新技术、新产业、新业态、新模式的性质和特点，制定临时性、过渡性监管规则和措施，实行包容审慎监管，引导其健康规范发展", .require⟩
theorem cases_00d0640f5c72_64 : Cases norm_00d0640f5c72_64 .aligned .opposed := obligation _ _

/- 原文节选　第六十七条　有关政府部门应当制定本部门年度执法检查计划，并于每年三月底前向社会公布。 -/
def norm_00d0640f5c72_67 : Norm := ⟨"有关政府部门", "制定本部门年度执法检查计划，并于每年三月底前向社会公布", .require⟩
theorem cases_00d0640f5c72_67 : Cases norm_00d0640f5c72_67 .aligned .opposed := obligation _ _

/- 原文节选　第六十八条　有关政府部门应当提高监管效能，优化监管方式，坚持无事不扰原则，注重运用技术手段及时发现问题，逐步降低现场检查频次。 -/
def norm_00d0640f5c72_68 : Norm := ⟨"有关政府部门", "提高监管效能，优化监管方式，坚持无事不扰原则，注重运用技术手段及时发现问题，逐步降低现场检查频次", .require⟩
theorem cases_00d0640f5c72_68 : Cases norm_00d0640f5c72_68 .aligned .opposed := obligation _ _

/- 原文节选　第七十二条　市有关政府部门应当根据违法行为的事实、性质、情节以及社会危害程度、危害后果消除情况、违法行为人的主观过错，建立健全本行业、本领域行政处罚裁量基准制度，依法明确从轻、减轻或者不予行政处罚的具体情形。 -/
def norm_00d0640f5c72_72 : Norm := ⟨"市有关政府部门", "根据违法行为的事实、性质、情节以及社会危害程度、危害后果消除情况、违法行为人的主观过错，建立健全本行业、本领域行政处罚裁量基准制度，依法明确从轻、减轻或者不予行政处罚的具体情形", .require⟩
theorem cases_00d0640f5c72_72 : Cases norm_00d0640f5c72_72 .aligned .opposed := obligation _ _

/- 原文节选　第八十条　相关部门应当健全司法鉴定、资产评估、审计审价等行业管理制度，督促相关机构优化工作流程、压缩工作时限、提高工作质量，配合有关方面查明事实。 -/
def norm_00d0640f5c72_80 : Norm := ⟨"相关部门", "健全司法鉴定、资产评估、审计审价等行业管理制度，督促相关机构优化工作流程、压缩工作时限、提高工作质量，配合有关方面查明事实", .require⟩
theorem cases_00d0640f5c72_80 : Cases norm_00d0640f5c72_80 .aligned .opposed := obligation _ _

/- 原文节选　第八十二条　有关政府部门应当与人民法院建立企业破产工作协调机制，支持符合破产条件的企业进行破产清算或者重整，协调解决破产企业信用修复、企业注销、社会稳定等问题。 -/
def norm_00d0640f5c72_82 : Norm := ⟨"有关政府部门", "与人民法院建立企业破产工作协调机制，支持符合破产条件的企业进行破产清算或者重整，协调解决破产企业信用修复、企业注销、社会稳定等问题", .require⟩
theorem cases_00d0640f5c72_82 : Cases norm_00d0640f5c72_82 .aligned .opposed := obligation _ _

/- 原文节选　第八十六条　人力资源和社会保障部门应当加大对破产企业职工权益的保障力度，协调解决职工社会保险关系转移、退休人员社会化管理、档案接转等事项，保障职工合法权益。 -/
def norm_00d0640f5c72_86 : Norm := ⟨"人力资源和社会保障部门", "加大对破产企业职工权益的保障力度，协调解决职工社会保险关系转移、退休人员社会化管理、档案接转等事项，保障职工合法权益", .require⟩
theorem cases_00d0640f5c72_86 : Cases norm_00d0640f5c72_86 .aligned .opposed := obligation _ _

/- 原文节选　第九十一条　监察机关应当加强对公职人员在优化营商环境工作中存在的不作为、乱作为问题的监督问责。 -/
def norm_00d0640f5c72_91 : Norm := ⟨"监察机关", "加强对公职人员在优化营商环境工作中存在的不作为、乱作为问题的监督问责", .require⟩
theorem cases_00d0640f5c72_91 : Cases norm_00d0640f5c72_91 .aligned .opposed := obligation _ _

/- 《北京市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818181800c69018180274e0900aa
-/
/- 原文节选　第十二条　租赁当事人应当遵守《中华人民共和国民法典》等法律法规的规定，按照平等、自愿、公平、诚信的原则，自觉履行法定和约定义务。 -/
def norm_22d355d9b812_12 : Norm := ⟨"租赁当事人", "遵守《中华人民共和国民法典》等法律法规的规定，按照平等、自愿、公平、诚信的原则，自觉履行法定和约定义务", .require⟩
theorem cases_22d355d9b812_12 : Cases norm_22d355d9b812_12 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市住房和城乡建设部门应当建立健全本市住房租赁管理服务平台，为租赁当事人提供住房租赁合同网签、登记备案、信息查询和核验等服务，与公安、市场监督管理、教育、人力和社会保障、金融监管、住房公积金等部门和单位建立信息互联互通等共享机制。 -/
def norm_22d355d9b812_16 : Norm := ⟨"市住房和城乡建设部门", "建立健全本市住房租赁管理服务平台，为租赁当事人提供住房租赁合同网签、登记备案、信息查询和核验等服务，与公安、市场监督管理、教育、人力和社会保障、金融监管、住房公积金等部门和单位建立信息互联互通等共享机制", .require⟩
theorem cases_22d355d9b812_16 : Cases norm_22d355d9b812_16 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　住房租赁企业应当依法公示企业营业执照。 -/
def norm_22d355d9b812_30 : Norm := ⟨"住房租赁企业", "依法公示企业营业执照", .require⟩
theorem cases_22d355d9b812_30 : Cases norm_22d355d9b812_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　住房租赁企业应当编制房屋状况说明书，向意向承租人推荐房源时书面告知有关情况。 -/
def norm_22d355d9b812_34 : Norm := ⟨"住房租赁企业", "编制房屋状况说明书，向意向承租人推荐房源时书面告知有关情况", .require⟩
theorem cases_22d355d9b812_34 : Cases norm_22d355d9b812_34 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　房地产经纪机构应当依法公示企业营业执照。 -/
def norm_22d355d9b812_41 : Norm := ⟨"房地产经纪机构", "依法公示企业营业执照", .require⟩
theorem cases_22d355d9b812_41 : Cases norm_22d355d9b812_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　房地产经纪机构应当编制房屋状况说明书，向意向承租人推荐房源时书面告知有关情况。 -/
def norm_22d355d9b812_45 : Norm := ⟨"房地产经纪机构", "编制房屋状况说明书，向意向承租人推荐房源时书面告知有关情况", .require⟩
theorem cases_22d355d9b812_45 : Cases norm_22d355d9b812_45 .aligned .opposed := obligation _ _

/- 原文节选　第五十九条　流动人口基层管理服务机构应当在街道办事处或者乡镇人民政府、公安机关领导下，加强住房租赁的日常检查、信息采集等工作，建立健全与街道办事处、乡镇人民政府的信息共享机制，提高服务效率。 -/
def norm_22d355d9b812_59 : Norm := ⟨"流动人口基层管理服务机构", "在街道办事处或者乡镇人民政府、公安机关领导下，加强住房租赁的日常检查、信息采集等工作，建立健全与街道办事处、乡镇人民政府的信息共享机制，提高服务效率", .require⟩
theorem cases_22d355d9b812_59 : Cases norm_22d355d9b812_59 .aligned .opposed := obligation _ _

/- 原文节选　第六十条　市住房和城乡建设部门应当加强住房租赁价格监测，建立健全相关预警机制。 -/
def norm_22d355d9b812_60 : Norm := ⟨"市住房和城乡建设部门", "加强住房租赁价格监测，建立健全相关预警机制", .require⟩
theorem cases_22d355d9b812_60 : Cases norm_22d355d9b812_60 .aligned .opposed := obligation _ _

/- 《北京市体育设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019f6e20eb4217bf
-/
/- 原文节选　第七条　市人民政府应当按照国家对城市公共体育设施用地定额指标的规定，把城市公共体育设施建设纳入城市规划。 -/
def norm_4ef847ad2add_7 : Norm := ⟨"市人民政府", "按照国家对城市公共体育设施用地定额指标的规定，把城市公共体育设施建设纳入城市规划", .require⟩
theorem cases_4ef847ad2add_7 : Cases norm_4ef847ad2add_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　各级人民政府应当将公共体育设施建设资金列入本级财政预算和基本建设投资计划，并随着国民经济的发展逐步增加投入。 -/
def norm_4ef847ad2add_8 : Norm := ⟨"各级人民政府", "将公共体育设施建设资金列入本级财政预算和基本建设投资计划，并随着国民经济的发展逐步增加投入", .require⟩
theorem cases_4ef847ad2add_8 : Cases norm_4ef847ad2add_8 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　居住区管理单位应当充分利用现有条件，因地制宜建设和完善体育设施。 -/
def norm_4ef847ad2add_12 : Norm := ⟨"居住区管理单位", "充分利用现有条件，因地制宜建设和完善体育设施", .require⟩
theorem cases_4ef847ad2add_12 : Cases norm_4ef847ad2add_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　新建学校必须按照国家和本市规定的标准建设体育设施。 -/
def norm_4ef847ad2add_13 : Norm := ⟨"新建学校", "按照国家和本市规定的标准建设体育设施", .require⟩
theorem cases_4ef847ad2add_13 : Cases norm_4ef847ad2add_13 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　任何单位和个人不得挪用、侵占、破坏公共体育设施、居住区配套体育设施和学校体育设施。 -/
def norm_4ef847ad2add_17 : Norm := ⟨"任何单位和个人", "挪用、侵占、破坏公共体育设施、居住区配套体育设施和学校体育设施", .forbid⟩
theorem cases_4ef847ad2add_17 : Cases norm_4ef847ad2add_17 .opposed .aligned := prohibition _ _

/- 原文节选　第十九条　体育设施管理者应当建立健全体育设施使用的管理制度，定期对体育设施进行维修、保养，保证体育设施的完好和安全使用。 -/
def norm_4ef847ad2add_19 : Norm := ⟨"体育设施管理者", "建立健全体育设施使用的管理制度，定期对体育设施进行维修、保养，保证体育设施的完好和安全使用", .require⟩
theorem cases_4ef847ad2add_19 : Cases norm_4ef847ad2add_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　体育设施管理者应当接受体育部门的监督和检查。 -/
def norm_4ef847ad2add_22 : Norm := ⟨"体育设施管理者", "接受体育部门的监督和检查", .require⟩
theorem cases_4ef847ad2add_22 : Cases norm_4ef847ad2add_22 .aligned .opposed := obligation _ _

/- 《北京市促进私营个体经济发展条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197d4637b795d34
-/
/- 原文节选　第四条　市和区人民政府应当把促进私营个体经济发展纳入本地区国民经济和社会发展计划，加强产业引导，创造平等的市场准入条件和公平的市场竞争环境。 -/
def norm_30c186e41709_4 : Norm := ⟨"市和区人民政府", "把促进私营个体经济发展纳入本地区国民经济和社会发展计划，加强产业引导，创造平等的市场准入条件和公平的市场竞争环境", .require⟩
theorem cases_30c186e41709_4 : Cases norm_30c186e41709_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市和区人民政府应当建立由有关部门参加的私营个体经济工作联席会议制度，统筹研究、协调解决私营个体经济发展中的重要问题。 -/
def norm_30c186e41709_7 : Norm := ⟨"市和区人民政府", "建立由有关部门参加的私营个体经济工作联席会议制度，统筹研究、协调解决私营个体经济发展中的重要问题", .require⟩
theorem cases_30c186e41709_7 : Cases norm_30c186e41709_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　各级人民政府及其有关部门应当公开办事制度，简化办事程序，提高办事效率，并为私营企业和个体工商户获取法律、法规、政策、城乡建设规划和行政事业性收费等信息提供方便。 -/
def norm_30c186e41709_9 : Norm := ⟨"各级人民政府及其有关部门", "公开办事制度，简化办事程序，提高办事效率，并为私营企业和个体工商户获取法律、法规、政策、城乡建设规划和行政事业性收费等信息提供方便", .require⟩
theorem cases_30c186e41709_9 : Cases norm_30c186e41709_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　各级人民政府及其有关部门不得在法律、法规规定之外设置针对私营企业和个体工商户登记注册的前置审批事项。 -/
def norm_30c186e41709_10 : Norm := ⟨"各级人民政府及其有关部门", "在法律、法规规定之外设置针对私营企业和个体工商户登记注册的前置审批事项", .forbid⟩
theorem cases_30c186e41709_10 : Cases norm_30c186e41709_10 .opposed .aligned := prohibition _ _

/- 原文节选　第十一条　市人民政府应当协调有关部门，建立社会信用服务体系，为私营企业和个体工商户融资提供信用信息。 -/
def norm_30c186e41709_11 : Norm := ⟨"市人民政府", "协调有关部门，建立社会信用服务体系，为私营企业和个体工商户融资提供信用信息", .require⟩
theorem cases_30c186e41709_11 : Cases norm_30c186e41709_11 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　政府有关部门应当支持私营企业和个体工商户引进科技和管理人才，为其提供人才服务。 -/
def norm_30c186e41709_14 : Norm := ⟨"政府有关部门", "支持私营企业和个体工商户引进科技和管理人才，为其提供人才服务", .require⟩
theorem cases_30c186e41709_14 : Cases norm_30c186e41709_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市和区统计部门应当建立和完善私营个体经济统计制度，及时、准确反映私营个体经济的发展状况。 -/
def norm_30c186e41709_21 : Norm := ⟨"市和区统计部门", "建立和完善私营个体经济统计制度，及时、准确反映私营个体经济的发展状况", .require⟩
theorem cases_30c186e41709_21 : Cases norm_30c186e41709_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　各级人民政府及其有关部门应当依法行政，加强服务和监督管理，保护守法经营者，维护市场经济秩序，打击违法行为，支持私营个体经济健康发展。 -/
def norm_30c186e41709_22 : Norm := ⟨"各级人民政府及其有关部门", "依法行政，加强服务和监督管理，保护守法经营者，维护市场经济秩序，打击违法行为，支持私营个体经济健康发展", .require⟩
theorem cases_30c186e41709_22 : Cases norm_30c186e41709_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　私营企业应当尊重职工依法组建和参加工会组织、开展工会活动的权利，依法为本企业工会提供必要的工作条件。 -/
def norm_30c186e41709_29 : Norm := ⟨"私营企业", "尊重职工依法组建和参加工会组织、开展工会活动的权利，依法为本企业工会提供必要的工作条件", .require⟩
theorem cases_30c186e41709_29 : Cases norm_30c186e41709_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　私营企业应当按照国家和本市规定为职工办理养老、失业、医疗、工伤、生育等各项社会保险。 -/
def norm_30c186e41709_32 : Norm := ⟨"私营企业", "按照国家和本市规定为职工办理养老、失业、医疗、工伤、生育等各项社会保险", .require⟩
theorem cases_30c186e41709_32 : Cases norm_30c186e41709_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　私营个体经济协会应当向私营企业和个体工商户会员宣传国家法律、法规，做好私营企业、个体工商户会员与人民政府的联系沟通工作，向政府和有关部门反映私营个体经济发展中存在的问题，提出建议，对政府及其有关部门的工作进行社会监督。 -/
def norm_30c186e41709_34 : Norm := ⟨"私营个体经济协会", "向私营企业和个体工商户会员宣传国家法律、法规，做好私营企业、个体工商户会员与人民政府的联系沟通工作，向政府和有关部门反映私营个体经济发展中存在的问题，提出建议，对政府及其有关部门的工作进行社会监督", .require⟩
theorem cases_30c186e41709_34 : Cases norm_30c186e41709_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　私营个体经济协会应当为私营企业和个体工商户会员的生产经营活动提供服务，维护其合法权益。 -/
def norm_30c186e41709_35 : Norm := ⟨"私营个体经济协会", "为私营企业和个体工商户会员的生产经营活动提供服务，维护其合法权益", .require⟩
theorem cases_30c186e41709_35 : Cases norm_30c186e41709_35 .aligned .opposed := obligation _ _

/- 《北京市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1854f1b30a4e
-/
/- 原文节选　第五条　市科学技术部门应当依照职责做好科技成果转化的管理、指导、协调和服务工作。 -/
def norm_832c2986d018_5 : Norm := ⟨"市科学技术部门", "依照职责做好科技成果转化的管理、指导、协调和服务工作", .require⟩
theorem cases_832c2986d018_5 : Cases norm_832c2986d018_5 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市国有资产管理部门应当建立有利于科技成果转化的考核评价机制，将市属国有企业的研究开发投入、科技成果转化等情况列入企业管理者经营业绩考核范围。 -/
def norm_832c2986d018_22 : Norm := ⟨"市国有资产管理部门", "建立有利于科技成果转化的考核评价机制，将市属国有企业的研究开发投入、科技成果转化等情况列入企业管理者经营业绩考核范围", .require⟩
theorem cases_832c2986d018_22 : Cases norm_832c2986d018_22 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　市科学技术部门应当会同有关部门建立全市统一的科技报告制度和科技成果信息系统，依法向社会公布科技项目实施情况以及科技成果和相关知识产权信息，提供科技成果信息查询、筛选等公益服务。 -/
def norm_832c2986d018_30 : Norm := ⟨"市科学技术部门", "会同有关部门建立全市统一的科技报告制度和科技成果信息系统，依法向社会公布科技项目实施情况以及科技成果和相关知识产权信息，提供科技成果信息查询、筛选等公益服务", .require⟩
theorem cases_832c2986d018_30 : Cases norm_832c2986d018_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　市人民政府应当制定科技成果转化人才培养和引进政策，加强科技成果转化人才培养基地建设，落实本市引进的科技成果转化人才在落户、住房、医疗保险、子女就学等方面的待遇。 -/
def norm_832c2986d018_35 : Norm := ⟨"市人民政府", "制定科技成果转化人才培养和引进政策，加强科技成果转化人才培养基地建设，落实本市引进的科技成果转化人才在落户、住房、医疗保险、子女就学等方面的待遇", .require⟩
theorem cases_832c2986d018_35 : Cases norm_832c2986d018_35 .aligned .opposed := obligation _ _

/- 《北京市保守国家秘密条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017964c30df95172
-/
/- 原文节选　第三十四条　保密行政管理部门应当建立健全保密监督检查制度，开展日常监督检查。 -/
def norm_b82d056c48b1_34 : Norm := ⟨"保密行政管理部门", "建立健全保密监督检查制度，开展日常监督检查", .require⟩
theorem cases_b82d056c48b1_34 : Cases norm_b82d056c48b1_34 .aligned .opposed := obligation _ _

/- 《北京市信访条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e505b2c8e
-/
/- 原文节选　第四条　国家机关应当加强信访工作，畅通信访渠道，认真处理来信、接待来访，倾听人民群众的意见、建议和要求，接受人民群众的监督，保障信访工作依法有序进行。 -/
def norm_dc11849470fc_4 : Norm := ⟨"国家机关", "加强信访工作，畅通信访渠道，认真处理来信、接待来访，倾听人民群众的意见、建议和要求，接受人民群众的监督，保障信访工作依法有序进行", .require⟩
theorem cases_dc11849470fc_4 : Cases norm_dc11849470fc_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　国家机关应当将通过信访渠道收集的信息纳入决策评价体系，科学、民主决策，依法履行职责，从源头上预防、化解导致信访事项的社会矛盾和纠纷。 -/
def norm_dc11849470fc_7 : Norm := ⟨"国家机关", "将通过信访渠道收集的信息纳入决策评价体系，科学、民主决策，依法履行职责，从源头上预防、化解导致信访事项的社会矛盾和纠纷", .require⟩
theorem cases_dc11849470fc_7 : Cases norm_dc11849470fc_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　国家机关应当建立、健全信访工作责任制，将信访工作纳入机关绩效评价指标体系。 -/
def norm_dc11849470fc_8 : Norm := ⟨"国家机关", "建立、健全信访工作责任制，将信访工作纳入机关绩效评价指标体系", .require⟩
theorem cases_dc11849470fc_8 : Cases norm_dc11849470fc_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　国家机关应当建立和完善人民建议征集制度。 -/
def norm_dc11849470fc_11 : Norm := ⟨"国家机关", "建立和完善人民建议征集制度", .require⟩
theorem cases_dc11849470fc_11 : Cases norm_dc11849470fc_11 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　各级人民代表大会常务委员会应当设立信访工作机构，配备专职工作人员。 -/
def norm_dc11849470fc_18 : Norm := ⟨"各级人民代表大会常务委员会", "设立信访工作机构，配备专职工作人员", .require⟩
theorem cases_dc11849470fc_18 : Cases norm_dc11849470fc_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　信访工作机构应当通过互联互通的信访信息系统，实现国家机关信访工作机构之间信访信息资源共享。 -/
def norm_dc11849470fc_21 : Norm := ⟨"信访工作机构", "通过互联互通的信访信息系统，实现国家机关信访工作机构之间信访信息资源共享", .require⟩
theorem cases_dc11849470fc_21 : Cases norm_dc11849470fc_21 .aligned .opposed := obligation _ _

/- 《北京市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128306abc73f1
-/
/- 原文节选　第十六条　区人民政府应当结合小区改造和功能完善，利用现有资源在城市已建成区域合理布局，开辟公益性或者专业运营的全民健身场所，方便公民健身活动。 -/
def norm_a0ef8dd9b933_16 : Norm := ⟨"区人民政府", "结合小区改造和功能完善，利用现有资源在城市已建成区域合理布局，开辟公益性或者专业运营的全民健身场所，方便公民健身活动", .require⟩
theorem cases_a0ef8dd9b933_16 : Cases norm_a0ef8dd9b933_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　中小学校应当依据有关法律、行政法规的规定，指导学生体育锻炼，提高学生身体素质。 -/
def norm_a0ef8dd9b933_28 : Norm := ⟨"中小学校", "依据有关法律、行政法规的规定，指导学生体育锻炼，提高学生身体素质", .require⟩
theorem cases_a0ef8dd9b933_28 : Cases norm_a0ef8dd9b933_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　单项体育协会应当积极推广体育项目，承接、举办专项体育赛事，组织其成员开展全民健身活动，并给予指导、培训和支持。 -/
def norm_a0ef8dd9b933_30 : Norm := ⟨"单项体育协会", "积极推广体育项目，承接、举办专项体育赛事，组织其成员开展全民健身活动，并给予指导、培训和支持", .require⟩
theorem cases_a0ef8dd9b933_30 : Cases norm_a0ef8dd9b933_30 .aligned .opposed := obligation _ _

/- 《北京市公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183f41bbb253c81
-/
/- 原文节选　第九条　各级人民政府应当根据未成年人、老年人、残疾人等群体的特点与需求，优化完善公共文化设施，提供便利可及的公共文化服务。 -/
def norm_70b7445c1a91_9 : Norm := ⟨"各级人民政府", "根据未成年人、老年人、残疾人等群体的特点与需求，优化完善公共文化设施，提供便利可及的公共文化服务", .require⟩
theorem cases_70b7445c1a91_9 : Cases norm_70b7445c1a91_9 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　公共文化设施管理单位应当按照相关标准合理安排基本功能的空间布局，配置和更新必需的服务内容和设备，加强公共文化设施经常性维护管理工作，建立健全管理制度、服务规范，保障公共文化设施的正常使用和运转。 -/
def norm_70b7445c1a91_19 : Norm := ⟨"公共文化设施管理单位", "按照相关标准合理安排基本功能的空间布局，配置和更新必需的服务内容和设备，加强公共文化设施经常性维护管理工作，建立健全管理制度、服务规范，保障公共文化设施的正常使用和运转", .require⟩
theorem cases_70b7445c1a91_19 : Cases norm_70b7445c1a91_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　公益性文化单位应当创作、生产优质多元的公共文化产品，完善服务项目、丰富服务内容，创造条件向公众提供免费或者优惠的文艺演出、文艺辅导培训、陈列展览、非遗展示、演出排练、阅读服务、数字文化服务、广播电视节目收听收看、电影放映、法治宣传、体育健身、科普、旅游咨询等基本公共文化服务。 -/
def norm_70b7445c1a91_22 : Norm := ⟨"公益性文化单位", "创作、生产优质多元的公共文化产品，完善服务项目、丰富服务内容，创造条件向公众提供免费或者优惠的文艺演出、文艺辅导培训、陈列展览、非遗展示、演出排练、阅读服务、数字文化服务、广播电视节目收听收看、电影放映、法治宣传、体育健身、科普、旅游咨询等基本公共文化服务", .require⟩
theorem cases_70b7445c1a91_22 : Cases norm_70b7445c1a91_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　公共文化设施管理单位应当建立服务信息公示制度，通过其服务场所、网站、公众号等途径向社会公示服务内容、服务规范、开放时间、免费服务项目、收费服务项目及标准等信息。 -/
def norm_70b7445c1a91_25 : Norm := ⟨"公共文化设施管理单位", "建立服务信息公示制度，通过其服务场所、网站、公众号等途径向社会公示服务内容、服务规范、开放时间、免费服务项目、收费服务项目及标准等信息", .require⟩
theorem cases_70b7445c1a91_25 : Cases norm_70b7445c1a91_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　各级人民政府及其有关部门应当鼓励和支持开发、推广适合未成年人、老年人、残疾人参与的公共文化产品、文化活动和其他相关服务。 -/
def norm_70b7445c1a91_30 : Norm := ⟨"各级人民政府及其有关部门", "鼓励和支持开发、推广适合未成年人、老年人、残疾人参与的公共文化产品、文化活动和其他相关服务", .require⟩
theorem cases_70b7445c1a91_30 : Cases norm_70b7445c1a91_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　公益性文化单位及其他参与提供公共文化服务的单位应当提高知识产权保护意识，健全知识产权管理制度，依法保护公共文化服务创新成果。 -/
def norm_70b7445c1a91_33 : Norm := ⟨"公益性文化单位及其他参与提供公共文化服务的单位", "提高知识产权保护意识，健全知识产权管理制度，依法保护公共文化服务创新成果", .require⟩
theorem cases_70b7445c1a91_33 : Cases norm_70b7445c1a91_33 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　文化和旅游部门应当建立健全公共文化志愿服务体系，完善公共文化志愿服务的组织、保障、培训、激励等机制。 -/
def norm_70b7445c1a91_55 : Norm := ⟨"文化和旅游部门", "建立健全公共文化志愿服务体系，完善公共文化志愿服务的组织、保障、培训、激励等机制", .require⟩
theorem cases_70b7445c1a91_55 : Cases norm_70b7445c1a91_55 .aligned .opposed := obligation _ _

/- 原文节选　第五十八条　各级人民政府应当按照公共文化设施的功能、任务和服务人口规模，合理设置公共文化服务岗位，配备相应专业人员。 -/
def norm_70b7445c1a91_58 : Norm := ⟨"各级人民政府", "按照公共文化设施的功能、任务和服务人口规模，合理设置公共文化服务岗位，配备相应专业人员", .require⟩
theorem cases_70b7445c1a91_58 : Cases norm_70b7445c1a91_58 .aligned .opposed := obligation _ _

/- 原文节选　第五十九条　市人力资源社会保障部门应当根据公共文化事业发展需要，合理配置公益性文化单位的专业技术岗位。 -/
def norm_70b7445c1a91_59 : Norm := ⟨"市人力资源社会保障部门", "根据公共文化事业发展需要，合理配置公益性文化单位的专业技术岗位", .require⟩
theorem cases_70b7445c1a91_59 : Cases norm_70b7445c1a91_59 .aligned .opposed := obligation _ _

/- 原文节选　第六十二条　各级人民政府应当加强对公共文化服务工作的监督检查，建立公共文化设施使用效能和公共文化服务工作考核评价制度。 -/
def norm_70b7445c1a91_62 : Norm := ⟨"各级人民政府", "加强对公共文化服务工作的监督检查，建立公共文化设施使用效能和公共文化服务工作考核评价制度", .require⟩
theorem cases_70b7445c1a91_62 : Cases norm_70b7445c1a91_62 .aligned .opposed := obligation _ _

/- 《北京市公园条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee51e95a06ef
-/
/- 原文节选　第四条　本市各级人民政府应当将公园事业纳入国民经济和社会发展计划，保证公益性公园建设和管理所必需的经费，保障公园事业发展的需要。 -/
def norm_ddf273c16e37_4 : Norm := ⟨"本市各级人民政府", "将公园事业纳入国民经济和社会发展计划，保证公益性公园建设和管理所必需的经费，保障公园事业发展的需要", .require⟩
theorem cases_ddf273c16e37_4 : Cases norm_ddf273c16e37_4 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市园林绿化部门应当会同市人民政府有关部门依据北京城市总体规划和绿地系统规划编制公园事业发展规划及实施计划，报市人民政府批准后实施。 -/
def norm_ddf273c16e37_9 : Norm := ⟨"市园林绿化部门", "会同市人民政府有关部门依据北京城市总体规划和绿地系统规划编制公园事业发展规划及实施计划，报市人民政府批准后实施", .require⟩
theorem cases_ddf273c16e37_9 : Cases norm_ddf273c16e37_9 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　各级人民政府应当制定积极的政策和措施，促进公园事业的发展。 -/
def norm_ddf273c16e37_14 : Norm := ⟨"各级人民政府", "制定积极的政策和措施，促进公园事业的发展", .require⟩
theorem cases_ddf273c16e37_14 : Cases norm_ddf273c16e37_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　各级人民政府应当支持公园事业的科学技术研究工作，鼓励科学技术和先进管理经验的推广运用，并按照保护生物多样性的原则和保护文化、自然遗产的要求，加强对公园文化、自然资源的有效保护和科学利用。 -/
def norm_ddf273c16e37_15 : Norm := ⟨"各级人民政府", "支持公园事业的科学技术研究工作，鼓励科学技术和先进管理经验的推广运用，并按照保护生物多样性的原则和保护文化、自然遗产的要求，加强对公园文化、自然资源的有效保护和科学利用", .require⟩
theorem cases_ddf273c16e37_15 : Cases norm_ddf273c16e37_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　市园林绿化部门应当会同市规划自然资源、文物部门依法对历史名园划定保护范围和建设控制地带，并报市人民政府批准。 -/
def norm_ddf273c16e37_28 : Norm := ⟨"市园林绿化部门", "会同市规划自然资源、文物部门依法对历史名园划定保护范围和建设控制地带，并报市人民政府批准", .require⟩
theorem cases_ddf273c16e37_28 : Cases norm_ddf273c16e37_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　公园的服务人员必须经过培训，并且佩带标志，遵守服务规范。 -/
def norm_ddf273c16e37_39 : Norm := ⟨"公园的服务人员", "经过培训，并且佩带标志，遵守服务规范", .require⟩
theorem cases_ddf273c16e37_39 : Cases norm_ddf273c16e37_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　公园管理机构应当按照公园设计规定的游人容量接待游人。 -/
def norm_ddf273c16e37_48 : Norm := ⟨"公园管理机构", "按照公园设计规定的游人容量接待游人", .require⟩
theorem cases_ddf273c16e37_48 : Cases norm_ddf273c16e37_48 .aligned .opposed := obligation _ _

/- 《北京市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875b92d339b
-/
/- 原文节选　第十八条　公路养护作业单位应当按照批准的工期、时段进行养护大修、中修工程作业。 -/
def norm_45c91a7b44e6_18 : Norm := ⟨"公路养护作业单位", "按照批准的工期、时段进行养护大修、中修工程作业", .require⟩
theorem cases_45c91a7b44e6_18 : Cases norm_45c91a7b44e6_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市公路管理机构应当制定公路养护技术规范和管理考核标准，加强对公路养护作业单位的指导，定期对公路养护作业单位进行检查。 -/
def norm_45c91a7b44e6_20 : Norm := ⟨"市公路管理机构", "制定公路养护技术规范和管理考核标准，加强对公路养护作业单位的指导，定期对公路养护作业单位进行检查", .require⟩
theorem cases_45c91a7b44e6_20 : Cases norm_45c91a7b44e6_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　公路养路费征稽机构应当与公安交通管理部门建立机动车登记信息共享机制。 -/
def norm_45c91a7b44e6_24 : Norm := ⟨"公路养路费征稽机构", "与公安交通管理部门建立机动车登记信息共享机制", .require⟩
theorem cases_45c91a7b44e6_24 : Cases norm_45c91a7b44e6_24 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　收费公路经营管理者应当提高科技服务水平，推行联网收费和不停车收费。 -/
def norm_45c91a7b44e6_43 : Norm := ⟨"收费公路经营管理者", "提高科技服务水平，推行联网收费和不停车收费", .require⟩
theorem cases_45c91a7b44e6_43 : Cases norm_45c91a7b44e6_43 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　市公路管理机构及其派出机构应当定期组织公路建设、养护和经营管理单位进行公路应急预案演练。 -/
def norm_45c91a7b44e6_55 : Norm := ⟨"市公路管理机构及其派出机构", "定期组织公路建设、养护和经营管理单位进行公路应急预案演练", .require⟩
theorem cases_45c91a7b44e6_55 : Cases norm_45c91a7b44e6_55 .aligned .opposed := obligation _ _

/- 《北京市养犬管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f5b084fc1
-/
/- 原文节选　第二十五条　公安机关应当建立养犬违法记录档案，对多次被举报或者处罚的养犬人进行重点管理。 -/
def norm_c6ae6edc5ea8_25 : Norm := ⟨"公安机关", "建立养犬违法记录档案，对多次被举报或者处罚的养犬人进行重点管理", .require⟩
theorem cases_c6ae6edc5ea8_25 : Cases norm_c6ae6edc5ea8_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　市人民政府和有关行政部门应当制定实施本规定的配套规章和规范性文件。 -/
def norm_c6ae6edc5ea8_34 : Norm := ⟨"市人民政府和有关行政部门", "制定实施本规定的配套规章和规范性文件", .require⟩
theorem cases_c6ae6edc5ea8_34 : Cases norm_c6ae6edc5ea8_34 .aligned .opposed := obligation _ _

/- 《北京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9de668027e6e
-/
/- 原文节选　第十七条　市民政部门应当会同市规划和自然资源等部门根据区域老年人口结构分布、养老服务需求和养老服务网络建设要求等因素，按照便民就近、均衡布局的原则编制养老服务专项规划，经市人民政府批准后实施。 -/
def norm_a5d1e412c3da_17 : Norm := ⟨"市民政部门", "会同市规划和自然资源等部门根据区域老年人口结构分布、养老服务需求和养老服务网络建设要求等因素，按照便民就近、均衡布局的原则编制养老服务专项规划，经市人民政府批准后实施", .require⟩
theorem cases_a5d1e412c3da_17 : Cases norm_a5d1e412c3da_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　民政部门应当建立特殊困难老年人探访关爱制度，及时了解其居家生活情况，并根据实际需要提供相应的服务和帮助，防范和化解安全风险。 -/
def norm_a5d1e412c3da_29 : Norm := ⟨"民政部门", "建立特殊困难老年人探访关爱制度，及时了解其居家生活情况，并根据实际需要提供相应的服务和帮助，防范和化解安全风险", .require⟩
theorem cases_a5d1e412c3da_29 : Cases norm_a5d1e412c3da_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　普惠性养老机构应当面向全体老年人开放并执行本市规定的运营规范、服务标准，在基本服务收费参考区间内收取费用。 -/
def norm_a5d1e412c3da_34 : Norm := ⟨"普惠性养老机构", "面向全体老年人开放并执行本市规定的运营规范、服务标准，在基本服务收费参考区间内收取费用", .require⟩
theorem cases_a5d1e412c3da_34 : Cases norm_a5d1e412c3da_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　本市新建养老机构应当提高护理型床位比例。 -/
def norm_a5d1e412c3da_36 : Norm := ⟨"本市新建养老机构", "提高护理型床位比例", .require⟩
theorem cases_a5d1e412c3da_36 : Cases norm_a5d1e412c3da_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　养老机构应当建立入院评估制度，对老年人身心状况进行评估，制定分级照护服务计划并根据老年人身体状况进行动态调整。 -/
def norm_a5d1e412c3da_37 : Norm := ⟨"养老机构", "建立入院评估制度，对老年人身心状况进行评估，制定分级照护服务计划并根据老年人身体状况进行动态调整", .require⟩
theorem cases_a5d1e412c3da_37 : Cases norm_a5d1e412c3da_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　养老机构应当履行安全生产主体责任，建立健全消防、安全值守、设施设备、食品药品等安全管理制度，确定安全管理人员，配备应急处置力量，开展日间和夜间安全检查，及时消除安全隐患。 -/
def norm_a5d1e412c3da_38 : Norm := ⟨"养老机构", "履行安全生产主体责任，建立健全消防、安全值守、设施设备、食品药品等安全管理制度，确定安全管理人员，配备应急处置力量，开展日间和夜间安全检查，及时消除安全隐患", .require⟩
theorem cases_a5d1e412c3da_38 : Cases norm_a5d1e412c3da_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　市卫生健康部门应当会同市医疗保障等部门根据国家有关规定，制定面向老年人提供上门医疗健康服务的服务清单、服务标准、收费标准，建立健全家庭病床政策措施，加强质量控制和风险防控，完善考核激励机制，支持各类医疗卫生机构为失能老年人提供上门诊疗、家庭病床等医疗健康服务。 -/
def norm_a5d1e412c3da_46 : Norm := ⟨"市卫生健康部门", "会同市医疗保障等部门根据国家有关规定，制定面向老年人提供上门医疗健康服务的服务清单、服务标准、收费标准，建立健全家庭病床政策措施，加强质量控制和风险防控，完善考核激励机制，支持各类医疗卫生机构为失能老年人提供上门诊疗、家庭病床等医疗健康服务", .require⟩
theorem cases_a5d1e412c3da_46 : Cases norm_a5d1e412c3da_46 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　民政部门应当整合各级各类养老服务资源，建设全市统一的综合养老服务信息平台并加强宣传推广，为老年人及其家庭、养老服务市场主体等提供政策咨询、信息查询、事务办理等服务。 -/
def norm_a5d1e412c3da_50 : Norm := ⟨"民政部门", "整合各级各类养老服务资源，建设全市统一的综合养老服务信息平台并加强宣传推广，为老年人及其家庭、养老服务市场主体等提供政策咨询、信息查询、事务办理等服务", .require⟩
theorem cases_a5d1e412c3da_50 : Cases norm_a5d1e412c3da_50 .aligned .opposed := obligation _ _

/- 原文节选　第六十一条　市医疗保障部门应当根据国家和本市有关规定，加强长期护理保险护理服务机构定点管理，监督其按照规范和标准为老年人提供长期护理服务。 -/
def norm_a5d1e412c3da_61 : Norm := ⟨"市医疗保障部门", "根据国家和本市有关规定，加强长期护理保险护理服务机构定点管理，监督其按照规范和标准为老年人提供长期护理服务", .require⟩
theorem cases_a5d1e412c3da_61 : Cases norm_a5d1e412c3da_61 .aligned .opposed := obligation _ _

/- 原文节选　第六十三条　民政部门应当依法健全养老机构、养老服务中心、养老服务站等级评定制度，定期对其设施设备、人员配备、管理水平、服务质量、安全风险等进行综合评定。 -/
def norm_a5d1e412c3da_63 : Norm := ⟨"民政部门", "依法健全养老机构、养老服务中心、养老服务站等级评定制度，定期对其设施设备、人员配备、管理水平、服务质量、安全风险等进行综合评定", .require⟩
theorem cases_a5d1e412c3da_63 : Cases norm_a5d1e412c3da_63 .aligned .opposed := obligation _ _

/- 原文节选　第六十六条　养老服务有关行业协会应当强化行业自律，加强养老服务理论研究、人才培养、专业交流、资源共享，促进养老服务规范发展。 -/
def norm_a5d1e412c3da_66 : Norm := ⟨"养老服务有关行业协会", "强化行业自律，加强养老服务理论研究、人才培养、专业交流、资源共享，促进养老服务规范发展", .require⟩
theorem cases_a5d1e412c3da_66 : Cases norm_a5d1e412c3da_66 .aligned .opposed := obligation _ _

/- 《北京市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978c3c8653433b
-/
/- 原文节选　第三条　市和区人民政府应当加强对农业机械化工作的领导，将推进农业机械化纳入国民经济和社会发展规划，确定农业机械化发展目标，加大政策扶持和资金投入，充分发挥市场机制的作用，按照因地制宜、经济有效、保障安全、保护环境的原则，促进农业机械化的发展。 -/
def norm_7a1870422274_3 : Norm := ⟨"市和区人民政府", "加强对农业机械化工作的领导，将推进农业机械化纳入国民经济和社会发展规划，确定农业机械化发展目标，加大政策扶持和资金投入，充分发挥市场机制的作用，按照因地制宜、经济有效、保障安全、保护环境的原则，促进农业机械化的发展", .require⟩
theorem cases_7a1870422274_3 : Cases norm_7a1870422274_3 .aligned .opposed := obligation _ _

/- 原文节选　第六条　市人民政府及其有关部门应当组织科研机构、院校和企业，开展基础性、关键性、公益性的农业机械化技术攻关，支持开发节能减排、低碳和适应都市型现代农业发展的农业机械化新技术、新产品、新工艺。 -/
def norm_7a1870422274_6 : Norm := ⟨"市人民政府及其有关部门", "组织科研机构、院校和企业，开展基础性、关键性、公益性的农业机械化技术攻关，支持开发节能减排、低碳和适应都市型现代农业发展的农业机械化新技术、新产品、新工艺", .require⟩
theorem cases_7a1870422274_6 : Cases norm_7a1870422274_6 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市农业机械化主管部门所属的农业机械试验鉴定机构应当提供农业机械推广鉴定服务，按照国家规定受理农业机械生产者或者销售者提出的推广鉴定申请，对其定型生产或者销售的农业机械产品进行适用性、安全性、可靠性检测，如实出具试验鉴定报告。 -/
def norm_7a1870422274_10 : Norm := ⟨"市农业机械化主管部门所属的农业机械试验鉴定机构", "提供农业机械推广鉴定服务，按照国家规定受理农业机械生产者或者销售者提出的推广鉴定申请，对其定型生产或者销售的农业机械产品进行适用性、安全性、可靠性检测，如实出具试验鉴定报告", .require⟩
theorem cases_7a1870422274_10 : Cases norm_7a1870422274_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市和区农业机械化主管部门应当组织制定农业机械化推广计划。 -/
def norm_7a1870422274_11 : Norm := ⟨"市和区农业机械化主管部门", "组织制定农业机械化推广计划", .require⟩
theorem cases_7a1870422274_11 : Cases norm_7a1870422274_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市和区人民政府应当通过建立农业机械化示范基地，加快农业机械化新技术、新产品的引进和试验，为农民和农业生产经营组织使用先进适用的农业机械提供示范服务。 -/
def norm_7a1870422274_12 : Norm := ⟨"市和区人民政府", "通过建立农业机械化示范基地，加快农业机械化新技术、新产品的引进和试验，为农民和农业生产经营组织使用先进适用的农业机械提供示范服务", .require⟩
theorem cases_7a1870422274_12 : Cases norm_7a1870422274_12 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市场监督管理部门应当依法组织对农业机械产品质量的监督抽查，加强对农业机械产品市场的监督管理工作。 -/
def norm_7a1870422274_15 : Norm := ⟨"市场监督管理部门", "依法组织对农业机械产品质量的监督抽查，加强对农业机械产品市场的监督管理工作", .require⟩
theorem cases_7a1870422274_15 : Cases norm_7a1870422274_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市和区人民政府应当采取措施，鼓励和扶持多种形式的农业机械服务组织的发展，推进农业机械化信息网络建设，完善农业机械化服务体系。 -/
def norm_7a1870422274_21 : Norm := ⟨"市和区人民政府", "采取措施，鼓励和扶持多种形式的农业机械服务组织的发展，推进农业机械化信息网络建设，完善农业机械化服务体系", .require⟩
theorem cases_7a1870422274_21 : Cases norm_7a1870422274_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　市农业机械化主管部门应当建立全市统一的农业机械化信息服务平台，健全信息搜集、发布制度，为单位和个人购买、使用、租赁、流转、维修农业机械和跨行政区域作业提供信息服务。 -/
def norm_7a1870422274_23 : Norm := ⟨"市农业机械化主管部门", "建立全市统一的农业机械化信息服务平台，健全信息搜集、发布制度，为单位和个人购买、使用、租赁、流转、维修农业机械和跨行政区域作业提供信息服务", .require⟩
theorem cases_7a1870422274_23 : Cases norm_7a1870422274_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市和区农业机械化主管部门应当为农业机械跨行政区域作业做好服务工作，提供作业信息，维护作业秩序，依法实施安全监督管理。 -/
def norm_7a1870422274_24 : Norm := ⟨"市和区农业机械化主管部门", "为农业机械跨行政区域作业做好服务工作，提供作业信息，维护作业秩序，依法实施安全监督管理", .require⟩
theorem cases_7a1870422274_24 : Cases norm_7a1870422274_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市和区农业机械化主管部门应当组织农业机械技术推广机构和农业机械化学校，结合本地区农业生产实际，开展农业机械推广和科普宣传活动，做好农业机械化从业人员的培训和继续教育工作，提高农民对先进生产工具及技术的接受能力和安全操作水平。 -/
def norm_7a1870422274_25 : Norm := ⟨"市和区农业机械化主管部门", "组织农业机械技术推广机构和农业机械化学校，结合本地区农业生产实际，开展农业机械推广和科普宣传活动，做好农业机械化从业人员的培训和继续教育工作，提高农民对先进生产工具及技术的接受能力和安全操作水平", .require⟩
theorem cases_7a1870422274_25 : Cases norm_7a1870422274_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　市和区农业机械化主管部门应当组织有关部门和燃油供应单位采取措施，对季节性农业机械生产作业用燃油优先予以保障。 -/
def norm_7a1870422274_31 : Norm := ⟨"市和区农业机械化主管部门", "组织有关部门和燃油供应单位采取措施，对季节性农业机械生产作业用燃油优先予以保障", .require⟩
theorem cases_7a1870422274_31 : Cases norm_7a1870422274_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　政策性金融机构应当采取多种形式为农民和农业机械作业服务组织购买先进适用的农业机械提供信贷服务，扩大购置农业机械信贷规模，加大扶持力度。 -/
def norm_7a1870422274_32 : Norm := ⟨"政策性金融机构", "采取多种形式为农民和农业机械作业服务组织购买先进适用的农业机械提供信贷服务，扩大购置农业机械信贷规模，加大扶持力度", .require⟩
theorem cases_7a1870422274_32 : Cases norm_7a1870422274_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　本市各级人民政府应当采取措施，加强农村机耕道路和农业机械存放场库等农业机械化基础设施建设和维护，改善农业机械作业、通行条件。 -/
def norm_7a1870422274_34 : Norm := ⟨"本市各级人民政府", "采取措施，加强农村机耕道路和农业机械存放场库等农业机械化基础设施建设和维护，改善农业机械作业、通行条件", .require⟩
theorem cases_7a1870422274_34 : Cases norm_7a1870422274_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　市和区农业机械化主管部门应当加强农业机械维修服务体系建设，扶持社会力量及农业机械生产企业兴办农业机械维修服务站点，为农业机械的维修、保养提供便利。 -/
def norm_7a1870422274_35 : Norm := ⟨"市和区农业机械化主管部门", "加强农业机械维修服务体系建设，扶持社会力量及农业机械生产企业兴办农业机械维修服务站点，为农业机械的维修、保养提供便利", .require⟩
theorem cases_7a1870422274_35 : Cases norm_7a1870422274_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　农业生产经营组织应当制定农业机械安全管理制度，定期对农业机械进行必要的安全检查，排除安全事故隐患，并对农业机械操作人员及相关人员进行农业机械安全知识教育和操作培训，提高其安全意识和安全操作技能。 -/
def norm_7a1870422274_39 : Norm := ⟨"农业生产经营组织", "制定农业机械安全管理制度，定期对农业机械进行必要的安全检查，排除安全事故隐患，并对农业机械操作人员及相关人员进行农业机械安全知识教育和操作培训，提高其安全意识和安全操作技能", .require⟩
theorem cases_7a1870422274_39 : Cases norm_7a1870422274_39 .aligned .opposed := obligation _ _

/- 《北京市农村股份合作企业暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7fe3416f7
-/
/- 原文节选　第九条　农村股份合作企业必须遵守国家法律、法规，接受政府依法进行的管理和监督。 -/
def norm_60370634f57d_9 : Norm := ⟨"农村股份合作企业", "遵守国家法律、法规，接受政府依法进行的管理和监督", .require⟩
theorem cases_60370634f57d_9 : Cases norm_60370634f57d_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　设立农村股份合作企业必须坚持自愿原则。 -/
def norm_60370634f57d_11 : Norm := ⟨"设立农村股份合作企业", "坚持自愿原则", .require⟩
theorem cases_60370634f57d_11 : Cases norm_60370634f57d_11 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　企业应当制定章程。 -/
def norm_60370634f57d_18 : Norm := ⟨"企业", "制定章程", .require⟩
theorem cases_60370634f57d_18 : Cases norm_60370634f57d_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　企业应当设置集体股、职工个人股。 -/
def norm_60370634f57d_20 : Norm := ⟨"企业", "设置集体股、职工个人股", .require⟩
theorem cases_60370634f57d_20 : Cases norm_60370634f57d_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　企业应当在登记注册后签发股权证书，作为合作股东享受权利和承担义务的书面凭证。 -/
def norm_60370634f57d_26 : Norm := ⟨"企业", "在登记注册后签发股权证书，作为合作股东享受权利和承担义务的书面凭证", .require⟩
theorem cases_60370634f57d_26 : Cases norm_60370634f57d_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　企业应当置备合作股东名册。 -/
def norm_60370634f57d_27 : Norm := ⟨"企业", "置备合作股东名册", .require⟩
theorem cases_60370634f57d_27 : Cases norm_60370634f57d_27 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　企业应当依照法律、法规和国家有关部门的规定，建立财务、会计制度，定期向合作股东公布账目。 -/
def norm_60370634f57d_40 : Norm := ⟨"企业", "依照法律、法规和国家有关部门的规定，建立财务、会计制度，定期向合作股东公布账目", .require⟩
theorem cases_60370634f57d_40 : Cases norm_60370634f57d_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　企业应当建立内部审计制度，加强对企业财务及其他经济活动的审计监督。 -/
def norm_60370634f57d_46 : Norm := ⟨"企业", "建立内部审计制度，加强对企业财务及其他经济活动的审计监督", .require⟩
theorem cases_60370634f57d_46 : Cases norm_60370634f57d_46 .aligned .opposed := obligation _ _

/- 《北京市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d53a22bb4
-/
/- 原文节选　第五条　市交通行政主管部门应当根据北京城市总体规划的要求，编制本市出租汽车发展规划和年度发展计划，并报市人民政府批准后实施。 -/
def norm_c78ade3f8e20_5 : Norm := ⟨"市交通行政主管部门", "根据北京城市总体规划的要求，编制本市出租汽车发展规划和年度发展计划，并报市人民政府批准后实施", .require⟩
theorem cases_c78ade3f8e20_5 : Cases norm_c78ade3f8e20_5 .aligned .opposed := obligation _ _

/- 《北京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15bb71a75ea0
-/
/- 原文节选　第十二条　市人民代表大会常务委员会应当编制立法规划和年度立法计划，根据需要编制专项立法计划。 -/
def norm_8d2ac0144783_12 : Norm := ⟨"市人民代表大会常务委员会", "编制立法规划和年度立法计划，根据需要编制专项立法计划", .require⟩
theorem cases_8d2ac0144783_12 : Cases norm_8d2ac0144783_12 .aligned .opposed := obligation _ _

/- 原文节选　第六十八条　市人民代表大会常务委员会应当健全法规清理工作制度，建立法规清理工作的组织协调机制。 -/
def norm_8d2ac0144783_68 : Norm := ⟨"市人民代表大会常务委员会", "健全法规清理工作制度，建立法规清理工作的组织协调机制", .require⟩
theorem cases_8d2ac0144783_68 : Cases norm_8d2ac0144783_68 .aligned .opposed := obligation _ _

/- 原文节选　第七十四条　市人民代表大会常务委员会应当按照政治坚定、服务人民、尊崇法治、发扬民主、勤勉尽责的要求，加强立法工作队伍建设，组织培训立法人员，推进立法人才队伍的专业化。 -/
def norm_8d2ac0144783_74 : Norm := ⟨"市人民代表大会常务委员会", "按照政治坚定、服务人民、尊崇法治、发扬民主、勤勉尽责的要求，加强立法工作队伍建设，组织培训立法人员，推进立法人才队伍的专业化", .require⟩
theorem cases_8d2ac0144783_74 : Cases norm_8d2ac0144783_74 .aligned .opposed := obligation _ _

/- 《北京市区、乡、民族乡、镇人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818179f5d3e70179f9fcb7be0301
-/
/- 原文节选　第四十四条　选举委员会应当向选民介绍代表候选人的情况。 -/
def norm_ca5e1d356da0_44 : Norm := ⟨"选举委员会", "向选民介绍代表候选人的情况", .require⟩
theorem cases_ca5e1d356da0_44 : Cases norm_ca5e1d356da0_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　选举委员会应当根据各选区选民分布情况，按照方便选民投票的原则设立一个或者几个投票站，进行选举。 -/
def norm_ca5e1d356da0_48 : Norm := ⟨"选举委员会", "根据各选区选民分布情况，按照方便选民投票的原则设立一个或者几个投票站，进行选举", .require⟩
theorem cases_ca5e1d356da0_48 : Cases norm_ca5e1d356da0_48 .aligned .opposed := obligation _ _

/- 原文节选　第六十三条　补选机构应当在投票选举日的五日以前，公布代表候选人名单及代表候选人的基本情况。 -/
def norm_ca5e1d356da0_63 : Norm := ⟨"补选机构", "在投票选举日的五日以前，公布代表候选人名单及代表候选人的基本情况", .require⟩
theorem cases_ca5e1d356da0_63 : Cases norm_ca5e1d356da0_63 .aligned .opposed := obligation _ _

/- 《北京市医院安全秩序管理规定》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172e54ed30719cc
-/
/- 原文节选　第十二条　公安机关应当对可能引发治安或者刑事案件的医疗纠纷和其他涉医安全隐患提前介入，开展预防处置，对当事人进行法制宣教，警示行为后果。 -/
def norm_407049c81aa3_12 : Norm := ⟨"公安机关", "对可能引发治安或者刑事案件的医疗纠纷和其他涉医安全隐患提前介入，开展预防处置，对当事人进行法制宣教，警示行为后果", .require⟩
theorem cases_407049c81aa3_12 : Cases norm_407049c81aa3_12 .aligned .opposed := obligation _ _

/- 《北京市单用途预付卡管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd099f3b530e
-/
/- 原文节选　第七条　行业主管部门及其他相关部门应当加强有关法律法规的宣传，运用政策解读、案例剖析和风险分析等多种方式，向消费者、经营者宣传注意事项，提示预付卡兑付风险，依法为消费者维护合法权益行为提供支持、帮助和便利。 -/
def norm_490acade2619_7 : Norm := ⟨"行业主管部门及其他相关部门", "加强有关法律法规的宣传，运用政策解读、案例剖析和风险分析等多种方式，向消费者、经营者宣传注意事项，提示预付卡兑付风险，依法为消费者维护合法权益行为提供支持、帮助和便利", .require⟩
theorem cases_490acade2619_7 : Cases norm_490acade2619_7 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　行业主管部门和执法部门应当依法将经营者的行政处罚等信息，共享到本市公共信用信息服务平台，并向社会公布。 -/
def norm_490acade2619_34 : Norm := ⟨"行业主管部门和执法部门", "依法将经营者的行政处罚等信息，共享到本市公共信用信息服务平台，并向社会公布", .require⟩
theorem cases_490acade2619_34 : Cases norm_490acade2619_34 .aligned .opposed := obligation _ _

/- 《北京市危险废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e55ed1d51955
-/
/- 原文节选　第七条　市生态环境主管部门应当建立本市危险废物管理信息系统。 -/
def norm_e7a45bffd17e_7 : Norm := ⟨"市生态环境主管部门", "建立本市危险废物管理信息系统", .require⟩
theorem cases_e7a45bffd17e_7 : Cases norm_e7a45bffd17e_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　各级人民政府应当加强危险废物污染环境防治宣传和普及工作，鼓励基层群众性自治组织、社会组织、环境保护志愿者开展危险废物污染环境防治法律法规和知识的宣传。 -/
def norm_e7a45bffd17e_10 : Norm := ⟨"各级人民政府", "加强危险废物污染环境防治宣传和普及工作，鼓励基层群众性自治组织、社会组织、环境保护志愿者开展危险废物污染环境防治法律法规和知识的宣传", .require⟩
theorem cases_e7a45bffd17e_10 : Cases norm_e7a45bffd17e_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　企业事业单位和其他生产经营者应当合理选择原料、能源和工艺、设备，减少有毒、有害原料的使用，提高资源利用效率，减少危险废物的产生量。 -/
def norm_e7a45bffd17e_12 : Norm := ⟨"企业事业单位和其他生产经营者", "合理选择原料、能源和工艺、设备，减少有毒、有害原料的使用，提高资源利用效率，减少危险废物的产生量", .require⟩
theorem cases_e7a45bffd17e_12 : Cases norm_e7a45bffd17e_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　工业园区建设单位应当根据全市危险废物处置设施、场所建设实施规划和园区建设规划，配套建设危险废物贮存、转运、处置设施、场所。 -/
def norm_e7a45bffd17e_23 : Norm := ⟨"工业园区建设单位", "根据全市危险废物处置设施、场所建设实施规划和园区建设规划，配套建设危险废物贮存、转运、处置设施、场所", .require⟩
theorem cases_e7a45bffd17e_23 : Cases norm_e7a45bffd17e_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　区人民政府应当根据全市危险废物处置设施、场所建设实施规划和设施建设、运行的资金支持政策，通过招投标、购买服务等方式，委托具备专业资质的单位，统筹安排收集、运输本行政区域内规模较小、分布分散或者交通不便的医疗卫生机构产生的医疗废物。 -/
def norm_e7a45bffd17e_26 : Norm := ⟨"区人民政府", "根据全市危险废物处置设施、场所建设实施规划和设施建设、运行的资金支持政策，通过招投标、购买服务等方式，委托具备专业资质的单位，统筹安排收集、运输本行政区域内规模较小、分布分散或者交通不便的医疗卫生机构产生的医疗废物", .require⟩
theorem cases_e7a45bffd17e_26 : Cases norm_e7a45bffd17e_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　单位和个人应当将日常生活中产生的废弃电池、废弃化学药品、废弃荧光灯管等有害垃圾投放至有害垃圾收集容器。 -/
def norm_e7a45bffd17e_34 : Norm := ⟨"单位和个人", "将日常生活中产生的废弃电池、废弃化学药品、废弃荧光灯管等有害垃圾投放至有害垃圾收集容器", .require⟩
theorem cases_e7a45bffd17e_34 : Cases norm_e7a45bffd17e_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　区人民政府应当充分利用现有生活垃圾收运体系，收集、贮存、运输、利用、处置有害垃圾，结合辖区实际合理设置有害垃圾集中暂存点。 -/
def norm_e7a45bffd17e_35 : Norm := ⟨"区人民政府", "充分利用现有生活垃圾收运体系，收集、贮存、运输、利用、处置有害垃圾，结合辖区实际合理设置有害垃圾集中暂存点", .require⟩
theorem cases_e7a45bffd17e_35 : Cases norm_e7a45bffd17e_35 .aligned .opposed := obligation _ _

/- 《北京市古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee4e64d706bf
-/
/- 原文节选　第五条　园林绿化部门应当对管护古树名木成绩显著的单位或者个人给予表彰和奖励。 -/
def norm_f821c3e47422_5 : Norm := ⟨"园林绿化部门", "对管护古树名木成绩显著的单位或者个人给予表彰和奖励", .require⟩
theorem cases_f821c3e47422_5 : Cases norm_f821c3e47422_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　园林绿化部门应当加强对古树名木保护的科学研究，推广应用科学研究成果，普及保护知识，提高保护和管理水平。 -/
def norm_f821c3e47422_7 : Norm := ⟨"园林绿化部门", "加强对古树名木保护的科学研究，推广应用科学研究成果，普及保护知识，提高保护和管理水平", .require⟩
theorem cases_f821c3e47422_7 : Cases norm_f821c3e47422_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　园林绿化部门应当对本行政区域内的古树名木进行调查登记、鉴定分级、建立档案、设立标志、制定保护措施、确定管护责任者。 -/
def norm_f821c3e47422_8 : Norm := ⟨"园林绿化部门", "对本行政区域内的古树名木进行调查登记、鉴定分级、建立档案、设立标志、制定保护措施、确定管护责任者", .require⟩
theorem cases_f821c3e47422_8 : Cases norm_f821c3e47422_8 .aligned .opposed := obligation _ _

/- 《北京市可再生能源开发利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965610cc093f7d
-/
/- 原文节选　第十四条　市城市管理部门应当会同发展改革、规划和自然资源等部门完善政策措施，支持新型电力系统建设，改善电网网架结构，发展分布式智能电网，提高接纳、输送和消费可再生能源电力的能力。 -/
def norm_b70f2588d1a3_14 : Norm := ⟨"市城市管理部门", "会同发展改革、规划和自然资源等部门完善政策措施，支持新型电力系统建设，改善电网网架结构，发展分布式智能电网，提高接纳、输送和消费可再生能源电力的能力", .require⟩
theorem cases_b70f2588d1a3_14 : Cases norm_b70f2588d1a3_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　发展改革部门应当会同规划和自然资源、经济和信息化、住房城乡建设、城市管理、交通、农业农村等部门完善政策措施，推动在工业、建筑、交通等重点行业领域和城市更新、乡村建设、能源系统改造、产业园区建设等方面开发利用可再生能源，支持建设以可再生能源为主、多能互补的综合能源项目。 -/
def norm_b70f2588d1a3_22 : Norm := ⟨"发展改革部门", "会同规划和自然资源、经济和信息化、住房城乡建设、城市管理、交通、农业农村等部门完善政策措施，推动在工业、建筑、交通等重点行业领域和城市更新、乡村建设、能源系统改造、产业园区建设等方面开发利用可再生能源，支持建设以可再生能源为主、多能互补的综合能源项目", .require⟩
theorem cases_b70f2588d1a3_22 : Cases norm_b70f2588d1a3_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　政府有关部门应当对建设项目立项、设计、施工、监理、维护管理等环节落实可再生能源开发利用要求的情况进行监督检查和监测评估，具体办法由市发展改革部门会同规划和自然资源、住房城乡建设、城市管理等部门制定。 -/
def norm_b70f2588d1a3_26 : Norm := ⟨"政府有关部门", "对建设项目立项、设计、施工、监理、维护管理等环节落实可再生能源开发利用要求的情况进行监督检查和监测评估，具体办法由市发展改革部门会同规划和自然资源、住房城乡建设、城市管理等部门制定", .require⟩
theorem cases_b70f2588d1a3_26 : Cases norm_b70f2588d1a3_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　发展改革部门应当组织编制可再生能源开发利用指南，面向企业事业单位、村民委员会、居民委员会及其他组织和个人开展培训，普及有关知识，推广典型应用案例。 -/
def norm_b70f2588d1a3_30 : Norm := ⟨"发展改革部门", "组织编制可再生能源开发利用指南，面向企业事业单位、村民委员会、居民委员会及其他组织和个人开展培训，普及有关知识，推广典型应用案例", .require⟩
theorem cases_b70f2588d1a3_30 : Cases norm_b70f2588d1a3_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　市发展改革部门应当组织推广可再生能源开发利用相关国家标准、行业标准，并根据需要组织制定和修订地方标准，完善标准体系。 -/
def norm_b70f2588d1a3_33 : Norm := ⟨"市发展改革部门", "组织推广可再生能源开发利用相关国家标准、行业标准，并根据需要组织制定和修订地方标准，完善标准体系", .require⟩
theorem cases_b70f2588d1a3_33 : Cases norm_b70f2588d1a3_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　市统计部门应当会同发展改革等部门依法健全可再生能源统计制度，完善统计指标体系和统计方法。 -/
def norm_b70f2588d1a3_37 : Norm := ⟨"市统计部门", "会同发展改革等部门依法健全可再生能源统计制度，完善统计指标体系和统计方法", .require⟩
theorem cases_b70f2588d1a3_37 : Cases norm_b70f2588d1a3_37 .aligned .opposed := obligation _ _

/- 《北京市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857988174748d
-/
/- 原文节选　第十六条　司法鉴定机构应当按照国家和本市有关规定建立健全重大事项报告、质量控制、重大疑难复杂鉴定复核、回避、收费和财务、档案、考核、投诉处理等内部管理制度，对司法鉴定人的执业活动进行指导、监督和管理，支持司法鉴定人出庭作证，并提供必要条件。 -/
def norm_366595abd7c7_16 : Norm := ⟨"司法鉴定机构", "按照国家和本市有关规定建立健全重大事项报告、质量控制、重大疑难复杂鉴定复核、回避、收费和财务、档案、考核、投诉处理等内部管理制度，对司法鉴定人的执业活动进行指导、监督和管理，支持司法鉴定人出庭作证，并提供必要条件", .require⟩
theorem cases_366595abd7c7_16 : Cases norm_366595abd7c7_16 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　司法行政部门应当通过市公共法律服务网络平台向社会公布司法鉴定机构和司法鉴定人名册，提供司法鉴定信息查询、业务咨询等法律服务，公示司法鉴定机构和司法鉴定人受到的奖惩等情况。 -/
def norm_366595abd7c7_33 : Norm := ⟨"司法行政部门", "通过市公共法律服务网络平台向社会公布司法鉴定机构和司法鉴定人名册，提供司法鉴定信息查询、业务咨询等法律服务，公示司法鉴定机构和司法鉴定人受到的奖惩等情况", .require⟩
theorem cases_366595abd7c7_33 : Cases norm_366595abd7c7_33 .aligned .opposed := obligation _ _

/- 《北京市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c8326a340a
-/
/- 原文节选　第十条　常务委员会应当加强工作统筹，建立健全监督工作协调机制，制定年度监督工作计划，综合运用听取和审议专项工作报告、执法检查、规范性文件备案审查、专题询问、专题调研等方式开展监督，增强监督工作的针对性、协调性、实效性。 -/
def norm_40a96db71e92_10 : Norm := ⟨"常务委员会", "加强工作统筹，建立健全监督工作协调机制，制定年度监督工作计划，综合运用听取和审议专项工作报告、执法检查、规范性文件备案审查、专题询问、专题调研等方式开展监督，增强监督工作的针对性、协调性、实效性", .require⟩
theorem cases_40a96db71e92_10 : Cases norm_40a96db71e92_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　常务委员会应当加强现代信息技术应用，促进信息共享，提高信息支撑和数字化水平，推动监督工作提质增效。 -/
def norm_40a96db71e92_11 : Norm := ⟨"常务委员会", "加强现代信息技术应用，促进信息共享，提高信息支撑和数字化水平，推动监督工作提质增效", .require⟩
theorem cases_40a96db71e92_11 : Cases norm_40a96db71e92_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　常务委员会应当将听取的专项工作报告、审议意见，人民政府、监察委员会、人民法院、人民检察院对审议意见研究处理情况或者执行决议情况的报告，向本级人民代表大会代表通报并向社会公布。 -/
def norm_40a96db71e92_23 : Norm := ⟨"常务委员会", "将听取的专项工作报告、审议意见，人民政府、监察委员会、人民法院、人民检察院对审议意见研究处理情况或者执行决议情况的报告，向本级人民代表大会代表通报并向社会公布", .require⟩
theorem cases_40a96db71e92_23 : Cases norm_40a96db71e92_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市和区人民政府应当在每年六月至九月期间，将上一年度的本级决算草案提请本级人民代表大会常务委员会审查和批准。 -/
def norm_40a96db71e92_25 : Norm := ⟨"市和区人民政府", "在每年六月至九月期间，将上一年度的本级决算草案提请本级人民代表大会常务委员会审查和批准", .require⟩
theorem cases_40a96db71e92_25 : Cases norm_40a96db71e92_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市和区人民政府应当在每年六月至九月期间，向本级人民代表大会常务委员会报告本年度上一阶段国民经济和社会发展计划、预算的执行情况。 -/
def norm_40a96db71e92_26 : Norm := ⟨"市和区人民政府", "在每年六月至九月期间，向本级人民代表大会常务委员会报告本年度上一阶段国民经济和社会发展计划、预算的执行情况", .require⟩
theorem cases_40a96db71e92_26 : Cases norm_40a96db71e92_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　常务委员会应当对国有资产管理情况进行监督，建立健全国有资产管理情况报告制度。 -/
def norm_40a96db71e92_30 : Norm := ⟨"常务委员会", "对国有资产管理情况进行监督，建立健全国有资产管理情况报告制度", .require⟩
theorem cases_40a96db71e92_30 : Cases norm_40a96db71e92_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　常务委员会应当对政府债务进行监督，建立健全政府债务管理情况报告制度。 -/
def norm_40a96db71e92_31 : Norm := ⟨"常务委员会", "对政府债务进行监督，建立健全政府债务管理情况报告制度", .require⟩
theorem cases_40a96db71e92_31 : Cases norm_40a96db71e92_31 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　常务委员会应当将执法检查报告、审议意见，人民政府、监察委员会、人民法院、人民检察院研究处理情况或者执行决议情况的报告，向本级人民代表大会代表通报并向社会公布。 -/
def norm_40a96db71e92_46 : Norm := ⟨"常务委员会", "将执法检查报告、审议意见，人民政府、监察委员会、人民法院、人民检察院研究处理情况或者执行决议情况的报告，向本级人民代表大会代表通报并向社会公布", .require⟩
theorem cases_40a96db71e92_46 : Cases norm_40a96db71e92_46 .aligned .opposed := obligation _ _

/- 原文节选　第六十五条　制定机关应当建立健全常态化清理工作机制。 -/
def norm_40a96db71e92_65 : Norm := ⟨"制定机关", "建立健全常态化清理工作机制", .require⟩
theorem cases_40a96db71e92_65 : Cases norm_40a96db71e92_65 .aligned .opposed := obligation _ _

/- 原文节选　第六十七条　常务委员会应当建立健全备案审查衔接联动机制，加强与党委、人民政府、监察委员会、人民法院、人民检察院等有关机关的沟通协作，在双重备案联动、移交处理、联合审查、会商协调、信息共享、能力提升等方面加强协作配合，发挥备案审查衔接联动机制的合力，增强备案审查制度整体成效。 -/
def norm_40a96db71e92_67 : Norm := ⟨"常务委员会", "建立健全备案审查衔接联动机制，加强与党委、人民政府、监察委员会、人民法院、人民检察院等有关机关的沟通协作，在双重备案联动、移交处理、联合审查、会商协调、信息共享、能力提升等方面加强协作配合，发挥备案审查衔接联动机制的合力，增强备案审查制度整体成效", .require⟩
theorem cases_40a96db71e92_67 : Cases norm_40a96db71e92_67 .aligned .opposed := obligation _ _

/- 原文节选　第八十七条　调查委员会应当向产生它的常务委员会提出调查报告。 -/
def norm_40a96db71e92_87 : Norm := ⟨"调查委员会", "向产生它的常务委员会提出调查报告", .require⟩
theorem cases_40a96db71e92_87 : Cases norm_40a96db71e92_87 .aligned .opposed := obligation _ _

/- 《北京市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192795ec52c0fbb
-/
/- 原文节选　第五条　本市各级人民代表大会常务委员会应当加强对规范性文件备案审查工作的组织领导，加强制度建设、能力建设、信息化建设，推动健全统筹协调、衔接联动等工作机制。 -/
def norm_7b82e8237dfb_5 : Norm := ⟨"本市各级人民代表大会常务委员会", "加强对规范性文件备案审查工作的组织领导，加强制度建设、能力建设、信息化建设，推动健全统筹协调、衔接联动等工作机制", .require⟩
theorem cases_7b82e8237dfb_5 : Cases norm_7b82e8237dfb_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　制定机关应当建立健全有件必备工作机制，依照法定权限和程序制定、发布规范性文件，明确负责规范性文件报送备案工作的机构和人员，加强规范性文件报送备案工作。 -/
def norm_7b82e8237dfb_7 : Norm := ⟨"制定机关", "建立健全有件必备工作机制，依照法定权限和程序制定、发布规范性文件，明确负责规范性文件报送备案工作的机构和人员，加强规范性文件报送备案工作", .require⟩
theorem cases_7b82e8237dfb_7 : Cases norm_7b82e8237dfb_7 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　制定机关应当于每年一月底前向接受规范性文件备案的人民代表大会常务委员会报送上一年度制定、修改和废止文件的发文目录。 -/
def norm_7b82e8237dfb_13 : Norm := ⟨"制定机关", "于每年一月底前向接受规范性文件备案的人民代表大会常务委员会报送上一年度制定、修改和废止文件的发文目录", .require⟩
theorem cases_7b82e8237dfb_13 : Cases norm_7b82e8237dfb_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　本市各级人民代表大会常务委员会应当加强对备案登记的规范性文件的主动审查工作，健全主动审查的工作机制和方式，做到有备必审，围绕贯彻落实国家和本地重大决策部署，针对规范性文件中存在的倾向性、典型性问题，突出审查重点，提高主动审查质量和效率。 -/
def norm_7b82e8237dfb_15 : Norm := ⟨"本市各级人民代表大会常务委员会", "加强对备案登记的规范性文件的主动审查工作，健全主动审查的工作机制和方式，做到有备必审，围绕贯彻落实国家和本地重大决策部署，针对规范性文件中存在的倾向性、典型性问题，突出审查重点，提高主动审查质量和效率", .require⟩
theorem cases_7b82e8237dfb_15 : Cases norm_7b82e8237dfb_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　制定机关应当建立健全常态化清理工作机制。 -/
def norm_7b82e8237dfb_21 : Norm := ⟨"制定机关", "建立健全常态化清理工作机制", .require⟩
theorem cases_7b82e8237dfb_21 : Cases norm_7b82e8237dfb_21 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　本市各级人民代表大会常务委员会应当加强备案审查队伍建设，完善定期沟通、学习培训、理论研究、案例指导等制度，提高备案审查能力和工作质量。 -/
def norm_7b82e8237dfb_37 : Norm := ⟨"本市各级人民代表大会常务委员会", "加强备案审查队伍建设，完善定期沟通、学习培训、理论研究、案例指导等制度，提高备案审查能力和工作质量", .require⟩
theorem cases_7b82e8237dfb_37 : Cases norm_7b82e8237dfb_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　市人民代表大会常务委员会应当加强备案审查信息平台的建设和管理，推进大数据、人工智能等新技术的运用，逐步实现备案审查工作数字化、智能化。 -/
def norm_7b82e8237dfb_38 : Norm := ⟨"市人民代表大会常务委员会", "加强备案审查信息平台的建设和管理，推进大数据、人工智能等新技术的运用，逐步实现备案审查工作数字化、智能化", .require⟩
theorem cases_7b82e8237dfb_38 : Cases norm_7b82e8237dfb_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　本市各级人民代表大会常务委员会应当建立健全备案审查衔接联动机制，加强与党委、人民政府、监察委员会、人民法院、人民检察院等有关机关的沟通协作，在双重备案联动、移交处理、联合审查、会商协调、信息共享、能力提升等方面加强协作配合，发挥备案审查衔接联动机制的合力，增强备案审查制度整体成效。 -/
def norm_7b82e8237dfb_41 : Norm := ⟨"本市各级人民代表大会常务委员会", "建立健全备案审查衔接联动机制，加强与党委、人民政府、监察委员会、人民法院、人民检察院等有关机关的沟通协作，在双重备案联动、移交处理、联合审查、会商协调、信息共享、能力提升等方面加强协作配合，发挥备案审查衔接联动机制的合力，增强备案审查制度整体成效", .require⟩
theorem cases_7b82e8237dfb_41 : Cases norm_7b82e8237dfb_41 .aligned .opposed := obligation _ _

/- 《北京市国际交往语言环境建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017db81482cd49eb
-/
/- 原文节选　第七条　市人民政府应当加强外语版门户网站建设和管理，完善信息发布、办事服务、咨询交流等功能，提供在京投资、工作、留学、生活和旅游等方面的地方性法规、政府规章、政策文件等信息和有关服务。 -/
def norm_e7e0c051a5c6_7 : Norm := ⟨"市人民政府", "加强外语版门户网站建设和管理，完善信息发布、办事服务、咨询交流等功能，提供在京投资、工作、留学、生活和旅游等方面的地方性法规、政府规章、政策文件等信息和有关服务", .require⟩
theorem cases_e7e0c051a5c6_7 : Cases norm_e7e0c051a5c6_7 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　引进境外人才聚集的社区所在地的区人民政府应当按照本市有关建设导则的规定，设立国际化综合便民服务站，提供政策解读、事项办理等外语信息和服务。 -/
def norm_e7e0c051a5c6_14 : Norm := ⟨"引进境外人才聚集的社区所在地的区人民政府", "按照本市有关建设导则的规定，设立国际化综合便民服务站，提供政策解读、事项办理等外语信息和服务", .require⟩
theorem cases_e7e0c051a5c6_14 : Cases norm_e7e0c051a5c6_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市市场监督管理部门应当会同市政府外事等部门制定和完善交通、文化、旅游、体育、医疗卫生、邮政电信、餐饮住宿、商业金融、政务服务等领域的公共场所外语标识译写地方标准，并向社会公布。 -/
def norm_e7e0c051a5c6_20 : Norm := ⟨"市市场监督管理部门", "会同市政府外事等部门制定和完善交通、文化、旅游、体育、医疗卫生、邮政电信、餐饮住宿、商业金融、政务服务等领域的公共场所外语标识译写地方标准，并向社会公布", .require⟩
theorem cases_e7e0c051a5c6_20 : Cases norm_e7e0c051a5c6_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市城市管理部门应当会同市政府外事部门将公共场所外语标识设置、使用的相关要求纳入本市牌匾标识设置规范。 -/
def norm_e7e0c051a5c6_21 : Norm := ⟨"市城市管理部门", "会同市政府外事部门将公共场所外语标识设置、使用的相关要求纳入本市牌匾标识设置规范", .require⟩
theorem cases_e7e0c051a5c6_21 : Cases norm_e7e0c051a5c6_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　本市相关翻译行业协会应当依照章程加强行业自律管理，组织翻译服务培训，提高行业的翻译服务质量和水平。 -/
def norm_e7e0c051a5c6_26 : Norm := ⟨"本市相关翻译行业协会", "依照章程加强行业自律管理，组织翻译服务培训，提高行业的翻译服务质量和水平", .require⟩
theorem cases_e7e0c051a5c6_26 : Cases norm_e7e0c051a5c6_26 .aligned .opposed := obligation _ _

end LocalLaw.Duty
