import Std

/- 《呼伦贝尔市文明行为促进条例》
呼伦贝尔市人民代表大会常务委员会 · 索引公布日 2020-12-14，施行日 2021-03-01
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b710d624d07e2
-/

namespace LocalLaw.«内蒙古自治区».«呼伦贝尔市».«呼伦贝尔市文明行为促进条例»

/- 原文
第十三条　维护交通秩序，文明安全出行，应当自觉遵守下列规定：
驾驶机动车行经人行横道时，应当减速行驶，遇行人正在通行时，应当停车避让；
驾驶机动车和非机动车时，不拨打、接听手持电话，不浏览电子设备，不向车外抛洒物品；
机动车应当按照规定使用灯光和喇叭，在医院、学校、居住（办公）区等噪声敏感区域和敏感时段不鸣笛；
驾驶机动车应当主动避让执行紧急任务的救护车、警车、消防车、工程抢险车等特殊车辆；
驾驶机动车通过积水路段时，应当减速慢行，防止积水溅起，妨碍他人通行；
驾驶非机动车时，应当按照交通信号灯指示通行，不违反规定进入机动车道、人行道行驶，不双手离把或者手中持物，不违反规定载人、载物，不逆向、超速行驶；
乘坐公共交通工具，不干扰驾驶员安全行车和抢占座位，主动为老、幼、病、残、孕等需要帮助的乘客让座；
公交车、出租车和网约车驾驶人应当文明待客、规范服务，保持车辆干净整洁，上下客时依规有序停靠，不得甩客、欺客和拒载；
其他维护交通秩序、文明安全出行的规定。
-/

/- 机动车通过人行横道。行经人行横道须减速，有行人正在通行时还须停车避让。 -/
def crosswalkCompliance (atCrosswalk pedestrianCrossing slowed stoppedToYield : Prop) : Prop :=
  atCrosswalk → slowed ∧ (pedestrianCrossing → stoppedToYield)

theorem pedestrianCrossingRequiresBoth (slowed stoppedToYield : Prop) :
    crosswalkCompliance True True slowed stoppedToYield ↔ slowed ∧ stoppedToYield := by
  simp [crosswalkCompliance]

example : crosswalkCompliance True False True False := by unfold crosswalkCompliance; decide
example : ¬ crosswalkCompliance True True True False := by unfold crosswalkCompliance; decide

/- 原文
第二十条　下列不文明行为列入重点治理范围：
组织广场舞、露天表演及其他文体娱乐活动时，使用音响器材产生超过规定排放标准的噪声，干扰他人工作、学习、生活的；
在禁止吸烟场所（区域）吸烟，在非禁止吸烟场所（区域）吸烟时不合理避开他人的；
在建筑物、构筑物的外墙、楼道、楼梯和树木、电线杆、户外管线及其他户外设施上违法张贴、涂写、刻画的；
在城市道路、公园、广场、住宅小区等场所散发商业广告的；
从建筑物、构筑物等高空场所向外抛掷物品，影响环境卫生和公共安全的；
擅自设置停车障碍，私占公共停车位的；
大声喧哗、争吵谩骂、使用低俗语言的；
随地吐痰、便溺，乱扔果皮、包装物、纸屑、烟蒂、口香糖等废弃物的；
不爱护花草树木，践踏草坪、采摘花果、攀折树枝的；
行人通过路口时嬉戏、低头看手机，遇礼让车辆故意拖延时间扰乱交通秩序，横过道路不走人行横道，翻越道路隔离设施的；
停放机动车和非机动车不服从管理，妨碍其他车辆、行人通行，占用盲人通道、无障碍坡道、人行道、健走道和消防、医疗急救等公共通道和应急通道的；
在车道内乞讨、兜售、发送物品等妨碍交通安全的行为的；
在住宅小区物业管理区域停放车辆，堵塞他人车库，占用他人停车位的；
在室外摆放悬挂有碍观瞻或者危害公共安全的物品的；
在建筑内的公用走廊、楼梯间、安全出口非指定区域停放自行车、电动车和为电动车充电等妨碍消防安全、妨碍居民正常出行或者生活的；
其他应当重点治理的不文明行为。
-/

/- 文体娱乐活动音响扰民项。组织文体娱乐活动时使用音响产生超标噪声并干扰他人工作、学习或生活的，列入重点治理。 -/
def priorityEntertainmentNoise
    (organizedEntertainment usedAudio exceededStandard disruptedWork disruptedStudy disruptedLife : Bool) : Bool :=
  organizedEntertainment && usedAudio && exceededStandard &&
    (disruptedWork || disruptedStudy || disruptedLife)

theorem disruptedStudyTriggersPriority (work life : Bool) :
    priorityEntertainmentNoise true true true work true life = true := by
  simp [priorityEntertainmentNoise]

example : priorityEntertainmentNoise true true true false false true = true := by decide
example : priorityEntertainmentNoise true true false true true true = false := by decide

end LocalLaw.«内蒙古自治区».«呼伦贝尔市».«呼伦贝尔市文明行为促进条例»


/- 《呼伦贝尔市文明行为促进条例》
呼伦贝尔市人民代表大会常务委员会 · 索引公布日 2020-12-14，施行日 2021-03-01
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b710d624d07e2
-/

namespace LocalLaw.«内蒙古自治区».«呼伦贝尔市».«呼伦贝尔市文明行为促进条例».Extra25

/- 原文
第二十五条　倡导无偿献血和自愿捐献造血干细胞、人体组织、器官、遗体等行为。
-/

/- 公益倡导的无偿和自愿条件。条文倡导无偿献血及自愿进行列举的捐献 -/
inductive DonationCategory where
  | blood
  | otherListedDonation

def donationEncouraged (category : DonationCategory) (unpaid voluntary : Bool) : Bool :=
  match category with
  | .blood => unpaid
  | .otherListedDonation => voluntary

theorem donationEncouraged_depends_on_category (unpaid voluntary : Bool) :
    donationEncouraged .blood unpaid voluntary = unpaid ∧
      donationEncouraged .otherListedDonation unpaid voluntary = voluntary := by
  exact ⟨rfl, rfl⟩

example : donationEncouraged .blood true true = true := by decide
example : donationEncouraged .otherListedDonation true false = false := by decide

end LocalLaw.«内蒙古自治区».«呼伦贝尔市».«呼伦贝尔市文明行为促进条例».Extra25
