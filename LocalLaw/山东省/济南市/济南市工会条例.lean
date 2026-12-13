import Std

/- 《济南市工会条例》
济南市人民代表大会常务委员会 · 索引公布日 2005-11-25
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb12472aa2
-/

namespace LocalLaw.«山东省».«济南市».«济南市工会条例»

/- 原文
第五条　维护职工的合法权益是工会的基本职责。
-/

/- 工会基本职责。将维护职工合法权益列为工会的基本职责。 -/
inductive UnionWork where
  | protectLawfulEmployeeRights | organizeStaffRecreation

def establishesBasicDuty : UnionWork → Bool
  | .protectLawfulEmployeeRights => true
  | .organizeStaffRecreation => false

theorem employeeRightsAreBasicDuty :
    establishesBasicDuty .protectLawfulEmployeeRights = true := by rfl

example : establishesBasicDuty .protectLawfulEmployeeRights = true := by decide
example : establishesBasicDuty .organizeStaffRecreation = false := by decide

/- 原文
第二十条　工会代表职工与用人单位就涉及劳动用工、劳动报酬、工作时间、休息休假、保险福利、劳动安全与卫生、奖惩、裁员、职工培训等事项进行平等协商，签订集体合同和工资集体协议，并对执行情况进行监督。
区域性、行业性工会代表职工与相应的企业组织或者企业代表进行平等协商，签订区域性、行业性集体合同和工资集体协议，并对执行情况进行监督。
-/

/- 集体协商与监督。区分用人单位协商和区域、行业协商的适格对方，并检查平等协商、代表职工、签订两类协议及执行监督。 -/
inductive BargainingLevel where
  | workplace | regional | industry

inductive BargainingParty where
  | employer | enterpriseOrganization | enterpriseRepresentative

def eligibleCounterparty : BargainingLevel → BargainingParty → Bool
  | .workplace, .employer => true
  | .regional, .enterpriseOrganization | .regional, .enterpriseRepresentative => true
  | .industry, .enterpriseOrganization | .industry, .enterpriseRepresentative => true
  | _, _ => false

structure BargainingRecord where
  representsWorkers : Bool
  equalNegotiation : Bool
  collectiveContract : Bool
  collectiveWageAgreement : Bool
  monitorsExecution : Bool

def collectiveProcessComplete (level : BargainingLevel) (party : BargainingParty)
    (record : BargainingRecord) : Bool :=
  eligibleCounterparty level party && record.representsWorkers && record.equalNegotiation &&
    record.collectiveContract && record.collectiveWageAgreement && record.monitorsExecution

theorem collectiveProcessRequiresOversight (level : BargainingLevel) (party : BargainingParty)
    (rep equal contract wage : Bool) :
    collectiveProcessComplete level party ⟨rep, equal, contract, wage, false⟩ = false := by
  simp [collectiveProcessComplete]

example : collectiveProcessComplete .regional .enterpriseRepresentative
    ⟨true, true, true, true, true⟩ = true := by decide
example : collectiveProcessComplete .workplace .enterpriseOrganization
    ⟨true, true, true, true, true⟩ = false := by decide

/- 原文
第三十二条　根据政府委托，工会与有关部门共同做好劳动模范和先进生产（工作）者的评选、表彰、培养和管理工作。
-/

/- 政府委托的劳模和先进人员工作。在政府委托下，模型覆盖工会与有关部门共同行使的评选、表彰、培养、管理。 -/
inductive RecognitionTask where
  | select | commend | cultivate | manage

def jointRecognitionWorkRequired (delegatedByGovernment : Bool) (_task : RecognitionTask) :
    Bool := delegatedByGovernment

theorem jointWorkRequiresDelegation (task : RecognitionTask) :
    jointRecognitionWorkRequired false task = false := by rfl

example : jointRecognitionWorkRequired true .commend = true := by decide
example : jointRecognitionWorkRequired false .manage = false := by decide

/- 原文
第三十八条　破产企业工会所有的财产不属于破产财产，不参加破产财产分配，由上一级工会与企业工会共同清理后移交上一级工会。破产企业欠拨的工会经费依法列入企业破产清偿序列，清偿的经费按有关规定上缴上级工会。
-/

/- 破产企业工会财产与欠拨经费。分别记录工会自有财产的归属、分配、清理、移交，以及欠拨经费的清偿和上缴。 -/
inductive UnionResource where
  | unionOwnedProperty | unpaidUnionDues

structure InsolvencyTreatment where
  estateProperty : Bool
  distributedAsEstate : Bool
  jointInventory : Bool
  handoverToNextHigherUnion : Bool
  claimInSettlementSequence : Bool
  paidAmountsRemittedAsPrescribed : Bool

def unionResourceTreatment : UnionResource → InsolvencyTreatment
  | .unionOwnedProperty => ⟨false, false, true, true, false, false⟩
  | .unpaidUnionDues => ⟨false, false, false, false, true, true⟩

theorem unionAssetsAndArrearsFollowDifferentRules :
    (unionResourceTreatment .unionOwnedProperty).distributedAsEstate = false ∧
    (unionResourceTreatment .unpaidUnionDues).claimInSettlementSequence = true :=
  ⟨rfl, rfl⟩

example : (unionResourceTreatment .unionOwnedProperty).jointInventory = true := by decide
example : (unionResourceTreatment .unionOwnedProperty).estateProperty = false := by decide

/- 原文
第三十九条　县级以上地方各级总工会的离休、退休人员的待遇与国家机关工作人员同等对待。
-/

/- 离退休待遇。按地方总工会级别和人员类别检查本条同等待遇的适用范围。 -/
inductive PersonnelStatus where
  | veteranRetiree | retiree | active

def receivesGovernmentStaffParity (atLeastCountyLevel : Bool) : PersonnelStatus → Bool
  | .veteranRetiree | .retiree => atLeastCountyLevel
  | .active => false

theorem countyAndAboveRetireesReceiveParity :
    receivesGovernmentStaffParity true .veteranRetiree = true ∧
    receivesGovernmentStaffParity true .retiree = true := ⟨rfl, rfl⟩

example : receivesGovernmentStaffParity true .veteranRetiree = true := by decide
example : receivesGovernmentStaffParity false .retiree = false := by decide

end LocalLaw.«山东省».«济南市».«济南市工会条例»
