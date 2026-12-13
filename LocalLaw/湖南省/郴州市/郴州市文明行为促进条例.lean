import Std

/- 《郴州市文明行为促进条例》
郴州市人民代表大会常务委员会 · 索引公布日 2026-10-23，施行日 2026-10-23
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1edb205a81c97
-/

namespace LocalLaw.«湖南省».«郴州市».«郴州市文明行为促进条例»

/- 原文
第十二条　应当遵守的乡村文明行为规范：
（一）树立文明乡风，不倚强凌弱、不赌博、不搞低俗活动；
（二）保护自然风貌和景观，不得破坏文物和历史遗址；
（三）保持村容村貌整洁，按照相关规定处置病死畜禽尸体和农药、化肥等农业投入品的包装废弃物；
（四）其他乡村文明行为。
-/

/- 乡村文明行为规范第二项。保护自然风貌和景观，同时不得破坏文物和历史遗址。 -/
def ruralHeritageCompliant (protectsNaturalFeatures protectsLandscape damagesRelics
    damagesHistoricSites : Bool) : Prop :=
  protectsNaturalFeatures = true ∧ protectsLandscape = true ∧
    damagesRelics = false ∧ damagesHistoricSites = false

theorem ruralHeritageComplianceProtectsLandscapeAndSites {features landscape relics sites : Bool}
    (h : ruralHeritageCompliant features landscape relics sites) :
    landscape = true ∧ sites = false :=
  ⟨h.2.1, h.2.2.2⟩

example : ruralHeritageCompliant true true false false := by
  unfold ruralHeritageCompliant
  decide
example : ¬ ruralHeritageCompliant true true false true := by
  unfold ruralHeritageCompliant
  decide

end LocalLaw.«湖南省».«郴州市».«郴州市文明行为促进条例»


/- 《郴州市文明行为促进条例》
郴州市人民代表大会常务委员会 · 索引公布日 2026-10-23，施行日 2026-10-23
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1edb205a81c97
-/

namespace LocalLaw.«湖南省».«郴州市».«郴州市文明行为促进条例».Extra15

/- 原文
第十五条　应当遵守的生态环境文明行为规范：
（一）保护野生动物栖息环境，不得猎捕、交易、运输、食用法律法规禁止的野生动物；
（二）不得在垃圾收集容器内和禁止区域的露天场所焚烧秸秆、树叶、垃圾或者其他废弃物，不得在禁止区域内露天烧烤；
（三）不得在禁止区域、时间内燃放烟花爆竹和施放孔明灯；
（四）保护生态环境，保持河道、池塘、水库等水体干净清洁，不得在禁止游泳、垂钓的河道和水域游泳、垂钓，不得使用炸鱼、毒鱼、电鱼等破坏渔业资源的方法进行捕捞；
（五）其他生态环境文明行为。
-/

/- 第十五条第一、二、四项节选。保护野生动物栖息环境，不得对法律法规禁止的野生动物实施列举行为；不得在垃圾收集容器内或禁区露天场所焚烧列举废弃物，禁区不得露天烧烤；保护生态环境、保持水体清洁，并遵守水域游泳、垂钓禁令 -/
inductive WildlifeConduct where
  | hunt | trade | transport | eat | observe

def wildlifeProhibited (legallyProhibitedAnimal : Bool) : WildlifeConduct → Bool
  | .hunt | .trade | .transport | .eat => legallyProhibitedAnimal
  | .observe => false

def habitatAndWaterDutiesMet (habitatProtected ecologyProtected watersKeptClean : Bool) : Bool :=
  habitatProtected && ecologyProtected && watersKeptClean

inductive BurningLocation where
  | wasteContainer | prohibitedOpenAir | other

inductive BurnedMaterial where
  | straw | leaves | garbage | otherWaste | nonWaste
  deriving DecidableEq

def wasteBurningProhibited (location : BurningLocation) (material : BurnedMaterial) : Bool :=
  match location with
  | .wasteContainer | .prohibitedOpenAir => material != .nonWaste
  | .other => false

def barbecueProhibited (openAir prohibitedArea : Bool) : Bool :=
  openAir && prohibitedArea

inductive WaterActivity where
  | swimming | fishing

def waterActivityProhibited (swimmingBanned fishingBanned : Bool) : WaterActivity → Bool
  | .swimming => swimmingBanned
  | .fishing => fishingBanned

theorem restrictedWildlifeConductIsProhibited (conduct : WildlifeConduct)
    (listed : conduct ≠ .observe) : wildlifeProhibited true conduct = true := by
  cases conduct <;> simp_all [wildlifeProhibited]

example : wildlifeProhibited true .trade = true := by decide
example : wildlifeProhibited false .trade = false := by decide
example : wasteBurningProhibited .wasteContainer .leaves = true := by decide
example : wasteBurningProhibited .other .leaves = false := by decide
example : waterActivityProhibited true false .fishing = false := by decide

/- 原文
第二十条　倡导下列社会互助文明行为：
（一）无偿献血，自愿捐献造血干细胞、人体器官（组织）、遗体；
（二）关爱孤寡空巢老人、留守妇女儿童、失独家庭、残疾人等特殊群体，积极参与扶老、助残、救孤、济困、助学、赈灾、医疗救助、文明劝导、文明知识宣传等慈善和志愿服务活动；
（三）鼓励支持见义勇为行为，关爱、褒扬见义勇为人员；
（四）鼓励支持国家机关、社会团体、企事业单位和其他组织利用本单位场所、设施设立文明服务站点，为户外劳动者及其他需要帮助的人员提供临时休息、饮用水、食物加热等便利服务；
（五）其他社会互助文明行为。
-/

/- 第二十条第二项节选、第三至五项。倡导关爱特殊群体，参与列举的慈善和志愿服务，支持见义勇为并关爱褒扬人员；鼓励组织利用本单位场所、设施设站向户外劳动者或其他需要帮助者提供便利服务 -/
inductive MutualAid where
  | careSpecialGroups
  | elderAid | disabilityAid | orphanAid | povertyRelief | studentAid | disasterRelief
  | civicGuidance | civicEducation
  | supportBravery | careForBravePeople | commendBravePeople | otherMutualAid

def mutualAidEncouraged : MutualAid → Bool
  | .careSpecialGroups | .elderAid | .disabilityAid | .orphanAid
  | .povertyRelief | .studentAid | .disasterRelief | .civicGuidance | .civicEducation
  | .supportBravery | .careForBravePeople | .commendBravePeople | .otherMutualAid => true

inductive StationOrganizer where
  | stateOrgan | socialGroup | enterprise | institution | otherOrganization | individual
  deriving DecidableEq

def stationEncouraged (organizer : StationOrganizer)
    (usesOwnPremisesOrFacilities establishesStation
      servesOutdoorWorkersOrOtherPeopleNeedingHelp providesConvenienceServices : Bool) : Bool :=
  organizer != .individual && usesOwnPremisesOrFacilities && establishesStation &&
    servesOutdoorWorkersOrOtherPeopleNeedingHelp && providesConvenienceServices

theorem eligibleOrganizationStationIsEncouraged (organizer : StationOrganizer)
    (eligible : organizer ≠ .individual) :
    stationEncouraged organizer true true true true = true := by
  cases organizer <;> simp_all [stationEncouraged]

example : stationEncouraged .socialGroup true true true true = true := by decide
example : stationEncouraged .enterprise true false true true = false := by decide
example : mutualAidEncouraged .commendBravePeople = true := by decide

end LocalLaw.«湖南省».«郴州市».«郴州市文明行为促进条例».Extra15
