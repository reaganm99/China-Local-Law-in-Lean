import Std

/- 《南通市濠河风景名胜区条例》
南通市人民代表大会常务委员会 · 索引公布日 2022-06-08，施行日 2022-07-01
https://flk.npc.gov.cn/detail?id=ff8081818180a12d018193897dac1e02
-/

namespace LocalLaw.«江苏省».«南通市».«南通市濠河风景名胜区条例»

/- 原文
第十七条　风景区内已经建设的各类建（构）筑物和设施，不符合规划要求的，应当按照有关法律、法规有计划地进行改造或者迁出；违法建设的建（构）筑物和设施应当依法予以拆除。
-/

/- 风景区既有建（构）筑物和设施。区内既有对象不符合规划要求时触发有计划改造或迁出的要求。违法建设依法拆除属于本款另外规定的义务。 -/
def planningRemedyRequired (inScenicArea alreadyBuilt compliesWithPlan : Bool) : Bool :=
  inScenicArea && alreadyBuilt && !compliesWithPlan

theorem compliantExistingNeedsNoPlanningRemedy :
    planningRemedyRequired true true true = false := by decide

example : planningRemedyRequired true true false = true := by decide
example : planningRemedyRequired false true false = false := by decide
example : planningRemedyRequired true false false = false := by decide

/- 原文
第二十一条　风景区内具备条件的公园、名人故居、历史遗址、文博场馆、体育场馆等场所应当向公众开放。
风景区核心景区内的公共绿地、广场、道路等应当对公众开放，任何单位和个人不得擅自围圈、封堵。
-/

/- 风景区场所向公众开放。风景区内本条第一款所列类型且具备开放条件的场所应当向公众开放，核心景区内的公共绿地、广场、道路等亦应当开放。 -/
def publicOpeningRequired
    (inScenicArea listedVenue meetsOpeningConditions inCore publicSpace : Bool) : Bool :=
  inScenicArea && ((listedVenue && meetsOpeningConditions) || (inCore && publicSpace))

theorem corePublicSpaceRequiresOpening (listedVenue meetsOpeningConditions : Bool) :
    publicOpeningRequired true listedVenue meetsOpeningConditions true true = true := by
  cases listedVenue <;> cases meetsOpeningConditions <;> decide

example : publicOpeningRequired true true true false false = true := by decide
example : publicOpeningRequired true true false false false = false := by decide
example : publicOpeningRequired true false false true false = false := by decide

end LocalLaw.«江苏省».«南通市».«南通市濠河风景名胜区条例»


/- 《南通市濠河风景名胜区条例》
南通市人民代表大会常务委员会 · 索引公布日 2022-06-08，施行日 2022-07-01
https://flk.npc.gov.cn/detail?id=ff8081818180a12d018193897dac1e02
-/

namespace LocalLaw.«江苏省».«南通市».«南通市濠河风景名胜区条例».Extra18

/- 原文
第十八条　风景区内的濠河水体、濠河两岸生态景观、古树名木、文物保护单位、历史文化街区、历史建（构）筑物、历史风貌建筑、历史遗址、历史地名、名人故居、宗教活动场所、文博场馆等自然、人文景观以及非物质文化遗产，均属于受保护的风景名胜资源。
-/

/- 风景名胜资源。在景区内，明列的自然、人文景观及非物质文化遗产均属保护资源。 -/
inductive HaoheResource where
  | waterBody | banksEcology | historicTrees | protectedRelics
  | historicDistrict | historicStructure | historicStyleBuilding | historicSite
  | historicPlaceName | notableResidence | religiousSite | culturalVenue
  | otherNaturalOrCulturalLandscape | intangibleHeritage | outsideListedResourceTypes
  deriving DecidableEq

def protectedHaoheResource (insideScenicArea : Bool) (resource : HaoheResource) : Bool :=
  insideScenicArea && (resource != .outsideListedResourceTypes)

theorem intangibleHeritageWithinScenicArea (insideScenicArea : Bool) :
    protectedHaoheResource insideScenicArea .intangibleHeritage = true ↔
      insideScenicArea = true := by
  cases insideScenicArea <;> decide

example : protectedHaoheResource true .historicDistrict = true := by decide
example : protectedHaoheResource false .historicDistrict = false := by decide
example : protectedHaoheResource true .outsideListedResourceTypes = false := by decide

end LocalLaw.«江苏省».«南通市».«南通市濠河风景名胜区条例».Extra18
