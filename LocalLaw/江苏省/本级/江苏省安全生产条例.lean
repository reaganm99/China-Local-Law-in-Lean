import Std

/- 《江苏省安全生产条例》
江苏省人民代表大会常务委员会 · 索引公布日 2023-03-30，施行日 2023-07-01
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb03311b48a8
-/

namespace LocalLaw.«江苏省».«本级».«江苏省安全生产条例»

/- 原文
第九条　工会依法对安全生产工作进行监督，参与生产安全事故调查，提出保障安全生产的建议，维护职工在安全生产方面的合法权益。
生产经营单位的工会依法组织职工参加本单位安全生产工作的民主管理和民主监督，生产经营单位制定或者修改安全生产规章制度、作出有关安全生产的决定，应当听取工会的意见。未组建工会的生产经营单位，由职工和其他从业人员的代表参与本单位安全生产工作的民主管理和民主监督。
-/

/- 工会意见与职工参与。制定、修改相关规章制度或者作出相关决定时应听取工会意见。未组建工会时，由职工和其他从业人员的代表参与民主管理和民主监督。 -/
def mustHearUnion (hasUnion makesRule revisesRule makesDecision : Bool) : Bool :=
  hasUnion && (makesRule || revisesRule || makesDecision)

def representativesParticipate (hasUnion : Bool) : Bool :=
  !hasUnion

theorem unionOpinionTriggers (hasUnion makesRule revisesRule makesDecision : Bool) :
    mustHearUnion hasUnion makesRule revisesRule makesDecision = true ↔
      hasUnion = true ∧ (makesRule = true ∨ revisesRule = true ∨ makesDecision = true) := by
  cases hasUnion <;> cases makesRule <;> cases revisesRule <;> cases makesDecision <;> decide

example : mustHearUnion true false true false = true := by decide
example : mustHearUnion false true false false = false ∧ representativesParticipate false = true := by decide

/- 原文
第五十八条　人民检察院在履行职责中发现负有安全生产监督管理职责的部门违法行使职权或者未依法履行职责，致使国家利益或者社会公共利益受到侵害的，应当提出检察建议，督促其依法履行职责；拒不履行职责的，人民检察院依法向人民法院提起行政公益诉讼。
-/

/- 检察建议与行政公益诉讼。履职中发现监管部门违法行权或未依法履职并致规定利益受损时应提出检察建议；拒不履职的，依法提起行政公益诉讼。 -/
def recommendationRequired (foundInDuties unlawfulExercise failureToPerform injuryFromConduct : Bool) : Bool :=
  foundInDuties && (unlawfulExercise || failureToPerform) && injuryFromConduct

def publicInterestSuitRequired
    (foundInDuties unlawfulExercise failureToPerform injuryFromConduct refusesAfterRecommendation : Bool) : Bool :=
  recommendationRequired foundInDuties unlawfulExercise failureToPerform injuryFromConduct &&
    refusesAfterRecommendation

theorem publicInterestSuitRequiresRefusal
    (foundInDuties unlawfulExercise failureToPerform injuryFromConduct refusesAfterRecommendation : Bool) :
    publicInterestSuitRequired foundInDuties unlawfulExercise failureToPerform injuryFromConduct refusesAfterRecommendation = true ↔
      recommendationRequired foundInDuties unlawfulExercise failureToPerform injuryFromConduct = true ∧
        refusesAfterRecommendation = true := by
  unfold publicInterestSuitRequired
  simp

example : publicInterestSuitRequired true false true true true = true := by decide
example : recommendationRequired true true false true = true ∧
    publicInterestSuitRequired true true false true false = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省安全生产条例»
