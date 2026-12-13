import Std

/- 《河源市文明行为促进条例》
河源市人民代表大会常务委员会 · 索引公布日 2026-08-13，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2105ef73535bd
-/

namespace LocalLaw.«广东省».«河源市».«河源市文明行为促进条例»

/- 原文
第七条　在公共卫生方面，自觉遵守下列文明行为规范：
（一）维护公共场所干净整洁，自行清理产生的垃圾并做好垃圾分类；文明如厕，不随地吐痰、便溺。
（二）不得违规在城市建筑物、工地围墙（挡）上或者公交候车亭、灯杆等公共设施张挂、张贴宣传品。
（三）控制吸烟行为，不得在禁止吸烟场所或者区域内吸烟，在非禁止吸烟场所或者区域内吸烟时注意避开他人，不乱扔烟头。
（四）遵守传染病防疫有关规定，落实防疫措施；在公共场所咳嗽、打喷嚏时遮掩口鼻，呼吸道传染性疾病患者外出时佩戴口罩。
（五）从事加工制作、传菜等直接接触入口食品工作和配送、外卖的餐饮服务业人员，在工作时佩戴口罩。
（六）其他公共卫生文明行为规范。
-/

/- 公共卫生第一项。公共场所自行清理产生的垃圾并分类，且不随地吐痰、便溺。 -/
def publicCleanliness (ownWasteRemoved wasteSorted noSpitting noPublicExcretion : Bool) : Bool :=
  ownWasteRemoved && wasteSorted && noSpitting && noPublicExcretion

theorem publicCleanliness_accepts : publicCleanliness true true true true = true := by decide

example : publicCleanliness true true true true = true := by decide
example : publicCleanliness true true true false = false := by decide

/- 原文
第八条　在生态文明方面，自觉遵守下列文明行为规范：
（一）保护大气环境，不得在禁止区域和规定的时段露天焚烧秸秆、树叶、垃圾等产生烟尘污染和有毒有害气体的物质；不得在禁止的区域和时段燃放烟花爆竹。
（二）保护水资源，不得向江河、湖泊、水库等水域排放排泄物、废弃物以及未达排放标准的污染物；不在禁止区域内从事游泳、洗涤、垂钓和其他可能污染水体的活动。
（三）保护桂山、霍山、越王山等自然山体和林木资源，积极参加植树造林、护林防火、养绿护绿等活动。
（四）保护城市树木资源，严格保护古树名木、古树后续资源等，不得违法砍伐、迁移城市树木。
（五）保护野生动植物及其栖息、生长环境，禁止违法猎捕、运输、交易、食用野生动物，禁止非法采集野生植物。
（六）保护河源恐龙地质遗迹资源，促进恐龙地质遗迹的科学研究和合理利用。
（七）其他保护生态文明行为规范。
-/

/- 生态文明第二项。禁止向水域排放排泄物、废弃物或未达标污染物。 -/
def waterDischargeAllowed (intoWater excreta waste substandard : Bool) : Bool :=
  !(intoWater && (excreta || waste || substandard))

theorem waterDischargeAllowed_accepts : waterDischargeAllowed true false false false = true := by decide

example : waterDischargeAllowed true false false false = true := by decide
example : waterDischargeAllowed true false true false = false := by decide

/- 原文
第九条　在交通秩序方面，自觉遵守下列文明行为规范：
（一）驾驶机动车时遵守让行有关规定，在出入口和拥堵缓行路段互相礼让、有序通行，通过积水路段时减速慢行；不随意变道、穿插、加塞、超车、占用应急车道；不以手持方式使用手机等通讯设备或者操作其他电子产品；不向窗外抛物、吐痰。
（二）驾驶非机动车时在非机动车道行驶，未设置非机动车道的靠右行驶；不逆向行驶、乱穿马路，不违规载人载物。
（三）行人应当按照交通信号通行，不在机动车道内散发广告、兜售物品和随意游走等。
（四）在规定地点规范有序停放车辆，不得妨碍其他车辆和行人通行，不得占用人行道、盲道、消防通道和公交站点等。
（五）乘坐公共交通工具文明等候，先下后上，主动为有需要的乘客让座；不在公共交通工具内携带散发异味的物品；不妨碍驾驶员安全驾驶。
（六）公共汽车、巡游出租汽车、网络预约出租汽车驾驶人文明待客，保持车辆整洁；不得违规停靠、无故拒载、故意绕道行驶。
（七）互联网租赁交通工具经营企业应当落实对车辆停放的管理责任，合理有序投放车辆，加强日常维护管理，及时清理存在安全隐患、违规停放和无法使用的车辆；使用互联网租赁交通工具时，爱护车辆并有序停放在划定的停放区内。
（八）快递、外卖、环卫、运输等企业应当建立文明交通出行制度，加强从业人员交通安全教育，消除使用车辆的安全隐患；快递、外卖、环卫、运输等从业人员应当遵守交通安全规范，不得实施妨碍道路交通安全的行为。
（九）上下学高峰时段，接送学生的车辆应当有序停放通行，避免造成拥堵。
（十）其他交通文明行为规范。
-/

/- 交通秩序第二项。驾驶非机动车时，有非机动车道应在其内行驶，无该车道应靠右行驶；禁止逆行。 -/
def cycleLaneConduct (laneExists inLane onRight againstTraffic : Bool) : Bool :=
  (if laneExists then inLane else onRight) && !againstTraffic

theorem cycleLaneConduct_accepts : cycleLaneConduct false false true false = true := by decide

example : cycleLaneConduct false false true false = true := by decide
example : cycleLaneConduct true false true false = false := by decide

/- 原文
第十一条　在乡村文明方面，自觉遵守下列文明行为规范：
（一）遵守村规民约，树立文明乡风、良好家风、淳朴民风；积极参与乡村建设，共建文明乡村。
（二）遵守村庄规划、农房管控和村庄风貌提升等村庄建设管理规定，不得违法新建、改建、扩建建筑物或者构筑物，不得故意损毁具有历史人文价值的乡村景物、树木。
（三）保持房前屋后整洁卫生，按照规定处理农村生活垃圾、污水和粪污，科学合理处置废旧农膜、农药肥料包装等废弃物。
（四）在村道驾驶车辆时控制车速，文明会车、谨慎超车，避让行人和畜禽；不在公路上打场晒粮。
（五）其他乡村文明行为规范。
-/

/- 乡村文明第四项。村道驾驶应控制车速、文明会车、谨慎超车并避让行人畜禽。 -/
def villageDriving (speedControlled courteousPassing carefulOvertaking pedestriansYieldedTo livestockYieldedTo : Bool) : Bool :=
  speedControlled && courteousPassing && carefulOvertaking && pedestriansYieldedTo && livestockYieldedTo

theorem villageDriving_accepts : villageDriving true true true true true = true := by decide

example : villageDriving true true true true true = true := by decide
example : villageDriving true true true true false = false := by decide

/- 原文
第十二条　在家庭文明方面，自觉遵守下列文明行为规范：
（一）夫妻和睦，平等相待，勤俭持家。
（二）孝敬长辈，履行赡养义务，经常关心、看望、照料老人。
（三）关爱未成年人身心健康，加强亲子陪伴，教育和引导未成年人遵守文明行为规范。
（四）家庭成员之间互相尊重、互相关爱，不得实施家庭暴力，不得虐待、遗弃家庭成员。
（五）其他家庭文明行为规范。
-/

/- 家庭文明第二项。履行赡养义务并经常关心、看望和照料老人。 -/
def elderFamilySupport (supportDutyMet regularConcern regularVisits regularCare : Bool) : Bool :=
  supportDutyMet && regularConcern && regularVisits && regularCare

theorem elderFamilySupport_accepts : elderFamilySupport true true true true = true := by decide

example : elderFamilySupport true true true true = true := by decide
example : elderFamilySupport true true true false = false := by decide

/- 原文
第十七条　在医疗秩序方面，自觉遵守下列文明行为规范：
（一）医疗卫生机构应当加强医务人员职业道德建设，优化就诊环境，加强医患沟通和医疗卫生安全风险防范，提升医疗和服务质量。
（二）医务人员应当遵守临床诊疗技术规范以及医学伦理规范，平等对待、关心爱护患者，尊重患者的知情权、同意权、隐私权，维护患者合法权益，不得对患者实施不必要的检查和治疗。
（三）患者及其家属应当遵守医疗秩序，保持诊疗场所的整洁和安静，不得随意丢弃医疗垃圾；尊重和理解医务人员，通过合法途径处理医疗纠纷，不得侮辱、谩骂、威胁、殴打、挟持医务人员，不得聚众闹事。
（四）其他医疗文明行为规范。
-/

/- 医疗秩序第三项的场所秩序。患者及家属保持诊疗场所整洁、安静，不随意丢弃医疗垃圾。 -/
def patientVenueConduct (clean quiet noCasualMedicalWasteDisposal : Bool) : Bool :=
  clean && quiet && noCasualMedicalWasteDisposal

theorem patientVenueConduct_accepts : patientVenueConduct true true true = true := by decide

example : patientVenueConduct true true true = true := by decide
example : patientVenueConduct true true false = false := by decide

/- 原文
第十八条　在饲养犬只方面，自觉遵守下列文明行为规范：
（一）做好安全防护及防噪措施，依法为所养犬只接种疫苗，不得驱使或者放任犬只威胁、伤害他人；采取有效措施预防和制止犬只产生的噪声，不得干扰他人正常生活。
（二）在城市市区范围内携带犬只外出，应当由成年人用牵引带牵领或者装入笼内；主动避让行人；即时清理犬只粪便等排泄物。
（三）除为犬只开设的专门服务场所和区域外，不得携带除导盲犬、扶助犬、警犬等工作犬外的犬只乘坐公共交通工具、进入室内公共场所以及设有禁止犬只进入标志的室外公共场所。
（四）不得虐待、遗弃犬只。
（五）其他饲养犬只文明行为规范。
-/

/- 饲养犬只第三项。专门服务场所和区域以及工作犬适用例外；其他犬只不得进入所列场所。 -/
def dogVenueAccess (dedicated working transit indoor signedOutdoor : Bool) : Bool :=
  dedicated || working || !(transit || indoor || signedOutdoor)

theorem dogVenueAccess_accepts : dogVenueAccess false true true false false = true := by decide

example : dogVenueAccess false true true false false = true := by decide
example : dogVenueAccess false false true false false = false := by decide

/- 原文
第十九条　在行政执法和公共服务方面，自觉遵守下列文明行为规范：
（一）行政执法部门应当制定文明执法规范，加强执法人员培训和管理，提升执法人员文明执法能力和水平；行政执法人员工作时间应当着装规范、仪容整洁、言行文明，执法时主动出示证件，杜绝暴力执法。
（二）政务服务窗口单位、医疗机构、金融机构、景区管理机构、公共服务企业事业单位等应当制定文明服务规范，合理设置服务网点和窗口，明示办事流程和指南，提供文明优质服务，推广网上预约、网上办理，为老年人、残障人士等特殊群体提供便利服务，建立便捷高效的服务和投诉处理机制。
（三）其他行政执法和公共服务文明行为规范。
-/

/- 公共服务单位第二项的办理便利。公共服务单位明示流程和指南，推广网上预约办理并便利特殊群体。 -/
def publicServiceAccess (processPublished guidePublished onlineBookingPromoted onlineHandlingPromoted specialGroupsAccommodated : Bool) : Bool :=
  processPublished && guidePublished && onlineBookingPromoted && onlineHandlingPromoted && specialGroupsAccommodated

theorem publicServiceAccess_accepts : publicServiceAccess true true true true true = true := by decide

example : publicServiceAccess true true true true true = true := by decide
example : publicServiceAccess true true true true false = false := by decide

/- 原文
第二十条　在弘扬社会正气方面，倡导下列文明行为：
（一）采取安全、适当的方式依法制止违法犯罪行为，有序参加抢险救灾救人等活动；鼓励具备急救技能的公民对需要急救的人员实施紧急现场救护。
（二）参与无偿献血，依法捐献造血干细胞、人体器官（组织）、遗体。
（三）为空巢老人、留守儿童等特殊群体提供力所能及的帮助。
（四）参与扶贫济困、扶老救孤、恤病助残、优抚赈灾、助学助医等慈善公益活动。
（五）参与文化教育、生态环保、赛会服务、社会治理、法治宣传、文明交通等志愿服务活动。
（六）抵制封建迷信、非法宗教、邪教、传销和色情、赌博、涉毒、暴力等违法活动。
（七）破除大操大办、薄养厚葬、高价彩礼、人情攀比、重男轻女等陈规陋习。
（八）其他弘扬社会正气的文明行为。
-/

/- 弘扬社会正气第三项。倡导在能力范围内为空巢老人、留守儿童等特殊群体提供帮助。 -/
def communityAssistanceEncouraged (emptyNestElder leftBehindChild otherSpecialGroup withinMeans : Bool) : Bool :=
  (emptyNestElder || leftBehindChild || otherSpecialGroup) && withinMeans

theorem communityAssistanceEncouraged_accepts : communityAssistanceEncouraged false true false true = true := by decide

example : communityAssistanceEncouraged false true false true = true := by decide
example : communityAssistanceEncouraged false true false false = false := by decide

/- 原文
第二十四条　各级人民政府及其有关部门和相关单位，应当逐步建设、完善、维护和管理下列公共设施：
（一）完善公共停车场、公共停车设施、充电设施建设，提高已有车位利用率。
（二）完善老旧小区消防设施，确保消防设施正常使用。
（三）合理安排修补老旧道路工程，减少集中开挖、开建道路对公众出行造成的影响，保证交通安全。
（四）健全图书馆、博物馆、文化馆（站）、青少年宫、艺术馆、科技馆、展览馆、纪念馆、体育场（馆）、爱国主义教育基地、基层综合性文化服务中心等公共设施。
（五）完善无障碍通道、无障碍卫生间等无障碍设施，合理配置公共场所的急救设施、母婴室、第三卫生间等。
（六）设立志愿者驿站、图书馆（室）等便民场所，提供饮用水、遮风避雨以及看书读报等便利服务。
（七）完善农村道路交通、供水排水、污水处理、电力通信、能源利用、环境卫生、物流集散、防灾减灾、应急救援等农村基础设施。
（八）其他公共服务设施。
-/

/- 公共设施第六项。设立便民场所，提供饮水、遮风避雨和阅读等便利。 -/
def communityFacilities (publicConvenienceVenue drinkingWater weatherShelter readingAccess : Bool) : Bool :=
  publicConvenienceVenue && drinkingWater && weatherShelter && readingAccess

theorem communityFacilities_accepts : communityFacilities true true true true = true := by decide

example : communityFacilities true true true true = true := by decide
example : communityFacilities true true true false = false := by decide

end LocalLaw.«广东省».«河源市».«河源市文明行为促进条例»
