import Std

/- 《焦作市文明行为促进条例》
焦作市人民代表大会常务委员会 · 索引公布日 2022-08-18，施行日 2022-10-01
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838318c6b45623
-/

namespace LocalLaw.«河南省».«焦作市».«焦作市文明行为促进条例»

/- 原文
第十三条　经营者应当文明经营，自觉遵守下列行为：
（一）诚信经营，不得欺诈、诱导或者强制消费；
（二）不得违规占用城市公共场所摆摊经营、兜售物品；
（三）不得泄漏或者不正当使用在经营活动中知悉的商业秘密和个人信息；
（四）营运车辆、宾馆、餐饮经营者不得在火车站、汽车站出站口或者景区招揽客人；
（五）法律、法规的其他规定。
-/

/- 特定行业经营者在所列场所招揽客人。营运车辆、宾馆或餐饮经营者不得在火车站或汽车站出站口或者景区招揽客人。 -/
def prohibitedSolicitation (transport hotel restaurant railExit coachExit scenic solicits : Bool) : Bool :=
  (transport || hotel || restaurant) && (railExit || coachExit || scenic) && solicits

theorem restaurantSolicitationAtCoachExitProhibited (transport hotel railExit scenic : Bool) :
    prohibitedSolicitation transport hotel true railExit true scenic true = true := by
  simp [prohibitedSolicitation]

example : prohibitedSolicitation false true false false false true true = true := by decide
example : prohibitedSolicitation false true false false false false true = false := by decide

/- 原文
第二十三条　新闻媒体应当积极宣传文明行为规范，刊播公益广告，报道先进典型，曝光不文明行为，营造全社会自觉践行文明行为的氛围。
公交站亭、公共汽车和建设工地围挡等载体应当按照规定发布公益广告，宣传促进文明行为。
鼓励单位和个人创作、传播有益于文明行为促进的文学艺术、自然科学和社会科学等作品，普及文明行为规范。
-/

/- 列举载体的公益广告发布义务。公交站亭、公共汽车和建设工地围挡应当按照规定发布公益广告。 -/
def carrierRequiresPublicServiceAds (busShelter bus constructionHoarding : Bool) : Bool :=
  busShelter || bus || constructionHoarding

theorem constructionHoardingRequiresPublicServiceAds (busShelter bus : Bool) :
    carrierRequiresPublicServiceAds busShelter bus true = true := by
  simp [carrierRequiresPublicServiceAds]

example : carrierRequiresPublicServiceAds true false false = true := by decide
example : carrierRequiresPublicServiceAds false false false = false := by decide

end LocalLaw.«河南省».«焦作市».«焦作市文明行为促进条例»


/- 《焦作市文明行为促进条例》
焦作市人民代表大会常务委员会 · 索引公布日 2022-08-18，施行日 2022-10-01
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838318c6b45623
-/

namespace LocalLaw.«河南省».«焦作市».«焦作市文明行为促进条例».Extra18

/- 原文
第十八条　遇自然灾害、事故灾难等突发事件，服从现场指挥，配合应急处置，有序疏散，不聚集、不围观；不得编造、传播有关突发事件事态发展或者应急处置工作的虚假信息。
鼓励单位、个人开展应急救护、逃生避险知识和技能宣传教育活动，提高公民预防、避险、自救、互救和减灾能力。
-/

/- 两款。突发事件时服从现场指挥、配合应急处置、有序疏散，不聚集、不围观，并不得编造或传播有关事态发展或应急处置工作的虚假信息。 鼓励单位和个人开展应急救护、逃生避险知识与技能的宣传教育，以提高公民预防、避险、自救、互救和减灾能力。 -/
def emergencyConduct (emergency : Bool) ( obeyCommand : Bool) ( cooperate : Bool) ( evacuateOrderly : Bool) ( avoidGathering : Bool) ( avoidWatching : Bool) ( avoidFabrication : Bool) ( avoidDissemination : Bool) : Bool :=
  !emergency || (obeyCommand && cooperate && evacuateOrderly && avoidGathering && avoidWatching && avoidFabrication && avoidDissemination)

theorem emergencyConduct_when_applicable ( obeyCommand : Bool) ( cooperate : Bool) ( evacuateOrderly : Bool) ( avoidGathering : Bool) ( avoidWatching : Bool) ( avoidFabrication : Bool) ( avoidDissemination : Bool) :
    emergencyConduct true obeyCommand cooperate evacuateOrderly avoidGathering avoidWatching avoidFabrication avoidDissemination = true ↔ obeyCommand = true ∧ cooperate = true ∧ evacuateOrderly = true ∧ avoidGathering = true ∧ avoidWatching = true ∧ avoidFabrication = true ∧ avoidDissemination = true := by
  simp [emergencyConduct, Bool.and_eq_true, and_assoc]

example : emergencyConduct true true true true true true true true = true := by decide
example : emergencyConduct true true true true true true true false = false := by decide
example : emergencyConduct false true true true true true true false = true := by decide

inductive emergencyEducationActor where
  | unit
  | individual
  | other

inductive emergencyEducationActivity where
  | firstAidEducation
  | escapeAndRiskEducation
  | other

def emergencyEducation (emergencyeducationActor : emergencyEducationActor) (activity : emergencyEducationActivity) : Bool :=
  match emergencyeducationActor, activity with
  | .unit, .firstAidEducation => true
  | .unit, .escapeAndRiskEducation => true
  | .individual, .firstAidEducation => true
  | .individual, .escapeAndRiskEducation => true
  | _, _ => false

theorem emergencyEducation_matching_actor_needed (activity : emergencyEducationActivity) :
    emergencyEducation .other activity = false := by
  cases activity <;> rfl

example : emergencyEducation .unit .firstAidEducation = true := by decide
example : emergencyEducation .unit .other = false := by decide

/- 原文
第十九条　鼓励单位、个人开展爱国主义、革命传统教育和拥军优属等活动，营造爱护红色文化遗存、尊崇革命英雄人物、传承红色基因的社会氛围，弘扬"特别能战斗"精神。
挖掘和利用农业农耕文化、治黄兴水文化、历史名人文化、太极功夫文化等特色资源，依托焦作山水，打造高能级文旅。
-/

/- 第一款及第二款的文旅发展方向。鼓励单位和个人开展爱国主义、革命传统教育和拥军优属等活动，营造爱护红色文化遗存、尊崇革命英雄、传承红色基因的社会氛围，弘扬特别能战斗精神。第二款列出特色资源挖掘利用、依托焦作山水及文旅发展方向。 -/
inductive patrioticActivityActor where
  | unit
  | individual
  | other

inductive patrioticActivityActivity where
  | patriotismEducation
  | revolutionaryTraditionEducation
  | supportMilitaryFamilies
  | other

def patrioticActivity (patrioticactivityActor : patrioticActivityActor) (activity : patrioticActivityActivity) : Bool :=
  match patrioticactivityActor, activity with
  | .unit, .patriotismEducation => true
  | .unit, .revolutionaryTraditionEducation => true
  | .unit, .supportMilitaryFamilies => true
  | .individual, .patriotismEducation => true
  | .individual, .revolutionaryTraditionEducation => true
  | .individual, .supportMilitaryFamilies => true
  | _, _ => false

theorem patrioticActivity_matching_actor_needed (activity : patrioticActivityActivity) :
    patrioticActivity .other activity = false := by
  cases activity <;> rfl

example : patrioticActivity .unit .patriotismEducation = true := by decide
example : patrioticActivity .unit .other = false := by decide

def culturalTourismDirection (developLocalResources useLocalLandscapes buildCulturalTourism : Bool) : Bool :=
  developLocalResources && useLocalLandscapes && buildCulturalTourism

theorem direction_requires_local_resources (landscapes tourism : Bool) :
    culturalTourismDirection false landscapes tourism = false := rfl

example : culturalTourismDirection true true true = true := by decide
example : culturalTourismDirection true false true = false := by decide

end LocalLaw.«河南省».«焦作市».«焦作市文明行为促进条例».Extra18
