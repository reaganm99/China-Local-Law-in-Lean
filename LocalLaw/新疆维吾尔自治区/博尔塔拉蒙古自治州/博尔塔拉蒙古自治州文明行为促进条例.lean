import Std

/- 《博尔塔拉蒙古自治州文明行为促进条例》
博尔塔拉蒙古自治州人民代表大会常务委员会 · 索引公布日 2023-12-07，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd405e5060806
-/

namespace LocalLaw.«新疆维吾尔自治区».«博尔塔拉蒙古自治州».«博尔塔拉蒙古自治州文明行为促进条例»

/- 原文
第十一条　公民应当维护公共卫生，自觉遵守下列规定：
（一）维护公共场所干净、整洁，不随地吐痰、便溺、乱扔废弃物；
（二）按标识分类投放生活垃圾；
（三）遵守公共场所禁止吸烟的有关规定；
（四）在公共场所咳嗽、打喷嚏时遮掩口鼻，呼吸道传染性疾病患者外出时佩戴口罩；
（五）不在禁止区域露天焚烧树枝、落叶和枯草等产生烟尘污染的物质；
（六）文明用餐，推行分餐制、使用公筷公勺；
（七）野外宿营或者就餐时不污染、不破坏生态环境；
（八）爱护园林、绿地和水体，积极参加义务植树；
（九）其他公共卫生文明行为规范。
-/

/- 第（一）项中随地吐痰与乱扔废弃物的两项禁令。。公共场所不得随地吐痰或乱扔废弃物。 -/
def publicLitterAndSpittingCompliance (noSpitting noLittering : Bool) : Bool :=
  noSpitting && noLittering

theorem littering_fails_public_hygiene (noSpitting : Bool) : publicLitterAndSpittingCompliance noSpitting false = false := by
  cases noSpitting <;> rfl

example : publicLitterAndSpittingCompliance true true = true := rfl
example : publicLitterAndSpittingCompliance true false = false := rfl

/- 原文
第十二条　公民应当文明出行，自觉遵守下列规定：
（一）驾驶机动车应当礼让行人，主动让行正在执行紧急任务的警车、消防车、救护车、工程救险车等，非紧急情况时不占用应急车道；
（二）驾驶非机动车应当按照规定车道和交通信号指示灯通行，不逆向行驶，过斑马线有骑行线时可在骑行线内骑行通过，未设立骑行线应当下车推行通过斑马线；
（三）驾驶、乘坐机动车应当使用安全带，驾驶、乘坐摩托车、电动自行车应当佩戴安全头盔，车辆行驶中驾驶人员不浏览手持电子设备；
（四）在规定地点停放车辆，不占用盲道、消防车通道等；
（五）乘坐公共交通工具时，主动为老、弱、病、残、孕和携带婴幼儿的乘客让座，不干扰驾驶人安全驾驶；
（六）行人应当按照交通信号指示灯通行，不乱穿马路、翻越护栏，通过路口或者横穿马路时，不浏览手持电子设备、嬉闹；
（七）其他交通文明行为规范。
-/

/- 第（二）项有关非机动车车道与信号灯的要求。。驾驶非机动车应按规定车道和交通信号指示灯通行。 -/
def nonMotorTrafficCompliance (usesRequiredLane obeysSignals : Bool) : Bool :=
  usesRequiredLane && obeysSignals

theorem ignoring_signal_fails_traffic_rule (usesRequiredLane : Bool) : nonMotorTrafficCompliance usesRequiredLane false = false := by
  cases usesRequiredLane <;> rfl

example : nonMotorTrafficCompliance true true = true := rfl
example : nonMotorTrafficCompliance true false = false := rfl

/- 原文
第十三条　公民应当维护村（社区）公共文明，自觉遵守下列规定：
（一）邻里之间和睦相处，依法、友善处理矛盾纠纷；
（二）不从建筑物、构筑物内向外抛掷物品；
（三）不违法搭建建筑物、构筑物；
（四）不在消防通道、疏散通道、安全出口等停放车辆或者堆放物品，在指定区域为电动车（充电设施设备）充电；
（五）控制室内噪声，避免干扰他人正常生活，进行装修装饰作业时，合理安排时间，及时清理建筑垃圾，遵守噪声管理等有关规定；
（六）不违反规定饲养烈性犬、大型犬，遛犬牵绳，犬便即时清理，不随意遗弃犬只；
（七）其他村（社区）文明行为规范。
-/

/- 第（六）项遛犬牵绳与犬便清理要求。。遛犬应牵绳，犬便须即时清理。 -/
def dogWalkingCompliance (leashed wasteCleanedImmediately : Bool) : Bool :=
  leashed && wasteCleanedImmediately

theorem delayed_cleanup_fails_dog_walking_rule (leashed : Bool) : dogWalkingCompliance leashed false = false := by
  cases leashed <;> rfl

example : dogWalkingCompliance true true = true := rfl
example : dogWalkingCompliance true false = false := rfl

/- 原文
第十四条　公民应当文明旅游观光，自觉遵守下列规定：
（一）尊重当地历史文化传统、风俗习惯和宗教信仰；
（二）服从景区、景点管理规定，爱护景区、景点公共设施，不随意采摘花木、踩踏草坪或者损毁绿化设施；
（三）爱护文物古迹以及其他重要历史文化遗产，不攀爬、损坏、刻划、涂画文物古迹，不违反规定拍照、录像；
（四）保护野生动物生境，不惊吓或者违反规定向野生动物投喂食物；
（五）其他旅游文明行为规范。
-/

/- 第（三）项禁止攀爬与损坏文物古迹。。旅游观光时不得攀爬或损坏文物古迹。 -/
def heritageVisitCompliance (noClimbing noDamage : Bool) : Bool :=
  noClimbing && noDamage

theorem damage_fails_heritage_visit_rule (noClimbing : Bool) : heritageVisitCompliance noClimbing false = false := by
  cases noClimbing <;> rfl

example : heritageVisitCompliance true true = true := rfl
example : heritageVisitCompliance true false = false := rfl

/- 原文
第十五条　公民应当维护医疗秩序，自觉遵守下列规定：
（一）遵守医疗机构有关就诊、检查、治疗的规定，听从工作人员指引，配合开展诊疗活动，保持诊疗场所的整洁和安静；
（二）患有传染病或者与传染病患者密切接触的，依法配合相关隔离治疗、健康管理等措施，如实提供有关情况；
（三）尊重和理解医护人员，通过合法途径处理医疗纠纷，不扰乱医疗秩序；
（四）医务人员应当关心爱护、平等对待患者，尊重患者的知情权、同意权，保护患者隐私，维护患者合法权益，不对患者实施过度医疗；
（五）其他医疗文明行为规范。
-/

/- 第（三）项医疗纠纷处理程序与秩序。。通过合法途径处理医疗纠纷，不扰乱医疗秩序。 -/
def medicalDisputeCompliance (usesLawfulChannel maintainsOrder : Bool) : Bool :=
  usesLawfulChannel && maintainsOrder

theorem disrupting_order_fails_dispute_rule (usesLawfulChannel : Bool) : medicalDisputeCompliance usesLawfulChannel false = false := by
  cases usesLawfulChannel <;> rfl

example : medicalDisputeCompliance true true = true := rfl
example : medicalDisputeCompliance true false = false := rfl

/- 原文
第十七条　公民应当维护网络文明，自觉遵守下列规定：
（一）维护网络安全，遵守网络秩序；
（二）不编造、发布、传播低俗、淫秽、暴力、危害国家安全和公共秩序等信息和网络谣言；
（三）尊重他人隐私，不非法公开他人个人信息；
（四）使用文明语言，拒绝网络暴力；
（五）其他网络文明行为规范。
-/

/- 第（四）项网络用语和网络暴力规范。。使用文明语言，拒绝网络暴力。 -/
def onlineConductCompliance (civilLanguage rejectsOnlineAbuse : Bool) : Bool :=
  civilLanguage && rejectsOnlineAbuse

theorem accepting_abuse_fails_online_conduct_rule (civilLanguage : Bool) : onlineConductCompliance civilLanguage false = false := by
  cases civilLanguage <;> rfl

example : onlineConductCompliance true true = true := rfl
example : onlineConductCompliance true false = false := rfl

/- 原文
第十九条　公民应当践行绿色发展理念，倡导下列文明健康绿色环保的生活方式和行为：
（一）节约水、电、气等资源；
（二）优先选择乘坐、使用公共交通工具或者非机动车出行；
（三）优先使用节能电器、节水器具等绿色产品；
（四）优先使用可循环利用产品，减少使用一次性用品；
（五）爱惜粮食，合理点餐，节约用餐；
（六）移风易俗，节俭办理节庆、婚丧嫁娶、祭扫等事宜；
（七）其他文明健康绿色环保的生活方式和行为。
-/

/- 第（二）项倡导的出行方式。。倡导优先选择公共交通工具或者非机动车出行。 -/
def encouragedTravel (publicTransport nonMotorVehicle : Bool) : Bool :=
  publicTransport || nonMotorVehicle

theorem non_motor_travel_is_encouraged (publicTransport : Bool) :
    encouragedTravel publicTransport true = true := by
  cases publicTransport <;> rfl

example : encouragedTravel false true = true := rfl
example : encouragedTravel false false = false := rfl

/- 原文
第二十条　公民应当弘扬社会正气，倡导参与下列文明行为：
（一）参加抢险救灾救人、依法制止违法犯罪等见义勇为行为；
（二）无偿献血和依法捐献造血干细胞、人体组织、人体器官、遗体；
（三）参加扶老、助残、济困、助学、赈灾、医疗救助等慈善公益、志愿服务活动；
（四）其他弘扬社会正气的文明行为。
-/

/- 第（三）项倡导参与的扶老和助学活动。。倡导参与扶老、助学等慈善公益和志愿服务。 -/
def encouragedService (elderlySupport educationSupport : Bool) : Bool :=
  elderlySupport || educationSupport

theorem education_support_is_encouraged (elderlySupport : Bool) :
    encouragedService elderlySupport true = true := by
  cases elderlySupport <;> rfl

example : encouragedService true false = true := rfl
example : encouragedService false false = false := rfl

/- 原文
第三十八条　违反本条例实施不文明行为，当事人自愿参加社会服务的，可以依法从轻、减轻或者不予行政处罚。
-/

/- 自愿参加社会服务时适用从轻、减轻或者不予行政处罚的条件。。违反本条例实施不文明行为的当事人自愿参加社会服务时，可以依法从轻、减轻或者不予行政处罚。 -/
def serviceBasedPenaltyDiscretion (violatesRegulation participates voluntary lawful : Bool) : Bool :=
  violatesRegulation && participates && voluntary && lawful

theorem involuntary_service_does_not_trigger_rule (lawful : Bool) :
    serviceBasedPenaltyDiscretion true true false lawful = false := rfl

example : serviceBasedPenaltyDiscretion true true true true = true := rfl
example : serviceBasedPenaltyDiscretion true false true true = false := rfl

end LocalLaw.«新疆维吾尔自治区».«博尔塔拉蒙古自治州».«博尔塔拉蒙古自治州文明行为促进条例»
