import Std

/- 《临汾市禁止燃放烟花爆竹规定》
临汾市人民代表大会常务委员会 · 索引公布日 2017-10-01，施行日 2017-10-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d0f1b703e
-/

namespace LocalLaw.«山西省».«临汾市».«临汾市禁止燃放烟花爆竹规定»

/- 原文
第八条　市、县（市、区）人民政府应当加强对禁止燃放烟花爆竹工作的组织领导，统筹协调禁止燃放烟花爆竹工作中的重大事项。
市、县（市、区）人民政府公安部门是禁止燃放烟花爆竹工作的主管部门，安全生产监督管理、环境保护、质量技术监督、工商行政管理、住房保障和城乡建设等有关部门按照各自职责，做好相关工作。
居民委员会、村民委员会、物业服务机构等应当配合有关部门做好禁止燃放烟花爆竹工作。
-/

/- 居民委员会、村民委员会及物业服务机构。对属于本规定工作的事项，上述主体负有配合有关部门的义务 -/
inductive CommunityBody where
  | residentsCommittee | villagersCommittee | propertyService | individual

def owesCooperation (withinScope : Bool) (body : CommunityBody) : Bool :=
  withinScope && (match body with
  | .residentsCommittee | .villagersCommittee | .propertyService => true
  | .individual => false)

theorem listedCommunityBodiesCooperate (withinScope : Bool) :
    owesCooperation withinScope .residentsCommittee = withinScope ∧
    owesCooperation withinScope .villagersCommittee = withinScope ∧
    owesCooperation withinScope .propertyService = withinScope := by
  cases withinScope <;> decide

example : owesCooperation true .propertyService = true := by decide
example : owesCooperation false .villagersCommittee = false := by decide

/- 原文
第九条　本市各级人民政府及其有关部门应当开展禁止燃放烟花爆竹的宣传教育活动。
广播、电视、报刊、互联网等媒体单位应当开展禁止燃放烟花爆竹的公益宣传。
学校和未成年人的监护人应当对未成年人开展禁止燃放烟花爆竹的教育。
-/

/- 学校与未成年人监护人的教育义务。学校及未成年人监护人应对未成年人开展本条所指的教育 -/
inductive EducationActor where
  | school | guardian | media

def owesMinorEducation (audienceIsMinor : Bool) (actor : EducationActor) : Bool :=
  audienceIsMinor && (match actor with
  | .school | .guardian => true
  | .media => false)

theorem schoolAndGuardianEducateMinors (audienceIsMinor : Bool) :
    owesMinorEducation audienceIsMinor .school = audienceIsMinor ∧
    owesMinorEducation audienceIsMinor .guardian = audienceIsMinor := by
  cases audienceIsMinor <;> decide

example : owesMinorEducation true .guardian = true := by decide
example : owesMinorEducation false .school = false := by decide

end LocalLaw.«山西省».«临汾市».«临汾市禁止燃放烟花爆竹规定»


/- 《临汾市禁止燃放烟花爆竹规定》
临汾市人民代表大会常务委员会 · 索引公布日 2017-10-01，施行日 2017-10-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d0f1b703e
-/

namespace LocalLaw.«山西省».«临汾市».«临汾市禁止燃放烟花爆竹规定».Extra2

/- 原文
第二条　本规定所称烟花爆竹，是指用火药制成的，能产生烟光、声响的各种烟花、鞭炮和礼花弹等制品。
-/

/- 法规术语范围。按原文列举烟花、鞭炮和礼花弹等制品，并以原文所述材料和效果作为定义条件。 -/
def withinFireworksDefinition (listedOrSimilar statedMaterial statedEffect : Bool) : Bool :=
  listedOrSimilar && statedMaterial && statedEffect

theorem productCategoryAloneInsufficient (effect : Bool) :
    withinFireworksDefinition true false effect = false := by
  rfl

example : withinFireworksDefinition true true true = true := by decide
example : withinFireworksDefinition true true false = false := by decide

/- 原文
第四条　禁止在临汾市中心城区燃放烟花爆竹，中心城区范围为：东至东外环—108国道、南至南外环—108国道、西至公路西环（临夏线）、北至公路北环—108国道，含上述四条道路。
前款规定以外的行政区域，禁止燃放烟花爆竹的范围，由所在地县级人民政府确定。
-/

/- 禁放区域。中心城区及四条边界道路一并禁放，其他行政区域的禁放范围由所在地县级政府确定。 -/
def districtProhibition (insideCenter boundaryRoad countyDesignated : Bool) : Bool :=
  insideCenter || boundaryRoad || countyDesignated

theorem boundaryRoadIncluded (countyDesignated : Bool) :
    districtProhibition false true countyDesignated = true := by rfl

example : districtProhibition false false true = true := by decide
example : districtProhibition false false false = false := by decide

/- 原文
第五条　在本规定第四条规定以外的下列地点，禁止燃放烟花爆竹：
（一）文物保护单位；
（二）车站、飞机场等交通枢纽以及铁路线路安全保护区内；
（三）易燃易爆物品生产、储存单位；
（四）输变电设施安全保护区内；
（五）医疗机构、敬老机构、学校、幼儿园；
（六）山林、草原等重点防火区；
（七）市、县（市、区）人民政府规定的其他禁止燃放地点。
有关单位应当在前款规定的禁放地点设置明显的禁放烟花爆竹标志。
-/

/- 额外禁放地点和标志。第四条以外列举七类地点禁放，有关单位应设置明显标志。 -/
inductive SiteKind where
  | protectedCulturalSite | transitOrRailProtectionArea | flammableOrExplosiveFacility
  | powerProtectionArea | medicalCareOrEducation | priorityFirePreventionArea
  | otherGovernmentDesignated | unlisted
  deriving DecidableEq

def additionalSiteProhibition (outsideArticleFour : Bool) (kind : SiteKind) : Bool :=
  outsideArticleFour && !(kind == .unlisted)

def signRequiredAtAdditionalSite (outsideArticleFour : Bool) (kind : SiteKind) : Bool :=
  additionalSiteProhibition outsideArticleFour kind

theorem listedOutsideSiteRequiresSign :
    signRequiredAtAdditionalSite true .protectedCulturalSite = true := by decide

example : signRequiredAtAdditionalSite true .otherGovernmentDesignated = true := by decide
example : signRequiredAtAdditionalSite false .protectedCulturalSite = false := by decide

/- 原文
第六条　重污染天气预警期间，在本市行政区域内，禁止燃放烟花爆竹。
-/

/- 重污染天气期间禁放。重污染天气预警期间，全市行政区域内禁放。 -/
def alertProhibition (withinCity alertInEffect : Bool) : Bool :=
  withinCity && alertInEffect

theorem alertProhibitsInsideCity : alertProhibition true true = true := by decide

example : alertProhibition true false = false := by decide
example : alertProhibition false true = false := by decide

/- 原文
第七条　在禁止燃放烟花爆竹区域和地点，任何单位和个人不得生产、经营、储存、运输烟花爆竹。
-/

/- 禁放区域和地点的活动禁令。在禁放区域和地点，任何单位和个人不得生产、经营、储存、运输烟花爆竹。 -/
inductive Activity where
  | production | business | storage | transport | other
  deriving DecidableEq

def prohibitedActivity (restrictedPlace : Bool) (activity : Activity) : Bool :=
  restrictedPlace && !(activity == .other)

theorem listedActivitiesProhibitedInRestrictedPlace :
    prohibitedActivity true .production = true ∧ prohibitedActivity true .business = true ∧
    prohibitedActivity true .storage = true ∧ prohibitedActivity true .transport = true := by
  decide

example : prohibitedActivity false .transport = false := by decide
example : prohibitedActivity true .other = false := by decide

end LocalLaw.«山西省».«临汾市».«临汾市禁止燃放烟花爆竹规定».Extra2
