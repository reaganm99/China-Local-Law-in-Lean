import Std

/- 《甘孜藏族自治州森林草原防灭火条例》
甘孜藏族自治州人民代表大会常务委员会 · 索引公布日 2021-01-28，施行日 2021-02-01
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b33f75092454
-/

namespace LocalLaw.«四川省».«甘孜藏族自治州».«甘孜藏族自治州森林草原防灭火条例»

/- 原文
第四条　自治州、县（市）人民政府应当将森林草原防灭火基础设施建设等纳入国民经济和社会发展规划及年度工作计划；将森林草原火灾预防、扑救、装备和队伍建设等经费列入本级预算，安排专项经费，并根据实际需要逐年增加。
鼓励探索和建立森林草原防灭火多元化的社会投入机制。
-/

/- 规划与经费。基础设施纳入两类规划，经费纳入预算并设专项；实际需要增加时安排增加。 -/
def budgetReady (developmentPlan annualPlan budget special needIncrease increased : Bool) : Bool :=
  developmentPlan && annualPlan && budget && special && (!needIncrease || increased)

theorem noIncreaseFailsWhenNeeded (developmentPlan annualPlan budget special : Bool) :
    budgetReady developmentPlan annualPlan budget special true false = false := by
  simp [budgetReady]

example : budgetReady true true true true false false = true := by decide
example : budgetReady true false true true true true = false := by decide

/- 原文
第五条　森林草原防灭火工作涉及两个以上行政区域的，有关地方人民政府应当建立森林草原防灭火联防联灭机制，确定联防联灭区域，建立联防联灭制度，明确联防联灭职责，实行信息共享，共同做好联防联灭区域内的森林草原防灭火工作。
-/

/- 跨区域行政协作。工作涉及至少两个行政区域时，要求有关政府建立联防联灭机制并落实区域、制度、职责、信息共享和协作。 -/
def coordinationReady
    (regions : Nat) (mechanism area rules duties sharing jointWork : Bool) : Bool :=
  if 2 ≤ regions then mechanism && area && rules && duties && sharing && jointWork
  else true

theorem crossRegionWithoutSharingFails (regions : Nat) (covered : 2 ≤ regions)
    (mechanism area rules duties jointWork : Bool) :
    coordinationReady regions mechanism area rules duties false jointWork = false := by
  simp [coordinationReady, covered]

example : coordinationReady 2 true true true true true true = true := by decide
example : coordinationReady 3 true true true true false true = false := by decide

end LocalLaw.«四川省».«甘孜藏族自治州».«甘孜藏族自治州森林草原防灭火条例»


/- 《甘孜藏族自治州森林草原防灭火条例》
甘孜藏族自治州人民代表大会常务委员会 · 索引公布日 2021-01-28，施行日 2021-02-01
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b33f75092454
-/

namespace LocalLaw.«四川省».«甘孜藏族自治州».«甘孜藏族自治州森林草原防灭火条例».Extra3

/- 原文
第三条　森林草原防灭火工作坚持人民至上、生命至上、预防为主、防灭结合、科学扑救、安全第一的方针，坚持政府领导、部门协作、分级负责、分级响应、属地管理、社会参与的原则。
-/

/- 治理原则。防灭火行政组织坚持政府领导、部门协作、分级负责及响应、属地管理与社会参与。 -/
def wildfireGovernance3 (governmentLead interdepartmental gradedResponsibility gradedResponse territorialAdministration socialParticipation : Bool) : Bool := governmentLead && interdepartmental && gradedResponsibility && gradedResponse && territorialAdministration && socialParticipation
theorem wildfireGovernance3Positive : wildfireGovernance3 true true true true true true = true := rfl
example : wildfireGovernance3 true true true true true true = true := rfl
example : wildfireGovernance3 true false true true true true = false := rfl

/- 原文
第十二条　村（居）民委员会应当协助做好本辖区森林草原防火工作，将森林草原防火纳入村规民约、居民公约，并按照森林草原火灾应急预案和森林草原火灾应急处置办法的规定，协助做好森林草原火灾应急处置工作。
-/

/- 全文。村居委员会分别在本辖区协助防火，纳入公约并依预案协助处置。 -/
def villageFireCommitteeDuty12 (villageCommittee residentsCommittee withinArea assistsPrevention includesCommunityRules assistsUnderEmergencyPlan : Bool) : Bool := (villageCommittee || residentsCommittee) && withinArea && assistsPrevention && includesCommunityRules && assistsUnderEmergencyPlan
theorem villageFireCommitteeDuty12Positive : villageFireCommitteeDuty12 false true true true true true = true := rfl
example : villageFireCommitteeDuty12 false true true true true true = true := rfl
example : villageFireCommitteeDuty12 true false true true false true = false := rfl

end LocalLaw.«四川省».«甘孜藏族自治州».«甘孜藏族自治州森林草原防灭火条例».Extra3
