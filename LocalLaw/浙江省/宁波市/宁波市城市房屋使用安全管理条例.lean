import Std

/- 《宁波市城市房屋使用安全管理条例》
宁波市人民代表大会常务委员会 · 索引公布日 2015-08-25
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e168f2c5a
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市城市房屋使用安全管理条例»

/- 原文
第二十四条　非住宅房屋装修涉及房屋建筑主体和承重结构变动，或者超过设计标准加大房屋使用荷载的，房屋使用安全责任人应当在施工前委托原设计单位或者具有相应资质等级的设计单位提出设计方案，由具备相应专业施工资质的施工企业进行施工。
对区分所有权建筑物的非住宅房屋实施装修存在前款情形的，还应当经专有部分占本建筑物总面积三分之二以上的所有权人且占总人数三分之二以上的所有权人同意。
-/

/- 第二款的装修同意门槛。区分所有权建筑物的非住宅装修符合第一款情形时，所有权人同意须同时达到专有部分面积和人数各三分之二 -/
def meetsRenovationConsentThreshold
    (approvedArea totalArea approvedOwners totalOwners : Nat) : Prop :=
  2 * totalArea ≤ 3 * approvedArea ∧ 2 * totalOwners ≤ 3 * approvedOwners

theorem renovationConsentRequiresBothThresholds
    {approvedArea totalArea approvedOwners totalOwners : Nat}
    (h : meetsRenovationConsentThreshold approvedArea totalArea approvedOwners totalOwners) :
    2 * totalArea ≤ 3 * approvedArea ∧ 2 * totalOwners ≤ 3 * approvedOwners := by
  exact h

example : meetsRenovationConsentThreshold 60 90 4 6 := by
  unfold meetsRenovationConsentThreshold
  decide

example : ¬ meetsRenovationConsentThreshold 60 90 3 6 := by
  unfold meetsRenovationConsentThreshold
  decide

example : ¬ meetsRenovationConsentThreshold 59 90 4 6 := by
  unfold meetsRenovationConsentThreshold
  decide

/- 原文
第三十九条　危险房屋解危可以采取加固处理、原址重建、成片改造等方式进行。
解危方案涉及多个房屋使用安全责任人的，由房屋使用安全责任人共同协商、决定。
-/

/- 第二款的解危方案决定程序。方案涉及多个房屋使用安全责任人的，由各责任人共同协商、决定 -/
def meetsJointPlanProcedure
    (responsibleParties : Nat) (jointConsultation jointDecision : Bool) : Prop :=
  2 ≤ responsibleParties → jointConsultation = true ∧ jointDecision = true

theorem multiPartyPlanRequiresConsultationAndDecision
    {responsibleParties : Nat} {jointConsultation jointDecision : Bool}
    (h : meetsJointPlanProcedure responsibleParties jointConsultation jointDecision)
    (multiple : 2 ≤ responsibleParties) :
    jointConsultation = true ∧ jointDecision = true := h multiple

example : meetsJointPlanProcedure 2 true true := by
  unfold meetsJointPlanProcedure
  decide

example : ¬ meetsJointPlanProcedure 2 true false := by
  unfold meetsJointPlanProcedure
  decide

example : meetsJointPlanProcedure 1 false false := by
  unfold meetsJointPlanProcedure
  decide

end LocalLaw.«浙江省».«宁波市».«宁波市城市房屋使用安全管理条例»


/- 《宁波市城市房屋使用安全管理条例》
宁波市人民代表大会常务委员会 · 索引公布日 2015-08-25
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e168f2c5a
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市城市房屋使用安全管理条例».Extra29

/- 原文
第二十九条　本条例所称的房屋安全鉴定，除另有规定外，是指依法设立的房屋安全鉴定机构对房屋使用安全状况进行鉴别和判定。
-/

/- 房屋安全鉴定一般定义。如无另行规定，由依法设立的机构鉴别判定房屋使用安全。 -/
def defaultBuildingSafetyAssessment (exception lawfulAgency assessmentOfSafeUse : Bool) : Bool :=
  !exception && lawfulAgency && assessmentOfSafeUse
theorem defaultBuildingSafetyAssessmentIff (lawfulAgency assessmentOfSafeUse : Bool) :
    defaultBuildingSafetyAssessment false lawfulAgency assessmentOfSafeUse = true ↔
    lawfulAgency = true ∧ assessmentOfSafeUse = true := by
  simp [defaultBuildingSafetyAssessment, Bool.and_eq_true]
example : defaultBuildingSafetyAssessment false true true = true := by decide
example : defaultBuildingSafetyAssessment false false true = false := by decide

end LocalLaw.«浙江省».«宁波市».«宁波市城市房屋使用安全管理条例».Extra29
