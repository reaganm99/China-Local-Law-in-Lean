import Std

/- 《唐山市全域旅游促进条例》
唐山市人民代表大会常务委员会 · 索引公布日 2019-04-01，施行日 2019-07-01
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd244c7cb4a1b
-/

namespace LocalLaw.«河北省».«唐山市».«唐山市全域旅游促进条例»

/- 原文
第二十二条　对符合国家和省旅游产业政策，经营期在十年以上，且投资额较大、带动作用强的旅游开发项目、景区基础设施建设项目，所在地县级人民政府可以按适当比例给予贷款贴息支持或者采取以奖代补等形式给予资金扶持。
-/

/- 旅游项目资金扶持。对两类项目按国家及省产业政策、经营期、投资额和带动作用判断地方政府可给予扶持的条件，定性要件由个案事实输入 -/
inductive TourismProjectKind where
  | tourismDevelopment
  | scenicInfrastructure
  | other

def coveredTourismProject : TourismProjectKind → Bool
  | .tourismDevelopment | .scenicInfrastructure => true
  | .other => false

def qualifiesForDiscretionarySupport (kind : TourismProjectKind) (operatingYears : Nat)
    (nationalPolicy provincialPolicy substantialInvestment strongSpillover : Bool) : Bool :=
  coveredTourismProject kind && decide (10 ≤ operatingYears) &&
    nationalPolicy && provincialPolicy && substantialInvestment && strongSpillover

theorem tenYearsMeetsSupportDurationThreshold (kind : TourismProjectKind)
    (covered : coveredTourismProject kind = true) :
    qualifiesForDiscretionarySupport kind 10 true true true true = true := by
  simp [qualifiesForDiscretionarySupport, covered]

example : qualifiesForDiscretionarySupport .tourismDevelopment 10 true true true true = true := by decide
example : qualifiesForDiscretionarySupport .scenicInfrastructure 9 true true true true = false := by decide
example : qualifiesForDiscretionarySupport .scenicInfrastructure 12 true false true true = false := by decide

/- 原文
第二十八条　旅游从业人员的工资标准不得低于本市的最低工资标准。旅游企业应当按照劳动合同、劳动保障等法律、法规的规定，与员工签订劳动合同并为其缴纳各项社会保险。
-/

/- 旅游从业人员劳动权益。对旅游企业与其员工建模工资不低于本市最低标准、签订劳动合同以及缴纳各项社会保险三项并列要求 -/
def meetsTourismEmploymentRequirements (wage cityMinimum : Nat)
    (contractSigned allSocialInsurancePaid : Bool) : Bool :=
  decide (cityMinimum ≤ wage) && contractSigned && allSocialInsurancePaid

theorem adequateWageAndContractDoNotReplaceInsurance (wage cityMinimum : Nat)
    (adequate : cityMinimum ≤ wage) :
    meetsTourismEmploymentRequirements wage cityMinimum true false = false := by
  simp [meetsTourismEmploymentRequirements, adequate]

example : meetsTourismEmploymentRequirements 2200 2200 true true = true := by decide
example : meetsTourismEmploymentRequirements 2199 2200 true true = false := by decide
example : meetsTourismEmploymentRequirements 2300 2200 true false = false := by decide

end LocalLaw.«河北省».«唐山市».«唐山市全域旅游促进条例»


/- 《唐山市全域旅游促进条例》
唐山市人民代表大会常务委员会 · 索引公布日 2019-04-01，施行日 2019-07-01
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd244c7cb4a1b
-/

namespace LocalLaw.«河北省».«唐山市».«唐山市全域旅游促进条例».Extra54

/- 原文
第五十四条　景区及周边不符合全域旅游发展规划和景区规划、破坏旅游环境和景观的设施，由所在地县级以上人民政府限期拆除、迁移或者改建。
-/

/- 不合规划设施处置。景区及周边有不符合相关规划并破坏旅游环境和景观的设施，由所在地县级以上政府限期拆除、迁移或改建。 -/
def tourismFacilityRemedy (insideOrAroundScenicSite inconsistentWithApplicableTourismPlans harmsTourismEnvironmentAndLandscape localCountyOrHigherGovernment orderedRemovalRelocationOrRetrofitByDeadline : Bool) : Bool :=
  !(insideOrAroundScenicSite && inconsistentWithApplicableTourismPlans && harmsTourismEnvironmentAndLandscape) || (localCountyOrHigherGovernment && orderedRemovalRelocationOrRetrofitByDeadline)
theorem tourismFacilityRemedyRequired (localCountyOrHigherGovernment orderedRemovalRelocationOrRetrofitByDeadline : Bool) :
    tourismFacilityRemedy true true true localCountyOrHigherGovernment orderedRemovalRelocationOrRetrofitByDeadline = true ↔ localCountyOrHigherGovernment = true ∧ orderedRemovalRelocationOrRetrofitByDeadline = true := by
  simp [tourismFacilityRemedy, Bool.and_eq_true]
example : tourismFacilityRemedy true true true true true = true := by decide
example : tourismFacilityRemedy true true true false true = false := by decide

end LocalLaw.«河北省».«唐山市».«唐山市全域旅游促进条例».Extra54
