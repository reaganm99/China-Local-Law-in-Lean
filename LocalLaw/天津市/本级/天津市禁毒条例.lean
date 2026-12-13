import Std

/- 《天津市禁毒条例》
天津市人民代表大会常务委员会 · 索引公布日 2017-11-28，施行日 2018-01-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282da5a270ef
-/

namespace LocalLaw.«天津市».«本级».«天津市禁毒条例»

/- 原文
第一条　为了预防和惩治毒品违法犯罪行为，保护公民身心健康，维护社会秩序，根据《中华人民共和国禁毒法》、国务院《戒毒条例》等有关法律、行政法规，结合本市实际情况，制定本条例。
-/

/- 条例的制定依据与地方实际。依据禁毒法、戒毒条例等法律行政法规并结合本市实际 -/
def hasStatedLegislativeBasis (legalBasis : Bool) (localCircumstances : Bool) : Bool :=
  legalBasis && localCircumstances

theorem hasStatedLegislativeBasisRule (legalBasis : Bool) (localCircumstances : Bool) :
    hasStatedLegislativeBasis legalBasis localCircumstances = (legalBasis && localCircumstances) := rfl

example : hasStatedLegislativeBasis true true = true := by decide
example : hasStatedLegislativeBasis true false = false := by decide

/- 原文
第二条　本条例所称毒品，是指鸦片、海洛因、甲基苯丙胺（冰毒）、吗啡、大麻、可卡因，以及国家规定管制的其他能够使人形成瘾癖的麻醉药品和精神药品。
根据医疗、教学、科研的需要，依法可以生产、经营、使用、储存、运输麻醉药品和精神药品。
-/

/- 管制类别和法定用途。六种列举毒品及符合成瘾性和国家管制条件的其他麻醉药品或精神药品纳入定义，医疗、教学、科研用途依法许可 -/
def isCoveredDrug (listed : Bool) (narcotic : Bool) (psychotropic : Bool) (nationalControl : Bool) (habitForming : Bool) : Bool :=
  listed || ((narcotic || psychotropic) && nationalControl && habitForming)

theorem isCoveredDrugRule (listed : Bool) (narcotic : Bool) (psychotropic : Bool) (nationalControl : Bool) (habitForming : Bool) :
    isCoveredDrug listed narcotic psychotropic nationalControl habitForming = (listed || ((narcotic || psychotropic) && nationalControl && habitForming)) := rfl

example : isCoveredDrug true false false false false = true := by decide
example : isCoveredDrug false true false true false = false := by decide

def hasAuthorizedDrugPurpose (medical teaching research lawful : Bool) : Bool :=
  (medical || teaching || research) && lawful

theorem authorizedDrugPurposeRule (medical teaching research lawful : Bool) :
    hasAuthorizedDrugPurpose medical teaching research lawful =
      ((medical || teaching || research) && lawful) := rfl

example : hasAuthorizedDrugPurpose false true false true = true := by decide
example : hasAuthorizedDrugPurpose true false false false = false := by decide

/- 原文
第三条　本条例适用于本市的禁毒宣传教育、毒品管制、戒毒管理及相关管理工作。
-/

/- 地域和事项范围。本市禁毒宣传教育、毒品管制、戒毒管理及相关管理适用条例 -/
def isWithinDrugControlScope (inCity : Bool) (education : Bool) (control : Bool) (rehabilitation : Bool) (relatedManagement : Bool) : Bool :=
  inCity && (education || control || rehabilitation || relatedManagement)

theorem isWithinDrugControlScopeRule (inCity : Bool) (education : Bool) (control : Bool) (rehabilitation : Bool) (relatedManagement : Bool) :
    isWithinDrugControlScope inCity education control rehabilitation relatedManagement = (inCity && (education || control || rehabilitation || relatedManagement)) := rfl

example : isWithinDrugControlScope true false false true false = true := by decide
example : isWithinDrugControlScope false true false false false = false := by decide

/- 原文
第九条　居民委员会、村民委员会应当协助人民政府以及公安机关等部门开展禁毒宣传、毒品预防、社区戒毒、社区康复等工作。
-/

/- 基层自治组织协助义务。居委会与村委会协助政府和有关部门开展四类工作 -/
def mustAssistCommunityDrugWork (residentsCommittee : Bool) (villagersCommittee : Bool) (publicity : Bool) (prevention : Bool) (communityTreatment : Bool) (communityRecovery : Bool) : Bool :=
  (residentsCommittee || villagersCommittee) && (publicity || prevention || communityTreatment || communityRecovery)

theorem mustAssistCommunityDrugWorkRule (residentsCommittee : Bool) (villagersCommittee : Bool) (publicity : Bool) (prevention : Bool) (communityTreatment : Bool) (communityRecovery : Bool) :
    mustAssistCommunityDrugWork residentsCommittee villagersCommittee publicity prevention communityTreatment communityRecovery = ((residentsCommittee || villagersCommittee) && (publicity || prevention || communityTreatment || communityRecovery)) := rfl

example : mustAssistCommunityDrugWork false true false false false true = true := by decide
example : mustAssistCommunityDrugWork false false true false false false = false := by decide

/- 原文
第十一条　各级人民政府通过委托或者购买服务等方式，引导、培育、扶持社会组织和社会工作者开展禁毒宣传教育、戒毒康复指导、吸毒人员心理干预等专业服务。
-/

/- 政府扶持专业服务。各级政府通过委托、购买服务等方式扶持社会组织和社会工作者开展禁毒专业服务 -/
def qualifiesForDrugServiceSupport (socialOrganization : Bool) (socialWorker : Bool) (education : Bool) (recoveryGuidance : Bool) (psychologicalSupport : Bool) : Bool :=
  (socialOrganization || socialWorker) && (education || recoveryGuidance || psychologicalSupport)

theorem qualifiesForDrugServiceSupportRule (socialOrganization : Bool) (socialWorker : Bool) (education : Bool) (recoveryGuidance : Bool) (psychologicalSupport : Bool) :
    qualifiesForDrugServiceSupport socialOrganization socialWorker education recoveryGuidance psychologicalSupport = ((socialOrganization || socialWorker) && (education || recoveryGuidance || psychologicalSupport)) := rfl

example : qualifiesForDrugServiceSupport false true true false false = true := by decide
example : qualifiesForDrugServiceSupport false true false false false = false := by decide

/- 原文
第二十二条　公安、市场和质量监督管理、安全生产、商务、卫生计生、交通、海关等部门应当在各自的职责范围内，按照国家有关规定，加强对麻醉药品、精神药品和易制毒化学品的管理，建立健全协作机制和信息通报制度。
-/

/- 部门协作和信息通报。相关部门在职责范围内依法加强对三类物品管理并建立协作和信息通报制度 -/
def mustCoordinateControlledGoods (listedDepartment : Bool) (withinAuthority : Bool) (narcotic : Bool) (psychotropic : Bool) (precursor : Bool) : Bool :=
  listedDepartment && withinAuthority && (narcotic || psychotropic || precursor)

theorem mustCoordinateControlledGoodsRule (listedDepartment : Bool) (withinAuthority : Bool) (narcotic : Bool) (psychotropic : Bool) (precursor : Bool) :
    mustCoordinateControlledGoods listedDepartment withinAuthority narcotic psychotropic precursor = (listedDepartment && withinAuthority && (narcotic || psychotropic || precursor)) := rfl

example : mustCoordinateControlledGoods true true false false true = true := by decide
example : mustCoordinateControlledGoods true false true false false = false := by decide

/- 原文
第三十条　三年内有吸食、注射毒品行为或者解除强制隔离戒毒措施未满三年的人员，不得申请机动车驾驶证。
-/

/- 机动车驾驶证申请限制。三年内吸食注射毒品或者解除强制隔离戒毒未满三年不得申请 -/
def barredFromLicenseApplication (usedWithinThreeYears : Bool) (completedYearsSinceRelease : Option Nat) : Bool :=
  usedWithinThreeYears || (completedYearsSinceRelease.any (fun years => years < 3))

theorem barredFromLicenseApplicationRule (usedWithinThreeYears : Bool) (completedYearsSinceRelease : Option Nat) :
    barredFromLicenseApplication usedWithinThreeYears completedYearsSinceRelease = (usedWithinThreeYears || (completedYearsSinceRelease.any (fun years => years < 3))) := rfl

example : barredFromLicenseApplication false (some 2) = true := by decide
example : barredFromLicenseApplication false (some 3) = false := by decide
example : barredFromLicenseApplication true none = true := by decide
example : barredFromLicenseApplication false none = false := by decide

/- 原文
第三十一条　对吸食、注射毒品后驾驶机动车、船舶、轨道交通等交通运输工具行为的人员，以及正在执行社区戒毒、强制隔离戒毒、社区康复措施的人员，有关部门应当依法注销其相关驾驶证照。
-/

/- 驾驶证照注销。毒后驾驶指定运输工具，或正执行任一所列措施时依法注销相关证照 -/
def mustCancelDrivingCredential (droveListedVehicleAfterUse : Bool) (communityTreatment : Bool) (compulsoryIsolation : Bool) (communityRecovery : Bool) : Bool :=
  droveListedVehicleAfterUse || communityTreatment || compulsoryIsolation || communityRecovery

theorem mustCancelDrivingCredentialRule (droveListedVehicleAfterUse : Bool) (communityTreatment : Bool) (compulsoryIsolation : Bool) (communityRecovery : Bool) :
    mustCancelDrivingCredential droveListedVehicleAfterUse communityTreatment compulsoryIsolation communityRecovery = (droveListedVehicleAfterUse || communityTreatment || compulsoryIsolation || communityRecovery) := rfl

example : mustCancelDrivingCredential false false false true = true := by decide
example : mustCancelDrivingCredential false false false false = false := by decide

/- 原文
第四十三条　对依法查获的毒品，吸食、注射毒品的用具，毒品违法犯罪的非法所得及其收益，以及直接用于实施毒品违法犯罪行为的本人所有的工具、设备、资金，公安机关应当收缴，依照国家规定统一管理或者销毁。
-/

/- 收缴范围和管理。公安机关依法收缴毒品、吸注用具、违法所得收益及本人所有直接用于违法犯罪的工具设备资金，统一管理或销毁 -/
def mustConfiscateDrugRelatedProperty (lawfullySeized : Bool) (controlledDrug : Bool) (consumptionImplement : Bool) (illegalProceeds : Bool) (toolEquipmentOrFunds : Bool) (personallyOwned : Bool) (usedDirectly : Bool) : Bool :=
  lawfullySeized && (controlledDrug || consumptionImplement || illegalProceeds || (toolEquipmentOrFunds && personallyOwned && usedDirectly))

theorem mustConfiscateDrugRelatedPropertyRule (lawfullySeized : Bool) (controlledDrug : Bool) (consumptionImplement : Bool) (illegalProceeds : Bool) (toolEquipmentOrFunds : Bool) (personallyOwned : Bool) (usedDirectly : Bool) :
    mustConfiscateDrugRelatedProperty lawfullySeized controlledDrug consumptionImplement illegalProceeds toolEquipmentOrFunds personallyOwned usedDirectly = (lawfullySeized && (controlledDrug || consumptionImplement || illegalProceeds || (toolEquipmentOrFunds && personallyOwned && usedDirectly))) := rfl

example : mustConfiscateDrugRelatedProperty true false false false true true true = true := by decide
example : mustConfiscateDrugRelatedProperty true false false false true false true = false := by decide

/- 原文
第四十四条　违反本条例规定，法律、行政法规有处罚规定的，依照法律、行政法规予以处罚;构成犯罪的，依法追究刑事责任。
-/

/- 法律责任衔接。违反本条例时适用法律、行政法规规定的处罚，构成犯罪依法追究刑事责任 -/
def hasStatutoryDrugPenalty (ordinanceViolation : Bool) (superiorLawPenalty : Bool) : Bool :=
  ordinanceViolation && superiorLawPenalty

theorem hasStatutoryDrugPenaltyRule (ordinanceViolation : Bool) (superiorLawPenalty : Bool) :
    hasStatutoryDrugPenalty ordinanceViolation superiorLawPenalty = (ordinanceViolation && superiorLawPenalty) := rfl

example : hasStatutoryDrugPenalty true true = true := by decide
example : hasStatutoryDrugPenalty true false = false := by decide

def hasDrugCriminalLiability (ordinanceViolation constitutesCrime : Bool) : Bool :=
  ordinanceViolation && constitutesCrime

theorem drugCriminalLiabilityRule (ordinanceViolation constitutesCrime : Bool) :
    hasDrugCriminalLiability ordinanceViolation constitutesCrime =
      (ordinanceViolation && constitutesCrime) := rfl

example : hasDrugCriminalLiability true true = true := by decide
example : hasDrugCriminalLiability true false = false := by decide

end LocalLaw.«天津市».«本级».«天津市禁毒条例»


/- 《天津市禁毒条例》
天津市人民代表大会常务委员会 · 索引公布日 2017-11-28，施行日 2018-01-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282da5a270ef
-/

namespace LocalLaw.«天津市».«本级».«天津市禁毒条例».Extra21

/- 原文
第二十一条　公安机关负责毒品查缉，毒品原植物禁种，吸贩毒重点问题整治，毒品案件侦查，吸毒人员查处和动态管控，涉毒重点场所整治等工作。
-/

/- 公安禁毒工作职责。公安负责毒品查缉、禁止种植、依法办理案和治理所列相关事项 -/
def policeDrugControlAdministration (publicSecurityAuthority drugControlEnforcement illegalCultivationControl criminalCaseInvestigation designatedVenueGovernance : Bool) : Bool :=
  publicSecurityAuthority && (drugControlEnforcement || illegalCultivationControl || criminalCaseInvestigation || designatedVenueGovernance)

theorem policeDrugControlAdministrationBoundary :
    policeDrugControlAdministration true true true true true = true ∧ policeDrugControlAdministration false true true true true = false := by decide

example : policeDrugControlAdministration true true true true true = true := by decide
example : policeDrugControlAdministration false true true true true = false := by decide

end LocalLaw.«天津市».«本级».«天津市禁毒条例».Extra21
