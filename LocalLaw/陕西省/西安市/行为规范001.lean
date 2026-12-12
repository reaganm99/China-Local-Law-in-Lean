import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《西安市中等职业技术教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f1cf4092a00
-/
/- 原文节选　第三十一条　中等职业教育机构应当有计划地选派教师到高等院校培训。 -/
def norm_ab9b3469abc2_31 : Norm := ⟨"中等职业教育机构", "有计划地选派教师到高等院校培训", .require⟩
theorem cases_ab9b3469abc2_31 : Cases norm_ab9b3469abc2_31 .aligned .opposed := obligation _ _

/- 《西安市地下水条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d40d5fa282b
-/
/- 原文节选　第十六条　取用地下水的单位和个人应当安装符合国家技术标准的取水计量设施，定期检定校准，保证正常运行。 -/
def norm_c565a1d273ee_16 : Norm := ⟨"取用地下水的单位和个人", "安装符合国家技术标准的取水计量设施，定期检定校准，保证正常运行", .require⟩
theorem cases_c565a1d273ee_16 : Cases norm_c565a1d273ee_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　建设单位和个人应当采取有效措施防止地下工程建设对地下水补给、径流、排泄等造成重大不利影响。 -/
def norm_c565a1d273ee_18 : Norm := ⟨"建设单位和个人", "采取有效措施防止地下工程建设对地下水补给、径流、排泄等造成重大不利影响", .require⟩
theorem cases_c565a1d273ee_18 : Cases norm_c565a1d273ee_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市人民政府应当根据地下水水源条件、现有地下水取水工程布局和需要，对地下水应急备用水源进行统一规划。 -/
def norm_c565a1d273ee_25 : Norm := ⟨"市人民政府", "根据地下水水源条件、现有地下水取水工程布局和需要，对地下水应急备用水源进行统一规划", .require⟩
theorem cases_c565a1d273ee_25 : Cases norm_c565a1d273ee_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　区县水行政主管部门应当定期组织开展本行政区域内地下水取水工程核查，对本行政区域内地下水取水工程分类登记，实行信息动态管理，定期将核查结果报送市水行政主管部门。 -/
def norm_c565a1d273ee_29 : Norm := ⟨"区县水行政主管部门", "定期组织开展本行政区域内地下水取水工程核查，对本行政区域内地下水取水工程分类登记，实行信息动态管理，定期将核查结果报送市水行政主管部门", .require⟩
theorem cases_c565a1d273ee_29 : Cases norm_c565a1d273ee_29 .aligned .opposed := obligation _ _

/- 《西安市外商投资企业和私人投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ae6e21a1
-/
/- 原文节选　第四条　外商投资企业和私人投资企业应当依法建立工会组织，开展工会活动。 -/
def norm_8c883f548e4a_4 : Norm := ⟨"外商投资企业和私人投资企业", "依法建立工会组织，开展工会活动", .require⟩
theorem cases_8c883f548e4a_4 : Cases norm_8c883f548e4a_4 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　企业应当依法支持工会的日常工作，为工会办公和组织职工开展活动，提供必要的房屋、设施和活动场所。 -/
def norm_8c883f548e4a_27 : Norm := ⟨"企业", "依法支持工会的日常工作，为工会办公和组织职工开展活动，提供必要的房屋、设施和活动场所", .require⟩
theorem cases_8c883f548e4a_27 : Cases norm_8c883f548e4a_27 .aligned .opposed := obligation _ _

/- 《西安市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d662aa72c93
-/
/- 原文节选　第七条　各单位应当加强对本单位档案的管理，建立健全档案管理制度，为档案工作提供必要的条件，保障依法开展档案工作。 -/
def norm_99e3e5a0c876_7 : Norm := ⟨"各单位", "加强对本单位档案的管理，建立健全档案管理制度，为档案工作提供必要的条件，保障依法开展档案工作", .require⟩
theorem cases_99e3e5a0c876_7 : Cases norm_99e3e5a0c876_7 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　档案工作人员应当接受岗位培训，具备专业知识，忠于职守，保守秘密。 -/
def norm_99e3e5a0c876_12 : Norm := ⟨"档案工作人员", "接受岗位培训，具备专业知识，忠于职守，保守秘密", .require⟩
theorem cases_99e3e5a0c876_12 : Cases norm_99e3e5a0c876_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　档案馆和档案机构应当建立科学的档案保管制度，逐步实现档案保管的规范化、标准化。 -/
def norm_99e3e5a0c876_22 : Norm := ⟨"档案馆和档案机构", "建立科学的档案保管制度，逐步实现档案保管的规范化、标准化", .require⟩
theorem cases_99e3e5a0c876_22 : Cases norm_99e3e5a0c876_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　档案馆和档案机构应当配置适宜安全保存档案的专门库房，配备防火、防盗、防光、防尘、防潮、防磁、防有害生物和防污染等的必要设施，安装报警设备，并与消防报警系统联网。 -/
def norm_99e3e5a0c876_24 : Norm := ⟨"档案馆和档案机构", "配置适宜安全保存档案的专门库房，配备防火、防盗、防光、防尘、防潮、防磁、防有害生物和防污染等的必要设施，安装报警设备，并与消防报警系统联网", .require⟩
theorem cases_99e3e5a0c876_24 : Cases norm_99e3e5a0c876_24 .aligned .opposed := obligation _ _

/- 《西安市灞河重点区域风貌管控条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448dbf4f4086c
-/
/- 原文节选　第五条　市人民政府应当加强对灞河重点区域的风貌管控，建立健全协调机制，解决灞河重点区域风貌管控工作中的重大问题。 -/
def norm_fb8aa0af7602_5 : Norm := ⟨"市人民政府", "加强对灞河重点区域的风貌管控，建立健全协调机制，解决灞河重点区域风貌管控工作中的重大问题", .require⟩
theorem cases_fb8aa0af7602_5 : Cases norm_fb8aa0af7602_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市资源规划主管部门应当加强对灞河重点区域风貌整体性、空间立体性、平面协调性、文脉延续性等方面的规划和管控，突出公共利益需求，对用地性质、开发强度以及平面布局、天际轮廓线、建筑高度、建筑形态、建筑体量、建筑色彩等作出明确规范。 -/
def norm_fb8aa0af7602_7 : Norm := ⟨"市资源规划主管部门", "加强对灞河重点区域风貌整体性、空间立体性、平面协调性、文脉延续性等方面的规划和管控，突出公共利益需求，对用地性质、开发强度以及平面布局、天际轮廓线、建筑高度、建筑形态、建筑体量、建筑色彩等作出明确规范", .require⟩
theorem cases_fb8aa0af7602_7 : Cases norm_fb8aa0af7602_7 .aligned .opposed := obligation _ _

/- 《西安市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913cecd5359c9
-/
/- 原文节选　第十条　科学技术协会和科学技术社会团体应当积极参与科技创新政策的制定，向市、区县人民政府及其有关部门提出科技创新政策建议，并按照章程在促进学术交流、推动科技创新、普及科学技术、开展咨询服务、推进科技创新人才队伍建设、加强科学技术人员自律和维护科学技术人员合法权益等方面发挥作用。 -/
def norm_545fe7bb1520_10 : Norm := ⟨"科学技术协会和科学技术社会团体", "积极参与科技创新政策的制定，向市、区县人民政府及其有关部门提出科技创新政策建议，并按照章程在促进学术交流、推动科技创新、普及科学技术、开展咨询服务、推进科技创新人才队伍建设、加强科学技术人员自律和维护科学技术人员合法权益等方面发挥作用", .require⟩
theorem cases_545fe7bb1520_10 : Cases norm_545fe7bb1520_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市人民政府应当聚焦国家战略和高质量发展需求，加强规划和部署，根据重点产业领域发展需要，加强有组织科研，促进基础研究、应用研究和成果转化融通发展。 -/
def norm_545fe7bb1520_11 : Norm := ⟨"市人民政府", "聚焦国家战略和高质量发展需求，加强规划和部署，根据重点产业领域发展需要，加强有组织科研，促进基础研究、应用研究和成果转化融通发展", .require⟩
theorem cases_545fe7bb1520_11 : Cases norm_545fe7bb1520_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市人民政府应当支持丝路科学城、西部科技创新港等园区聚集国家重大科技基础设施和一流科研机构，建设国家战略科技力量重要承载区、创新要素聚集地、科技创新策源地。 -/
def norm_545fe7bb1520_12 : Norm := ⟨"市人民政府", "支持丝路科学城、西部科技创新港等园区聚集国家重大科技基础设施和一流科研机构，建设国家战略科技力量重要承载区、创新要素聚集地、科技创新策源地", .require⟩
theorem cases_545fe7bb1520_12 : Cases norm_545fe7bb1520_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市人民政府应当加强技术经理人等技术转移人才队伍建设，畅通职业发展和职称晋升通道。 -/
def norm_545fe7bb1520_22 : Norm := ⟨"市人民政府", "加强技术经理人等技术转移人才队伍建设，畅通职业发展和职称晋升通道", .require⟩
theorem cases_545fe7bb1520_22 : Cases norm_545fe7bb1520_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　市人民政府应当按照国家、省有关规定推行职务科技成果所有权、长期使用权和收益权改革，支持高等学校、科研机构深化职务科技成果资产单列管理改革。 -/
def norm_545fe7bb1520_23 : Norm := ⟨"市人民政府", "按照国家、省有关规定推行职务科技成果所有权、长期使用权和收益权改革，支持高等学校、科研机构深化职务科技成果资产单列管理改革", .require⟩
theorem cases_545fe7bb1520_23 : Cases norm_545fe7bb1520_23 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　市人民政府应当完善青年科技创新人才发现、培养、使用、评价机制，设立青年科技人才专项，提高青年科技创新人才担任重点科技任务、重点平台基地、重点攻关项目负责人和享受基本科研经费资助等方面的比例。 -/
def norm_545fe7bb1520_37 : Norm := ⟨"市人民政府", "完善青年科技创新人才发现、培养、使用、评价机制，设立青年科技人才专项，提高青年科技创新人才担任重点科技任务、重点平台基地、重点攻关项目负责人和享受基本科研经费资助等方面的比例", .require⟩
theorem cases_545fe7bb1520_37 : Cases norm_545fe7bb1520_37 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　市工业信息行政部门应当会同财政等部门定期发布首台（套）重大装备、首批次新材料、首版次软件的创新产品应用示范推荐目录，建立健全激励保障机制，支持创新产品的推广应用。 -/
def norm_545fe7bb1520_51 : Norm := ⟨"市工业信息行政部门", "会同财政等部门定期发布首台（套）重大装备、首批次新材料、首版次软件的创新产品应用示范推荐目录，建立健全激励保障机制，支持创新产品的推广应用", .require⟩
theorem cases_545fe7bb1520_51 : Cases norm_545fe7bb1520_51 .aligned .opposed := obligation _ _

/- 原文节选　第五十六条　市人民政府应当促进知识产权的创造和运用，优化知识产权公共服务体系，为科技企业和其他组织获得专家咨询、信息查询、法律服务等提供帮助。 -/
def norm_545fe7bb1520_56 : Norm := ⟨"市人民政府", "促进知识产权的创造和运用，优化知识产权公共服务体系，为科技企业和其他组织获得专家咨询、信息查询、法律服务等提供帮助", .require⟩
theorem cases_545fe7bb1520_56 : Cases norm_545fe7bb1520_56 .aligned .opposed := obligation _ _

/- 原文节选　第五十七条　税务部门应当会同有关部门落实国家促进科技创新的相关税费政策，提供办理减免相关税费的咨询服务和指南，提高税费服务工作水平和效率。 -/
def norm_545fe7bb1520_57 : Norm := ⟨"税务部门", "会同有关部门落实国家促进科技创新的相关税费政策，提供办理减免相关税费的咨询服务和指南，提高税费服务工作水平和效率", .require⟩
theorem cases_545fe7bb1520_57 : Cases norm_545fe7bb1520_57 .aligned .opposed := obligation _ _

/- 原文节选　第五十九条　科学技术主管部门应当推进科研诚信体系建设，建立科技伦理治理机制，营造良好科技创新环境。 -/
def norm_545fe7bb1520_59 : Norm := ⟨"科学技术主管部门", "推进科研诚信体系建设，建立科技伦理治理机制，营造良好科技创新环境", .require⟩
theorem cases_545fe7bb1520_59 : Cases norm_545fe7bb1520_59 .aligned .opposed := obligation _ _

/- 《西安市税收保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e224572110
-/
/- 原文节选　第七条　税务机关应当建立税源综合评价机制，实行税源分级、分类、分项管理。 -/
def norm_a364d2d0eba5_7 : Norm := ⟨"税务机关", "建立税源综合评价机制，实行税源分级、分类、分项管理", .require⟩
theorem cases_a364d2d0eba5_7 : Cases norm_a364d2d0eba5_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　税务机关应当加强涉税信息的收集和运用，开展纳税评估、税源监控、税收征收和税收稽查，防控税收流失。 -/
def norm_a364d2d0eba5_8 : Norm := ⟨"税务机关", "加强涉税信息的收集和运用，开展纳税评估、税源监控、税收征收和税收稽查，防控税收流失", .require⟩
theorem cases_a364d2d0eba5_8 : Cases norm_a364d2d0eba5_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　税务机关应当根据税收征管需要，推广使用税控装置。 -/
def norm_a364d2d0eba5_9 : Norm := ⟨"税务机关", "根据税收征管需要，推广使用税控装置", .require⟩
theorem cases_a364d2d0eba5_9 : Cases norm_a364d2d0eba5_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市财政部门应当建立和完善全市统一的税收保障网络信息平台，实现信息交换和共享。 -/
def norm_a364d2d0eba5_12 : Norm := ⟨"市财政部门", "建立和完善全市统一的税收保障网络信息平台，实现信息交换和共享", .require⟩
theorem cases_a364d2d0eba5_12 : Cases norm_a364d2d0eba5_12 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　税务机关应当建立健全内部监督制约机制，公正执法，文明服务。 -/
def norm_a364d2d0eba5_19 : Norm := ⟨"税务机关", "建立健全内部监督制约机制，公正执法，文明服务", .require⟩
theorem cases_a364d2d0eba5_19 : Cases norm_a364d2d0eba5_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　税务机关应当创新服务方式，改善办税服务设施，优化流程，提高效率，降低税收征纳成本，对偏远地区或者有特殊困难的纳税人提供便利。 -/
def norm_a364d2d0eba5_20 : Norm := ⟨"税务机关", "创新服务方式，改善办税服务设施，优化流程，提高效率，降低税收征纳成本，对偏远地区或者有特殊困难的纳税人提供便利", .require⟩
theorem cases_a364d2d0eba5_20 : Cases norm_a364d2d0eba5_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　税务机关应当广泛宣传税收法律、法规，为纳税人提供纳税咨询服务，做好纳税人、扣缴义务人的纳税辅导。 -/
def norm_a364d2d0eba5_21 : Norm := ⟨"税务机关", "广泛宣传税收法律、法规，为纳税人提供纳税咨询服务，做好纳税人、扣缴义务人的纳税辅导", .require⟩
theorem cases_a364d2d0eba5_21 : Cases norm_a364d2d0eba5_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　税务机关应当依法公开税收政策、办税程序以及服务规范，建立和完善纳税人投诉处理机制，及时、有效化解税收争议。 -/
def norm_a364d2d0eba5_22 : Norm := ⟨"税务机关", "依法公开税收政策、办税程序以及服务规范，建立和完善纳税人投诉处理机制，及时、有效化解税收争议", .require⟩
theorem cases_a364d2d0eba5_22 : Cases norm_a364d2d0eba5_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　税务机关应当加强发票管理，开展发票知识宣传和培训，利用互联网、纳税服务热线等途径，提供发票真伪查询服务。 -/
def norm_a364d2d0eba5_23 : Norm := ⟨"税务机关", "加强发票管理，开展发票知识宣传和培训，利用互联网、纳税服务热线等途径，提供发票真伪查询服务", .require⟩
theorem cases_a364d2d0eba5_23 : Cases norm_a364d2d0eba5_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　税务机关应当支持、指导税务代理行业发展，鼓励、扶持税务代理机构开展涉税鉴证和涉税服务业务。 -/
def norm_a364d2d0eba5_24 : Norm := ⟨"税务机关", "支持、指导税务代理行业发展，鼓励、扶持税务代理机构开展涉税鉴证和涉税服务业务", .require⟩
theorem cases_a364d2d0eba5_24 : Cases norm_a364d2d0eba5_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　税务机关应当接受纳税人、新闻媒体、社会团体等社会各界和公民的监督，提高征税能力和纳税服务水平。 -/
def norm_a364d2d0eba5_27 : Norm := ⟨"税务机关", "接受纳税人、新闻媒体、社会团体等社会各界和公民的监督，提高征税能力和纳税服务水平", .require⟩
theorem cases_a364d2d0eba5_27 : Cases norm_a364d2d0eba5_27 .aligned .opposed := obligation _ _

/- 《西安市股份合作制企业条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fdf1c9c
-/
/- 原文节选　第六条　股份合作制企业必须遵守国家法律法规，其合法权益和正当生产经营活动受法律保护。 -/
def norm_76c98eb6d021_6 : Norm := ⟨"股份合作制企业", "遵守国家法律法规，其合法权益和正当生产经营活动受法律保护", .require⟩
theorem cases_76c98eb6d021_6 : Cases norm_76c98eb6d021_6 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　新建和改建股份合作制企业应当按照谁投资、谁所有、谁收益的原则界定产权。 -/
def norm_76c98eb6d021_11 : Norm := ⟨"新建和改建股份合作制企业", "按照谁投资、谁所有、谁收益的原则界定产权", .require⟩
theorem cases_76c98eb6d021_11 : Cases norm_76c98eb6d021_11 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　股份合作制企业应当向股东签发统一印制的股权证明书。 -/
def norm_76c98eb6d021_17 : Norm := ⟨"股份合作制企业", "向股东签发统一印制的股权证明书", .require⟩
theorem cases_76c98eb6d021_17 : Cases norm_76c98eb6d021_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　股份合作制企业应当设立职工（代表）大会。 -/
def norm_76c98eb6d021_27 : Norm := ⟨"股份合作制企业", "设立职工（代表）大会", .require⟩
theorem cases_76c98eb6d021_27 : Cases norm_76c98eb6d021_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　股份合作制企业应当按照国家有关法律法规的规定制定财务会计制度和内部审计制度。 -/
def norm_76c98eb6d021_28 : Norm := ⟨"股份合作制企业", "按照国家有关法律法规的规定制定财务会计制度和内部审计制度", .require⟩
theorem cases_76c98eb6d021_28 : Cases norm_76c98eb6d021_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　股份合作制企业应当在每一会计年度终了时制作财务会计报告，经依法审查验证，在股东大会上公布，并按规定向政府有关部门报送。 -/
def norm_76c98eb6d021_29 : Norm := ⟨"股份合作制企业", "在每一会计年度终了时制作财务会计报告，经依法审查验证，在股东大会上公布，并按规定向政府有关部门报送", .require⟩
theorem cases_76c98eb6d021_29 : Cases norm_76c98eb6d021_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　股份合作制企业应当按国家有关规定参加社会保险，按时缴纳社会保险费用。 -/
def norm_76c98eb6d021_30 : Norm := ⟨"股份合作制企业", "按国家有关规定参加社会保险，按时缴纳社会保险费用", .require⟩
theorem cases_76c98eb6d021_30 : Cases norm_76c98eb6d021_30 .aligned .opposed := obligation _ _

/- 《西安市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eba1772b49
-/
/- 原文节选　第十五条　公安机关应当将家庭暴力报警纳入110受理范围。 -/
def norm_0e210d04a60f_15 : Norm := ⟨"公安机关", "将家庭暴力报警纳入110受理范围", .require⟩
theorem cases_0e210d04a60f_15 : Cases norm_0e210d04a60f_15 .aligned .opposed := obligation _ _

/- 《西安历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d4cd5922612
-/
/- 原文节选　第七条　市人民政府应当完善西安历史文化名城保护资金筹集机制，通过预算安排以及其他合法渠道筹集保护资金。 -/
def norm_d27836e9ba4b_7 : Norm := ⟨"市人民政府", "完善西安历史文化名城保护资金筹集机制，通过预算安排以及其他合法渠道筹集保护资金", .require⟩
theorem cases_d27836e9ba4b_7 : Cases norm_d27836e9ba4b_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市人民政府应当建立西安历史文化名城保护专家咨询和公众参与机制。 -/
def norm_d27836e9ba4b_8 : Norm := ⟨"市人民政府", "建立西安历史文化名城保护专家咨询和公众参与机制", .require⟩
theorem cases_d27836e9ba4b_8 : Cases norm_d27836e9ba4b_8 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　区县人民政府应当将符合条件的镇、村申报为历史文化名镇、名村。 -/
def norm_d27836e9ba4b_16 : Norm := ⟨"区县人民政府", "将符合条件的镇、村申报为历史文化名镇、名村", .require⟩
theorem cases_d27836e9ba4b_16 : Cases norm_d27836e9ba4b_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市资源规划主管部门应当会同保护对象主管部门，根据保护对象认定和调整情况，编制西安历史文化名城保护对象名录，载明保护对象的名称、位置、建成或者形成时间、保护等级和历史文化价值等内容，并进行动态管理。 -/
def norm_d27836e9ba4b_21 : Norm := ⟨"市资源规划主管部门", "会同保护对象主管部门，根据保护对象认定和调整情况，编制西安历史文化名城保护对象名录，载明保护对象的名称、位置、建成或者形成时间、保护等级和历史文化价值等内容，并进行动态管理", .require⟩
theorem cases_d27836e9ba4b_21 : Cases norm_d27836e9ba4b_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市资源规划主管部门应当会同保护对象主管部门，根据西安历史文化名城保护对象名录，通过采集、整理等方式，归集保护对象档案，建立相关数据库，录入保护对象的历史、权属、测绘信息、利用情况、相关研究成果等信息，推动实现信息共享。 -/
def norm_d27836e9ba4b_22 : Norm := ⟨"市资源规划主管部门", "会同保护对象主管部门，根据西安历史文化名城保护对象名录，通过采集、整理等方式，归集保护对象档案，建立相关数据库，录入保护对象的历史、权属、测绘信息、利用情况、相关研究成果等信息，推动实现信息共享", .require⟩
theorem cases_d27836e9ba4b_22 : Cases norm_d27836e9ba4b_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　任何单位和个人不得损坏、拆除先予保护对象。 -/
def norm_d27836e9ba4b_24 : Norm := ⟨"任何单位和个人", "损坏、拆除先予保护对象", .forbid⟩
theorem cases_d27836e9ba4b_24 : Cases norm_d27836e9ba4b_24 .opposed .aligned := prohibition _ _

/- 原文节选　第四十二条　市人民政府和有关区人民政府应当加强历史城区园林、绿地和广场的保护管理工作，有计划地新建、扩建或者改造口袋公园、街头绿地、休闲广场，增设文化设施，增加行道树木，扩大植被覆盖面积。 -/
def norm_d27836e9ba4b_42 : Norm := ⟨"市人民政府和有关区人民政府", "加强历史城区园林、绿地和广场的保护管理工作，有计划地新建、扩建或者改造口袋公园、街头绿地、休闲广场，增设文化设施，增加行道树木，扩大植被覆盖面积", .require⟩
theorem cases_d27836e9ba4b_42 : Cases norm_d27836e9ba4b_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　市人民政府应当在历史城区周边划定环境协调区，做好环境协调区的城市设计，确保环境协调区建筑高度、体量、风格、色彩与历史城区风貌相协调。 -/
def norm_d27836e9ba4b_43 : Norm := ⟨"市人民政府", "在历史城区周边划定环境协调区，做好环境协调区的城市设计，确保环境协调区建筑高度、体量、风格、色彩与历史城区风貌相协调", .require⟩
theorem cases_d27836e9ba4b_43 : Cases norm_d27836e9ba4b_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　市资源规划主管部门应当会同市文物行政部门，组织编制历史建筑修缮技术规范，明确分类维护修缮措施。 -/
def norm_d27836e9ba4b_44 : Norm := ⟨"市资源规划主管部门", "会同市文物行政部门，组织编制历史建筑修缮技术规范，明确分类维护修缮措施", .require⟩
theorem cases_d27836e9ba4b_44 : Cases norm_d27836e9ba4b_44 .aligned .opposed := obligation _ _

/- 原文节选　第五十七条　市人民政府应当建立自然山水格局、历史文化线路保护协调机制，加强工作联动和资源整合，组织市级有关部门、区县人民政府按照保护规划的要求，逐步修复相关的自然环境与文化景观，促进跨区域历史文化遗产的整体保护和系统展示。 -/
def norm_d27836e9ba4b_57 : Norm := ⟨"市人民政府", "建立自然山水格局、历史文化线路保护协调机制，加强工作联动和资源整合，组织市级有关部门、区县人民政府按照保护规划的要求，逐步修复相关的自然环境与文化景观，促进跨区域历史文化遗产的整体保护和系统展示", .require⟩
theorem cases_d27836e9ba4b_57 : Cases norm_d27836e9ba4b_57 .aligned .opposed := obligation _ _

/- 原文节选　第六十条　保护对象主管部门应当利用视频监控、遥感监测等技术对保护对象进行监测，及时发现、制止和处理破坏保护对象以及擅自设置、移动、涂改、损毁保护标志等违法行为。 -/
def norm_d27836e9ba4b_60 : Norm := ⟨"保护对象主管部门", "利用视频监控、遥感监测等技术对保护对象进行监测，及时发现、制止和处理破坏保护对象以及擅自设置、移动、涂改、损毁保护标志等违法行为", .require⟩
theorem cases_d27836e9ba4b_60 : Cases norm_d27836e9ba4b_60 .aligned .opposed := obligation _ _

/- 原文节选　第六十一条　市人民政府应当每年组织对西安历史文化名城、历史文化街区、历史地段、历史文化名镇、名村、传统村落、历史建筑保护工作进行自评估，形成自评估报告，报省住房和城乡建设主管部门。 -/
def norm_d27836e9ba4b_61 : Norm := ⟨"市人民政府", "每年组织对西安历史文化名城、历史文化街区、历史地段、历史文化名镇、名村、传统村落、历史建筑保护工作进行自评估，形成自评估报告，报省住房和城乡建设主管部门", .require⟩
theorem cases_d27836e9ba4b_61 : Cases norm_d27836e9ba4b_61 .aligned .opposed := obligation _ _

/- 《西安城墙保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601956014ec65531b
-/
/- 原文节选　第八条　市人民政府应当根据城市总体规划和西安历史文化名城保护专项规划编制西安城墙保护规划，征得国务院文物行政部门同意后，经省人民政府批准公布。 -/
def norm_277ff1d04d15_8 : Norm := ⟨"市人民政府", "根据城市总体规划和西安历史文化名城保护专项规划编制西安城墙保护规划，征得国务院文物行政部门同意后，经省人民政府批准公布", .require⟩
theorem cases_277ff1d04d15_8 : Cases norm_277ff1d04d15_8 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市人民政府应当加强护城河水污染治理，采取截污、污水处理和生态补水等综合措施，改善护城河水质。 -/
def norm_277ff1d04d15_14 : Norm := ⟨"市人民政府", "加强护城河水污染治理，采取截污、污水处理和生态补水等综合措施，改善护城河水质", .require⟩
theorem cases_277ff1d04d15_14 : Cases norm_277ff1d04d15_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　西安城墙管理机构应当加强保护范围内园林绿化的管理，建设与城墙景观及环境生态相协调的环城绿化带，不断改善自然环境。 -/
def norm_277ff1d04d15_15 : Norm := ⟨"西安城墙管理机构", "加强保护范围内园林绿化的管理，建设与城墙景观及环境生态相协调的环城绿化带，不断改善自然环境", .require⟩
theorem cases_277ff1d04d15_15 : Cases norm_277ff1d04d15_15 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　任何单位和个人不得非法占有、买卖西安城墙的古城砖、条石、内包夯土、门楣、碑石、擂石及古建构件等文物。 -/
def norm_277ff1d04d15_18 : Norm := ⟨"任何单位和个人", "非法占有、买卖西安城墙的古城砖、条石、内包夯土、门楣、碑石、擂石及古建构件等文物", .forbid⟩
theorem cases_277ff1d04d15_18 : Cases norm_277ff1d04d15_18 .opposed .aligned := prohibition _ _

/- 原文节选　第十九条　西安城墙管理机构应当制定西安城墙安全事故防范预案，加强和完善文物保护安全措施，并接受文物行政部门的监督和管理。 -/
def norm_277ff1d04d15_19 : Norm := ⟨"西安城墙管理机构", "制定西安城墙安全事故防范预案，加强和完善文物保护安全措施，并接受文物行政部门的监督和管理", .require⟩
theorem cases_277ff1d04d15_19 : Cases norm_277ff1d04d15_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　西安城墙管理机构应当加强西安城墙保护的宣传教育，增强全民保护意识，鼓励科学研究，促进文物保护科技成果的推广和应用，提高保护的科学技术水平。 -/
def norm_277ff1d04d15_20 : Norm := ⟨"西安城墙管理机构", "加强西安城墙保护的宣传教育，增强全民保护意识，鼓励科学研究，促进文物保护科技成果的推广和应用，提高保护的科学技术水平", .require⟩
theorem cases_277ff1d04d15_20 : Cases norm_277ff1d04d15_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　西安城墙管理机构应当搜集、整理与西安城墙有关的录音、录像、代表性图片以及其他资料、实物，进行分类保护。 -/
def norm_277ff1d04d15_21 : Norm := ⟨"西安城墙管理机构", "搜集、整理与西安城墙有关的录音、录像、代表性图片以及其他资料、实物，进行分类保护", .require⟩
theorem cases_277ff1d04d15_21 : Cases norm_277ff1d04d15_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　西安城墙管理机构应当统筹规划西安城墙的合理利用，发掘西安城墙文化内涵，鼓励发展相关文化产业，防止过度开发。 -/
def norm_277ff1d04d15_22 : Norm := ⟨"西安城墙管理机构", "统筹规划西安城墙的合理利用，发掘西安城墙文化内涵，鼓励发展相关文化产业，防止过度开发", .require⟩
theorem cases_277ff1d04d15_22 : Cases norm_277ff1d04d15_22 .aligned .opposed := obligation _ _

/- 《西安市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863a953300f65
-/
/- 原文节选　第七条　文物行政部门和开发区管理委员会应当加强文物保护的宣传教育，增强公众文物保护意识。 -/
def norm_01dfc3440344_7 : Norm := ⟨"文物行政部门和开发区管理委员会", "加强文物保护的宣传教育，增强公众文物保护意识", .require⟩
theorem cases_01dfc3440344_7 : Cases norm_01dfc3440344_7 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　区县文物行政部门和开发区管理委员会应当根据一般不可移动文物的保护需要及文物审查委员会提出的保护措施建议，制定具体保护措施，并公告施行。 -/
def norm_01dfc3440344_22 : Norm := ⟨"区县文物行政部门和开发区管理委员会", "根据一般不可移动文物的保护需要及文物审查委员会提出的保护措施建议，制定具体保护措施，并公告施行", .require⟩
theorem cases_01dfc3440344_22 : Cases norm_01dfc3440344_22 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　区县文物行政部门和开发区管理委员会应当对本区域范围内新发现的一般不可移动文物予以登记并公布。 -/
def norm_01dfc3440344_31 : Norm := ⟨"区县文物行政部门和开发区管理委员会", "对本区域范围内新发现的一般不可移动文物予以登记并公布", .require⟩
theorem cases_01dfc3440344_31 : Cases norm_01dfc3440344_31 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　文物行政部门和开发区管理委员会应当会同资源规划、住建等部门，开展对建设、施工、监理等单位及其相关人员的不可移动文物保护宣传和教育工作。 -/
def norm_01dfc3440344_40 : Norm := ⟨"文物行政部门和开发区管理委员会", "会同资源规划、住建等部门，开展对建设、施工、监理等单位及其相关人员的不可移动文物保护宣传和教育工作", .require⟩
theorem cases_01dfc3440344_40 : Cases norm_01dfc3440344_40 .aligned .opposed := obligation _ _

/- 《西安市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944f1cf3943a55
-/
/- 原文节选　第三十三条　学校应当按照国家有关规定投保学生意外伤害校方责任险。 -/
def norm_143a44566586_33 : Norm := ⟨"学校", "按照国家有关规定投保学生意外伤害校方责任险", .require⟩
theorem cases_143a44566586_33 : Cases norm_143a44566586_33 .aligned .opposed := obligation _ _

/- 《西安市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178690326591c46
-/
/- 原文节选　第三条　企业应当建立民主管理制度。 -/
def norm_fbb1087d55a0_3 : Norm := ⟨"企业", "建立民主管理制度", .require⟩
theorem cases_fbb1087d55a0_3 : Cases norm_fbb1087d55a0_3 .aligned .opposed := obligation _ _

/- 原文节选　第七条　企业应当为职工参与企业民主管理提供条件，保障职工依法享有知情权、参与权、表达权和监督权。 -/
def norm_fbb1087d55a0_7 : Norm := ⟨"企业", "为职工参与企业民主管理提供条件，保障职工依法享有知情权、参与权、表达权和监督权", .require⟩
theorem cases_fbb1087d55a0_7 : Cases norm_fbb1087d55a0_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　企业应当建立职工代表大会或者职工大会制度。 -/
def norm_fbb1087d55a0_8 : Norm := ⟨"企业", "建立职工代表大会或者职工大会制度", .require⟩
theorem cases_fbb1087d55a0_8 : Cases norm_fbb1087d55a0_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　职工代表应当由企业的一线职工、技术人员、管理人员、企业负责人和其他方面的职工组成。 -/
def norm_fbb1087d55a0_11 : Norm := ⟨"职工代表", "由企业的一线职工、技术人员、管理人员、企业负责人和其他方面的职工组成", .require⟩
theorem cases_fbb1087d55a0_11 : Cases norm_fbb1087d55a0_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　企业应当建立和实行厂务公开制度。 -/
def norm_fbb1087d55a0_28 : Norm := ⟨"企业", "建立和实行厂务公开制度", .require⟩
theorem cases_fbb1087d55a0_28 : Cases norm_fbb1087d55a0_28 .aligned .opposed := obligation _ _

/- 《西安市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e54c1a5b37c7a
-/
/- 原文节选　第五条　市人民政府应当将会展业发展纳入国民经济和社会发展规划，制定会展业发展规划，优化空间布局，明确“一带一路”国际会展名城建设的阶段性目标。 -/
def norm_e3e6db7db8c6_5 : Norm := ⟨"市人民政府", "将会展业发展纳入国民经济和社会发展规划，制定会展业发展规划，优化空间布局，明确“一带一路”国际会展名城建设的阶段性目标", .require⟩
theorem cases_e3e6db7db8c6_5 : Cases norm_e3e6db7db8c6_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　会展行业组织应当加强行业自律和信用建设，制定行业规范，引导会员规范经营，开展市场研究、人才培训和相关评价评估，促进行业交流与合作，推动行业公平竞争、有序发展。 -/
def norm_e3e6db7db8c6_7 : Norm := ⟨"会展行业组织", "加强行业自律和信用建设，制定行业规范，引导会员规范经营，开展市场研究、人才培训和相关评价评估，促进行业交流与合作，推动行业公平竞争、有序发展", .require⟩
theorem cases_e3e6db7db8c6_7 : Cases norm_e3e6db7db8c6_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市人民政府应当建立协调机制，研究会展业发展的重大事项，协调重大会展活动的组织实施、服务保障等工作。 -/
def norm_e3e6db7db8c6_8 : Norm := ⟨"市人民政府", "建立协调机制，研究会展业发展的重大事项，协调重大会展活动的组织实施、服务保障等工作", .require⟩
theorem cases_e3e6db7db8c6_8 : Cases norm_e3e6db7db8c6_8 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市人民政府应当完善会展活动知识产权保护机制。 -/
def norm_e3e6db7db8c6_12 : Norm := ⟨"市人民政府", "完善会展活动知识产权保护机制", .require⟩
theorem cases_e3e6db7db8c6_12 : Cases norm_e3e6db7db8c6_12 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市会展业行政主管部门应当建立会展业统计制度，研究发展动态，分析会展数据，发布会展业年度报告。 -/
def norm_e3e6db7db8c6_15 : Norm := ⟨"市会展业行政主管部门", "建立会展业统计制度，研究发展动态，分析会展数据，发布会展业年度报告", .require⟩
theorem cases_e3e6db7db8c6_15 : Cases norm_e3e6db7db8c6_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市会展业行政主管部门应当统筹安排、科学编制全市会展活动指导目录，明确会展业发展重点和引导方向。 -/
def norm_e3e6db7db8c6_16 : Norm := ⟨"市会展业行政主管部门", "统筹安排、科学编制全市会展活动指导目录，明确会展业发展重点和引导方向", .require⟩
theorem cases_e3e6db7db8c6_16 : Cases norm_e3e6db7db8c6_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市人民政府应当制定促进会展业发展的扶持政策，安排会展业发展资金，主要用于培育新办会展、引进品牌会展、宣传推介、人才培训、信息化建设等事项。 -/
def norm_e3e6db7db8c6_17 : Norm := ⟨"市人民政府", "制定促进会展业发展的扶持政策，安排会展业发展资金，主要用于培育新办会展、引进品牌会展、宣传推介、人才培训、信息化建设等事项", .require⟩
theorem cases_e3e6db7db8c6_17 : Cases norm_e3e6db7db8c6_17 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市人民政府及其有关部门应当制定政策措施，培育和引进大型会展企业，鼓励会展企业依法通过兼并、收购、联营等形式组建大型会展产业集团。 -/
def norm_e3e6db7db8c6_19 : Norm := ⟨"市人民政府及其有关部门", "制定政策措施，培育和引进大型会展企业，鼓励会展企业依法通过兼并、收购、联营等形式组建大型会展产业集团", .require⟩
theorem cases_e3e6db7db8c6_19 : Cases norm_e3e6db7db8c6_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市人民政府及其有关部门应当积极与国际组织、机构和知名会展公司开展合作，加强与“一带一路”沿线国家的会展交流，推动会展活动互联互办。 -/
def norm_e3e6db7db8c6_21 : Norm := ⟨"市人民政府及其有关部门", "积极与国际组织、机构和知名会展公司开展合作，加强与“一带一路”沿线国家的会展交流，推动会展活动互联互办", .require⟩
theorem cases_e3e6db7db8c6_21 : Cases norm_e3e6db7db8c6_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市会展业行政主管部门应当根据本市会展业发展要求，会同市资源规划主管部门编制会展场馆设施专项规划，纳入国土空间规划，并与城市建设、商贸金融、交通物流、文化旅游、科技教育等规划相衔接。 -/
def norm_e3e6db7db8c6_24 : Norm := ⟨"市会展业行政主管部门", "根据本市会展业发展要求，会同市资源规划主管部门编制会展场馆设施专项规划，纳入国土空间规划，并与城市建设、商贸金融、交通物流、文化旅游、科技教育等规划相衔接", .require⟩
theorem cases_e3e6db7db8c6_24 : Cases norm_e3e6db7db8c6_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　举办单位应当审查参展单位的资质，并与参展单位签订参展合同。 -/
def norm_e3e6db7db8c6_32 : Norm := ⟨"举办单位", "审查参展单位的资质，并与参展单位签订参展合同", .require⟩
theorem cases_e3e6db7db8c6_32 : Cases norm_e3e6db7db8c6_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　举办单位应当加强对参展单位有关知识产权的保护，依法维护权利人合法权益。 -/
def norm_e3e6db7db8c6_33 : Norm := ⟨"举办单位", "加强对参展单位有关知识产权的保护，依法维护权利人合法权益", .require⟩
theorem cases_e3e6db7db8c6_33 : Cases norm_e3e6db7db8c6_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　举办单位应当在会展活动现场设置投诉处理点，并在醒目位置公布商务、市场监管、公安等有关部门的投诉举报电话。 -/
def norm_e3e6db7db8c6_38 : Norm := ⟨"举办单位", "在会展活动现场设置投诉处理点，并在醒目位置公布商务、市场监管、公安等有关部门的投诉举报电话", .require⟩
theorem cases_e3e6db7db8c6_38 : Cases norm_e3e6db7db8c6_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　相关部门应当加强行业信用监管，并按照有关规定将会展活动中产生的相关信息记入信用信息共享平台。 -/
def norm_e3e6db7db8c6_40 : Norm := ⟨"相关部门", "加强行业信用监管，并按照有关规定将会展活动中产生的相关信息记入信用信息共享平台", .require⟩
theorem cases_e3e6db7db8c6_40 : Cases norm_e3e6db7db8c6_40 .aligned .opposed := obligation _ _

/- 《西安市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1173f1ff9
-/
/- 原文节选　第三十一条　市财政部门应当对本市住房公积金的归集、提取和使用情况进行监督，并向西安住房公积金管理委员会通报。 -/
def norm_aa3fb0c3dd9d_31 : Norm := ⟨"市财政部门", "对本市住房公积金的归集、提取和使用情况进行监督，并向西安住房公积金管理委员会通报", .require⟩
theorem cases_aa3fb0c3dd9d_31 : Cases norm_aa3fb0c3dd9d_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　市审计部门应当定期对住房公积金的归集、使用和管理中心的财务收支、管理费用支出情况进行审计监督，定期对住房公积金管理中心负责人进行经济责任审计。 -/
def norm_aa3fb0c3dd9d_32 : Norm := ⟨"市审计部门", "定期对住房公积金的归集、使用和管理中心的财务收支、管理费用支出情况进行审计监督，定期对住房公积金管理中心负责人进行经济责任审计", .require⟩
theorem cases_aa3fb0c3dd9d_32 : Cases norm_aa3fb0c3dd9d_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　西安住房公积金管理委员会应当对管理中心执行住房公积金归集计划、使用计划、增值收益分配方案等实施监督。 -/
def norm_aa3fb0c3dd9d_34 : Norm := ⟨"西安住房公积金管理委员会", "对管理中心执行住房公积金归集计划、使用计划、增值收益分配方案等实施监督", .require⟩
theorem cases_aa3fb0c3dd9d_34 : Cases norm_aa3fb0c3dd9d_34 .aligned .opposed := obligation _ _

/- 《西安市体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f79add58a5ca3
-/
/- 原文节选　第九条　体育活动经营者必须按照核准的经营范围，亮照经营。 -/
def norm_70f79fc066e5_9 : Norm := ⟨"体育活动经营者", "按照核准的经营范围，亮照经营", .require⟩
theorem cases_70f79fc066e5_9 : Cases norm_70f79fc066e5_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　体育经营活动场所接纳消费者不得超出人员容量的限制规定。 -/
def norm_70f79fc066e5_10 : Norm := ⟨"体育经营活动场所接纳消费者", "超出人员容量的限制规定", .forbid⟩
theorem cases_70f79fc066e5_10 : Cases norm_70f79fc066e5_10 .opposed .aligned := prohibition _ _

/- 原文节选　第十八条　体育活动的经营者应当接受体育行政主管部门的监督检查，按照体育行政主管部门的要求，提供有关资料。 -/
def norm_70f79fc066e5_18 : Norm := ⟨"体育活动的经营者", "接受体育行政主管部门的监督检查，按照体育行政主管部门的要求，提供有关资料", .require⟩
theorem cases_70f79fc066e5_18 : Cases norm_70f79fc066e5_18 .aligned .opposed := obligation _ _

/- 《西安市保护消费者合法权益条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017859659a677c5f
-/
/- 原文节选　第二十八条　消费者协会应当开展经常性的法制教育和消费教育，宣传保护消费者合法权益的法律、法规，引导科学合理消费，提高消费者依法护权意识和自我保护能力。 -/
def norm_7193f0a2cdcc_28 : Norm := ⟨"消费者协会", "开展经常性的法制教育和消费教育，宣传保护消费者合法权益的法律、法规，引导科学合理消费，提高消费者依法护权意识和自我保护能力", .require⟩
theorem cases_7193f0a2cdcc_28 : Cases norm_7193f0a2cdcc_28 .aligned .opposed := obligation _ _

/- 《西安市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195601158c91b05
-/
/- 原文节选　第十七条　交通运输主管部门应当根据公共汽车客运发展规划和社会公众出行需求，适时组织客流量调查，合理调整或者开辟公共汽车客运线路、站点和运营时间，提高线网和站点覆盖率，优化公共汽车客运线网。 -/
def norm_deb1de553f84_17 : Norm := ⟨"交通运输主管部门", "根据公共汽车客运发展规划和社会公众出行需求，适时组织客流量调查，合理调整或者开辟公共汽车客运线路、站点和运营时间，提高线网和站点覆盖率，优化公共汽车客运线网", .require⟩
theorem cases_deb1de553f84_17 : Cases norm_deb1de553f84_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　公安机关交通管理部门应当会同交通运输主管部门和运营企业根据城市道路的技术条件、交通流量、出行结构等因素，科学划设公共汽车专用车道和设置优先通行信号系统，完善公共汽车专用车道交通标志、标线，加强专用车道监控管理，保障公共汽车优先通行。 -/
def norm_deb1de553f84_18 : Norm := ⟨"公安机关交通管理部门", "会同交通运输主管部门和运营企业根据城市道路的技术条件、交通流量、出行结构等因素，科学划设公共汽车专用车道和设置优先通行信号系统，完善公共汽车专用车道交通标志、标线，加强专用车道监控管理，保障公共汽车优先通行", .require⟩
theorem cases_deb1de553f84_18 : Cases norm_deb1de553f84_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　交通运输主管部门应当会同公安机关交通管理部门和运营企业根据沿线单位和住宅区分布情况，按照方便乘客、站距合理的原则，科学设置站点位置。 -/
def norm_deb1de553f84_19 : Norm := ⟨"交通运输主管部门", "会同公安机关交通管理部门和运营企业根据沿线单位和住宅区分布情况，按照方便乘客、站距合理的原则，科学设置站点位置", .require⟩
theorem cases_deb1de553f84_19 : Cases norm_deb1de553f84_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　任何单位和个人不得妨碍公共汽车站点使用。 -/
def norm_deb1de553f84_20 : Norm := ⟨"任何单位和个人", "妨碍公共汽车站点使用", .forbid⟩
theorem cases_deb1de553f84_20 : Cases norm_deb1de553f84_20 .opposed .aligned := prohibition _ _

/- 原文节选　第二十三条　市住房建设行政主管部门应当将公共汽车客运车辆购置和公共汽车客运服务设施的建设、维护项目纳入年度城市建设计划。 -/
def norm_deb1de553f84_23 : Norm := ⟨"市住房建设行政主管部门", "将公共汽车客运车辆购置和公共汽车客运服务设施的建设、维护项目纳入年度城市建设计划", .require⟩
theorem cases_deb1de553f84_23 : Cases norm_deb1de553f84_23 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　运营企业应当按照线路特许经营协议制定行车作业计划，如实记录、保存线路运营情况和相关数据，并向交通运输主管部门报送。 -/
def norm_deb1de553f84_35 : Norm := ⟨"运营企业", "按照线路特许经营协议制定行车作业计划，如实记录、保存线路运营情况和相关数据，并向交通运输主管部门报送", .require⟩
theorem cases_deb1de553f84_35 : Cases norm_deb1de553f84_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　运营企业应当按照线路特许经营协议和交通运输主管部门确定的运营服务要求从事线路运营。 -/
def norm_deb1de553f84_36 : Norm := ⟨"运营企业", "按照线路特许经营协议和交通运输主管部门确定的运营服务要求从事线路运营", .require⟩
theorem cases_deb1de553f84_36 : Cases norm_deb1de553f84_36 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　公共汽车客运服务设施管理单位应当健全运营、维护、安全管理制度，定期对场站等服务设施进行维修保养，保证其技术状况、安全性能符合国家和行业标准。 -/
def norm_deb1de553f84_44 : Norm := ⟨"公共汽车客运服务设施管理单位", "健全运营、维护、安全管理制度，定期对场站等服务设施进行维修保养，保证其技术状况、安全性能符合国家和行业标准", .require⟩
theorem cases_deb1de553f84_44 : Cases norm_deb1de553f84_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　运营企业应当落实安全生产主体责任，建立健全企业安全生产管理制度和责任体系，配备专职安全生产管理人员和设施设备，加强从业人员安全教育培训，定期开展安全检查和隐患排查，增强突发事件防范和应急能力，保障公共汽车运营安全。 -/
def norm_deb1de553f84_45 : Norm := ⟨"运营企业", "落实安全生产主体责任，建立健全企业安全生产管理制度和责任体系，配备专职安全生产管理人员和设施设备，加强从业人员安全教育培训，定期开展安全检查和隐患排查，增强突发事件防范和应急能力，保障公共汽车运营安全", .require⟩
theorem cases_deb1de553f84_45 : Cases norm_deb1de553f84_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　交通运输主管部门应当会同有关部门制定公共汽车客运突发事件应急预案，并报本级人民政府批准。 -/
def norm_deb1de553f84_46 : Norm := ⟨"交通运输主管部门", "会同有关部门制定公共汽车客运突发事件应急预案，并报本级人民政府批准", .require⟩
theorem cases_deb1de553f84_46 : Cases norm_deb1de553f84_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　交通运输主管部门应当会同有关部门，定期进行安全检查，督促运营企业及时采取措施消除安全隐患。 -/
def norm_deb1de553f84_49 : Norm := ⟨"交通运输主管部门", "会同有关部门，定期进行安全检查，督促运营企业及时采取措施消除安全隐患", .require⟩
theorem cases_deb1de553f84_49 : Cases norm_deb1de553f84_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　市人民政府应当建立公共汽车客运管理联席会议制度，研究、协调、解决涉及公共汽车客运的重大事项和相关问题。 -/
def norm_deb1de553f84_53 : Norm := ⟨"市人民政府", "建立公共汽车客运管理联席会议制度，研究、协调、解决涉及公共汽车客运的重大事项和相关问题", .require⟩
theorem cases_deb1de553f84_53 : Cases norm_deb1de553f84_53 .aligned .opposed := obligation _ _

/- 原文节选　第五十七条　交通运输主管部门应当建立运营企业服务质量考核制度，定期对运营企业的服务质量进行考核并向社会公布，考核结果作为相关部门评价运营企业运营绩效、发放政府补贴和线路运营权准入与退出的主要依据。 -/
def norm_deb1de553f84_57 : Norm := ⟨"交通运输主管部门", "建立运营企业服务质量考核制度，定期对运营企业的服务质量进行考核并向社会公布，考核结果作为相关部门评价运营企业运营绩效、发放政府补贴和线路运营权准入与退出的主要依据", .require⟩
theorem cases_deb1de553f84_57 : Cases norm_deb1de553f84_57 .aligned .opposed := obligation _ _

/- 原文节选　第五十八条　交通运输主管部门应当统筹推进公交智能化建设，推进信息技术在公共汽车运营管理、服务监督和行业管理等方面的应用，重点建设公众出行信息服务系统、车辆运营调度管理系统、安全监控系统和应急处置系统。 -/
def norm_deb1de553f84_58 : Norm := ⟨"交通运输主管部门", "统筹推进公交智能化建设，推进信息技术在公共汽车运营管理、服务监督和行业管理等方面的应用，重点建设公众出行信息服务系统、车辆运营调度管理系统、安全监控系统和应急处置系统", .require⟩
theorem cases_deb1de553f84_58 : Cases norm_deb1de553f84_58 .aligned .opposed := obligation _ _

/- 原文节选　第五十九条　交通运输主管部门应当加强对公共汽车运营活动的监督检查。 -/
def norm_deb1de553f84_59 : Norm := ⟨"交通运输主管部门", "加强对公共汽车运营活动的监督检查", .require⟩
theorem cases_deb1de553f84_59 : Cases norm_deb1de553f84_59 .aligned .opposed := obligation _ _

/- 《西安市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ff720e129c
-/
/- 原文节选　第九条　公园相关行业协会应当建立健全行业自律制度，加强行业培训和交流，协助公园行政主管部门开展行业监督管理，促进公园事业健康发展。 -/
def norm_429505fb179b_9 : Norm := ⟨"公园相关行业协会", "建立健全行业自律制度，加强行业培训和交流，协助公园行政主管部门开展行业监督管理，促进公园事业健康发展", .require⟩
theorem cases_429505fb179b_9 : Cases norm_429505fb179b_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市公园行政主管部门应当会同市资源规划主管部门，依据本市国民经济和社会发展规划、城市总体规划、土地利用总体规划和绿地系统规划组织编制本市公园建设与保护专项规划，经市人民政府批准后，由资源规划主管部门纳入城乡规划。 -/
def norm_429505fb179b_11 : Norm := ⟨"市公园行政主管部门", "会同市资源规划主管部门，依据本市国民经济和社会发展规划、城市总体规划、土地利用总体规划和绿地系统规划组织编制本市公园建设与保护专项规划，经市人民政府批准后，由资源规划主管部门纳入城乡规划", .require⟩
theorem cases_429505fb179b_11 : Cases norm_429505fb179b_11 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　公园管理单位应当利用先进的科技手段，建立综合服务管理数字平台，实现信息公开和动态监管，提高公园服务质量。 -/
def norm_429505fb179b_42 : Norm := ⟨"公园管理单位", "利用先进的科技手段，建立综合服务管理数字平台，实现信息公开和动态监管，提高公园服务质量", .require⟩
theorem cases_429505fb179b_42 : Cases norm_429505fb179b_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　公园管理单位应当建立和完善安全管理制度，公开服务监督电话，并在公园主要园路、活动广场、出入口等处设置视频监控设备。 -/
def norm_429505fb179b_44 : Norm := ⟨"公园管理单位", "建立和完善安全管理制度，公开服务监督电话，并在公园主要园路、活动广场、出入口等处设置视频监控设备", .require⟩
theorem cases_429505fb179b_44 : Cases norm_429505fb179b_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　公园管理单位应当制定应急预案，并定期组织演练。 -/
def norm_429505fb179b_46 : Norm := ⟨"公园管理单位", "制定应急预案，并定期组织演练", .require⟩
theorem cases_429505fb179b_46 : Cases norm_429505fb179b_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　公园管理单位应当制定防汛预案，储备防汛物资，配合水行政主管部门对具有防洪排涝功能的公园湖泊进行防汛调度，在气象主管机构发布暴雨预警信号后，立即启动防汛预案。 -/
def norm_429505fb179b_49 : Norm := ⟨"公园管理单位", "制定防汛预案，储备防汛物资，配合水行政主管部门对具有防洪排涝功能的公园湖泊进行防汛调度，在气象主管机构发布暴雨预警信号后，立即启动防汛预案", .require⟩
theorem cases_429505fb179b_49 : Cases norm_429505fb179b_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　公园管理单位应当严格限制车辆进入公园。 -/
def norm_429505fb179b_51 : Norm := ⟨"公园管理单位", "严格限制车辆进入公园", .require⟩
theorem cases_429505fb179b_51 : Cases norm_429505fb179b_51 .aligned .opposed := obligation _ _

/- 《西安市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448dbf65d6c78
-/
/- 原文节选　第十条　市民政部门应当会同市资源规划部门，根据经济社会发展水平、人口老龄化发展趋势和养老服务需求，编制养老服务设施专项规划，报市人民政府批准后组织实施。 -/
def norm_9d9c457ca49c_10 : Norm := ⟨"市民政部门", "会同市资源规划部门，根据经济社会发展水平、人口老龄化发展趋势和养老服务需求，编制养老服务设施专项规划，报市人民政府批准后组织实施", .require⟩
theorem cases_9d9c457ca49c_10 : Cases norm_9d9c457ca49c_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市人民政府应当将养老服务设施建设用地纳入国土空间规划，优先安排养老服务设施建设用地。 -/
def norm_9d9c457ca49c_11 : Norm := ⟨"市人民政府", "将养老服务设施建设用地纳入国土空间规划，优先安排养老服务设施建设用地", .require⟩
theorem cases_9d9c457ca49c_11 : Cases norm_9d9c457ca49c_11 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　区县人民政府应当通过新建、改建、扩建和租赁等方式加强镇街养老综合服务中心、农村互助幸福院、农村敬老院等养老服务设施建设。 -/
def norm_9d9c457ca49c_16 : Norm := ⟨"区县人民政府", "通过新建、改建、扩建和租赁等方式加强镇街养老综合服务中心、农村互助幸福院、农村敬老院等养老服务设施建设", .require⟩
theorem cases_9d9c457ca49c_16 : Cases norm_9d9c457ca49c_16 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　任何单位和个人不得擅自改变养老服务设施用途或者拆除、侵占、破坏养老服务设施。 -/
def norm_9d9c457ca49c_19 : Norm := ⟨"任何单位和个人", "擅自改变养老服务设施用途或者拆除、侵占、破坏养老服务设施", .forbid⟩
theorem cases_9d9c457ca49c_19 : Cases norm_9d9c457ca49c_19 .opposed .aligned := prohibition _ _

/- 原文节选　第三十一条　设立养老机构应当符合国家有关规定，依法办理登记手续，并向民政部门备案。 -/
def norm_9d9c457ca49c_31 : Norm := ⟨"设立养老机构", "符合国家有关规定，依法办理登记手续，并向民政部门备案", .require⟩
theorem cases_9d9c457ca49c_31 : Cases norm_9d9c457ca49c_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　设立养老机构应当符合养老机构相关规范和技术标准，符合环境保护、消防安全、卫生防疫、食品安全等要求，具备适应老年人生活需求的居住用房、医疗康复用房、公共服务用房和室内外活动场所，并配备适合老年人安全保护要求的设施设备及用具。 -/
def norm_9d9c457ca49c_32 : Norm := ⟨"设立养老机构", "符合养老机构相关规范和技术标准，符合环境保护、消防安全、卫生防疫、食品安全等要求，具备适应老年人生活需求的居住用房、医疗康复用房、公共服务用房和室内外活动场所，并配备适合老年人安全保护要求的设施设备及用具", .require⟩
theorem cases_9d9c457ca49c_32 : Cases norm_9d9c457ca49c_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　养老机构应当按照国家标准、规定以及服务协议为老年人提供集中住宿、生活照料、康复护理、精神慰藉、文化娱乐等服务。 -/
def norm_9d9c457ca49c_33 : Norm := ⟨"养老机构", "按照国家标准、规定以及服务协议为老年人提供集中住宿、生活照料、康复护理、精神慰藉、文化娱乐等服务", .require⟩
theorem cases_9d9c457ca49c_33 : Cases norm_9d9c457ca49c_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　养老机构应当建立入住评估制度，做好老年人健康状况评估，根据老年人的生活自理能力，实施分级分类服务。 -/
def norm_9d9c457ca49c_35 : Norm := ⟨"养老机构", "建立入住评估制度，做好老年人健康状况评估，根据老年人的生活自理能力，实施分级分类服务", .require⟩
theorem cases_9d9c457ca49c_35 : Cases norm_9d9c457ca49c_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　养老机构应当参照国家统一的养老机构服务合同示范文本，与老年人或者其代理人签订服务合同，明确权利、义务，保障双方合法权益。 -/
def norm_9d9c457ca49c_36 : Norm := ⟨"养老机构", "参照国家统一的养老机构服务合同示范文本，与老年人或者其代理人签订服务合同，明确权利、义务，保障双方合法权益", .require⟩
theorem cases_9d9c457ca49c_36 : Cases norm_9d9c457ca49c_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　养老机构应当配备与服务、运营相适应的从业人员。 -/
def norm_9d9c457ca49c_38 : Norm := ⟨"养老机构", "配备与服务、运营相适应的从业人员", .require⟩
theorem cases_9d9c457ca49c_38 : Cases norm_9d9c457ca49c_38 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　养老机构应当按照国家和省、市有关规定建立健全安全、消防、卫生、食品药品、设施设备等安全管理制度，配备安全管理人员，定期开展安全检查，及时消除安全隐患。 -/
def norm_9d9c457ca49c_39 : Norm := ⟨"养老机构", "按照国家和省、市有关规定建立健全安全、消防、卫生、食品药品、设施设备等安全管理制度，配备安全管理人员，定期开展安全检查，及时消除安全隐患", .require⟩
theorem cases_9d9c457ca49c_39 : Cases norm_9d9c457ca49c_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　医疗保障部门应当完善老年人就医的基本医疗保险政策，根据经济发展水平提高医疗保险报销标准，优化报销程序和结算方式。 -/
def norm_9d9c457ca49c_49 : Norm := ⟨"医疗保障部门", "完善老年人就医的基本医疗保险政策，根据经济发展水平提高医疗保险报销标准，优化报销程序和结算方式", .require⟩
theorem cases_9d9c457ca49c_49 : Cases norm_9d9c457ca49c_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十四条　卫生健康和人社部门应当建立执业绿色通道，鼓励支持符合条件的执业医师、注册护士和医技人员等专业技术人员到养老机构设立的医疗机构执业，在执业资格、注册考核、职称评定以及职业技能鉴定等方面享受与其他医疗机构内执业的同类专业技术人员同等待遇。 -/
def norm_9d9c457ca49c_54 : Norm := ⟨"卫生健康和人社部门", "建立执业绿色通道，鼓励支持符合条件的执业医师、注册护士和医技人员等专业技术人员到养老机构设立的医疗机构执业，在执业资格、注册考核、职称评定以及职业技能鉴定等方面享受与其他医疗机构内执业的同类专业技术人员同等待遇", .require⟩
theorem cases_9d9c457ca49c_54 : Cases norm_9d9c457ca49c_54 .aligned .opposed := obligation _ _

/- 原文节选　第六十五条　市民政部门应当会同市市场监管部门制定养老服务规范，规范养老服务行为。 -/
def norm_9d9c457ca49c_65 : Norm := ⟨"市民政部门", "会同市市场监管部门制定养老服务规范，规范养老服务行为", .require⟩
theorem cases_9d9c457ca49c_65 : Cases norm_9d9c457ca49c_65 .aligned .opposed := obligation _ _

/- 原文节选　第六十六条　民政部门应当加强养老服务信用评价体系建设，建立养老机构、居家社区养老服务组织及其从业人员的诚信记录和信息共享机制，并通过公共信用信息平台和养老服务信息平台予以公开，接受社会查询。 -/
def norm_9d9c457ca49c_66 : Norm := ⟨"民政部门", "加强养老服务信用评价体系建设，建立养老机构、居家社区养老服务组织及其从业人员的诚信记录和信息共享机制，并通过公共信用信息平台和养老服务信息平台予以公开，接受社会查询", .require⟩
theorem cases_9d9c457ca49c_66 : Cases norm_9d9c457ca49c_66 .aligned .opposed := obligation _ _

/- 原文节选　第六十七条　民政部门应当建立健全养老机构、居家社区养老服务组织的养老服务评估制度，定期组织第三方专业机构对人员配备、设施设备条件、管理水平、服务质量、服务对象满意度、社会信誉等事项进行综合评估。 -/
def norm_9d9c457ca49c_67 : Norm := ⟨"民政部门", "建立健全养老机构、居家社区养老服务组织的养老服务评估制度，定期组织第三方专业机构对人员配备、设施设备条件、管理水平、服务质量、服务对象满意度、社会信誉等事项进行综合评估", .require⟩
theorem cases_9d9c457ca49c_67 : Cases norm_9d9c457ca49c_67 .aligned .opposed := obligation _ _

/- 《西安市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dcc1283
-/
/- 原文节选　第五条　市人民政府应当将本市出租汽车行业发展纳入城市综合交通体系发展规划，促进城市交通科学发展。 -/
def norm_64a2967834fa_5 : Norm := ⟨"市人民政府", "将本市出租汽车行业发展纳入城市综合交通体系发展规划，促进城市交通科学发展", .require⟩
theorem cases_64a2967834fa_5 : Cases norm_64a2967834fa_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　市人民政府应当建立出租汽车行业监管综合协调机制，实现部门联动、信息共享。 -/
def norm_64a2967834fa_6 : Norm := ⟨"市人民政府", "建立出租汽车行业监管综合协调机制，实现部门联动、信息共享", .require⟩
theorem cases_64a2967834fa_6 : Cases norm_64a2967834fa_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市交通运输主管部门应当建立出租汽车运力总量调控机制。 -/
def norm_64a2967834fa_7 : Norm := ⟨"市交通运输主管部门", "建立出租汽车运力总量调控机制", .require⟩
theorem cases_64a2967834fa_7 : Cases norm_64a2967834fa_7 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　出租汽车经营者应当定期对车辆进行检修、保养，保证车辆行驶安全。 -/
def norm_64a2967834fa_25 : Norm := ⟨"出租汽车经营者", "定期对车辆进行检修、保养，保证车辆行驶安全", .require⟩
theorem cases_64a2967834fa_25 : Cases norm_64a2967834fa_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　出租汽车行业管理机构应当建立先进的服务管理信息系统，完善服务质量信誉考核体系，为出租汽车经营者、驾驶员提供文明、高效服务。 -/
def norm_64a2967834fa_39 : Norm := ⟨"出租汽车行业管理机构", "建立先进的服务管理信息系统，完善服务质量信誉考核体系，为出租汽车经营者、驾驶员提供文明、高效服务", .require⟩
theorem cases_64a2967834fa_39 : Cases norm_64a2967834fa_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　出租汽车行业管理机构应当建立出租汽车经营者及驾驶员从业服务档案，实行计分管理，进行服务质量信誉考核。 -/
def norm_64a2967834fa_41 : Norm := ⟨"出租汽车行业管理机构", "建立出租汽车经营者及驾驶员从业服务档案，实行计分管理，进行服务质量信誉考核", .require⟩
theorem cases_64a2967834fa_41 : Cases norm_64a2967834fa_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　出租汽车行业管理机构应当对出租汽车营运情况进行监督、检查。 -/
def norm_64a2967834fa_42 : Norm := ⟨"出租汽车行业管理机构", "对出租汽车营运情况进行监督、检查", .require⟩
theorem cases_64a2967834fa_42 : Cases norm_64a2967834fa_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　公安机关应当按照有关规定做好出租汽车行业相关资料的登记备案工作，建立和完善出租汽车行业治安管理制度，指导和监督出租汽车经营者、驾驶员做好安全防范工作。 -/
def norm_64a2967834fa_47 : Norm := ⟨"公安机关", "按照有关规定做好出租汽车行业相关资料的登记备案工作，建立和完善出租汽车行业治安管理制度，指导和监督出租汽车经营者、驾驶员做好安全防范工作", .require⟩
theorem cases_64a2967834fa_47 : Cases norm_64a2967834fa_47 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　出租汽车行业管理机构应当对经营管理、文明服务成绩显著的和拾金不昧、救死扶伤、扶残助残、见义勇为等方面事迹突出的，予以表彰奖励。 -/
def norm_64a2967834fa_48 : Norm := ⟨"出租汽车行业管理机构", "对经营管理、文明服务成绩显著的和拾金不昧、救死扶伤、扶残助残、见义勇为等方面事迹突出的，予以表彰奖励", .require⟩
theorem cases_64a2967834fa_48 : Cases norm_64a2967834fa_48 .aligned .opposed := obligation _ _

/- 《西安市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860bb8e4aa3e61
-/
/- 原文节选　第六条　商务主管部门应当加强对餐饮行业的管理，建立健全餐饮行业服务规范，推广普及相关国家标准、地方标准、行业标准，指导餐饮行业协会做好反餐饮浪费工作，会同市场监督管理部门等建立餐饮行业反餐饮浪费制度规范。 -/
def norm_c8d13dc5f9ba_6 : Norm := ⟨"商务主管部门", "加强对餐饮行业的管理，建立健全餐饮行业服务规范，推广普及相关国家标准、地方标准、行业标准，指导餐饮行业协会做好反餐饮浪费工作，会同市场监督管理部门等建立餐饮行业反餐饮浪费制度规范", .require⟩
theorem cases_c8d13dc5f9ba_6 : Cases norm_c8d13dc5f9ba_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　精神文明建设指导机构应当组织开展反餐饮浪费宣传教育，将反餐饮浪费纳入市民文明公约，将餐饮浪费治理情况纳入本级文明村镇、文明社区、文明单位、文明校园、文明家庭等群众性精神文明创建活动的考评内容。 -/
def norm_c8d13dc5f9ba_7 : Norm := ⟨"精神文明建设指导机构", "组织开展反餐饮浪费宣传教育，将反餐饮浪费纳入市民文明公约，将餐饮浪费治理情况纳入本级文明村镇、文明社区、文明单位、文明校园、文明家庭等群众性精神文明创建活动的考评内容", .require⟩
theorem cases_c8d13dc5f9ba_7 : Cases norm_c8d13dc5f9ba_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　基层群众性自治组织应当推进移风易俗，倡导传统节庆、婚丧嫁娶、家庭聚会等节俭用餐，抵制相互攀比、大操大办、铺张浪费。 -/
def norm_c8d13dc5f9ba_8 : Norm := ⟨"基层群众性自治组织", "推进移风易俗，倡导传统节庆、婚丧嫁娶、家庭聚会等节俭用餐，抵制相互攀比、大操大办、铺张浪费", .require⟩
theorem cases_c8d13dc5f9ba_8 : Cases norm_c8d13dc5f9ba_8 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　设有食堂的单位应当建立健全食堂用餐管理规范和监督检查制度，制定、实施防止食品浪费措施，安排专人日常监督检查，及时对浪费行为给予批评教育。 -/
def norm_c8d13dc5f9ba_19 : Norm := ⟨"设有食堂的单位", "建立健全食堂用餐管理规范和监督检查制度，制定、实施防止食品浪费措施，安排专人日常监督检查，及时对浪费行为给予批评教育", .require⟩
theorem cases_c8d13dc5f9ba_19 : Cases norm_c8d13dc5f9ba_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　个人应当树立文明、健康、理性、绿色的消费理念，根据个人健康状况、饮食习惯和用餐需求合理点餐、文明用餐、打包剩餐，自觉抵制讲排场、比阔气、搞攀比等陋习。 -/
def norm_c8d13dc5f9ba_25 : Norm := ⟨"个人", "树立文明、健康、理性、绿色的消费理念，根据个人健康状况、饮食习惯和用餐需求合理点餐、文明用餐、打包剩餐，自觉抵制讲排场、比阔气、搞攀比等陋习", .require⟩
theorem cases_c8d13dc5f9ba_25 : Cases norm_c8d13dc5f9ba_25 .aligned .opposed := obligation _ _

/- 《西安市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f796f22df7e09
-/
/- 原文节选　第九条　市古树名木保护行政管理部门应当组织专家对古树名木进行普查鉴定，经市绿化委员会审查确认后，报市人民政府公布。 -/
def norm_61d81efdf0f2_9 : Norm := ⟨"市古树名木保护行政管理部门", "组织专家对古树名木进行普查鉴定，经市绿化委员会审查确认后，报市人民政府公布", .require⟩
theorem cases_61d81efdf0f2_9 : Cases norm_61d81efdf0f2_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市古树名木保护行政管理部门应当对公布的古树名木建立档案，设立标志，标明树木编号、名称、学名、科目、树龄、保护级别等内容，并制定具体的养护管理办法和技术措施。 -/
def norm_61d81efdf0f2_11 : Norm := ⟨"市古树名木保护行政管理部门", "对公布的古树名木建立档案，设立标志，标明树木编号、名称、学名、科目、树龄、保护级别等内容，并制定具体的养护管理办法和技术措施", .require⟩
theorem cases_61d81efdf0f2_11 : Cases norm_61d81efdf0f2_11 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　古树名木保护行政管理部门应当对古树名木划定保护范围。 -/
def norm_61d81efdf0f2_17 : Norm := ⟨"古树名木保护行政管理部门", "对古树名木划定保护范围", .require⟩
theorem cases_61d81efdf0f2_17 : Cases norm_61d81efdf0f2_17 .aligned .opposed := obligation _ _

/- 《西安市周丰镐、秦阿房宫、汉长安城和唐大明宫遗址保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ffa476af922c4
-/
/- 原文节选　第四条　市人民政府及遗址所在地的人民政府应当把遗址的保护管理纳入国民经济和社会发展计划，做到有效保护与科学利用相结合，继承历史文化遗产与发展经济相结合，专业管理与群众管理相结合。 -/
def norm_ae25c5f531da_4 : Norm := ⟨"市人民政府及遗址所在地的人民政府", "把遗址的保护管理纳入国民经济和社会发展计划，做到有效保护与科学利用相结合，继承历史文化遗产与发展经济相结合，专业管理与群众管理相结合", .require⟩
theorem cases_ae25c5f531da_4 : Cases norm_ae25c5f531da_4 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市人民政府应当组织社会财力设立遗址保护基金。 -/
def norm_ae25c5f531da_10 : Norm := ⟨"市人民政府", "组织社会财力设立遗址保护基金", .require⟩
theorem cases_ae25c5f531da_10 : Cases norm_ae25c5f531da_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市人民政府及遗址所在地的各级人民政府应当根据城市总体规划，鼓励、支持在遗址保护范围和建设控制地带内从事有利于遗址保护的绿化、种植和旅游事业，提倡和支持在遗址保护范围内开发展示遗址格局和风貌、陈列出土文物、宣传历史文化等内容的项目。 -/
def norm_ae25c5f531da_20 : Norm := ⟨"市人民政府及遗址所在地的各级人民政府", "根据城市总体规划，鼓励、支持在遗址保护范围和建设控制地带内从事有利于遗址保护的绿化、种植和旅游事业，提倡和支持在遗址保护范围内开发展示遗址格局和风貌、陈列出土文物、宣传历史文化等内容的项目", .require⟩
theorem cases_ae25c5f531da_20 : Cases norm_ae25c5f531da_20 .aligned .opposed := obligation _ _

/- 《西安市土地储备条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ffa47d2eb1a7e
-/
/- 原文节选　第十一条　土地储备机构应当按照资源规划、住建、城管等部门的要求，对储备的地块进行综合整理，使其达到供应条件。 -/
def norm_24c136789d16_11 : Norm := ⟨"土地储备机构", "按照资源规划、住建、城管等部门的要求，对储备的地块进行综合整理，使其达到供应条件", .require⟩
theorem cases_24c136789d16_11 : Cases norm_24c136789d16_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　资源规划主管部门应当将储备土地供应信息向社会公布。 -/
def norm_24c136789d16_12 : Norm := ⟨"资源规划主管部门", "将储备土地供应信息向社会公布", .require⟩
theorem cases_24c136789d16_12 : Cases norm_24c136789d16_12 .aligned .opposed := obligation _ _

/- 《西安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913a7eb30025f
-/
/- 原文节选　第十三条　市人民政府应当加强立法建议项目征集和立法规划、立法计划执行的组织协调。 -/
def norm_3c64ec771c33_13 : Norm := ⟨"市人民政府", "加强立法建议项目征集和立法规划、立法计划执行的组织协调", .require⟩
theorem cases_3c64ec771c33_13 : Cases norm_3c64ec771c33_13 .aligned .opposed := obligation _ _

/- 原文节选　第六十五条　市人民代表大会常务委员会工作机构应当在立项、调研、起草、审议、公布、实施等各个环节，适时组织开展立法宣传工作，通过多种形式发布立法信息、介绍立法情况、回应社会关切。 -/
def norm_3c64ec771c33_65 : Norm := ⟨"市人民代表大会常务委员会工作机构", "在立项、调研、起草、审议、公布、实施等各个环节，适时组织开展立法宣传工作，通过多种形式发布立法信息、介绍立法情况、回应社会关切", .require⟩
theorem cases_3c64ec771c33_65 : Cases norm_3c64ec771c33_65 .aligned .opposed := obligation _ _

/- 原文节选　第六十八条　市人民代表大会常务委员会法制工作委员会应当与市人民政府司法行政部门建立立法工作会商机制，就法规立项、起草、审议环节中的重大事项、意见分歧、工作进度等进行会商。 -/
def norm_3c64ec771c33_68 : Norm := ⟨"市人民代表大会常务委员会法制工作委员会", "与市人民政府司法行政部门建立立法工作会商机制，就法规立项、起草、审议环节中的重大事项、意见分歧、工作进度等进行会商", .require⟩
theorem cases_3c64ec771c33_68 : Cases norm_3c64ec771c33_68 .aligned .opposed := obligation _ _

/- 原文节选　第六十九条　市人民代表大会常务委员会应当建立市人民代表大会代表参与立法工作制度、立法专家咨询制度、立法协商制度和基层立法联系点制度，健全立法工作与社会公众的沟通机制。 -/
def norm_3c64ec771c33_69 : Norm := ⟨"市人民代表大会常务委员会", "建立市人民代表大会代表参与立法工作制度、立法专家咨询制度、立法协商制度和基层立法联系点制度，健全立法工作与社会公众的沟通机制", .require⟩
theorem cases_3c64ec771c33_69 : Cases norm_3c64ec771c33_69 .aligned .opposed := obligation _ _

/- 原文节选　第七十条　市人民代表大会及其常务委员会应当加强专门委员会和常务委员会工作机构的立法能力建设，推进立法人才队伍的专业化。 -/
def norm_3c64ec771c33_70 : Norm := ⟨"市人民代表大会及其常务委员会", "加强专门委员会和常务委员会工作机构的立法能力建设，推进立法人才队伍的专业化", .require⟩
theorem cases_3c64ec771c33_70 : Cases norm_3c64ec771c33_70 .aligned .opposed := obligation _ _

/- 原文节选　第八十六条　制定机关应当根据维护法制统一的原则和改革发展的需要，采取即时清理与全面清理、专项清理相结合的方法，组织开展地方性法规、政府规章和其他规范性文件的清理工作。 -/
def norm_3c64ec771c33_86 : Norm := ⟨"制定机关", "根据维护法制统一的原则和改革发展的需要，采取即时清理与全面清理、专项清理相结合的方法，组织开展地方性法规、政府规章和其他规范性文件的清理工作", .require⟩
theorem cases_3c64ec771c33_86 : Cases norm_3c64ec771c33_86 .aligned .opposed := obligation _ _

/- 原文节选　第八十七条　市人民政府司法行政部门和负责组织法规实施的单位应当根据国家、省重大改革和政策调整，法律、行政法规、省地方性法规的变动情况，及时对法规进行研究，提出是否修改或者废止的意见和建议。 -/
def norm_3c64ec771c33_87 : Norm := ⟨"市人民政府司法行政部门和负责组织法规实施的单位", "根据国家、省重大改革和政策调整，法律、行政法规、省地方性法规的变动情况，及时对法规进行研究，提出是否修改或者废止的意见和建议", .require⟩
theorem cases_3c64ec771c33_87 : Cases norm_3c64ec771c33_87 .aligned .opposed := obligation _ _

/- 《西安市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b017fda6c76b22263
-/
/- 原文节选　第十九条　建设单位应当从工程立项起，向勘察、设计、施工和监理单位提出编制报送建设工程档案的要求，做到建设工程档案材料的形成、收集、整理与工程进度同步，保证建设工程档案的完整。 -/
def norm_9c186aef0df5_19 : Norm := ⟨"建设单位", "从工程立项起，向勘察、设计、施工和监理单位提出编制报送建设工程档案的要求，做到建设工程档案材料的形成、收集、整理与工程进度同步，保证建设工程档案的完整", .require⟩
theorem cases_9c186aef0df5_19 : Cases norm_9c186aef0df5_19 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　市人民政府应当整合各部门、各专业系统的地下管线档案信息资源，推动地下管线信息综合管理系统建设，实行动态管理，实现信息共享。 -/
def norm_9c186aef0df5_37 : Norm := ⟨"市人民政府", "整合各部门、各专业系统的地下管线档案信息资源，推动地下管线信息综合管理系统建设，实行动态管理，实现信息共享", .require⟩
theorem cases_9c186aef0df5_37 : Cases norm_9c186aef0df5_37 .aligned .opposed := obligation _ _

/- 《西安市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6d12c22301
-/
/- 原文节选　第七条　本市各级人民政府应当将规划的编制和管理经费纳入本级财政预算。 -/
def norm_c9ea1e6622f2_7 : Norm := ⟨"本市各级人民政府", "将规划的编制和管理经费纳入本级财政预算", .require⟩
theorem cases_c9ea1e6622f2_7 : Cases norm_c9ea1e6622f2_7 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　规划组织编制机关应当委托具有相应资质等级的单位承担规划的具体编制工作。 -/
def norm_c9ea1e6622f2_15 : Norm := ⟨"规划组织编制机关", "委托具有相应资质等级的单位承担规划的具体编制工作", .require⟩
theorem cases_c9ea1e6622f2_15 : Cases norm_c9ea1e6622f2_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　规划编制机关应当在规划编制过程中组织对规划进行环境影响评价。 -/
def norm_c9ea1e6622f2_17 : Norm := ⟨"规划编制机关", "在规划编制过程中组织对规划进行环境影响评价", .require⟩
theorem cases_c9ea1e6622f2_17 : Cases norm_c9ea1e6622f2_17 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　规划行政管理部门应当将核发的建设工程规划许可证及其附图、附件予以公布。 -/
def norm_c9ea1e6622f2_43 : Norm := ⟨"规划行政管理部门", "将核发的建设工程规划许可证及其附图、附件予以公布", .require⟩
theorem cases_c9ea1e6622f2_43 : Cases norm_c9ea1e6622f2_43 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　规划行政管理部门应当将核发的乡村建设规划许可证及其附图、附件予以公布。 -/
def norm_c9ea1e6622f2_55 : Norm := ⟨"规划行政管理部门", "将核发的乡村建设规划许可证及其附图、附件予以公布", .require⟩
theorem cases_c9ea1e6622f2_55 : Cases norm_c9ea1e6622f2_55 .aligned .opposed := obligation _ _

/- 原文节选　第五十七条　市人民政府应当建立城乡规划督察制度，对区、县人民政府及其城乡规划行政管理部门实施城乡规划的情况进行监督检查。 -/
def norm_c9ea1e6622f2_57 : Norm := ⟨"市人民政府", "建立城乡规划督察制度，对区、县人民政府及其城乡规划行政管理部门实施城乡规划的情况进行监督检查", .require⟩
theorem cases_c9ea1e6622f2_57 : Cases norm_c9ea1e6622f2_57 .aligned .opposed := obligation _ _

/- 原文节选　第六十二条　城乡规划行政管理部门应当接受社会公众对城乡规划制定、修改和实施的监督。 -/
def norm_c9ea1e6622f2_62 : Norm := ⟨"城乡规划行政管理部门", "接受社会公众对城乡规划制定、修改和实施的监督", .require⟩
theorem cases_c9ea1e6622f2_62 : Cases norm_c9ea1e6622f2_62 .aligned .opposed := obligation _ _

/- 《西安市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191970647f51a03
-/
/- 原文节选　第五条　水行政主管部门应当加强城市供水用水的水政监察工作，及时查处损坏城市供水设施和非法取水的行为，保障城市供水安全。 -/
def norm_ae05c865e4a8_5 : Norm := ⟨"水行政主管部门", "加强城市供水用水的水政监察工作，及时查处损坏城市供水设施和非法取水的行为，保障城市供水安全", .require⟩
theorem cases_ae05c865e4a8_5 : Cases norm_ae05c865e4a8_5 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　水行政主管部门应当划定城市公共供水设施和其他需要保护的城市供水设施的安全保护范围，并向社会公布。 -/
def norm_ae05c865e4a8_20 : Norm := ⟨"水行政主管部门", "划定城市公共供水设施和其他需要保护的城市供水设施的安全保护范围，并向社会公布", .require⟩
theorem cases_ae05c865e4a8_20 : Cases norm_ae05c865e4a8_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　任何单位和个人不得擅自改装、拆除、迁移城市公共供水设施。 -/
def norm_ae05c865e4a8_22 : Norm := ⟨"任何单位和个人", "擅自改装、拆除、迁移城市公共供水设施", .forbid⟩
theorem cases_ae05c865e4a8_22 : Cases norm_ae05c865e4a8_22 .opposed .aligned := prohibition _ _

/- 原文节选　第三十条　城市公共供水企业应当按照国家有关规定在供水管网设立供水水压测压点，确保供水水压符合国家规定的标准。 -/
def norm_ae05c865e4a8_30 : Norm := ⟨"城市公共供水企业", "按照国家有关规定在供水管网设立供水水压测压点，确保供水水压符合国家规定的标准", .require⟩
theorem cases_ae05c865e4a8_30 : Cases norm_ae05c865e4a8_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　水行政主管部门应当组织编制城市供水突发事件应急预案。 -/
def norm_ae05c865e4a8_33 : Norm := ⟨"水行政主管部门", "组织编制城市供水突发事件应急预案", .require⟩
theorem cases_ae05c865e4a8_33 : Cases norm_ae05c865e4a8_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　城市公共供水企业应当为用户安装贸易结算水表，并与用户签订供用水合同，定期抄表计量，由城市公共供水企业与用户直接结算。 -/
def norm_ae05c865e4a8_34 : Norm := ⟨"城市公共供水企业", "为用户安装贸易结算水表，并与用户签订供用水合同，定期抄表计量，由城市公共供水企业与用户直接结算", .require⟩
theorem cases_ae05c865e4a8_34 : Cases norm_ae05c865e4a8_34 .aligned .opposed := obligation _ _

/- 《西安市城市地下综合管廊条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79d566f8545c
-/
/- 原文节选　第十条　市住房建设行政主管部门应当会同资源规划、发改、城管、水行政、人防等部门，在地下管线普查的基础上，统筹各类管线实际发展需要，组织编制综合管廊专项规划，报市人民政府批准后公布实施。 -/
def norm_917b78c19c03_10 : Norm := ⟨"市住房建设行政主管部门", "会同资源规划、发改、城管、水行政、人防等部门，在地下管线普查的基础上，统筹各类管线实际发展需要，组织编制综合管廊专项规划，报市人民政府批准后公布实施", .require⟩
theorem cases_917b78c19c03_10 : Cases norm_917b78c19c03_10 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　综合管廊建设单位应当按照程序办理建设工程相关手续。 -/
def norm_917b78c19c03_17 : Norm := ⟨"综合管廊建设单位", "按照程序办理建设工程相关手续", .require⟩
theorem cases_917b78c19c03_17 : Cases norm_917b78c19c03_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　综合管廊建设单位应当按照城乡建设档案管理规定收集、整理、保管和报送建设工程档案。 -/
def norm_917b78c19c03_20 : Norm := ⟨"综合管廊建设单位", "按照城乡建设档案管理规定收集、整理、保管和报送建设工程档案", .require⟩
theorem cases_917b78c19c03_20 : Cases norm_917b78c19c03_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　综合管廊运营单位应当与管线单位签订协议，明确入廊管线的种类、时间、费用以及双方权利义务等内容。 -/
def norm_917b78c19c03_23 : Norm := ⟨"综合管廊运营单位", "与管线单位签订协议，明确入廊管线的种类、时间、费用以及双方权利义务等内容", .require⟩
theorem cases_917b78c19c03_23 : Cases norm_917b78c19c03_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　住房建设行政主管部门应当根据国家标准划定综合管廊安全保护范围，并在显著位置设置安全警示标志。 -/
def norm_917b78c19c03_29 : Norm := ⟨"住房建设行政主管部门", "根据国家标准划定综合管廊安全保护范围，并在显著位置设置安全警示标志", .require⟩
theorem cases_917b78c19c03_29 : Cases norm_917b78c19c03_29 .aligned .opposed := obligation _ _

/- 《西安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ffa4805861a87
-/
/- 原文节选　第五条　各级人民政府应当加强对城市市容环境卫生的管理和设施建设，把城市市容和环境卫生事业纳入国民经济和社会发展计划并组织实施。 -/
def norm_1ea097c8c981_5 : Norm := ⟨"各级人民政府", "加强对城市市容环境卫生的管理和设施建设，把城市市容和环境卫生事业纳入国民经济和社会发展计划并组织实施", .require⟩
theorem cases_1ea097c8c981_5 : Cases norm_1ea097c8c981_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　各级人民政府应当采取措施实行市容环境卫生承包责任制，逐步实现市容环境卫生设施建设和专业作业服务的市场化、社会化、产业化，提高市容环境卫生工作人员素质，改善劳动条件和生活待遇。 -/
def norm_1ea097c8c981_6 : Norm := ⟨"各级人民政府", "采取措施实行市容环境卫生承包责任制，逐步实现市容环境卫生设施建设和专业作业服务的市场化、社会化、产业化，提高市容环境卫生工作人员素质，改善劳动条件和生活待遇", .require⟩
theorem cases_1ea097c8c981_6 : Cases norm_1ea097c8c981_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市城市管理部门应当组织编制市容环境卫生设施建设专业规划、环境卫生设施建设定额指标和设置标准，本市的城市容貌和环境卫生标准，报市人民政府批准后实施。 -/
def norm_1ea097c8c981_7 : Norm := ⟨"市城市管理部门", "组织编制市容环境卫生设施建设专业规划、环境卫生设施建设定额指标和设置标准，本市的城市容貌和环境卫生标准，报市人民政府批准后实施", .require⟩
theorem cases_1ea097c8c981_7 : Cases norm_1ea097c8c981_7 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　城市管理部门应当加强对市容执法人员的培训，依法行政，文明执法，实施行政处罚、纠正违法行为时，坚持处罚与教育相结合。 -/
def norm_1ea097c8c981_11 : Norm := ⟨"城市管理部门", "加强对市容执法人员的培训，依法行政，文明执法，实施行政处罚、纠正违法行为时，坚持处罚与教育相结合", .require⟩
theorem cases_1ea097c8c981_11 : Cases norm_1ea097c8c981_11 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　任何单位和个人不得擅自占用城市道路、广场、过街天桥、地下通道及其他公共场所堆放物料、摆摊设点、搭建棚亭及其他设施，影响市容环境卫生。 -/
def norm_1ea097c8c981_14 : Norm := ⟨"任何单位和个人", "擅自占用城市道路、广场、过街天桥、地下通道及其他公共场所堆放物料、摆摊设点、搭建棚亭及其他设施，影响市容环境卫生", .forbid⟩
theorem cases_1ea097c8c981_14 : Cases norm_1ea097c8c981_14 .opposed .aligned := prohibition _ _

/- 原文节选　第二十四条　城市管理部门应当加强城市夜间景观照明设施的管理工作。 -/
def norm_1ea097c8c981_24 : Norm := ⟨"城市管理部门", "加强城市夜间景观照明设施的管理工作", .require⟩
theorem cases_1ea097c8c981_24 : Cases norm_1ea097c8c981_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　道路清扫保洁人员应当按照规范作业，按规定的时间清扫，全日保洁，保持路面清洁卫生。 -/
def norm_1ea097c8c981_27 : Norm := ⟨"道路清扫保洁人员", "按照规范作业，按规定的时间清扫，全日保洁，保持路面清洁卫生", .require⟩
theorem cases_1ea097c8c981_27 : Cases norm_1ea097c8c981_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　各级人民政府应当积极组织、推行净菜进城和废旧物资回收利用，减少城市垃圾。 -/
def norm_1ea097c8c981_33 : Norm := ⟨"各级人民政府", "积极组织、推行净菜进城和废旧物资回收利用，减少城市垃圾", .require⟩
theorem cases_1ea097c8c981_33 : Cases norm_1ea097c8c981_33 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　任何单位和个人不得擅自拆除、移动和停用城市环境卫生设施。 -/
def norm_1ea097c8c981_46 : Norm := ⟨"任何单位和个人", "擅自拆除、移动和停用城市环境卫生设施", .forbid⟩
theorem cases_1ea097c8c981_46 : Cases norm_1ea097c8c981_46 .opposed .aligned := prohibition _ _

/- 原文节选　第四十七条　单位应当按照城市环境卫生设计标准，设置与本单位规模相适应的内部公共厕所和垃圾收集容器。 -/
def norm_1ea097c8c981_47 : Norm := ⟨"单位", "按照城市环境卫生设计标准，设置与本单位规模相适应的内部公共厕所和垃圾收集容器", .require⟩
theorem cases_1ea097c8c981_47 : Cases norm_1ea097c8c981_47 .aligned .opposed := obligation _ _

/- 《西安市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863adb4030f9c
-/
/- 原文节选　第七条　市人民政府应当建立房屋使用安全救助制度。 -/
def norm_6308d9e71cf0_7 : Norm := ⟨"市人民政府", "建立房屋使用安全救助制度", .require⟩
theorem cases_6308d9e71cf0_7 : Cases norm_6308d9e71cf0_7 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　市房屋使用安全行政主管部门应当定期组织房屋使用安全普查和危险房屋排查。 -/
def norm_6308d9e71cf0_45 : Norm := ⟨"市房屋使用安全行政主管部门", "定期组织房屋使用安全普查和危险房屋排查", .require⟩
theorem cases_6308d9e71cf0_45 : Cases norm_6308d9e71cf0_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　市房屋使用安全行政主管部门应当建立房屋使用安全信息系统，实行动态管理，实现信息共享。 -/
def norm_6308d9e71cf0_46 : Norm := ⟨"市房屋使用安全行政主管部门", "建立房屋使用安全信息系统，实行动态管理，实现信息共享", .require⟩
theorem cases_6308d9e71cf0_46 : Cases norm_6308d9e71cf0_46 .aligned .opposed := obligation _ _

/- 《西安市城市房屋租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f794a88c443da
-/
/- 原文节选　第十条　市房屋行政管理部门应当会同市物价管理部门根据房屋租赁市场价格水平，定期公布住宅和非住宅房屋租赁指导租金。 -/
def norm_43c3ff0b4ddb_10 : Norm := ⟨"市房屋行政管理部门", "会同市物价管理部门根据房屋租赁市场价格水平，定期公布住宅和非住宅房屋租赁指导租金", .require⟩
theorem cases_43c3ff0b4ddb_10 : Cases norm_43c3ff0b4ddb_10 .aligned .opposed := obligation _ _

/- 《西安市城市污水处理和再生水利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa4812471997
-/
/- 原文节选　第二十六条　用水单位和个人应当按照国家有关规定缴纳污水处理费。 -/
def norm_c71cad8116bb_26 : Norm := ⟨"用水单位和个人", "按照国家有关规定缴纳污水处理费", .require⟩
theorem cases_c71cad8116bb_26 : Cases norm_c71cad8116bb_26 .aligned .opposed := obligation _ _

/- 《西安市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863d5025e1041
-/
/- 原文节选　第十三条　城管执法部门应当按照《中华人民共和国公务员法》的规定，建立完善录用、考核、培训、交流与回避等制度，加强执法队伍建设和管理。 -/
def norm_48651fa8bb4e_13 : Norm := ⟨"城管执法部门", "按照《中华人民共和国公务员法》的规定，建立完善录用、考核、培训、交流与回避等制度，加强执法队伍建设和管理", .require⟩
theorem cases_48651fa8bb4e_13 : Cases norm_48651fa8bb4e_13 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　城管执法部门应当与有关行政管理部门建立城市管理信息共享平台，及时通报有关城市管理信息。 -/
def norm_48651fa8bb4e_30 : Norm := ⟨"城管执法部门", "与有关行政管理部门建立城市管理信息共享平台，及时通报有关城市管理信息", .require⟩
theorem cases_48651fa8bb4e_30 : Cases norm_48651fa8bb4e_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　城管执法部门应当将职责范围、执法依据、处罚标准、执法程序等予以公开，接受社会公众监督。 -/
def norm_48651fa8bb4e_36 : Norm := ⟨"城管执法部门", "将职责范围、执法依据、处罚标准、执法程序等予以公开，接受社会公众监督", .require⟩
theorem cases_48651fa8bb4e_36 : Cases norm_48651fa8bb4e_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　城管执法部门应当建立和完善内部行政执法监督机制，实行行政执法监督检查、评议考核、督办督察、责任追究等监督制度，保证和监督城管执法人员依法履行职责。 -/
def norm_48651fa8bb4e_37 : Norm := ⟨"城管执法部门", "建立和完善内部行政执法监督机制，实行行政执法监督检查、评议考核、督办督察、责任追究等监督制度，保证和监督城管执法人员依法履行职责", .require⟩
theorem cases_48651fa8bb4e_37 : Cases norm_48651fa8bb4e_37 .aligned .opposed := obligation _ _

/- 《西安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a66735300db
-/
/- 原文节选　第九条　市城市管理部门应当会同市资源规划主管部门，根据本市城市总体规划编制本市城市绿地系统规划，报市人民政府批准后实施。 -/
def norm_b6800c02fabb_9 : Norm := ⟨"市城市管理部门", "会同市资源规划主管部门，根据本市城市总体规划编制本市城市绿地系统规划，报市人民政府批准后实施", .require⟩
theorem cases_b6800c02fabb_9 : Cases norm_b6800c02fabb_9 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市人民政府应当依托城市山体、水系、绿地等自然环境，建设以林荫道为主连接公园、游园、街头绿地、风景名胜、历史古迹的绿色廊道。 -/
def norm_b6800c02fabb_18 : Norm := ⟨"市人民政府", "依托城市山体、水系、绿地等自然环境，建设以林荫道为主连接公园、游园、街头绿地、风景名胜、历史古迹的绿色廊道", .require⟩
theorem cases_b6800c02fabb_18 : Cases norm_b6800c02fabb_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市城市管理部门应当制定城市绿化养护管理标准，向社会公布。 -/
def norm_b6800c02fabb_25 : Norm := ⟨"市城市管理部门", "制定城市绿化养护管理标准，向社会公布", .require⟩
theorem cases_b6800c02fabb_25 : Cases norm_b6800c02fabb_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　任何单位和个人不得擅自改变城市绿地性质。 -/
def norm_b6800c02fabb_27 : Norm := ⟨"任何单位和个人", "擅自改变城市绿地性质", .forbid⟩
theorem cases_b6800c02fabb_27 : Cases norm_b6800c02fabb_27 .opposed .aligned := prohibition _ _

/- 原文节选　第二十八条　任何单位和个人不得擅自占用城市绿地。 -/
def norm_b6800c02fabb_28 : Norm := ⟨"任何单位和个人", "擅自占用城市绿地", .forbid⟩
theorem cases_b6800c02fabb_28 : Cases norm_b6800c02fabb_28 .opposed .aligned := prohibition _ _

/- 原文节选　第三十二条　单位和个人不得擅自移植、砍伐树木。 -/
def norm_b6800c02fabb_32 : Norm := ⟨"单位和个人", "擅自移植、砍伐树木", .forbid⟩
theorem cases_b6800c02fabb_32 : Cases norm_b6800c02fabb_32 .opposed .aligned := prohibition _ _

/- 原文节选　第三十六条　城市管理部门应当加强有害生物防治，建立有害生物疫情监测预报网络，编制有害生物灾害事件应急预案，健全有害生物预警预防控制体系。 -/
def norm_b6800c02fabb_36 : Norm := ⟨"城市管理部门", "加强有害生物防治，建立有害生物疫情监测预报网络，编制有害生物灾害事件应急预案，健全有害生物预警预防控制体系", .require⟩
theorem cases_b6800c02fabb_36 : Cases norm_b6800c02fabb_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　城市管理部门应当定期对城市绿化的建设、保护和管理进行监督检查，并将监督检查情况向同级人民政府报告。 -/
def norm_b6800c02fabb_37 : Norm := ⟨"城市管理部门", "定期对城市绿化的建设、保护和管理进行监督检查，并将监督检查情况向同级人民政府报告", .require⟩
theorem cases_b6800c02fabb_37 : Cases norm_b6800c02fabb_37 .aligned .opposed := obligation _ _

/- 《西安市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f795154214554
-/
/- 原文节选　第五条　市人民政府应当建立城市轨道交通综合协调机制，协调解决城市轨道交通建设、运营中的重大问题。 -/
def norm_8b2372de0ece_5 : Norm := ⟨"市人民政府", "建立城市轨道交通综合协调机制，协调解决城市轨道交通建设、运营中的重大问题", .require⟩
theorem cases_8b2372de0ece_5 : Cases norm_8b2372de0ece_5 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市规划行政管理部门应当根据城市轨道交通规划，组织编制城市轨道交通土地利用规划，对城市轨道交通建设用地进行规划管理和控制。 -/
def norm_8b2372de0ece_10 : Norm := ⟨"市规划行政管理部门", "根据城市轨道交通规划，组织编制城市轨道交通土地利用规划，对城市轨道交通建设用地进行规划管理和控制", .require⟩
theorem cases_8b2372de0ece_10 : Cases norm_8b2372de0ece_10 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　城市轨道交通施工单位应当按照有关规定对危险性较大的分部分项工程编制专项施工方案。 -/
def norm_8b2372de0ece_14 : Norm := ⟨"城市轨道交通施工单位", "按照有关规定对危险性较大的分部分项工程编制专项施工方案", .require⟩
theorem cases_8b2372de0ece_14 : Cases norm_8b2372de0ece_14 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　城市轨道交通建设单位应当采取保护措施，防止对城市轨道交通工程上方和周边已有建筑物、构筑物和供电、供水、排水、供热、供气、通信管线等设施造成损害。 -/
def norm_8b2372de0ece_19 : Norm := ⟨"城市轨道交通建设单位", "采取保护措施，防止对城市轨道交通工程上方和周边已有建筑物、构筑物和供电、供水、排水、供热、供气、通信管线等设施造成损害", .require⟩
theorem cases_8b2372de0ece_19 : Cases norm_8b2372de0ece_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　城市轨道交通建设单位应当及时收集、整理城市轨道交通建设工程档案，在工程竣工验收合格后及时向市城乡建设档案管理机构移交城市轨道交通建设工程档案。 -/
def norm_8b2372de0ece_23 : Norm := ⟨"城市轨道交通建设单位", "及时收集、整理城市轨道交通建设工程档案，在工程竣工验收合格后及时向市城乡建设档案管理机构移交城市轨道交通建设工程档案", .require⟩
theorem cases_8b2372de0ece_23 : Cases norm_8b2372de0ece_23 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　市城市轨道交通管理机构应当制定城市轨道交通运营服务规范，对城市轨道交通运营活动进行监督检查。 -/
def norm_8b2372de0ece_35 : Norm := ⟨"市城市轨道交通管理机构", "制定城市轨道交通运营服务规范，对城市轨道交通运营活动进行监督检查", .require⟩
theorem cases_8b2372de0ece_35 : Cases norm_8b2372de0ece_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　城市轨道交通经营单位应当建立健全运营服务和安全管理制度，为乘客提供安全、便捷的客运服务。 -/
def norm_8b2372de0ece_36 : Norm := ⟨"城市轨道交通经营单位", "建立健全运营服务和安全管理制度，为乘客提供安全、便捷的客运服务", .require⟩
theorem cases_8b2372de0ece_36 : Cases norm_8b2372de0ece_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　城市轨道交通经营单位应当在车站醒目位置公布首末班车行车时间、列车运行状况提示和换乘指示，并提供有关地面交通信息。 -/
def norm_8b2372de0ece_38 : Norm := ⟨"城市轨道交通经营单位", "在车站醒目位置公布首末班车行车时间、列车运行状况提示和换乘指示，并提供有关地面交通信息", .require⟩
theorem cases_8b2372de0ece_38 : Cases norm_8b2372de0ece_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　城市轨道交通经营单位应当依照国家有关规定落实污染防治措施，减轻地面线路列车运营时的噪声污染。 -/
def norm_8b2372de0ece_40 : Norm := ⟨"城市轨道交通经营单位", "依照国家有关规定落实污染防治措施，减轻地面线路列车运营时的噪声污染", .require⟩
theorem cases_8b2372de0ece_40 : Cases norm_8b2372de0ece_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　城市轨道交通经营单位应当加强治安和消防安全检查，及时发现和消除安全隐患。 -/
def norm_8b2372de0ece_43 : Norm := ⟨"城市轨道交通经营单位", "加强治安和消防安全检查，及时发现和消除安全隐患", .require⟩
theorem cases_8b2372de0ece_43 : Cases norm_8b2372de0ece_43 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　城市轨道交通经营单位应当组织专业机构对城市轨道交通设施的关键部位和关键设备进行长期监测，定期对城市轨道交通进行安全性评价，并针对薄弱环节制定安全运营对策。 -/
def norm_8b2372de0ece_51 : Norm := ⟨"城市轨道交通经营单位", "组织专业机构对城市轨道交通设施的关键部位和关键设备进行长期监测，定期对城市轨道交通进行安全性评价，并针对薄弱环节制定安全运营对策", .require⟩
theorem cases_8b2372de0ece_51 : Cases norm_8b2372de0ece_51 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　城市轨道交通管理机构应当会同有关部门及相关单位制定城市轨道交通建设、运营突发事件应急预案，报市人民政府批准后实施。 -/
def norm_8b2372de0ece_52 : Norm := ⟨"城市轨道交通管理机构", "会同有关部门及相关单位制定城市轨道交通建设、运营突发事件应急预案，报市人民政府批准后实施", .require⟩
theorem cases_8b2372de0ece_52 : Cases norm_8b2372de0ece_52 .aligned .opposed := obligation _ _

/- 《西安市城市饮用水源污染防治管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970646cb240b
-/
/- 原文节选　第三条　各级人民政府应当把城市饮用水源的污染防治纳入国民经济和社会发展计划，实行全面规划、因地制宜、防治结合、严格管理，保证城市饮用水质符合国家规定的标准。 -/
def norm_db0e6432d667_3 : Norm := ⟨"各级人民政府", "把城市饮用水源的污染防治纳入国民经济和社会发展计划，实行全面规划、因地制宜、防治结合、严格管理，保证城市饮用水质符合国家规定的标准", .require⟩
theorem cases_db0e6432d667_3 : Cases norm_db0e6432d667_3 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　生态环境行政主管部门应当会同有关部门制定饮用水源污染防治长远规划和年度计划，落实责任，监督实施，定期对水环境和污染源进行监测和检查，发现污染及时处理，确保饮用水源水质。 -/
def norm_db0e6432d667_17 : Norm := ⟨"生态环境行政主管部门", "会同有关部门制定饮用水源污染防治长远规划和年度计划，落实责任，监督实施，定期对水环境和污染源进行监测和检查，发现污染及时处理，确保饮用水源水质", .require⟩
theorem cases_db0e6432d667_17 : Cases norm_db0e6432d667_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　城市管理部门应当采取措施，制止向城市饮用水源保护区倾倒城市垃圾、工业废渣、粪便及其他污染物。 -/
def norm_db0e6432d667_23 : Norm := ⟨"城市管理部门", "采取措施，制止向城市饮用水源保护区倾倒城市垃圾、工业废渣、粪便及其他污染物", .require⟩
theorem cases_db0e6432d667_23 : Cases norm_db0e6432d667_23 .aligned .opposed := obligation _ _

/- 《西安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ef72b0118b
-/
/- 原文节选　第十一条　市人民政府应当编制大气环境质量限期达标规划，采取严格的大气污染控制措施，按期达到大气环境质量标准。 -/
def norm_cb6296618fdc_11 : Norm := ⟨"市人民政府", "编制大气环境质量限期达标规划，采取严格的大气污染控制措施，按期达到大气环境质量标准", .require⟩
theorem cases_cb6296618fdc_11 : Cases norm_cb6296618fdc_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市生态环境主管部门应当按照大气环境质量限期达标规划，制定大气污染防治年度实施方案，报市人民政府批准后公布实施。 -/
def norm_cb6296618fdc_12 : Norm := ⟨"市生态环境主管部门", "按照大气环境质量限期达标规划，制定大气污染防治年度实施方案，报市人民政府批准后公布实施", .require⟩
theorem cases_cb6296618fdc_12 : Cases norm_cb6296618fdc_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市人民政府应当每年在向市人民代表大会或者其常务委员会报告环境质量状况和环境保护目标完成情况时，报告大气环境质量限期达标规划执行情况，依法接受监督，并向社会公开。 -/
def norm_cb6296618fdc_13 : Norm := ⟨"市人民政府", "每年在向市人民代表大会或者其常务委员会报告环境质量状况和环境保护目标完成情况时，报告大气环境质量限期达标规划执行情况，依法接受监督，并向社会公开", .require⟩
theorem cases_cb6296618fdc_13 : Cases norm_cb6296618fdc_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　生态环境主管部门应当组织建设与管理大气环境质量和大气污染源监测网，开展大气环境质量和污染源监测，统一发布空气环境质量状况公报、空气质量日报等大气环境质量状况信息。 -/
def norm_cb6296618fdc_26 : Norm := ⟨"生态环境主管部门", "组织建设与管理大气环境质量和大气污染源监测网，开展大气环境质量和污染源监测，统一发布空气环境质量状况公报、空气质量日报等大气环境质量状况信息", .require⟩
theorem cases_cb6296618fdc_26 : Cases norm_cb6296618fdc_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　重点排污单位应当安装、使用大气污染物排放自动监测设备和运行管理监控平台，与生态环境主管部门的监控平台联网，保证监测设备正常运行和数据有效传输。 -/
def norm_cb6296618fdc_28 : Norm := ⟨"重点排污单位", "安装、使用大气污染物排放自动监测设备和运行管理监控平台，与生态环境主管部门的监控平台联网，保证监测设备正常运行和数据有效传输", .require⟩
theorem cases_cb6296618fdc_28 : Cases norm_cb6296618fdc_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　市人民政府应当加大工业企业生产季节性调控力度，充分考虑行业产能利用率、生产工艺特点以及污染排放情况等，针对细颗粒物污染与臭氧污染研究提出行业错峰生产要求，引导企业合理安排生产工期，降低对大气环境质量的影响。 -/
def norm_cb6296618fdc_30 : Norm := ⟨"市人民政府", "加大工业企业生产季节性调控力度，充分考虑行业产能利用率、生产工艺特点以及污染排放情况等，针对细颗粒物污染与臭氧污染研究提出行业错峰生产要求，引导企业合理安排生产工期，降低对大气环境质量的影响", .require⟩
theorem cases_cb6296618fdc_30 : Cases norm_cb6296618fdc_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　市人民政府应当根据关中地区大气污染联防联控规划，积极与周边城市开展大气污染联防联治，协商解决跨界大气污染防治重大事项。 -/
def norm_cb6296618fdc_31 : Norm := ⟨"市人民政府", "根据关中地区大气污染联防联控规划，积极与周边城市开展大气污染联防联治，协商解决跨界大气污染防治重大事项", .require⟩
theorem cases_cb6296618fdc_31 : Cases norm_cb6296618fdc_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　市生态环境主管部门应当会同气象主管机构等有关部门建立重污染天气监测预警和会商机制，进行大气环境质量预报。 -/
def norm_cb6296618fdc_33 : Norm := ⟨"市生态环境主管部门", "会同气象主管机构等有关部门建立重污染天气监测预警和会商机制，进行大气环境质量预报", .require⟩
theorem cases_cb6296618fdc_33 : Cases norm_cb6296618fdc_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　生态环境主管部门和其他负有大气环境保护监督管理职责的部门应当加强大气污染防治信息化建设，逐步完善环境监测、污染源监控、监督管理信息系统，实现大气污染防治监督管理的信息共享。 -/
def norm_cb6296618fdc_35 : Norm := ⟨"生态环境主管部门和其他负有大气环境保护监督管理职责的部门", "加强大气污染防治信息化建设，逐步完善环境监测、污染源监控、监督管理信息系统，实现大气污染防治监督管理的信息共享", .require⟩
theorem cases_cb6296618fdc_35 : Cases norm_cb6296618fdc_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　生态环境主管部门和其他负有大气环境保护监督管理职责的部门应当建立健全监督检查制度，及时查处违法行为，将排污单位及其主要负责人的重大违法行为及处理情况记入社会诚信档案，通过公共信用信息服务平台及时向社会公布。 -/
def norm_cb6296618fdc_36 : Norm := ⟨"生态环境主管部门和其他负有大气环境保护监督管理职责的部门", "建立健全监督检查制度，及时查处违法行为，将排污单位及其主要负责人的重大违法行为及处理情况记入社会诚信档案，通过公共信用信息服务平台及时向社会公布", .require⟩
theorem cases_cb6296618fdc_36 : Cases norm_cb6296618fdc_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　生态环境主管部门和其他负有大气环境保护监督管理职责的部门应当加强与人民法院、人民检察院、公安机关的配合，健全大气污染案件行政执法和刑事司法衔接机制。 -/
def norm_cb6296618fdc_37 : Norm := ⟨"生态环境主管部门和其他负有大气环境保护监督管理职责的部门", "加强与人民法院、人民检察院、公安机关的配合，健全大气污染案件行政执法和刑事司法衔接机制", .require⟩
theorem cases_cb6296618fdc_37 : Cases norm_cb6296618fdc_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　市人民政府应当划定并公布高污染燃料禁燃区，逐步扩大高污染燃料禁燃区范围。 -/
def norm_cb6296618fdc_40 : Norm := ⟨"市人民政府", "划定并公布高污染燃料禁燃区，逐步扩大高污染燃料禁燃区范围", .require⟩
theorem cases_cb6296618fdc_40 : Cases norm_cb6296618fdc_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　市人民政府应当建立民用散煤管理制度，加强民用散煤质量监督，制定奖励或者补贴政策，推广优质煤炭、洁净型煤和节能环保型炉灶的供应和使用。 -/
def norm_cb6296618fdc_42 : Norm := ⟨"市人民政府", "建立民用散煤管理制度，加强民用散煤质量监督，制定奖励或者补贴政策，推广优质煤炭、洁净型煤和节能环保型炉灶的供应和使用", .require⟩
theorem cases_cb6296618fdc_42 : Cases norm_cb6296618fdc_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　区县人民政府和开发区管理委员会应当排查涂料、油墨、合成革、橡胶制品、塑料制品、化纤生产等化工企业，使用溶剂型涂料、油墨、胶粘剂和其他有机溶剂的印刷、家具、钢结构、人造板、注塑等制造加工企业，以及露天喷涂汽车维修作业。 -/
def norm_cb6296618fdc_48 : Norm := ⟨"区县人民政府和开发区管理委员会", "排查涂料、油墨、合成革、橡胶制品、塑料制品、化纤生产等化工企业，使用溶剂型涂料、油墨、胶粘剂和其他有机溶剂的印刷、家具、钢结构、人造板、注塑等制造加工企业，以及露天喷涂汽车维修作业", .require⟩
theorem cases_cb6296618fdc_48 : Cases norm_cb6296618fdc_48 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　农业行政主管部门应当制定农药、化肥减量计划和措施，推广农业清洁生产技术，指导农业生产经营者科学合理使用农药、化肥，减少农业生产活动产生的大气污染物。 -/
def norm_cb6296618fdc_50 : Norm := ⟨"农业行政主管部门", "制定农药、化肥减量计划和措施，推广农业清洁生产技术，指导农业生产经营者科学合理使用农药、化肥，减少农业生产活动产生的大气污染物", .require⟩
theorem cases_cb6296618fdc_50 : Cases norm_cb6296618fdc_50 .aligned .opposed := obligation _ _

/- 原文节选　第五十七条　排放油烟的餐饮服务业经营者应当设置餐饮业专用烟道。 -/
def norm_cb6296618fdc_57 : Norm := ⟨"排放油烟的餐饮服务业经营者", "设置餐饮业专用烟道", .require⟩
theorem cases_cb6296618fdc_57 : Cases norm_cb6296618fdc_57 .aligned .opposed := obligation _ _

/- 原文节选　第五十九条　区县人民政府和开发区管理委员会应当采取措施，逐步淘汰开启式干洗机，减少挥发性有机物废气排放。 -/
def norm_cb6296618fdc_59 : Norm := ⟨"区县人民政府和开发区管理委员会", "采取措施，逐步淘汰开启式干洗机，减少挥发性有机物废气排放", .require⟩
theorem cases_cb6296618fdc_59 : Cases norm_cb6296618fdc_59 .aligned .opposed := obligation _ _

/- 原文节选　第六十二条　市人民政府应当合理规划废弃物焚烧企业布局。 -/
def norm_cb6296618fdc_62 : Norm := ⟨"市人民政府", "合理规划废弃物焚烧企业布局", .require⟩
theorem cases_cb6296618fdc_62 : Cases norm_cb6296618fdc_62 .aligned .opposed := obligation _ _

/- 原文节选　第六十四条　城市管理综合执法主管部门应当采取药物防治、洒水降絮等措施，减少城市绿化树木产生的飞絮。 -/
def norm_cb6296618fdc_64 : Norm := ⟨"城市管理综合执法主管部门", "采取药物防治、洒水降絮等措施，减少城市绿化树木产生的飞絮", .require⟩
theorem cases_cb6296618fdc_64 : Cases norm_cb6296618fdc_64 .aligned .opposed := obligation _ _

/- 《西安市居民住宅区消防安全规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cf4cb8fd265be
-/
/- 原文节选　第七条　居民应当学习必要的消防知识，掌握安全用火、用电、用油、用气和防火、灭火常识以及逃生技能，增强自防自救能力。 -/
def norm_077758eb21d3_7 : Norm := ⟨"居民", "学习必要的消防知识，掌握安全用火、用电、用油、用气和防火、灭火常识以及逃生技能，增强自防自救能力", .require⟩
theorem cases_077758eb21d3_7 : Cases norm_077758eb21d3_7 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　消防救援部门应当应用大数据、人工智能等现代信息技术，开展远程监管、移动监管和预警防控，动态掌握居民住宅区火灾隐患排查整治情况，提升火灾预防和扑救能力。 -/
def norm_077758eb21d3_24 : Norm := ⟨"消防救援部门", "应用大数据、人工智能等现代信息技术，开展远程监管、移动监管和预警防控，动态掌握居民住宅区火灾隐患排查整治情况，提升火灾预防和扑救能力", .require⟩
theorem cases_077758eb21d3_24 : Cases norm_077758eb21d3_24 .aligned .opposed := obligation _ _

end LocalLaw.Duty
