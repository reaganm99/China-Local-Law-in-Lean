import Std

/- 《江西武功山风景名胜区——吉安武功山景区条例》
吉安市人民代表大会常务委员会 · 索引公布日 2021-10-20，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d4fde57b407bb
-/

namespace LocalLaw.«江西省».«吉安市».«江西武功山风景名胜区——吉安武功山景区条例»

/- 原文
第二十二条　[禁止对]{.mark}吉安武功山景区内的湖泊、溪流、泉水、瀑布、池潭等水域，[进行截流、改向或者作其他改变。但是，法律、行政法规另有规定的除外。]{.mark}
吉安武功山景区内的地下水资源（含地热水、矿泉水等）依法实行取水许可制度和水资源有偿使用制度。
-/

/- 第一款的地表水域改变及例外。景区内的湖泊等水域原则上禁止截流、改向或以其他方式改变，法律或行政法规另有规定的除外 -/
def waterAlterationProhibited (inScenicArea altersSurfaceWater
    lawException administrativeRegulationException : Bool) : Bool :=
  inScenicArea && altersSurfaceWater && !(lawException || administrativeRegulationException)

theorem statutoryExceptionRemovesProhibition (inScenicArea altersSurfaceWater
    administrativeRegulationException : Bool) :
    waterAlterationProhibited inScenicArea altersSurfaceWater true
      administrativeRegulationException = false := by
  simp [waterAlterationProhibited]

example : waterAlterationProhibited true true false false = true := by decide
example : waterAlterationProhibited true true false true = false := by decide

/- 原文
第三十八条　吉安武功山景区应当出售和认可江西武功山统一制式的通票、联票和单项票，通票、联票的价格不得高于各单项票的价格之和。旅游者有权选择购买其中的单项票，各景区不得向旅游者强行出售通票、联票。
-/

/- 统一通票和联票的价格上限。通票、联票的价格不得超过各单项票的价格之和 -/
def bundlePriceWithinCap (bundlePrice : Nat) (singleTicketPrices : List Nat) : Bool :=
  decide (bundlePrice ≤ singleTicketPrices.sum)

theorem bundleAboveSumFails (bundlePrice : Nat) (singleTicketPrices : List Nat)
    (h : singleTicketPrices.sum < bundlePrice) :
    bundlePriceWithinCap bundlePrice singleTicketPrices = false := by
  simp [bundlePriceWithinCap, Nat.not_le_of_gt h]

example : bundlePriceWithinCap 50 [20, 30] = true := by decide
example : bundlePriceWithinCap 51 [20, 30] = false := by decide

end LocalLaw.«江西省».«吉安市».«江西武功山风景名胜区——吉安武功山景区条例»


/- 《江西武功山风景名胜区——吉安武功山景区条例》
吉安市人民代表大会常务委员会 · 索引公布日 2021-10-20，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d4fde57b407bb
-/

namespace LocalLaw.«江西省».«吉安市».«江西武功山风景名胜区——吉安武功山景区条例».Extra18

/- 原文
第十八条　吉安武功山景区内的宗教事务由宗教事务部门或者由宗教事务部门依法委托安福武功山管委会进行管理。
-/

/- 景区内宗教事务管理。宗教事务部门可以管理景区宗教事务，安福武功山管委会须经宗教事务部门依法委托。 -/
inductive ReligiousAffairsManager where
  | religiousAffairsDepartment
  | anfuManagementCommittee
  | other

def mayManageScenicReligiousAffairs :
    ReligiousAffairsManager → Bool → Bool
  | .religiousAffairsDepartment, _ => true
  | .anfuManagementCommittee, lawfullyDelegatedByDepartment => lawfullyDelegatedByDepartment
  | .other, _ => false

theorem committeeReligiousManagementNeedsDelegation (delegated : Bool)
    (h : mayManageScenicReligiousAffairs .anfuManagementCommittee delegated = true) :
    delegated = true := h

example : mayManageScenicReligiousAffairs .religiousAffairsDepartment false = true := by decide
example : mayManageScenicReligiousAffairs .anfuManagementCommittee true = true := by decide
example : mayManageScenicReligiousAffairs .anfuManagementCommittee false = false := by decide

/- 原文
第二十一条　安福武功山管委会应当建立健全环境保护、野生动植物保护、文物保护、有害生物防治、森林[（草甸）防火、水土保持、地质遗迹保护、地质灾害防治等各项管理制度，明确保护的内容和实施步骤等。]{.mark}
-/

/- 管理制度节选。安福武功山管委会应建立健全列举的环境、野生动植物、文物、水土保持、地质遗迹和地质灾害管理制度，并明确保护内容及实施步骤。 -/
structure ScenicManagementSystems where
  environmentalProtection : Bool
  wildlifeAndPlantProtection : Bool
  culturalRelicProtection : Bool
  soilAndWaterConservation : Bool
  geologicalRelicProtection : Bool
  geologicalDisasterPrevention : Bool
  protectionDefined : Bool
  implementationDefined : Bool

def meetsSelectedScenicSystemDuties (s : ScenicManagementSystems) : Prop :=
  (s.environmentalProtection = true ∧ s.wildlifeAndPlantProtection = true ∧
    s.culturalRelicProtection = true ∧ s.soilAndWaterConservation = true ∧
    s.geologicalRelicProtection = true ∧ s.geologicalDisasterPrevention = true) ∧
    (s.protectionDefined = true ∧ s.implementationDefined = true)

theorem scenicSystemsSpecifyProtectionAndSteps (s : ScenicManagementSystems)
    (h : meetsSelectedScenicSystemDuties s) :
    s.protectionDefined = true ∧ s.implementationDefined = true := h.2

example : meetsSelectedScenicSystemDuties ⟨true, true, true, true, true, true, true, true⟩ := by
  unfold meetsSelectedScenicSystemDuties
  decide
example : ¬ meetsSelectedScenicSystemDuties ⟨true, true, true, true, true, true, true, false⟩ := by
  unfold meetsSelectedScenicSystemDuties
  decide

/- 原文
第二十八条　吉安武功山景区内禁止下列行为：
1.  [移动、损毁界碑、界桩；]{.mark}
（二）开山、采石、开矿、开荒、修坟立碑、河道采砂等破坏景观、植被和地形地貌的活动；
（三）修建储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的设施；
（四）违规修建货运索道；
（五）擅自采伐林木、猎捕野生动物；
（六）践踏高山草甸或者擅自在规定范围外宿营、搭设帐篷毁坏高山草甸；
（七）随意丢弃、倾倒、堆放固体废物或者排放未经处理达标的污水；
（八）在森林[（草甸）防]{.mark}火区域内吸烟、生火、野外涉火祭祀、燃放烟花爆竹等违规用火活动；
（九）在景物或者设施上刻划、涂污；
（十）擅自开展攀岩等影响景区资源安全和人身安全的活动；
（十一）损坏游览、服务、公共交通设施以及其他设施；
（十二）法律、法规禁止的其他行为。
-/

/- 景区禁止行为第一、二、四至七及九至十二项节选。在景区内列举的破坏界标或景观等行为、违规货运索道、擅自采伐捕猎、损害草甸、违规排放处置、刻划涂污、擅自开展影响资源和人身安全的活动、损坏设施及其他法定禁止行为受禁止。 -/
inductive ScenicConduct where
  | moveOrDamageBoundaryMarker
  | activityDamagingLandscapeVegetationAndLandforms
  | buildFreightCableway (inViolation : Bool)
  | fellTreesOrHuntWildAnimals (unauthorized : Bool)
  | trampleAlpineMeadow
  | campOrPitchTent (unauthorized outsideDesignatedArea damagesAlpineMeadow : Bool)
  | discardDumpOrPileSolidWaste (indiscriminately : Bool)
  | dischargeSewage (treatedToStandard : Bool)
  | carveOrDefaceSceneryOrFacility
  | activitySuchAsClimbing (unauthorized affectsResourceAndPersonalSafety : Bool)
  | damageFacility
  | other (prohibitedByLawOrRegulation : Bool)

def prohibitedScenicConduct (inScenicArea : Bool) (conduct : ScenicConduct) : Bool :=
  inScenicArea && (match conduct with
  | .moveOrDamageBoundaryMarker | .activityDamagingLandscapeVegetationAndLandforms
  | .trampleAlpineMeadow | .carveOrDefaceSceneryOrFacility | .damageFacility => true
  | .buildFreightCableway inViolation => inViolation
  | .fellTreesOrHuntWildAnimals unauthorized => unauthorized
  | .campOrPitchTent unauthorized outsideDesignatedArea damagesAlpineMeadow =>
      unauthorized && outsideDesignatedArea && damagesAlpineMeadow
  | .discardDumpOrPileSolidWaste indiscriminately => indiscriminately
  | .dischargeSewage treatedToStandard => !treatedToStandard
  | .activitySuchAsClimbing unauthorized affectsResourceAndPersonalSafety =>
      unauthorized && affectsResourceAndPersonalSafety
  | .other prohibitedByLawOrRegulation => prohibitedByLawOrRegulation)

theorem unauthorizedCampingDamagingMeadowProhibited :
    prohibitedScenicConduct true (.campOrPitchTent true true true) = true := by decide

example : prohibitedScenicConduct true (.dischargeSewage false) = true := by decide
example : prohibitedScenicConduct true (.campOrPitchTent true true false) = false := by decide
example : prohibitedScenicConduct false .moveOrDamageBoundaryMarker = false := by decide

/- 原文
第二十九条　在吉安武功山景区内从事本条例[第二十六条、第二十八条]{.mark}禁止范围以外的建设活动，应当经安福武功山管委会审核后，依照有关法律、法规的规定办理审批手续。
-/

/- 景区建设审核和审批。景区内第二十六条、第二十八条禁止范围外的建设活动，须经安福武功山管委会审核后依法办理审批。 -/
def scenicConstructionProcedureMet
    (inScenicArea isConstruction prohibitedBy26 prohibitedBy28
      reviewedBeforeApproval lawfullyProcessedApproval : Bool) : Prop :=
  (inScenicArea = true ∧ isConstruction = true ∧ prohibitedBy26 = false ∧
    prohibitedBy28 = false) →
    reviewedBeforeApproval = true ∧ lawfullyProcessedApproval = true

theorem scenicConstructionNeedsPriorReview (reviewed processed : Bool)
    (h : scenicConstructionProcedureMet true true false false reviewed processed) :
    reviewed = true := (h ⟨rfl, rfl, rfl, rfl⟩).1

example : scenicConstructionProcedureMet true true false false true true := by
  unfold scenicConstructionProcedureMet
  decide
example : ¬ scenicConstructionProcedureMet true true false false false true := by
  unfold scenicConstructionProcedureMet
  decide

/- 原文
第四十七条　违反本条例规定的其他[行为]{.mark}，法律、行政法规已有法律责任规定的，适用其规定。
-/

/- 其他违反条例行为的法律责任。其他违反条例的行为已有法律或行政法规规定法律责任的，适用其规定。 -/
def appliesExistingLiability
    (isOtherViolation liabilityInLaw liabilityInAdministrativeRegulation : Bool) : Bool :=
  isOtherViolation && (liabilityInLaw || liabilityInAdministrativeRegulation)

theorem existingAdministrativeLiabilityApplies (liabilityInLaw : Bool) :
    appliesExistingLiability true liabilityInLaw true = true := by
  cases liabilityInLaw <;> decide

example : appliesExistingLiability true true false = true := by decide
example : appliesExistingLiability true false false = false := by decide
example : appliesExistingLiability false true true = false := by decide

/- 原文
第四十八条　[本条例自2022年1月1日起施行]{.mark}。
-/

/- 施行日。本条例自2022年1月1日起施行。日期输入按年月日比较。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def scenicOrdinanceStartReached (year month day : Nat) : Prop :=
  year > 2022 ∨ (year = 2022 ∧ (month > 1 ∨ (month = 1 ∧ day ≥ 1)))

theorem scenicOrdinanceStartsOnJanuaryFirst :
    scenicOrdinanceStartReached 2022 1 1 := by
  unfold scenicOrdinanceStartReached
  decide

example : scenicOrdinanceStartReached 2022 1 2 := by
  unfold scenicOrdinanceStartReached
  decide
example : ¬ scenicOrdinanceStartReached 2021 12 31 := by
  unfold scenicOrdinanceStartReached
  decide

end LocalLaw.«江西省».«吉安市».«江西武功山风景名胜区——吉安武功山景区条例».Extra18
