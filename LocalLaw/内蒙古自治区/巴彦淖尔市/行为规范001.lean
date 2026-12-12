import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《巴彦淖尔市乌梁素海流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572b02523bc1
-/
/- 原文节选　第九条　各级人民政府及其有关部门应当加强流域生态保护的宣传教育和科学普及，引导公民、法人和其他组织践行生态文明理念，提高公众生态环境保护意识。 -/
def norm_48e279dddc45_9 : Norm := ⟨"各级人民政府及其有关部门", "加强流域生态保护的宣传教育和科学普及，引导公民、法人和其他组织践行生态文明理念，提高公众生态环境保护意识", .require⟩
theorem cases_48e279dddc45_9 : Cases norm_48e279dddc45_9 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　各级人民政府应当采取防护林建设、禁牧封育、锁边防风固沙工程、沙化土地封禁保护、生物灾害防治等措施，加强流域重要生态功能区域天然林、湿地、草原保护与修复，推进“三北”等重点生态工程建设，增加林草植被，涵养水源，改善流域生态环境。 -/
def norm_48e279dddc45_13 : Norm := ⟨"各级人民政府", "采取防护林建设、禁牧封育、锁边防风固沙工程、沙化土地封禁保护、生物灾害防治等措施，加强流域重要生态功能区域天然林、湿地、草原保护与修复，推进“三北”等重点生态工程建设，增加林草植被，涵养水源，改善流域生态环境", .require⟩
theorem cases_48e279dddc45_13 : Cases norm_48e279dddc45_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　各级人民政府应当科学推进防沙固沙治沙，因地制宜采取工程固沙、生物固沙和合理调配生态用水等措施，加强乌兰布和沙漠、巴音温都尔沙漠、苏集沙地和阴山北麓风蚀沙化区等区域荒漠化、沙化土地的综合治理。 -/
def norm_48e279dddc45_14 : Norm := ⟨"各级人民政府", "科学推进防沙固沙治沙，因地制宜采取工程固沙、生物固沙和合理调配生态用水等措施，加强乌兰布和沙漠、巴音温都尔沙漠、苏集沙地和阴山北麓风蚀沙化区等区域荒漠化、沙化土地的综合治理", .require⟩
theorem cases_48e279dddc45_14 : Cases norm_48e279dddc45_14 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市人民政府水行政主管部门应当建立乌梁素海长效补水机制，推进专用通道建设，拓宽生态补水渠道，编制流域水资源调度应急预案，保障乌梁素海水域面积维持在合理区间，维护水体的生态功能。 -/
def norm_48e279dddc45_19 : Norm := ⟨"市人民政府水行政主管部门", "建立乌梁素海长效补水机制，推进专用通道建设，拓宽生态补水渠道，编制流域水资源调度应急预案，保障乌梁素海水域面积维持在合理区间，维护水体的生态功能", .require⟩
theorem cases_48e279dddc45_19 : Cases norm_48e279dddc45_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市人民政府专门管理机构应当会同有关部门制定乌梁素海藻类爆发预防治理方案，明确应急准备要求、应急处置措施和事后恢复等有关工作。 -/
def norm_48e279dddc45_20 : Norm := ⟨"市人民政府专门管理机构", "会同有关部门制定乌梁素海藻类爆发预防治理方案，明确应急准备要求、应急处置措施和事后恢复等有关工作", .require⟩
theorem cases_48e279dddc45_20 : Cases norm_48e279dddc45_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市人民政府自然资源主管部门应当会同市人民政府林业草原等有关主管部门定期组织开展流域土地、矿产、水流、森林、草原、湿地等自然资源状况调查，建立资源基础数据库，开展资源环境承载能力评价，并向社会公布流域自然资源状况。 -/
def norm_48e279dddc45_26 : Norm := ⟨"市人民政府自然资源主管部门", "会同市人民政府林业草原等有关主管部门定期组织开展流域土地、矿产、水流、森林、草原、湿地等自然资源状况调查，建立资源基础数据库，开展资源环境承载能力评价，并向社会公布流域自然资源状况", .require⟩
theorem cases_48e279dddc45_26 : Cases norm_48e279dddc45_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　各级人民政府应当建立森林、草原、湿地（芦苇）防火责任制，负责本行政区域的森林、草原、湿地（芦苇）防火工作。 -/
def norm_48e279dddc45_27 : Norm := ⟨"各级人民政府", "建立森林、草原、湿地（芦苇）防火责任制，负责本行政区域的森林、草原、湿地（芦苇）防火工作", .require⟩
theorem cases_48e279dddc45_27 : Cases norm_48e279dddc45_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　市人民政府水行政主管部门应当会同有关部门建立健全节水奖励机制，营造全社会节约用水的浓厚氛围。 -/
def norm_48e279dddc45_37 : Norm := ⟨"市人民政府水行政主管部门", "会同有关部门建立健全节水奖励机制，营造全社会节约用水的浓厚氛围", .require⟩
theorem cases_48e279dddc45_37 : Cases norm_48e279dddc45_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　各级人民政府应当统筹协调城乡污水处理设施和配套管网的规划和建设，并保证其正常运行。 -/
def norm_48e279dddc45_41 : Norm := ⟨"各级人民政府", "统筹协调城乡污水处理设施和配套管网的规划和建设，并保证其正常运行", .require⟩
theorem cases_48e279dddc45_41 : Cases norm_48e279dddc45_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　排放工业废水的企业应当采取有效措施，收集和处理产生的全部废水，防止污染环境。 -/
def norm_48e279dddc45_42 : Norm := ⟨"排放工业废水的企业", "采取有效措施，收集和处理产生的全部废水，防止污染环境", .require⟩
theorem cases_48e279dddc45_42 : Cases norm_48e279dddc45_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　市人民政府发展改革部门应当会同市人民政府自然资源、生态环境、水行政等主管部门，鼓励发展优势特色产业项目，严格限制布局高耗水、高污染或者高耗能项目，限期关停列入产业准入负面清单的淘汰类项目。 -/
def norm_48e279dddc45_43 : Norm := ⟨"市人民政府发展改革部门", "会同市人民政府自然资源、生态环境、水行政等主管部门，鼓励发展优势特色产业项目，严格限制布局高耗水、高污染或者高耗能项目，限期关停列入产业准入负面清单的淘汰类项目", .require⟩
theorem cases_48e279dddc45_43 : Cases norm_48e279dddc45_43 .aligned .opposed := obligation _ _

/- 《巴彦淖尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190957d7f5e10bf
-/
/- 原文节选　第五条　市人民代表大会及其常务委员会应当坚持科学立法、民主立法、依法立法，通过制定、修改、废止、解释地方性法规等多种形式，增强立法的系统性、整体性、协同性、时效性。 -/
def norm_d40e41838301_5 : Norm := ⟨"市人民代表大会及其常务委员会", "坚持科学立法、民主立法、依法立法，通过制定、修改、废止、解释地方性法规等多种形式，增强立法的系统性、整体性、协同性、时效性", .require⟩
theorem cases_d40e41838301_5 : Cases norm_d40e41838301_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　市人民代表大会及其常务委员会应当加强对立法工作的组织协调，坚持党委领导、人大主导、政府依托、各方参与的立法工作格局。 -/
def norm_d40e41838301_6 : Norm := ⟨"市人民代表大会及其常务委员会", "加强对立法工作的组织协调，坚持党委领导、人大主导、政府依托、各方参与的立法工作格局", .require⟩
theorem cases_d40e41838301_6 : Cases norm_d40e41838301_6 .aligned .opposed := obligation _ _

/- 原文节选　第六十条　常务委员会应当健全地方性法规清理工作长效机制。 -/
def norm_d40e41838301_60 : Norm := ⟨"常务委员会", "健全地方性法规清理工作长效机制", .require⟩
theorem cases_d40e41838301_60 : Cases norm_d40e41838301_60 .aligned .opposed := obligation _ _

/- 《巴彦淖尔市农田灌溉用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf6135634e59
-/
/- 原文节选　第七条　农民用水合作组织等供水经营服务组织应当依法设立，建立健全参与末级渠系和井灌区水利工程建设管护、用水管理、水费计收管理、信息公开等管理制度，实行民主决策、规范管理。 -/
def norm_9230279037de_7 : Norm := ⟨"农民用水合作组织等供水经营服务组织", "依法设立，建立健全参与末级渠系和井灌区水利工程建设管护、用水管理、水费计收管理、信息公开等管理制度，实行民主决策、规范管理", .require⟩
theorem cases_9230279037de_7 : Cases norm_9230279037de_7 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　灌区管理单位应当与其他供水经营服务组织订立供用水合同。 -/
def norm_9230279037de_20 : Norm := ⟨"灌区管理单位", "与其他供水经营服务组织订立供用水合同", .require⟩
theorem cases_9230279037de_20 : Cases norm_9230279037de_20 .aligned .opposed := obligation _ _

/- 《巴彦淖尔市农药污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572aa7383bbf
-/
/- 原文节选　第八条　农药经营者应当建立农药采购、销售和包装废弃物回收可追溯电子台账。 -/
def norm_96e963d41a3b_8 : Norm := ⟨"农药经营者", "建立农药采购、销售和包装废弃物回收可追溯电子台账", .require⟩
theorem cases_96e963d41a3b_8 : Cases norm_96e963d41a3b_8 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　专业化病虫害防治服务组织应当与服务对象共同商定服务方案或者签订服务合同。 -/
def norm_96e963d41a3b_18 : Norm := ⟨"专业化病虫害防治服务组织", "与服务对象共同商定服务方案或者签订服务合同", .require⟩
theorem cases_96e963d41a3b_18 : Cases norm_96e963d41a3b_18 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　市人民政府农牧主管部门应当加强对农药使用监管电子台账的管理，定期公布并及时更新专业化病虫害防治服务组织目录。 -/
def norm_96e963d41a3b_30 : Norm := ⟨"市人民政府农牧主管部门", "加强对农药使用监管电子台账的管理，定期公布并及时更新专业化病虫害防治服务组织目录", .require⟩
theorem cases_96e963d41a3b_30 : Cases norm_96e963d41a3b_30 .aligned .opposed := obligation _ _

/- 《巴彦淖尔市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018543e56f9034b9
-/
/- 原文节选　第七条　居民委员会应当协助有关部门做好养犬管理工作，开展依法养犬、文明养犬宣传教育，引导、督促养犬人遵守养犬行为规范。 -/
def norm_dd0c30e2b8cb_7 : Norm := ⟨"居民委员会", "协助有关部门做好养犬管理工作，开展依法养犬、文明养犬宣传教育，引导、督促养犬人遵守养犬行为规范", .require⟩
theorem cases_dd0c30e2b8cb_7 : Cases norm_dd0c30e2b8cb_7 .aligned .opposed := obligation _ _

/- 《巴彦淖尔市城市客运交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4958bba012be
-/
/- 原文节选　第十五条　任何组织和个人不得擅自占用城市公共交通设施用地或者改变其用途。 -/
def norm_b15b544c0e05_15 : Norm := ⟨"任何组织和个人", "擅自占用城市公共交通设施用地或者改变其用途", .forbid⟩
theorem cases_b15b544c0e05_15 : Cases norm_b15b544c0e05_15 .opposed .aligned := prohibition _ _

/- 原文节选　第二十条　城市公共交通企业应当建立并落实安全巡查制度，依照法律、法规和国家有关规定配备安保人员和相应的设施设备，加强安全检查和保卫工作。 -/
def norm_b15b544c0e05_20 : Norm := ⟨"城市公共交通企业", "建立并落实安全巡查制度，依照法律、法规和国家有关规定配备安保人员和相应的设施设备，加强安全检查和保卫工作", .require⟩
theorem cases_b15b544c0e05_20 : Cases norm_b15b544c0e05_20 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　市人民政府交通运输主管部门应当制定城市客运交通服务质量信誉考核办法。 -/
def norm_b15b544c0e05_39 : Norm := ⟨"市人民政府交通运输主管部门", "制定城市客运交通服务质量信誉考核办法", .require⟩
theorem cases_b15b544c0e05_39 : Cases norm_b15b544c0e05_39 .aligned .opposed := obligation _ _

/- 《巴彦淖尔市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ef4ec02f135a
-/
/- 原文节选　第六条　城市市容和环境卫生行政主管部门应当加强对城市市容和环境卫生的日常监督管理，提高监督管理水平，并主动接受社会各界监督。 -/
def norm_08783636acd4_6 : Norm := ⟨"城市市容和环境卫生行政主管部门", "加强对城市市容和环境卫生的日常监督管理，提高监督管理水平，并主动接受社会各界监督", .require⟩
theorem cases_08783636acd4_6 : Cases norm_08783636acd4_6 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　任何单位和个人不得擅自在道沿石两侧开放空间施划、撤除、圈占停车泊位，或者采取设置地锁、隔离桩墩等方式妨碍停车泊位的正常使用。 -/
def norm_08783636acd4_15 : Norm := ⟨"任何单位和个人", "擅自在道沿石两侧开放空间施划、撤除、圈占停车泊位，或者采取设置地锁、隔离桩墩等方式妨碍停车泊位的正常使用", .forbid⟩
theorem cases_08783636acd4_15 : Cases norm_08783636acd4_15 .opposed .aligned := prohibition _ _

/- 原文节选　第十七条　城市市容和环境卫生行政主管部门应当根据城市容貌标准明确各类施工围挡的样式、标准，并通过门户网站、新闻媒体等形式予以公布。 -/
def norm_08783636acd4_17 : Norm := ⟨"城市市容和环境卫生行政主管部门", "根据城市容貌标准明确各类施工围挡的样式、标准，并通过门户网站、新闻媒体等形式予以公布", .require⟩
theorem cases_08783636acd4_17 : Cases norm_08783636acd4_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　旗县区人民政府应当在适当季节适当区域设置适当数量、规模的便民市场。 -/
def norm_08783636acd4_20 : Norm := ⟨"旗县区人民政府", "在适当季节适当区域设置适当数量、规模的便民市场", .require⟩
theorem cases_08783636acd4_20 : Cases norm_08783636acd4_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　临街经营者应当按照有关规定处理废弃物、污废水、油污。 -/
def norm_08783636acd4_23 : Norm := ⟨"临街经营者", "按照有关规定处理废弃物、污废水、油污", .require⟩
theorem cases_08783636acd4_23 : Cases norm_08783636acd4_23 .aligned .opposed := obligation _ _

/- 《巴彦淖尔市河套灌区水利工程保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187c05ff71c1ed9
-/
/- 原文节选　第三条　各级人民政府应当加强对本行政区域内水利工程运行管理和保护工作的领导。 -/
def norm_846b11b91c01_3 : Norm := ⟨"各级人民政府", "加强对本行政区域内水利工程运行管理和保护工作的领导", .require⟩
theorem cases_846b11b91c01_3 : Cases norm_846b11b91c01_3 .aligned .opposed := obligation _ _

/- 原文节选　第四条　各级人民政府应当加快实施灌区节水改造工程，提高用水效率，建设生态节水型灌区，推进灌区信息化建设，提高灌区现代化管理水平。 -/
def norm_846b11b91c01_4 : Norm := ⟨"各级人民政府", "加快实施灌区节水改造工程，提高用水效率，建设生态节水型灌区，推进灌区信息化建设，提高灌区现代化管理水平", .require⟩
theorem cases_846b11b91c01_4 : Cases norm_846b11b91c01_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　各旗县区人民政府应当依据《内蒙古自治区水工程管理保护办法》和国家、自治区有关规定，划定灌区水利工程管理范围和保护范围，并在其范围界限埋设界桩等明显标识。 -/
def norm_846b11b91c01_7 : Norm := ⟨"各旗县区人民政府", "依据《内蒙古自治区水工程管理保护办法》和国家、自治区有关规定，划定灌区水利工程管理范围和保护范围，并在其范围界限埋设界桩等明显标识", .require⟩
theorem cases_846b11b91c01_7 : Cases norm_846b11b91c01_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　各级人民政府应当加强基层水管组织的能力建设，引导农民用水合作组织规范运行。 -/
def norm_846b11b91c01_9 : Norm := ⟨"各级人民政府", "加强基层水管组织的能力建设，引导农民用水合作组织规范运行", .require⟩
theorem cases_846b11b91c01_9 : Cases norm_846b11b91c01_9 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　任何单位和个人不得干扰和阻碍水利工程管理单位正常工作。 -/
def norm_846b11b91c01_14 : Norm := ⟨"任何单位和个人", "干扰和阻碍水利工程管理单位正常工作", .forbid⟩
theorem cases_846b11b91c01_14 : Cases norm_846b11b91c01_14 .opposed .aligned := prohibition _ _

/- 原文节选　第二十条　旗县级以上人民政府水行政主管部门应当根据当年水利工程运行情况，制定下一年度维修养护计划，报同级人民政府批准后组织实施。 -/
def norm_846b11b91c01_20 : Norm := ⟨"旗县级以上人民政府水行政主管部门", "根据当年水利工程运行情况，制定下一年度维修养护计划，报同级人民政府批准后组织实施", .require⟩
theorem cases_846b11b91c01_20 : Cases norm_846b11b91c01_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　负责灌区水利工程运行维护的单位和个人应当建立健全运行维护制度，加强对水利工程的日常巡查、维修和养护，按照有关规定进行调度，保障水利工程正常运行。 -/
def norm_846b11b91c01_21 : Norm := ⟨"负责灌区水利工程运行维护的单位和个人", "建立健全运行维护制度，加强对水利工程的日常巡查、维修和养护，按照有关规定进行调度，保障水利工程正常运行", .require⟩
theorem cases_846b11b91c01_21 : Cases norm_846b11b91c01_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　任何单位和个人不得侵占、毁坏、擅自移动和使用测流量水、水文水质监测、信息化等设施。 -/
def norm_846b11b91c01_25 : Norm := ⟨"任何单位和个人", "侵占、毁坏、擅自移动和使用测流量水、水文水质监测、信息化等设施", .forbid⟩
theorem cases_846b11b91c01_25 : Cases norm_846b11b91c01_25 .opposed .aligned := prohibition _ _

/- 《巴彦淖尔市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572a37893bbc
-/
/- 原文节选　第十三条　旗县区人民政府应当按照国家、自治区有关规定，遵守属地管理原则，在饮用水水源保护区设立明确的地理界标，在显著位置设置警示标志、宣传牌。 -/
def norm_53f7e8d3f7b3_13 : Norm := ⟨"旗县区人民政府", "按照国家、自治区有关规定，遵守属地管理原则，在饮用水水源保护区设立明确的地理界标，在显著位置设置警示标志、宣传牌", .require⟩
theorem cases_53f7e8d3f7b3_13 : Cases norm_53f7e8d3f7b3_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　饮用水供水单位应当在地下饮用水水源井点建设水源井封闭建筑物，安装井盖、防盗门、报警监控装置等防护措施，或者安排专人看护。 -/
def norm_53f7e8d3f7b3_29 : Norm := ⟨"饮用水供水单位", "在地下饮用水水源井点建设水源井封闭建筑物，安装井盖、防盗门、报警监控装置等防护措施，或者安排专人看护", .require⟩
theorem cases_53f7e8d3f7b3_29 : Cases norm_53f7e8d3f7b3_29 .aligned .opposed := obligation _ _

end LocalLaw.Duty
