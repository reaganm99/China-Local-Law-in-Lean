import Std

/- 《内蒙古自治区标准化条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2022-03-29，施行日 2022-05-01
https://flk.npc.gov.cn/detail?id=ff808181806a99b401806fb5d1003f28
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区标准化条例»

/- 原文
第十一条　自治区人民政府标准化行政主管部门和经其批准的盟行政公署、设区的市人民政府标准化行政主管部门，可以在农牧业、工业、服务业以及社会事业等领域制定地方标准。
地方标准的技术要求不得低于强制性国家标准的相关技术要求。
-/

/- 地方标准制定机关及技术底线。自治区标准化行政主管部门以及经其批准的盟、设区的市标准化行政主管部门可以制定地方标准，技术要求不得低于强制性国家标准的相关技术要求。 -/
inductive Article11Authority where
  | autonomousRegion
  | league
  | cityWithDistricts
  | other

def article11MayFormLocalStandard (authority : Article11Authority)
    (approvedByRegion meetsNationalFloor : Bool) : Bool :=
  (match authority with
    | .autonomousRegion => true
    | .league | .cityWithDistricts => approvedByRegion
    | .other => false) && meetsNationalFloor

theorem article11_requires_national_floor (authority : Article11Authority)
    (approvedByRegion meetsNationalFloor : Bool)
    (eligible : article11MayFormLocalStandard authority approvedByRegion meetsNationalFloor = true) :
    meetsNationalFloor = true := by
  cases meetsNationalFloor
  · simp [article11MayFormLocalStandard] at eligible
  · rfl

example : article11MayFormLocalStandard .cityWithDistricts true true = true := rfl
example : article11MayFormLocalStandard .league false true = false := rfl
example : article11MayFormLocalStandard .autonomousRegion false false = false := rfl

/- 原文
第三十四条　旗县级以上人民政府标准化行政主管部门和有关行政主管部门，可以通过委托具有资质的第三方机构或者聘请专家的方式开展团体标准、企业标准监督抽查和评价工作，发现有关社会团体、企业未按照规定开展标准制定、自我声明公开等工作的，应当督促其整改。
-/

/- 监督抽查及发现问题后的督促整改。旗县级以上标准化及有关行政主管部门可通过委托具有资质的第三方机构或者聘请专家，对团体标准、企业标准开展监督抽查和评价。发现未按规定开展标准制定、自我声明公开等工作的，应当督促整改。 -/
inductive Article34ReviewMethod where
  | thirdParty (qualified : Bool)
  | hiredExpert

def article34MayReview (competentAuthority groupOrEnterpriseStandard : Bool)
    (method : Article34ReviewMethod) : Bool :=
  competentAuthority && groupOrEnterpriseStandard &&
    (match method with
     | .thirdParty qualified => qualified
     | .hiredExpert => true)

def article34MustUrgeRectification (competentAuthority groupOrEnterpriseStandard : Bool)
    (formulationViolation disclosureViolation otherCoveredViolation : Bool) : Bool :=
  competentAuthority && groupOrEnterpriseStandard &&
    (formulationViolation || disclosureViolation || otherCoveredViolation)

theorem article34_disclosure_noncompliance_requires_rectification
    (formulationViolation otherCoveredViolation : Bool) :
    article34MustUrgeRectification true true formulationViolation true
      otherCoveredViolation = true := by
  simp [article34MustUrgeRectification]

example : article34MayReview true true (.thirdParty false) = false := rfl
example : article34MayReview true true .hiredExpert = true := rfl
example : article34MustUrgeRectification true true false true false = true := rfl
example : article34MustUrgeRectification true true false false false = false := rfl

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区标准化条例»
