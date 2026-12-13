import Std

/- 《新乡市户外广告设置管理条例》
新乡市人民代表大会常务委员会 · 索引公布日 2021-02-19，施行日 2021-05-01
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f639510e0d7e
-/

namespace LocalLaw.«河南省».«新乡市».«新乡市户外广告设置管理条例»

/- 原文
第十三条　大型户外广告设置人应当向户外广告设施所在地城市管理行政主管部门提出申请，并提交下列材料：
（一）户外广告设置申请表；
（二）营业执照或者其他证明主体资格合法有效的文件；
（三）设置的位置图及全景彩色效果图；
（四）设置户外广告的场地、建（构）筑物的所有权、使用权证明文件。
-/

/- 大型户外广告设置申请材料与受理机关。向设施所在地城管主管部门提出申请，材料包括申请表、主体资格证明、两种图件与权利证明。 -/
def applicationMeetsRequirements (localDepartment form license otherCredential locationMap
    panoramicRendering rightsProof : Bool) : Bool :=
  localDepartment && form && (license || otherCredential) && locationMap &&
    panoramicRendering && rightsProof

theorem otherCredentialSuffices (license : Bool) :
    applicationMeetsRequirements true true license true true true true = true := by
  cases license <;> rfl

example : applicationMeetsRequirements true true false true true true true = true := rfl
example : applicationMeetsRequirements true true true false true false true = false := rfl

/- 原文
第十六条　电子显示装置类的大型户外广告设置有效期不超过五年，其他大型户外广告设置有效期不超过三年。
期满需要延期的，设置人应当于有效期届满三十日前向原审批机关申请延期，审批机关应当在有效期届满前作出是否准予延期的决定；逾期未作出决定的，视为准予延续。期满后不再设置或者未取得延期许可的，设置人应当于有效期届满之日起十日内自行拆除，并将载体恢复原状。
-/

/- 大型户外广告设置有效期上限。电子显示装置类设置期限最多五年，其他大型户外广告最多三年。 -/
def termWithinLimit (electronicDisplay : Bool) (years : Nat) : Bool :=
  decide (years ≤ if electronicDisplay then 5 else 3)

theorem fiveYearsOnlyForElectronic (electronicDisplay : Bool) :
    termWithinLimit electronicDisplay 5 = electronicDisplay := by
  cases electronicDisplay <;> decide

example : termWithinLimit false 3 = true := by decide
example : termWithinLimit false 4 = false := by decide

/- 原文
第三十条　违反本条例第十一条规定，未按照户外广告设置专项规划设置户外广告的，由城市管理行政主管部门责令限期改正；逾期不改正的，依法强制拆除，处以二千元以上二万元以下罚款。
-/

/- 违反专项规划且逾期不改正的罚款幅度。未按专项规划设置户外广告且被责令限期改正后逾期未改正的，罚款为二千元至二万元。 -/
def fineMeetsRule (violatesPlan correctionDeadlineMissed : Bool) (yuan : Nat) : Bool :=
  violatesPlan && correctionDeadlineMissed && decide (2000 ≤ yuan ∧ yuan ≤ 20000)

theorem fineEndpointsIncluded :
    fineMeetsRule true true 2000 = true ∧ fineMeetsRule true true 20000 = true := by
  decide

example : fineMeetsRule true true 12000 = true := by decide
example : fineMeetsRule true true 20001 = false := by decide
example : fineMeetsRule true false 12000 = false := by decide

end LocalLaw.«河南省».«新乡市».«新乡市户外广告设置管理条例»


/- 《新乡市户外广告设置管理条例》
新乡市人民代表大会常务委员会 · 索引公布日 2021-02-19，施行日 2021-05-01
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f639510e0d7e
-/

namespace LocalLaw.«河南省».«新乡市».«新乡市户外广告设置管理条例».Extra26

/- 原文
第二十六条　户外广告设施的维护、管理由设置人负责，并承担安全检测和检查责任。
-/

/- 户外广告设施设置人的责任。设置人负责维护、管理，并承担安全检测和检查责任 -/
inductive FacilityDuty where
  | maintenance | management | safetyTesting | safetyInspection
  deriving DecidableEq

def facilityDutyAssigned (installer actor : Nat) (duty : FacilityDuty) : Bool :=
  match duty with
  | .maintenance | .management | .safetyTesting | .safetyInspection =>
      decide (actor = installer)

theorem installer_bears_facility_duties (installer : Nat) (duty : FacilityDuty) :
    facilityDutyAssigned installer installer duty = true := by
  cases duty <;> simp [facilityDutyAssigned]

example : facilityDutyAssigned 7 7 .maintenance = true := by decide
example : facilityDutyAssigned 7 7 .management = true := by decide
example : facilityDutyAssigned 7 7 .safetyTesting = true := by decide
example : facilityDutyAssigned 7 7 .safetyInspection = true := by decide
example : facilityDutyAssigned 7 8 .management = false := by decide

end LocalLaw.«河南省».«新乡市».«新乡市户外广告设置管理条例».Extra26
