import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《铜川市中医药发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9e4e41390d15
-/
/- 原文节选　第四条　市人民政府应当宣传推广药王孙思邈中医药文化，提升药王山景区全国中医药文化宣传教育基地文化内涵，每年举办国家级非物质文化遗产“药王山庙会”，每两年承办中国孙思邈中医药文化节，积极承办药王山新年登高体育赛事。 -/
def norm_f2ddba0326f9_4 : Norm := ⟨"市人民政府", "宣传推广药王孙思邈中医药文化，提升药王山景区全国中医药文化宣传教育基地文化内涵，每年举办国家级非物质文化遗产“药王山庙会”，每两年承办中国孙思邈中医药文化节，积极承办药王山新年登高体育赛事", .require⟩
theorem cases_f2ddba0326f9_4 : Cases norm_f2ddba0326f9_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　卫生健康主管部门应当加强中医药古籍文献、药王孙思邈等医学思想和诊疗经验的挖掘整理、研究和利用。 -/
def norm_f2ddba0326f9_5 : Norm := ⟨"卫生健康主管部门", "加强中医药古籍文献、药王孙思邈等医学思想和诊疗经验的挖掘整理、研究和利用", .require⟩
theorem cases_f2ddba0326f9_5 : Cases norm_f2ddba0326f9_5 .aligned .opposed := obligation _ _

/- 原文节选　第十条　卫生健康主管部门应当建立健全医术确有专长人员寻访制度，对医术确有专长人员组织开展调查、登记，建立中医药确有专长人员数据库，鼓励其通过考试或者考核的方式依法取得医师资格。 -/
def norm_f2ddba0326f9_10 : Norm := ⟨"卫生健康主管部门", "建立健全医术确有专长人员寻访制度，对医术确有专长人员组织开展调查、登记，建立中医药确有专长人员数据库，鼓励其通过考试或者考核的方式依法取得医师资格", .require⟩
theorem cases_f2ddba0326f9_10 : Cases norm_f2ddba0326f9_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县（区）人民政府及其人力资源和社会保障部门应当按照县级中医医院、乡（镇）卫生院、社区卫生服务中心中医药人才配备有关规定，加大中医药人才招聘力度，健全优秀人才评价和激励机制。 -/
def norm_f2ddba0326f9_11 : Norm := ⟨"县（区）人民政府及其人力资源和社会保障部门", "按照县级中医医院、乡（镇）卫生院、社区卫生服务中心中医药人才配备有关规定，加大中医药人才招聘力度，健全优秀人才评价和激励机制", .require⟩
theorem cases_f2ddba0326f9_11 : Cases norm_f2ddba0326f9_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　医疗保障主管部门应当按照国家和本省有关规定，健全符合中医药特点的医疗保障支付政策，推行符合中医药特点的医保支付方式，推广中医诊疗优势病种，开展中医疗效价值付费、中医特色支付、中医日间病房付费，鼓励实行中西医同病同效同价。 -/
def norm_f2ddba0326f9_12 : Norm := ⟨"医疗保障主管部门", "按照国家和本省有关规定，健全符合中医药特点的医疗保障支付政策，推行符合中医药特点的医保支付方式，推广中医诊疗优势病种，开展中医疗效价值付费、中医特色支付、中医日间病房付费，鼓励实行中西医同病同效同价", .require⟩
theorem cases_f2ddba0326f9_12 : Cases norm_f2ddba0326f9_12 .aligned .opposed := obligation _ _

/- 《铜川市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919713659a1a8e
-/
/- 原文节选　第五十一条　市人民政府应当加强对征集立法建议项目和执行立法规划、立法计划的统筹协调。 -/
def norm_75f8636c416e_51 : Norm := ⟨"市人民政府", "加强对征集立法建议项目和执行立法规划、立法计划的统筹协调", .require⟩
theorem cases_75f8636c416e_51 : Cases norm_75f8636c416e_51 .aligned .opposed := obligation _ _

/- 原文节选　第六十一条　市人民代表大会常务委员会应当建立立法专家咨询制度、立法协商制度和基层立法联系点制度，健全立法工作与社会公众的沟通机制。 -/
def norm_75f8636c416e_61 : Norm := ⟨"市人民代表大会常务委员会", "建立立法专家咨询制度、立法协商制度和基层立法联系点制度，健全立法工作与社会公众的沟通机制", .require⟩
theorem cases_75f8636c416e_61 : Cases norm_75f8636c416e_61 .aligned .opposed := obligation _ _

/- 原文节选　第六十三条　市人民代表大会常务委员会应当根据国家、本省立法情况和本市经济社会发展需要或者执法检查、立法后评估的情况以及有关的专门委员会和工作委员会的建议，组织开展市地方性法规的清理工作。 -/
def norm_75f8636c416e_63 : Norm := ⟨"市人民代表大会常务委员会", "根据国家、本省立法情况和本市经济社会发展需要或者执法检查、立法后评估的情况以及有关的专门委员会和工作委员会的建议，组织开展市地方性法规的清理工作", .require⟩
theorem cases_75f8636c416e_63 : Cases norm_75f8636c416e_63 .aligned .opposed := obligation _ _

/- 原文节选　第六十五条　市人民代表大会常务委员会工作委员会和办事机构应当在立项、调研、起草、审议、公布、实施等各个环节，通过多种途径和方式发布立法信息、介绍情况、回应关切，适时组织开展立法宣传工作。 -/
def norm_75f8636c416e_65 : Norm := ⟨"市人民代表大会常务委员会工作委员会和办事机构", "在立项、调研、起草、审议、公布、实施等各个环节，通过多种途径和方式发布立法信息、介绍情况、回应关切，适时组织开展立法宣传工作", .require⟩
theorem cases_75f8636c416e_65 : Cases norm_75f8636c416e_65 .aligned .opposed := obligation _ _

/- 《铜川市城市生活饮用水二次供水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f532ed70bde
-/
/- 原文节选　第十五条　二次供水设施运行维护管理单位应当定期检查检验二次供水设施运行情况，采用新技术进行运行维护管理，确保二次供水设施正常运行。 -/
def norm_08fe3243240e_15 : Norm := ⟨"二次供水设施运行维护管理单位", "定期检查检验二次供水设施运行情况，采用新技术进行运行维护管理，确保二次供水设施正常运行", .require⟩
theorem cases_08fe3243240e_15 : Cases norm_08fe3243240e_15 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　二次供水设施运行维护管理单位应当建立水质管理制度，配备专职或者兼职人员，加强水质日常管理。 -/
def norm_08fe3243240e_19 : Norm := ⟨"二次供水设施运行维护管理单位", "建立水质管理制度，配备专职或者兼职人员，加强水质日常管理", .require⟩
theorem cases_08fe3243240e_19 : Cases norm_08fe3243240e_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　二次供水设施运行维护管理单位应当制定应急方案。 -/
def norm_08fe3243240e_23 : Norm := ⟨"二次供水设施运行维护管理单位", "制定应急方案", .require⟩
theorem cases_08fe3243240e_23 : Cases norm_08fe3243240e_23 .aligned .opposed := obligation _ _

/- 《铜川市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd656c2a13830
-/
/- 原文节选　第七条　市人民政府应当按照区域联防联控的有关要求，做好与周边地区大气污染防治协调合作、信息共享和应急联动等工作。 -/
def norm_4b13ea9cd0e2_7 : Norm := ⟨"市人民政府", "按照区域联防联控的有关要求，做好与周边地区大气污染防治协调合作、信息共享和应急联动等工作", .require⟩
theorem cases_4b13ea9cd0e2_7 : Cases norm_4b13ea9cd0e2_7 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　施工单位应当制定具体的施工扬尘污染防治实施方案，按照施工扬尘污染防治方案的要求施工，在施工现场出入口公示扬尘污染控制措施、负责人、环保监督员、扬尘监督管理主管部门、举报电话等信息，接受社会监督。 -/
def norm_4b13ea9cd0e2_18 : Norm := ⟨"施工单位", "制定具体的施工扬尘污染防治实施方案，按照施工扬尘污染防治方案的要求施工，在施工现场出入口公示扬尘污染控制措施、负责人、环保监督员、扬尘监督管理主管部门、举报电话等信息，接受社会监督", .require⟩
theorem cases_4b13ea9cd0e2_18 : Cases norm_4b13ea9cd0e2_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县（区）人民政府应当在通往城市建成区的主要路段建设车辆自动冲洗场所和设施，免费为进入城市建成区的货运车辆进行冲洗。 -/
def norm_4b13ea9cd0e2_21 : Norm := ⟨"县（区）人民政府", "在通往城市建成区的主要路段建设车辆自动冲洗场所和设施，免费为进入城市建成区的货运车辆进行冲洗", .require⟩
theorem cases_4b13ea9cd0e2_21 : Cases norm_4b13ea9cd0e2_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　道路管护单位应当加强道路清扫保洁管理，合理安排作业时间，适时增加作业频次，提高作业质量，降低扬尘污染。 -/
def norm_4b13ea9cd0e2_22 : Norm := ⟨"道路管护单位", "加强道路清扫保洁管理，合理安排作业时间，适时增加作业频次，提高作业质量，降低扬尘污染", .require⟩
theorem cases_4b13ea9cd0e2_22 : Cases norm_4b13ea9cd0e2_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　排放油烟污染物的餐饮服务业经营者应当按照规定安装油烟净化等污染防治设施并保持正常使用。 -/
def norm_4b13ea9cd0e2_26 : Norm := ⟨"排放油烟污染物的餐饮服务业经营者", "按照规定安装油烟净化等污染防治设施并保持正常使用", .require⟩
theorem cases_4b13ea9cd0e2_26 : Cases norm_4b13ea9cd0e2_26 .aligned .opposed := obligation _ _

/- 《铜川市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176095bb87d3266
-/
/- 原文节选　第六条　行业组织应当发挥自我管理与服务、自我约束与协调的作用，提高行业文明服务水平。 -/
def norm_f20c5e627f87_6 : Norm := ⟨"行业组织", "发挥自我管理与服务、自我约束与协调的作用，提高行业文明服务水平", .require⟩
theorem cases_f20c5e627f87_6 : Cases norm_f20c5e627f87_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　公民应当积极参与文明行为促进工作，有劝阻、投诉、举报不文明行为和对文明行为促进工作提出意见、建议的权利。 -/
def norm_f20c5e627f87_7 : Norm := ⟨"公民", "积极参与文明行为促进工作，有劝阻、投诉、举报不文明行为和对文明行为促进工作提出意见、建议的权利", .require⟩
theorem cases_f20c5e627f87_7 : Cases norm_f20c5e627f87_7 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　互联网租赁车辆经营者应当科学、有序投放车辆，采用设置电子围栏等技术规范停放。 -/
def norm_f20c5e627f87_14 : Norm := ⟨"互联网租赁车辆经营者", "科学、有序投放车辆，采用设置电子围栏等技术规范停放", .require⟩
theorem cases_f20c5e627f87_14 : Cases norm_f20c5e627f87_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　公民应当文明旅游，服从景区景点管理，尊重当地风俗习惯、文化传统和宗教信仰，尊重英雄烈士、历史文化名人，爱护文物古迹、风景名胜、旅游设施，不乱刻乱画。 -/
def norm_f20c5e627f87_16 : Norm := ⟨"公民", "文明旅游，服从景区景点管理，尊重当地风俗习惯、文化传统和宗教信仰，尊重英雄烈士、历史文化名人，爱护文物古迹、风景名胜、旅游设施，不乱刻乱画", .require⟩
theorem cases_f20c5e627f87_16 : Cases norm_f20c5e627f87_16 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　教育行政管理部门和教育机构应当将文明行为教育贯穿于教育教学中，培养学生的文明行为习惯。 -/
def norm_f20c5e627f87_33 : Norm := ⟨"教育行政管理部门和教育机构", "将文明行为教育贯穿于教育教学中，培养学生的文明行为习惯", .require⟩
theorem cases_f20c5e627f87_33 : Cases norm_f20c5e627f87_33 .aligned .opposed := obligation _ _

/- 《铜川市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348e3feb67dab
-/
/- 原文节选　第二十七条　水行政主管部门应当建立河道巡查制度，定期开展巡查检查，依法查处违法行为。 -/
def norm_a8855950f0cf_27 : Norm := ⟨"水行政主管部门", "建立河道巡查制度，定期开展巡查检查，依法查处违法行为", .require⟩
theorem cases_a8855950f0cf_27 : Cases norm_a8855950f0cf_27 .aligned .opposed := obligation _ _

/- 《铜川市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018eb6478bd34be9
-/
/- 原文节选　第十条　市住房和城乡建设部门应当会同相关部门，对海绵城市建设管控指标不作强制性要求的项目类型进行论证，制定海绵城市建设管控指标豁免清单，报市人民政府批准后向社会公布。 -/
def norm_68bf4bd9a833_10 : Norm := ⟨"市住房和城乡建设部门", "会同相关部门，对海绵城市建设管控指标不作强制性要求的项目类型进行论证，制定海绵城市建设管控指标豁免清单，报市人民政府批准后向社会公布", .require⟩
theorem cases_68bf4bd9a833_10 : Cases norm_68bf4bd9a833_10 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　海绵城市设施运行维护单位应当建立定期监测评估、养护和维修制度，对海绵城市设施加强日常巡查，保障海绵城市设施正常运行。 -/
def norm_68bf4bd9a833_19 : Norm := ⟨"海绵城市设施运行维护单位", "建立定期监测评估、养护和维修制度，对海绵城市设施加强日常巡查，保障海绵城市设施正常运行", .require⟩
theorem cases_68bf4bd9a833_19 : Cases norm_68bf4bd9a833_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　任何单位和个人不得非法侵占、损毁海绵城市设施。 -/
def norm_68bf4bd9a833_21 : Norm := ⟨"任何单位和个人", "非法侵占、损毁海绵城市设施", .forbid⟩
theorem cases_68bf4bd9a833_21 : Cases norm_68bf4bd9a833_21 .opposed .aligned := prohibition _ _

/- 《铜川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd656d4923479
-/
/- 原文节选　第三十一条　市环境卫生主管部门应当编制生活垃圾分类指引和分类收集容器设置规范，明确分类具体目录、图文标识和投放规则等，并向社会公布。 -/
def norm_b3e9e3a88205_31 : Norm := ⟨"市环境卫生主管部门", "编制生活垃圾分类指引和分类收集容器设置规范，明确分类具体目录、图文标识和投放规则等，并向社会公布", .require⟩
theorem cases_b3e9e3a88205_31 : Cases norm_b3e9e3a88205_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　单位和个人应当按照指定的地点分类投放生活垃圾。 -/
def norm_b3e9e3a88205_34 : Norm := ⟨"单位和个人", "按照指定的地点分类投放生活垃圾", .require⟩
theorem cases_b3e9e3a88205_34 : Cases norm_b3e9e3a88205_34 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　商务主管部门应当会同有关部门编制再生资源回收网点布局规划，合理布局可回收物回收点、分拣中转站以及分拣中心，完善再生资源回收政策和回收标准，制定可回收物及低附加值可回收物目录和资源化利用优惠政策，加强再生资源回收体系和生活垃圾分类收运体系的衔接。 -/
def norm_b3e9e3a88205_44 : Norm := ⟨"商务主管部门", "会同有关部门编制再生资源回收网点布局规划，合理布局可回收物回收点、分拣中转站以及分拣中心，完善再生资源回收政策和回收标准，制定可回收物及低附加值可回收物目录和资源化利用优惠政策，加强再生资源回收体系和生活垃圾分类收运体系的衔接", .require⟩
theorem cases_b3e9e3a88205_44 : Cases norm_b3e9e3a88205_44 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　环境卫生主管部门应当会同有关部门制定本行政区域内生活垃圾分类应急预案，建立应急处理机制。 -/
def norm_b3e9e3a88205_50 : Norm := ⟨"环境卫生主管部门", "会同有关部门制定本行政区域内生活垃圾分类应急预案，建立应急处理机制", .require⟩
theorem cases_b3e9e3a88205_50 : Cases norm_b3e9e3a88205_50 .aligned .opposed := obligation _ _

/- 《铜川市耀州窑陶瓷发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a16154000d23ad
-/
/- 原文节选　第七条　市人民政府应当组织开展耀州窑陶瓷文化资源普查，编制保护名录，制定保护名录的具体管理办法。 -/
def norm_5f837c21fe33_7 : Norm := ⟨"市人民政府", "组织开展耀州窑陶瓷文化资源普查，编制保护名录，制定保护名录的具体管理办法", .require⟩
theorem cases_5f837c21fe33_7 : Cases norm_5f837c21fe33_7 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市人民政府应当组织制定耀州窑陶瓷产业发展相关规划、方案和措施，系统推进艺术陶瓷、日用陶瓷和工业陶瓷等多元协同发展，构建特色鲜明、优势互补、集约高效的现代陶瓷产业体系。 -/
def norm_5f837c21fe33_14 : Norm := ⟨"市人民政府", "组织制定耀州窑陶瓷产业发展相关规划、方案和措施，系统推进艺术陶瓷、日用陶瓷和工业陶瓷等多元协同发展，构建特色鲜明、优势互补、集约高效的现代陶瓷产业体系", .require⟩
theorem cases_5f837c21fe33_14 : Cases norm_5f837c21fe33_14 .aligned .opposed := obligation _ _

/- 《铜川市陕甘边根据地照金革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7a12035d5ec9
-/
/- 原文节选　第七条　本市各级人民政府应当加强照金精神的研究宣传工作，编纂陕甘边根据地照金革命旧址相关资料，传承红色基因，弘扬革命精神。 -/
def norm_0b59817a509b_7 : Norm := ⟨"本市各级人民政府", "加强照金精神的研究宣传工作，编纂陕甘边根据地照金革命旧址相关资料，传承红色基因，弘扬革命精神", .require⟩
theorem cases_0b59817a509b_7 : Cases norm_0b59817a509b_7 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市人民政府文物行政主管部门应当对发掘的照金革命旧址及时进行调查、认定，编制照金革命旧址名录并向社会公布，调查、认定时需征求党史研究、地方志、档案管理、宣传、民政、退役军人事务等方面的意见。 -/
def norm_0b59817a509b_12 : Norm := ⟨"市人民政府文物行政主管部门", "对发掘的照金革命旧址及时进行调查、认定，编制照金革命旧址名录并向社会公布，调查、认定时需征求党史研究、地方志、档案管理、宣传、民政、退役军人事务等方面的意见", .require⟩
theorem cases_0b59817a509b_12 : Cases norm_0b59817a509b_12 .aligned .opposed := obligation _ _

/- 《铜川市魏长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16149da290480
-/
/- 原文节选　第十三条　宜君县人民政府应当对危害魏长城安全、破坏长城历史风貌的建筑物、构筑物及时调查处理。 -/
def norm_81a53972a5c9_13 : Norm := ⟨"宜君县人民政府", "对危害魏长城安全、破坏长城历史风貌的建筑物、构筑物及时调查处理", .require⟩
theorem cases_81a53972a5c9_13 : Cases norm_81a53972a5c9_13 .aligned .opposed := obligation _ _

end LocalLaw.Duty
