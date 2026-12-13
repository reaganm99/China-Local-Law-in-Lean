import Std

/- 《锦州市森林防火条例》
锦州市人民代表大会常务委员会 · 索引公布日 2024-12-19，施行日 2025-02-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019469e09da86dda
-/

namespace LocalLaw.«辽宁省».«锦州市».«锦州市森林防火条例»

/- 原文
第十条　森林防火区范围因特殊原因需要调整的，相关产权人或者经营者可以向所在乡镇人民政府、街道办事处或者国有林场、自然保护区、风景名胜区、森林公园、工业园区等的管理机构提出申请，由市、县（市、区）人民政府决定并向社会公布。
市、县（市、区）人民政府根据本行政区域森林防火需要，可以提前进入或者延长森林防火期和高火险期，并向社会公布。
-/

/- 第一款防火区范围调整的行政程序。因特殊原因需要调整范围时，相关产权人或经营者可向所列属地机关或管理机构提出申请。 -/
def mayRequestBoundaryChange (specialReason owner operator listedRecipient : Bool) : Bool :=
  specialReason && (owner || operator) && listedRecipient

theorem boundaryChangeApplicationAllowed (owner operator : Bool)
    (eligible : (owner || operator) = true) :
    mayRequestBoundaryChange true owner operator true = true := by
  simp [mayRequestBoundaryChange, eligible]

example : mayRequestBoundaryChange true false true true = true := by decide
example : mayRequestBoundaryChange true true false false = false := by decide

/- 原文
第二十二条　违反本条例规定，造成森林火灾，构成犯罪的，依法追究刑事责任；尚不构成犯罪的，除依法追究法律责任外，市、县（市、区）人民政府林业主管部门依法可以责令责任人补种树木。
-/

/- 未构成犯罪时依法责令补种的权限。违法造成森林火灾且未构成犯罪时，市、县（市、区）林业主管部门依法可责令责任人补种。 -/
def mayOrderReplanting (violation causedFire isCrime forestryAuthority : Bool) : Bool :=
  violation && causedFire && !isCrime && forestryAuthority

theorem forestryAuthorityMayOrderReplanting :
    mayOrderReplanting true true false true = true := by decide

example : mayOrderReplanting true true false true = true := by decide
example : mayOrderReplanting true true true true = false := by decide

end LocalLaw.«辽宁省».«锦州市».«锦州市森林防火条例»


/- 《锦州市森林防火条例》
锦州市人民代表大会常务委员会 · 索引公布日 2024-12-19，施行日 2025-02-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019469e09da86dda
-/

namespace LocalLaw.«辽宁省».«锦州市».«锦州市森林防火条例».Extra3

/- 原文
第三条　森林防火工作实行市、县（市、区）、乡镇人民政府行政首长负责制，逐级签订森林防火责任书并进行年度考核。
推行林长制，将森林防火工作纳入林长职责范围。
-/

/- 森林防火责任制。市、县（市、区）、乡镇人民政府行政首长负责，逐级签订责任书并进行年度考核，森林防火纳入林长职责。 -/
inductive GovernmentLevel where
  | city | countyLevel | township | other

def coveredLevel : GovernmentLevel → Bool
  | .city | .countyLevel | .township => true
  | .other => false

def responsibilitySystemMet (level : GovernmentLevel)
    (administrativeHeadResponsible responsibilityLettersSignedLevelByLevel
      annualReview forestPreventionInForestChiefDuties : Bool) : Bool :=
  coveredLevel level && administrativeHeadResponsible &&
    responsibilityLettersSignedLevelByLevel && annualReview &&
    forestPreventionInForestChiefDuties

theorem missingAnnualReviewFails (level : GovernmentLevel) :
    responsibilitySystemMet level true true false true = false := by
  cases level <;> decide

example : responsibilitySystemMet .countyLevel true true true true = true := by decide
example : responsibilitySystemMet .township true false true true = false := by decide
example : responsibilitySystemMet .city true true true false = false := by decide
example : responsibilitySystemMet .other true true true true = false := by decide

end LocalLaw.«辽宁省».«锦州市».«锦州市森林防火条例».Extra3
