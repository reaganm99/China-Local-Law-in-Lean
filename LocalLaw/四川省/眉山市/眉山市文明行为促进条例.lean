import Std

/- 《眉山市文明行为促进条例》
眉山市人民代表大会常务委员会 · 索引公布日 2020-08-07，施行日 2020-08-07
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dabcf51a05ea
-/

namespace LocalLaw.«四川省».«眉山市».«眉山市文明行为促进条例»

/- 原文
第三条　文明行为促进工作坚持党委领导、政府负责、社会参与，法治与德治相结合，倡导与规范相结合，奖励与惩戒相结合的原则。
-/

/- 文明行为促进原则。以三方分工和三项结合共同检验原则要素 -/
def meetsCivicPrinciples (party government society lawAndEthics guidanceAndRules rewardsAndDiscipline : Bool) :
    Bool := party && government && society && lawAndEthics && guidanceAndRules && rewardsAndDiscipline

theorem publicParticipationRequired (p g l n r : Bool) :
    meetsCivicPrinciples p g false l n r = false := by cases p <;> cases g <;> rfl

example : meetsCivicPrinciples true true true true true true = true := by decide
example : meetsCivicPrinciples true true false true true true = false := by decide

/- 原文
第五条　市、区县精神文明建设工作机构具体负责本区域内文明行为促进工作的指导、协调、监督、评估等工作。
-/

/- 精神文明建设工作机构职责。按行政区域匹配市或区县精神文明建设工作机构的职责 -/
inductive CivicOffice where
  | city
  | district (districtId : Nat)

inductive CivicDuty where
  | guidance | coordination | supervision | evaluation

def civicDuties (office : CivicOffice) (districtId : Nat) : List CivicDuty :=
  let duties := [.guidance, .coordination, .supervision, .evaluation]
  match office with
  | .city => duties
  | .district id => if id = districtId then duties else []

theorem districtMandateStaysLocal (id target : Nat) (different : id ≠ target) :
    civicDuties (.district id) target = [] := by simp [civicDuties, different]

example : (civicDuties (.district 2) 2).length = 4 := by decide
example : (civicDuties (.district 2) 3).isEmpty = true := by decide

/- 原文
第九条　鼓励下列行为：
（一）为东坡文化节等重大节庆活动以及本市承办的国际国内会议、赛事提供志愿服务，为开放发展的城市形象增光添彩。
（二）参加文明创建、社区共治共享、环境保护、社会治理等各类志愿服务活动。
（三）参加慈善捐赠、扶贫、助残、救孤、济困以及扶老、助学、助医等公益活动。
（四）实施与自身能力相符的见义勇为行为。
（五）救助自然灾害、事故灾难和公共卫生事件等突发事件造成的损害。
（六）参加无偿献血，依法捐献造血干细胞、人体器官（组织）、遗体等活动。
-/

/- 节庆会议赛事和社区志愿服务。建模前两项的志愿服务鼓励规则 -/
inductive CivicVolunteerActivity where
  | majorFestival | meeting (cityHosted : Bool) | competition (cityHosted : Bool)
  | civicDevelopment | community | environment | socialGovernance

def listedVolunteeringEncouraged : CivicVolunteerActivity → Bool
  | .meeting cityHosted | .competition cityHosted => cityHosted
  | .majorFestival | .civicDevelopment | .community | .environment | .socialGovernance => true

theorem hostedMeetingVolunteeringEncouraged :
    listedVolunteeringEncouraged (.meeting true) = true := by decide

example : listedVolunteeringEncouraged .environment = true := by decide
example : listedVolunteeringEncouraged (.competition false) = false := by decide

/- 原文
第十一条　公民应当遵守下列行为规范：
（一）在城市、集镇建成区开展广场舞、打陀螺等健身娱乐活动应当遵守相关管理规定，不得发出超出国家标准的噪声，不得影响正常公共秩序。
（二）遵守学校、医院、图书馆等噪音敏感建筑物相关环境秩序规定，控制音量、保持安静。
（三）商铺、摊贩等商业活动经营者应当遵守市容和环境卫生管理规定，保持经营场所、摊点卫生、整洁，不得使用高音广播喇叭或者采用其他发出高噪声的方法招揽顾客。
（四）使用家用电器、乐器或者进行其他家庭室内娱乐活动时，应当控制音量或者采取其他有效措施，避免干扰周边居民正常生活。
（五）遵守物业管理规定及业主大会的决定，规范车辆停放，不得在绿地、楼道、走廊等公共区域堆放物品。
（六）遵守消防安全规定，在小区内使用电动车充电装置，应当配合物业服务企业做好安全防范，避免火灾事故。
（七）保持房前屋后卫生、整洁，按照规定分类投放生活垃圾，及时消除苍蝇、蚊子、老鼠、蟑螂等病媒生物，防止传染病发生。
（八）按照规定圈养家禽家畜，及时清理畜禽粪便并进行无害化处理。
（九）遵守森林防火规定，积极参加植树造林活动，保护森林资源。
（十）遵守禁止吸烟的规定。
（十一）农村居民应当传承和发扬农村优秀传统文化，遵守村规民约，树立文明乡风，建设美丽宜居乡村。
-/

/- 公共健身娱乐活动。仅建模城市和集镇建成区健身娱乐活动的管理、噪声与公共秩序要求 -/
def publicFitnessComplies (builtUpArea followsManagement withinNoiseStandard orderUndisturbed : Bool) :
    Bool := !builtUpArea || (followsManagement && withinNoiseStandard && orderUndisturbed)

theorem excessNoiseFailsPublicFitnessRule (management order : Bool) :
    publicFitnessComplies true management false order = false := by cases management <;> rfl

example : publicFitnessComplies true true true true = true := by decide
example : publicFitnessComplies true true true false = false := by decide

end LocalLaw.«四川省».«眉山市».«眉山市文明行为促进条例»
