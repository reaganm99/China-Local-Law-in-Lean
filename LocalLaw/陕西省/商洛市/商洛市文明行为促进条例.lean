import Std

/- 《商洛市文明行为促进条例》
商洛市人民代表大会常务委员会 · 索引公布日 2024-10-23，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f12760193491d02ef445d
-/

namespace LocalLaw.«陕西省».«商洛市».«商洛市文明行为促进条例»

/- 原文
第十一条　公民应当维护公共环境卫生，积极开展干净商洛建设，自觉遵守下列行为规范：
（一）维护公共场所干净整洁，爱护、合理使用公共环境卫生设施，文明如厕；
（二）不得随地吐痰、便溺，不得乱倒垃圾、污水、粪便，不得随意丢弃瓜果皮、包装物、纸屑、口香糖等废弃物；
（三）不得在树木、地面、建（构）筑物或者楼道、楼梯、电梯、电线杆、户外管线等处随意张贴、涂写、刻画、喷涂；
（四）在公共场所咳嗽、打喷嚏时应遮掩口鼻，患有流感等传染性呼吸道疾病时或者在传染性呼吸道疾病流行期间应佩戴口罩；
（五）自觉遵守相关控制吸烟的规定，不在室内公共场所、公共电梯间和公共交通工具内吸烟（含电子烟及其他烟草制品）。在非禁止吸烟场所或区域吸烟时应当合理避让他人，不乱弹烟灰，不乱扔烟头；
（六）其他应当遵守的公共卫生文明行为规范。
-/

/- 第二项公共卫生规范。禁止随意丢弃废弃物 -/
def litteringProhibited (discardedWaste discardedIndiscriminately : Bool) : Bool := discardedWaste && discardedIndiscriminately
theorem litteringProhibitedCase (discardedIndiscriminately : Bool) : litteringProhibited false discardedIndiscriminately = false := by simp [litteringProhibited]
example : litteringProhibited true true = true := by decide
example : litteringProhibited true false = false := by decide

/- 原文
第十三条　居民应当共同维护社区公共文明，自觉遵守下列文明行为规范：
（一）文明饲养宠物，做好卫生、防疫、安全、防噪等措施，不得妨碍他人正常生活；不得虐待、伤害、遗弃宠物，不得虐待、伤害无主动物；
（二）合理使用共用区域，不得乱搭乱建、乱堆乱放，不得私拉电线、缆线、管线，不得在公共绿地开垦私人菜地、养殖家禽家畜；
（三）采取有效措施避免建（构）筑物或者其他设施的附属物、悬挂物、搁置物掉落造成损害，不得高空抛物，不得在建筑物的阳台外、窗外、屋顶、平台、外走廊、楼道等空间堆放、吊挂影响他人生活、危害他人安全、影响市容市貌的物品；
（四）在室内进行装饰、装修作业，应当遵守国家相关规定，采取噪声控制措施，减轻对周围居民的干扰；室内健身、娱乐活动，应当采取有效措施控制音量，不得影响他人正常生活；
（五）规范有序停放车辆，不得擅自占用他人车位，不得占用和堵塞安全出口、疏散通道、消防通道、人行通道等公共通道，不得妨碍其他车辆和行人通行，不得影响消防安全；
（六）规范电动摩托车、电动自行车停放充电，不得在建筑内的公共门厅、疏散走道、连廊、楼梯间、安全出口以及消防车道、消防车登高操作场地停放电动自行车或为电动自行车充电；电动摩托车、电动自行车或动力蓄电池不得上楼入户，不得违反用电安全要求私拉电线和插座为电动摩托车、电动自行车充电；
（七）其他应当遵守的社区文明行为规范。
-/

/- 第四项室内装修。室内装饰装修作业应遵守国家相关规定并采取噪声控制措施 -/
def indoorRenovationCompliant (indoorRenovation nationalRulesFollowed noiseControlTaken : Bool) : Bool := !indoorRenovation || (nationalRulesFollowed && noiseControlTaken)
theorem indoorRenovationCompliantCase (nationalRulesFollowed : Bool) : indoorRenovationCompliant true nationalRulesFollowed false = false := by simp [indoorRenovationCompliant]
example : indoorRenovationCompliant true true true = true := by decide
example : indoorRenovationCompliant true true false = false := by decide

/- 原文
第十五条　公民应当积极参与生态文明建设，自觉遵守下列行为规范：
（一）保护秦岭生态环境，严格执行《陕西省秦岭生态环境保护条例》等法律法规，当好秦岭生态卫士，筑牢国家重要生态安全屏障，促进人与自然和谐共生；
（二）保护大气环境，不得露天焚烧秸秆、树叶、垃圾等产生烟尘污染和有毒有害气体的物质；不得在禁止的时段和区域内燃放烟花爆竹，不得施放孔明灯；
（三）保护水资源和南水北调中线工程重点水源涵养区，不得向水体排放污染物；不得在禁止区域内从事游泳、洗涤、垂钓和其他可能污染水体的活动；
（四）保护林木资源，积极参加植树造林、护林防火、养绿护绿等活动；严格保护古树名木、古树后续资源等；
（五）保护野生动植物及其栖息、生长环境，禁止违法猎捕、运输、交易、食用野生动物，禁止非法采集野生植物；遇到受伤野生动物积极联系相关部门开展救助；不得随意引入、丢弃或放生外来物种；
（六）保护牛背梁、金丝峡、木王、天竺山等自然保护区、森林公园、风景名胜区、地质公园、湿地公园；
（七）其他应当遵守的生态文明行为规范。
-/

/- 第三项禁止区域内的活动。不得在禁止区域内游泳、洗涤或垂钓 -/
def waterAreaActivityProhibited (prohibitedArea swimming washing fishing : Bool) : Bool := prohibitedArea && (swimming || washing || fishing)
theorem waterAreaActivityProhibitedCase (swimming washing fishing : Bool) : waterAreaActivityProhibited false swimming washing fishing = false := by simp [waterAreaActivityProhibited]
example : waterAreaActivityProhibited true false true false = true := by decide
example : waterAreaActivityProhibited false true false true = false := by decide

/- 原文
第二十条　公民应当文明就医行医，自觉遵守下列行为规范：
（一）遵守诊疗制度和医疗卫生服务秩序，尊重医疗卫生人员，文明候诊，保持诊疗场所的整洁和安静；
（二）患有传染病的，应当如实向医疗机构提供相关情况，依法配合相关检验检疫、隔离治疗、健康管理等措施；
（三）尊重和理解医务人员，通过合法途径处理医患纠纷，不得侮辱、威胁、恐吓、故意伤害医务人员，不得扰乱医疗秩序；
（四）医务人员应当恪守职业道德规范，尊重、关心、爱护患者，依法保护患者隐私和个人信息；
（五）其他应当遵守的医疗文明行为规范。
-/

/- 第一项候诊与诊疗场所秩序。应文明候诊并保持诊疗场所整洁和安静 -/
def waitingConductCompliant (civilWaiting cleanPremises quietPremises : Bool) : Bool := civilWaiting && cleanPremises && quietPremises
theorem waitingConductCompliantCase (civilWaiting cleanPremises : Bool) : waitingConductCompliant civilWaiting cleanPremises false = false := by simp [waitingConductCompliant]
example : waitingConductCompliant true true true = true := by decide
example : waitingConductCompliant true true false = false := by decide

/- 原文
第二十一条　公民应当文明使用网络，自觉遵守下列行为规范：
（一）遵守网络安全规则，文明使用网络，理性表达，尊重他人权益，不得使用低俗下流语言；
（二）不得在网络上攻击、侮辱、诽谤、谩骂、威胁他人或者虚构事实侵犯他人合法权益；
（三）抵制网络谣言和不良信息，不得编造、散布和传播具有迷信、色情、庸俗、暴力等内容的不良信息及歪曲事实；
（四）尊重他人隐私，未经授权或同意，不得随意公开或使用他人肖像、身份、家庭住址等个人信息；
（五）其他应当遵守的网络文明行为规范。
-/

/- 第四项个人信息。未经授权或同意不得随意公开或使用他人的所列个人信息 -/
def personalInformationConductProhibited (indiscriminateDisclosureOrUse coveredThirdPartyInformation authorized consented : Bool) : Bool := indiscriminateDisclosureOrUse && coveredThirdPartyInformation && !(authorized || consented)
theorem personalInformationConductProhibitedCase (indiscriminateDisclosureOrUse coveredThirdPartyInformation authorized : Bool) : personalInformationConductProhibited indiscriminateDisclosureOrUse coveredThirdPartyInformation authorized true = false := by simp [personalInformationConductProhibited]
example : personalInformationConductProhibited true true false false = true := by decide
example : personalInformationConductProhibited true true false true = false := by decide

/- 原文
第二十三条　本市倡导下列文明行为：
（一）见义勇为，参加抢险救灾、紧急救助，依法制止违法犯罪行为；
（二）弘扬拥军优属优良传统，关怀、尊重军人军属烈属，积极参与军民共建活动；
（三）无偿献血，捐献造血干细胞、遗体和人体器官（组织）；
（四）崇尚科学，尊重知识，增强知识产权保护意识，积极支持和参与科学技术创新、普及活动；
（五）组织或参与文化教育、生态环保、赛会服务、社会治理、科学普及等各类志愿服务活动；
（六）组织或参与扶贫济困、扶老助残、救孤助学、赈灾救济、医疗救助等慈善公益活动；
（七）主动归还遗失物、传播失物认领信息等拾金不昧行为；
（八）向博物馆、文物馆或者相关部门提供、捐赠文史资料、文物；
（九）其他有益于促进社会文明的行为规范。
-/

/- 第七项拾金不昧。主动归还遗失物、传播失物认领信息属于本市倡导行为 -/
def lostPropertyConductEncouraged (voluntaryReturn claimNoticeShared : Bool) : Bool := voluntaryReturn || claimNoticeShared
theorem lostPropertyConductEncouragedCase (claimNoticeShared : Bool) : lostPropertyConductEncouraged true claimNoticeShared = true := by simp [lostPropertyConductEncouraged]
example : lostPropertyConductEncouraged false true = true := by decide
example : lostPropertyConductEncouraged false false = false := by decide

/- 原文
第三十条　车站、高速公路服务区、医疗机构、旅游景区、公园等公共场所的经营者或管理者，应当设置显著的文明提示，按照相关规定配置无障碍通道及引导标识，合理规划母婴室、第三卫生间以及卫生间男女厕位比例，配备公共饮水设备、爱心座椅、轮椅、急救药品等物品，并加强日常维护管理，保证设施、设备和物品完好可用、整洁有序。
-/

/- 文明提示与无障碍配置。所列公共场所的经营者或管理者应设置显著文明提示，并按规定配置无障碍通道和引导标识 -/
def venueSignageCompliant (coveredOperator conspicuousCivilNotice compliantAccessiblePath compliantGuideSigns : Bool) : Bool := !coveredOperator || (conspicuousCivilNotice && compliantAccessiblePath && compliantGuideSigns)
theorem venueSignageCompliantCase (conspicuousCivilNotice compliantAccessiblePath : Bool) : venueSignageCompliant true conspicuousCivilNotice compliantAccessiblePath false = false := by simp [venueSignageCompliant]
example : venueSignageCompliant true true true true = true := by decide
example : venueSignageCompliant true true true false = false := by decide

/- 原文
第三十四条　市、县（区）精神文明建设办公室应建立志愿者礼遇表彰制度，对见义勇为、文明实践志愿服务、慈善公益等文明行为依法给予表彰和奖励。
单位和个人应对见义勇为、志愿服务、慈善公益等文明行为实践活动提供便利和帮助。
-/

/- 礼遇表彰制度的主体。市、县（区）精神文明建设办公室应建立志愿者礼遇表彰制度 -/
def recognitionSystemRequired (civilizationOffice cityLevel countyOrDistrictLevel : Bool) : Bool := civilizationOffice && (cityLevel || countyOrDistrictLevel)
theorem recognitionSystemRequiredCase (countyOrDistrictLevel : Bool) : recognitionSystemRequired true true countyOrDistrictLevel = true := by simp [recognitionSystemRequired]
example : recognitionSystemRequired true false true = true := by decide
example : recognitionSystemRequired false true false = false := by decide

/- 原文
第三十六条　对于违反本条例规定的不文明行为，相关法律法规未规定行政处罚的，可以由现场管理人员予以劝阻制止或由相关行政执法部门予以批评教育。
-/

/- 未设行政处罚时的现场劝阻。违反本条例的行为在相关法律法规未规定行政处罚时，可以由现场管理人员劝阻制止 -/
def onSiteInterventionAvailable (ordinanceViolation administrativePenaltyProvided : Bool) : Bool := ordinanceViolation && !administrativePenaltyProvided
theorem onSiteInterventionAvailableCase (ordinanceViolation : Bool) : onSiteInterventionAvailable ordinanceViolation true = false := by simp [onSiteInterventionAvailable]
example : onSiteInterventionAvailable true false = true := by decide
example : onSiteInterventionAvailable true true = false := by decide

/- 原文
第三十七条　违反本条例相关规定，不听从劝阻，拒不配合或者以辱骂、威胁、侮辱、推搡、殴打等方式打击报复劝阻人或投诉人、举报人的，依照相关法律法规予以处理，构成违反治安管理行为的，由公安机关给予治安处罚；情节严重，构成犯罪的，依法追究刑事责任。
-/

/- 治安处罚的适用条件。该条所指行为构成违反治安管理行为的，由公安机关给予治安处罚 -/
def publicOrderPenaltyApplies (coveredArticleConduct publicOrderViolation : Bool) : Bool := coveredArticleConduct && publicOrderViolation
theorem publicOrderPenaltyAppliesCase (coveredArticleConduct : Bool) : publicOrderPenaltyApplies coveredArticleConduct false = false := by simp [publicOrderPenaltyApplies]
example : publicOrderPenaltyApplies true true = true := by decide
example : publicOrderPenaltyApplies true false = false := by decide

end LocalLaw.«陕西省».«商洛市».«商洛市文明行为促进条例»
