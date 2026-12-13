import Std

/- 《晋中市禁止燃放烟花爆竹规定》
晋中市人民代表大会常务委员会 · 索引公布日 2018-01-23，施行日 2018-01-23
https://flk.npc.gov.cn/detail?id=ff808081713927d10171527187821476
-/

namespace LocalLaw.«山西省».«晋中市».«晋中市禁止燃放烟花爆竹规定»

/- 原文
第八条　本市各级人民政府及其有关部门应当组织开展禁止燃放烟花爆竹的宣传活动。
新闻媒体应当做好禁止燃放烟花爆竹的公益宣传。
学校和未成年人的监护人应当对未成年人开展禁止燃放烟花爆竹的教育。
鼓励社会组织和个人参与禁止燃放烟花爆竹志愿服务活动。
-/

/- 第一、二款的公益宣传职责。区分本市政府及其有关部门的组织职责和新闻媒体的公益宣传职责 -/
inductive PublicityActor where
  | localGovernment | relevantDepartment | newsMedia | other

inductive PublicityDuty where
  | organizeCampaign | publicInterestPublicity

def publicityDutyApplies : PublicityActor → PublicityDuty → Bool
  | .localGovernment, .organizeCampaign => true
  | .relevantDepartment, .organizeCampaign => true
  | .newsMedia, .publicInterestPublicity => true
  | _, _ => false

theorem mediaPublicityRole :
    publicityDutyApplies .newsMedia .publicInterestPublicity = true ∧
      publicityDutyApplies .newsMedia .organizeCampaign = false := by decide

example : publicityDutyApplies .relevantDepartment .organizeCampaign = true := rfl
example : publicityDutyApplies .other .publicInterestPublicity = false := rfl

/- 原文
第十条　社区居民委员会、村民委员会、业主委员会，可以根据本规定就禁止燃放烟花爆竹事项制定公约，并组织监督实施。
-/

/- 公约制定权限。居民委员会、村民委员会和业主委员会可依据本规定就相关事项制定公约 -/
inductive CovenantActor where
  | residentsCommittee | villagersCommittee | ownersCommittee | other

def mayAdoptCovenant (actor : CovenantActor) (basedOnProvision relevantTopic : Bool) :
    Bool :=
  match actor with
  | .residentsCommittee | .villagersCommittee | .ownersCommittee =>
      basedOnProvision && relevantTopic
  | .other => false

theorem communityCovenantNeedsBasis (actor : CovenantActor) (relevantTopic : Bool) :
    mayAdoptCovenant actor false relevantTopic = false := by
  cases actor <;> rfl

example : mayAdoptCovenant .ownersCommittee true true = true := rfl
example : mayAdoptCovenant .villagersCommittee true false = false := rfl

end LocalLaw.«山西省».«晋中市».«晋中市禁止燃放烟花爆竹规定»


/- 《晋中市禁止燃放烟花爆竹规定》
晋中市人民代表大会常务委员会 · 索引公布日 2018-01-23，施行日 2018-01-23
https://flk.npc.gov.cn/detail?id=ff808081713927d10171527187821476
-/

namespace LocalLaw.«山西省».«晋中市».«晋中市禁止燃放烟花爆竹规定».Extra2

/- 原文
第二条　本规定所称烟花爆竹，是指烟花爆竹制品和用于生产烟花爆竹的民用黑火药、烟火药、引火线等物品。
-/

/- 法定物品分类。烟花爆竹制品和已归入法定范围的生产用物品纳入定义。 -/
def statutoryFireworks (finishedProduct coveredProductionItem : Bool) : Bool :=
  finishedProduct || coveredProductionItem

theorem finishedProductIncluded : statutoryFireworks true false = true := by decide
example : statutoryFireworks false true = true := by decide
example : statutoryFireworks false false = false := by decide

/- 原文
第四条　禁止在晋中市中心城区燃放烟花爆竹，中心城区范围为：东至环城东路，南至环城南路，西至108国道，北至太旧高速公路。
-/

/- 中心城区内的燃放禁令。以条文四至界定的中心城区为输入，中心城区内的燃放受到本条禁止。 -/
def centralAreaProhibition (inCentralArea lightingFireworks : Bool) : Bool :=
  inCentralArea && lightingFireworks

theorem otherActivityOutsideRule : centralAreaProhibition true false = false := by decide
example : centralAreaProhibition true true = true := by decide
example : centralAreaProhibition false true = false := by decide

/- 原文
第五条　本市行政区域内，下列地点禁止燃放烟花爆竹：
(一)文物保护单位;
(二)汽车站、火车站、轻轨站等交通枢纽以及铁路线路安全保护区内;
(三)易燃易爆物品生产、储存、经营单位;
(四)输变电设施安全保护区内;
(五)医疗机构、幼儿园、学校、敬老院；
(六)城市主次干道、桥梁和地下空间;
(七)风景名胜区和林地、公共绿地、苗圃等重点防火区;
(八)商场、集贸市场、文化娱乐场所等人员密集场所。
-/

/- 市域内指定场所的燃放禁令。市行政区域内落入任一法定场所类别的地点适用燃放禁令。 -/
inductive Place where
  | culturalRelic | transportOrRailZone | flammableBusiness | electricalZone
  | careOrEducation | roadBridgeOrUnderground | scenicOrFirePrevention | crowded | other

def placeProhibition (inMunicipality : Bool) (place : Place) : Bool :=
  inMunicipality && (match place with
    | .other => false
    | _ => true)

theorem outsideMunicipalityExcluded (place : Place) : placeProhibition false place = false := by rfl
example : placeProhibition true .culturalRelic = true := by decide
example : placeProhibition true .other = false := by decide

/- 原文
第七条　在禁止燃放烟花爆竹区域和地点，任何单位和个人不得生产、储存、运输、销售烟花爆竹。
-/

/- 禁放地区内的经营及相关行为。禁放区域、地点内，单位和个人均不得生产、储存、运输或销售烟花爆竹。 -/
inductive Activity where
  | production | storage | transport | sales | other

def tradeProhibition (prohibitedArea : Bool) (_isOrganization : Bool) (activity : Activity) : Bool :=
  prohibitedArea && (match activity with
    | .other => false
    | _ => true)

theorem salesBanForEitherActor (isOrganization : Bool) :
    tradeProhibition true isOrganization .sales = true := by rfl
example : tradeProhibition true false .transport = true := by decide
example : tradeProhibition false true .storage = false := by decide

/- 原文
第九条　任何人均有权对违法生产、储存、运输、销售、燃放烟花爆竹的行为进行劝阻或举报。
-/

/- 公众劝阻及举报权。对已认定违法且属于法定五类的行为，任何人均可劝阻或举报。 -/
inductive Conduct where
  | production | storage | transport | sales | lighting | other

inductive Response where
  | discourage | report | other

def publicResponse (unlawful : Bool) (conduct : Conduct) (response : Response) : Bool :=
  unlawful && (match conduct with
    | .other => false
    | _ => true) && (match response with
    | .other => false
    | _ => true)

theorem publicResponseToUnlawfulLighting :
    publicResponse true .lighting .discourage = true ∧
    publicResponse true .lighting .report = true := by decide
example : publicResponse true .production .report = true := by decide
example : publicResponse false .lighting .report = false := by decide

end LocalLaw.«山西省».«晋中市».«晋中市禁止燃放烟花爆竹规定».Extra2
