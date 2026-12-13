import Std

/- 《沈阳市城市道路管理条例》
沈阳市人民代表大会常务委员会 · 索引公布日 2017-10-24，施行日 2017-12-01
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d6e896134e
-/

namespace LocalLaw.«辽宁省».«沈阳市».«沈阳市城市道路管理条例»

/- 原文
第三十五条　新建、扩建、改建的城市道路交付使用后五年内、大修的城市道路竣工后三年内不得挖掘；因特殊情况需要挖掘的，须按管理权限经市或者区、县（市）人民政府批准，并按规定标准三倍交纳道路挖掘修复费。
-/

/- 城市道路保护期内挖掘。分别以交用后五年内及大修竣工后三年内认定保护期。期内因特殊情况挖掘须获有权政府批准，并三倍缴纳修复费 -/
def withinProtectionPeriod (withinFiveYearsOfDelivery withinThreeYearsOfOverhaul : Prop) : Prop :=
  withinFiveYearsOfDelivery ∨ withinThreeYearsOfOverhaul

def excavationMeetsArticle35 (protectedPeriod specialNeed competentGovernmentApproved : Prop)
    (standardFee paidFee : Nat) : Prop :=
  protectedPeriod → specialNeed ∧ competentGovernmentApproved ∧ paidFee = 3 * standardFee

theorem protected_road_excavation_requires_triple_fee (protectedPeriod specialNeed
    competentGovernmentApproved : Prop) (standardFee paidFee : Nat)
    (meets : excavationMeetsArticle35 protectedPeriod specialNeed competentGovernmentApproved
      standardFee paidFee) (inProtectionPeriod : protectedPeriod) : paidFee = 3 * standardFee :=
  (meets inProtectionPeriod).2.2

example : excavationMeetsArticle35 (withinProtectionPeriod False True) True True 100 300 := by
  unfold excavationMeetsArticle35 withinProtectionPeriod
  decide
example : ¬ excavationMeetsArticle35 True True False 100 300 := by
  unfold excavationMeetsArticle35
  decide
example : ¬ excavationMeetsArticle35 True True True 100 100 := by
  unfold excavationMeetsArticle35
  decide

/- 原文
第三十九条　违反本条例第十六条规定，擅自使用未经验收或验收不合格的城市道路的建设单位，由市政设施行政主管部门责令限期改正，给予警告，可以并处工程造价0.2％以上2％以下的罚款。
-/

/- 擅自使用城市道路的建设单位可并处罚款。适用于擅自使用未经验收或验收不合格道路，罚款可并处，限于工程造价百分之零点二至百分之二 -/
def roadUseFinePermitted (unauthorizedUse unaccepted failedAcceptance : Prop)
    (projectCost amount : Nat) : Prop :=
  unauthorizedUse ∧ (unaccepted ∨ failedAcceptance) ∧
    projectCost ≤ 500 * amount ∧ 50 * amount ≤ projectCost

theorem unauthorized_use_fine_within_upper_limit (unauthorizedUse unaccepted failedAcceptance : Prop)
    (projectCost amount : Nat)
    (permitted : roadUseFinePermitted unauthorizedUse unaccepted failedAcceptance projectCost amount) :
    50 * amount ≤ projectCost :=
  permitted.2.2.2

example : roadUseFinePermitted True True False 5000 10 := by
  unfold roadUseFinePermitted
  decide
example : ¬ roadUseFinePermitted True True False 5000 101 := by
  unfold roadUseFinePermitted
  decide
example : ¬ roadUseFinePermitted True False False 5000 100 := by
  unfold roadUseFinePermitted
  decide

end LocalLaw.«辽宁省».«沈阳市».«沈阳市城市道路管理条例»
