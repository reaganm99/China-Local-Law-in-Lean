import Std

/- 《上海市法律援助若干规定》
上海市人民代表大会常务委员会 · 索引公布日 2025-09-25，施行日 2025-12-01
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac98468492e5a
-/

namespace LocalLaw.«上海市».«上海市法律援助若干规定»

/- 原文
第十三条　对于诉讼事项的法律援助申请，由办理案件的公安机关、人民检察院、一审人民法院所在地的区法律援助机构受理。对非诉讼事项的法律援助申请，由争议处理机关所在地或者事由发生地的区法律援助机构受理。
申请人就同一事项向两个以上有权受理的法律援助机构提出申请的，由最先收到申请的法律援助机构受理。
法律援助机构之间因受理发生争议的，由市司法行政部门确定的法律援助机构受理。
-/

/- 同一事项多机构受理及受理争议。同一事项向两个以上有权机构申请且无受理争议时，由最先收到申请的机构受理。有受理争议时，由市司法行政部门确定的机构受理。 -/
inductive IntakeBasis where
  | municipalDesignation
  | earliestReceipt
  | ordinaryJurisdiction
  deriving DecidableEq

def intakeBasis (sameMatter intakeDisputed : Bool) (authorizedAgencyCount : Nat) :
    IntakeBasis :=
  if intakeDisputed then .municipalDesignation
  else if sameMatter && decide (2 ≤ authorizedAgencyCount) then .earliestReceipt
  else .ordinaryJurisdiction

theorem intakeDisputeUsesMunicipalDesignation (authorizedAgencyCount : Nat) :
    intakeBasis true true authorizedAgencyCount = .municipalDesignation := by
  rfl

example : intakeBasis true false 2 = .earliestReceipt := by decide
example : intakeBasis true false 1 = .ordinaryJurisdiction := by decide
example : intakeBasis false false 2 = .ordinaryJurisdiction := by decide

end LocalLaw.«上海市».«上海市法律援助若干规定»


/- 《上海市法律援助若干规定》
上海市人民代表大会常务委员会 · 索引公布日 2025-09-25，施行日 2025-12-01
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac98468492e5a
-/

namespace LocalLaw.«上海市».«本级».«上海市法律援助若干规定».Extra7

/- 原文
第七条　本市加强与长江三角洲区域相关省法律援助交流合作，鼓励和支持法律援助机构在信息互通、资源共享、人员培训、宣传教育、异地就近申请、案件移送和办理、质量评估等方面深化区域协作，提高法律援助办理效率和服务水平。
-/

/- 全文。长三角法援机构开展跨区域信息资源、申请移送和质量评估协作。 -/
def legalAidRegionalCooperation7 (yangtzeRiverDeltaJurisdiction legalAidInstitution informationResources trainingPublicity crossRegionApplication caseTransfer qualityAssessment : Bool) : Bool := yangtzeRiverDeltaJurisdiction && legalAidInstitution && (informationResources || trainingPublicity || crossRegionApplication || caseTransfer || qualityAssessment)
theorem legalAidRegionalCooperation7Positive : legalAidRegionalCooperation7 true true false false false false true = true := rfl
example : legalAidRegionalCooperation7 true true false false false false true = true := rfl
example : legalAidRegionalCooperation7 false true false false false false true = false := rfl

end LocalLaw.«上海市».«本级».«上海市法律援助若干规定».Extra7
