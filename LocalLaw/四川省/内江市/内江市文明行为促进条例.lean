import Std

/- 《内江市文明行为促进条例》
内江市人民代表大会常务委员会 · 索引公布日 2021-10-12，施行日 2021-11-01
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dda84c36d2000
-/

namespace LocalLaw.«四川省».«内江市».«内江市文明行为促进条例»

/- 原文
第四条　市、县（市、区）精神文明建设指导机构统筹推进本区域内文明行为促进工作，负责文明行为促进工作的规划实施、指导协调、检查督促和评估通报。
-/

/- 指导机构工作环节。统筹推进并负责规划实施、指导协调、检查督促和评估通报 -/
def civicCoordination (plan coordinate inspect report : Bool) : Bool := plan && coordinate && inspect && report

theorem civicCoordinationRule (plan coordinate inspect report : Bool) (h : civicCoordination plan coordinate inspect report = true) : plan = true := by
  simp [civicCoordination, Bool.and_eq_true] at h
  exact h.1.1.1

example : civicCoordination true true true true = true := by decide
example : civicCoordination false true true true = false := by decide

/- 原文
第六条　弘扬优秀文化：
（一）弘扬革命文化，传承红色基因，发挥毛泽东主席视察隆昌气矿纪念馆、罗世文烈士史料陈列馆、范长江纪念馆、成渝铁路筑路民工纪念碑等红色资源的作用；
（二）传播和普及中华优秀传统文化，弘扬大千书画艺术、糖业历史文化、牌坊文化，保护和传承资中中型杖头木偶戏、盘破门武术、石坪山歌、牛灯舞等优秀传统地域文化。
-/

/- 文化弘扬的主要工作。传承革命文化并传播优秀传统文化，保护传承地域文化 -/
def culturalPromotion (revolutionary traditional regional : Bool) : Bool := revolutionary && traditional && regional

theorem culturalPromotionRule (revolutionary traditional regional : Bool) (h : culturalPromotion revolutionary traditional regional = true) : revolutionary = true := by
  simp [culturalPromotion, Bool.and_eq_true] at h
  exact h.1.1

example : culturalPromotion true true true = true := by decide
example : culturalPromotion false true true = false := by decide

/- 原文
第七条　弘扬传统美德：
（一）尊老爱幼，勤俭持家，培塑优良家风；
（二）尊师重教，涵养师德，注重学生美德教育；
（三）恪守医德，关爱患者，尊重和配合医务人员；
（四）见义勇为，助人为乐，诚实守信，树立社会正气。
-/

/- 家庭、教育与社会上的美德倡导。提倡良好家风、尊师重教、诚实守信与助人 -/
def virtuePromotion (family respectForEducation socialIntegrity : Bool) : Bool := family && respectForEducation && socialIntegrity

theorem virtuePromotionRule (family respectForEducation socialIntegrity : Bool) (h : virtuePromotion family respectForEducation socialIntegrity = true) : family = true := by
  simp [virtuePromotion, Bool.and_eq_true] at h
  exact h.1.1

example : virtuePromotion true true true = true := by decide
example : virtuePromotion false true true = false := by decide

/- 原文
第八条　培育文明乡风：
（一）美化、净化乡村，保持房前屋后卫生整洁；
（二）文明祭祀，文明节俭操办婚丧喜庆等事宜；
（三）遵守村规民约，移风易俗，抵制陈规陋习；
（四）崇尚科学，反对封建迷信；
（五）邻里之间守望相助、和谐相处。
-/

/- 村风培育。包括环境卫生、文明节俭办事、村规民约、崇尚科学及邻里互助 -/
def villageCulture (cleanliness frugality communityRules science mutualAid : Bool) : Bool := cleanliness && frugality && communityRules && science && mutualAid

theorem villageCultureRule (cleanliness frugality communityRules science mutualAid : Bool) (h : villageCulture cleanliness frugality communityRules science mutualAid = true) : cleanliness = true := by
  simp [villageCulture, Bool.and_eq_true] at h
  exact h.1.1.1.1

example : villageCulture true true true true true = true := by decide
example : villageCulture false true true true true = false := by decide

/- 原文
第九条　参加公益慈善活动：
（一）为户外劳动者及其他需要帮助的人员提供便利服务；
（二）参与文化教育、公共卫生、生态环保、赛会服务等志愿服务活动；
（三）参与扶贫、济困、扶老、助残、救孤、助学、赈灾、医疗救助等公益活动；
（四）无偿献血，依法捐献人体细胞、人体组织、人体器官、遗体。
-/

/- 便利服务和非医疗志愿服务。可以服务户外劳动者或其他需要帮助者，也可以参与文化教育、生态环保或赛会志愿服务 -/
def civicVolunteering (outdoorWorkers otherPeople cultural environmental event : Bool) : Bool := outdoorWorkers || otherPeople || cultural || environmental || event

theorem civicVolunteeringRule (a b c d : Bool) : civicVolunteering a true b c d = true := by simp [civicVolunteering]

example : civicVolunteering false false true false false = true := by decide
example : civicVolunteering false false false false false = false := by decide

/- 原文
第十条　崇尚绿色健康生活：
（一）节约资源，优先使用节能和可循环利用的产品，推行"光盘行动"，分类投放生活垃圾；
（二）讲究卫生，科学佩戴口罩、勤洗手、常通风、保持社交距离、使用公筷公勺；
（三）全民阅读，全民健身，培育乐观向上良好心态。
-/

/- 节约资源行为。优先选节能和可循环利用产品，倡导光盘并分类投放垃圾 -/
def greenPractice (energySaving recyclable noFoodWaste sortedWaste : Bool) : Bool := energySaving && recyclable && noFoodWaste && sortedWaste

theorem greenPracticeRule (energySaving recyclable noFoodWaste sortedWaste : Bool) (h : greenPractice energySaving recyclable noFoodWaste sortedWaste = true) : energySaving = true := by
  simp [greenPractice, Bool.and_eq_true] at h
  exact h.1.1.1

example : greenPractice true true true true = true := by decide
example : greenPractice false true true true = false := by decide

/- 原文
第十四条　公民应当维护公共环境，遵守下列行为规范：
（一）保护生态环境，爱护森林绿地，不得攀折花草树木、损毁草坪、污染水体，不得在禁止区域垂钓、游泳、露天烧烤等；
（二）净化网络环境，安全、合理使用网络，理性表达、文明互动，拒绝网络暴力，抵制不良信息，不信谣、不传谣、不造谣；
（三）保护环境卫生，不得丢弃、堆放、焚烧垃圾，不得随意倾倒污水污物，不得随地吐痰、便溺，文明如厕；
（四）做好卫生防疫，公共场所咳嗽、打喷嚏时遮掩口鼻，提高防疫意识、落实防疫措施，配合做好检验、隔离、治疗等；
（五）其他应当保护公共环境卫生的行为规范。
-/

/- 公共环境中的生态与卫生规范。损毁草坪、污染水体或者随意倾倒污水污物均触发禁止规范 -/
def environmentViolation (damagedLawn waterPollution arbitraryDumping : Bool) : Bool := damagedLawn || waterPollution || arbitraryDumping

theorem environmentViolationRule (a b : Bool) : environmentViolation true a b = true := by simp [environmentViolation]

example : environmentViolation false true false = true := by decide
example : environmentViolation false false false = false := by decide

/- 原文
第十六条　公民应当维护公共安全，遵守下列行为规范：
（一）不得从建（构）筑物内向外抛掷物品，维护窗台、阳台等设施及物品的安全，防止高空坠物；
（二）不得在公共场所、公共区域堆放杂物、私搭乱建；
（三）不得在建筑物内的公共门厅、疏散走道、电梯间、楼梯间、安全出口处等公共区域停放电动自行车或者为其充电；
（四）不得在禁止区域、禁止时段燃放烟花爆竹；
（五）其他涉及公共安全的行为规范。
-/

/- 公共区域电动自行车管理。禁止在建筑物内公共区域停放电动自行车或为其充电 -/
def ebikeViolation (indoorPublic parked charged : Bool) : Bool := indoorPublic && (parked || charged)

theorem ebikeViolationRule (p : Bool) : ebikeViolation true p true = true := by simp [ebikeViolation]

example : ebikeViolation true false true = true := by decide
example : ebikeViolation false true true = false := by decide

/- 原文
第十七条　重点治理下列不文明行为：
（一）摩托车、非机动车逆行、闯红灯、越过停止线等待交通信号；
（二）摩托车、非机动车在机动车道、绿地、绿道、隔离带、无障碍设施及其他禁止停放区域停放；
（三）行人闯红灯，跨越道路隔离设施，在人行横道上等待交通信号；
（四）损毁公益广告牌、路名牌、公共座椅、道路隔离设施等；
（五）占用、堵塞、封闭疏散通道、安全出口、消防通道等；
（六）在禁止吸烟区域吸烟，在公共场所乱扔烟头；
（七）在非张贴区张贴、刻画、悬挂等；
（八）携带犬只等宠物到禁入场所或者在公共场所不牵绳索、不清理粪便；
（九）其他需要重点治理的不文明行为。
-/

/- 重点治理的行人交通行为。行人闯红灯、跨越道路隔离设施或在人行横道上等候信号均列为重点 -/
def pedestrianPriority (redLight crossedBarrier waitingOnCrosswalk : Bool) : Bool := redLight || crossedBarrier || waitingOnCrosswalk

theorem pedestrianPriorityRule (a b : Bool) : pedestrianPriority a b true = true := by simp [pedestrianPriority]

example : pedestrianPriority false true false = true := by decide
example : pedestrianPriority false false false = false := by decide

/- 原文
第十八条　市、县（市、区）人民政府及有关部门应当按照文明城市标准，科学规划，建设完善，重点维护好下列公共设施：
（一）交通信号灯、道路标识标线、隔离设施等交通设施；
（二）停车场（位）、绿地照明等便民服务设施；
（三）盲道、坡道、厕位、残疾人专用停车泊位和电梯等无障碍设施；
（四）商场、超市、农贸市场和集市市场的卫生、生活等设施；
（五）公厕、垃圾存放清运和污水收集处理等环卫设施，以及环卫工作者临时休息设施；
（六）公园、广场、体育场（馆）、图书馆、文化馆、博物馆、影剧院等公共场所的座椅、卫生、健身等公共服务设施；
（七）防灭火、应急避难等安防应急设施；
（八）其他与文明行为促进有关的公共设施。
-/

/- 公共设施维护工作要求。按文明城市标准开展规划、建设完善并重点维护条文所列普通公共设施 -/
def facilityUpkeep (standard planning construction priorityMaintenance : Bool) : Bool := standard && planning && construction && priorityMaintenance

theorem facilityUpkeepRule (standard planning construction priorityMaintenance : Bool) (h : facilityUpkeep standard planning construction priorityMaintenance = true) : standard = true := by
  simp [facilityUpkeep, Bool.and_eq_true] at h
  exact h.1.1.1

example : facilityUpkeep true true true true = true := by decide
example : facilityUpkeep false true true true = false := by decide

/- 原文
第十九条　国家机关、企事业单位、社会团体开展社会公益宣传；公民、法人和其他组织参与文明教育实践活动；新闻媒体、大众传播媒介发布公益广告。
-/

/- 公益宣传、文明实践及公益广告。机关等开展公益宣传，公民、法人及其他组织参与文明教育实践，传播媒介发布公益广告 -/
def civicRole (actor : Nat) : Option Nat := match actor with | 0 => some 0 | 1 => some 1 | 2 => some 2 | _ => none

theorem civicRoleRule : civicRole 2 = some 2 := rfl

example : civicRole 0 = some 0 := by decide
example : civicRole 3 ≠ some 1 := by decide

end LocalLaw.«四川省».«内江市».«内江市文明行为促进条例»
