import Std

/- 《哈尔滨市妇女权益保障条例》
哈尔滨市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161281c8f585dbb
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c8f585dbb
-/

namespace LocalLaw.«黑龙江省».«哈尔滨市».«哈尔滨市妇女权益保障条例»

/- 原文
第四条　市、区、县（市）妇女儿童工作委员会是同级人民政府的妇女权益保障机构，负责组织、协调、指导、督促有关部门、单位在职责范围内做好妇女权益保障工作。
-/

/- 妇女权益保障机构的层级和职责。市、区、县（市）妇女儿童工作委员会在同级人民政府承担组织、协调、指导和督促职责。 -/
inductive GovernmentLevel where
  | municipal | district | countyLevel
  deriving DecidableEq

inductive RightsCommitteeFunction where
  | organize | coordinate | guide | supervise

def coversRightsWork (committee government : GovernmentLevel) (withinDepartmentMandate : Bool) :
    List RightsCommitteeFunction :=
  if committee = government ∧ withinDepartmentMandate = true then
    [.organize, .coordinate, .guide, .supervise]
  else []

theorem districtCommitteeMatchesDistrictGovernment :
    (coversRightsWork .district .district true).length = 4 := rfl

example : (coversRightsWork .municipal .municipal true).length = 4 := by decide
example : (coversRightsWork .district .countyLevel true).length = 0 := by decide

/- 原文
第二十七条　家庭暴力受害妇女要求提供受害情况证明的，公安机关、社区居民委员会、村民委员会、当事人所在单位、医疗机构等应当及时为其提供。
-/

/- 受害情况证明的提供。家庭暴力受害妇女提出证明请求时，条文列举的机构等应及时提供证明。 -/
inductive ProofProvider where
  | police | residentsCommittee | villagersCommittee | employer | medicalInstitution | other

def timelyProofRequired (womanVictim requested : Bool) (provider : ProofProvider)
    (otherCoveredProvider : Bool) : Bool :=
  womanVictim && requested &&
    (match provider with | .other => otherCoveredProvider | _ => true)

theorem communityCommitteeMustRespond :
    timelyProofRequired true true .residentsCommittee false = true := rfl

example : timelyProofRequired true true .medicalInstitution false = true := by decide
example : timelyProofRequired true false .police false = false := by decide

end LocalLaw.«黑龙江省».«哈尔滨市».«哈尔滨市妇女权益保障条例»
