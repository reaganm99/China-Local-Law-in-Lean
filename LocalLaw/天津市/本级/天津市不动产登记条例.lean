import Std

/- 《天津市不动产登记条例》
天津市人民代表大会常务委员会 · 索引公布日 2019-05-30，施行日 2019-05-30
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaccbfdc6b2c
-/

namespace LocalLaw.«天津市».«本级».«天津市不动产登记条例»

/- 原文
第二十三条　不动产权属证书或者不动产登记证明记载的事项应当与不动产登记簿一致；记载不一致的，除有证据证明不动产登记簿确有错误外，以不动产登记簿为准。
-/

/- 登记簿优先的条件。权属证书或登记证明记载与登记簿不一致且无证据证明登记簿确有错误时，以登记簿为准。 -/
def registerControls (conflict provenRegisterError : Bool) : Bool :=
  conflict && !provenRegisterError

theorem registerControlsOnConflict (provenRegisterError : Bool) :
    registerControls true provenRegisterError = !provenRegisterError := rfl

example : registerControls true false = true := rfl
example : registerControls true true = false := rfl
example : registerControls false false = false := rfl

/- 原文
第三十六条　集体土地所有权不动产登记，依照下列规定提出申请：
(一)土地属于村农民集体所有的，由村集体经济组织申请。没有集体经济组织的，由村民委员会代为申请。
(二)土地分别属于村内两个以上农民集体所有的，由村内各集体经济组织申请。没有村集体经济组织的，由村民小组代为申请。
(三)土地属于乡(镇)农民集体所有的，由乡(镇)集体经济组织申请。
-/

/- 集体土地所有权登记的申请主体。按土地所属集体和是否设集体经济组织确定申请主体。 -/
inductive CollectiveScope where
  | village | withinVillage | township

inductive CollectiveApplicant where
  | villageOrganization | villageCommittee | withinVillageOrganizations
  | villageGroups | townshipOrganization
  deriving DecidableEq

def collectiveApplicant (scope : CollectiveScope) (hasOrganization : Bool) :
    CollectiveApplicant :=
  match scope, hasOrganization with
  | .village, true => .villageOrganization
  | .village, false => .villageCommittee
  | .withinVillage, true => .withinVillageOrganizations
  | .withinVillage, false => .villageGroups
  | .township, _ => .townshipOrganization

theorem villageCommitteeFallback :
    collectiveApplicant .village false = .villageCommittee := rfl

example : collectiveApplicant .withinVillage false = .villageGroups := rfl
example : collectiveApplicant .withinVillage true ≠ .villageGroups := by decide
example : collectiveApplicant .township false = .townshipOrganization := rfl

end LocalLaw.«天津市».«本级».«天津市不动产登记条例»


/- 《天津市不动产登记条例》
天津市人民代表大会常务委员会 · 索引公布日 2019-05-30，施行日 2019-05-30
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaccbfdc6b2c
-/

namespace LocalLaw.«天津市».«本级».«天津市不动产登记条例».Extra78

/- 原文
第七十八条　本条例实施前依法制作的不动产登记簿、核发的各类不动产权属证书、登记证明继续有效。
-/

/- 旧有登记簿证书和证明的过渡有效。施行前依法制作核发的登记簿、产权证和登记证明继续有效 -/
def previousPropertyRecordsValidity (legallyMadeBeforeCommencement propertyRegister titleCertificate registrationProof : Bool) : Bool :=
  legallyMadeBeforeCommencement && (propertyRegister || titleCertificate || registrationProof)

theorem previousPropertyRecordsValidityBoundary :
    previousPropertyRecordsValidity true true true true = true ∧ previousPropertyRecordsValidity false true true true = false := by decide

example : previousPropertyRecordsValidity true true true true = true := by decide
example : previousPropertyRecordsValidity false true true true = false := by decide

end LocalLaw.«天津市».«本级».«天津市不动产登记条例».Extra78
