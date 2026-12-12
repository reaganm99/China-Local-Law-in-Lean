import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《茂名市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c8703413587
-/
/- 原文节选　第十五条　常务委员会法制工作机构应当认真研究代表议案、建议、有关方面的意见和论证情况，根据经济社会发展和民主法治建设的需要，按照加强重点领域、新兴领域立法的要求，编制立法规划草案和立法计划草案。 -/
def norm_ef6133525b40_15 : Norm := ⟨"常务委员会法制工作机构", "认真研究代表议案、建议、有关方面的意见和论证情况，根据经济社会发展和民主法治建设的需要，按照加强重点领域、新兴领域立法的要求，编制立法规划草案和立法计划草案", .require⟩
theorem cases_ef6133525b40_15 : Cases norm_ef6133525b40_15 .aligned .opposed := obligation _ _

/- 《茂名市化橘红保护发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b9c86a86a62
-/
/- 原文节选　第八条　化州市农业农村主管部门应当会同自然资源等主管部门组织编制化橘红保护规划，并报化州市人民政府批准实施。 -/
def norm_b07f33457eb2_8 : Norm := ⟨"化州市农业农村主管部门", "会同自然资源等主管部门组织编制化橘红保护规划，并报化州市人民政府批准实施", .require⟩
theorem cases_b07f33457eb2_8 : Cases norm_b07f33457eb2_8 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市市场监督管理主管部门应当会同农业农村等主管部门依法组织制定化橘红产品质量地方标准，完善管理规范，推动化橘红产业高质量发展。 -/
def norm_b07f33457eb2_19 : Norm := ⟨"市市场监督管理主管部门", "会同农业农村等主管部门依法组织制定化橘红产品质量地方标准，完善管理规范，推动化橘红产业高质量发展", .require⟩
theorem cases_b07f33457eb2_19 : Cases norm_b07f33457eb2_19 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　化州市文化广电旅游体育主管部门应当会同中医药主管部门加强对化橘红历史文化遗产的挖掘整理，将化橘红炮制技艺、民俗礼仪、历史典故等保护对象登记造册，建立档案，并向社会公布。 -/
def norm_b07f33457eb2_30 : Norm := ⟨"化州市文化广电旅游体育主管部门", "会同中医药主管部门加强对化橘红历史文化遗产的挖掘整理，将化橘红炮制技艺、民俗礼仪、历史典故等保护对象登记造册，建立档案，并向社会公布", .require⟩
theorem cases_b07f33457eb2_30 : Cases norm_b07f33457eb2_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　化州市人民政府应当推广化橘红文化旅游，加强化橘红文化展示和宣传推介。 -/
def norm_b07f33457eb2_32 : Norm := ⟨"化州市人民政府", "推广化橘红文化旅游，加强化橘红文化展示和宣传推介", .require⟩
theorem cases_b07f33457eb2_32 : Cases norm_b07f33457eb2_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　化州市人民政府应当在规划建设中融入化橘红历史文化元素，推动建设化橘红特色村镇、主题墟街等，促进化橘红产业与生态旅游、历史文化、健康养生等产业融合发展。 -/
def norm_b07f33457eb2_33 : Norm := ⟨"化州市人民政府", "在规划建设中融入化橘红历史文化元素，推动建设化橘红特色村镇、主题墟街等，促进化橘红产业与生态旅游、历史文化、健康养生等产业融合发展", .require⟩
theorem cases_b07f33457eb2_33 : Cases norm_b07f33457eb2_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　化州市农业农村主管部门应当支持和推动化州柚种植者和化橘红生产经营者使用溯源码，向社会公开申请溯源码的流程。 -/
def norm_b07f33457eb2_37 : Norm := ⟨"化州市农业农村主管部门", "支持和推动化州柚种植者和化橘红生产经营者使用溯源码，向社会公开申请溯源码的流程", .require⟩
theorem cases_b07f33457eb2_37 : Cases norm_b07f33457eb2_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　市场监督管理主管部门应当加强化橘红互联网领域执法，严厉查处化橘红网络销售、直播带货中侵权假冒违法行为，维护化橘红市场秩序，保护消费者和化橘红生产经营者的合法权益。 -/
def norm_b07f33457eb2_39 : Norm := ⟨"市场监督管理主管部门", "加强化橘红互联网领域执法，严厉查处化橘红网络销售、直播带货中侵权假冒违法行为，维护化橘红市场秩序，保护消费者和化橘红生产经营者的合法权益", .require⟩
theorem cases_b07f33457eb2_39 : Cases norm_b07f33457eb2_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　化橘红行业协会应当加强行业自律，开展行业诚信建设，引导化橘红生产经营者依法生产经营，开展技术成果评价、知识产权保护、品牌推介、职业培训与技能竞赛等活动，推动化橘红产业发展。 -/
def norm_b07f33457eb2_46 : Norm := ⟨"化橘红行业协会", "加强行业自律，开展行业诚信建设，引导化橘红生产经营者依法生产经营，开展技术成果评价、知识产权保护、品牌推介、职业培训与技能竞赛等活动，推动化橘红产业发展", .require⟩
theorem cases_b07f33457eb2_46 : Cases norm_b07f33457eb2_46 .aligned .opposed := obligation _ _

/- 《茂名市危险化学品道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176215a88274c34
-/
/- 原文节选　第九条　危险化学品道路运输相关行业协会应当依照法律、法规和协会章程的规定，为会员提供安全知识培训、技术咨询和指导服务，加强行业自律和行业管理，协助做好危险化学品道路运输事故应急处置工作。 -/
def norm_b4388f7cdf3e_9 : Norm := ⟨"危险化学品道路运输相关行业协会", "依照法律、法规和协会章程的规定，为会员提供安全知识培训、技术咨询和指导服务，加强行业自律和行业管理，协助做好危险化学品道路运输事故应急处置工作", .require⟩
theorem cases_b4388f7cdf3e_9 : Cases norm_b4388f7cdf3e_9 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市人民政府应当结合本地实际，组织建设专用车辆公共停车场，提供停车、清洗、物流等服务。 -/
def norm_b4388f7cdf3e_19 : Norm := ⟨"市人民政府", "结合本地实际，组织建设专用车辆公共停车场，提供停车、清洗、物流等服务", .require⟩
theorem cases_b4388f7cdf3e_19 : Cases norm_b4388f7cdf3e_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　危险化学品道路运输驾驶人员不得超速驾驶、疲劳驾驶。 -/
def norm_b4388f7cdf3e_22 : Norm := ⟨"危险化学品道路运输驾驶人员", "超速驾驶、疲劳驾驶", .forbid⟩
theorem cases_b4388f7cdf3e_22 : Cases norm_b4388f7cdf3e_22 .opposed .aligned := prohibition _ _

/- 原文节选　第二十三条　县级以上人民政府相关主管部门应当在化工产业园区设置专用车辆临时停放点。 -/
def norm_b4388f7cdf3e_23 : Norm := ⟨"县级以上人民政府相关主管部门", "在化工产业园区设置专用车辆临时停放点", .require⟩
theorem cases_b4388f7cdf3e_23 : Cases norm_b4388f7cdf3e_23 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　负有危险化学品道路运输安全监督管理职责的部门应当加强执法协作，共享执法信息，实施证据互认，根据需要开展联合执法。 -/
def norm_b4388f7cdf3e_34 : Norm := ⟨"负有危险化学品道路运输安全监督管理职责的部门", "加强执法协作，共享执法信息，实施证据互认，根据需要开展联合执法", .require⟩
theorem cases_b4388f7cdf3e_34 : Cases norm_b4388f7cdf3e_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　市人民政府相关主管部门应当充分利用茂名市危险化学品道路运输安全信息化管理平台对危险化学品道路运输进行监督管理，对平台监测发现的危险化学品道路运输违法行为及时核查、处理，并将核查处理结果向平台反馈。 -/
def norm_b4388f7cdf3e_35 : Norm := ⟨"市人民政府相关主管部门", "充分利用茂名市危险化学品道路运输安全信息化管理平台对危险化学品道路运输进行监督管理，对平台监测发现的危险化学品道路运输违法行为及时核查、处理，并将核查处理结果向平台反馈", .require⟩
theorem cases_b4388f7cdf3e_35 : Cases norm_b4388f7cdf3e_35 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　市人民政府应当建立危险化学品应急救援专家库，组织专家定期分析行业安全风险，指导危险化学品应急救援工作。 -/
def norm_b4388f7cdf3e_41 : Norm := ⟨"市人民政府", "建立危险化学品应急救援专家库，组织专家定期分析行业安全风险，指导危险化学品应急救援工作", .require⟩
theorem cases_b4388f7cdf3e_41 : Cases norm_b4388f7cdf3e_41 .aligned .opposed := obligation _ _

/- 《茂名市古荔枝树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b99abca1bd8
-/
/- 原文节选　第七条　古荔枝树所在地的村（居）民委员会应当将古荔枝树保护纳入村规民约、居民公约，在人民政府及其相关部门的指导下做好古荔枝树保护工作。 -/
def norm_d84363101a41_7 : Norm := ⟨"古荔枝树所在地的村（居）民委员会", "将古荔枝树保护纳入村规民约、居民公约，在人民政府及其相关部门的指导下做好古荔枝树保护工作", .require⟩
theorem cases_d84363101a41_7 : Cases norm_d84363101a41_7 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　古荔枝树主管部门应当每十年至少开展一次古荔枝树资源普查。 -/
def norm_d84363101a41_11 : Norm := ⟨"古荔枝树主管部门", "每十年至少开展一次古荔枝树资源普查", .require⟩
theorem cases_d84363101a41_11 : Cases norm_d84363101a41_11 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　古荔枝树主管部门应当按照“一树一档”要求，建立古荔枝树图文档案，具体载明古荔枝树资源的位置、特征、树龄、生长环境、养护责任单位或者个人（以下统称养护责任主体）和保护状况等信息。 -/
def norm_d84363101a41_15 : Norm := ⟨"古荔枝树主管部门", "按照“一树一档”要求，建立古荔枝树图文档案，具体载明古荔枝树资源的位置、特征、树龄、生长环境、养护责任单位或者个人（以下统称养护责任主体）和保护状况等信息", .require⟩
theorem cases_d84363101a41_15 : Cases norm_d84363101a41_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　古荔枝树主管部门应当为依法认定并公布的古荔枝树设置古树信息牌，标明古荔枝树的中文名称、学名、科属、树龄、保护级别和养护责任主体等内容，并设置电子信息码。 -/
def norm_d84363101a41_16 : Norm := ⟨"古荔枝树主管部门", "为依法认定并公布的古荔枝树设置古树信息牌，标明古荔枝树的中文名称、学名、科属、树龄、保护级别和养护责任主体等内容，并设置电子信息码", .require⟩
theorem cases_d84363101a41_16 : Cases norm_d84363101a41_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　古荔枝树主管部门应当向古荔枝树日常养护责任主体提供必要的养护知识培训和技术指导，提高日常养护能力和水平。 -/
def norm_d84363101a41_18 : Norm := ⟨"古荔枝树主管部门", "向古荔枝树日常养护责任主体提供必要的养护知识培训和技术指导，提高日常养护能力和水平", .require⟩
theorem cases_d84363101a41_18 : Cases norm_d84363101a41_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　古荔枝树群所在地的村民委员会应当加强对古荔枝树群的统一管理，推动相关养护责任主体履行日常养护责任。 -/
def norm_d84363101a41_19 : Norm := ⟨"古荔枝树群所在地的村民委员会", "加强对古荔枝树群的统一管理，推动相关养护责任主体履行日常养护责任", .require⟩
theorem cases_d84363101a41_19 : Cases norm_d84363101a41_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　古荔枝树主管部门应当根据古荔枝树的保护级别确定专业养护频次，定期组织专业技术人员对古荔枝树进行专业养护。 -/
def norm_d84363101a41_20 : Norm := ⟨"古荔枝树主管部门", "根据古荔枝树的保护级别确定专业养护频次，定期组织专业技术人员对古荔枝树进行专业养护", .require⟩
theorem cases_d84363101a41_20 : Cases norm_d84363101a41_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　古荔枝树主管部门应当会同有关部门加强对古荔枝树生长环境的大气、水、土壤等状况进行监测，出现异常情况及时采取措施消除危害，保障古荔枝树良好的生长环境。 -/
def norm_d84363101a41_23 : Norm := ⟨"古荔枝树主管部门", "会同有关部门加强对古荔枝树生长环境的大气、水、土壤等状况进行监测，出现异常情况及时采取措施消除危害，保障古荔枝树良好的生长环境", .require⟩
theorem cases_d84363101a41_23 : Cases norm_d84363101a41_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　古荔枝树主管部门应当对古荔枝树设置保护标志，根据实际情况设置保护栏、支撑、排水和避雷等保护设施，对古荔枝树群和实行特别保护的古荔枝树设置视频监控保护设施。 -/
def norm_d84363101a41_25 : Norm := ⟨"古荔枝树主管部门", "对古荔枝树设置保护标志，根据实际情况设置保护栏、支撑、排水和避雷等保护设施，对古荔枝树群和实行特别保护的古荔枝树设置视频监控保护设施", .require⟩
theorem cases_d84363101a41_25 : Cases norm_d84363101a41_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　古荔枝树主管部门应当根据古荔枝树的保护级别，制定预防重大灾害损害应急预案。 -/
def norm_d84363101a41_31 : Norm := ⟨"古荔枝树主管部门", "根据古荔枝树的保护级别，制定预防重大灾害损害应急预案", .require⟩
theorem cases_d84363101a41_31 : Cases norm_d84363101a41_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　文化广电旅游体育主管部门应当根据古荔枝树和古荔枝树群资源的分布特点，推动打造以荔枝为主题的旅游路线、风景区、特色小镇，利用本地民间习俗、传统节庆、传统技艺、民间传说和民俗歌舞等展示和传承茂名荔枝历史文化。 -/
def norm_d84363101a41_36 : Norm := ⟨"文化广电旅游体育主管部门", "根据古荔枝树和古荔枝树群资源的分布特点，推动打造以荔枝为主题的旅游路线、风景区、特色小镇，利用本地民间习俗、传统节庆、传统技艺、民间传说和民俗歌舞等展示和传承茂名荔枝历史文化", .require⟩
theorem cases_d84363101a41_36 : Cases norm_d84363101a41_36 .aligned .opposed := obligation _ _

/- 《茂名市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b92f59469cd
-/
/- 原文节选　第七条　村（居）民委员会应当负责相关责任区域的市容和环境卫生工作，协助镇人民政府、街道办事处开展市容和环境卫生管理工作，组织村（居）民制定维护市容和环境卫生的乡规民约，动员村（居）民积极参加市容和环境卫生维护工作。 -/
def norm_7b314c82ae9d_7 : Norm := ⟨"村（居）民委员会", "负责相关责任区域的市容和环境卫生工作，协助镇人民政府、街道办事处开展市容和环境卫生管理工作，组织村（居）民制定维护市容和环境卫生的乡规民约，动员村（居）民积极参加市容和环境卫生维护工作", .require⟩
theorem cases_7b314c82ae9d_7 : Cases norm_7b314c82ae9d_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　各级人民政府应当加强市容和环境卫生法律法规、科学知识的宣传教育，增强公民维护市容和环境卫生的意识，推动公民养成良好的卫生习惯。 -/
def norm_7b314c82ae9d_10 : Norm := ⟨"各级人民政府", "加强市容和环境卫生法律法规、科学知识的宣传教育，增强公民维护市容和环境卫生的意识，推动公民养成良好的卫生习惯", .require⟩
theorem cases_7b314c82ae9d_10 : Cases norm_7b314c82ae9d_10 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　区（县级市）市容和环境卫生主管部门应当建立和完善市容和环境卫生责任区的监督检查制度，加强监督管理和指导责任人履行义务。 -/
def norm_7b314c82ae9d_16 : Norm := ⟨"区（县级市）市容和环境卫生主管部门", "建立和完善市容和环境卫生责任区的监督检查制度，加强监督管理和指导责任人履行义务", .require⟩
theorem cases_7b314c82ae9d_16 : Cases norm_7b314c82ae9d_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　任何单位和个人不得擅自在街道两侧和公共场地堆放物料、搭建建（构）筑物或者其他设施。 -/
def norm_7b314c82ae9d_21 : Norm := ⟨"任何单位和个人", "擅自在街道两侧和公共场地堆放物料、搭建建（构）筑物或者其他设施", .forbid⟩
theorem cases_7b314c82ae9d_21 : Cases norm_7b314c82ae9d_21 .opposed .aligned := prohibition _ _

/- 原文节选　第三十一条　市人民政府应当制定城市容貌标准，对在城市主干道两侧和临街的经营场所进行规范，加强容貌建设和管理。 -/
def norm_7b314c82ae9d_31 : Norm := ⟨"市人民政府", "制定城市容貌标准，对在城市主干道两侧和临街的经营场所进行规范，加强容貌建设和管理", .require⟩
theorem cases_7b314c82ae9d_31 : Cases norm_7b314c82ae9d_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　任何单位和个人不得擅自占用城市道路及道路两侧建筑物退让道路红线之间的区域、人行天桥、地下通道、公园、广场等公共场所从事摆摊设点、兜售物品等临时经营活动。 -/
def norm_7b314c82ae9d_34 : Norm := ⟨"任何单位和个人", "擅自占用城市道路及道路两侧建筑物退让道路红线之间的区域、人行天桥、地下通道、公园、广场等公共场所从事摆摊设点、兜售物品等临时经营活动", .forbid⟩
theorem cases_7b314c82ae9d_34 : Cases norm_7b314c82ae9d_34 .opposed .aligned := prohibition _ _

/- 原文节选　第三十六条　市政设施管理人应当定期检查城市道路上设置的各种市政设施，保持其整洁、完好。 -/
def norm_7b314c82ae9d_36 : Norm := ⟨"市政设施管理人", "定期检查城市道路上设置的各种市政设施，保持其整洁、完好", .require⟩
theorem cases_7b314c82ae9d_36 : Cases norm_7b314c82ae9d_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　市容和环境卫生主管部门应当会同发展和改革、自然资源、住房和城乡建设等部门，根据国民经济和社会发展规划、国土空间规划要求，编制城市环境卫生设施专项规划，报本级人民政府批准后公布实施。 -/
def norm_7b314c82ae9d_39 : Norm := ⟨"市容和环境卫生主管部门", "会同发展和改革、自然资源、住房和城乡建设等部门，根据国民经济和社会发展规划、国土空间规划要求，编制城市环境卫生设施专项规划，报本级人民政府批准后公布实施", .require⟩
theorem cases_7b314c82ae9d_39 : Cases norm_7b314c82ae9d_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　区（县级市）市容和环境卫生主管部门应当根据国家和省有关标准，制定道路清扫、保洁以及生活垃圾的收集、运输和处置等环境卫生作业规范，并实施监督管理。 -/
def norm_7b314c82ae9d_42 : Norm := ⟨"区（县级市）市容和环境卫生主管部门", "根据国家和省有关标准，制定道路清扫、保洁以及生活垃圾的收集、运输和处置等环境卫生作业规范，并实施监督管理", .require⟩
theorem cases_7b314c82ae9d_42 : Cases norm_7b314c82ae9d_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　区（县级市）市容和环境卫生主管部门应当按照环境卫生作业规范，组织清扫城市街道，除雨天外，城市主要街道要洒水除尘。 -/
def norm_7b314c82ae9d_43 : Norm := ⟨"区（县级市）市容和环境卫生主管部门", "按照环境卫生作业规范，组织清扫城市街道，除雨天外，城市主要街道要洒水除尘", .require⟩
theorem cases_7b314c82ae9d_43 : Cases norm_7b314c82ae9d_43 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　废品收购单位应当保持作业场所整洁，采取围挡、遮盖等措施，有效防止收购的废弃物散落。 -/
def norm_7b314c82ae9d_52 : Norm := ⟨"废品收购单位", "保持作业场所整洁，采取围挡、遮盖等措施，有效防止收购的废弃物散落", .require⟩
theorem cases_7b314c82ae9d_52 : Cases norm_7b314c82ae9d_52 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　区（县级市）人民政府应当建设污泥粪便处理设施，集中对辖区产生的污泥、粪便进行无害化处理。 -/
def norm_7b314c82ae9d_55 : Norm := ⟨"区（县级市）人民政府", "建设污泥粪便处理设施，集中对辖区产生的污泥、粪便进行无害化处理", .require⟩
theorem cases_7b314c82ae9d_55 : Cases norm_7b314c82ae9d_55 .aligned .opposed := obligation _ _

/- 《茂名市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20ba81cc46f08
-/
/- 原文节选　第六条　市精神文明建设委员会应当加强茂名好心文化的研究，推动“好心茂名”文化品牌建设，展现茂名精神文明风貌。 -/
def norm_210403cce665_6 : Norm := ⟨"市精神文明建设委员会", "加强茂名好心文化的研究，推动“好心茂名”文化品牌建设，展现茂名精神文明风貌", .require⟩
theorem cases_210403cce665_6 : Cases norm_210403cce665_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　公民应当爱国守法、明礼诚信、团结友善、敬业奉献，维护社会公德、恪守职业道德、培育家庭美德、提升个人品德，积极传承和弘扬茂名好心文化。 -/
def norm_210403cce665_7 : Norm := ⟨"公民", "爱国守法、明礼诚信、团结友善、敬业奉献，维护社会公德、恪守职业道德、培育家庭美德、提升个人品德，积极传承和弘扬茂名好心文化", .require⟩
theorem cases_210403cce665_7 : Cases norm_210403cce665_7 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　窗口服务行业和单位应当制定优质服务标准和文明行为规范，将文明行为规范纳入职业规范要求和岗位培训内容，倡导微笑服务。 -/
def norm_210403cce665_16 : Norm := ⟨"窗口服务行业和单位", "制定优质服务标准和文明行为规范，将文明行为规范纳入职业规范要求和岗位培训内容，倡导微笑服务", .require⟩
theorem cases_210403cce665_16 : Cases norm_210403cce665_16 .aligned .opposed := obligation _ _

/- 《茂名市新业态经营场所消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01990833e4282606
-/
/- 原文节选　第六条　本市各级人民政府及有关部门应当结合新业态经营场所特点，利用消防科普基地、消防体验馆和消防主题公园等开展消防安全宣传教育，加大典型火灾案例警示教育，增强新业态经营场所经营者和社会公众的消防安全意识。 -/
def norm_070dc95d1ae0_6 : Norm := ⟨"本市各级人民政府及有关部门", "结合新业态经营场所特点，利用消防科普基地、消防体验馆和消防主题公园等开展消防安全宣传教育，加大典型火灾案例警示教育，增强新业态经营场所经营者和社会公众的消防安全意识", .require⟩
theorem cases_070dc95d1ae0_6 : Cases norm_070dc95d1ae0_6 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　消防救援机构应当加强对行业主管部门的消防安全业务指导和业务培训，并对新业态经营场所遵守消防法律、法规的情况依法进行监督检查。 -/
def norm_070dc95d1ae0_18 : Norm := ⟨"消防救援机构", "加强对行业主管部门的消防安全业务指导和业务培训，并对新业态经营场所遵守消防法律、法规的情况依法进行监督检查", .require⟩
theorem cases_070dc95d1ae0_18 : Cases norm_070dc95d1ae0_18 .aligned .opposed := obligation _ _

/- 《茂名市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff13dd03d8c
-/
/- 原文节选　第十一条　各级人民政府应当依据上层级国土空间规划，综合考虑村庄建设用地实际，合理确定村庄建设用地规模，保障村庄基础设施、公共设施的建设和产业发展需要。 -/
def norm_666a5303770d_11 : Norm := ⟨"各级人民政府", "依据上层级国土空间规划，综合考虑村庄建设用地实际，合理确定村庄建设用地规模，保障村庄基础设施、公共设施的建设和产业发展需要", .require⟩
theorem cases_666a5303770d_11 : Cases norm_666a5303770d_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　镇人民政府应当建立村庄规划建设管理协调机制，定期召开有关机构负责人、专家、公众参加的协调会议，统筹协调村庄规划编制和调整、村庄规划实施、农房管控以及村庄风貌提升等事项，研究宜居宜业和美乡村建设工作。 -/
def norm_666a5303770d_20 : Norm := ⟨"镇人民政府", "建立村庄规划建设管理协调机制，定期召开有关机构负责人、专家、公众参加的协调会议，统筹协调村庄规划编制和调整、村庄规划实施、农房管控以及村庄风貌提升等事项，研究宜居宜业和美乡村建设工作", .require⟩
theorem cases_666a5303770d_20 : Cases norm_666a5303770d_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市人民政府应当建立村庄规划督察员制度，对村庄规划的编制、审批、实施和修改情况进行督察。 -/
def norm_666a5303770d_22 : Norm := ⟨"市人民政府", "建立村庄规划督察员制度，对村庄规划的编制、审批、实施和修改情况进行督察", .require⟩
theorem cases_666a5303770d_22 : Cases norm_666a5303770d_22 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　镇人民政府应当收集村庄建设信息，根据村庄实际实行分类管理，预防和减少村庄规划建设违法行为，村民委员会予以协助。 -/
def norm_666a5303770d_31 : Norm := ⟨"镇人民政府", "收集村庄建设信息，根据村庄实际实行分类管理，预防和减少村庄规划建设违法行为，村民委员会予以协助", .require⟩
theorem cases_666a5303770d_31 : Cases norm_666a5303770d_31 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　镇人民政府应当公开宅基地和建房审批权限和办理流程，实行宅基地用地和建房审批手续集中办理。 -/
def norm_666a5303770d_40 : Norm := ⟨"镇人民政府", "公开宅基地和建房审批权限和办理流程，实行宅基地用地和建房审批手续集中办理", .require⟩
theorem cases_666a5303770d_40 : Cases norm_666a5303770d_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　区（县级市）人民政府应当按照国家规定安排建设用地指标，合理保障本行政区域农村村民宅基地需求。 -/
def norm_666a5303770d_43 : Norm := ⟨"区（县级市）人民政府", "按照国家规定安排建设用地指标，合理保障本行政区域农村村民宅基地需求", .require⟩
theorem cases_666a5303770d_43 : Cases norm_666a5303770d_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　镇人民政府应当在村民建设住宅开工前组织进行地类检测、定界和验线，在竣工后进行规划核实，并加强建造过程中的监督检查。 -/
def norm_666a5303770d_48 : Norm := ⟨"镇人民政府", "在村民建设住宅开工前组织进行地类检测、定界和验线，在竣工后进行规划核实，并加强建造过程中的监督检查", .require⟩
theorem cases_666a5303770d_48 : Cases norm_666a5303770d_48 .aligned .opposed := obligation _ _

/- 《茂名市森林防火联防条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20ba234b11c42
-/
/- 原文节选　第八条　各级人民政府及有关部门应当经常性开展森林防火联防的宣传活动，普及相关法律法规，提高全民的防火联防意识。 -/
def norm_5b644322a57e_8 : Norm := ⟨"各级人民政府及有关部门", "经常性开展森林防火联防的宣传活动，普及相关法律法规，提高全民的防火联防意识", .require⟩
theorem cases_5b644322a57e_8 : Cases norm_5b644322a57e_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　各级人民政府应当建立森林防火联防预警通讯系统，充分运用高空视频监控、无人机等现代科学技术手段建立完善火险预警、火情监测、通讯通报和防灭火联动等机制。 -/
def norm_5b644322a57e_10 : Norm := ⟨"各级人民政府", "建立森林防火联防预警通讯系统，充分运用高空视频监控、无人机等现代科学技术手段建立完善火险预警、火情监测、通讯通报和防灭火联动等机制", .require⟩
theorem cases_5b644322a57e_10 : Cases norm_5b644322a57e_10 .aligned .opposed := obligation _ _

/- 《茂名市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bda59f7946ef8
-/
/- 原文节选　第七条　气象灾害防御有关行业协会应当建立健全气象行业经营自律规范和职业道德准则，加强行业自律，规范行业行为，开展气象防灾减灾培训，推动行业诚信建设，提高行业技术能力和服务水平，配合有关部门做好气象灾害防御工作。 -/
def norm_ed55f0012df8_7 : Norm := ⟨"气象灾害防御有关行业协会", "建立健全气象行业经营自律规范和职业道德准则，加强行业自律，规范行业行为，开展气象防灾减灾培训，推动行业诚信建设，提高行业技术能力和服务水平，配合有关部门做好气象灾害防御工作", .require⟩
theorem cases_ed55f0012df8_7 : Cases norm_ed55f0012df8_7 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　各级人民政府应当加强气象灾害抢险救援器材、装备、物资的配置配备，提高区域物资装备保障能力。 -/
def norm_ed55f0012df8_19 : Norm := ⟨"各级人民政府", "加强气象灾害抢险救援器材、装备、物资的配置配备，提高区域物资装备保障能力", .require⟩
theorem cases_ed55f0012df8_19 : Cases norm_ed55f0012df8_19 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　市气象主管机构应当加强本行政区域内气象信息服务质量监管，建立气象信息服务质量监管机制，并将监管信息及时报送省气象主管机构。 -/
def norm_ed55f0012df8_30 : Norm := ⟨"市气象主管机构", "加强本行政区域内气象信息服务质量监管，建立气象信息服务质量监管机制，并将监管信息及时报送省气象主管机构", .require⟩
theorem cases_ed55f0012df8_30 : Cases norm_ed55f0012df8_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　单位和个人应当主动了解气象灾害信息，在气象灾害橙色、红色预警信号生效期间合理安排出行计划，避免前往气象灾害危险区，储备必要的饮用水、食品、药品和照明用具等生活用品，必要时采取相应的自救互救措施。 -/
def norm_ed55f0012df8_34 : Norm := ⟨"单位和个人", "主动了解气象灾害信息，在气象灾害橙色、红色预警信号生效期间合理安排出行计划，避免前往气象灾害危险区，储备必要的饮用水、食品、药品和照明用具等生活用品，必要时采取相应的自救互救措施", .require⟩
theorem cases_ed55f0012df8_34 : Cases norm_ed55f0012df8_34 .aligned .opposed := obligation _ _

/- 《茂名市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20bad23de6f30
-/
/- 原文节选　第十三条　烟花爆竹批发企业应当建立烟花爆竹买卖合同管理制度和流向登记制度，健全买卖合同档案和流向登记档案，如实记录存放、销售烟花爆竹的产品名称、规格、数量、保质期、货源、销售时间、购买单位等信息，并出具、保存相关凭证。 -/
def norm_e8afcb552413_13 : Norm := ⟨"烟花爆竹批发企业", "建立烟花爆竹买卖合同管理制度和流向登记制度，健全买卖合同档案和流向登记档案，如实记录存放、销售烟花爆竹的产品名称、规格、数量、保质期、货源、销售时间、购买单位等信息，并出具、保存相关凭证", .require⟩
theorem cases_e8afcb552413_13 : Cases norm_e8afcb552413_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　烟花爆竹批发企业应当向零售经营者及零售经营场所配送烟花爆竹。 -/
def norm_e8afcb552413_14 : Norm := ⟨"烟花爆竹批发企业", "向零售经营者及零售经营场所配送烟花爆竹", .require⟩
theorem cases_e8afcb552413_14 : Cases norm_e8afcb552413_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　单位和个人应当从具有《烟花爆竹经营（零售）许可证》的零售点购买符合规定规格要求的烟花爆竹。 -/
def norm_e8afcb552413_24 : Norm := ⟨"单位和个人", "从具有《烟花爆竹经营（零售）许可证》的零售点购买符合规定规格要求的烟花爆竹", .require⟩
theorem cases_e8afcb552413_24 : Cases norm_e8afcb552413_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　公安部门等行政执法部门应当加大石油化工等重点防火企业周边执法巡查力度，及时依法查处违法燃放烟花爆竹行为。 -/
def norm_e8afcb552413_29 : Norm := ⟨"公安部门等行政执法部门", "加大石油化工等重点防火企业周边执法巡查力度，及时依法查处违法燃放烟花爆竹行为", .require⟩
theorem cases_e8afcb552413_29 : Cases norm_e8afcb552413_29 .aligned .opposed := obligation _ _

/- 《茂名市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20ba59f5a6ef3
-/
/- 原文节选　第二十条　区（县级市）人民政府应当合理设置废弃沙发、衣柜、床等大件垃圾收集点，并公布投放时间、地点、联系人及联系方式，为大件垃圾投放提供便利。 -/
def norm_c7d9b1925f80_20 : Norm := ⟨"区（县级市）人民政府", "合理设置废弃沙发、衣柜、床等大件垃圾收集点，并公布投放时间、地点、联系人及联系方式，为大件垃圾投放提供便利", .require⟩
theorem cases_c7d9b1925f80_20 : Cases norm_c7d9b1925f80_20 .aligned .opposed := obligation _ _

/- 《茂名市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b96452f1ba2
-/
/- 原文节选　第六条　村（居）民委员会应当配合镇人民政府、街道办事处做好畜禽养殖污染防治的宣传、引导工作，组织制定和实施有关养殖污染防治的村规民约、居民公约。 -/
def norm_4f70fd66c3ac_6 : Norm := ⟨"村（居）民委员会", "配合镇人民政府、街道办事处做好畜禽养殖污染防治的宣传、引导工作，组织制定和实施有关养殖污染防治的村规民约、居民公约", .require⟩
theorem cases_4f70fd66c3ac_6 : Cases norm_4f70fd66c3ac_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　畜禽养殖协会应当加强行业自律和诚信建设，为协会成员提供畜禽养殖污染防治的信息、技术、培训等服务。 -/
def norm_4f70fd66c3ac_8 : Norm := ⟨"畜禽养殖协会", "加强行业自律和诚信建设，为协会成员提供畜禽养殖污染防治的信息、技术、培训等服务", .require⟩
theorem cases_4f70fd66c3ac_8 : Cases norm_4f70fd66c3ac_8 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　区（县级市）人民政府应当推进建设畜禽养殖产业园区，引导专业养殖户、散养户进入园区集中养殖，提高畜禽养殖废弃物资源化利用和无害化处理水平。 -/
def norm_4f70fd66c3ac_18 : Norm := ⟨"区（县级市）人民政府", "推进建设畜禽养殖产业园区，引导专业养殖户、散养户进入园区集中养殖，提高畜禽养殖废弃物资源化利用和无害化处理水平", .require⟩
theorem cases_4f70fd66c3ac_18 : Cases norm_4f70fd66c3ac_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　区（县级市）人民政府应当加强畜禽养殖废弃物还田利用的技术指导，支持采取种植和养殖相结合的方式消纳利用畜禽养殖废弃物，配套建设输送管网和水肥一体化设施。 -/
def norm_4f70fd66c3ac_26 : Norm := ⟨"区（县级市）人民政府", "加强畜禽养殖废弃物还田利用的技术指导，支持采取种植和养殖相结合的方式消纳利用畜禽养殖废弃物，配套建设输送管网和水肥一体化设施", .require⟩
theorem cases_4f70fd66c3ac_26 : Cases norm_4f70fd66c3ac_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　农业农村主管部门应当加强对本行政区域内饲料、饲料添加剂生产、经营和使用的监督管理，按照国家和地方有关标准严格控制饲料、饲料添加剂中重金属元素和抗生素的含量，指导畜禽养殖者规范使用饲料和饲料添加剂，防止重金属污染环境。 -/
def norm_4f70fd66c3ac_30 : Norm := ⟨"农业农村主管部门", "加强对本行政区域内饲料、饲料添加剂生产、经营和使用的监督管理，按照国家和地方有关标准严格控制饲料、饲料添加剂中重金属元素和抗生素的含量，指导畜禽养殖者规范使用饲料和饲料添加剂，防止重金属污染环境", .require⟩
theorem cases_4f70fd66c3ac_30 : Cases norm_4f70fd66c3ac_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　生态环境主管部门应当建立和完善畜禽养殖场、畜禽养殖产业园区的信用档案，记录生态环境违法信息。 -/
def norm_4f70fd66c3ac_36 : Norm := ⟨"生态环境主管部门", "建立和完善畜禽养殖场、畜禽养殖产业园区的信用档案，记录生态环境违法信息", .require⟩
theorem cases_4f70fd66c3ac_36 : Cases norm_4f70fd66c3ac_36 .aligned .opposed := obligation _ _

/- 《茂名市露天矿生态公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b9f6e766ebb
-/
/- 原文节选　第五条　市人民政府应当加强对生态公园保护和管理工作的领导，将生态公园保护和管理所需经费列入本级财政预算。 -/
def norm_1bec510dfbeb_5 : Norm := ⟨"市人民政府", "加强对生态公园保护和管理工作的领导，将生态公园保护和管理所需经费列入本级财政预算", .require⟩
theorem cases_1bec510dfbeb_5 : Cases norm_1bec510dfbeb_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市人民政府应当根据国家有关规定和本市国土空间规划，组织茂南区人民政府和市相关部门编制生态公园专项规划。 -/
def norm_1bec510dfbeb_8 : Norm := ⟨"市人民政府", "根据国家有关规定和本市国土空间规划，组织茂南区人民政府和市相关部门编制生态公园专项规划", .require⟩
theorem cases_1bec510dfbeb_8 : Cases norm_1bec510dfbeb_8 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　茂南区人民政府应当根据生态公园景观结构、景区布局、游览路线，加强景点和旅游配套设施建设，确定游客总容量和各旅游路线的游客容量。 -/
def norm_1bec510dfbeb_15 : Norm := ⟨"茂南区人民政府", "根据生态公园景观结构、景区布局、游览路线，加强景点和旅游配套设施建设，确定游客总容量和各旅游路线的游客容量", .require⟩
theorem cases_1bec510dfbeb_15 : Cases norm_1bec510dfbeb_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　茂南区人民政府应当确定生态公园游乐设施总量，科学合理地布局游乐设施，划定游泳、划船、野炊、烧烤、露营等区域，并在显著位置公告。 -/
def norm_1bec510dfbeb_16 : Norm := ⟨"茂南区人民政府", "确定生态公园游乐设施总量，科学合理地布局游乐设施，划定游泳、划船、野炊、烧烤、露营等区域，并在显著位置公告", .require⟩
theorem cases_1bec510dfbeb_16 : Cases norm_1bec510dfbeb_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　茂南区人民政府应当加强生态公园数据库、监测系统、网络系统的建设，实时采集重点区域地质与游览安全监测数据，建立矿业遗迹展示、科学普及教育与安全游览服务平台。 -/
def norm_1bec510dfbeb_17 : Norm := ⟨"茂南区人民政府", "加强生态公园数据库、监测系统、网络系统的建设，实时采集重点区域地质与游览安全监测数据，建立矿业遗迹展示、科学普及教育与安全游览服务平台", .require⟩
theorem cases_1bec510dfbeb_17 : Cases norm_1bec510dfbeb_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　茂南区人民政府应当加强对交通设施建设的统筹，确定生态公园各级道路的红线、标高等指标以及生态公园车流总量，限制进入的车辆类型，合理设置限制性消防专用道并向社会公布，保障生态公园和毗邻村庄消防抢险救灾的需要。 -/
def norm_1bec510dfbeb_18 : Norm := ⟨"茂南区人民政府", "加强对交通设施建设的统筹，确定生态公园各级道路的红线、标高等指标以及生态公园车流总量，限制进入的车辆类型，合理设置限制性消防专用道并向社会公布，保障生态公园和毗邻村庄消防抢险救灾的需要", .require⟩
theorem cases_1bec510dfbeb_18 : Cases norm_1bec510dfbeb_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　生态公园管理机构应当加强公共配套设施和市政环境卫生设施建设，科学设置公共休憩座椅、母婴室、分类垃圾容器和公共厕所。 -/
def norm_1bec510dfbeb_19 : Norm := ⟨"生态公园管理机构", "加强公共配套设施和市政环境卫生设施建设，科学设置公共休憩座椅、母婴室、分类垃圾容器和公共厕所", .require⟩
theorem cases_1bec510dfbeb_19 : Cases norm_1bec510dfbeb_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　自然资源主管部门应当加强生态公园矿产资源保护工作，制定保护计划，采取有效保护措施。 -/
def norm_1bec510dfbeb_22 : Norm := ⟨"自然资源主管部门", "加强生态公园矿产资源保护工作，制定保护计划，采取有效保护措施", .require⟩
theorem cases_1bec510dfbeb_22 : Cases norm_1bec510dfbeb_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　自然资源主管部门应当通过崩塌治理、边坡平整、植被恢复等措施，开展边坡环境整治，改善生态公园地质环境。 -/
def norm_1bec510dfbeb_23 : Norm := ⟨"自然资源主管部门", "通过崩塌治理、边坡平整、植被恢复等措施，开展边坡环境整治，改善生态公园地质环境", .require⟩
theorem cases_1bec510dfbeb_23 : Cases norm_1bec510dfbeb_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　茂南区人民政府应当完善雨污分流管网建设，实施雨污分流。 -/
def norm_1bec510dfbeb_25 : Norm := ⟨"茂南区人民政府", "完善雨污分流管网建设，实施雨污分流", .require⟩
theorem cases_1bec510dfbeb_25 : Cases norm_1bec510dfbeb_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　农业农村主管部门应当组织依法合理投放鱼苗，保持生态公园好心湖鱼类生物多样性，改善水环境质量。 -/
def norm_1bec510dfbeb_27 : Norm := ⟨"农业农村主管部门", "组织依法合理投放鱼苗，保持生态公园好心湖鱼类生物多样性，改善水环境质量", .require⟩
theorem cases_1bec510dfbeb_27 : Cases norm_1bec510dfbeb_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　林业主管部门应当根据生态公园土壤的属性，科学选种适宜生长和有利于水土涵养的植被，改善生态环境。 -/
def norm_1bec510dfbeb_28 : Norm := ⟨"林业主管部门", "根据生态公园土壤的属性，科学选种适宜生长和有利于水土涵养的植被，改善生态环境", .require⟩
theorem cases_1bec510dfbeb_28 : Cases norm_1bec510dfbeb_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　自然资源主管部门应当加强生态公园地质遗迹的保护工作。 -/
def norm_1bec510dfbeb_30 : Norm := ⟨"自然资源主管部门", "加强生态公园地质遗迹的保护工作", .require⟩
theorem cases_1bec510dfbeb_30 : Cases norm_1bec510dfbeb_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　自然资源主管部门应当开展地质环境监测工作，会同有关部门加强对生态公园地质灾害、地质遗迹以及可能引发地质灾害的施工现场实施动态监测，并及时公布监测结果。 -/
def norm_1bec510dfbeb_34 : Norm := ⟨"自然资源主管部门", "开展地质环境监测工作，会同有关部门加强对生态公园地质灾害、地质遗迹以及可能引发地质灾害的施工现场实施动态监测，并及时公布监测结果", .require⟩
theorem cases_1bec510dfbeb_34 : Cases norm_1bec510dfbeb_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　生态公园管理机构应当建立健全生态公园安全保障制度，合理设置安全警示标志，并配备救生艇、救生圈等设施。 -/
def norm_1bec510dfbeb_35 : Norm := ⟨"生态公园管理机构", "建立健全生态公园安全保障制度，合理设置安全警示标志，并配备救生艇、救生圈等设施", .require⟩
theorem cases_1bec510dfbeb_35 : Cases norm_1bec510dfbeb_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　公安机关和输油管道企业应当共同制定输油管道安全防护的管理制度和应急预案，定期检查、演练。 -/
def norm_1bec510dfbeb_36 : Norm := ⟨"公安机关和输油管道企业", "共同制定输油管道安全防护的管理制度和应急预案，定期检查、演练", .require⟩
theorem cases_1bec510dfbeb_36 : Cases norm_1bec510dfbeb_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　生态公园管理机构应当制定应急预案，发生事故或其它突发性事件，造成或者可能造成地貌景观、生态资源破坏、人员伤亡的，应立即启动应急预案，采取措施处理，并及时向茂南区人民政府报告。 -/
def norm_1bec510dfbeb_37 : Norm := ⟨"生态公园管理机构", "制定应急预案，发生事故或其它突发性事件，造成或者可能造成地貌景观、生态资源破坏、人员伤亡的，应立即启动应急预案，采取措施处理，并及时向茂南区人民政府报告", .require⟩
theorem cases_1bec510dfbeb_37 : Cases norm_1bec510dfbeb_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　生态公园管理机构应当督促生态公园游乐设施项目的经营者在游乐设施的显著位置设置警示标志，指定专人负责安全管理，并定期对游乐设施进行检查和维修。 -/
def norm_1bec510dfbeb_39 : Norm := ⟨"生态公园管理机构", "督促生态公园游乐设施项目的经营者在游乐设施的显著位置设置警示标志，指定专人负责安全管理，并定期对游乐设施进行检查和维修", .require⟩
theorem cases_1bec510dfbeb_39 : Cases norm_1bec510dfbeb_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　生态公园管理机构应当建立和完善交通管理制度。 -/
def norm_1bec510dfbeb_41 : Norm := ⟨"生态公园管理机构", "建立和完善交通管理制度", .require⟩
theorem cases_1bec510dfbeb_41 : Cases norm_1bec510dfbeb_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　生态公园管理机构应当根据最大游客容量和各旅游线路的游客容量，制定旅游旺季疏导游客的具体方案，避免超量接待游客。 -/
def norm_1bec510dfbeb_42 : Norm := ⟨"生态公园管理机构", "根据最大游客容量和各旅游线路的游客容量，制定旅游旺季疏导游客的具体方案，避免超量接待游客", .require⟩
theorem cases_1bec510dfbeb_42 : Cases norm_1bec510dfbeb_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　生态公园管理机构应当加强巡查，制定管理制度，做好生态公园公共配套设施和市政环境卫生设施的保养和维护。 -/
def norm_1bec510dfbeb_43 : Norm := ⟨"生态公园管理机构", "加强巡查，制定管理制度，做好生态公园公共配套设施和市政环境卫生设施的保养和维护", .require⟩
theorem cases_1bec510dfbeb_43 : Cases norm_1bec510dfbeb_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　生态公园管理机构应当合理设置商业经营网点，规范生态公园的商业活动。 -/
def norm_1bec510dfbeb_44 : Norm := ⟨"生态公园管理机构", "合理设置商业经营网点，规范生态公园的商业活动", .require⟩
theorem cases_1bec510dfbeb_44 : Cases norm_1bec510dfbeb_44 .aligned .opposed := obligation _ _

/- 《茂名市高州水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b8e5a151b28
-/
/- 原文节选　第十二条　高州市人民政府应当在饮用水水源一级保护区、二级保护区、准保护区和集雨区域保护区的边界设立明确的界碑、界桩和明显的警示标志。 -/
def norm_a7ad57ee3bcb_12 : Norm := ⟨"高州市人民政府", "在饮用水水源一级保护区、二级保护区、准保护区和集雨区域保护区的边界设立明确的界碑、界桩和明显的警示标志", .require⟩
theorem cases_a7ad57ee3bcb_12 : Cases norm_a7ad57ee3bcb_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　高州市人民政府应当依法划定畜禽禁养区域和限养区域，并向社会公布。 -/
def norm_a7ad57ee3bcb_20 : Norm := ⟨"高州市人民政府", "依法划定畜禽禁养区域和限养区域，并向社会公布", .require⟩
theorem cases_a7ad57ee3bcb_20 : Cases norm_a7ad57ee3bcb_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　生态环境主管部门和水库保护区所在镇人民政府应当对水库保护区进行巡查。 -/
def norm_a7ad57ee3bcb_27 : Norm := ⟨"生态环境主管部门和水库保护区所在镇人民政府", "对水库保护区进行巡查", .require⟩
theorem cases_a7ad57ee3bcb_27 : Cases norm_a7ad57ee3bcb_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　生态环境主管部门应当定期检测水库和入库河流水质状况，科学布局水质监测点，建立监测预警预测系统，及时查处水库保护区水污染事件。 -/
def norm_a7ad57ee3bcb_29 : Norm := ⟨"生态环境主管部门", "定期检测水库和入库河流水质状况，科学布局水质监测点，建立监测预警预测系统，及时查处水库保护区水污染事件", .require⟩
theorem cases_a7ad57ee3bcb_29 : Cases norm_a7ad57ee3bcb_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　市人民政府应当建立水库水质保护综合管理信息平台。 -/
def norm_a7ad57ee3bcb_32 : Norm := ⟨"市人民政府", "建立水库水质保护综合管理信息平台", .require⟩
theorem cases_a7ad57ee3bcb_32 : Cases norm_a7ad57ee3bcb_32 .aligned .opposed := obligation _ _

end LocalLaw.Duty
