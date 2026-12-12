import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《泰州市标准化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703ccd492855b8
-/
/- 原文节选　第八条　市标准化行政主管部门应当组织开展市地方标准体系研究，根据研究成果和公开征集的市地方标准立项建议，确定立项范围，并向社会公布。 -/
def norm_8b345bf64c37_8 : Norm := ⟨"市标准化行政主管部门", "组织开展市地方标准体系研究，根据研究成果和公开征集的市地方标准立项建议，确定立项范围，并向社会公布", .require⟩
theorem cases_8b345bf64c37_8 : Cases norm_8b345bf64c37_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市标准化行政主管部门应当成立专家组对市地方标准草案进行审查。 -/
def norm_8b345bf64c37_11 : Norm := ⟨"市标准化行政主管部门", "成立专家组对市地方标准草案进行审查", .require⟩
theorem cases_8b345bf64c37_11 : Cases norm_8b345bf64c37_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市标准化行政主管部门应当通过政府门户网站等免费向社会全文公开市地方标准文本。 -/
def norm_8b345bf64c37_12 : Norm := ⟨"市标准化行政主管部门", "通过政府门户网站等免费向社会全文公开市地方标准文本", .require⟩
theorem cases_8b345bf64c37_12 : Cases norm_8b345bf64c37_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　有关行政主管部门应当及时对市地方标准实施情况进行汇总分析，并与市标准化行政主管部门进行信息共享。 -/
def norm_8b345bf64c37_13 : Norm := ⟨"有关行政主管部门", "及时对市地方标准实施情况进行汇总分析，并与市标准化行政主管部门进行信息共享", .require⟩
theorem cases_8b345bf64c37_13 : Cases norm_8b345bf64c37_13 .aligned .opposed := obligation _ _

/- 《泰州市河长制工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc62c90fa3c26
-/
/- 原文节选　第十一条　公安机关应当完善河（湖）警长制工作机制，加强河湖治安管理和行政执法保障，依法查处涉河湖违法犯罪案件。 -/
def norm_4aee7ae41467_11 : Norm := ⟨"公安机关", "完善河（湖）警长制工作机制，加强河湖治安管理和行政执法保障，依法查处涉河湖违法犯罪案件", .require⟩
theorem cases_4aee7ae41467_11 : Cases norm_4aee7ae41467_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市河长制工作机构应当建立完善河长制信息化系统，实行河湖治理管护信息共享，为实施河长制工作以及相关行政管理提供信息化服务。 -/
def norm_4aee7ae41467_25 : Norm := ⟨"市河长制工作机构", "建立完善河长制信息化系统，实行河湖治理管护信息共享，为实施河长制工作以及相关行政管理提供信息化服务", .require⟩
theorem cases_4aee7ae41467_25 : Cases norm_4aee7ae41467_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市人民政府及其有关部门应当组织开展河长制工作研究，推进河长制工作标准化建设。 -/
def norm_4aee7ae41467_26 : Norm := ⟨"市人民政府及其有关部门", "组织开展河长制工作研究，推进河长制工作标准化建设", .require⟩
theorem cases_4aee7ae41467_26 : Cases norm_4aee7ae41467_26 .aligned .opposed := obligation _ _

/- 《泰州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967be706871d6f
-/
/- 原文节选　第四条　本市各级人民政府应当加强对优化营商环境工作的组织领导，建立健全统筹推进机制，持续完善优化营商环境政策措施，及时协调、解决优化营商环境工作中的重大问题，将优化营商环境工作纳入高质量考核指标体系。 -/
def norm_b18b82cdcd80_4 : Norm := ⟨"本市各级人民政府", "加强对优化营商环境工作的组织领导，建立健全统筹推进机制，持续完善优化营商环境政策措施，及时协调、解决优化营商环境工作中的重大问题，将优化营商环境工作纳入高质量考核指标体系", .require⟩
theorem cases_b18b82cdcd80_4 : Cases norm_b18b82cdcd80_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　本市各级人民政府及其有关部门和单位应当结合实际，充分运用现行法律制度、政策资源，探索具体可行的优化营商环境创新做法，并推广行之有效的改革措施。 -/
def norm_b18b82cdcd80_5 : Norm := ⟨"本市各级人民政府及其有关部门和单位", "结合实际，充分运用现行法律制度、政策资源，探索具体可行的优化营商环境创新做法，并推广行之有效的改革措施", .require⟩
theorem cases_b18b82cdcd80_5 : Cases norm_b18b82cdcd80_5 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市人民政府应当发挥融资担保代补代偿专项资金作用，为中小微企业融资提供增信服务，引导金融机构加大对中小微企业资金扶持力度。 -/
def norm_b18b82cdcd80_14 : Norm := ⟨"市人民政府", "发挥融资担保代补代偿专项资金作用，为中小微企业融资提供增信服务，引导金融机构加大对中小微企业资金扶持力度", .require⟩
theorem cases_b18b82cdcd80_14 : Cases norm_b18b82cdcd80_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　数据部门应当建立公共数据资源归集、共享、交换和应用机制，建设公共数据平台，促进和规范公共数据的共享、开放和利用。 -/
def norm_b18b82cdcd80_26 : Norm := ⟨"数据部门", "建立公共数据资源归集、共享、交换和应用机制，建设公共数据平台，促进和规范公共数据的共享、开放和利用", .require⟩
theorem cases_b18b82cdcd80_26 : Cases norm_b18b82cdcd80_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　有关部门应当建立政务服务事项容缺受理制度，公开容缺受理的适用事项，明确事项的主要申请材料和次要申请材料。 -/
def norm_b18b82cdcd80_28 : Norm := ⟨"有关部门", "建立政务服务事项容缺受理制度，公开容缺受理的适用事项，明确事项的主要申请材料和次要申请材料", .require⟩
theorem cases_b18b82cdcd80_28 : Cases norm_b18b82cdcd80_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　不动产登记机构应当按照规定优化不动产登记办理流程和压缩不动产登记办理时限，加强与住房城乡建设、税务等部门和金融机构等单位的信息共享协作，实施市场主体间不动产交易、缴税、登记一窗受理、集成办理。 -/
def norm_b18b82cdcd80_32 : Norm := ⟨"不动产登记机构", "按照规定优化不动产登记办理流程和压缩不动产登记办理时限，加强与住房城乡建设、税务等部门和金融机构等单位的信息共享协作，实施市场主体间不动产交易、缴税、登记一窗受理、集成办理", .require⟩
theorem cases_b18b82cdcd80_32 : Cases norm_b18b82cdcd80_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　税务机关应当按照国家和省有关规定推行相关税费合并申报以及缴纳，精简办税缴费资料和流程，压减纳税次数和缴纳税费时间。 -/
def norm_b18b82cdcd80_33 : Norm := ⟨"税务机关", "按照国家和省有关规定推行相关税费合并申报以及缴纳，精简办税缴费资料和流程，压减纳税次数和缴纳税费时间", .require⟩
theorem cases_b18b82cdcd80_33 : Cases norm_b18b82cdcd80_33 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　本市各级人民政府和有关部门应当加强对兴化垛田、溱潼会船等文化遗产以及海军诞生地纪念馆等红色文化资源的保护、传承和利用，丰富文化产品和服务，深化文旅融合和开发，提升城市文化软实力。 -/
def norm_b18b82cdcd80_40 : Norm := ⟨"本市各级人民政府和有关部门", "加强对兴化垛田、溱潼会船等文化遗产以及海军诞生地纪念馆等红色文化资源的保护、传承和利用，丰富文化产品和服务，深化文旅融合和开发，提升城市文化软实力", .require⟩
theorem cases_b18b82cdcd80_40 : Cases norm_b18b82cdcd80_40 .aligned .opposed := obligation _ _

/- 原文节选　第五十六条　本市各级人民政府及其有关部门应当遵循“谁执法谁普法”的原则，加强优化营商环境法治宣传教育，营造良好的营商环境。 -/
def norm_b18b82cdcd80_56 : Norm := ⟨"本市各级人民政府及其有关部门", "遵循“谁执法谁普法”的原则，加强优化营商环境法治宣传教育，营造良好的营商环境", .require⟩
theorem cases_b18b82cdcd80_56 : Cases norm_b18b82cdcd80_56 .aligned .opposed := obligation _ _

/- 《泰州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c4b5ea7e42c9
-/
/- 原文节选　第二十六条　市住宅物业管理主管部门应当会同相关部门，组织建立市物业管理公众服务平台，用于业主决策电子投票、物业服务招投标、物业管理相关信息公开和物业管理矛盾投诉处理等。 -/
def norm_c919c7221288_26 : Norm := ⟨"市住宅物业管理主管部门", "会同相关部门，组织建立市物业管理公众服务平台，用于业主决策电子投票、物业服务招投标、物业管理相关信息公开和物业管理矛盾投诉处理等", .require⟩
theorem cases_c919c7221288_26 : Cases norm_c919c7221288_26 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　业主应当按照约定向物业服务人支付物业费。 -/
def norm_c919c7221288_40 : Norm := ⟨"业主", "按照约定向物业服务人支付物业费", .require⟩
theorem cases_c919c7221288_40 : Cases norm_c919c7221288_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　市住宅物业管理主管部门应当建立覆盖建设单位、物业服务企业或者其他管理人、物业服务企业负责人、物业服务项目负责人、业主委员会和物业管理委员会成员、业主、第三方机构等的住宅物业管理信用体系。 -/
def norm_c919c7221288_43 : Norm := ⟨"市住宅物业管理主管部门", "建立覆盖建设单位、物业服务企业或者其他管理人、物业服务企业负责人、物业服务项目负责人、业主委员会和物业管理委员会成员、业主、第三方机构等的住宅物业管理信用体系", .require⟩
theorem cases_c919c7221288_43 : Cases norm_c919c7221288_43 .aligned .opposed := obligation _ _

/- 原文节选　第五十八条　住宅物业管理主管部门应当完善住宅专项维修资金管理制度，建立日常监督检查机制，保障住宅专项维修资金的使用绩效和安全。 -/
def norm_c919c7221288_58 : Norm := ⟨"住宅物业管理主管部门", "完善住宅专项维修资金管理制度，建立日常监督检查机制，保障住宅专项维修资金的使用绩效和安全", .require⟩
theorem cases_c919c7221288_58 : Cases norm_c919c7221288_58 .aligned .opposed := obligation _ _

/- 《泰州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018585396669132e
-/
/- 原文节选　第二十条　学校应当在课余时间和节假日向学生开放体育场地设施。 -/
def norm_213cdfb1590b_20 : Norm := ⟨"学校", "在课余时间和节假日向学生开放体育场地设施", .require⟩
theorem cases_213cdfb1590b_20 : Cases norm_213cdfb1590b_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　体育主管部门应当在体育宣传周组织开展全民健身表演、展示、竞赛、咨询、体质监测、知识讲座、免费健身指导服务等主题活动。 -/
def norm_213cdfb1590b_25 : Norm := ⟨"体育主管部门", "在体育宣传周组织开展全民健身表演、展示、竞赛、咨询、体质监测、知识讲座、免费健身指导服务等主题活动", .require⟩
theorem cases_213cdfb1590b_25 : Cases norm_213cdfb1590b_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　体育主管部门应当会同教育主管部门引导青少年开展健康有益的体育健身活动，培养体育健身兴趣，掌握体育健身技能，养成终身体育健身的习惯。 -/
def norm_213cdfb1590b_27 : Norm := ⟨"体育主管部门", "会同教育主管部门引导青少年开展健康有益的体育健身活动，培养体育健身兴趣，掌握体育健身技能，养成终身体育健身的习惯", .require⟩
theorem cases_213cdfb1590b_27 : Cases norm_213cdfb1590b_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　学校应当按照国家有关规定配足合格的体育教师，开齐开足体育课，确保体育课时不被占用。 -/
def norm_213cdfb1590b_28 : Norm := ⟨"学校", "按照国家有关规定配足合格的体育教师，开齐开足体育课，确保体育课时不被占用", .require⟩
theorem cases_213cdfb1590b_28 : Cases norm_213cdfb1590b_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　体育主管部门应当会同财政部门按照基本公共体育服务均等化要求，建立、完善全民健身公共服务购买目录，明确购买公共服务的种类、性质和内容，向公众提供全民健身公共服务。 -/
def norm_213cdfb1590b_32 : Norm := ⟨"体育主管部门", "会同财政部门按照基本公共体育服务均等化要求，建立、完善全民健身公共服务购买目录，明确购买公共服务的种类、性质和内容，向公众提供全民健身公共服务", .require⟩
theorem cases_213cdfb1590b_32 : Cases norm_213cdfb1590b_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　体育主管部门应当鼓励各类健身团队的发展，引导其依法开展全民健身活动。 -/
def norm_213cdfb1590b_34 : Norm := ⟨"体育主管部门", "鼓励各类健身团队的发展，引导其依法开展全民健身活动", .require⟩
theorem cases_213cdfb1590b_34 : Cases norm_213cdfb1590b_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　体育主管部门应当加强全民健身信息服务平台建设，公开赛事活动、场地设施名录、健身指导人员等相关信息，为公众提供场地预约、健身指导、体质监测、赛事活动参与、器材设施报修、举报投诉等综合服务。 -/
def norm_213cdfb1590b_38 : Norm := ⟨"体育主管部门", "加强全民健身信息服务平台建设，公开赛事活动、场地设施名录、健身指导人员等相关信息，为公众提供场地预约、健身指导、体质监测、赛事活动参与、器材设施报修、举报投诉等综合服务", .require⟩
theorem cases_213cdfb1590b_38 : Cases norm_213cdfb1590b_38 .aligned .opposed := obligation _ _

/- 《泰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73968b770412
-/
/- 原文节选　第二十一条　公办养老机构应当优先收住经济困难的高龄、空巢、独居、残疾、失能等老年人以及计划生育特殊家庭老年人、为社会作出重要贡献的老年人和老年优抚对象。 -/
def norm_7ba8c41acfe3_21 : Norm := ⟨"公办养老机构", "优先收住经济困难的高龄、空巢、独居、残疾、失能等老年人以及计划生育特殊家庭老年人、为社会作出重要贡献的老年人和老年优抚对象", .require⟩
theorem cases_7ba8c41acfe3_21 : Cases norm_7ba8c41acfe3_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　养老机构应当与老年人或者其代理人签订养老服务协议，明确各方的权利和义务。 -/
def norm_7ba8c41acfe3_23 : Norm := ⟨"养老机构", "与老年人或者其代理人签订养老服务协议，明确各方的权利和义务", .require⟩
theorem cases_7ba8c41acfe3_23 : Cases norm_7ba8c41acfe3_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　医疗机构应当设置老年人挂号、就诊、转诊、缴费、取药等绿色通道或者优先窗口，并提供导医服务，为老年人就医提供便利和帮助。 -/
def norm_7ba8c41acfe3_28 : Norm := ⟨"医疗机构", "设置老年人挂号、就诊、转诊、缴费、取药等绿色通道或者优先窗口，并提供导医服务，为老年人就医提供便利和帮助", .require⟩
theorem cases_7ba8c41acfe3_28 : Cases norm_7ba8c41acfe3_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　养老服务组织应当与养老服务从业人员签订劳动合同或者聘用合同，依法参加社会保险，改善工作条件，加强劳动保护和职业防护，定期开展健康检查，适时提供心理咨询疏导服务。 -/
def norm_7ba8c41acfe3_32 : Norm := ⟨"养老服务组织", "与养老服务从业人员签订劳动合同或者聘用合同，依法参加社会保险，改善工作条件，加强劳动保护和职业防护，定期开展健康检查，适时提供心理咨询疏导服务", .require⟩
theorem cases_7ba8c41acfe3_32 : Cases norm_7ba8c41acfe3_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　养老服务组织应当加强对养老服务从业人员的职业道德教育和职业技能培训，建立岗前培训和定期培训制度，提高从业人员职业道德素养和专业技术能力。 -/
def norm_7ba8c41acfe3_33 : Norm := ⟨"养老服务组织", "加强对养老服务从业人员的职业道德教育和职业技能培训，建立岗前培训和定期培训制度，提高从业人员职业道德素养和专业技术能力", .require⟩
theorem cases_7ba8c41acfe3_33 : Cases norm_7ba8c41acfe3_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　养老服务组织应当在经营或者服务场所、门户网站的显著位置公示各类服务项目收费标准和收费依据，接受社会监督。 -/
def norm_7ba8c41acfe3_34 : Norm := ⟨"养老服务组织", "在经营或者服务场所、门户网站的显著位置公示各类服务项目收费标准和收费依据，接受社会监督", .require⟩
theorem cases_7ba8c41acfe3_34 : Cases norm_7ba8c41acfe3_34 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　县级市（区）人民政府应当按照本行政区域内常住老年人口的一定比例配备养老顾问，为老年人提供信息查询、政策咨询、供需对接、委托代办等服务。 -/
def norm_7ba8c41acfe3_40 : Norm := ⟨"县级市（区）人民政府", "按照本行政区域内常住老年人口的一定比例配备养老顾问，为老年人提供信息查询、政策咨询、供需对接、委托代办等服务", .require⟩
theorem cases_7ba8c41acfe3_40 : Cases norm_7ba8c41acfe3_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　民政部门应当会同发展改革等部门建立养老服务组织信用档案，记录其设立与变更、日常监督管理、违法行为查处、综合评估结果等情况，并向社会公布。 -/
def norm_7ba8c41acfe3_46 : Norm := ⟨"民政部门", "会同发展改革等部门建立养老服务组织信用档案，记录其设立与变更、日常监督管理、违法行为查处、综合评估结果等情况，并向社会公布", .require⟩
theorem cases_7ba8c41acfe3_46 : Cases norm_7ba8c41acfe3_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　民政部门应当会同相关部门建立联合执法机制。 -/
def norm_7ba8c41acfe3_47 : Norm := ⟨"民政部门", "会同相关部门建立联合执法机制", .require⟩
theorem cases_7ba8c41acfe3_47 : Cases norm_7ba8c41acfe3_47 .aligned .opposed := obligation _ _

/- 《泰州市农业面源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19a98ec307f07
-/
/- 原文节选　第八条　本市各级人民政府和有关部门应当加强对农业面源污染防治法律、法规的宣传教育，普及农业面源污染防治知识，提高公众的农业面源污染防治意识，引导农业生产经营者发展生态循环农业。 -/
def norm_ffefa8f52340_8 : Norm := ⟨"本市各级人民政府和有关部门", "加强对农业面源污染防治法律、法规的宣传教育，普及农业面源污染防治知识，提高公众的农业面源污染防治意识，引导农业生产经营者发展生态循环农业", .require⟩
theorem cases_ffefa8f52340_8 : Cases norm_ffefa8f52340_8 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　生态环境主管部门应当会同农业农村主管部门，制定农业面源污染防治实施方案，明确污染防治目标、任务和治理措施等内容。 -/
def norm_ffefa8f52340_13 : Norm := ⟨"生态环境主管部门", "会同农业农村主管部门，制定农业面源污染防治实施方案，明确污染防治目标、任务和治理措施等内容", .require⟩
theorem cases_ffefa8f52340_13 : Cases norm_ffefa8f52340_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　农业农村主管部门应当加强化肥、农药使用指导、服务工作，分作物制定化肥、农药使用指南，规范化肥、农药使用行为。 -/
def norm_ffefa8f52340_14 : Norm := ⟨"农业农村主管部门", "加强化肥、农药使用指导、服务工作，分作物制定化肥、农药使用指南，规范化肥、农药使用行为", .require⟩
theorem cases_ffefa8f52340_14 : Cases norm_ffefa8f52340_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　农业农村主管部门应当加强农作物病虫害监测、预报，推广病虫害绿色防控技术，推行高效施药机械和专业化统防统治，提高农药利用率。 -/
def norm_ffefa8f52340_16 : Norm := ⟨"农业农村主管部门", "加强农作物病虫害监测、预报，推广病虫害绿色防控技术，推行高效施药机械和专业化统防统治，提高农药利用率", .require⟩
theorem cases_ffefa8f52340_16 : Cases norm_ffefa8f52340_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　生态环境主管部门应当依据职责对畜禽养殖污染防治情况进行监督检查，并加强对畜禽养殖环境污染的监测。 -/
def norm_ffefa8f52340_18 : Norm := ⟨"生态环境主管部门", "依据职责对畜禽养殖污染防治情况进行监督检查，并加强对畜禽养殖环境污染的监测", .require⟩
theorem cases_ffefa8f52340_18 : Cases norm_ffefa8f52340_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　农业农村主管部门应当加强对水产养殖水面的监测，推广标准化水产养殖技术和生态健康养殖模式，减少水产养殖尾水等废弃物的产生和排放。 -/
def norm_ffefa8f52340_19 : Norm := ⟨"农业农村主管部门", "加强对水产养殖水面的监测，推广标准化水产养殖技术和生态健康养殖模式，减少水产养殖尾水等废弃物的产生和排放", .require⟩
theorem cases_ffefa8f52340_19 : Cases norm_ffefa8f52340_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　农业农村主管部门应当会同供销合作社指导建立废旧农用薄膜和农业投入品包装废弃物回收利用和处置体系。 -/
def norm_ffefa8f52340_23 : Norm := ⟨"农业农村主管部门", "会同供销合作社指导建立废旧农用薄膜和农业投入品包装废弃物回收利用和处置体系", .require⟩
theorem cases_ffefa8f52340_23 : Cases norm_ffefa8f52340_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　农业农村主管部门应当加强农用薄膜使用控制，开展农用薄膜适宜性覆盖评价，指导农业生产经营者科学合理使用农用薄膜。 -/
def norm_ffefa8f52340_24 : Norm := ⟨"农业农村主管部门", "加强农用薄膜使用控制，开展农用薄膜适宜性覆盖评价，指导农业生产经营者科学合理使用农用薄膜", .require⟩
theorem cases_ffefa8f52340_24 : Cases norm_ffefa8f52340_24 .aligned .opposed := obligation _ _

/- 《泰州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61f1d4535e7c
-/
/- 原文节选　第七十一条　常务委员会应当加强立法宣传工作，通过召开新闻发布会等形式发布立法信息、介绍立法情况、回应社会关切，推动地方性法规贯彻实施。 -/
def norm_d069e9d7b926_71 : Norm := ⟨"常务委员会", "加强立法宣传工作，通过召开新闻发布会等形式发布立法信息、介绍立法情况、回应社会关切，推动地方性法规贯彻实施", .require⟩
theorem cases_d069e9d7b926_71 : Cases norm_d069e9d7b926_71 .aligned .opposed := obligation _ _

/- 原文节选　第七十二条　常务委员会应当健全公众意见采纳情况反馈机制，在地方性法规通过后，根据需要向有关方面或者向社会公开通报意见采纳情况。 -/
def norm_d069e9d7b926_72 : Norm := ⟨"常务委员会", "健全公众意见采纳情况反馈机制，在地方性法规通过后，根据需要向有关方面或者向社会公开通报意见采纳情况", .require⟩
theorem cases_d069e9d7b926_72 : Cases norm_d069e9d7b926_72 .aligned .opposed := obligation _ _

/- 《泰州市历史文化名城名镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e01672444421
-/
/- 原文节选　第二十八条　任何单位和个人不得损坏或者擅自迁移、拆除泰州传统民居。 -/
def norm_906544868dc1_28 : Norm := ⟨"任何单位和个人", "损坏或者擅自迁移、拆除泰州传统民居", .forbid⟩
theorem cases_906544868dc1_28 : Cases norm_906544868dc1_28 .opposed .aligned := prohibition _ _

/- 原文节选　第四十六条　教育主管部门和学校应当加强对历史文化名城名镇保护的宣传和教育，并保护学校自身发展中形成的历史文化资源。 -/
def norm_906544868dc1_46 : Norm := ⟨"教育主管部门和学校", "加强对历史文化名城名镇保护的宣传和教育，并保护学校自身发展中形成的历史文化资源", .require⟩
theorem cases_906544868dc1_46 : Cases norm_906544868dc1_46 .aligned .opposed := obligation _ _

/- 《泰州市垛田保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19a98a5a27f00
-/
/- 原文节选　第十三条　市人民政府应当建立健全垛田资源数据库，定期组织兴化市、海陵区、姜堰区人民政府开展垛田资源调查和保护状况评估，并将调查和评估结果向社会公布。 -/
def norm_3da8cfe813da_13 : Norm := ⟨"市人民政府", "建立健全垛田资源数据库，定期组织兴化市、海陵区、姜堰区人民政府开展垛田资源调查和保护状况评估，并将调查和评估结果向社会公布", .require⟩
theorem cases_3da8cfe813da_13 : Cases norm_3da8cfe813da_13 .aligned .opposed := obligation _ _

/- 《泰州市城市快速路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc561d3aa3a5b
-/
/- 原文节选　第五条　市人民政府应当加强对城市快速路管理工作的组织领导和统筹协调，配套建设城市快速路管理养护相关设施，将城市快速路管理工作所需经费纳入财政预算。 -/
def norm_1dec30e61c4c_5 : Norm := ⟨"市人民政府", "加强对城市快速路管理工作的组织领导和统筹协调，配套建设城市快速路管理养护相关设施，将城市快速路管理工作所需经费纳入财政预算", .require⟩
theorem cases_1dec30e61c4c_5 : Cases norm_1dec30e61c4c_5 .aligned .opposed := obligation _ _

/- 《泰州市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce81320e79
-/
/- 原文节选　第八条　建设单位应当按照法律、法规的规定以及合同的约定，承担保修期间房屋质量缺陷的保修和治理责任，并对造成的损失承担赔偿责任。 -/
def norm_37e02e8eeca7_8 : Norm := ⟨"建设单位", "按照法律、法规的规定以及合同的约定，承担保修期间房屋质量缺陷的保修和治理责任，并对造成的损失承担赔偿责任", .require⟩
theorem cases_37e02e8eeca7_8 : Cases norm_37e02e8eeca7_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　房屋安全鉴定机构应当及时向鉴定委托人出具鉴定报告。 -/
def norm_37e02e8eeca7_20 : Norm := ⟨"房屋安全鉴定机构", "及时向鉴定委托人出具鉴定报告", .require⟩
theorem cases_37e02e8eeca7_20 : Cases norm_37e02e8eeca7_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　住房和城乡建设部门应当定期组织对危旧房屋、人员密集场所的房屋进行巡查，并落实监控措施，督促和指导房屋安全责任人及时治理房屋安全隐患。 -/
def norm_37e02e8eeca7_22 : Norm := ⟨"住房和城乡建设部门", "定期组织对危旧房屋、人员密集场所的房屋进行巡查，并落实监控措施，督促和指导房屋安全责任人及时治理房屋安全隐患", .require⟩
theorem cases_37e02e8eeca7_22 : Cases norm_37e02e8eeca7_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　县级市（区）住房和城乡建设部门应当建立危险房屋管理档案，对发现的危险房屋进行登记，掌握房屋安全责任人、房屋安全隐患的基本状况等相关信息，并对危险房屋修缮加固和排险的结果进行检查、记录，实施动态管理。 -/
def norm_37e02e8eeca7_29 : Norm := ⟨"县级市（区）住房和城乡建设部门", "建立危险房屋管理档案，对发现的危险房屋进行登记，掌握房屋安全责任人、房屋安全隐患的基本状况等相关信息，并对危险房屋修缮加固和排险的结果进行检查、记录，实施动态管理", .require⟩
theorem cases_37e02e8eeca7_29 : Cases norm_37e02e8eeca7_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　白蚁防治单位应当使用符合国家规定的药物,并按照国家和地方有关白蚁防治的施工技术规范和操作程序进行防治。 -/
def norm_37e02e8eeca7_34 : Norm := ⟨"白蚁防治单位", "使用符合国家规定的药物,并按照国家和地方有关白蚁防治的施工技术规范和操作程序进行防治", .require⟩
theorem cases_37e02e8eeca7_34 : Cases norm_37e02e8eeca7_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　住房和城乡建设部门应当将白蚁防治质量纳入建设工程质量监督的范围，加强对白蚁防治的监督管理。 -/
def norm_37e02e8eeca7_35 : Norm := ⟨"住房和城乡建设部门", "将白蚁防治质量纳入建设工程质量监督的范围，加强对白蚁防治的监督管理", .require⟩
theorem cases_37e02e8eeca7_35 : Cases norm_37e02e8eeca7_35 .aligned .opposed := obligation _ _

/- 《泰州市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019076221d8c0566
-/
/- 原文节选　第八条　公民应当践行社会主义核心价值观，弘扬中华民族传统美德，树立社会责任意识、规则意识、奉献意识，遵守法律法规、公序良俗以及其他文明行为规范。 -/
def norm_d81e3b84bb66_8 : Norm := ⟨"公民", "践行社会主义核心价值观，弘扬中华民族传统美德，树立社会责任意识、规则意识、奉献意识，遵守法律法规、公序良俗以及其他文明行为规范", .require⟩
theorem cases_d81e3b84bb66_8 : Cases norm_d81e3b84bb66_8 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　公民应当自觉爱护生态环境，珍惜自然资源。 -/
def norm_d81e3b84bb66_17 : Norm := ⟨"公民", "自觉爱护生态环境，珍惜自然资源", .require⟩
theorem cases_d81e3b84bb66_17 : Cases norm_d81e3b84bb66_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　公民应当自觉维护乡村文明，保护乡村环境。 -/
def norm_d81e3b84bb66_18 : Norm := ⟨"公民", "自觉维护乡村文明，保护乡村环境", .require⟩
theorem cases_d81e3b84bb66_18 : Cases norm_d81e3b84bb66_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　公民应当遵守公共秩序，依法、文明饲养宠物。 -/
def norm_d81e3b84bb66_19 : Norm := ⟨"公民", "遵守公共秩序，依法、文明饲养宠物", .require⟩
theorem cases_d81e3b84bb66_19 : Cases norm_d81e3b84bb66_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　精神文明建设指导机构应当根据文明行为规范与倡导工作需要，在广泛征求社会公众意见后，制定或者调整不文明行为重点治理清单，经本级人民政府同意后向社会公布。 -/
def norm_d81e3b84bb66_20 : Norm := ⟨"精神文明建设指导机构", "根据文明行为规范与倡导工作需要，在广泛征求社会公众意见后，制定或者调整不文明行为重点治理清单，经本级人民政府同意后向社会公布", .require⟩
theorem cases_d81e3b84bb66_20 : Cases norm_d81e3b84bb66_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　精神文明建设指导机构应当根据本区域文明行为规范与倡导工作的现状和目标，提出重点治理总体方案，经本级人民政府同意后组织实施。 -/
def norm_d81e3b84bb66_21 : Norm := ⟨"精神文明建设指导机构", "根据本区域文明行为规范与倡导工作的现状和目标，提出重点治理总体方案，经本级人民政府同意后组织实施", .require⟩
theorem cases_d81e3b84bb66_21 : Cases norm_d81e3b84bb66_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　精神文明建设指导机构和有关主管部门应当组织开展道德模范、最美人物、优秀志愿者等道德先进人物推选活动，并给予表彰、奖励。 -/
def norm_d81e3b84bb66_24 : Norm := ⟨"精神文明建设指导机构和有关主管部门", "组织开展道德模范、最美人物、优秀志愿者等道德先进人物推选活动，并给予表彰、奖励", .require⟩
theorem cases_d81e3b84bb66_24 : Cases norm_d81e3b84bb66_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　精神文明建设指导机构应当指导、督促有关主管部门通过开办市民学校、员工学校、家长学校、道德讲堂等方式，开展社会主义核心价值观教育和公民道德教育，弘扬优秀传统美德，引导公民养成文明行为习惯。 -/
def norm_d81e3b84bb66_39 : Norm := ⟨"精神文明建设指导机构", "指导、督促有关主管部门通过开办市民学校、员工学校、家长学校、道德讲堂等方式，开展社会主义核心价值观教育和公民道德教育，弘扬优秀传统美德，引导公民养成文明行为习惯", .require⟩
theorem cases_d81e3b84bb66_39 : Cases norm_d81e3b84bb66_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　文明单位应当自觉维护荣誉，强化奉献意识，发挥引领示范作用，让社会公众享受到与文明单位称号相符的产品和服务。 -/
def norm_d81e3b84bb66_44 : Norm := ⟨"文明单位", "自觉维护荣誉，强化奉献意识，发挥引领示范作用，让社会公众享受到与文明单位称号相符的产品和服务", .require⟩
theorem cases_d81e3b84bb66_44 : Cases norm_d81e3b84bb66_44 .aligned .opposed := obligation _ _

/- 《泰州市水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf52ff0f39
-/
/- 原文节选　第十九条　各级人民政府应当加快城乡污水管网和污水处理设施建设，提高污水收集率和处理率。 -/
def norm_91529792f64c_19 : Norm := ⟨"各级人民政府", "加快城乡污水管网和污水处理设施建设，提高污水收集率和处理率", .require⟩
theorem cases_91529792f64c_19 : Cases norm_91529792f64c_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　县级市（区）人民政府应当建立河道轮浚制度，明确乡（镇）人民政府、街道办事处的属地管理责任，逐步治理断头河、死沟塘、黑臭河道，清除阻水障碍，保持水网畅通，增强水体自净能力。 -/
def norm_91529792f64c_26 : Norm := ⟨"县级市（区）人民政府", "建立河道轮浚制度，明确乡（镇）人民政府、街道办事处的属地管理责任，逐步治理断头河、死沟塘、黑臭河道，清除阻水障碍，保持水网畅通，增强水体自净能力", .require⟩
theorem cases_91529792f64c_26 : Cases norm_91529792f64c_26 .aligned .opposed := obligation _ _

/- 《泰州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb3df3b8439f
-/
/- 原文节选　第八条　消防救援机构应当优化火灾风险提示、消防安全咨询、隐患整改指导等便民服务。 -/
def norm_4aaa91f4290a_8 : Norm := ⟨"消防救援机构", "优化火灾风险提示、消防安全咨询、隐患整改指导等便民服务", .require⟩
theorem cases_4aaa91f4290a_8 : Cases norm_4aaa91f4290a_8 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　本市各级人民政府应当根据本地实际，制定并组织实施年度消防宣传教育计划，宣传消防安全知识，培育消防安全文化，提高全社会的消防安全意识和素质。 -/
def norm_4aaa91f4290a_12 : Norm := ⟨"本市各级人民政府", "根据本地实际，制定并组织实施年度消防宣传教育计划，宣传消防安全知识，培育消防安全文化，提高全社会的消防安全意识和素质", .require⟩
theorem cases_4aaa91f4290a_12 : Cases norm_4aaa91f4290a_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　干部培训机构应当将消防法律法规和消防安全知识纳入培训必修课程，提高参训人员的消防安全意识和消防工作组织协调能力。 -/
def norm_4aaa91f4290a_14 : Norm := ⟨"干部培训机构", "将消防法律法规和消防安全知识纳入培训必修课程，提高参训人员的消防安全意识和消防工作组织协调能力", .require⟩
theorem cases_4aaa91f4290a_14 : Cases norm_4aaa91f4290a_14 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　本市各级人民政府应当加强对农村消防工作的领导，做好农村公共消防设施建设和维护管理工作，提高农村地区火灾预防和扑救能力。 -/
def norm_4aaa91f4290a_17 : Norm := ⟨"本市各级人民政府", "加强对农村消防工作的领导，做好农村公共消防设施建设和维护管理工作，提高农村地区火灾预防和扑救能力", .require⟩
theorem cases_4aaa91f4290a_17 : Cases norm_4aaa91f4290a_17 .aligned .opposed := obligation _ _

/- 《泰州市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0ac244372932
-/
/- 原文节选　第九条　市卫生健康部门应当建立全市统一的献血工作信息平台，连通血站、医疗机构以及医疗保障等相关部门，实现信息发布、采供血安全、医疗临床用血调配和费用核销、应急用血管理信息化。 -/
def norm_75d69d44958f_9 : Norm := ⟨"市卫生健康部门", "建立全市统一的献血工作信息平台，连通血站、医疗机构以及医疗保障等相关部门，实现信息发布、采供血安全、医疗临床用血调配和费用核销、应急用血管理信息化", .require⟩
theorem cases_75d69d44958f_9 : Cases norm_75d69d44958f_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　卫生健康部门应当加强献血法律、法规的宣传，通过多种方式、途径普及献血科学知识，开展预防和控制经血液途径传播疾病的教育活动。 -/
def norm_75d69d44958f_11 : Norm := ⟨"卫生健康部门", "加强献血法律、法规的宣传，通过多种方式、途径普及献血科学知识，开展预防和控制经血液途径传播疾病的教育活动", .require⟩
theorem cases_75d69d44958f_11 : Cases norm_75d69d44958f_11 .aligned .opposed := obligation _ _

/- 《泰州市电力保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5708594131b0
-/
/- 原文节选　第十条　电力企业应当按照相关规划组织实施电力工程建设，并按照规定办理相关审批手续。 -/
def norm_60f694c8ea35_10 : Norm := ⟨"电力企业", "按照相关规划组织实施电力工程建设，并按照规定办理相关审批手续", .require⟩
theorem cases_60f694c8ea35_10 : Cases norm_60f694c8ea35_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　任何单位和个人不得妨碍、阻止电力企业对电力设施进行巡查、维护、抢修。 -/
def norm_60f694c8ea35_20 : Norm := ⟨"任何单位和个人", "妨碍、阻止电力企业对电力设施进行巡查、维护、抢修", .forbid⟩
theorem cases_60f694c8ea35_20 : Cases norm_60f694c8ea35_20 .opposed .aligned := prohibition _ _

/- 原文节选　第二十四条　供电企业应当开展用电安全检查，保障电网运行安全和供用电秩序。 -/
def norm_60f694c8ea35_24 : Norm := ⟨"供电企业", "开展用电安全检查，保障电网运行安全和供用电秩序", .require⟩
theorem cases_60f694c8ea35_24 : Cases norm_60f694c8ea35_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　供电企业应当按时准确抄表。 -/
def norm_60f694c8ea35_29 : Norm := ⟨"供电企业", "按时准确抄表", .require⟩
theorem cases_60f694c8ea35_29 : Cases norm_60f694c8ea35_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　市电力行政管理部门应当组织编制年度有序用电方案，报市人民政府批准后实施，并向社会公布。 -/
def norm_60f694c8ea35_30 : Norm := ⟨"市电力行政管理部门", "组织编制年度有序用电方案，报市人民政府批准后实施，并向社会公布", .require⟩
theorem cases_60f694c8ea35_30 : Cases norm_60f694c8ea35_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　供电企业应当按照有序用电方案，制定具体实施计划，并向同级电力行政管理部门报告有序用电方案实施情况。 -/
def norm_60f694c8ea35_31 : Norm := ⟨"供电企业", "按照有序用电方案，制定具体实施计划，并向同级电力行政管理部门报告有序用电方案实施情况", .require⟩
theorem cases_60f694c8ea35_31 : Cases norm_60f694c8ea35_31 .aligned .opposed := obligation _ _

/- 《泰州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d8f12b4708c
-/
/- 原文节选　第二十六条　市场监督管理部门应当制定年度监督检查计划，依法对电梯生产、使用、维护保养等单位和检验、检测机构实施监督检查，发现违法行为或者事故隐患的，依法及时处理。 -/
def norm_1fbe2c8d7213_26 : Norm := ⟨"市场监督管理部门", "制定年度监督检查计划，依法对电梯生产、使用、维护保养等单位和检验、检测机构实施监督检查，发现违法行为或者事故隐患的，依法及时处理", .require⟩
theorem cases_1fbe2c8d7213_26 : Cases norm_1fbe2c8d7213_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　市场监督管理部门以及其他相关部门和单位应当建立电梯安全投诉和举报制度，公布投诉、举报渠道。 -/
def norm_1fbe2c8d7213_28 : Norm := ⟨"市场监督管理部门以及其他相关部门和单位", "建立电梯安全投诉和举报制度，公布投诉、举报渠道", .require⟩
theorem cases_1fbe2c8d7213_28 : Cases norm_1fbe2c8d7213_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　电梯维护保养单位应当设立二十四小时应急救援电话，服从电梯应急处置平台的指挥调度。 -/
def norm_1fbe2c8d7213_31 : Norm := ⟨"电梯维护保养单位", "设立二十四小时应急救援电话，服从电梯应急处置平台的指挥调度", .require⟩
theorem cases_1fbe2c8d7213_31 : Cases norm_1fbe2c8d7213_31 .aligned .opposed := obligation _ _

/- 《泰州市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97bb20d427ca
-/
/- 原文节选　第十一条　市场监督管理（知识产权）部门应当建立健全专利和标准融合创新机制，支持、指导专利权人将自主专利技术转化为标准。 -/
def norm_d96ca45a26fa_11 : Norm := ⟨"市场监督管理（知识产权）部门", "建立健全专利和标准融合创新机制，支持、指导专利权人将自主专利技术转化为标准", .require⟩
theorem cases_d96ca45a26fa_11 : Cases norm_d96ca45a26fa_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市人民政府应当组织开展地理标志资源普查，建立地理标志资源信息名录。 -/
def norm_d96ca45a26fa_13 : Norm := ⟨"市人民政府", "组织开展地理标志资源普查，建立地理标志资源信息名录", .require⟩
theorem cases_d96ca45a26fa_13 : Cases norm_d96ca45a26fa_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市场监督管理（知识产权）部门应当加强商标保护，将享有较高知名度、具有较大市场影响力以及容易被侵权的注册商标纳入重点保护范围。 -/
def norm_d96ca45a26fa_21 : Norm := ⟨"市场监督管理（知识产权）部门", "加强商标保护，将享有较高知名度、具有较大市场影响力以及容易被侵权的注册商标纳入重点保护范围", .require⟩
theorem cases_d96ca45a26fa_21 : Cases norm_d96ca45a26fa_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　市场监督管理（知识产权）部门应当会同有关部门加强商业秘密保护体系建设，支持、指导企业、高等学校、科研机构等建立符合行业特点和自身技术要求的商业秘密保护机制，通过建立健全保护制度、签订保密协议、加强秘密载体管控等方式保护商业秘密。 -/
def norm_d96ca45a26fa_23 : Norm := ⟨"市场监督管理（知识产权）部门", "会同有关部门加强商业秘密保护体系建设，支持、指导企业、高等学校、科研机构等建立符合行业特点和自身技术要求的商业秘密保护机制，通过建立健全保护制度、签订保密协议、加强秘密载体管控等方式保护商业秘密", .require⟩
theorem cases_d96ca45a26fa_23 : Cases norm_d96ca45a26fa_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　负有知识产权管理职责的部门应当加强互联网、大数据、人工智能、区块链等新领域、新业态的知识产权保护工作，依法查处知识产权违法行为。 -/
def norm_d96ca45a26fa_25 : Norm := ⟨"负有知识产权管理职责的部门", "加强互联网、大数据、人工智能、区块链等新领域、新业态的知识产权保护工作，依法查处知识产权违法行为", .require⟩
theorem cases_d96ca45a26fa_25 : Cases norm_d96ca45a26fa_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　负有知识产权管理职责的部门应当会同有关部门建立产业链知识产权保护机制，推动组建产业链知识产权保护联盟，加强知识产权保护研究和交流合作，通过共享侵权线索、开展联合维权等方式，共同防范知识产权风险。 -/
def norm_d96ca45a26fa_26 : Norm := ⟨"负有知识产权管理职责的部门", "会同有关部门建立产业链知识产权保护机制，推动组建产业链知识产权保护联盟，加强知识产权保护研究和交流合作，通过共享侵权线索、开展联合维权等方式，共同防范知识产权风险", .require⟩
theorem cases_d96ca45a26fa_26 : Cases norm_d96ca45a26fa_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　负有知识产权管理职责的部门和其他有关部门应当建立健全知识产权违法案件线上线下快速协同查处机制，加强对侵权集中领域和易发风险区域的监督检查。 -/
def norm_d96ca45a26fa_28 : Norm := ⟨"负有知识产权管理职责的部门和其他有关部门", "建立健全知识产权违法案件线上线下快速协同查处机制，加强对侵权集中领域和易发风险区域的监督检查", .require⟩
theorem cases_d96ca45a26fa_28 : Cases norm_d96ca45a26fa_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　市场监督管理（知识产权）部门应当会同发展改革、科技、工业和信息化等部门建立健全专利导航制度，围绕本地产业开展专利信息分析，定期发布专利导航成果，为宏观决策、产业规划、企业经营、技术研发和人才管理等活动提供指引。 -/
def norm_d96ca45a26fa_32 : Norm := ⟨"市场监督管理（知识产权）部门", "会同发展改革、科技、工业和信息化等部门建立健全专利导航制度，围绕本地产业开展专利信息分析，定期发布专利导航成果，为宏观决策、产业规划、企业经营、技术研发和人才管理等活动提供指引", .require⟩
theorem cases_d96ca45a26fa_32 : Cases norm_d96ca45a26fa_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　知识产权服务机构应当恪守职业道德和执业规范，依法开展知识产权服务业务。 -/
def norm_d96ca45a26fa_35 : Norm := ⟨"知识产权服务机构", "恪守职业道德和执业规范，依法开展知识产权服务业务", .require⟩
theorem cases_d96ca45a26fa_35 : Cases norm_d96ca45a26fa_35 .aligned .opposed := obligation _ _

/- 《泰州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084fe1dbf36dc
-/
/- 原文节选　第二十一条　绿化保护和管理责任单位应当加强绿化保护和管理工作，根据需要建立组织，配备人员，落实责任。 -/
def norm_737f61e9ffd7_21 : Norm := ⟨"绿化保护和管理责任单位", "加强绿化保护和管理工作，根据需要建立组织，配备人员，落实责任", .require⟩
theorem cases_737f61e9ffd7_21 : Cases norm_737f61e9ffd7_21 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　绿化行政主管部门应当会同相关部门加强城乡绿化的科学研究，推广先进技术，培育和引进优良品种，优化植物配置，建设总量适宜、分布合理、植物多样、景观优美的城乡绿化系统。 -/
def norm_737f61e9ffd7_34 : Norm := ⟨"绿化行政主管部门", "会同相关部门加强城乡绿化的科学研究，推广先进技术，培育和引进优良品种，优化植物配置，建设总量适宜、分布合理、植物多样、景观优美的城乡绿化系统", .require⟩
theorem cases_737f61e9ffd7_34 : Cases norm_737f61e9ffd7_34 .aligned .opposed := obligation _ _

end LocalLaw.Duty
