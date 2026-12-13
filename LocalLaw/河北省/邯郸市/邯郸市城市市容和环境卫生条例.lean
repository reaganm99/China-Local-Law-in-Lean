import Std

/- 《邯郸市城市市容和环境卫生条例》
邯郸市人民代表大会常务委员会 · 索引公布日 2018-04-12，施行日 2018-05-01
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4998a07f72c8
-/

namespace LocalLaw.«河北省».«邯郸市».«邯郸市城市市容和环境卫生条例»

/- 原文
第七条　环境卫生专业规划由城乡规划行政主管部门审查并报县级以上人民政府批准后纳入城乡总体规划。
-/

/- 环境卫生专业规划纳入城乡总体规划的前置程序。须经城乡规划行政主管部门审查，并报县级以上人民政府批准 -/
def sanitationPlanPrerequisites (planningReview governmentApproval : Bool)
    (governmentAtLeastCounty : Bool) : Bool :=
  planningReview && governmentApproval && governmentAtLeastCounty

theorem sanitationPlan_approvalAloneInsufficient (governmentAtLeastCounty : Bool) :
    sanitationPlanPrerequisites false true governmentAtLeastCounty = false := by
  simp [sanitationPlanPrerequisites]

example : sanitationPlanPrerequisites true true true = true := by decide
example : sanitationPlanPrerequisites true true false = false := by decide

/- 原文
第三十四条　户外广告设施不得闲置，闲置的应当无偿用公益广告内容覆盖。公益广告的内容由城市管理行政主管部门会同有关部门确定。
-/

/- 闲置户外广告设施的公益广告覆盖。设施闲置时须无偿覆盖公益广告，内容由城市管理行政主管部门会同有关部门确定 -/
def adFacilityCoverageComplies (idle freePublicInterestCover contentJointlyDetermined : Bool) :
    Bool :=
  !idle || (freePublicInterestCover && contentJointlyDetermined)

theorem adFacility_idleRequiresJointContentDetermination (freePublicInterestCover : Bool) :
    adFacilityCoverageComplies true freePublicInterestCover false = false := by
  simp [adFacilityCoverageComplies]

example : adFacilityCoverageComplies true true true = true := by decide
example : adFacilityCoverageComplies true false true = false := by decide
example : adFacilityCoverageComplies false false false = true := by decide

end LocalLaw.«河北省».«邯郸市».«邯郸市城市市容和环境卫生条例»
