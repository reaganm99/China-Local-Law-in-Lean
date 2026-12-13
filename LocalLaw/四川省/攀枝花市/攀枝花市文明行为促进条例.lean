import Std

/- 《攀枝花市文明行为促进条例》
攀枝花市人民代表大会常务委员会 · 索引公布日 2026-08-03，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0423dbe1651a0
-/

namespace LocalLaw.«四川省».«攀枝花市».«攀枝花市文明行为促进条例»

/- 原文
第八条　维护公共秩序，遵守下列行为规范：
（一）在公共场所着装得体，言行举止文明；
（二）不在图书馆、纪念馆、博物馆、影剧院、医院、学校等公共场所和公共交通工具内高声喧哗，使用电话和其他电子设备不影响他人；
（三）等候服务依次排队，不插队不拥挤，礼让老、弱、病、残、孕和携带婴幼儿等需要帮助的人员，保持公共场所社交距离；
（四）开展露天演唱、广场舞等娱乐、健身、宣传活动时遵守噪声污染防治相关规定，合理选择场地、时间，控制音量，不干扰他人正常生活、工作和学习；不在城市市区噪声敏感建筑物集中区域进行高声喧闹等产生社会生活噪声污染的活动；
（五）不从建（构）筑物内向外抛掷物品，不在建（构）筑物无安全防护的空间悬挂或者搁置危及他人安全的物品；
（六）不在城区道路、交通路口向过往车辆或者行人发放传单、卡片等宣传品；
（七）按照规定饲养宠物，不虐待、遗弃宠物；饲养犬只的，应当按照规定接种狂犬病疫苗；携带犬只出户的，应当按照规定佩戴犬牌、拴挂犬只免疫标志并采取系犬绳等措施，防止犬只伤人、疫病传播；
（八）观看演出、赛事、展览及参加其他群众性活动时遵守活动规定，服从现场管理；
（九）发生突发事件，服从现场指挥，不聚集、不围观，配合应急处置，如实报告情况，不造谣、不信谣、不传谣；
（十）不躺卧公共凳椅，不占用无障碍设施，不占用应急疏散通道和安全出口；
（十一）不侵占、挪用或者故意损毁道路交通、文化体育、环境卫生、园林景观等公共设施；
（十二）其他维护公共秩序的文明行为规范。
-/

/- 第八项群众性活动现场规范。参加群众性活动应同时遵守活动规定与服从现场管理。 -/
def EventCompliance (rules : Bool) (management : Bool) : Bool :=
  rules && management

theorem eventComplianceBoundary : EventCompliance true false = false := by decide

example : EventCompliance true false = false := by decide
example : EventCompliance true true = true := by decide

/- 原文
第九条　维护公共卫生，遵守下列行为规范：
（一）不随地吐痰、吐口香糖、便溺，不乱倒污水，不随意丢弃纸屑、塑料袋、烟蒂、病死动物等废弃物，分类收集、定点投放生活垃圾；
（二）按照规定携带宠物外出，管理宠物不随处便溺，携带清洁用具及时清除宠物排泄物；
（三）在公共场所咳嗽、打喷嚏时遮掩口鼻并主动避让他人，患有传染性呼吸道疾病时佩戴口罩，履行传染病防治义务，主动配合防治工作，如实提供有关情况；
（四）不在禁止吸烟的场所吸烟或者使用产生烟雾的香烟替代品；
（五）文明如厕，自觉维护公共厕所清洁卫生；
（六）不在城镇道路、建（构）筑物、树木及其他设施设备上乱涂、乱画、乱刻或者擅自贴印、喷涂广告和挂置宣传物品；
（七）其他维护公共卫生的文明行为规范。
-/

/- 第四项禁烟场所规定。禁烟场所内不得吸烟或者使用产生烟雾的香烟替代品。 -/
def SmokingVenueProhibition (venue : Bool) (smoking : Bool) (smokySubstitute : Bool) : Bool :=
  venue && (smoking || smokySubstitute)

theorem smokingVenueProhibitionBoundary : SmokingVenueProhibition true false true = true := by decide

example : SmokingVenueProhibition true false true = true := by decide
example : SmokingVenueProhibition false true false = false := by decide

/- 原文
第十一条　文明出行，遵守下列行为规范：
（一）遵守交通规则，按照交通信号灯指示和道路标志、标线通行；
（二）驾驶机动车行经交通路口、人行横道或者积水、泥泞、易产生扬尘的道路时，应当减速慢行，避让行人或者非机动车驾驶人；主动避让执行紧急任务的警车、消防车、救护车、工程救险车等特种车辆和校车，遇前方车辆排队等候或者缓慢行驶时不穿插等候车辆，规范使用灯光和喇叭；
（三）驾驶非机动车遵守有关交通安全的规定，驾乘电动自行车按照规定佩戴安全头盔，靠车行道的右侧行驶；
（四）行人在人行道内行走，通过路口或者横过公路，走人行横道、过街天桥、地下通道等过街设施，不跨越道路隔离设施；
（五）规范有序停放车辆，不占用人行道、盲道、应急车道、消防通道和无障碍停车位，不持续占用公共免费停车泊位和住宅小区等物业管理区域停放车辆，不随意停车上下人，不在公交站点违规停车，不在公共充电桩的充电位置停放燃油汽车或者非充电时停放新能源汽车；
（六）驾乘车辆时不向车外抛物、吐痰；
（七）乘坐公共交通工具时，依次候车，先下后上，不得干扰驾驶员安全驾驶，不食用有刺激性气味的食物，主动为老、弱、病、残、孕和携带婴幼儿等需要帮助的乘客让座；
（八）爱护共享交通工具，规范有序使用和停放；
（九）从事快递、外卖行业的人员，不随意堆放分拣快递、外卖等物品影响车辆、行人通行；
（十）其他维护道路交通文明的行为规范。
-/

/- 第九项快递外卖堆放分拣。从业人员随意堆放分拣物品并影响车辆或行人通行时触发禁止。 -/
def DeliveryObstruction (worker : Bool) (arbitraryBlocks : Bool) (vehicle : Bool) (pedestrian : Bool) : Bool :=
  worker && arbitraryBlocks && (vehicle || pedestrian)

theorem deliveryObstructionBoundary : DeliveryObstruction true true false true = true := by decide

example : DeliveryObstruction true true false true = true := by decide
example : DeliveryObstruction true true false false = false := by decide

/- 原文
第十四条　维护社区文明，遵守下列行为规范：
（一）邻里间和睦共处、互帮互助，尊重他人隐私和生活方式，不干扰他人正常生活，依法依规化解矛盾纠纷，自觉遵守居民公约；
（二）不违规搭建建（构）筑物，不私拉电线、缆线、管线，不在公共楼道、小区及周边绿地等公共区域堆放杂物或者停放车辆，不在公共设施上晾晒物品，不占用采光井、管道井；
（三）不在公共门厅、疏散走道、楼梯间、安全出口停放电动自行车或者为电动自行车充电，不用电梯轿厢运载电动自行车；
（四）合理、安全使用社区公共空间和公共设施设备；
（五）停车不堵塞消防车通道，不妨碍道路通行；
（六）不以设置地锁、地桩等形式抢占公共停车位，不私设电动车辆充电设施设备；
（七）不擅自改变住宅、车库、绿地或者其他附属设施的使用性质；
（八）操办丧葬活动不妨害社会公共秩序，不侵犯他人合法权益，不在城镇道路、居民区和其他公共区域焚烧、抛撒丧葬祭奠物品；
（九）房屋装修按照规定控制噪声、粉尘以及施工时间，不影响小区环境和他人生活、学习，按照规定堆放、处置装修垃圾；
（十）在室内使用电器、乐器或者进行其他娱乐、体育锻炼等活动的，应当控制音量或者采取其他有效措施，不得制造噪声干扰他人正常生活；
（十一）其他维护社区文明的行为规范。
-/

/- 第六项公共停车位。不得使用地锁或地桩抢占公共停车位。 -/
def PublicParkingOccupation (publicSpace : Bool) (seizing : Bool) (lock : Bool) (bollard : Bool) : Bool :=
  publicSpace && seizing && (lock || bollard)

theorem publicParkingOccupationBoundary : PublicParkingOccupation true true false true = true := by decide

example : PublicParkingOccupation true true false true = true := by decide
example : PublicParkingOccupation false true true false = false := by decide

/- 原文
第十七条　维护网络文明，遵守下列行为规范：
（一）文明互动，理性表达；
（二）尊重他人合法权益，保护公民个人信息，拒绝网络暴力；
（三）不编造、发布和传播虚假、低俗、淫秽、暴力、恐怖等信息，抵制网络谣言和不良信息；
（四）不参与涉及色情、赌博、暴力的网络游戏；
（五）其他维护网络文明的行为规范。
-/

/- 第三项虚假信息传播。不得编造、发布或传播虚假信息。 -/
def FalseInformationProhibition (falseInfo : Bool) (fabricating : Bool) (publishing : Bool) (spreading : Bool) : Bool :=
  falseInfo && (fabricating || publishing || spreading)

theorem falseInformationProhibitionBoundary : FalseInformationProhibition true false false true = true := by decide

example : FalseInformationProhibition true false false true = true := by decide
example : FalseInformationProhibition true false false false = false := by decide

/- 原文
第十八条　文明就医，尊重医务人员，配合诊疗，不影响医疗机构正常秩序；通过合法途径处理医疗纠纷，依法维权、文明维权。
-/

/- 医疗纠纷处理途径。处理医疗纠纷应通过合法途径。 -/
def MedicalDisputeChannelViolation (medicalDispute : Bool) (lawfulChannel : Bool) : Bool :=
  medicalDispute && !lawfulChannel

theorem medicalDisputeChannelViolationBoundary : MedicalDisputeChannelViolation true false = true := by decide

example : MedicalDisputeChannelViolation true false = true := by decide
example : MedicalDisputeChannelViolation true true = false := by decide

/- 原文
第十九条　学校、家庭、社会加强文明礼仪教育，传承弘扬中华优秀传统文化，尊师重教，尊重爱护学生。
-/

/- 文明礼仪教育主体。学校、家庭和社会分别属于加强文明礼仪教育的主体。 -/
def EtiquetteEducationActor (school : Bool) (family : Bool) (society : Bool) : Bool :=
  school || family || society

theorem etiquetteEducationActorBoundary : EtiquetteEducationActor false true false = true := by decide

example : EtiquetteEducationActor false true false = true := by decide
example : EtiquetteEducationActor false false false = false := by decide

/- 原文
第二十条　加强森林草原资源的保护，严格遵守森林草原防灭火法律法规和省、市、县（区）人民政府发布的命令、规定，不在森林草原防火期内违反规定野外用火。
-/

/- 森林草原防火期野外用火。在森林草原防火期内违反规定野外用火适用本条的野外用火禁止。 -/
def FirePeriodViolation (firePeriod : Bool) (outdoorFire : Bool) (violatesRules : Bool) : Bool :=
  firePeriod && outdoorFire && violatesRules

theorem firePeriodViolationBoundary : FirePeriodViolation true true false = false := by decide

example : FirePeriodViolation true true false = false := by decide
example : FirePeriodViolation true true true = true := by decide

/- 原文
第二十一条　接受国防教育，增强国防意识，保护国防设施。关怀、尊重军人军属，自觉遵守、执行军人军属优待规定。
-/

/- 军人军属优待规定。对适用的优待规定应当遵守并执行。 -/
def MilitaryFamilyPreferenceViolation (applicable : Bool) (observes : Bool) (implements : Bool) : Bool :=
  applicable && !(observes && implements)

theorem militaryFamilyPreferenceViolationBoundary : MilitaryFamilyPreferenceViolation true true false = true := by decide

example : MilitaryFamilyPreferenceViolation true true false = true := by decide
example : MilitaryFamilyPreferenceViolation true true true = false := by decide

/- 原文
第二十二条　自觉维护民族团结，尊重民族风俗习惯。
-/

/- 民族团结与民族风俗。本条要求维护民族团结并尊重民族风俗习惯。 -/
def EthnicSolidarityCompliance (solidarity : Bool) (respectsCustoms : Bool) : Bool :=
  solidarity && respectsCustoms

theorem ethnicSolidarityComplianceBoundary : EthnicSolidarityCompliance true false = false := by decide

example : EthnicSolidarityCompliance true false = false := by decide
example : EthnicSolidarityCompliance true true = true := by decide

/- 原文
第二十三条　倡导和鼓励下列行为：
（一）符合条件的社会组织，依法对污染观音岩引水工程、晃桥水库等水源保护区环境、破坏水源保护区生态，损害社会公共利益的行为提起诉讼；
（二）树立良好的饮食风尚，倡导聚餐使用公筷公勺；
（三）在公共场所保持社交距离，科学佩戴口罩；
（四）坚持低碳、绿色生活方式，合理使用免费提供的公共产品和服务；
（五）选择鲜花祭祀、植树祭祀、网上祭祀等文明祭祀方式，减少森林草原火灾隐患；
（六）主动参与赈灾捐赠、扶贫、助残、救孤、济困以及助老、助学、助医等公益活动，为社会弱势群体提供帮助；
（七）实施与自身能力相符的见义勇为；
（八）注册成为志愿者，参加志愿服务活动和依法成立志愿服务组织；
（九）无偿献血和自愿捐献造血干细胞、器官（组织）及遗体；
（十）为需要急救的人员拨打急救电话，具备急救技能的人员对需要急救的人员实施紧急现场救护；
（十一）利用适宜场所、设施设立爱心服务点，为环卫工人等需要帮助的人员提供便利服务；
（十二）为老年人、残疾人提供优先、优惠和无障碍服务；
（十三）有条件的沿街单位向社会开放停车位和厕所；
（十四）符合条件的社会组织、公民依法设立犬只等动物收容场所；
（十五）增强城市主人翁意识和开放包容意识，自觉维护攀枝花文明形象。
-/

/- 第一项水源保护公益诉讼倡导。符合条件的社会组织可以被倡导依法就水源保护区环境污染或生态破坏且损害社会公共利益的行为提起诉讼。 -/
def WaterPublicInterestSuit (eligible : Bool) (lawful : Bool) (pollution : Bool) (ecologicalDamage : Bool) (publicHarm : Bool) : Bool :=
  eligible && lawful && (pollution || ecologicalDamage) && publicHarm

theorem waterPublicInterestSuitBoundary : WaterPublicInterestSuit true true true false false = false := by decide

example : WaterPublicInterestSuit true true true false false = false := by decide
example : WaterPublicInterestSuit true true false true true = true := by decide

end LocalLaw.«四川省».«攀枝花市».«攀枝花市文明行为促进条例»
