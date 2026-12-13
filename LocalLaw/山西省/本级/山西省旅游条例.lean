import Std

/- 《山西省旅游条例》
山西省人民代表大会常务委员会 · 索引公布日 2017-12-01，施行日 2018-01-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128038bf44538
-/

namespace LocalLaw.«山西省».«本级».«山西省旅游条例»

/- 原文
第四十一条　旅行社组织旅游，除不可抗力的原因外，未经旅游者书面同意，不得擅自改变线路，变更服务项目，降低服务标准和加收费用。因服务项目价格下调或者不可抗力而减少服务项目的，旅行社应当退还相应的费用。
旅行社组织旅游，应当投保旅行社责任保险，向旅游者推荐相关的旅游者个人保险。
-/

/- 首款擅自变更限制。旅行社组织旅游时，擅自变更线路或服务项目、降低标准或加收费用，且没有不可抗力及旅游者书面同意，构成该款禁止的情形 -/
def unauthorizedTourChange
    (forceMajeure writtenConsent routeChanged serviceChanged loweredStandard extraFee : Bool) : Bool :=
  !forceMajeure && !writtenConsent && (routeChanged || serviceChanged || loweredStandard || extraFee)

theorem serviceChangeProhibited (forceMajeure writtenConsent : Bool) :
    unauthorizedTourChange forceMajeure writtenConsent false true false false =
      (!forceMajeure && !writtenConsent) := by
  cases forceMajeure <;> cases writtenConsent <;> decide

example : unauthorizedTourChange false false false true false false = true := by decide
example : unauthorizedTourChange false true false true false false = false := by decide
example : unauthorizedTourChange true false false true false false = false := by decide

/- 原文
第五十一条　旅游管理部门发现旅游经营者的服务质量不符合国家标准或者行业标准的，应当通知其限期整改;经整改仍不符合要求，通知有关主管部门进行处理;属于旅游经营诚信单位的，应当取消其旅游经营诚信单位资格，并向社会公告。
-/

/- 旅游经营诚信单位资格处理。对服务质量不符国家标准或者行业标准且经整改仍不符合要求的诚信单位，旅游管理部门应取消诚信单位资格并向社会公告 -/
def requiresQualificationRevocationAndNotice
    (failsNational failsIndustry stillFailsAfterCorrection integrityOperator : Bool) : Bool :=
  (failsNational || failsIndustry) && stillFailsAfterCorrection && integrityOperator

theorem persistentDefectQualificationAction
    (stillFailsAfterCorrection integrityOperator : Bool) :
    requiresQualificationRevocationAndNotice false true stillFailsAfterCorrection integrityOperator =
      (stillFailsAfterCorrection && integrityOperator) := by
  cases stillFailsAfterCorrection <;> cases integrityOperator <;> decide

example : requiresQualificationRevocationAndNotice true false true true = true := by decide
example : requiresQualificationRevocationAndNotice true false false true = false := by decide
example : requiresQualificationRevocationAndNotice false true true false = false := by decide

end LocalLaw.«山西省».«本级».«山西省旅游条例»
