import Std

/- 《太原市人民防空工程管理条例》
太原市人民代表大会常务委员会 · 施行日 2011-09-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128171d8857b5
-/

namespace LocalLaw.«山西省».«太原市».«太原市人民防空工程管理条例»

/- 原文
第十一条　对应当修建防空地下室的工程项目，建设单位未提供人民防空主管部门核发的人民防空工程建设审查批准书；对经批准不修建防空地下室的工程项目，建设单位未提供人民防空主管部门发给的批准文件和足额缴纳易地建设费凭证的，规划部门不得发给建设工程规划许可证，住建部门不得发给建设工程施工许可证，消防部门不得办理相关手续，建设单位不得擅自开工。
-/

/- 建设项目审批材料。须修建与获准不修建的项目适用不同材料要求。 -/
inductive ProjectApprovalStatus where
  | requiredConstruction
  | approvedExemption

def projectApprovalDocumentsComplete (status : ProjectApprovalStatus)
    (constructionApproval exemptionApproval fullPaymentReceipt : Bool) : Bool :=
  match status with
  | .requiredConstruction => constructionApproval
  | .approvedExemption => exemptionApproval && fullPaymentReceipt

theorem approvalDocumentsByProjectStatus (constructionApproval exemptionApproval fullPaymentReceipt : Bool) :
    projectApprovalDocumentsComplete .requiredConstruction constructionApproval exemptionApproval fullPaymentReceipt = constructionApproval ∧
    projectApprovalDocumentsComplete .approvedExemption constructionApproval exemptionApproval fullPaymentReceipt = (exemptionApproval && fullPaymentReceipt) := by
  exact ⟨rfl, rfl⟩

example : projectApprovalDocumentsComplete .requiredConstruction true false false = true := by decide
example : projectApprovalDocumentsComplete .requiredConstruction false true true = false := by decide
example : projectApprovalDocumentsComplete .approvedExemption false true true = true := by decide
example : projectApprovalDocumentsComplete .approvedExemption true true false = false := by decide

/- 原文
第十二条　建设项目竣工后，建设单位应当持建设工程竣工验收报告、建设工程档案认可文件等材料及时报请人民防空主管部门进行人民防空工程专项验收。经验收合格的，人民防空主管部门发给人民防空工程认可书。验收不合格且无法补救的，建设单位应当补建，不能补建的，应当足额缴纳易地建设费。
未取得人民防空工程认可书或者足额缴纳易地建设费凭证的，住建部门不得办理建设项目竣工备案手续，房产部门不得办理房屋所有权证书。
-/

/- 竣工备案及房屋权证的凭证。单独建模竣工备案及房屋所有权证书的凭证要求。 -/
def completionRecordEvidence (recognitionLetter fullPaymentReceipt : Bool) : Bool :=
  recognitionLetter || fullPaymentReceipt

theorem completionRecordRequiresEvidence (recognitionLetter fullPaymentReceipt : Bool) :
    completionRecordEvidence recognitionLetter fullPaymentReceipt = true ↔
      recognitionLetter = true ∨ fullPaymentReceipt = true := by
  cases recognitionLetter <;> cases fullPaymentReceipt <;> decide

example : completionRecordEvidence true false = true := by decide
example : completionRecordEvidence false true = true := by decide
example : completionRecordEvidence false false = false := by decide

end LocalLaw.«山西省».«太原市».«太原市人民防空工程管理条例»


/- 《太原市人民防空工程管理条例》
太原市人民代表大会常务委员会 · 施行日 2011-09-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128171d8857b5
-/

namespace LocalLaw.«山西省».«太原市».«太原市人民防空工程管理条例».Extra1

/- 原文
第一条　为了规范人民防空工程管理，提高城市的整体防护能力，根据《中华人民共和国人民防空法》、《山西省实施〈中华人民共和国人民防空法〉办法》、《山西省人民防空工程建设条例》等法律法规，结合本市实际，制定本条例。
-/

/- 立法目的。规范工程管理是本条例明列的目的。 -/
inductive LegislativePurpose where
  | regulateManagement | improveOverallProtection | other
def statedManagementPurpose : LegislativePurpose → Bool
  | .regulateManagement | .improveOverallProtection => true
  | .other => false
theorem managementPurpose : statedManagementPurpose .regulateManagement = true := by decide
example : statedManagementPurpose .improveOverallProtection = true := by decide
example : statedManagementPurpose .other = false := by decide

/- 原文
第二条　本市行政区域内人民防空工程的建设、使用及其管理活动适用本条例。
本条例所称人民防空工程，包括为保障战时人员与物资掩蔽、人民防空指挥、医疗救护等而单独修建的地下防护建筑（以下简称公用人防工程）；结合民用建筑修建的地下防护建筑（以下简称结建人防工程）；结合城乡地下空间开发利用修建的地下防护建筑（以下简称地开人防工程）。
单体人民防空工程由工程主体、孔口、口部伪装房、设备设施和配套工程（含变配电室、设备房、仓库、管理房、通信和警报线路等设施）等部分组成。
-/

/- 属地和活动范围。本市行政区域内的建设、使用及管理活动适用。 -/
inductive Activity where
  | construction | use | administration | other
def applies (inCity : Bool) (activity : Activity) : Bool :=
  inCity && match activity with
  | .construction | .use | .administration => true
  | .other => false
theorem outsideScope (activity : Activity) : applies false activity = false := by
  cases activity <;> decide
example : applies true .use = true := by decide
example : applies true .other = false := by decide

/- 原文
第四条　市、县（市、区）人民政府应当将人民防空工程的规划和建设纳入国民经济和社会发展计划及城乡总体规划。
人民防空工程建设规划由人民防空主管部门会同相关部门共同编制，与城乡建设同步实施。
编制人民防空工程建设规划应当坚持平战结合、地上地下结合、单建附建结合、配套建设的原则。城乡地下空间开发利用的规划和建设，城乡公共绿地、广场、地下交通干线以及其他重大基础设施的规划和建设，应当满足人民防空需求。
-/

/- 规划纳入与编制。市县两级政府应将规划和建设纳入发展计划及城乡总体规划，建设规划由主管部门会同相关部门编制并与城乡建设同步实施。 -/
def planningCompliance (inDevelopmentPlan inOverallPlan jointlyPrepared synchronous : Bool) : Bool :=
  inDevelopmentPlan && inOverallPlan && jointlyPrepared && synchronous
theorem missingOverallPlan (a b c : Bool) : planningCompliance a false b c = false := by
  cases a <;> rfl
example : planningCompliance true true true true = true := by decide
example : planningCompliance true false true true = false := by decide

/- 原文
第五条　人民防空工程建设项目（包括配套设施及附属工程），属于国防工程和社会公益性建设项目，享受相应的优惠政策。经人民防空主管部门批准建设的人民防空工程，免收城市基础设施配套费、新型墙体材料专项资金、散装水泥专项基金、城市消防设施配套费等规费；供电部门要优先保障人民防空工程的用电需要，并按照民用价格收取费用。
-/

/- 费用待遇。批准建设的项目免收列明规费，供电部门优先保障用电并按民用价格收费。 -/
inductive Charge where
  | infrastructure | wallMaterials | bulkCement | fireFacilities | other
def listedFeeWaived (approved : Bool) (charge : Charge) : Bool :=
  approved && match charge with
  | .infrastructure | .wallMaterials | .bulkCement | .fireFacilities => true
  | .other => false
def electricityCompliant (priority civilianPrice : Bool) : Bool := priority && civilianPrice
theorem noApprovalNoExemption (charge : Charge) :
    listedFeeWaived false charge = false := by cases charge <;> decide
example : listedFeeWaived true .infrastructure = true := by decide
example : listedFeeWaived true .other = false := by decide
example : electricityCompliant true false = false := by decide

/- 原文
第七条　除人民防空指挥、通信等涉密工程外，人民防空工程的设计、施工、监理和防护设备的采购，建设单位应当依法实行招标。
-/

/- 建设单位招标义务。适用所列业务且工程不存在涉密例外时，建设单位应依法招标。 -/
def tenderRequired (listedBusiness classified : Bool) : Bool := listedBusiness && !classified
theorem exceptionToTenderRequirement (listedBusiness : Bool) :
    tenderRequired listedBusiness true = false := by cases listedBusiness <;> decide
example : tenderRequired true false = true := by decide
example : tenderRequired true true = false := by decide

/- 原文
第九条　与地面建筑未同步修建防空地下室的建设项目，应当向人民防空主管部门全额缴纳防空地下室易地建设费；后续按照要求建设的，根据工程进度返还。
-/

/- 易地建设费及返还。未同步修建的项目应全额向主管部门缴费，后续按要求建设时按进度返还。 -/
def fullFeeRequired (synchronous : Bool) : Bool := !synchronous
def progressRefundRequired (synchronous subsequentCompliantConstruction : Bool) : Bool :=
  fullFeeRequired synchronous && subsequentCompliantConstruction
theorem noRefundWithoutCompliantConstruction (synchronous : Bool) :
    progressRefundRequired synchronous false = false := by cases synchronous <;> decide
example : progressRefundRequired false true = true := by decide
example : progressRefundRequired true true = false := by decide

/- 原文
第十条　依法不能同步修建防空地下室的新建民用建筑工程项目，应当减免防空地下室易地建设费：
（一）享受国家优惠政策建设的保障性住房，减半收取；
（二）新建幼儿园、学校教学楼、养老院以及为残疾人修建的生活服务设施等民用建筑，减半收取；
（三）临时民用建筑和危房改造项目原面积部分，予以免收；
（四）因遭受水灾、火灾或者其他不可抗拒的自然灾害造成损坏后按原建筑面积修复的民用建筑，予以免收。
除前款和国家另有规定的减免项目外，各级政府、任何部门和个人不得批准少建、不建防空地下室，不得批准减免易地建设费。
-/

/- 易地建设费减免。依法不能同步修建的新建民用项目按法定类别减半或免收。政府、部门或个人不得在本条及国家另有规定之外批准特例。 -/
inductive FeeCategory where
  | subsidizedHousing | serviceBuilding | temporaryBuilding | originalAreaRenovation
  | originalAreaRestoration | other
def feePercent (qualifyingNewCivilProject : Bool) (category : FeeCategory) : Nat :=
  if qualifyingNewCivilProject then
    match category with
    | .subsidizedHousing | .serviceBuilding => 50
    | .temporaryBuilding | .originalAreaRenovation | .originalAreaRestoration => 0
    | .other => 100
  else 100
def specialApprovalBarred (listedReduction nationalException : Bool) : Bool :=
  !listedReduction && !nationalException
theorem originalAreaRestorationExempt : feePercent true .originalAreaRestoration = 0 := by decide
example : feePercent true .serviceBuilding = 50 := by decide
example : feePercent false .serviceBuilding = 100 := by decide
example : specialApprovalBarred false false = true := by decide
example : specialApprovalBarred false true = false := by decide

/- 原文
第十八条　除涉密工程外，建设或者使用人民防空工程的单位和个人应当设置统一标识，并负责维护管理。
-/

/- 非涉密工程标识责任。非涉密工程的建设或使用单位和个人负责设置统一标识及维护管理。 -/
def markingDuty (builds uses classified : Bool) : Bool := (builds || uses) && !classified
theorem ordinaryUserHasDuty (builds : Bool) : markingDuty builds true false = true := by
  cases builds <;> decide
example : markingDuty true false false = true := by decide
example : markingDuty true false true = false := by decide

/- 原文
第二十条　人民防空工程可依法进行交易，但不得改变人民防空工程的战时功能。
-/

/- 工程交易许可。工程可依法交易，交易不得改变其法定战时功能。 -/
def transactionAllowed (lawful changesProtectedFunction : Bool) : Bool :=
  lawful && !changesProtectedFunction
theorem changeBarsTransaction (lawful : Bool) : transactionAllowed lawful true = false := by
  cases lawful <;> decide
example : transactionAllowed true false = true := by decide
example : transactionAllowed false false = false := by decide

/- 原文
第二十一条　战时或者遇有突发事件时，所有的人民防空工程及设备、设施，由市人民政府统一调配使用。
-/

/- 行政职权主体。出现条文所列状态时，市人民政府是统一调配用的主体。 -/
inductive Authority where
  | cityGovernment | other
deriving DecidableEq
def assignedAuthority (wartime emergency : Bool) : Option Authority :=
  if wartime || emergency then some .cityGovernment else none
theorem emergencyMunicipalAuthority (wartime : Bool) :
    assignedAuthority wartime true = some .cityGovernment := by cases wartime <;> decide
example : assignedAuthority true false = some .cityGovernment := by decide
example : assignedAuthority false false = none := by decide

/- 原文
第二十二条　人民防空工程的维护管理应当落实和执行国家、省有关人民防空工程维护管理的维护责任、技术规程和安全标准。
-/

/- 维护责任。维护管理应落实并执行国家及省规定的维护责任。 -/
def maintenanceDutiesMet (national provincial : Bool) : Bool := national && provincial
theorem provincialDutyRequired (national : Bool) :
    maintenanceDutiesMet national false = false := by cases national <;> decide
example : maintenanceDutiesMet true true = true := by decide
example : maintenanceDutiesMet true false = false := by decide

/- 原文
第二十四条　人民防空工程施工图设计文件未经审查或者审查不合格，建设单位擅自施工，或者建设单位擅自变更施工图设计文件进行施工的，由县级以上人民政府人民防空主管部门责令限期改正；逾期不改正的，责令停止施工。
设计单位未按照人民防空工程设计条件进行人民防空工程设计，或者未经人民防空主管部门批准，擅自变更人民防空工程规范图纸的，取消其人民防空工程设计资质。
-/

/- 行政处理。擅自施工或擅改施工图进行施工的，主管部门责令限期改正，逾期未改正则责令停工。设计单位违反所列义务则取消相关设计资质。 -/
inductive ConstructionOrder where
  | none | correctByDeadline | stop
deriving DecidableEq
def constructionOrder (unauthorizedWork overdueUncorrected : Bool) : ConstructionOrder :=
  if unauthorizedWork then
    if overdueUncorrected then .stop else .correctByDeadline
  else .none
def cancelDesignQualification (violatesDesignConditions unauthorizedChange : Bool) : Bool :=
  violatesDesignConditions || unauthorizedChange
theorem uncuredViolationStopsWork : constructionOrder true true = .stop := by decide
example : constructionOrder true false = .correctByDeadline := by decide
example : constructionOrder false false = .none := by decide
example : cancelDesignQualification false true = true := by decide
example : cancelDesignQualification false false = false := by decide

end LocalLaw.«山西省».«太原市».«太原市人民防空工程管理条例».Extra1


/- 《太原市人民防空工程管理条例》
太原市人民代表大会常务委员会 · 施行日 2011-09-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128171d8857b5
-/

namespace LocalLaw.«山西省».«太原市».«太原市人民防空工程管理条例».Extra14

/- 原文
第十四条　地下空间开发利用的工程项目，按照不低于地下建筑总面积的百分之十五修建防护级别为六级以上的防空地下室。
-/

/- 第十四条配建面积比例和项目范围。仅比较地下空间开发利用项目中符合条文要求的配建面积与地下建筑总面积。两项均按相同面积单位的非负整数输入，合格面积归属与等级由外部认定。总面积须为正，合格部分不超过总面积。未命中可能是数据无效、项目不适用或比例不足。 -/
def meetsAreaShare (withinScope : Bool) (total eligible : Nat) : Bool :=
  withinScope && decide (0 < total ∧ eligible ≤ total ∧ 15 * total ≤ 100 * eligible)

theorem meetsAreaShareIff (total eligible : Nat) (positive : 0 < total)
    (bounded : eligible ≤ total) :
    meetsAreaShare true total eligible = true ↔ 3 * total ≤ 20 * eligible := by
  simp only [meetsAreaShare, Bool.true_and, decide_eq_true_eq]
  omega

theorem moreEligibleArea (total prior current : Nat)
    (passes : meetsAreaShare true total prior = true)
    (larger : prior ≤ current) (bounded : current ≤ total) :
    meetsAreaShare true total current = true := by
  simp only [meetsAreaShare, Bool.true_and, decide_eq_true_eq] at passes ⊢
  omega

example : meetsAreaShare true 100 15 = true := by decide
example : meetsAreaShare true 100 14 = false := by decide
example : meetsAreaShare true 101 15 = false := by decide
example : meetsAreaShare true 101 16 = true := by decide
example : meetsAreaShare true 0 0 = false := by decide
example : meetsAreaShare true 10 11 = false := by decide
example : meetsAreaShare false 100 15 = false := by decide

end LocalLaw.«山西省».«太原市».«太原市人民防空工程管理条例».Extra14
