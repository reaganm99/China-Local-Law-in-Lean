import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。首句定义不拆解句内各行为，部分条号另在本文件末尾列出已复核分支，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《南京市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f1183727f
-/
/- 原文节选　第十八条　建设单位应当在房屋交付时，将房屋的结构型式、设计使用年限、楼（屋）面设计荷载和白蚁防治等使用注意事项书面告知买受人，并按照规定将房屋竣工资料移交前期物业服务企业。 -/
def norm_6d2f56e34b06_18 : Norm := ⟨"建设单位", "在房屋交付时，将房屋的结构型式、设计使用年限、楼（屋）面设计荷载和白蚁防治等使用注意事项书面告知买受人，并按照规定将房屋竣工资料移交前期物业服务企业", .require⟩
theorem cases_6d2f56e34b06_18 : Cases norm_6d2f56e34b06_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　区房屋安全行政主管部门应当督促房屋使用安全责任人及时治理危险房屋，对危险房屋修缮加固和排险情况进行检查，并将治理情况报告市房屋安全行政主管部门。 -/
def norm_6d2f56e34b06_28 : Norm := ⟨"区房屋安全行政主管部门", "督促房屋使用安全责任人及时治理危险房屋，对危险房屋修缮加固和排险情况进行检查，并将治理情况报告市房屋安全行政主管部门", .require⟩
theorem cases_6d2f56e34b06_28 : Cases norm_6d2f56e34b06_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　区人民政府应当加强辖区内危险房屋治理监督工作，及时组织处置影响公共安全的危险房屋。 -/
def norm_6d2f56e34b06_34 : Norm := ⟨"区人民政府", "加强辖区内危险房屋治理监督工作，及时组织处置影响公共安全的危险房屋", .require⟩
theorem cases_6d2f56e34b06_34 : Cases norm_6d2f56e34b06_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　房屋安全行政主管部门应当对白蚁防治单位的防治质量、技术规范、药物安全等进行监督管理，及时向社会发布白蚁危害情况预报。 -/
def norm_6d2f56e34b06_39 : Norm := ⟨"房屋安全行政主管部门", "对白蚁防治单位的防治质量、技术规范、药物安全等进行监督管理，及时向社会发布白蚁危害情况预报", .require⟩
theorem cases_6d2f56e34b06_39 : Cases norm_6d2f56e34b06_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　市规划行政主管部门应当按照国家、省和市的有关规定，控制建筑幕墙的设计使用范围。 -/
def norm_6d2f56e34b06_42 : Norm := ⟨"市规划行政主管部门", "按照国家、省和市的有关规定，控制建筑幕墙的设计使用范围", .require⟩
theorem cases_6d2f56e34b06_42 : Cases norm_6d2f56e34b06_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　建设单位应当向买受人提供建筑幕墙使用维护说明书，包含建筑幕墙的设计依据、主要性能参数、设计使用年限以及使用、维护、检修等内容。 -/
def norm_6d2f56e34b06_46 : Norm := ⟨"建设单位", "向买受人提供建筑幕墙使用维护说明书，包含建筑幕墙的设计依据、主要性能参数、设计使用年限以及使用、维护、检修等内容", .require⟩
theorem cases_6d2f56e34b06_46 : Cases norm_6d2f56e34b06_46 .aligned .opposed := obligation _ _

/- 原文节选　第五十八条　区房屋安全行政主管部门应当组织镇人民政府、街道办事处、社区居（村）民委员会定期开展房屋安全排查工作，重点排查危险房屋、重要公共建筑和存在安全隐患的房屋。 -/
def norm_6d2f56e34b06_58 : Norm := ⟨"区房屋安全行政主管部门", "组织镇人民政府、街道办事处、社区居（村）民委员会定期开展房屋安全排查工作，重点排查危险房屋、重要公共建筑和存在安全隐患的房屋", .require⟩
theorem cases_6d2f56e34b06_58 : Cases norm_6d2f56e34b06_58 .aligned .opposed := obligation _ _

/- 原文节选　第五十九条　房屋安全行政主管部门应当会同规划、建设、城市管理、公安、镇人民政府、街道办事处建立房屋安全联合执法机制，依法查处危害或者可能危害房屋安全的违法行为。 -/
def norm_6d2f56e34b06_59 : Norm := ⟨"房屋安全行政主管部门", "会同规划、建设、城市管理、公安、镇人民政府、街道办事处建立房屋安全联合执法机制，依法查处危害或者可能危害房屋安全的违法行为", .require⟩
theorem cases_6d2f56e34b06_59 : Cases norm_6d2f56e34b06_59 .aligned .opposed := obligation _ _

/- 原文节选　第七十三条　市人民政府应当根据本条例就房屋使用安全监督管理网络、救助管理、投诉举报奖励以及房屋结构安全变动许可等制定实施细则，并报市人民代表大会常务委员会备案。 -/
def norm_6d2f56e34b06_73 : Norm := ⟨"市人民政府", "根据本条例就房屋使用安全监督管理网络、救助管理、投诉举报奖励以及房屋结构安全变动许可等制定实施细则，并报市人民代表大会常务委员会备案", .require⟩
theorem cases_6d2f56e34b06_73 : Cases norm_6d2f56e34b06_73 .aligned .opposed := obligation _ _

/- 《南京市技术市场促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826e6e6698c
-/
/- 原文节选　第四条　各级人民政府应当鼓励、支持为经济建设和社会事业发展服务的技术交易活动，培育、营造技术市场发展环境，引导、促进技术市场发展。 -/
def norm_6746d94ace10_4 : Norm := ⟨"各级人民政府", "鼓励、支持为经济建设和社会事业发展服务的技术交易活动，培育、营造技术市场发展环境，引导、促进技术市场发展", .require⟩
theorem cases_6746d94ace10_4 : Cases norm_6746d94ace10_4 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　各级人民政府应当根据经济社会发展的实际，组织有关部门编制并实施本地区技术市场发展规划，引导、促进建立各类技术市场。 -/
def norm_6746d94ace10_25 : Norm := ⟨"各级人民政府", "根据经济社会发展的实际，组织有关部门编制并实施本地区技术市场发展规划，引导、促进建立各类技术市场", .require⟩
theorem cases_6746d94ace10_25 : Cases norm_6746d94ace10_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市科学技术行政部门应当安排专项资金，用于组织技术交流、交易服务和技术交易场所的基础设施建设，以及有关技术服务人员的培训。 -/
def norm_6746d94ace10_26 : Norm := ⟨"市科学技术行政部门", "安排专项资金，用于组织技术交流、交易服务和技术交易场所的基础设施建设，以及有关技术服务人员的培训", .require⟩
theorem cases_6746d94ace10_26 : Cases norm_6746d94ace10_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　市技术市场管理机构应当执行有关技术市场的法律、法规，采用网上提交材料等便民方式，做好技术交易服务机构服务和备案工作，做好技术市场的统计和分析。 -/
def norm_6746d94ace10_32 : Norm := ⟨"市技术市场管理机构", "执行有关技术市场的法律、法规，采用网上提交材料等便民方式，做好技术交易服务机构服务和备案工作，做好技术市场的统计和分析", .require⟩
theorem cases_6746d94ace10_32 : Cases norm_6746d94ace10_32 .aligned .opposed := obligation _ _

/- 《南京市排水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f01618cc9bd0a029e
-/
/- 原文节选　第七条　排水行政主管部门应当加强排水工作的宣传，普及排水知识，提高全社会科学、安全排水意识。 -/
def norm_6c0d80ebec7c_7 : Norm := ⟨"排水行政主管部门", "加强排水工作的宣传，普及排水知识，提高全社会科学、安全排水意识", .require⟩
theorem cases_6c0d80ebec7c_7 : Cases norm_6c0d80ebec7c_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市排水行政主管部门应当会同市规划、发展和改革、国土资源、城乡建设、环境保护等行政主管部门以及有关区人民政府（园区管理机构）编制排水专项规划，明确排水标准、排水量和排水模式，排水设施规模、布局和建设时序，污水、污泥处理和利用，雨水收集利用，内涝防治措施等内容，报市人民政府批准。 -/
def norm_6c0d80ebec7c_8 : Norm := ⟨"市排水行政主管部门", "会同市规划、发展和改革、国土资源、城乡建设、环境保护等行政主管部门以及有关区人民政府（园区管理机构）编制排水专项规划，明确排水标准、排水量和排水模式，排水设施规模、布局和建设时序，污水、污泥处理和利用，雨水收集利用，内涝防治措施等内容，报市人民政府批准", .require⟩
theorem cases_6c0d80ebec7c_8 : Cases norm_6c0d80ebec7c_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　排水行政主管部门应当会同城乡建设、规划、环境保护、城市管理等有关行政主管部门，按照排水专项规划和防洪排涝、改善水环境的要求，组织编制公共排水设施年度建设计划，报本级人民政府批准后实施。 -/
def norm_6c0d80ebec7c_11 : Norm := ⟨"排水行政主管部门", "会同城乡建设、规划、环境保护、城市管理等有关行政主管部门，按照排水专项规划和防洪排涝、改善水环境的要求，组织编制公共排水设施年度建设计划，报本级人民政府批准后实施", .require⟩
theorem cases_6c0d80ebec7c_11 : Cases norm_6c0d80ebec7c_11 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　排水行政主管部门应当依据排水专项规划，确定排水与污水处理设施建设标准，统筹安排管网、泵站、污水处理厂以及污泥处理处置、再生水利用、雨水调蓄和排放等排水与污水设施建设和改造。 -/
def norm_6c0d80ebec7c_16 : Norm := ⟨"排水行政主管部门", "依据排水专项规划，确定排水与污水处理设施建设标准，统筹安排管网、泵站、污水处理厂以及污泥处理处置、再生水利用、雨水调蓄和排放等排水与污水设施建设和改造", .require⟩
theorem cases_6c0d80ebec7c_16 : Cases norm_6c0d80ebec7c_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　排水行政主管部门应当坚持因地制宜、标本兼治的原则，指导和完善居民住宅区、企业厂区等非公共区域的排水设施改造计划，逐步实现本市区域内雨污分流的全覆盖。 -/
def norm_6c0d80ebec7c_17 : Norm := ⟨"排水行政主管部门", "坚持因地制宜、标本兼治的原则，指导和完善居民住宅区、企业厂区等非公共区域的排水设施改造计划，逐步实现本市区域内雨污分流的全覆盖", .require⟩
theorem cases_6c0d80ebec7c_17 : Cases norm_6c0d80ebec7c_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市人民政府应当整合现有涉水管理信息系统，建立全市海绵城市规划建设管理一体化信息平台，开展降水动态监测，建立信息共享机制。 -/
def norm_6c0d80ebec7c_20 : Norm := ⟨"市人民政府", "整合现有涉水管理信息系统，建立全市海绵城市规划建设管理一体化信息平台，开展降水动态监测，建立信息共享机制", .require⟩
theorem cases_6c0d80ebec7c_20 : Cases norm_6c0d80ebec7c_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　排水行政主管部门应当会同防汛指挥机构、城市管理、城乡建设等行政主管部门建立城市内涝风险评估、防治预警、会商联动机制，提高内涝防治水平。 -/
def norm_6c0d80ebec7c_27 : Norm := ⟨"排水行政主管部门", "会同防汛指挥机构、城市管理、城乡建设等行政主管部门建立城市内涝风险评估、防治预警、会商联动机制，提高内涝防治水平", .require⟩
theorem cases_6c0d80ebec7c_27 : Cases norm_6c0d80ebec7c_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　公共排水设施维护运营单位应当在排水管网、泵站、污水处理设施的节点位置安装在线监测系统，确保设备设施的正常运行。 -/
def norm_6c0d80ebec7c_29 : Norm := ⟨"公共排水设施维护运营单位", "在排水管网、泵站、污水处理设施的节点位置安装在线监测系统，确保设备设施的正常运行", .require⟩
theorem cases_6c0d80ebec7c_29 : Cases norm_6c0d80ebec7c_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　污水处理设施维护运营单位不得擅自停止或者减少污水的处理。 -/
def norm_6c0d80ebec7c_31 : Norm := ⟨"污水处理设施维护运营单位", "擅自停止或者减少污水的处理", .forbid⟩
theorem cases_6c0d80ebec7c_31 : Cases norm_6c0d80ebec7c_31 .opposed .aligned := prohibition _ _

/- 原文节选　第三十二条　公共排水设施维护运营单位和污泥处理处置单位应当对排水管网、泵站清理和排水河道清淤、污水处理设施产生的污泥制定分类处理处置方案，对产生的污泥量以及处理处置后的污泥去向、用途、用量等进行跟踪、记录，并向排水行政主管部门、环境保护行政主管部门报告。 -/
def norm_6c0d80ebec7c_32 : Norm := ⟨"公共排水设施维护运营单位和污泥处理处置单位", "对排水管网、泵站清理和排水河道清淤、污水处理设施产生的污泥制定分类处理处置方案，对产生的污泥量以及处理处置后的污泥去向、用途、用量等进行跟踪、记录，并向排水行政主管部门、环境保护行政主管部门报告", .require⟩
theorem cases_6c0d80ebec7c_32 : Cases norm_6c0d80ebec7c_32 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　排水行政主管部门应当建立、健全对公共排水设施维护运营单位的日常监管评价制度和绩效考核制度，对公共排水设施运行情况、污水处理的工艺、成本核算、设施维护、污泥处理处置等进行全过程监管，并将监督考核情况定期向社会公布。 -/
def norm_6c0d80ebec7c_43 : Norm := ⟨"排水行政主管部门", "建立、健全对公共排水设施维护运营单位的日常监管评价制度和绩效考核制度，对公共排水设施运行情况、污水处理的工艺、成本核算、设施维护、污泥处理处置等进行全过程监管，并将监督考核情况定期向社会公布", .require⟩
theorem cases_6c0d80ebec7c_43 : Cases norm_6c0d80ebec7c_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　排水行政主管部门应当依法组织编制排水管理应急预案，统筹安排应对突发事件以及城市排涝所必需的物资。 -/
def norm_6c0d80ebec7c_47 : Norm := ⟨"排水行政主管部门", "依法组织编制排水管理应急预案，统筹安排应对突发事件以及城市排涝所必需的物资", .require⟩
theorem cases_6c0d80ebec7c_47 : Cases norm_6c0d80ebec7c_47 .aligned .opposed := obligation _ _

/- 《南京市政府投资建设项目审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1592e10fe
-/
/- 原文节选　第八条　审计机关应当在跟踪审计和决（结）算审计的基础上，根据有关经济、技术、社会、环境等指标，重点检查和评价政府投资建设项目的经济效益、社会效益和环境效益，提高政府投资建设项目的绩效。 -/
def norm_b57331b048d5_8 : Norm := ⟨"审计机关", "在跟踪审计和决（结）算审计的基础上，根据有关经济、技术、社会、环境等指标，重点检查和评价政府投资建设项目的经济效益、社会效益和环境效益，提高政府投资建设项目的绩效", .require⟩
theorem cases_b57331b048d5_8 : Cases norm_b57331b048d5_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　发展和改革等相关主管部门应当将政府投资建设项目年度审批核准情况同时抄送审计机关。 -/
def norm_b57331b048d5_10 : Norm := ⟨"发展和改革等相关主管部门", "将政府投资建设项目年度审批核准情况同时抄送审计机关", .require⟩
theorem cases_b57331b048d5_10 : Cases norm_b57331b048d5_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　政府投资建设项目的建设单位及其主管部门应当依法加强内部审计，并接受审计机关的业务指导和监督。 -/
def norm_b57331b048d5_12 : Norm := ⟨"政府投资建设项目的建设单位及其主管部门", "依法加强内部审计，并接受审计机关的业务指导和监督", .require⟩
theorem cases_b57331b048d5_12 : Cases norm_b57331b048d5_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　审计机关应当对政府重点投资项目以及涉及民生的城市基础设施、保障性住房、学校、医院等工程实施跟踪审计。 -/
def norm_b57331b048d5_14 : Norm := ⟨"审计机关", "对政府重点投资项目以及涉及民生的城市基础设施、保障性住房、学校、医院等工程实施跟踪审计", .require⟩
theorem cases_b57331b048d5_14 : Cases norm_b57331b048d5_14 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　审计机关应当及时进行竣工决算审计，在审计通知书确定的审计实施日起三个月内出具竣工决算审计报告。 -/
def norm_b57331b048d5_17 : Norm := ⟨"审计机关", "及时进行竣工决算审计，在审计通知书确定的审计实施日起三个月内出具竣工决算审计报告", .require⟩
theorem cases_b57331b048d5_17 : Cases norm_b57331b048d5_17 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　审计机关应当每年向本级人民政府报告政府重点投资项目审计结果，并依法向社会公布。 -/
def norm_b57331b048d5_19 : Norm := ⟨"审计机关", "每年向本级人民政府报告政府重点投资项目审计结果，并依法向社会公布", .require⟩
theorem cases_b57331b048d5_19 : Cases norm_b57331b048d5_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　审计机关应当设立投诉举报电话，接受社会公众对政府投资建设项目及其审计工作的监督。 -/
def norm_b57331b048d5_20 : Norm := ⟨"审计机关", "设立投诉举报电话，接受社会公众对政府投资建设项目及其审计工作的监督", .require⟩
theorem cases_b57331b048d5_20 : Cases norm_b57331b048d5_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　审计机关应当规范审计行政处罚自由裁量权，根据违法行为的事实、性质、情节和社会危害程度等因素，对行政处罚的种类、范围和幅度进行细化并向社会公布。 -/
def norm_b57331b048d5_25 : Norm := ⟨"审计机关", "规范审计行政处罚自由裁量权，根据违法行为的事实、性质、情节和社会危害程度等因素，对行政处罚的种类、范围和幅度进行细化并向社会公布", .require⟩
theorem cases_b57331b048d5_25 : Cases norm_b57331b048d5_25 .aligned .opposed := obligation _ _

/- 《南京市教育督导条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bb718ffca2d22
-/
/- 原文节选　第十四条　教育督导机构应当根据督导工作需要，采取专题讲座、工作研讨等多种形式对督学进行定期培训，支持督学开展教育督导科学研究和交流，提高督学政策水平和专业能力。 -/
def norm_b2eec7f81bf0_14 : Norm := ⟨"教育督导机构", "根据督导工作需要，采取专题讲座、工作研讨等多种形式对督学进行定期培训，支持督学开展教育督导科学研究和交流，提高督学政策水平和专业能力", .require⟩
theorem cases_b2eec7f81bf0_14 : Cases norm_b2eec7f81bf0_14 .aligned .opposed := obligation _ _

/- 《南京市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871c7852fd6
-/
/- 原文节选　第二十四条　旅游管理部门应当依法加强对旅游市场的监督和检查。 -/
def norm_8467310cf4b0_24 : Norm := ⟨"旅游管理部门", "依法加强对旅游市场的监督和检查", .require⟩
theorem cases_8467310cf4b0_24 : Cases norm_8467310cf4b0_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　旅游管理部门应当按照国家有关规定对旅游经营者进行年审验证。 -/
def norm_8467310cf4b0_25 : Norm := ⟨"旅游管理部门", "按照国家有关规定对旅游经营者进行年审验证", .require⟩
theorem cases_8467310cf4b0_25 : Cases norm_8467310cf4b0_25 .aligned .opposed := obligation _ _

/- 《南京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b3f286e38
-/
/- 原文节选　第七条　市人民政府应当根据国民经济和社会发展规划，按照资源整合、产业融合的要求，组织编制并实施本市全域旅游发展规划。 -/
def norm_f4392cc579cb_7 : Norm := ⟨"市人民政府", "根据国民经济和社会发展规划，按照资源整合、产业融合的要求，组织编制并实施本市全域旅游发展规划", .require⟩
theorem cases_f4392cc579cb_7 : Cases norm_f4392cc579cb_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市人民政府应当组织有关部门推进本市农业、工业、商业、体育、科技、文化（文物）、教育和卫生等社会资源的开发，实现旅游业与相关产业融合发展。 -/
def norm_f4392cc579cb_8 : Norm := ⟨"市人民政府", "组织有关部门推进本市农业、工业、商业、体育、科技、文化（文物）、教育和卫生等社会资源的开发，实现旅游业与相关产业融合发展", .require⟩
theorem cases_f4392cc579cb_8 : Cases norm_f4392cc579cb_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市旅游行政主管部门应当会同有关部门，对本市行政区域内的旅游资源进行调查、分类和评定，建立、更新旅游资源档案并向社会公布。 -/
def norm_f4392cc579cb_9 : Norm := ⟨"市旅游行政主管部门", "会同有关部门，对本市行政区域内的旅游资源进行调查、分类和评定，建立、更新旅游资源档案并向社会公布", .require⟩
theorem cases_f4392cc579cb_9 : Cases norm_f4392cc579cb_9 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市人民政府应当制定相关政策措施，落实带薪休假制度，鼓励城镇职工利用带薪休假错峰旅游。 -/
def norm_f4392cc579cb_17 : Norm := ⟨"市人民政府", "制定相关政策措施，落实带薪休假制度，鼓励城镇职工利用带薪休假错峰旅游", .require⟩
theorem cases_f4392cc579cb_17 : Cases norm_f4392cc579cb_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　旅游行政主管部门应当会同交通运输、规划、城乡建设、国土资源、农业、公安等行政主管部门，根据旅游业发展需要，开通城市观光和乡村旅游专线，合理规划建设游客集散中心、房车露营地、自驾游基地、停车场等设施，引导、促进客运枢纽的旅游集散化发展，依法在通往主要旅游景区的道路设置指引标识牌。 -/
def norm_f4392cc579cb_20 : Norm := ⟨"旅游行政主管部门", "会同交通运输、规划、城乡建设、国土资源、农业、公安等行政主管部门，根据旅游业发展需要，开通城市观光和乡村旅游专线，合理规划建设游客集散中心、房车露营地、自驾游基地、停车场等设施，引导、促进客运枢纽的旅游集散化发展，依法在通往主要旅游景区的道路设置指引标识牌", .require⟩
theorem cases_f4392cc579cb_20 : Cases norm_f4392cc579cb_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　旅游行政主管部门应当会同有关部门建立公共信息和咨询平台，建立旅游信息共享与服务机制，推行旅游公共服务智慧化，监测旅游实时数据，向旅游者提供旅游景区景点、线路、交通、气象、客流量预警、食宿、购物、医疗急救等旅游服务信息。 -/
def norm_f4392cc579cb_22 : Norm := ⟨"旅游行政主管部门", "会同有关部门建立公共信息和咨询平台，建立旅游信息共享与服务机制，推行旅游公共服务智慧化，监测旅游实时数据，向旅游者提供旅游景区景点、线路、交通、气象、客流量预警、食宿、购物、医疗急救等旅游服务信息", .require⟩
theorem cases_f4392cc579cb_22 : Cases norm_f4392cc579cb_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　旅游行政主管部门应当会同统计行政主管部门组织本市旅游统计网络信息系统建设，开展全市旅游业统计监测，及时向社会发布相关旅游统计信息。 -/
def norm_f4392cc579cb_24 : Norm := ⟨"旅游行政主管部门", "会同统计行政主管部门组织本市旅游统计网络信息系统建设，开展全市旅游业统计监测，及时向社会发布相关旅游统计信息", .require⟩
theorem cases_f4392cc579cb_24 : Cases norm_f4392cc579cb_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　旅游经营者应当按照核定经营范围发布广告，保证内容真实、合法。 -/
def norm_f4392cc579cb_27 : Norm := ⟨"旅游经营者", "按照核定经营范围发布广告，保证内容真实、合法", .require⟩
theorem cases_f4392cc579cb_27 : Cases norm_f4392cc579cb_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　旅游经营者应当承担旅游安全主体责任，配备旅游安全设施设备和安全管理人员，明确重点岗位安全操作规程，定期检查维护安全设施设备，对旅游从业人员定期开展应急救援技能培训，制定应急预案并定期演练。 -/
def norm_f4392cc579cb_33 : Norm := ⟨"旅游经营者", "承担旅游安全主体责任，配备旅游安全设施设备和安全管理人员，明确重点岗位安全操作规程，定期检查维护安全设施设备，对旅游从业人员定期开展应急救援技能培训，制定应急预案并定期演练", .require⟩
theorem cases_f4392cc579cb_33 : Cases norm_f4392cc579cb_33 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　旅游行政主管部门应当会同有关部门通过政策扶持、宣传推广、协调指导等措施，促进观光、民俗、休闲、度假、体验等乡村旅游项目建设，鼓励和支持开发形式多样、特色鲜明、个性突出的乡村旅游产品，推动乡村旅游规范化、特色化、品质化发展。 -/
def norm_f4392cc579cb_42 : Norm := ⟨"旅游行政主管部门", "会同有关部门通过政策扶持、宣传推广、协调指导等措施，促进观光、民俗、休闲、度假、体验等乡村旅游项目建设，鼓励和支持开发形式多样、特色鲜明、个性突出的乡村旅游产品，推动乡村旅游规范化、特色化、品质化发展", .require⟩
theorem cases_f4392cc579cb_42 : Cases norm_f4392cc579cb_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　旅游行政主管部门应当与高等院校、企业合作，建立旅游人才培训基地，加强乡村旅游从业人员教育培训，提高旅游从业人员综合素质。 -/
def norm_f4392cc579cb_43 : Norm := ⟨"旅游行政主管部门", "与高等院校、企业合作，建立旅游人才培训基地，加强乡村旅游从业人员教育培训，提高旅游从业人员综合素质", .require⟩
theorem cases_f4392cc579cb_43 : Cases norm_f4392cc579cb_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　公安机关应当制定乡村旅游区域节假日、重大活动等道路通行预案，采取交通管制、车辆疏导等措施，及时疏导、分流旅游者。 -/
def norm_f4392cc579cb_44 : Norm := ⟨"公安机关", "制定乡村旅游区域节假日、重大活动等道路通行预案，采取交通管制、车辆疏导等措施，及时疏导、分流旅游者", .require⟩
theorem cases_f4392cc579cb_44 : Cases norm_f4392cc579cb_44 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　市旅游行政主管部门应当建立健全旅游行业信用档案和旅游不文明行为记录制度，对旅游经营者、旅游从业人员和旅游者实行动态管理。 -/
def norm_f4392cc579cb_51 : Norm := ⟨"市旅游行政主管部门", "建立健全旅游行业信用档案和旅游不文明行为记录制度，对旅游经营者、旅游从业人员和旅游者实行动态管理", .require⟩
theorem cases_f4392cc579cb_51 : Cases norm_f4392cc579cb_51 .aligned .opposed := obligation _ _

/- 《南京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb6a4c0bc0
-/
/- 原文节选　第十四条　教育行政主管部门应当加强安全教育和安全管理，做好学校重大安全事件的处置工作，建立科学的教育评价制度，保障未成年人的受教育权以及其他相关合法权益。 -/
def norm_5e2eff7eb2ce_14 : Norm := ⟨"教育行政主管部门", "加强安全教育和安全管理，做好学校重大安全事件的处置工作，建立科学的教育评价制度，保障未成年人的受教育权以及其他相关合法权益", .require⟩
theorem cases_5e2eff7eb2ce_14 : Cases norm_5e2eff7eb2ce_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　学校应当加强校园安全、食品和饮用水安全、校服安全、设施设备安全、装修环保安全的管理，消除安全隐患，保障学生及其家长的知情权。 -/
def norm_5e2eff7eb2ce_25 : Norm := ⟨"学校", "加强校园安全、食品和饮用水安全、校服安全、设施设备安全、装修环保安全的管理，消除安全隐患，保障学生及其家长的知情权", .require⟩
theorem cases_5e2eff7eb2ce_25 : Cases norm_5e2eff7eb2ce_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　学校应当设置心理辅导室，配备专兼职心理辅导教师，开展心理健康教育。 -/
def norm_5e2eff7eb2ce_27 : Norm := ⟨"学校", "设置心理辅导室，配备专兼职心理辅导教师，开展心理健康教育", .require⟩
theorem cases_5e2eff7eb2ce_27 : Cases norm_5e2eff7eb2ce_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　学校应当通过多种形式开展有关性知识以及预防性侵犯教育，培养学生健康的性心理，增强其防范性侵犯的意识和能力。 -/
def norm_5e2eff7eb2ce_28 : Norm := ⟨"学校", "通过多种形式开展有关性知识以及预防性侵犯教育，培养学生健康的性心理，增强其防范性侵犯的意识和能力", .require⟩
theorem cases_5e2eff7eb2ce_28 : Cases norm_5e2eff7eb2ce_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　学校应当允许适合的残疾学生随班就读，并配备专门师资和专业设备。 -/
def norm_5e2eff7eb2ce_29 : Norm := ⟨"学校", "允许适合的残疾学生随班就读，并配备专门师资和专业设备", .require⟩
theorem cases_5e2eff7eb2ce_29 : Cases norm_5e2eff7eb2ce_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　学校应当设立家校沟通平台，制定家校互动计划。 -/
def norm_5e2eff7eb2ce_30 : Norm := ⟨"学校", "设立家校沟通平台，制定家校互动计划", .require⟩
theorem cases_5e2eff7eb2ce_30 : Cases norm_5e2eff7eb2ce_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　社区居（村）民委员会应当了解和掌握辖区内未成年人的就学、生活等情况，配合和协助学校、未成年人救助保护机构、公益性未成年人社会服务组织等单位在辖区内开展有益于未成年人身心健康成长的活动，对辖区内留守未成年人的学习、生活给予必要的关心和帮助。 -/
def norm_5e2eff7eb2ce_31 : Norm := ⟨"社区居（村）民委员会", "了解和掌握辖区内未成年人的就学、生活等情况，配合和协助学校、未成年人救助保护机构、公益性未成年人社会服务组织等单位在辖区内开展有益于未成年人身心健康成长的活动，对辖区内留守未成年人的学习、生活给予必要的关心和帮助", .require⟩
theorem cases_5e2eff7eb2ce_31 : Cases norm_5e2eff7eb2ce_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　未成年人社会服务组织应当按照政府购买服务合同要求，配合和协助政府行政主管部门做好未成年人保护相关工作，提供心理治疗、监护评估等专业服务。 -/
def norm_5e2eff7eb2ce_32 : Norm := ⟨"未成年人社会服务组织", "按照政府购买服务合同要求，配合和协助政府行政主管部门做好未成年人保护相关工作，提供心理治疗、监护评估等专业服务", .require⟩
theorem cases_5e2eff7eb2ce_32 : Cases norm_5e2eff7eb2ce_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　家政服务经营者应当对从事涉及未成年人家政服务的人员进行岗前培训，提高其对未成年人保护的责任意识和基本技能。 -/
def norm_5e2eff7eb2ce_35 : Norm := ⟨"家政服务经营者", "对从事涉及未成年人家政服务的人员进行岗前培训，提高其对未成年人保护的责任意识和基本技能", .require⟩
theorem cases_5e2eff7eb2ce_35 : Cases norm_5e2eff7eb2ce_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　任何单位和个人不得在报纸、电视、广播、网络或者即时通讯工具上公布受害未成年人的姓名、照片、家庭住址、就读学校等能够识别该未成年人身份的信息。 -/
def norm_5e2eff7eb2ce_36 : Norm := ⟨"任何单位和个人", "在报纸、电视、广播、网络或者即时通讯工具上公布受害未成年人的姓名、照片、家庭住址、就读学校等能够识别该未成年人身份的信息", .forbid⟩
theorem cases_5e2eff7eb2ce_36 : Cases norm_5e2eff7eb2ce_36 .opposed .aligned := prohibition _ _

/- 原文节选　第四十七条　教育行政主管部门应当协调解决被安置未成年人的就学问题，征求未成年人意见后，指定公办学校作为其临时就读学校。 -/
def norm_5e2eff7eb2ce_47 : Norm := ⟨"教育行政主管部门", "协调解决被安置未成年人的就学问题，征求未成年人意见后，指定公办学校作为其临时就读学校", .require⟩
theorem cases_5e2eff7eb2ce_47 : Cases norm_5e2eff7eb2ce_47 .aligned .opposed := obligation _ _

/- 原文节选　第五十九条　公安机关应当及时查找弃婴（儿）的监护人。 -/
def norm_5e2eff7eb2ce_59 : Norm := ⟨"公安机关", "及时查找弃婴（儿）的监护人", .require⟩
theorem cases_5e2eff7eb2ce_59 : Cases norm_5e2eff7eb2ce_59 .aligned .opposed := obligation _ _

/- 《南京市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e98cef28f4
-/
/- 原文节选　第四条　本市各级人民政府应当把档案事业的建设列入本地区国民经济和社会发展计划，加强档案信息化建设，拓展档案信息资源公共性服务功能，保障档案事业的发展与经济和社会发展相适应。 -/
def norm_9e9aaedc9ae2_4 : Norm := ⟨"本市各级人民政府", "把档案事业的建设列入本地区国民经济和社会发展计划，加强档案信息化建设，拓展档案信息资源公共性服务功能，保障档案事业的发展与经济和社会发展相适应", .require⟩
theorem cases_9e9aaedc9ae2_4 : Cases norm_9e9aaedc9ae2_4 .aligned .opposed := obligation _ _

/- 原文节选　第八条　档案工作人员应当具备档案专业知识，并接受专业培训。 -/
def norm_9e9aaedc9ae2_8 : Norm := ⟨"档案工作人员", "具备档案专业知识，并接受专业培训", .require⟩
theorem cases_9e9aaedc9ae2_8 : Cases norm_9e9aaedc9ae2_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　档案行政管理部门应当在国家法律、法规和本条例设定的处罚幅度范围内，根据违法行为的事实、情节、危害程度，制定实施处罚的具体标准，报市人民政府批准。 -/
def norm_9e9aaedc9ae2_29 : Norm := ⟨"档案行政管理部门", "在国家法律、法规和本条例设定的处罚幅度范围内，根据违法行为的事实、情节、危害程度，制定实施处罚的具体标准，报市人民政府批准", .require⟩
theorem cases_9e9aaedc9ae2_29 : Cases norm_9e9aaedc9ae2_29 .aligned .opposed := obligation _ _

/- 《南京市森林消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e456512358
-/
/- 原文节选　第四条　各级人民政府应当将森林消防工作纳入国民经济和社会发展计划，并按照规定将森林消防经费列入财政年度预算，实行专款专用。 -/
def norm_70f6535ed6b5_4 : Norm := ⟨"各级人民政府", "将森林消防工作纳入国民经济和社会发展计划，并按照规定将森林消防经费列入财政年度预算，实行专款专用", .require⟩
theorem cases_70f6535ed6b5_4 : Cases norm_70f6535ed6b5_4 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　林区单位应当根据消防工作需要配备专职或者兼职护林员。 -/
def norm_70f6535ed6b5_11 : Norm := ⟨"林区单位", "根据消防工作需要配备专职或者兼职护林员", .require⟩
theorem cases_70f6535ed6b5_11 : Cases norm_70f6535ed6b5_11 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　任何单位和个人不得损坏、挪用、违法拆除森林消防设施，堵塞防火通道，破坏森林防火隔离带。 -/
def norm_70f6535ed6b5_19 : Norm := ⟨"任何单位和个人", "损坏、挪用、违法拆除森林消防设施，堵塞防火通道，破坏森林防火隔离带", .forbid⟩
theorem cases_70f6535ed6b5_19 : Cases norm_70f6535ed6b5_19 .opposed .aligned := prohibition _ _

/- 《南京市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e1815412f8
-/
/- 原文节选　第三十一条　人力资源和社会保障行政主管部门应当会同残疾人联合会组织开展残疾人技能鉴定，对接受职业技能培训、取得职业资格证书、职业技能等级证书或者专项职业能力证书的残疾人，按照有关规定给予职业技能培训和鉴定补贴。 -/
def norm_b6dd69a2af10_31 : Norm := ⟨"人力资源和社会保障行政主管部门", "会同残疾人联合会组织开展残疾人技能鉴定，对接受职业技能培训、取得职业资格证书、职业技能等级证书或者专项职业能力证书的残疾人，按照有关规定给予职业技能培训和鉴定补贴", .require⟩
theorem cases_b6dd69a2af10_31 : Cases norm_b6dd69a2af10_31 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　任何单位和个人不得损毁、擅自占用无障碍设施或者改变无障碍设施的用途。 -/
def norm_b6dd69a2af10_48 : Norm := ⟨"任何单位和个人", "损毁、擅自占用无障碍设施或者改变无障碍设施的用途", .forbid⟩
theorem cases_b6dd69a2af10_48 : Cases norm_b6dd69a2af10_48 .opposed .aligned := prohibition _ _

/- 《南京市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec033719f71a7
-/
/- 原文节选　第七条　市人民政府应当制定鼓励和扶持民用建筑节能的政策措施，对在民用建筑节能工作中作出突出贡献的单位和个人给予表彰或者奖励。 -/
def norm_4ac63fd6c002_7 : Norm := ⟨"市人民政府", "制定鼓励和扶持民用建筑节能的政策措施，对在民用建筑节能工作中作出突出贡献的单位和个人给予表彰或者奖励", .require⟩
theorem cases_4ac63fd6c002_7 : Cases norm_4ac63fd6c002_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市城乡建设行政主管部门应当组织编制民用建筑节能规划。 -/
def norm_4ac63fd6c002_8 : Norm := ⟨"市城乡建设行政主管部门", "组织编制民用建筑节能规划", .require⟩
theorem cases_4ac63fd6c002_8 : Cases norm_4ac63fd6c002_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　施工图设计文件审查机构应当按照民用建筑节能强制性标准对施工图设计文件进行审查。 -/
def norm_4ac63fd6c002_21 : Norm := ⟨"施工图设计文件审查机构", "按照民用建筑节能强制性标准对施工图设计文件进行审查", .require⟩
theorem cases_4ac63fd6c002_21 : Cases norm_4ac63fd6c002_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　建设单位应当在施工现场，根据审查合格的施工图设计文件，公示使用的节能技术、产品信息和采取的节能措施。 -/
def norm_4ac63fd6c002_22 : Norm := ⟨"建设单位", "在施工现场，根据审查合格的施工图设计文件，公示使用的节能技术、产品信息和采取的节能措施", .require⟩
theorem cases_4ac63fd6c002_22 : Cases norm_4ac63fd6c002_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　施工单位应当按照审查合格的施工图设计文件和民用建筑节能强制性标准组织施工。 -/
def norm_4ac63fd6c002_23 : Norm := ⟨"施工单位", "按照审查合格的施工图设计文件和民用建筑节能强制性标准组织施工", .require⟩
theorem cases_4ac63fd6c002_23 : Cases norm_4ac63fd6c002_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　监理单位应当按照工程监理规范，编制民用建筑节能专项监理实施细则，依法实施监理。 -/
def norm_4ac63fd6c002_24 : Norm := ⟨"监理单位", "按照工程监理规范，编制民用建筑节能专项监理实施细则，依法实施监理", .require⟩
theorem cases_4ac63fd6c002_24 : Cases norm_4ac63fd6c002_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　建设工程质量监督机构应当编制民用建筑节能工程专项监督方案，并实施监督。 -/
def norm_4ac63fd6c002_25 : Norm := ⟨"建设工程质量监督机构", "编制民用建筑节能工程专项监督方案，并实施监督", .require⟩
theorem cases_4ac63fd6c002_25 : Cases norm_4ac63fd6c002_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　市节能行政主管部门应当会同市城乡建设行政主管部门加强对国家机关办公建筑和大型公共建筑的能耗管理，制定国家机关办公建筑和大型公共建筑年度用电标准，并根据经济和社会发展状况进行调整。 -/
def norm_4ac63fd6c002_38 : Norm := ⟨"市节能行政主管部门", "会同市城乡建设行政主管部门加强对国家机关办公建筑和大型公共建筑的能耗管理，制定国家机关办公建筑和大型公共建筑年度用电标准，并根据经济和社会发展状况进行调整", .require⟩
theorem cases_4ac63fd6c002_38 : Cases norm_4ac63fd6c002_38 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　管理机关事务工作的机构应当制定公共机构的办公建筑能耗管理制度，监测建筑能耗数据，对重点用能建筑进行能源审计。 -/
def norm_4ac63fd6c002_39 : Norm := ⟨"管理机关事务工作的机构", "制定公共机构的办公建筑能耗管理制度，监测建筑能耗数据，对重点用能建筑进行能源审计", .require⟩
theorem cases_4ac63fd6c002_39 : Cases norm_4ac63fd6c002_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　市城乡建设行政主管部门应当加强民用建筑节能监管体系的建设，建立民用建筑能耗信息传输和监测平台，开展民用建筑用能情况调查统计和分析评价。 -/
def norm_4ac63fd6c002_40 : Norm := ⟨"市城乡建设行政主管部门", "加强民用建筑节能监管体系的建设，建立民用建筑能耗信息传输和监测平台，开展民用建筑用能情况调查统计和分析评价", .require⟩
theorem cases_4ac63fd6c002_40 : Cases norm_4ac63fd6c002_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　市节能行政主管部门应当推广使用先进的民用建筑节能技术和产品，限制和淘汰落后的耗能产品和工艺，扶持和促进可再生能源产业的发展。 -/
def norm_4ac63fd6c002_42 : Norm := ⟨"市节能行政主管部门", "推广使用先进的民用建筑节能技术和产品，限制和淘汰落后的耗能产品和工艺，扶持和促进可再生能源产业的发展", .require⟩
theorem cases_4ac63fd6c002_42 : Cases norm_4ac63fd6c002_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　市场监督管理行政主管部门应当加强对民用建筑节能产品的生产、销售等环节的监督管理。 -/
def norm_4ac63fd6c002_44 : Norm := ⟨"市场监督管理行政主管部门", "加强对民用建筑节能产品的生产、销售等环节的监督管理", .require⟩
theorem cases_4ac63fd6c002_44 : Cases norm_4ac63fd6c002_44 .aligned .opposed := obligation _ _

/- 《南京市水库保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c5fbc815134
-/
/- 原文节选　第十六条　水库管理单位应当在水库大坝、泄洪与灌溉控制建筑物以及有关设施上设立安全警示和管理标志。 -/
def norm_92795730f937_16 : Norm := ⟨"水库管理单位", "在水库大坝、泄洪与灌溉控制建筑物以及有关设施上设立安全警示和管理标志", .require⟩
theorem cases_92795730f937_16 : Cases norm_92795730f937_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　水行政主管部门应当建立和完善水文观测设施，加强水量监测。 -/
def norm_92795730f937_17 : Norm := ⟨"水行政主管部门", "建立和完善水文观测设施，加强水量监测", .require⟩
theorem cases_92795730f937_17 : Cases norm_92795730f937_17 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　水库风景区管理机构应当组织编制水库风景区建设规划，由水行政主管部门审查，按照规定程序报批，并报上一级水行政主管部门备案后公布。 -/
def norm_92795730f937_33 : Norm := ⟨"水库风景区管理机构", "组织编制水库风景区建设规划，由水行政主管部门审查，按照规定程序报批，并报上一级水行政主管部门备案后公布", .require⟩
theorem cases_92795730f937_33 : Cases norm_92795730f937_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　水库风景区管理机构应当建立并完善管理和保护制度，合理划分功能分区，落实管护措施，明确管理责任。 -/
def norm_92795730f937_34 : Norm := ⟨"水库风景区管理机构", "建立并完善管理和保护制度，合理划分功能分区，落实管护措施，明确管理责任", .require⟩
theorem cases_92795730f937_34 : Cases norm_92795730f937_34 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　水行政主管部门应当会同有关单位对水库安全责任制、机构人员、工程设施、管理制度、应急预案等落实情况进行监督检查，了解辖区内水库安全总体状况，对存在问题提出整改要求，对重大安全隐患重点督办。 -/
def norm_92795730f937_40 : Norm := ⟨"水行政主管部门", "会同有关单位对水库安全责任制、机构人员、工程设施、管理制度、应急预案等落实情况进行监督检查，了解辖区内水库安全总体状况，对存在问题提出整改要求，对重大安全隐患重点督办", .require⟩
theorem cases_92795730f937_40 : Cases norm_92795730f937_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　水库主管单位应当对水库可能出现的溃坝特征、淹没范围和灾情损失等进行预估，编制水库大坝安全管理应急预案，报区人民政府或者江北新区管理机构批准，并报市水行政主管部门备案。 -/
def norm_92795730f937_41 : Norm := ⟨"水库主管单位", "对水库可能出现的溃坝特征、淹没范围和灾情损失等进行预估，编制水库大坝安全管理应急预案，报区人民政府或者江北新区管理机构批准，并报市水行政主管部门备案", .require⟩
theorem cases_92795730f937_41 : Cases norm_92795730f937_41 .aligned .opposed := obligation _ _

/- 《南京市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0803ac8bc6ec2
-/
/- 原文节选　第二十二条　城镇污水集中处理设施运营单位应当确保污水集中处理设施正常运行，确保出水水质达到国家和省规定的标准。 -/
def norm_ef787242ea2c_22 : Norm := ⟨"城镇污水集中处理设施运营单位", "确保污水集中处理设施正常运行，确保出水水质达到国家和省规定的标准", .require⟩
theorem cases_ef787242ea2c_22 : Cases norm_ef787242ea2c_22 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　市水务主管部门应当会同生态环境、规划和自然资源、农业农村、绿化园林等有关部门，根据水环境保护目标和实际需求，结合水资源开发利用等专项规划，编制重点水体综合治理方案，报市人民政府批准后实施。 -/
def norm_ef787242ea2c_31 : Norm := ⟨"市水务主管部门", "会同生态环境、规划和自然资源、农业农村、绿化园林等有关部门，根据水环境保护目标和实际需求，结合水资源开发利用等专项规划，编制重点水体综合治理方案，报市人民政府批准后实施", .require⟩
theorem cases_ef787242ea2c_31 : Cases norm_ef787242ea2c_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　实行排污许可重点管理的企业事业单位和其他生产经营者应当设置水污染物排放自动监测设备，保证其正常运行，并与生态环境主管部门的监控设备联网。 -/
def norm_ef787242ea2c_38 : Norm := ⟨"实行排污许可重点管理的企业事业单位和其他生产经营者", "设置水污染物排放自动监测设备，保证其正常运行，并与生态环境主管部门的监控设备联网", .require⟩
theorem cases_ef787242ea2c_38 : Cases norm_ef787242ea2c_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　生态环境主管部门应当会同有关部门组织编制突发水环境事件应急预案，报本级人民政府批准后发布。 -/
def norm_ef787242ea2c_41 : Norm := ⟨"生态环境主管部门", "会同有关部门组织编制突发水环境事件应急预案，报本级人民政府批准后发布", .require⟩
theorem cases_ef787242ea2c_41 : Cases norm_ef787242ea2c_41 .aligned .opposed := obligation _ _

/- 《南京市汤山旅游资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff7f51165b7
-/
/- 原文节选　第七条　保护范围内的单位和个人应当遵守法律、法规和本条例规定，配合做好汤山旅游资源保护工作，接受管理机构和相关行政主管部门的监督。 -/
def norm_4e05b612cca1_7 : Norm := ⟨"保护范围内的单位和个人", "遵守法律、法规和本条例规定，配合做好汤山旅游资源保护工作，接受管理机构和相关行政主管部门的监督", .require⟩
theorem cases_4e05b612cca1_7 : Cases norm_4e05b612cca1_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　江宁区人民政府应当会同市规划、旅游等行政主管部门组织编制汤山旅游资源保护规划，报市人民政府批准后实施。 -/
def norm_4e05b612cca1_9 : Norm := ⟨"江宁区人民政府", "会同市规划、旅游等行政主管部门组织编制汤山旅游资源保护规划，报市人民政府批准后实施", .require⟩
theorem cases_4e05b612cca1_9 : Cases norm_4e05b612cca1_9 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　井权单位应当按照规定安装取水计量设施，实行计量取水，并保证取水计量设施正常使用。 -/
def norm_4e05b612cca1_19 : Norm := ⟨"井权单位", "按照规定安装取水计量设施，实行计量取水，并保证取水计量设施正常使用", .require⟩
theorem cases_4e05b612cca1_19 : Cases norm_4e05b612cca1_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　井权单位应当遵循节约用水的原则，采用先进技术、工艺和设备，提高综合利用率。 -/
def norm_4e05b612cca1_20 : Norm := ⟨"井权单位", "遵循节约用水的原则，采用先进技术、工艺和设备，提高综合利用率", .require⟩
theorem cases_4e05b612cca1_20 : Cases norm_4e05b612cca1_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　管理机构应当对列入汤山旅游资源保护名录的景点景区进行调查登记、鉴定分级、建立档案，制定景点景区管理制度，明确管理单位，指导管理单位制定和落实具体保护管理措施。 -/
def norm_4e05b612cca1_25 : Norm := ⟨"管理机构", "对列入汤山旅游资源保护名录的景点景区进行调查登记、鉴定分级、建立档案，制定景点景区管理制度，明确管理单位，指导管理单位制定和落实具体保护管理措施", .require⟩
theorem cases_4e05b612cca1_25 : Cases norm_4e05b612cca1_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　景点景区管理单位应当改善交通、服务设施和游览条件，提高旅游服务质量，制止扰乱旅游秩序、破坏景观景物的行为，保障旅游者的安全。 -/
def norm_4e05b612cca1_27 : Norm := ⟨"景点景区管理单位", "改善交通、服务设施和游览条件，提高旅游服务质量，制止扰乱旅游秩序、破坏景观景物的行为，保障旅游者的安全", .require⟩
theorem cases_4e05b612cca1_27 : Cases norm_4e05b612cca1_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　景点景区管理单位应当开展植树造林、封山育林、护林防火、林业有害生物防治等工作。 -/
def norm_4e05b612cca1_28 : Norm := ⟨"景点景区管理单位", "开展植树造林、封山育林、护林防火、林业有害生物防治等工作", .require⟩
theorem cases_4e05b612cca1_28 : Cases norm_4e05b612cca1_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　景点景区管理单位应当制定和落实本单位的应急方案和相关保护措施。 -/
def norm_4e05b612cca1_31 : Norm := ⟨"景点景区管理单位", "制定和落实本单位的应急方案和相关保护措施", .require⟩
theorem cases_4e05b612cca1_31 : Cases norm_4e05b612cca1_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　管理机构应当建立定期巡查制度，加强对景点景区资源保护和利用的监督、检查工作。 -/
def norm_4e05b612cca1_37 : Norm := ⟨"管理机构", "建立定期巡查制度，加强对景点景区资源保护和利用的监督、检查工作", .require⟩
theorem cases_4e05b612cca1_37 : Cases norm_4e05b612cca1_37 .aligned .opposed := obligation _ _

/- 《南京市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a2df870238f
-/
/- 原文节选　第二十八条　发展和改革行政主管部门应当组织编制公共服务规划，合理配置基本公共服务资源，引导流动人口有序流动。 -/
def norm_7554387f4172_28 : Norm := ⟨"发展和改革行政主管部门", "组织编制公共服务规划，合理配置基本公共服务资源，引导流动人口有序流动", .require⟩
theorem cases_7554387f4172_28 : Cases norm_7554387f4172_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　住房保障和房产行政主管部门应当按照规定将流动人口纳入住房保障范围，逐步扩大流动人口保障性住房覆盖面，为符合条件的居住证持有人提供保障性租赁住房、租赁补贴等。 -/
def norm_7554387f4172_32 : Norm := ⟨"住房保障和房产行政主管部门", "按照规定将流动人口纳入住房保障范围，逐步扩大流动人口保障性住房覆盖面，为符合条件的居住证持有人提供保障性租赁住房、租赁补贴等", .require⟩
theorem cases_7554387f4172_32 : Cases norm_7554387f4172_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　卫生健康行政主管部门应当将流动人口纳入公共卫生服务范围，组织相关单位开展流动人口健康教育、传染病防治、疫苗接种、妇幼保健、卫生计生等服务。 -/
def norm_7554387f4172_33 : Norm := ⟨"卫生健康行政主管部门", "将流动人口纳入公共卫生服务范围，组织相关单位开展流动人口健康教育、传染病防治、疫苗接种、妇幼保健、卫生计生等服务", .require⟩
theorem cases_7554387f4172_33 : Cases norm_7554387f4172_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　教育行政主管部门应当将流动人口子女教育纳入教育事业发展规划，督促和指导中小学校做好流动人口子女教育工作。 -/
def norm_7554387f4172_34 : Norm := ⟨"教育行政主管部门", "将流动人口子女教育纳入教育事业发展规划，督促和指导中小学校做好流动人口子女教育工作", .require⟩
theorem cases_7554387f4172_34 : Cases norm_7554387f4172_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　司法行政主管部门应当按照规定组织开展流动人口法治宣传教育、法律咨询和人民调解工作，引导流动人口依法维护合法权益。 -/
def norm_7554387f4172_35 : Norm := ⟨"司法行政主管部门", "按照规定组织开展流动人口法治宣传教育、法律咨询和人民调解工作，引导流动人口依法维护合法权益", .require⟩
theorem cases_7554387f4172_35 : Cases norm_7554387f4172_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　民政行政主管部门应当按照规定做好流动人口中生活无着流浪乞讨人员的救助管理和流浪未成年人的救助保护工作。 -/
def norm_7554387f4172_36 : Norm := ⟨"民政行政主管部门", "按照规定做好流动人口中生活无着流浪乞讨人员的救助管理和流浪未成年人的救助保护工作", .require⟩
theorem cases_7554387f4172_36 : Cases norm_7554387f4172_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　文化和旅游行政主管部门应当为流动人口提供公共文化服务，组织开展各类文化活动，满足流动人口精神文化需求。 -/
def norm_7554387f4172_37 : Norm := ⟨"文化和旅游行政主管部门", "为流动人口提供公共文化服务，组织开展各类文化活动，满足流动人口精神文化需求", .require⟩
theorem cases_7554387f4172_37 : Cases norm_7554387f4172_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　市人民政府应当综合经济社会发展水平、城市综合承载能力和提供基本公共服务能力，按照公开公平、稳步有序原则制定本市流动人口落户政策，具体办法由市人民政府另行制定。 -/
def norm_7554387f4172_38 : Norm := ⟨"市人民政府", "综合经济社会发展水平、城市综合承载能力和提供基本公共服务能力，按照公开公平、稳步有序原则制定本市流动人口落户政策，具体办法由市人民政府另行制定", .require⟩
theorem cases_7554387f4172_38 : Cases norm_7554387f4172_38 .aligned .opposed := obligation _ _

/- 《南京市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541042f6d1cdc
-/
/- 原文节选　第二十三条　消防救援机构应当规范优化指挥调度机制，统一指挥调度地方专兼职消防队伍，与防汛抗旱、森林防火、水域、化工等专业应急救援队伍、志愿者队伍建立共训共练、救援合作机制。 -/
def norm_46663b52e1c9_23 : Norm := ⟨"消防救援机构", "规范优化指挥调度机制，统一指挥调度地方专兼职消防队伍，与防汛抗旱、森林防火、水域、化工等专业应急救援队伍、志愿者队伍建立共训共练、救援合作机制", .require⟩
theorem cases_46663b52e1c9_23 : Cases norm_46663b52e1c9_23 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　学校应当针对不同年龄阶段学生的认知特点，开展各种形式的日常消防安全教育。 -/
def norm_46663b52e1c9_55 : Norm := ⟨"学校", "针对不同年龄阶段学生的认知特点，开展各种形式的日常消防安全教育", .require⟩
theorem cases_46663b52e1c9_55 : Cases norm_46663b52e1c9_55 .aligned .opposed := obligation _ _

/- 原文节选　第六十条　设有消防控制室的单位应当按照有关规定保存竣工后的总平面布局图、建筑消防设施平面布置图、建筑消防设施系统图以及安全出口布置图、重点部位位置图等资料，并在应急救援时及时提供。 -/
def norm_46663b52e1c9_60 : Norm := ⟨"设有消防控制室的单位", "按照有关规定保存竣工后的总平面布局图、建筑消防设施平面布置图、建筑消防设施系统图以及安全出口布置图、重点部位位置图等资料，并在应急救援时及时提供", .require⟩
theorem cases_46663b52e1c9_60 : Cases norm_46663b52e1c9_60 .aligned .opposed := obligation _ _

/- 原文节选　第六十四条　消防救援机构应当对机关、团体、企业、事业等单位遵守消防法律、法规的情况依法进行监督检查，定期向社会公布影响公共安全的重大火灾隐患。 -/
def norm_46663b52e1c9_64 : Norm := ⟨"消防救援机构", "对机关、团体、企业、事业等单位遵守消防法律、法规的情况依法进行监督检查，定期向社会公布影响公共安全的重大火灾隐患", .require⟩
theorem cases_46663b52e1c9_64 : Cases norm_46663b52e1c9_64 .aligned .opposed := obligation _ _

/- 原文节选　第六十五条　有关部门应当结合本行业、本系统特点，明确重点检查对象、重点检查区域，加强消防安全指导和检查。 -/
def norm_46663b52e1c9_65 : Norm := ⟨"有关部门", "结合本行业、本系统特点，明确重点检查对象、重点检查区域，加强消防安全指导和检查", .require⟩
theorem cases_46663b52e1c9_65 : Cases norm_46663b52e1c9_65 .aligned .opposed := obligation _ _

/- 《南京市渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b762492bf1bc1
-/
/- 原文节选　第八条　渔业行政主管部门应当加强水产种质资源的保护，对国家和省确定的水产种质资源保护区实施特别保护和管理。 -/
def norm_1e05d82c6c55_8 : Norm := ⟨"渔业行政主管部门", "加强水产种质资源的保护，对国家和省确定的水产种质资源保护区实施特别保护和管理", .require⟩
theorem cases_1e05d82c6c55_8 : Cases norm_1e05d82c6c55_8 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　渔业行政主管部门应当指导养殖生产者按照操作规程从事养殖生产，并提供技术培训、咨询等服务。 -/
def norm_1e05d82c6c55_12 : Norm := ⟨"渔业行政主管部门", "指导养殖生产者按照操作规程从事养殖生产，并提供技术培训、咨询等服务", .require⟩
theorem cases_1e05d82c6c55_12 : Cases norm_1e05d82c6c55_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市渔业行政主管部门应当定期组织开展渔业资源增殖放流，鼓励单位和个人参与渔业资源增殖放流。 -/
def norm_1e05d82c6c55_14 : Norm := ⟨"市渔业行政主管部门", "定期组织开展渔业资源增殖放流，鼓励单位和个人参与渔业资源增殖放流", .require⟩
theorem cases_1e05d82c6c55_14 : Cases norm_1e05d82c6c55_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　渔业行政主管部门应当规划设立增殖苗种生产基地，扩大增殖品种、数量和范围，保障增殖苗种供应。 -/
def norm_1e05d82c6c55_16 : Norm := ⟨"渔业行政主管部门", "规划设立增殖苗种生产基地，扩大增殖品种、数量和范围，保障增殖苗种供应", .require⟩
theorem cases_1e05d82c6c55_16 : Cases norm_1e05d82c6c55_16 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　渔业行政主管部门应当在长江、水阳江、石臼湖和固城湖等天然渔业水域建立渔业资源监测点，对渔业资源状况进行监测，按照规定公告监测结果。 -/
def norm_1e05d82c6c55_31 : Norm := ⟨"渔业行政主管部门", "在长江、水阳江、石臼湖和固城湖等天然渔业水域建立渔业资源监测点，对渔业资源状况进行监测，按照规定公告监测结果", .require⟩
theorem cases_1e05d82c6c55_31 : Cases norm_1e05d82c6c55_31 .aligned .opposed := obligation _ _

/- 《南京市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b7224304648e6
-/
/- 原文节选　第十条　林业主管部门应当会同规划和自然资源、水行政等部门依据国土空间规划和上一级湿地保护规划编制本区域内的湿地保护规划，广泛征求有关部门、专家和公众的意见，报本级人民政府批准后组织实施。 -/
def norm_917950f65257_10 : Norm := ⟨"林业主管部门", "会同规划和自然资源、水行政等部门依据国土空间规划和上一级湿地保护规划编制本区域内的湿地保护规划，广泛征求有关部门、专家和公众的意见，报本级人民政府批准后组织实施", .require⟩
theorem cases_917950f65257_10 : Cases norm_917950f65257_10 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市人民政府应当按照省林业、自然资源主管部门确定的本市湿地面积总量管控目标，确定区、江北新区湿地面积总量管控目标，保持湿地面积稳定，提升湿地生态功能。 -/
def norm_917950f65257_14 : Norm := ⟨"市人民政府", "按照省林业、自然资源主管部门确定的本市湿地面积总量管控目标，确定区、江北新区湿地面积总量管控目标，保持湿地面积稳定，提升湿地生态功能", .require⟩
theorem cases_917950f65257_14 : Cases norm_917950f65257_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　林业主管部门应当根据湿地保护工作需要，设立本区域内的湿地监测站点，建立健全湿地资源监测体系，加强对一般湿地的动态监测，利用数字化手段及时掌握湿地分布、面积、水量、生物多样性、受威胁状况等变化信息，依据监测数据对湿地生态状况进行评估，依法发布预警信息。 -/
def norm_917950f65257_23 : Norm := ⟨"林业主管部门", "根据湿地保护工作需要，设立本区域内的湿地监测站点，建立健全湿地资源监测体系，加强对一般湿地的动态监测，利用数字化手段及时掌握湿地分布、面积、水量、生物多样性、受威胁状况等变化信息，依据监测数据对湿地生态状况进行评估，依法发布预警信息", .require⟩
theorem cases_917950f65257_23 : Cases norm_917950f65257_23 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　区人民政府和江北新区管理机构应当建立本地区湿地后备资源库。 -/
def norm_917950f65257_41 : Norm := ⟨"区人民政府和江北新区管理机构", "建立本地区湿地后备资源库", .require⟩
theorem cases_917950f65257_41 : Cases norm_917950f65257_41 .aligned .opposed := obligation _ _

/- 《南京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc443f7023098
-/
/- 原文节选　第七条　燃气行业协会应当加强行业自律管理，提供行业信息、咨询、培训等服务，促进燃气经营者提高服务质量和技术水平。 -/
def norm_13a148e8e314_7 : Norm := ⟨"燃气行业协会", "加强行业自律管理，提供行业信息、咨询、培训等服务，促进燃气经营者提高服务质量和技术水平", .require⟩
theorem cases_13a148e8e314_7 : Cases norm_13a148e8e314_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　燃气主管部门应当会同发展和改革、规划和自然资源等行政主管部门，根据国民经济和社会发展规划、国土空间规划、能源规划和上一级燃气发展规划，编制燃气发展规划，按照规定程序报经审批。 -/
def norm_13a148e8e314_8 : Norm := ⟨"燃气主管部门", "会同发展和改革、规划和自然资源等行政主管部门，根据国民经济和社会发展规划、国土空间规划、能源规划和上一级燃气发展规划，编制燃气发展规划，按照规定程序报经审批", .require⟩
theorem cases_13a148e8e314_8 : Cases norm_13a148e8e314_8 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　燃气主管部门应当会同公安、应急管理、交通运输、消防救援机构等有关部门和单位制定燃气事故应急预案，明确应急机构的组成、职责、应急行动方案等内容，报同级人民政府批准。 -/
def norm_13a148e8e314_33 : Norm := ⟨"燃气主管部门", "会同公安、应急管理、交通运输、消防救援机构等有关部门和单位制定燃气事故应急预案，明确应急机构的组成、职责、应急行动方案等内容，报同级人民政府批准", .require⟩
theorem cases_13a148e8e314_33 : Cases norm_13a148e8e314_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　燃气经营者应当开展燃气输配管道完整性管理，建立健全安全评估和风险管理体系，对本单位的燃气设施定期进行检查。 -/
def norm_13a148e8e314_35 : Norm := ⟨"燃气经营者", "开展燃气输配管道完整性管理，建立健全安全评估和风险管理体系，对本单位的燃气设施定期进行检查", .require⟩
theorem cases_13a148e8e314_35 : Cases norm_13a148e8e314_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　任何单位和个人不得为无证经营燃气行为提供生产经营场所或者充装、运输、保管、仓储等条件。 -/
def norm_13a148e8e314_36 : Norm := ⟨"任何单位和个人", "为无证经营燃气行为提供生产经营场所或者充装、运输、保管、仓储等条件", .forbid⟩
theorem cases_13a148e8e314_36 : Cases norm_13a148e8e314_36 .opposed .aligned := prohibition _ _

/- 原文节选　第三十七条　燃气经营者应当制定年度入户安全检查计划。 -/
def norm_13a148e8e314_37 : Norm := ⟨"燃气经营者", "制定年度入户安全检查计划", .require⟩
theorem cases_13a148e8e314_37 : Cases norm_13a148e8e314_37 .aligned .opposed := obligation _ _

/- 《南京市献血条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f16da78a04d7
-/
/- 原文节选　第九条　市人民政府应当根据本市用血需求，制定年度献血计划并组织实施。 -/
def norm_64ce80d6b047_9 : Norm := ⟨"市人民政府", "根据本市用血需求，制定年度献血计划并组织实施", .require⟩
theorem cases_64ce80d6b047_9 : Cases norm_64ce80d6b047_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市卫生健康行政主管部门应当建立全市统一的献血工作信息平台，连通相关行政主管部门、疾病控制单位和医疗机构，实现信息发布、采供血安全、医疗临床用血调配和费用核销、应急用血管理信息化。 -/
def norm_64ce80d6b047_12 : Norm := ⟨"市卫生健康行政主管部门", "建立全市统一的献血工作信息平台，连通相关行政主管部门、疾病控制单位和医疗机构，实现信息发布、采供血安全、医疗临床用血调配和费用核销、应急用血管理信息化", .require⟩
theorem cases_64ce80d6b047_12 : Cases norm_64ce80d6b047_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市卫生健康行政主管部门应当建立献血预备人员信息库，鼓励公民自愿加入，鼓励国家机关、企业事业单位和社会团体组织单位员工自愿加入。 -/
def norm_64ce80d6b047_14 : Norm := ⟨"市卫生健康行政主管部门", "建立献血预备人员信息库，鼓励公民自愿加入，鼓励国家机关、企业事业单位和社会团体组织单位员工自愿加入", .require⟩
theorem cases_64ce80d6b047_14 : Cases norm_64ce80d6b047_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　医疗机构应当使用卫生健康行政主管部门指定血站提供的血液，按照规定设置输血科或者血库，配备专业技术人员、设施和设备，建立血液库存动态预警机制，并与献血工作信息平台联网。 -/
def norm_64ce80d6b047_25 : Norm := ⟨"医疗机构", "使用卫生健康行政主管部门指定血站提供的血液，按照规定设置输血科或者血库，配备专业技术人员、设施和设备，建立血液库存动态预警机制，并与献血工作信息平台联网", .require⟩
theorem cases_64ce80d6b047_25 : Cases norm_64ce80d6b047_25 .aligned .opposed := obligation _ _

/- 《南京市玄武湖景区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1013e10ac
-/
/- 原文节选　第七条　市人民政府应当组织有关单位根据南京钟山风景名胜区总体规划编制景区详细规划。 -/
def norm_9cf3b30dee67_7 : Norm := ⟨"市人民政府", "组织有关单位根据南京钟山风景名胜区总体规划编制景区详细规划", .require⟩
theorem cases_9cf3b30dee67_7 : Cases norm_9cf3b30dee67_7 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市人民政府应当组织园林、规划、建设、旅游、文物、宗教事务、环境保护等行政主管部门以及玄武区人民政府，根据景区详细规划统一编制景区资源整合、利用和发展计划。 -/
def norm_9cf3b30dee67_16 : Norm := ⟨"市人民政府", "组织园林、规划、建设、旅游、文物、宗教事务、环境保护等行政主管部门以及玄武区人民政府，根据景区详细规划统一编制景区资源整合、利用和发展计划", .require⟩
theorem cases_9cf3b30dee67_16 : Cases norm_9cf3b30dee67_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　景区管理单位应当结合景区的自然生态特性和历史文化内涵，培育景区文化、水上休闲、娱乐等特色旅游项目，合理确定游览线路和接待容量。 -/
def norm_9cf3b30dee67_17 : Norm := ⟨"景区管理单位", "结合景区的自然生态特性和历史文化内涵，培育景区文化、水上休闲、娱乐等特色旅游项目，合理确定游览线路和接待容量", .require⟩
theorem cases_9cf3b30dee67_17 : Cases norm_9cf3b30dee67_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市人民政府及其有关行政主管部门应当采取措施，加强对玄武湖的保护，提升玄武湖水质，改善玄武湖生态环境。 -/
def norm_9cf3b30dee67_18 : Norm := ⟨"市人民政府及其有关行政主管部门", "采取措施，加强对玄武湖的保护，提升玄武湖水质，改善玄武湖生态环境", .require⟩
theorem cases_9cf3b30dee67_18 : Cases norm_9cf3b30dee67_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　环境保护行政主管部门应当定期监测玄武湖水质。 -/
def norm_9cf3b30dee67_21 : Norm := ⟨"环境保护行政主管部门", "定期监测玄武湖水质", .require⟩
theorem cases_9cf3b30dee67_21 : Cases norm_9cf3b30dee67_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　景区管理单位应当建立健全景区安全保障制度，加强游览安全管理，在危险地带设置安全警示标牌和防护设施，建立应急管理机制，落实救助机构和救助人员职责，及时处理突发事件。 -/
def norm_9cf3b30dee67_28 : Norm := ⟨"景区管理单位", "建立健全景区安全保障制度，加强游览安全管理，在危险地带设置安全警示标牌和防护设施，建立应急管理机制，落实救助机构和救助人员职责，及时处理突发事件", .require⟩
theorem cases_9cf3b30dee67_28 : Cases norm_9cf3b30dee67_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　玄武湖管理机构应当对玄武湖公园内用于观光游览等经营服务的船舶、车辆实行总量控制。 -/
def norm_9cf3b30dee67_32 : Norm := ⟨"玄武湖管理机构", "对玄武湖公园内用于观光游览等经营服务的船舶、车辆实行总量控制", .require⟩
theorem cases_9cf3b30dee67_32 : Cases norm_9cf3b30dee67_32 .aligned .opposed := obligation _ _

/- 《南京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0b3aa23007d
-/
/- 原文节选　第十一条　市城市管理行政主管部门应当会同市发展和改革、规划和自然资源、生态环境、城乡建设、住房保障和房产等行政主管部门，编制市环境卫生专项规划，并依法征求专家和公众意见，报市人民政府批准后公布实施。 -/
def norm_ed9d801dc2e4_11 : Norm := ⟨"市城市管理行政主管部门", "会同市发展和改革、规划和自然资源、生态环境、城乡建设、住房保障和房产等行政主管部门，编制市环境卫生专项规划，并依法征求专家和公众意见，报市人民政府批准后公布实施", .require⟩
theorem cases_ed9d801dc2e4_11 : Cases norm_ed9d801dc2e4_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市城市管理行政主管部门应当会同市发展和改革、规划和自然资源、城乡建设、住房保障和房产、市场监管等行政主管部门，编制建设工程配套生活垃圾分类设施建设标准。 -/
def norm_ed9d801dc2e4_13 : Norm := ⟨"市城市管理行政主管部门", "会同市发展和改革、规划和自然资源、城乡建设、住房保障和房产、市场监管等行政主管部门，编制建设工程配套生活垃圾分类设施建设标准", .require⟩
theorem cases_ed9d801dc2e4_13 : Cases norm_ed9d801dc2e4_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　市人民政府应当制定低价值可回收物资源化再利用扶持政策，引导、支持企业开展低价值可回收物的资源化再利用。 -/
def norm_ed9d801dc2e4_23 : Norm := ⟨"市人民政府", "制定低价值可回收物资源化再利用扶持政策，引导、支持企业开展低价值可回收物的资源化再利用", .require⟩
theorem cases_ed9d801dc2e4_23 : Cases norm_ed9d801dc2e4_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市城市管理行政主管部门应当会同相关行政主管部门，根据生活垃圾分类标准，同步制定本市生活垃圾分类指导目录，并向社会公布。 -/
def norm_ed9d801dc2e4_24 : Norm := ⟨"市城市管理行政主管部门", "会同相关行政主管部门，根据生活垃圾分类标准，同步制定本市生活垃圾分类指导目录，并向社会公布", .require⟩
theorem cases_ed9d801dc2e4_24 : Cases norm_ed9d801dc2e4_24 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　市城市管理行政主管部门应当会同市商务、生态环境、住房保障和房产等行政主管部门建立全市生活垃圾管理信息系统，实行生活垃圾分类网络化、精细化、智能化管理和全程信用信息监管。 -/
def norm_ed9d801dc2e4_43 : Norm := ⟨"市城市管理行政主管部门", "会同市商务、生态环境、住房保障和房产等行政主管部门建立全市生活垃圾管理信息系统，实行生活垃圾分类网络化、精细化、智能化管理和全程信用信息监管", .require⟩
theorem cases_ed9d801dc2e4_43 : Cases norm_ed9d801dc2e4_43 .aligned .opposed := obligation _ _

/- 《南京市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5d46020369c
-/
/- 原文节选　第六条　市场监管行政主管部门应当建立电梯安全投诉举报制度，公布投诉举报电话、信箱地址，受理电梯制造安装、改造修理、销售经营、使用管理、维护保养、检验检测违法行为和电梯事故隐患的投诉举报，并按照规定予以处理。 -/
def norm_f55a0c3ff2b0_6 : Norm := ⟨"市场监管行政主管部门", "建立电梯安全投诉举报制度，公布投诉举报电话、信箱地址，受理电梯制造安装、改造修理、销售经营、使用管理、维护保养、检验检测违法行为和电梯事故隐患的投诉举报，并按照规定予以处理", .require⟩
theorem cases_f55a0c3ff2b0_6 : Cases norm_f55a0c3ff2b0_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市场监管行政主管部门和相关部门应当加强电梯安全法律、法规宣传教育，普及电梯安全知识，增强社会公众的电梯安全意识。 -/
def norm_f55a0c3ff2b0_7 : Norm := ⟨"市场监管行政主管部门和相关部门", "加强电梯安全法律、法规宣传教育，普及电梯安全知识，增强社会公众的电梯安全意识", .require⟩
theorem cases_f55a0c3ff2b0_7 : Cases norm_f55a0c3ff2b0_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　建设单位应当按照法律、法规以及安全技术规范和相关标准要求组织开展电梯机房、井道、底坑等土建工程施工。 -/
def norm_f55a0c3ff2b0_10 : Norm := ⟨"建设单位", "按照法律、法规以及安全技术规范和相关标准要求组织开展电梯机房、井道、底坑等土建工程施工", .require⟩
theorem cases_f55a0c3ff2b0_10 : Cases norm_f55a0c3ff2b0_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　公众聚集场所和高层建筑的电梯使用单位以及新建住宅小区的建设单位应当为电梯配备公共安全视频监控设施。 -/
def norm_f55a0c3ff2b0_25 : Norm := ⟨"公众聚集场所和高层建筑的电梯使用单位以及新建住宅小区的建设单位", "为电梯配备公共安全视频监控设施", .require⟩
theorem cases_f55a0c3ff2b0_25 : Cases norm_f55a0c3ff2b0_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　电梯使用单位应当落实电梯日常运行、维护保养、检验、检测、安全评估等电梯运行维护费用。 -/
def norm_f55a0c3ff2b0_30 : Norm := ⟨"电梯使用单位", "落实电梯日常运行、维护保养、检验、检测、安全评估等电梯运行维护费用", .require⟩
theorem cases_f55a0c3ff2b0_30 : Cases norm_f55a0c3ff2b0_30 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　市市场监管行政主管部门应当统一指导、规范电梯运行监测装置的数据采集、数据传输和运行维护。 -/
def norm_f55a0c3ff2b0_46 : Norm := ⟨"市市场监管行政主管部门", "统一指导、规范电梯运行监测装置的数据采集、数据传输和运行维护", .require⟩
theorem cases_f55a0c3ff2b0_46 : Cases norm_f55a0c3ff2b0_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　市场监管行政主管部门应当建立电梯安全监管信用管理制度，按照规定记录、归集电梯日常监督管理、行政处罚等信用信息，并会同相关行政主管部门对电梯制造、维护保养等单位实行分级分类监管，依法开展联合奖惩。 -/
def norm_f55a0c3ff2b0_47 : Norm := ⟨"市场监管行政主管部门", "建立电梯安全监管信用管理制度，按照规定记录、归集电梯日常监督管理、行政处罚等信用信息，并会同相关行政主管部门对电梯制造、维护保养等单位实行分级分类监管，依法开展联合奖惩", .require⟩
theorem cases_f55a0c3ff2b0_47 : Cases norm_f55a0c3ff2b0_47 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　市市场监管行政主管部门应当定期编制本市电梯安全情况报告并向社会公布。 -/
def norm_f55a0c3ff2b0_48 : Norm := ⟨"市市场监管行政主管部门", "定期编制本市电梯安全情况报告并向社会公布", .require⟩
theorem cases_f55a0c3ff2b0_48 : Cases norm_f55a0c3ff2b0_48 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　市场监管行政主管部门应当制定特种设备事故应急预案。 -/
def norm_f55a0c3ff2b0_52 : Norm := ⟨"市场监管行政主管部门", "制定特种设备事故应急预案", .require⟩
theorem cases_f55a0c3ff2b0_52 : Cases norm_f55a0c3ff2b0_52 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　电梯维护保养单位应当服从电梯应急处置平台的指挥调度。 -/
def norm_f55a0c3ff2b0_53 : Norm := ⟨"电梯维护保养单位", "服从电梯应急处置平台的指挥调度", .require⟩
theorem cases_f55a0c3ff2b0_53 : Cases norm_f55a0c3ff2b0_53 .aligned .opposed := obligation _ _

/- 《南京市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f38646956767
-/
/- 原文节选　第五条　市场监督管理（知识产权）部门应当加强对知识产权促进和保护的日常事务协调，依法负责专利、商标、地理标志、商业秘密等知识产权促进和保护工作。 -/
def norm_719bc0378481_5 : Norm := ⟨"市场监督管理（知识产权）部门", "加强对知识产权促进和保护的日常事务协调，依法负责专利、商标、地理标志、商业秘密等知识产权促进和保护工作", .require⟩
theorem cases_719bc0378481_5 : Cases norm_719bc0378481_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市人民政府及其有关部门应当加强与南京都市圈、长三角区域以及其他城市的知识产权合作，建立知识产权发展共商、信息互通、保护共治、服务共享、经验互鉴等协同工作机制。 -/
def norm_719bc0378481_8 : Norm := ⟨"市人民政府及其有关部门", "加强与南京都市圈、长三角区域以及其他城市的知识产权合作，建立知识产权发展共商、信息互通、保护共治、服务共享、经验互鉴等协同工作机制", .require⟩
theorem cases_719bc0378481_8 : Cases norm_719bc0378481_8 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市市场监督管理（知识产权）部门应当会同发展和改革、科技、工业和信息化等部门建立健全专利导航服务体系与专利导航决策机制，支持专利导航服务基地建设，依托知识产权数据中心加强专利导航公共服务供给。 -/
def norm_719bc0378481_12 : Norm := ⟨"市市场监督管理（知识产权）部门", "会同发展和改革、科技、工业和信息化等部门建立健全专利导航服务体系与专利导航决策机制，支持专利导航服务基地建设，依托知识产权数据中心加强专利导航公共服务供给", .require⟩
theorem cases_719bc0378481_12 : Cases norm_719bc0378481_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市市场监督管理（知识产权）部门应当会同市统计部门建立健全高价值专利指标统计监测与发布机制，定期组织开展高价值专利统计监测与分析研判。 -/
def norm_719bc0378481_13 : Norm := ⟨"市市场监督管理（知识产权）部门", "会同市统计部门建立健全高价值专利指标统计监测与发布机制，定期组织开展高价值专利统计监测与分析研判", .require⟩
theorem cases_719bc0378481_13 : Cases norm_719bc0378481_13 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　负有知识产权管理职责的部门及有关部门应当加强工作协同，为金陵工巧、金陵文脉、金陵医派等领域的专利申请、商标注册、作品登记、商业秘密保护、地理标志保护等提供服务，推动优秀传统文化传承创新发展与知识产权保护和服务相衔接。 -/
def norm_719bc0378481_18 : Norm := ⟨"负有知识产权管理职责的部门及有关部门", "加强工作协同，为金陵工巧、金陵文脉、金陵医派等领域的专利申请、商标注册、作品登记、商业秘密保护、地理标志保护等提供服务，推动优秀传统文化传承创新发展与知识产权保护和服务相衔接", .require⟩
theorem cases_719bc0378481_18 : Cases norm_719bc0378481_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市市场监督管理（知识产权）部门应当加强知识产权行政裁决专业队伍建设，完善跨部门、跨区域协同机制、探索优化案件审理模式。 -/
def norm_719bc0378481_26 : Norm := ⟨"市市场监督管理（知识产权）部门", "加强知识产权行政裁决专业队伍建设，完善跨部门、跨区域协同机制、探索优化案件审理模式", .require⟩
theorem cases_719bc0378481_26 : Cases norm_719bc0378481_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　负有知识产权管理职责的部门应当会同数据部门推动建立与数据相关的知识产权保护机制，依法保护数据收集、存储、加工和使用等活动中形成的知识产权，指导权利人做好与数据相关的知识产权登记以及数字技术、产品、服务的知识产权规范经营和侵权风险防范。 -/
def norm_719bc0378481_35 : Norm := ⟨"负有知识产权管理职责的部门", "会同数据部门推动建立与数据相关的知识产权保护机制，依法保护数据收集、存储、加工和使用等活动中形成的知识产权，指导权利人做好与数据相关的知识产权登记以及数字技术、产品、服务的知识产权规范经营和侵权风险防范", .require⟩
theorem cases_719bc0378481_35 : Cases norm_719bc0378481_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　负有知识产权管理职责的部门应当会同有关部门探索建立生成式人工智能知识产权保护机制，推动建立生成式人工智能监管沙盒制度，为相关产业创新发展提供安全空间。 -/
def norm_719bc0378481_36 : Norm := ⟨"负有知识产权管理职责的部门", "会同有关部门探索建立生成式人工智能知识产权保护机制，推动建立生成式人工智能监管沙盒制度，为相关产业创新发展提供安全空间", .require⟩
theorem cases_719bc0378481_36 : Cases norm_719bc0378481_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　负有知识产权管理职责的部门应当按照规定受理知识产权侵权案件，探索建立知识产权快速保护机制，依法采取有效措施及时制止侵权行为。 -/
def norm_719bc0378481_39 : Norm := ⟨"负有知识产权管理职责的部门", "按照规定受理知识产权侵权案件，探索建立知识产权快速保护机制，依法采取有效措施及时制止侵权行为", .require⟩
theorem cases_719bc0378481_39 : Cases norm_719bc0378481_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　负有知识产权管理职责的部门应当加强对知识产权服务机构的监管，综合运用行政指导、约谈整改、行政处罚等手段，依法规范服务，维护公平竞争的市场秩序，推进大数据监管、信用监管，建立代理信用风险监测预警机制。 -/
def norm_719bc0378481_48 : Norm := ⟨"负有知识产权管理职责的部门", "加强对知识产权服务机构的监管，综合运用行政指导、约谈整改、行政处罚等手段，依法规范服务，维护公平竞争的市场秩序，推进大数据监管、信用监管，建立代理信用风险监测预警机制", .require⟩
theorem cases_719bc0378481_48 : Cases norm_719bc0378481_48 .aligned .opposed := obligation _ _

/- 《南京市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c7b4eaf5424
-/
/- 原文节选　第五条　市人民政府应当将社会信用体系建设纳入国民经济和社会发展规划，建立健全社会信用体系建设的协调机制、目标责任制和考核制度，统筹推进本市社会信用体系建设工作，所需经费列入财政预算。 -/
def norm_515e0fb155dc_5 : Norm := ⟨"市人民政府", "将社会信用体系建设纳入国民经济和社会发展规划，建立健全社会信用体系建设的协调机制、目标责任制和考核制度，统筹推进本市社会信用体系建设工作，所需经费列入财政预算", .require⟩
theorem cases_515e0fb155dc_5 : Cases norm_515e0fb155dc_5 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市人民政府应当加强诚信文化建设，引导诚信风尚。 -/
def norm_515e0fb155dc_9 : Norm := ⟨"市人民政府", "加强诚信文化建设，引导诚信风尚", .require⟩
theorem cases_515e0fb155dc_9 : Cases norm_515e0fb155dc_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　司法机关应当公正司法，依法履行职能，提高司法公信力。 -/
def norm_515e0fb155dc_12 : Norm := ⟨"司法机关", "公正司法，依法履行职能，提高司法公信力", .require⟩
theorem cases_515e0fb155dc_12 : Cases norm_515e0fb155dc_12 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　社会信用行政主管部门应当通过组织举办公益性培训、信用知识解读等方式宣传普及社会信用知识，提高社会信用主体的信用风险意识和信用管理能力。 -/
def norm_515e0fb155dc_17 : Norm := ⟨"社会信用行政主管部门", "通过组织举办公益性培训、信用知识解读等方式宣传普及社会信用知识，提高社会信用主体的信用风险意识和信用管理能力", .require⟩
theorem cases_515e0fb155dc_17 : Cases norm_515e0fb155dc_17 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　电子商务平台经营者应当依法建立信用评价制度，及时制止虚假交易、恶意炒信等干扰平台内经营者或者消费者信用等级的行为，履行平台经营者社会责任。 -/
def norm_515e0fb155dc_50 : Norm := ⟨"电子商务平台经营者", "依法建立信用评价制度，及时制止虚假交易、恶意炒信等干扰平台内经营者或者消费者信用等级的行为，履行平台经营者社会责任", .require⟩
theorem cases_515e0fb155dc_50 : Cases norm_515e0fb155dc_50 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　市社会信用行政主管部门应当制定公共信用信息归集、查询、应用等相关服务和安全管理规范。 -/
def norm_515e0fb155dc_51 : Norm := ⟨"市社会信用行政主管部门", "制定公共信用信息归集、查询、应用等相关服务和安全管理规范", .require⟩
theorem cases_515e0fb155dc_51 : Cases norm_515e0fb155dc_51 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　市公共信用信息管理机构应当制定并公布公共信用信息查询服务规范，合理设置公共信用信息查询窗口，优化查询载体，向社会提供公共信用信息自助服务终端、移动通讯端查询等便捷的查询服务。 -/
def norm_515e0fb155dc_55 : Norm := ⟨"市公共信用信息管理机构", "制定并公布公共信用信息查询服务规范，合理设置公共信用信息查询窗口，优化查询载体，向社会提供公共信用信息自助服务终端、移动通讯端查询等便捷的查询服务", .require⟩
theorem cases_515e0fb155dc_55 : Cases norm_515e0fb155dc_55 .aligned .opposed := obligation _ _

/- 《南京市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc43434d21d07
-/
/- 原文节选　第五条　市人民政府应当健全科技安全工作机制，强化重要创新链、产业链安全管理和保障，防范化解科技领域重大风险，提高科技安全治理水平。 -/
def norm_3287e27298cb_5 : Norm := ⟨"市人民政府", "健全科技安全工作机制，强化重要创新链、产业链安全管理和保障，防范化解科技领域重大风险，提高科技安全治理水平", .require⟩
theorem cases_3287e27298cb_5 : Cases norm_3287e27298cb_5 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　国有企业应当建立健全有利于技术创新的研究开发投入制度，鼓励国有企业探索建立研发投入刚性增长机制，设立研发准备金制度，发挥国有企业在科技创新中的引领作用。 -/
def norm_3287e27298cb_28 : Norm := ⟨"国有企业", "建立健全有利于技术创新的研究开发投入制度，鼓励国有企业探索建立研发投入刚性增长机制，设立研发准备金制度，发挥国有企业在科技创新中的引领作用", .require⟩
theorem cases_3287e27298cb_28 : Cases norm_3287e27298cb_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　市人民政府应当建立以创新价值、能力、贡献为导向的科技人才分类评价机制，建立高层次人才科技贡献奖励机制和人才考核退出机制。 -/
def norm_3287e27298cb_34 : Norm := ⟨"市人民政府", "建立以创新价值、能力、贡献为导向的科技人才分类评价机制，建立高层次人才科技贡献奖励机制和人才考核退出机制", .require⟩
theorem cases_3287e27298cb_34 : Cases norm_3287e27298cb_34 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　市人民政府应当主动对接、服务国家重大战略，在健全关键核心技术攻关新型举国体制中发挥积极作用，保障国家战略科技力量在本市建设发展，构建全市科技创新平台体系，支持重大科技创新平台建设。 -/
def norm_3287e27298cb_40 : Norm := ⟨"市人民政府", "主动对接、服务国家重大战略，在健全关键核心技术攻关新型举国体制中发挥积极作用，保障国家战略科技力量在本市建设发展，构建全市科技创新平台体系，支持重大科技创新平台建设", .require⟩
theorem cases_3287e27298cb_40 : Cases norm_3287e27298cb_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　市人民政府应当支持信息、生命、材料、能源等领域重大科技基础设施建设，参与长三角重大科技基础设施共建共享，推动重大科技基础设施集群化、协同化发展。 -/
def norm_3287e27298cb_42 : Norm := ⟨"市人民政府", "支持信息、生命、材料、能源等领域重大科技基础设施建设，参与长三角重大科技基础设施共建共享，推动重大科技基础设施集群化、协同化发展", .require⟩
theorem cases_3287e27298cb_42 : Cases norm_3287e27298cb_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　市人民政府应当鼓励科学技术研究开发机构、高等学校、企业、科学技术服务机构以及其他组织设立投入主体多元化、管理制度现代化、运行机制市场化、用人机制灵活化的新型研究开发机构。 -/
def norm_3287e27298cb_45 : Norm := ⟨"市人民政府", "鼓励科学技术研究开发机构、高等学校、企业、科学技术服务机构以及其他组织设立投入主体多元化、管理制度现代化、运行机制市场化、用人机制灵活化的新型研究开发机构", .require⟩
theorem cases_3287e27298cb_45 : Cases norm_3287e27298cb_45 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　市人民政府应当优化创新资源配置，统筹推进高新技术产业开发区、经济技术开发区高质量发展，支持高新技术产业开发区、经济技术开发区建设集技术研发、科技服务、成果转化、新产业培育于一体的科技园区，构建全要素全链条服务体系。 -/
def norm_3287e27298cb_50 : Norm := ⟨"市人民政府", "优化创新资源配置，统筹推进高新技术产业开发区、经济技术开发区高质量发展，支持高新技术产业开发区、经济技术开发区建设集技术研发、科技服务、成果转化、新产业培育于一体的科技园区，构建全要素全链条服务体系", .require⟩
theorem cases_3287e27298cb_50 : Cases norm_3287e27298cb_50 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　市人民政府应当支持南京都市圈协同创新，统筹科技创新和产业创新，统筹龙头带动和各扬所长，统筹硬件联通和机制协同，整合科技创新力量和优势资源，强化协同创新平台建设，优化协同创新创业生态，构建开放型、网络型、融合型区域协同创新体系，联合打造创新都市圈和科创共同体。 -/
def norm_3287e27298cb_52 : Norm := ⟨"市人民政府", "支持南京都市圈协同创新，统筹科技创新和产业创新，统筹龙头带动和各扬所长，统筹硬件联通和机制协同，整合科技创新力量和优势资源，强化协同创新平台建设，优化协同创新创业生态，构建开放型、网络型、融合型区域协同创新体系，联合打造创新都市圈和科创共同体", .require⟩
theorem cases_3287e27298cb_52 : Cases norm_3287e27298cb_52 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　市人民政府应当积极参与长三角科技创新共同体建设，支持沿沪宁产业创新带建设，探索创新平台合作、产业技术联合攻关、科技成果转化、园区协作联动、应用场景拓展等，加强跨区域创新协同，促进人才、技术、资金、数据等要素自由流动。 -/
def norm_3287e27298cb_53 : Norm := ⟨"市人民政府", "积极参与长三角科技创新共同体建设，支持沿沪宁产业创新带建设，探索创新平台合作、产业技术联合攻关、科技成果转化、园区协作联动、应用场景拓展等，加强跨区域创新协同，促进人才、技术、资金、数据等要素自由流动", .require⟩
theorem cases_3287e27298cb_53 : Cases norm_3287e27298cb_53 .aligned .opposed := obligation _ _

/- 原文节选　第五十七条　市人民政府应当制定科技贷款支持政策，通过风险补偿、增量补贴、贴息等财政性资金引导方式，鼓励商业银行加大科技贷款的发放力度。 -/
def norm_3287e27298cb_57 : Norm := ⟨"市人民政府", "制定科技贷款支持政策，通过风险补偿、增量补贴、贴息等财政性资金引导方式，鼓励商业银行加大科技贷款的发放力度", .require⟩
theorem cases_3287e27298cb_57 : Cases norm_3287e27298cb_57 .aligned .opposed := obligation _ _

/- 原文节选　第六十条　市人民政府应当完善科技创新政策体系，提高科技创新政策的制定、执行和监督水平，营造有利于科技创新的政策环境。 -/
def norm_3287e27298cb_60 : Norm := ⟨"市人民政府", "完善科技创新政策体系，提高科技创新政策的制定、执行和监督水平，营造有利于科技创新的政策环境", .require⟩
theorem cases_3287e27298cb_60 : Cases norm_3287e27298cb_60 .aligned .opposed := obligation _ _

/- 《南京市管线管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167cea4cdc33a83
-/
/- 原文节选　第四条　市人民政府应当加强对管线管理工作的组织领导，将管线管理工作纳入国民经济和社会发展规划以及城乡规划，保障资金投入，建立管线管理综合协调机制，协调解决管线管理的重大问题。 -/
def norm_6713cf1183f8_4 : Norm := ⟨"市人民政府", "加强对管线管理工作的组织领导，将管线管理工作纳入国民经济和社会发展规划以及城乡规划，保障资金投入，建立管线管理综合协调机制，协调解决管线管理的重大问题", .require⟩
theorem cases_6713cf1183f8_4 : Cases norm_6713cf1183f8_4 .aligned .opposed := obligation _ _

/- 原文节选　第八条　任何单位和个人不得损毁、侵占、破坏管线，并有权对上述行为进行劝阻和举报。 -/
def norm_6713cf1183f8_8 : Norm := ⟨"任何单位和个人", "损毁、侵占、破坏管线，并有权对上述行为进行劝阻和举报", .forbid⟩
theorem cases_6713cf1183f8_8 : Cases norm_6713cf1183f8_8 .opposed .aligned := prohibition _ _

/- 原文节选　第三十一条　管线工程建设单位应当按照相关管线敷设标准和规范，在管线本体或者规定位置设置管线标识。 -/
def norm_6713cf1183f8_31 : Norm := ⟨"管线工程建设单位", "按照相关管线敷设标准和规范，在管线本体或者规定位置设置管线标识", .require⟩
theorem cases_6713cf1183f8_31 : Cases norm_6713cf1183f8_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　管线数字化管理机构应当做好管线地理空间信息（以下称管线信息）的收集、存储、利用工作，实时录入管线普查、补测、竣工测量成果以及管线产权、管理单位报送的管线信息。 -/
def norm_6713cf1183f8_35 : Norm := ⟨"管线数字化管理机构", "做好管线地理空间信息（以下称管线信息）的收集、存储、利用工作，实时录入管线普查、补测、竣工测量成果以及管线产权、管理单位报送的管线信息", .require⟩
theorem cases_6713cf1183f8_35 : Cases norm_6713cf1183f8_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　市管线数字化管理机构应当建立管线信息的共建共享机制，制定发布统一的信息数据标准、信息共享目录清单，与管线产权、管理单位签订共建共享合作协议。 -/
def norm_6713cf1183f8_36 : Norm := ⟨"市管线数字化管理机构", "建立管线信息的共建共享机制，制定发布统一的信息数据标准、信息共享目录清单，与管线产权、管理单位签订共建共享合作协议", .require⟩
theorem cases_6713cf1183f8_36 : Cases norm_6713cf1183f8_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　管线数字化管理机构应当按照规定向社会公众提供管线信息查询、咨询和管线供图服务。 -/
def norm_6713cf1183f8_38 : Norm := ⟨"管线数字化管理机构", "按照规定向社会公众提供管线信息查询、咨询和管线供图服务", .require⟩
theorem cases_6713cf1183f8_38 : Cases norm_6713cf1183f8_38 .aligned .opposed := obligation _ _

/- 《南京市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a37b5f57c0590
-/
/- 原文节选　第十条　文化和旅游行政主管部门应当会同党史、规划和自然资源、民政、退役军人事务等部门组织开展本行政区域内红色文化资源调查、收集、整理工作，做好实物史料和口述资料的抢救性保护，建立红色文化资源电子档案数据库。 -/
def norm_95c5d8b0a110_10 : Norm := ⟨"文化和旅游行政主管部门", "会同党史、规划和自然资源、民政、退役军人事务等部门组织开展本行政区域内红色文化资源调查、收集、整理工作，做好实物史料和口述资料的抢救性保护，建立红色文化资源电子档案数据库", .require⟩
theorem cases_95c5d8b0a110_10 : Cases norm_95c5d8b0a110_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市文化和旅游行政主管部门应当会同市党史、规划和自然资源、民政、退役军人事务等部门，制定本市红色文化资源认定和分级标准，报市红色文化资源保护利用联席会议审定。 -/
def norm_95c5d8b0a110_12 : Norm := ⟨"市文化和旅游行政主管部门", "会同市党史、规划和自然资源、民政、退役军人事务等部门，制定本市红色文化资源认定和分级标准，报市红色文化资源保护利用联席会议审定", .require⟩
theorem cases_95c5d8b0a110_12 : Cases norm_95c5d8b0a110_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市文化和旅游行政主管部门应当建立不可移动红色文化资源标识指引系统，统一设计制作红色文化资源保护标识。 -/
def norm_95c5d8b0a110_14 : Norm := ⟨"市文化和旅游行政主管部门", "建立不可移动红色文化资源标识指引系统，统一设计制作红色文化资源保护标识", .require⟩
theorem cases_95c5d8b0a110_14 : Cases norm_95c5d8b0a110_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市民政行政主管部门应当建立本市红色地名名录并向社会公布。 -/
def norm_95c5d8b0a110_15 : Norm := ⟨"市民政行政主管部门", "建立本市红色地名名录并向社会公布", .require⟩
theorem cases_95c5d8b0a110_15 : Cases norm_95c5d8b0a110_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　文化和旅游行政主管部门应当根据本市红色文化资源特点，整合红色旅游资源，培育红色旅游景区，打造红色旅游线路，实现红色教育和红色旅游相融合。 -/
def norm_95c5d8b0a110_24 : Norm := ⟨"文化和旅游行政主管部门", "根据本市红色文化资源特点，整合红色旅游资源，培育红色旅游景区，打造红色旅游线路，实现红色教育和红色旅游相融合", .require⟩
theorem cases_95c5d8b0a110_24 : Cases norm_95c5d8b0a110_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　市人民政府应当统筹规划本市红色文化资源品牌建设，塑造雨花台烈士陵园、梅园新村纪念馆、南京长江大桥、红色李巷等特色红色文化品牌，建设具有全国影响力的红色文化名城。 -/
def norm_95c5d8b0a110_29 : Norm := ⟨"市人民政府", "统筹规划本市红色文化资源品牌建设，塑造雨花台烈士陵园、梅园新村纪念馆、南京长江大桥、红色李巷等特色红色文化品牌，建设具有全国影响力的红色文化名城", .require⟩
theorem cases_95c5d8b0a110_29 : Cases norm_95c5d8b0a110_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　红色文化资源展览展示单位应当制定并公布礼仪规范，引导社会公众庄严有序开展参观活动。 -/
def norm_95c5d8b0a110_33 : Norm := ⟨"红色文化资源展览展示单位", "制定并公布礼仪规范，引导社会公众庄严有序开展参观活动", .require⟩
theorem cases_95c5d8b0a110_33 : Cases norm_95c5d8b0a110_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　国家公职人员应当自觉加强中国共产党史、中华人民共和国史、改革开放史和社会主义发展史的学习教育，坚定信仰信念，主动参与红色文化资源保护利用工作。 -/
def norm_95c5d8b0a110_37 : Norm := ⟨"国家公职人员", "自觉加强中国共产党史、中华人民共和国史、改革开放史和社会主义发展史的学习教育，坚定信仰信念，主动参与红色文化资源保护利用工作", .require⟩
theorem cases_95c5d8b0a110_37 : Cases norm_95c5d8b0a110_37 .aligned .opposed := obligation _ _

/- 《南京市老山景区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b0660333f153b
-/
/- 原文节选　第十五条　景区管理机构应当依照景区范围设立永久性界桩或者其他边界标志。 -/
def norm_f727755933b9_15 : Norm := ⟨"景区管理机构", "依照景区范围设立永久性界桩或者其他边界标志", .require⟩
theorem cases_f727755933b9_15 : Cases norm_f727755933b9_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　景区管理机构应当对景区内的风景资源和生物多样性进行调查登记、鉴定分级、建立档案，制定相应的保护措施，并向社会公示。 -/
def norm_f727755933b9_16 : Norm := ⟨"景区管理机构", "对景区内的风景资源和生物多样性进行调查登记、鉴定分级、建立档案，制定相应的保护措施，并向社会公示", .require⟩
theorem cases_f727755933b9_16 : Cases norm_f727755933b9_16 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　景区管理机构应当组织专业技术人员对景区内林业有害生物和林木病虫害进行监测。 -/
def norm_f727755933b9_19 : Norm := ⟨"景区管理机构", "组织专业技术人员对景区内林业有害生物和林木病虫害进行监测", .require⟩
theorem cases_f727755933b9_19 : Cases norm_f727755933b9_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　景区管理机构应当根据规定配备护林员，划定管护责任区，巡护森林，依法履行护林职责。 -/
def norm_f727755933b9_20 : Norm := ⟨"景区管理机构", "根据规定配备护林员，划定管护责任区，巡护森林，依法履行护林职责", .require⟩
theorem cases_f727755933b9_20 : Cases norm_f727755933b9_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　景区管理机构应当建立健全景区和毗邻林地的防火制度，落实防火责任制，加强防火宣传和用火管理，设立森林防火检查站，建立扑救队伍，配备必要的防火设施与设备。 -/
def norm_f727755933b9_21 : Norm := ⟨"景区管理机构", "建立健全景区和毗邻林地的防火制度，落实防火责任制，加强防火宣传和用火管理，设立森林防火检查站，建立扑救队伍，配备必要的防火设施与设备", .require⟩
theorem cases_f727755933b9_21 : Cases norm_f727755933b9_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　任何单位和个人不得破坏景区的物种和生态系统。 -/
def norm_f727755933b9_22 : Norm := ⟨"任何单位和个人", "破坏景区的物种和生态系统", .forbid⟩
theorem cases_f727755933b9_22 : Cases norm_f727755933b9_22 .opposed .aligned := prohibition _ _

/- 原文节选　第二十五条　景区管理机构应当根据景区风景资源状况，采取植树造林、林相改造等措施，培育具有地方特色的风景林木、植被，形成多层次、多样性的森林景观和生态环境，提高观赏价值和综合功能。 -/
def norm_f727755933b9_25 : Norm := ⟨"景区管理机构", "根据景区风景资源状况，采取植树造林、林相改造等措施，培育具有地方特色的风景林木、植被，形成多层次、多样性的森林景观和生态环境，提高观赏价值和综合功能", .require⟩
theorem cases_f727755933b9_25 : Cases norm_f727755933b9_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　景区管理机构应当充分发挥景区在科普宣传、保护文化遗产、保护生物多样性、休闲旅游等方面的作用，开展多种形式宣传活动。 -/
def norm_f727755933b9_26 : Norm := ⟨"景区管理机构", "充分发挥景区在科普宣传、保护文化遗产、保护生物多样性、休闲旅游等方面的作用，开展多种形式宣传活动", .require⟩
theorem cases_f727755933b9_26 : Cases norm_f727755933b9_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　景区管理机构应当建立定期巡查制度，加强对景区资源保护与利用的监督、检查工作。 -/
def norm_f727755933b9_35 : Norm := ⟨"景区管理机构", "建立定期巡查制度，加强对景区资源保护与利用的监督、检查工作", .require⟩
theorem cases_f727755933b9_35 : Cases norm_f727755933b9_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　景区周边单位应当配合景区管理机构做好景区保护与管理工作。 -/
def norm_f727755933b9_36 : Norm := ⟨"景区周边单位", "配合景区管理机构做好景区保护与管理工作", .require⟩
theorem cases_f727755933b9_36 : Cases norm_f727755933b9_36 .aligned .opposed := obligation _ _

/- 《南京市航道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c78cd00866
-/
/- 原文节选　第十四条　航道管理机构应当按照规定对航道进行巡查并制作巡查记录，定期对航道设施进行检测和评定。 -/
def norm_24d951f38b16_14 : Norm := ⟨"航道管理机构", "按照规定对航道进行巡查并制作巡查记录，定期对航道设施进行检测和评定", .require⟩
theorem cases_24d951f38b16_14 : Cases norm_24d951f38b16_14 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　交通运输行政主管部门应当按照规划要求在干线航道的船闸、货物集散地、船舶待泊区等建设水上服务区，提高航道综合服务能力。 -/
def norm_24d951f38b16_18 : Norm := ⟨"交通运输行政主管部门", "按照规划要求在干线航道的船闸、货物集散地、船舶待泊区等建设水上服务区，提高航道综合服务能力", .require⟩
theorem cases_24d951f38b16_18 : Cases norm_24d951f38b16_18 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　交通运输行政主管部门应当加强对航道管理工作的指导监督，监督检查有关航道法规和技术标准的执行情况以及航道建设、养护和管理资金的使用情况等。 -/
def norm_24d951f38b16_40 : Norm := ⟨"交通运输行政主管部门", "加强对航道管理工作的指导监督，监督检查有关航道法规和技术标准的执行情况以及航道建设、养护和管理资金的使用情况等", .require⟩
theorem cases_24d951f38b16_40 : Cases norm_24d951f38b16_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　交通运输行政主管部门及其航道管理机构应当建立投诉举报制度，公开受理举报的电话、信箱和电子邮箱，及时受理举报，依法处理，并将处理结果反馈给投诉举报人。 -/
def norm_24d951f38b16_43 : Norm := ⟨"交通运输行政主管部门及其航道管理机构", "建立投诉举报制度，公开受理举报的电话、信箱和电子邮箱，及时受理举报，依法处理，并将处理结果反馈给投诉举报人", .require⟩
theorem cases_24d951f38b16_43 : Cases norm_24d951f38b16_43 .aligned .opposed := obligation _ _

/- 《南京市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ac0a22b60abc
-/
/- 原文节选　第九条　规划和自然资源行政主管部门应当根据城市总体规划和综合交通规划编制行人过街设施规划。 -/
def norm_e3b6f3942ad4_9 : Norm := ⟨"规划和自然资源行政主管部门", "根据城市总体规划和综合交通规划编制行人过街设施规划", .require⟩
theorem cases_e3b6f3942ad4_9 : Cases norm_e3b6f3942ad4_9 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　道路交通管理委员会应当定期研究分析道路交通拥堵的情况和原因，交通信号、道路设施、停车场、公交线路和站点等设置不合理的，及时制定调整方案并组织实施。 -/
def norm_e3b6f3942ad4_15 : Norm := ⟨"道路交通管理委员会", "定期研究分析道路交通拥堵的情况和原因，交通信号、道路设施、停车场、公交线路和站点等设置不合理的，及时制定调整方案并组织实施", .require⟩
theorem cases_e3b6f3942ad4_15 : Cases norm_e3b6f3942ad4_15 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　公安机关交通管理部门应当向社会公布交通事故报警电话，方便群众报警。 -/
def norm_e3b6f3942ad4_46 : Norm := ⟨"公安机关交通管理部门", "向社会公布交通事故报警电话，方便群众报警", .require⟩
theorem cases_e3b6f3942ad4_46 : Cases norm_e3b6f3942ad4_46 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　公安机关交通管理部门应当按照国家和省有关规定，及时将道路交通安全违法等信息纳入公共信用信息系统。 -/
def norm_e3b6f3942ad4_52 : Norm := ⟨"公安机关交通管理部门", "按照国家和省有关规定，及时将道路交通安全违法等信息纳入公共信用信息系统", .require⟩
theorem cases_e3b6f3942ad4_52 : Cases norm_e3b6f3942ad4_52 .aligned .opposed := obligation _ _

/- 原文节选　第五十四条　公安机关交通管理部门应当严格、规范、公正、文明执法，公开办事制度、办事程序，加强对所属人员的管理、教育、培训和考核，防止和纠正道路交通安全执法中的违法、违纪行为。 -/
def norm_e3b6f3942ad4_54 : Norm := ⟨"公安机关交通管理部门", "严格、规范、公正、文明执法，公开办事制度、办事程序，加强对所属人员的管理、教育、培训和考核，防止和纠正道路交通安全执法中的违法、违纪行为", .require⟩
theorem cases_e3b6f3942ad4_54 : Cases norm_e3b6f3942ad4_54 .aligned .opposed := obligation _ _

/- 原文节选　第五十七条　公安机关交通管理部门应当建立道路交通通行状况实时监测机制，通过新闻媒体发布道路交通安全管理公告，及时提供道路交通安全、通行等信息。 -/
def norm_e3b6f3942ad4_57 : Norm := ⟨"公安机关交通管理部门", "建立道路交通通行状况实时监测机制，通过新闻媒体发布道路交通安全管理公告，及时提供道路交通安全、通行等信息", .require⟩
theorem cases_e3b6f3942ad4_57 : Cases norm_e3b6f3942ad4_57 .aligned .opposed := obligation _ _

/- 《南京市遗体和器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4b0560587
-/
/- 原文节选　第十二条　登记机构应当告知捐献人或者其配偶、成年子女、父母遗体捐献的程序和事项，指导其办理登记。 -/
def norm_54df3155a453_12 : Norm := ⟨"登记机构", "告知捐献人或者其配偶、成年子女、父母遗体捐献的程序和事项，指导其办理登记", .require⟩
theorem cases_54df3155a453_12 : Cases norm_54df3155a453_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　接受单位应当建立捐献人专门档案，完整记录捐献人遗体的接受、保存、利用、处理等情况，并定期向市卫生计生行政主管部门和市红十字会备案。 -/
def norm_54df3155a453_21 : Norm := ⟨"接受单位", "建立捐献人专门档案，完整记录捐献人遗体的接受、保存、利用、处理等情况，并定期向市卫生计生行政主管部门和市红十字会备案", .require⟩
theorem cases_54df3155a453_21 : Cases norm_54df3155a453_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　医疗机构应当及时向市红十字会提供有关捐献意愿的信息。 -/
def norm_54df3155a453_27 : Norm := ⟨"医疗机构", "及时向市红十字会提供有关捐献意愿的信息", .require⟩
theorem cases_54df3155a453_27 : Cases norm_54df3155a453_27 .aligned .opposed := obligation _ _

/- 《南京市邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b761ea7281b95
-/
/- 原文节选　第六条　快递行业协会应当加强行业自律，为经营快递业务的企业提供信息、培训等方面的服务，引导企业依法、诚信经营，促进快递行业健康发展。 -/
def norm_263f170233a2_6 : Norm := ⟨"快递行业协会", "加强行业自律，为经营快递业务的企业提供信息、培训等方面的服务，引导企业依法、诚信经营，促进快递行业健康发展", .require⟩
theorem cases_263f170233a2_6 : Cases norm_263f170233a2_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市邮政管理部门应当会同发展和改革部门编制本市邮政业发展规划，明确邮政业发展目标、主要任务、重点工程、保障措施等。 -/
def norm_263f170233a2_7 : Norm := ⟨"市邮政管理部门", "会同发展和改革部门编制本市邮政业发展规划，明确邮政业发展目标、主要任务、重点工程、保障措施等", .require⟩
theorem cases_263f170233a2_7 : Cases norm_263f170233a2_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　规划和自然资源主管部门应当依据规划条件，将配套建设邮政营业场所和邮件处理场所的规模、建设及移交等事项，作为国有土地使用权出让要求的内容。 -/
def norm_263f170233a2_8 : Norm := ⟨"规划和自然资源主管部门", "依据规划条件，将配套建设邮政营业场所和邮件处理场所的规模、建设及移交等事项，作为国有土地使用权出让要求的内容", .require⟩
theorem cases_263f170233a2_8 : Cases norm_263f170233a2_8 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　市邮政管理部门应当根据履行监督管理职责的需要，建立经营快递业务的企业诚信记录档案，并纳入公共信用信息系统。 -/
def norm_263f170233a2_42 : Norm := ⟨"市邮政管理部门", "根据履行监督管理职责的需要，建立经营快递业务的企业诚信记录档案，并纳入公共信用信息系统", .require⟩
theorem cases_263f170233a2_42 : Cases norm_263f170233a2_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　市邮政管理部门应当加强对经营快递业务的企业使用智能快件箱等自助服务设备投递服务的监督检查。 -/
def norm_263f170233a2_43 : Norm := ⟨"市邮政管理部门", "加强对经营快递业务的企业使用智能快件箱等自助服务设备投递服务的监督检查", .require⟩
theorem cases_263f170233a2_43 : Cases norm_263f170233a2_43 .aligned .opposed := obligation _ _

/- 《南京市长江岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018431fb83b31226
-/
/- 原文节选　第九条　市水行政主管部门应当会同市规划和自然资源、发展和改革、交通运输、生态环境、农业农村、绿化园林、文化和旅游等行政主管部门编制长江岸线保护详细规划，报市人民政府批准后公布实施。 -/
def norm_44474dc3f795_9 : Norm := ⟨"市水行政主管部门", "会同市规划和自然资源、发展和改革、交通运输、生态环境、农业农村、绿化园林、文化和旅游等行政主管部门编制长江岸线保护详细规划，报市人民政府批准后公布实施", .require⟩
theorem cases_44474dc3f795_9 : Cases norm_44474dc3f795_9 .aligned .opposed := obligation _ _

/- 《南京市长江桥梁隧道条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ecf5d8208ec
-/
/- 原文节选　第五条　市人民政府应当加强对长江桥梁隧道规划、建设和管理工作的领导，将长江桥梁隧道建设和管理纳入国民经济和社会发展规划，保障资金投入，及时协调解决建设和管理中的重大事项。 -/
def norm_0bd80b8b2bd0_5 : Norm := ⟨"市人民政府", "加强对长江桥梁隧道规划、建设和管理工作的领导，将长江桥梁隧道建设和管理纳入国民经济和社会发展规划，保障资金投入，及时协调解决建设和管理中的重大事项", .require⟩
theorem cases_0bd80b8b2bd0_5 : Cases norm_0bd80b8b2bd0_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　任何单位和个人不得破坏、损坏或者非法占用长江桥梁隧道。 -/
def norm_0bd80b8b2bd0_7 : Norm := ⟨"任何单位和个人", "破坏、损坏或者非法占用长江桥梁隧道", .forbid⟩
theorem cases_0bd80b8b2bd0_7 : Cases norm_0bd80b8b2bd0_7 .opposed .aligned := prohibition _ _

/- 原文节选　第八条　市交通运输行政主管部门应当会同发展和改革、公安、规划和自然资源、生态环境、城乡建设、水务等行政主管部门，编制长江桥梁隧道建设规划，报市人民政府批准后公布实施。 -/
def norm_0bd80b8b2bd0_8 : Norm := ⟨"市交通运输行政主管部门", "会同发展和改革、公安、规划和自然资源、生态环境、城乡建设、水务等行政主管部门，编制长江桥梁隧道建设规划，报市人民政府批准后公布实施", .require⟩
theorem cases_0bd80b8b2bd0_8 : Cases norm_0bd80b8b2bd0_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　运营管理单位应当将定期安全检测评估、专项安全检测和特殊安全检测结果报送市交通运输行政主管部门。 -/
def norm_0bd80b8b2bd0_20 : Norm := ⟨"运营管理单位", "将定期安全检测评估、专项安全检测和特殊安全检测结果报送市交通运输行政主管部门", .require⟩
theorem cases_0bd80b8b2bd0_20 : Cases norm_0bd80b8b2bd0_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　运营管理单位应当依法选择具备相应资质的养护作业单位承担日常养护工作。 -/
def norm_0bd80b8b2bd0_22 : Norm := ⟨"运营管理单位", "依法选择具备相应资质的养护作业单位承担日常养护工作", .require⟩
theorem cases_0bd80b8b2bd0_22 : Cases norm_0bd80b8b2bd0_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　公安机关交通管理部门应当会同市交通运输行政主管部门建立长江桥梁隧道交通通行状况实时监测机制，通过媒体及时发布长江桥梁隧道交通安全、通行状况等信息。 -/
def norm_0bd80b8b2bd0_26 : Norm := ⟨"公安机关交通管理部门", "会同市交通运输行政主管部门建立长江桥梁隧道交通通行状况实时监测机制，通过媒体及时发布长江桥梁隧道交通安全、通行状况等信息", .require⟩
theorem cases_0bd80b8b2bd0_26 : Cases norm_0bd80b8b2bd0_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　运营管理单位应当依法履行运营、养护安全生产责任，建立健全安全生产责任制，组织制定风险管理和隐患排查工作治理等安全生产规章制度，编制风险辨识手册，建立风险动态监控机制，定期开展隐患排查工作。 -/
def norm_0bd80b8b2bd0_34 : Norm := ⟨"运营管理单位", "依法履行运营、养护安全生产责任，建立健全安全生产责任制，组织制定风险管理和隐患排查工作治理等安全生产规章制度，编制风险辨识手册，建立风险动态监控机制，定期开展隐患排查工作", .require⟩
theorem cases_0bd80b8b2bd0_34 : Cases norm_0bd80b8b2bd0_34 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　建设单位和运营管理单位应当配备与长江桥梁隧道消防、救援、防空、反恐和应对气象灾害要求相适应的应急人员、设施和物资，加强应急设备维护和应急救援队伍业务培训，确保应急设备处于良好的技术状态和使用状态，防范并做好灾害天气和突发事件应急工作。 -/
def norm_0bd80b8b2bd0_43 : Norm := ⟨"建设单位和运营管理单位", "配备与长江桥梁隧道消防、救援、防空、反恐和应对气象灾害要求相适应的应急人员、设施和物资，加强应急设备维护和应急救援队伍业务培训，确保应急设备处于良好的技术状态和使用状态，防范并做好灾害天气和突发事件应急工作", .require⟩
theorem cases_0bd80b8b2bd0_43 : Cases norm_0bd80b8b2bd0_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　应急管理行政主管部门应当对长江桥梁隧道行业主管部门、运营管理单位和养护作业单位的安全生产工作实施综合监督管理，依法调查和处理长江桥梁隧道生产安全事故。 -/
def norm_0bd80b8b2bd0_47 : Norm := ⟨"应急管理行政主管部门", "对长江桥梁隧道行业主管部门、运营管理单位和养护作业单位的安全生产工作实施综合监督管理，依法调查和处理长江桥梁隧道生产安全事故", .require⟩
theorem cases_0bd80b8b2bd0_47 : Cases norm_0bd80b8b2bd0_47 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　文物行政主管部门应当指导运营管理单位对南京长江大桥公路主桥、引桥、桥头堡建筑、路灯、栏杆及栏杆浮雕画、工字堡等文物本体，制定具体保护措施，并向社会公示。 -/
def norm_0bd80b8b2bd0_48 : Norm := ⟨"文物行政主管部门", "指导运营管理单位对南京长江大桥公路主桥、引桥、桥头堡建筑、路灯、栏杆及栏杆浮雕画、工字堡等文物本体，制定具体保护措施，并向社会公示", .require⟩
theorem cases_0bd80b8b2bd0_48 : Cases norm_0bd80b8b2bd0_48 .aligned .opposed := obligation _ _

/- 《南京市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f16e6e5404dd
-/
/- 原文节选　第六条　市卫生健康行政主管部门应当会同相关部门对院前医疗急救的相关信息和资源进行整合，建立信息共享、互联互通的院前医疗急救公共信息和指挥基础平台。 -/
def norm_fffddb5d76b9_6 : Norm := ⟨"市卫生健康行政主管部门", "会同相关部门对院前医疗急救的相关信息和资源进行整合，建立信息共享、互联互通的院前医疗急救公共信息和指挥基础平台", .require⟩
theorem cases_fffddb5d76b9_6 : Cases norm_fffddb5d76b9_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　卫生健康行政主管部门应当定期组织开展社会急救技能培训和急救知识的宣传普及活动，建立指导公众自救、互救的信息化平台。 -/
def norm_fffddb5d76b9_7 : Norm := ⟨"卫生健康行政主管部门", "定期组织开展社会急救技能培训和急救知识的宣传普及活动，建立指导公众自救、互救的信息化平台", .require⟩
theorem cases_fffddb5d76b9_7 : Cases norm_fffddb5d76b9_7 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市卫生健康行政主管部门应当会同规划和自然资源行政主管部门，编制医疗卫生设施布局规划，明确急救站（点）设置，报市人民政府批准后纳入控制性详细规划中。 -/
def norm_fffddb5d76b9_11 : Norm := ⟨"市卫生健康行政主管部门", "会同规划和自然资源行政主管部门，编制医疗卫生设施布局规划，明确急救站（点）设置，报市人民政府批准后纳入控制性详细规划中", .require⟩
theorem cases_fffddb5d76b9_11 : Cases norm_fffddb5d76b9_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　基层医疗机构医护人员应当定期接受急救知识和技能培训，对突发疾病的患者实施初级医疗救护。 -/
def norm_fffddb5d76b9_20 : Norm := ⟨"基层医疗机构医护人员", "定期接受急救知识和技能培训，对突发疾病的患者实施初级医疗救护", .require⟩
theorem cases_fffddb5d76b9_20 : Cases norm_fffddb5d76b9_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　急救指挥调度人员应当熟悉院前医疗急救知识和行政区域内医疗机构的基本情况，具备专业的指挥调度能力。 -/
def norm_fffddb5d76b9_24 : Norm := ⟨"急救指挥调度人员", "熟悉院前医疗急救知识和行政区域内医疗机构的基本情况，具备专业的指挥调度能力", .require⟩
theorem cases_fffddb5d76b9_24 : Cases norm_fffddb5d76b9_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市卫生健康行政主管部门应当根据区域服务人口、服务半径、地理环境、交通状况以及业务需求增长量等因素，按照每四万常住人口至少配备一辆救护车的标准配置救护车。 -/
def norm_fffddb5d76b9_26 : Norm := ⟨"市卫生健康行政主管部门", "根据区域服务人口、服务半径、地理环境、交通状况以及业务需求增长量等因素，按照每四万常住人口至少配备一辆救护车的标准配置救护车", .require⟩
theorem cases_fffddb5d76b9_26 : Cases norm_fffddb5d76b9_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　市卫生健康行政主管部门应当向社会公布院前医疗急救监督电话，接受举报和投诉，依法进行调查、处理并及时向投诉举报人反馈。 -/
def norm_fffddb5d76b9_32 : Norm := ⟨"市卫生健康行政主管部门", "向社会公布院前医疗急救监督电话，接受举报和投诉，依法进行调查、处理并及时向投诉举报人反馈", .require⟩
theorem cases_fffddb5d76b9_32 : Cases norm_fffddb5d76b9_32 .aligned .opposed := obligation _ _

/- 《南京市雨花台烈士陵园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efb670e3a6e30
-/
/- 原文节选　第五条　市人民政府应当将雨花台烈士陵园保护工作纳入国民经济和社会发展规划，通过市红色文化资源保护利用联席会议制度协调解决雨花台烈士陵园保护和管理、雨花英烈事迹与精神宣传和弘扬工作中的重要问题，所需经费列入本级财政预算。 -/
def norm_3cadbf8f573a_5 : Norm := ⟨"市人民政府", "将雨花台烈士陵园保护工作纳入国民经济和社会发展规划，通过市红色文化资源保护利用联席会议制度协调解决雨花台烈士陵园保护和管理、雨花英烈事迹与精神宣传和弘扬工作中的重要问题，所需经费列入本级财政预算", .require⟩
theorem cases_3cadbf8f573a_5 : Cases norm_3cadbf8f573a_5 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市人民政府应当组织陵园管理机构、文化和旅游、规划和自然资源、退役军人事务等部门和单位，编制全国重点文物保护单位雨花台烈士陵园保护规划，划定具体的保护范围、建设控制地带和风貌协调区，按照法定程序报批。 -/
def norm_3cadbf8f573a_9 : Norm := ⟨"市人民政府", "组织陵园管理机构、文化和旅游、规划和自然资源、退役军人事务等部门和单位，编制全国重点文物保护单位雨花台烈士陵园保护规划，划定具体的保护范围、建设控制地带和风貌协调区，按照法定程序报批", .require⟩
theorem cases_3cadbf8f573a_9 : Cases norm_3cadbf8f573a_9 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　任何单位和个人不得擅自大修剪、移植或者砍伐雨花台烈士陵园保护范围内的树木。 -/
def norm_3cadbf8f573a_18 : Norm := ⟨"任何单位和个人", "擅自大修剪、移植或者砍伐雨花台烈士陵园保护范围内的树木", .forbid⟩
theorem cases_3cadbf8f573a_18 : Cases norm_3cadbf8f573a_18 .opposed .aligned := prohibition _ _

/- 原文节选　第二十四条　文化和旅游行政主管部门应当会同党史、规划和自然资源、民政、退役军人事务、烈士陵园管理机构等部门和单位，组织开展雨花英烈遗物史料征寻、调查、整理工作，做好口述资料的抢救性保护，并按照规定将相关遗物史料和口述资料纳入市红色文化资源电子档案数据库。 -/
def norm_3cadbf8f573a_24 : Norm := ⟨"文化和旅游行政主管部门", "会同党史、规划和自然资源、民政、退役军人事务、烈士陵园管理机构等部门和单位，组织开展雨花英烈遗物史料征寻、调查、整理工作，做好口述资料的抢救性保护，并按照规定将相关遗物史料和口述资料纳入市红色文化资源电子档案数据库", .require⟩
theorem cases_3cadbf8f573a_24 : Cases norm_3cadbf8f573a_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　陵园管理机构应当运用现代科技和信息技术，创新展览展示形式，通过英雄烈士纪念设施本体展示、馆藏文物展示、数字化虚拟展示等方式，开展主题突出、导向鲜明、内涵丰富、感染力强的展览展示活动，增强生动性、互动性和体验性。 -/
def norm_3cadbf8f573a_25 : Norm := ⟨"陵园管理机构", "运用现代科技和信息技术，创新展览展示形式，通过英雄烈士纪念设施本体展示、馆藏文物展示、数字化虚拟展示等方式，开展主题突出、导向鲜明、内涵丰富、感染力强的展览展示活动，增强生动性、互动性和体验性", .require⟩
theorem cases_3cadbf8f573a_25 : Cases norm_3cadbf8f573a_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市人民政府应当于每年烈士纪念日，在雨花台烈士陵园纪念碑前举行纪念仪式，缅怀英雄烈士。 -/
def norm_3cadbf8f573a_26 : Norm := ⟨"市人民政府", "于每年烈士纪念日，在雨花台烈士陵园纪念碑前举行纪念仪式，缅怀英雄烈士", .require⟩
theorem cases_3cadbf8f573a_26 : Cases norm_3cadbf8f573a_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　陵园管理机构应当利用网络平台，开通网上献花、留言、点烛等线上祭扫功能，为单位和个人缅怀雨花英烈、寄托哀思提供便利。 -/
def norm_3cadbf8f573a_27 : Norm := ⟨"陵园管理机构", "利用网络平台，开通网上献花、留言、点烛等线上祭扫功能，为单位和个人缅怀雨花英烈、寄托哀思提供便利", .require⟩
theorem cases_3cadbf8f573a_27 : Cases norm_3cadbf8f573a_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　陵园管理机构应当邀请雨花英烈亲属、青少年学生、共建单位代表、专家学者等加入志愿服务队伍，开展志愿讲解、流动宣讲、文艺展演、线上展示等活动，宣传和弘扬雨花英烈事迹与精神。 -/
def norm_3cadbf8f573a_30 : Norm := ⟨"陵园管理机构", "邀请雨花英烈亲属、青少年学生、共建单位代表、专家学者等加入志愿服务队伍，开展志愿讲解、流动宣讲、文艺展演、线上展示等活动，宣传和弘扬雨花英烈事迹与精神", .require⟩
theorem cases_3cadbf8f573a_30 : Cases norm_3cadbf8f573a_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　市人民政府应当将宣传和弘扬雨花英烈事迹与精神的文学、影视、戏剧、美术、音乐等作品，融入南京艺术节、音乐节、戏剧节等大型文化活动。 -/
def norm_3cadbf8f573a_32 : Norm := ⟨"市人民政府", "将宣传和弘扬雨花英烈事迹与精神的文学、影视、戏剧、美术、音乐等作品，融入南京艺术节、音乐节、戏剧节等大型文化活动", .require⟩
theorem cases_3cadbf8f573a_32 : Cases norm_3cadbf8f573a_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　党史部门应当会同教育行政主管部门，将雨花英烈事迹与精神作为中小学红色文化读本的重要内容。 -/
def norm_3cadbf8f573a_34 : Norm := ⟨"党史部门", "会同教育行政主管部门，将雨花英烈事迹与精神作为中小学红色文化读本的重要内容", .require⟩
theorem cases_3cadbf8f573a_34 : Cases norm_3cadbf8f573a_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　市民政行政主管部门应当将雨花台烈士陵园纳入本市红色地名名录。 -/
def norm_3cadbf8f573a_36 : Norm := ⟨"市民政行政主管部门", "将雨花台烈士陵园纳入本市红色地名名录", .require⟩
theorem cases_3cadbf8f573a_36 : Cases norm_3cadbf8f573a_36 .aligned .opposed := obligation _ _

/- 《南京市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db37e21a19
-/
/- 原文节选　第十条　文化行政主管部门应当建立非物质文化遗产保护工作专家库。 -/
def norm_d17ffa001aa2_10 : Norm := ⟨"文化行政主管部门", "建立非物质文化遗产保护工作专家库", .require⟩
theorem cases_d17ffa001aa2_10 : Cases norm_d17ffa001aa2_10 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　文化行政主管部门应当根据非物质文化遗产的属性、特点及存续状况，通过记忆性保护、抢救性保护、生产性保护等方式，对非物质文化遗产实行分类保护和区域性整体保护。 -/
def norm_d17ffa001aa2_15 : Norm := ⟨"文化行政主管部门", "根据非物质文化遗产的属性、特点及存续状况，通过记忆性保护、抢救性保护、生产性保护等方式，对非物质文化遗产实行分类保护和区域性整体保护", .require⟩
theorem cases_d17ffa001aa2_15 : Cases norm_d17ffa001aa2_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　文化行政主管部门应当组织实施代表性项目和代表性传承人的数字化保护。 -/
def norm_d17ffa001aa2_20 : Norm := ⟨"文化行政主管部门", "组织实施代表性项目和代表性传承人的数字化保护", .require⟩
theorem cases_d17ffa001aa2_20 : Cases norm_d17ffa001aa2_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　文化行政主管部门应当组织代表性项目传承人进入高等院校、职业技术学校或者研究机构进行研修、研习和培训，每年不少于二次。 -/
def norm_d17ffa001aa2_23 : Norm := ⟨"文化行政主管部门", "组织代表性项目传承人进入高等院校、职业技术学校或者研究机构进行研修、研习和培训，每年不少于二次", .require⟩
theorem cases_d17ffa001aa2_23 : Cases norm_d17ffa001aa2_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　文化行政主管部门和保护单位应当通过向社会招募学员等方式，推广实施家族传承、师徒传承与现代职业教育相结合的传承人培养模式。 -/
def norm_d17ffa001aa2_24 : Norm := ⟨"文化行政主管部门和保护单位", "通过向社会招募学员等方式，推广实施家族传承、师徒传承与现代职业教育相结合的传承人培养模式", .require⟩
theorem cases_d17ffa001aa2_24 : Cases norm_d17ffa001aa2_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　教育行政主管部门应当会同有关部门将代表性项目纳入中小学校本课程，作为特色教育的重要内容。 -/
def norm_d17ffa001aa2_26 : Norm := ⟨"教育行政主管部门", "会同有关部门将代表性项目纳入中小学校本课程，作为特色教育的重要内容", .require⟩
theorem cases_d17ffa001aa2_26 : Cases norm_d17ffa001aa2_26 .aligned .opposed := obligation _ _

/- 《南京市排水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f01618cc9bd0a029e
-/
/- 已复核分支 · 原文节选　第十六条　新开发建设的区域，应当按照排水专项规划确定的建设时序，统筹安排排水设施与污水处理设施建设；未建或者已建但未达到有关标准的，应当按照年度改造计划进行改造，提高排水与污水处理能力。 -/
/- 只取新开发建设区域内未建或者已建未达标的分支，判断是否触发按年度改造计划改造的义务。没有建成时不依赖达标输入。各输入均为已查明事实，未命中不推出其他分支的结论。 -/
def drainageUpgrade_6c0d80ebec7c_16 (newArea built meetsStandards : Bool) : Bool :=
  newArea && (!built || !meetsStandards)
theorem drainageUpgrade_6c0d80ebec7c_16_iff (newArea built meetsStandards : Bool) :
    drainageUpgrade_6c0d80ebec7c_16 newArea built meetsStandards = true ↔
      newArea = true ∧ (built = false ∨ meetsStandards = false) := by
  simp [drainageUpgrade_6c0d80ebec7c_16]
example : drainageUpgrade_6c0d80ebec7c_16 true false false = true := by decide
example : drainageUpgrade_6c0d80ebec7c_16 false false false = false := by decide
example : drainageUpgrade_6c0d80ebec7c_16 true false true = true := by decide
example : drainageUpgrade_6c0d80ebec7c_16 true true true = false := by decide
example : drainageUpgrade_6c0d80ebec7c_16 true true false = true := by decide

/- 《南京市玄武湖景区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1013e10ac
-/
/- 已复核分支 · 原文节选　第二十一条　玄武湖管理机构发现玄武湖水质异常的，应当及时告知有关行政主管部门，并配合治理。 -/
/- 限玄武湖管理机构发现水质异常后的两项义务。及时告知有关行政主管部门与配合治理缺一即命中，定期监测职责另核。各输入均为已查明事实，未命中不推出其他分支的结论。 -/
def lakeWaterResponse_9cf3b30dee67_21 (discoveredAbnormality notifiedPromptly helpedRemediation : Bool) : Bool :=
  discoveredAbnormality && (!notifiedPromptly || !helpedRemediation)
theorem lakeWaterResponse_9cf3b30dee67_21_iff (discoveredAbnormality notifiedPromptly helpedRemediation : Bool) :
    lakeWaterResponse_9cf3b30dee67_21 discoveredAbnormality notifiedPromptly helpedRemediation = true ↔
      discoveredAbnormality = true ∧ (notifiedPromptly = false ∨ helpedRemediation = false) := by
  simp [lakeWaterResponse_9cf3b30dee67_21]
example : lakeWaterResponse_9cf3b30dee67_21 true false false = true := by decide
example : lakeWaterResponse_9cf3b30dee67_21 false false false = false := by decide
example : lakeWaterResponse_9cf3b30dee67_21 true false true = true := by decide
example : lakeWaterResponse_9cf3b30dee67_21 true true true = false := by decide
example : lakeWaterResponse_9cf3b30dee67_21 true true false = true := by decide

end LocalLaw.Duty
