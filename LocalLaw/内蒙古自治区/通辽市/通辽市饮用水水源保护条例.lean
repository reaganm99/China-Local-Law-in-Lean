import Std

/- 《通辽市饮用水水源保护条例》
通辽市人民代表大会常务委员会 · 索引公布日 2026-08-06，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05701f21d381b
-/

namespace LocalLaw.«内蒙古自治区».«通辽市».«通辽市饮用水水源保护条例»

/- 原文
第三条　本条例所称饮用水水源是指通过公共供水系统，向城乡居民提供生活饮用水的地下水源和地表水源，包括现用、备用和规划的饮用水水源。
-/

/- 饮用水水源的定义。经公共供水系统向城乡居民提供生活饮用水的地下水源或地表水源，包括现用、备用和规划水源。 -/
inductive WaterOrigin where
  | groundwater
  | surfaceWater
  | other
  deriving DecidableEq

inductive SourceStatus where
  | active
  | reserve
  | planned
  | other
  deriving DecidableEq

def drinkingWaterSource (origin : WaterOrigin) (status : SourceStatus)
    (viaPublicSystem forResidentsDomesticDrinking : Bool) : Prop :=
  (origin = .groundwater ∨ origin = .surfaceWater) ∧
  (status = .active ∨ status = .reserve ∨ status = .planned) ∧
  viaPublicSystem = true ∧ forResidentsDomesticDrinking = true

theorem planned_surface_source_in_scope (viaPublicSystem forResidentsDomesticDrinking : Bool)
    (publicSupply : viaPublicSystem = true) (domesticUse : forResidentsDomesticDrinking = true) :
    drinkingWaterSource .surfaceWater .planned viaPublicSystem forResidentsDomesticDrinking :=
  ⟨Or.inr rfl, Or.inr (Or.inr rfl), publicSupply, domesticUse⟩

example : drinkingWaterSource .groundwater .reserve true true := by
  unfold drinkingWaterSource
  decide

example : ¬ drinkingWaterSource .surfaceWater .active false true := by
  unfold drinkingWaterSource
  decide

/- 原文
第十五条　违反本条例规定的行为，《中华人民共和国生态环境法典》、《中华人民共和国水法》、《内蒙古自治区饮用水水源保护条例》等有关法律、法规已经作出具体处罚规定的，从其规定。
-/

/- 已有具体处罚规定的适用。违反本条例且有关法律、法规已对该行为作出具体处罚规定的，从其规定。 -/
def applyExistingPenaltyRule (violatesOrdinance externalRuleSpecifiesPenalty : Bool) : Prop :=
  violatesOrdinance = true ∧ externalRuleSpecifiesPenalty = true

theorem no_article_fifteen_referral_without_violation (externalRuleSpecifiesPenalty : Bool) :
    ¬ applyExistingPenaltyRule false externalRuleSpecifiesPenalty :=
  fun applies => Bool.noConfusion applies.1

example : applyExistingPenaltyRule true true := by
  unfold applyExistingPenaltyRule
  decide

example : ¬ applyExistingPenaltyRule true false := by
  unfold applyExistingPenaltyRule
  decide

end LocalLaw.«内蒙古自治区».«通辽市».«通辽市饮用水水源保护条例»
