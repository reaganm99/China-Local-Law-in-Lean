import Std

/- 《太原市献血条例》
太原市人民代表大会常务委员会 · 施行日 2015-01-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c31d05d52
-/

namespace LocalLaw.«山西省».«太原市».«太原市献血条例»

/- 原文
第三十二条　在本市献血的献血者及其配偶、父母、子女临床用血时，凭身份证、无偿献血证等有效证件享受下列优惠用血：
（一）自献血之日起，五年内献血者按献血量的五倍免费用血；五年后按献血量的两倍免费用血；献血量超过八百毫升的终身免费用血。
（二）自献血之日起，献血者的配偶、父母、子女按献血量等量免费用血。
（三）捐献单采血小板的，按照省有关规定执行。
-/

/- 配偶父母子女的用血费用优惠。在本市捐献全血且凭有效证件时，列明亲属按献血量享受等量免费额度 -/
def relativeAllowance (localWholeBlood eligibleRelative validDocuments : Bool)
    (donatedMl : Nat) : Option Nat :=
  if localWholeBlood && eligibleRelative && validDocuments then some donatedMl else none

theorem relativeAllowanceMatchesDonation (donatedMl : Nat) :
    relativeAllowance true true true donatedMl = some donatedMl := by
  rfl

example : relativeAllowance true true true 400 = some 400 := by decide
example : relativeAllowance true true false 400 = none := by decide
example : relativeAllowance true false true 400 = none := by decide

/- 原文
第三十三条　献血者及其配偶、父母、子女免交临床用血费用的，免费部分在就诊的医疗机构予以核销；医疗机构不具备核销条件的，凭身份证、无偿献血证等有效证件到市血液中心报销。
-/

/- 免费用血费用核销。有免费待遇时先依据就诊机构能否核销确定途径，无法在就诊机构核销时凭有效证件到市血液中心报销 -/
inductive Settlement where
  | hospital | cityBloodCenter
  deriving DecidableEq

def settlement (freeEligible hospitalCanSettle validDocuments : Bool) :
    Option Settlement :=
  if freeEligible then
    if hospitalCanSettle then some .hospital
    else if validDocuments then some .cityBloodCenter
    else none
  else none

theorem centerReimbursementWhenHospitalCannotSettle (validDocuments : Bool) :
    settlement true false validDocuments = some .cityBloodCenter ↔
      validDocuments = true := by
  cases validDocuments <;> decide

example : settlement true false true = some .cityBloodCenter := by decide
example : settlement true false false = none := by decide
example : settlement true true true = some .hospital := by decide

end LocalLaw.«山西省».«太原市».«太原市献血条例»


/- 《太原市献血条例》
太原市人民代表大会常务委员会 · 施行日 2015-01-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c31d05d52
-/

namespace LocalLaw.«山西省».«太原市».«太原市献血条例».Extra2

/- 原文
第二条　本市行政区域内的献血、采血、供血、用血及其相关活动，适用本条例。
-/

/- 地域及活动范围。适用于本市行政区域内献血、采血、供血、用血及其相关活动。 -/
inductive BloodActivity where
  | donation | collection | supply | use | related | unrelated
  deriving DecidableEq
def bloodRegulationApplies (withinCity : Bool) (activity : BloodActivity) : Bool :=
  withinCity && (activity != .unrelated)
theorem bloodActivityTerritorialScope (withinCity : Bool) (activity : BloodActivity) :
    bloodRegulationApplies withinCity activity = true ↔ withinCity = true ∧ activity ≠ .unrelated := by
  cases withinCity <;> cases activity <;> decide
example : bloodRegulationApplies true .related = true := by decide
example : bloodRegulationApplies false .collection = false := by decide

/- 原文
第七条　市血液中心具体组织实施献血工作，负责血液的采集、检验、分离、储存和供应等工作，保障采血、供血安全。
-/

/- 机构行政职责。市血液中心组织献血，负责条文所列作业管理，并保障采血供血安全。 -/
def municipalBloodCenterResponsibilities (organizesDonation managesCollection managesTesting managesSeparation managesStorage managesSupply protectsCollectionSafety protectsSupplySafety : Bool) : Bool :=
  organizesDonation && managesCollection && managesTesting && managesSeparation && managesStorage && managesSupply && protectsCollectionSafety && protectsSupplySafety

theorem municipalBloodCenterResponsibilitiesIff (organizesDonation managesCollection managesTesting managesSeparation managesStorage managesSupply protectsCollectionSafety protectsSupplySafety : Bool) :
    municipalBloodCenterResponsibilities organizesDonation managesCollection managesTesting managesSeparation managesStorage managesSupply protectsCollectionSafety protectsSupplySafety = true ↔ organizesDonation = true ∧ managesCollection = true ∧ managesTesting = true ∧ managesSeparation = true ∧ managesStorage = true ∧ managesSupply = true ∧ protectsCollectionSafety = true ∧ protectsSupplySafety = true := by
  simp [municipalBloodCenterResponsibilities, Bool.and_eq_true, and_assoc]

example : municipalBloodCenterResponsibilities true true true true true true true true = true := by decide
example : municipalBloodCenterResponsibilities false true true true true true true true = false := by decide
example : municipalBloodCenterResponsibilities true false true true true true true true = false := by decide
example : municipalBloodCenterResponsibilities true true false true true true true true = false := by decide
example : municipalBloodCenterResponsibilities true true true false true true true true = false := by decide
example : municipalBloodCenterResponsibilities true true true true false true true true = false := by decide
example : municipalBloodCenterResponsibilities true true true true true false true true = false := by decide
example : municipalBloodCenterResponsibilities true true true true true true false true = false := by decide
example : municipalBloodCenterResponsibilities true true true true true true true false = false := by decide

/- 原文
第十三条　每年一月和八月为本市无偿献血宣传活动月。
-/

/- 宣传月。每年一月、八月为无偿献血宣传活动月。 -/
def isBloodDonationCampaignMonth (month : Nat) : Bool := (month == 1) || (month == 8)
theorem bloodDonationCampaignMonths (month : Nat) :
    isBloodDonationCampaignMonth month = true ↔ month = 1 ∨ month = 8 := by
  simp [isBloodDonationCampaignMonth, Bool.or_eq_true]
example : isBloodDonationCampaignMonth 8 = true := by decide
example : isBloodDonationCampaignMonth 7 = false := by decide

/- 原文
第十七条　市血液中心采集血液应当严格遵守法律法规和国家、省有关技术标准、操作规程和相关规定，保障献血安全。
市血液中心及其设置的献血点应当为献血者提供安全、卫生、便利的条件和必要的食品、饮品。
-/

/- 机构合规及服务。采血须遵循法律法规与国家、省级技术标准规程和相关规定并保障安全。市血液中心和献血点须提供安全卫生便利条件及必要食品饮品。 -/
def bloodCollectionAdministrativeCompliance (obeysLawsAndRegulations obeysNationalStandardsAndRules obeysProvincialStandardsAndRules protectsDonorSafety safeHygienicConvenientConditions necessaryFood necessaryDrinks : Bool) : Bool :=
  obeysLawsAndRegulations && obeysNationalStandardsAndRules && obeysProvincialStandardsAndRules && protectsDonorSafety && safeHygienicConvenientConditions && necessaryFood && necessaryDrinks

theorem bloodCollectionAdministrativeComplianceIff (obeysLawsAndRegulations obeysNationalStandardsAndRules obeysProvincialStandardsAndRules protectsDonorSafety safeHygienicConvenientConditions necessaryFood necessaryDrinks : Bool) :
    bloodCollectionAdministrativeCompliance obeysLawsAndRegulations obeysNationalStandardsAndRules obeysProvincialStandardsAndRules protectsDonorSafety safeHygienicConvenientConditions necessaryFood necessaryDrinks = true ↔ obeysLawsAndRegulations = true ∧ obeysNationalStandardsAndRules = true ∧ obeysProvincialStandardsAndRules = true ∧ protectsDonorSafety = true ∧ safeHygienicConvenientConditions = true ∧ necessaryFood = true ∧ necessaryDrinks = true := by
  simp [bloodCollectionAdministrativeCompliance, Bool.and_eq_true, and_assoc]

example : bloodCollectionAdministrativeCompliance true true true true true true true = true := by decide
example : bloodCollectionAdministrativeCompliance false true true true true true true = false := by decide
example : bloodCollectionAdministrativeCompliance true false true true true true true = false := by decide
example : bloodCollectionAdministrativeCompliance true true false true true true true = false := by decide
example : bloodCollectionAdministrativeCompliance true true true false true true true = false := by decide
example : bloodCollectionAdministrativeCompliance true true true true false true true = false := by decide
example : bloodCollectionAdministrativeCompliance true true true true true false true = false := by decide
example : bloodCollectionAdministrativeCompliance true true true true true true false = false := by decide

/- 原文
第二十条　市血液中心应当对采集的血液按照国家、省有关技术标准、操作规程和相关规定及时检测，登记入库，标明献血者条码、血型、品种、采血日期、有效期、储存温度、采供血机构名称等，保障血液安全。
-/

/- 检测登记和标签管理。市血液中心须依规则及时检测、登记入库、标示所列项目并保障安全。 -/
def bloodLabelAndRegistryCompliance (followsNationalAndProvincialStandardsAndRules promptlyTested enteredInStockRegister donorBarcode bloodGroup productType collectionDate expiryDate storageTemperatureLabel collectingOrganizationName ensuresBloodSafety : Bool) : Bool :=
  followsNationalAndProvincialStandardsAndRules && promptlyTested && enteredInStockRegister && donorBarcode && bloodGroup && productType && collectionDate && expiryDate && storageTemperatureLabel && collectingOrganizationName && ensuresBloodSafety

theorem bloodLabelAndRegistryComplianceIff (followsNationalAndProvincialStandardsAndRules promptlyTested enteredInStockRegister donorBarcode bloodGroup productType collectionDate expiryDate storageTemperatureLabel collectingOrganizationName ensuresBloodSafety : Bool) :
    bloodLabelAndRegistryCompliance followsNationalAndProvincialStandardsAndRules promptlyTested enteredInStockRegister donorBarcode bloodGroup productType collectionDate expiryDate storageTemperatureLabel collectingOrganizationName ensuresBloodSafety = true ↔ followsNationalAndProvincialStandardsAndRules = true ∧ promptlyTested = true ∧ enteredInStockRegister = true ∧ donorBarcode = true ∧ bloodGroup = true ∧ productType = true ∧ collectionDate = true ∧ expiryDate = true ∧ storageTemperatureLabel = true ∧ collectingOrganizationName = true ∧ ensuresBloodSafety = true := by
  simp [bloodLabelAndRegistryCompliance, Bool.and_eq_true, and_assoc]

example : bloodLabelAndRegistryCompliance true true true true true true true true true true true = true := by decide
example : bloodLabelAndRegistryCompliance false true true true true true true true true true true = false := by decide
example : bloodLabelAndRegistryCompliance true false true true true true true true true true true = false := by decide
example : bloodLabelAndRegistryCompliance true true false true true true true true true true true = false := by decide
example : bloodLabelAndRegistryCompliance true true true false true true true true true true true = false := by decide
example : bloodLabelAndRegistryCompliance true true true true false true true true true true true = false := by decide
example : bloodLabelAndRegistryCompliance true true true true true false true true true true true = false := by decide
example : bloodLabelAndRegistryCompliance true true true true true true false true true true true = false := by decide
example : bloodLabelAndRegistryCompliance true true true true true true true false true true true = false := by decide
example : bloodLabelAndRegistryCompliance true true true true true true true true false true true = false := by decide
example : bloodLabelAndRegistryCompliance true true true true true true true true true false true = false := by decide
example : bloodLabelAndRegistryCompliance true true true true true true true true true true false = false := by decide

/- 原文
第二十三条　市血液中心对临床用血的检测、分离、包装、储存、运输等应当遵守国家、省有关技术标准、操作规程和相关规定，禁止向医疗机构提供不符合标准的血液。
-/

/- 临床用血合规和禁止供应。临床用血处理各环节遵循国家、省规定，不得向医疗机构提供不符合标准的血液。 -/
def clinicalBloodSupplyCompliance (processingMeetsNationalRules processingMeetsProvincialRules noNoncompliantBloodSupplied : Bool) : Bool :=
  processingMeetsNationalRules && processingMeetsProvincialRules && noNoncompliantBloodSupplied

theorem clinicalBloodSupplyComplianceIff (processingMeetsNationalRules processingMeetsProvincialRules noNoncompliantBloodSupplied : Bool) :
    clinicalBloodSupplyCompliance processingMeetsNationalRules processingMeetsProvincialRules noNoncompliantBloodSupplied = true ↔ processingMeetsNationalRules = true ∧ processingMeetsProvincialRules = true ∧ noNoncompliantBloodSupplied = true := by
  simp [clinicalBloodSupplyCompliance, Bool.and_eq_true, and_assoc]

example : clinicalBloodSupplyCompliance true true true = true := by decide
example : clinicalBloodSupplyCompliance false true true = false := by decide
example : clinicalBloodSupplyCompliance true false true = false := by decide
example : clinicalBloodSupplyCompliance true true false = false := by decide

/- 原文
第二十七条　医疗机构临床用血应当符合临床输血指征，鼓励成分输血、自体输血，并采用节血手术等先进技术，避免浪费和滥用血液。
-/

/- 临床用血管理节选。医疗机构临床用血须符合临床输血指征并避免浪费、滥用。本模型核对规范性条件及资源管理。 -/
def clinicalBloodUseGovernance (meetsIndications waste misuse : Bool) : Bool :=
  meetsIndications && !waste && !misuse
theorem clinicalBloodUseGovernanceIff (meetsIndications waste misuse : Bool) :
    clinicalBloodUseGovernance meetsIndications waste misuse = true ↔
    meetsIndications = true ∧ waste = false ∧ misuse = false := by
  cases meetsIndications <;> cases waste <;> cases misuse <;> decide
example : clinicalBloodUseGovernance true false false = true := by decide
example : clinicalBloodUseGovernance true true false = false := by decide

/- 原文
第四十九条　驻并部队血站的采血、供血工作按照部队有关规定执行。
-/

/- 驻并部队血站适用规则。驻太原部队血站的采血、供血工作适用部队有关规定。 -/
inductive MilitaryBloodStationTask where
  | collection | supply | other
  deriving DecidableEq
def militaryBloodStationRulesApply (localMilitaryBloodStation : Bool) (task : MilitaryBloodStationTask) : Bool :=
  localMilitaryBloodStation && (task != .other)
theorem militaryBloodStationReference (localMilitaryBloodStation : Bool) (task : MilitaryBloodStationTask) :
    militaryBloodStationRulesApply localMilitaryBloodStation task = true ↔
    localMilitaryBloodStation = true ∧ (task = .collection ∨ task = .supply) := by
  cases localMilitaryBloodStation <;> cases task <;> decide
example : militaryBloodStationRulesApply true .collection = true := by decide
example : militaryBloodStationRulesApply true .other = false := by decide

end LocalLaw.«山西省».«太原市».«太原市献血条例».Extra2


/- 《太原市献血条例》
太原市人民代表大会常务委员会 · 施行日 2015-01-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c31d05d52
-/

namespace LocalLaw.«山西省».«太原市».«太原市献血条例».Extra18

/- 原文
第十八条　全血献血者每次可以献二百毫升至四百毫升血液，间隔时间不少于六个月；单采血小板献血者每次可以献一至两个治疗单位，间隔时间不少于两周；单采血小板后与全血献血间隔时间不少于四周；全血献血后与单采血小板献血间隔时间不少于三个月。
-/

/- 第十八条所列记录的单位与间隔。以两次记录的先后类别选取法定单位。全血按毫升，单采血小板按治疗单位。外部核实实足月数或周数，二者不折算。只比对本版文字，不判断个人是否适合献血。 -/
inductive DonationKind where
  | whole
  | platelets

inductive TimeUnit where
  | months
  | weeks
  deriving DecidableEq

def recordedAmount (kind : DonationKind) (amount : Nat) : Bool :=
  match kind with
  | .whole => decide (200 ≤ amount ∧ amount ≤ 400)
  | .platelets => decide (amount = 1 ∨ amount = 2)

def intervalRequirement : DonationKind → DonationKind → TimeUnit × Nat
  | .whole, .whole => (.months, 6)
  | .platelets, .platelets => (.weeks, 2)
  | .platelets, .whole => (.weeks, 4)
  | .whole, .platelets => (.months, 3)

def intervalFits (earlier later : DonationKind) (unit : TimeUnit) (elapsed : Nat) : Bool :=
  let bound := intervalRequirement earlier later
  decide (unit = bound.1 ∧ bound.2 ≤ elapsed)

theorem crossKindUnits (unit : TimeUnit) (n : Nat) :
    intervalFits .platelets .whole unit n = true ↔ unit = .weeks ∧ 4 ≤ n := by
  simp [intervalFits, intervalRequirement]

theorem oppositeDirection (unit : TimeUnit) (n : Nat) :
    intervalFits .whole .platelets unit n = true ↔ unit = .months ∧ 3 ≤ n := by
  simp [intervalFits, intervalRequirement]

example : intervalFits .whole .whole .months 6 = true := by decide
example : intervalFits .whole .whole .months 5 = false := by decide
example : intervalFits .platelets .platelets .weeks 2 = true := by decide
example : intervalFits .platelets .platelets .weeks 1 = false := by decide
example : intervalFits .platelets .whole .weeks 4 = true := by decide
example : intervalFits .platelets .whole .months 4 = false := by decide
example : intervalFits .whole .platelets .months 3 = true := by decide
example : intervalFits .whole .platelets .weeks 3 = false := by decide
example : recordedAmount .whole 200 = true ∧ recordedAmount .whole 400 = true := by decide
example : recordedAmount .whole 199 = false ∧ recordedAmount .whole 401 = false := by decide
example : recordedAmount .platelets 1 = true ∧ recordedAmount .platelets 2 = true := by decide
example : recordedAmount .platelets 0 = false ∧ recordedAmount .platelets 3 = false := by decide

end LocalLaw.«山西省».«太原市».«太原市献血条例».Extra18
