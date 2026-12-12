import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《佳木斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34a240c497d
-/
/- 原文节选　第十九条　常务委员会应当在每届第一年度编制五年立法规划。 -/
def norm_90be3d8a3bbb_19 : Norm := ⟨"常务委员会", "在每届第一年度编制五年立法规划", .require⟩
theorem cases_90be3d8a3bbb_19 : Cases norm_90be3d8a3bbb_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　常务委员会法制工作机构应当向市人民政府、市人民代表大会各专门委员会发函征集立法规划和年度立法计划建议项目，并通过网站、报刊等途径向社会公开征集立法建议项目。 -/
def norm_90be3d8a3bbb_20 : Norm := ⟨"常务委员会法制工作机构", "向市人民政府、市人民代表大会各专门委员会发函征集立法规划和年度立法计划建议项目，并通过网站、报刊等途径向社会公开征集立法建议项目", .require⟩
theorem cases_90be3d8a3bbb_20 : Cases norm_90be3d8a3bbb_20 .aligned .opposed := obligation _ _

/- 原文节选　第六十二条　市人民代表大会常务委员会应当建立立法咨询专家制度、立法协商制度和基层立法联系点制度，健全立法工作与社会公众的沟通机制。 -/
def norm_90be3d8a3bbb_62 : Norm := ⟨"市人民代表大会常务委员会", "建立立法咨询专家制度、立法协商制度和基层立法联系点制度，健全立法工作与社会公众的沟通机制", .require⟩
theorem cases_90be3d8a3bbb_62 : Cases norm_90be3d8a3bbb_62 .aligned .opposed := obligation _ _

/- 《佳木斯市嘟噜河湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf098b6407284
-/
/- 原文节选　第四条　市人民政府及有关部门应当加强湿地保护工作领导。 -/
def norm_238ce48a37bd_4 : Norm := ⟨"市人民政府及有关部门", "加强湿地保护工作领导", .require⟩
theorem cases_238ce48a37bd_4 : Cases norm_238ce48a37bd_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　湿地所在地县级人民政府应当建立湿地保护协调联动机制。 -/
def norm_238ce48a37bd_5 : Norm := ⟨"湿地所在地县级人民政府", "建立湿地保护协调联动机制", .require⟩
theorem cases_238ce48a37bd_5 : Cases norm_238ce48a37bd_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　嘟噜河湿地管理机构应当按照监测技术规范协同开展湿地动态监测、评估和预警工作。 -/
def norm_238ce48a37bd_7 : Norm := ⟨"嘟噜河湿地管理机构", "按照监测技术规范协同开展湿地动态监测、评估和预警工作", .require⟩
theorem cases_238ce48a37bd_7 : Cases norm_238ce48a37bd_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　嘟噜河湿地管理机构应当会同有关部门定期协同开展湿地资源调查评价工作，对湿地类型、分布、面积、生物多样性、保护与利用情况等进行调查，建立统一的信息发布和共享机制。 -/
def norm_238ce48a37bd_8 : Norm := ⟨"嘟噜河湿地管理机构", "会同有关部门定期协同开展湿地资源调查评价工作，对湿地类型、分布、面积、生物多样性、保护与利用情况等进行调查，建立统一的信息发布和共享机制", .require⟩
theorem cases_238ce48a37bd_8 : Cases norm_238ce48a37bd_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　嘟噜河湿地管理机构应当根据湿地保护规划编制湿地修复方案，按照经批准的湿地修复方案进行协同修复，并根据需要开展修复效果后期评估。 -/
def norm_238ce48a37bd_9 : Norm := ⟨"嘟噜河湿地管理机构", "根据湿地保护规划编制湿地修复方案，按照经批准的湿地修复方案进行协同修复，并根据需要开展修复效果后期评估", .require⟩
theorem cases_238ce48a37bd_9 : Cases norm_238ce48a37bd_9 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　湿地管理机构应当依照本条例规定，按照职责分工对湿地的保护、修复、利用等活动进行监督检查，依法查处破坏湿地的违法行为。 -/
def norm_238ce48a37bd_13 : Norm := ⟨"湿地管理机构", "依照本条例规定，按照职责分工对湿地的保护、修复、利用等活动进行监督检查，依法查处破坏湿地的违法行为", .require⟩
theorem cases_238ce48a37bd_13 : Cases norm_238ce48a37bd_13 .aligned .opposed := obligation _ _

/- 《佳木斯市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858520a2441288
-/
/- 原文节选　第七条　市容环境卫生行政主管部门应当根据城市国土空间规划，会同有关部门编制市容和环境卫生专项规划，报同级人民政府批准后组织实施。 -/
def norm_a084b2183d8e_7 : Norm := ⟨"市容环境卫生行政主管部门", "根据城市国土空间规划，会同有关部门编制市容和环境卫生专项规划，报同级人民政府批准后组织实施", .require⟩
theorem cases_a084b2183d8e_7 : Cases norm_a084b2183d8e_7 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　任何单位和个人不得擅自占用道路、桥梁、人行天桥、地下通道、广场以及其他公共场所摆摊设点、堆放物料、晾晒物品。 -/
def norm_a084b2183d8e_18 : Norm := ⟨"任何单位和个人", "擅自占用道路、桥梁、人行天桥、地下通道、广场以及其他公共场所摆摊设点、堆放物料、晾晒物品", .forbid⟩
theorem cases_a084b2183d8e_18 : Cases norm_a084b2183d8e_18 .opposed .aligned := prohibition _ _

/- 原文节选　第二十二条　任何单位和个人不得擅自在城市道路、广场以及其他城市户外公共场所悬挂、张贴、散发广告及宣传品。 -/
def norm_a084b2183d8e_22 : Norm := ⟨"任何单位和个人", "擅自在城市道路、广场以及其他城市户外公共场所悬挂、张贴、散发广告及宣传品", .forbid⟩
theorem cases_a084b2183d8e_22 : Cases norm_a084b2183d8e_22 .opposed .aligned := prohibition _ _

/- 原文节选　第三十一条　市市容和环境卫生行政主管部门应当科学合理设置垃圾点、果皮箱等环境卫生设施。 -/
def norm_a084b2183d8e_31 : Norm := ⟨"市市容和环境卫生行政主管部门", "科学合理设置垃圾点、果皮箱等环境卫生设施", .require⟩
theorem cases_a084b2183d8e_31 : Cases norm_a084b2183d8e_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　市容环境卫生行政主管部门应当根据城市环境卫生专项规划，设置公共厕所，并对原有旱式公共厕所制定改造计划，重点发展水冲式公共厕所。 -/
def norm_a084b2183d8e_32 : Norm := ⟨"市容环境卫生行政主管部门", "根据城市环境卫生专项规划，设置公共厕所，并对原有旱式公共厕所制定改造计划，重点发展水冲式公共厕所", .require⟩
theorem cases_a084b2183d8e_32 : Cases norm_a084b2183d8e_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　市容环境卫生行政主管部门应当制定环境卫生作业规范，建立考核监督和奖惩机制，对环境卫生作业情况进行考核和评估，定期向社会公布。 -/
def norm_a084b2183d8e_35 : Norm := ⟨"市容环境卫生行政主管部门", "制定环境卫生作业规范，建立考核监督和奖惩机制，对环境卫生作业情况进行考核和评估，定期向社会公布", .require⟩
theorem cases_a084b2183d8e_35 : Cases norm_a084b2183d8e_35 .aligned .opposed := obligation _ _

/- 《佳木斯市城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193667583f11b73
-/
/- 原文节选　第八条　自然资源和规划部门应当会同住房和城乡建设、公安机关交通管理、城市管理综合执法、发展和改革、交通运输、消防救援等部门，依据国土空间总体规划，结合城市建设发展和道路交通安全管理需要，编制机动车停车设施专项规划，报市人民政府批准后公布实施。 -/
def norm_8f469c6285a3_8 : Norm := ⟨"自然资源和规划部门", "会同住房和城乡建设、公安机关交通管理、城市管理综合执法、发展和改革、交通运输、消防救援等部门，依据国土空间总体规划，结合城市建设发展和道路交通安全管理需要，编制机动车停车设施专项规划，报市人民政府批准后公布实施", .require⟩
theorem cases_8f469c6285a3_8 : Cases norm_8f469c6285a3_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　自然资源和规划部门应当会同住房和城乡建设、公安机关交通管理、城市管理综合执法、发展和改革、交通运输、消防救援等部门，结合城市功能布局、土地开发强度、公共交通服务水平等，科学合理制定机动车停车设施配建标准，报市人民政府批准后公布实施。 -/
def norm_8f469c6285a3_9 : Norm := ⟨"自然资源和规划部门", "会同住房和城乡建设、公安机关交通管理、城市管理综合执法、发展和改革、交通运输、消防救援等部门，结合城市功能布局、土地开发强度、公共交通服务水平等，科学合理制定机动车停车设施配建标准，报市人民政府批准后公布实施", .require⟩
theorem cases_8f469c6285a3_9 : Cases norm_8f469c6285a3_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　城市管理综合执法部门应当根据机动车停车设施专项规划，会同自然资源和规划、住房和城乡建设、发展和改革、公安机关交通管理、交通运输、消防救援、应急管理等部门制定公共停车场年度建设计划，报市人民政府批准后公布实施。 -/
def norm_8f469c6285a3_10 : Norm := ⟨"城市管理综合执法部门", "根据机动车停车设施专项规划，会同自然资源和规划、住房和城乡建设、发展和改革、公安机关交通管理、交通运输、消防救援、应急管理等部门制定公共停车场年度建设计划，报市人民政府批准后公布实施", .require⟩
theorem cases_8f469c6285a3_10 : Cases norm_8f469c6285a3_10 .aligned .opposed := obligation _ _

/- 《佳木斯市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f4010a032a33
-/
/- 原文节选　第六条　任何单位和个人应当依照国家有关规定履行植树或者其他绿化义务。 -/
def norm_ef3f9f89286a_6 : Norm := ⟨"任何单位和个人", "依照国家有关规定履行植树或者其他绿化义务", .require⟩
theorem cases_ef3f9f89286a_6 : Cases norm_ef3f9f89286a_6 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市人民政府应当提升松花江城区段及英格吐河、音达木河、王三五河、杏林河、哗啦沟等城市内河沿岸绿化带规划水平，建设具有北方水城特色的绿化景观带。 -/
def norm_ef3f9f89286a_14 : Norm := ⟨"市人民政府", "提升松花江城区段及英格吐河、音达木河、王三五河、杏林河、哗啦沟等城市内河沿岸绿化带规划水平，建设具有北方水城特色的绿化景观带", .require⟩
theorem cases_ef3f9f89286a_14 : Cases norm_ef3f9f89286a_14 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　城市绿化工程建设单位应当委托具备相应资质单位承担城市绿化工程的设计和监理。 -/
def norm_ef3f9f89286a_18 : Norm := ⟨"城市绿化工程建设单位", "委托具备相应资质单位承担城市绿化工程的设计和监理", .require⟩
theorem cases_ef3f9f89286a_18 : Cases norm_ef3f9f89286a_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　建设单位应当在公园、居住区和单位附属的绿地醒目位置设置绿地平面图，永久公示。 -/
def norm_ef3f9f89286a_19 : Norm := ⟨"建设单位", "在公园、居住区和单位附属的绿地醒目位置设置绿地平面图，永久公示", .require⟩
theorem cases_ef3f9f89286a_19 : Cases norm_ef3f9f89286a_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　城市绿化工程施工单位应当按照施工合同约定的期限承担养护责任。 -/
def norm_ef3f9f89286a_21 : Norm := ⟨"城市绿化工程施工单位", "按照施工合同约定的期限承担养护责任", .require⟩
theorem cases_ef3f9f89286a_21 : Cases norm_ef3f9f89286a_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　城市绿化行政主管部门应当建立城市绿化信息管理系统，定期对城市绿地位置、面积、植物种类、数量、城市绿地养护管理责任单位、养护管理情况等信息进行采集、整理、分析、更新。 -/
def norm_ef3f9f89286a_26 : Norm := ⟨"城市绿化行政主管部门", "建立城市绿化信息管理系统，定期对城市绿地位置、面积、植物种类、数量、城市绿地养护管理责任单位、养护管理情况等信息进行采集、整理、分析、更新", .require⟩
theorem cases_ef3f9f89286a_26 : Cases norm_ef3f9f89286a_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　任何单位和个人不得擅自砍伐城市树木。 -/
def norm_ef3f9f89286a_29 : Norm := ⟨"任何单位和个人", "擅自砍伐城市树木", .forbid⟩
theorem cases_ef3f9f89286a_29 : Cases norm_ef3f9f89286a_29 .opposed .aligned := prohibition _ _

/- 原文节选　第三十条　任何单位和个人不得擅自迁移城市树木。 -/
def norm_ef3f9f89286a_30 : Norm := ⟨"任何单位和个人", "擅自迁移城市树木", .forbid⟩
theorem cases_ef3f9f89286a_30 : Cases norm_ef3f9f89286a_30 .opposed .aligned := prohibition _ _

/- 《佳木斯市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143985d3512e6
-/
/- 原文节选　第七条　公职人员应当带头抵制不文明祭祀行为，采取文明节俭、低碳环保的方式进行祭祀。 -/
def norm_7f0e6b209e7f_7 : Norm := ⟨"公职人员", "带头抵制不文明祭祀行为，采取文明节俭、低碳环保的方式进行祭祀", .require⟩
theorem cases_7f0e6b209e7f_7 : Cases norm_7f0e6b209e7f_7 .aligned .opposed := obligation _ _

/- 《佳木斯市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be30bd3123a01
-/
/- 原文节选　第七条　公民应当爱国、敬业、诚信、友善，遵守法律法规，尊重公序良俗，践行社会公德、职业道德、家庭美德、个人品德，遵守市民公约、村规民约等行为规范，自觉抵制不文明行为。 -/
def norm_13543cb89a2a_7 : Norm := ⟨"公民", "爱国、敬业、诚信、友善，遵守法律法规，尊重公序良俗，践行社会公德、职业道德、家庭美德、个人品德，遵守市民公约、村规民约等行为规范，自觉抵制不文明行为", .require⟩
theorem cases_13543cb89a2a_7 : Cases norm_13543cb89a2a_7 .aligned .opposed := obligation _ _

/- 《佳木斯市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b93f8dc40c2f
-/
/- 原文节选　第七条　物业管理协会应当加强行业自律管理，协助物业管理行政主管部门开展有关信用信息管理工作，组织技能培训，调解物业服务企业之间的纠纷，促进行业健康发展。 -/
def norm_1e496df3e292_7 : Norm := ⟨"物业管理协会", "加强行业自律管理，协助物业管理行政主管部门开展有关信用信息管理工作，组织技能培训，调解物业服务企业之间的纠纷，促进行业健康发展", .require⟩
theorem cases_1e496df3e292_7 : Cases norm_1e496df3e292_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　新建住宅物业的建设单位应当在申请办理商品房预售许可证或者现房销售备案前，将划定的物业管理区域向物业所在地县（市）区物业管理行政主管部门备案，并在房屋买卖合同中明示，在商品房销售现场公示。 -/
def norm_1e496df3e292_10 : Norm := ⟨"新建住宅物业的建设单位", "在申请办理商品房预售许可证或者现房销售备案前，将划定的物业管理区域向物业所在地县（市）区物业管理行政主管部门备案，并在房屋买卖合同中明示，在商品房销售现场公示", .require⟩
theorem cases_1e496df3e292_10 : Cases norm_1e496df3e292_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　新建住宅物业的建设单位应当按照不少于物业管理区域内房屋总建筑面积2‰的比例且不少于建筑面积100平方米的标准，无偿配置物业管理用房。 -/
def norm_1e496df3e292_11 : Norm := ⟨"新建住宅物业的建设单位", "按照不少于物业管理区域内房屋总建筑面积2‰的比例且不少于建筑面积100平方米的标准，无偿配置物业管理用房", .require⟩
theorem cases_1e496df3e292_11 : Cases norm_1e496df3e292_11 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　市物业管理行政主管部门应当建立物业服务企业信用档案，完善物业服务企业信用信息的采集、记录、公开，根据信用信息实施信用监管。 -/
def norm_1e496df3e292_34 : Norm := ⟨"市物业管理行政主管部门", "建立物业服务企业信用档案，完善物业服务企业信用信息的采集、记录、公开，根据信用信息实施信用监管", .require⟩
theorem cases_1e496df3e292_34 : Cases norm_1e496df3e292_34 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　业主应当依照法律、法规的规定和物业服务合同的约定履行交费义务。 -/
def norm_1e496df3e292_44 : Norm := ⟨"业主", "依照法律、法规的规定和物业服务合同的约定履行交费义务", .require⟩
theorem cases_1e496df3e292_44 : Cases norm_1e496df3e292_44 .aligned .opposed := obligation _ _

/- 原文节选　第五十七条　本条例所列各有关部门应当向社会公布投诉、举报方式。 -/
def norm_1e496df3e292_57 : Norm := ⟨"本条例所列各有关部门", "向社会公布投诉、举报方式", .require⟩
theorem cases_1e496df3e292_57 : Cases norm_1e496df3e292_57 .aligned .opposed := obligation _ _

/- 《佳木斯市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682742b283013c
-/
/- 原文节选　第六条　本市电梯行业协会应当参与电梯使用安全监督管理工作，建立行业自律，推进行业诚信体系建设，开展服务质量评价,公开电梯日常维护保养价格、主要零部件检查更换周期等信息,促进行业有序竞争和规范运作。 -/
def norm_f9bdb0fbea7b_6 : Norm := ⟨"本市电梯行业协会", "参与电梯使用安全监督管理工作，建立行业自律，推进行业诚信体系建设，开展服务质量评价,公开电梯日常维护保养价格、主要零部件检查更换周期等信息,促进行业有序竞争和规范运作", .require⟩
theorem cases_f9bdb0fbea7b_6 : Cases norm_f9bdb0fbea7b_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　电梯制造单位应当向使用管理单位提供出厂资料、安装技术资料、系统操作文件等与电梯运行安全相关的信息，提供必需的电梯备品备件、技术培训和其他技术帮助。 -/
def norm_f9bdb0fbea7b_8 : Norm := ⟨"电梯制造单位", "向使用管理单位提供出厂资料、安装技术资料、系统操作文件等与电梯运行安全相关的信息，提供必需的电梯备品备件、技术培训和其他技术帮助", .require⟩
theorem cases_f9bdb0fbea7b_8 : Cases norm_f9bdb0fbea7b_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　特种设备安全监督管理部门应当对电梯制造、安装、改造、修理、使用管理、维护保养和检验检测实施监督检查，建立电梯安全信用惩戒制度，健全信用档案，实施质量安全信用评价。 -/
def norm_f9bdb0fbea7b_26 : Norm := ⟨"特种设备安全监督管理部门", "对电梯制造、安装、改造、修理、使用管理、维护保养和检验检测实施监督检查，建立电梯安全信用惩戒制度，健全信用档案，实施质量安全信用评价", .require⟩
theorem cases_f9bdb0fbea7b_26 : Cases norm_f9bdb0fbea7b_26 .aligned .opposed := obligation _ _

/- 《佳木斯市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0ac846e42731
-/
/- 原文节选　第九条　市人民政府应当设立红色文化资源保护专家委员会，为红色文化资源保护工作提供咨询、论证、评审意见。 -/
def norm_1215724c5a0a_9 : Norm := ⟨"市人民政府", "设立红色文化资源保护专家委员会，为红色文化资源保护工作提供咨询、论证、评审意见", .require⟩
theorem cases_1215724c5a0a_9 : Cases norm_1215724c5a0a_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　红色文化资源管理部门应当定期检查红色文化资源保护状况，发现问题及时督促整改。 -/
def norm_1215724c5a0a_23 : Norm := ⟨"红色文化资源管理部门", "定期检查红色文化资源保护状况，发现问题及时督促整改", .require⟩
theorem cases_1215724c5a0a_23 : Cases norm_1215724c5a0a_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　红色文化资源保护利用主管部门应当深入挖掘东北抗联精神、北大荒精神及其他本地区红色文化精神资源的历史意义、精神内涵和时代价值。 -/
def norm_1215724c5a0a_29 : Norm := ⟨"红色文化资源保护利用主管部门", "深入挖掘东北抗联精神、北大荒精神及其他本地区红色文化精神资源的历史意义、精神内涵和时代价值", .require⟩
theorem cases_1215724c5a0a_29 : Cases norm_1215724c5a0a_29 .aligned .opposed := obligation _ _

end LocalLaw.Duty
