import Std

/- 《林芝市红色文化资源保护利用条例》
林芝市人民代表大会常务委员会 · 索引公布日 2023-12-06，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8502a6a53258
-/

namespace LocalLaw.«西藏自治区».«林芝市».«林芝市红色文化资源保护利用条例»

/- 原文
第三条　本条例所称红色文化资源，是指中国共产党领导各族人民在革命、建设、改革进程中和中国特色社会主义新时代伟大实践中，在本市行政区域内形成的具有历史价值、教育意义、纪念意义的红色文化物质资源和精神资源：
（一）重要机构、会议、事件、战役、战斗的遗址或者旧址；
（二）重要人物和具有重要影响的英雄烈士的故居、旧居、活动地、殉难地和遗物；
（三）烈士陵园和纪念堂馆、碑亭、雕塑等纪念设施或者场所；
（四）重要的著作、手稿、文电、报刊、影像、文件、代表性的文学、艺术作品等文献资料和档案资料；
（五）其他与红色文化相关的具有代表性的遗址、遗迹、实物和纪念设施。
-/

/- 红色文化资源的认定范围。形成地点、形成背景、所列价值与资源类别共同限定认定范围。 -/
def resourceScopeCondition (localOrigin : Bool) (coveredContext : Bool) (qualifyingValue : Bool) (listedCategory : Bool) : Bool :=
  localOrigin && coveredContext && qualifyingValue && listedCategory

theorem resourceScope_iff (localOrigin : Bool) (coveredContext : Bool) (qualifyingValue : Bool) (listedCategory : Bool) :
    resourceScopeCondition localOrigin coveredContext qualifyingValue listedCategory = true ↔ ((localOrigin = true ∧ coveredContext = true) ∧ qualifyingValue = true) ∧ listedCategory = true := by
  simp [resourceScopeCondition, Bool.and_eq_true]

example : resourceScopeCondition true true true true = true := by decide
example : resourceScopeCondition false true true true = false := by decide

/- 原文
第五条　红色文化资源保护利用工作，遵循党委领导、人大监督、政府负责、部门协同、社会参与的工作机制。
-/

/- 保护利用工作机制。保护利用工作遵循党委领导、人大监督、政府负责、部门协同、社会参与。 -/
def workMechanismCondition (partyLead : Bool) (congressOversight : Bool) (governmentResponsibility : Bool) (departmentCoordination : Bool) (publicParticipation : Bool) : Bool :=
  partyLead && congressOversight && governmentResponsibility && departmentCoordination && publicParticipation

theorem workMechanism_iff (partyLead : Bool) (congressOversight : Bool) (governmentResponsibility : Bool) (departmentCoordination : Bool) (publicParticipation : Bool) :
    workMechanismCondition partyLead congressOversight governmentResponsibility departmentCoordination publicParticipation = true ↔ (((partyLead = true ∧ congressOversight = true) ∧ governmentResponsibility = true) ∧ departmentCoordination = true) ∧ publicParticipation = true := by
  simp [workMechanismCondition, Bool.and_eq_true]

example : workMechanismCondition true true true true true = true := by decide
example : workMechanismCondition true true true true false = false := by decide

/- 原文
第八条　市、县（市、区）人民政府成立由相关领域专业人士组成的红色文化资源保护利用专家委员会，对红色文化资源调查认定和保护管理等工作提供咨询、论证、评审等意见。
-/

/- 专家委员会的组成与职责。市、县级政府成立专业人士组成的专家委员会，提供咨询、论证、评审等意见。 -/
def expertCommitteeCondition (formed : Bool) (professionalMembers : Bool) (providesOpinion : Bool) : Bool :=
  formed && professionalMembers && providesOpinion

theorem expertCommittee_iff (formed : Bool) (professionalMembers : Bool) (providesOpinion : Bool) :
    expertCommitteeCondition formed professionalMembers providesOpinion = true ↔ (formed = true ∧ professionalMembers = true) ∧ providesOpinion = true := by
  simp [expertCommitteeCondition, Bool.and_eq_true]

example : expertCommitteeCondition true true true = true := by decide
example : expertCommitteeCondition true false true = false := by decide

/- 原文
第二十八条　市、县（市、区）人民政府应当深入挖掘本行政区域红色文化资源的历史价值和时代内涵，推进重点文物保护单位、重点爱国主义教育基地等红色文化资源开放共享，组织开展国防教育、爱国主义教育、革命传统教育和民族团结进步教育，传承红色文化，弘扬老西藏精神、两路精神，铸牢中华民族共同体意识。
-/

/- 红色文化资源开放共享。市、县级政府推进重点文物保护单位、重点爱国主义教育基地等红色文化资源开放共享。 -/
def sharedAccessCondition (coveredGovernment : Bool) (coveredResource : Bool) (promoted : Bool) : Bool :=
  !(coveredGovernment && coveredResource) || promoted

theorem sharedAccess_iff (coveredGovernment : Bool) (coveredResource : Bool) (promoted : Bool) :
    sharedAccessCondition coveredGovernment coveredResource promoted = true ↔ (coveredGovernment = false ∨ coveredResource = false) ∨ promoted = true := by
  simp [sharedAccessCondition, Bool.or_eq_true]

example : sharedAccessCondition true true true = true := by decide
example : sharedAccessCondition true true false = false := by decide

end LocalLaw.«西藏自治区».«林芝市».«林芝市红色文化资源保护利用条例»
