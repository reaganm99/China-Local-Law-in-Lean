import Std

/- 《重庆市民兵预备役工作条例》
重庆市人民代表大会常务委员会 · 索引公布日 2026-07-30，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05acda9da5ccc
-/

namespace LocalLaw.«重庆市».«本级».«重庆市民兵预备役工作条例»

/- 原文
第一条　为加强全市民兵组织建设和预备役人员工作，根据《中华人民共和国预备役人员法》、《民兵工作条例》等法律、行政法规，结合本市实际，制定本条例。
-/

/- 目的条款。加强民兵组织建设与预备役人员工作是立法目的。 -/
def ordinancePurpose (organization personnelWork : Bool) : Bool :=
  organization && personnelWork

theorem ordinancePurpose_criterion (organization personnelWork : Bool) :
    ordinancePurpose organization personnelWork = (organization && personnelWork) := rfl

example : ordinancePurpose true true = true := rfl
example : ordinancePurpose true false = false := rfl

/- 原文
第五条　重庆警备区和各区县（自治县）人民武装部是本地区的军事领导指挥机关兼同级人民政府的兵役机关，在上级军事机关和同级人民政府的领导下，负责本行政区域的民兵、预备役工作。
乡（镇）、街道办事处和企业事业单位人民武装部负责本区域、本单位的民兵、预备役工作。
未设立人民武装部的企业事业单位，应当确定相关机构或指定专人负责本单位的民兵、预备役工作。
-/

/- 单位指定职责承担者。未设人民武装部的企事业单位可确定相关机构或指定专人负责本单位相关工作。 -/
def internalAssignment (designatedOffice designatedPerson : Bool) : Bool :=
  designatedOffice || designatedPerson

theorem internalAssignment_criterion (designatedOffice designatedPerson : Bool) :
    internalAssignment designatedOffice designatedPerson = (designatedOffice || designatedPerson) := rfl

example : internalAssignment true false = true := rfl
example : internalAssignment false false = false := rfl

/- 原文
第六条　基层人民武装部和企事业单位及其有关人员，在民兵、预备役工作中做出显著成绩的，由区县（自治县）人民政府或者军事领导指挥机关给予表彰或奖励；对做出特殊贡献的人员，按国家和本市的有关规定，给予记功、晋级或者授予荣誉称号以及其他奖励。
对在战备值勤和军事训练中受伤、致残、牺牲的民兵、预备役人员，按照国家和本市有关规定给予优待和抚恤。
-/

/- 表彰主体。显著成绩由区县政府或者军事领导指挥机关给予表彰或奖励。 -/
def commendationAuthority (countyGovernment militaryAuthority : Bool) : Bool :=
  countyGovernment || militaryAuthority

theorem commendationAuthority_criterion (countyGovernment militaryAuthority : Bool) :
    commendationAuthority countyGovernment militaryAuthority = (countyGovernment || militaryAuthority) := rfl

example : commendationAuthority true false = true := rfl
example : commendationAuthority false false = false := rfl

/- 原文
第二十五条　民兵工作经费由下列费用组成：
（一）市人民政府安排的民兵事业费；
（二）国家安排的民兵军事训练经费以及区县（自治县）人民政府对民兵的补助经费；
（三）区县（自治县）军事领导指挥机关及民兵的基础设施、训练基地建设、维修、管理费用；
（四）县级以上民兵武器装备仓库建设、维修、管理费用；
（五）财政专项补贴。
预备役人员工作所需经费，按照有关规定列入财政预算。
-/

/- 财政预算范围。预备役人员工作所需经费按有关规定列入财政预算。 -/
def reserveBudgetScope (reserveWork necessaryExpense : Bool) : Bool :=
  reserveWork && necessaryExpense

theorem reserveBudgetScope_criterion (reserveWork necessaryExpense : Bool) :
    reserveBudgetScope reserveWork necessaryExpense = (reserveWork && necessaryExpense) := rfl

example : reserveBudgetScope true true = true := rfl
example : reserveBudgetScope false true = false := rfl

/- 原文
第二十六条　各级人民政府保障民兵、预备役工作的必要经费，民兵、预备役工作经费的增长应当与民兵、预备役建设发展需求和本市经济发展水平相适应。
县级以上人民政府应当将同级军事领导指挥机关民兵的基础设施、训练基地和武器装备仓库建设、维修、管理费用以及国家和市规定的其他费用列入年度财政预算。
-/

/- 经费增长协调要求。经费增长应同时适应工作建设发展需求及本市经济发展水平。 -/
def budgetGrowthCriteria (matchesNeeds matchesEconomy : Bool) : Bool :=
  matchesNeeds && matchesEconomy

theorem budgetGrowthCriteria_criterion (matchesNeeds matchesEconomy : Bool) :
    budgetGrowthCriteria matchesNeeds matchesEconomy = (matchesNeeds && matchesEconomy) := rfl

example : budgetGrowthCriteria true true = true := rfl
example : budgetGrowthCriteria true false = false := rfl

/- 原文
第二十七条　民兵军事训练补助经费按当年下达的民兵军事训练任务所需经费执行。
各乡（镇）、街道办事处用于开展基层民兵工作的经费，纳入财政预算。
国家机关、人民团体、企业事业单位人民武装工作经费由所在单位解决。
-/

/- 单位经费承担。国家机关、人民团体及企事业单位的相关工作经费由所在单位解决。 -/
def unitFunding (listedEmployer fundedByEmployer : Bool) : Bool :=
  listedEmployer && fundedByEmployer

theorem unitFunding_criterion (listedEmployer fundedByEmployer : Bool) :
    unitFunding listedEmployer fundedByEmployer = (listedEmployer && fundedByEmployer) := rfl

example : unitFunding true true = true := rfl
example : unitFunding false true = false := rfl

/- 原文
第二十九条　民兵参加军事训练，是国家机关、团体、企业事业单位职工的，参加军事训练期间原享受的工资、奖金和福利待遇不变，由原单位照常发给，其伙食补助和往返差旅费由原单位按规定报销；其他人员，由区县（自治县）人民政府给予误工补贴。
本市依法保障预备役人员参战、参加军事训练、担负战备勤务、执行非战争军事行动任务期间的待遇。
-/

/- 职工工资福利。职工参训期间由原单位按原待遇发放工资、奖金和福利。 -/
def employeeBenefits (salaryContinued bonusContinued benefitsContinued : Bool) : Bool :=
  salaryContinued && bonusContinued && benefitsContinued

theorem employeeBenefits_criterion (salaryContinued bonusContinued benefitsContinued : Bool) :
    employeeBenefits salaryContinued bonusContinued benefitsContinued = (salaryContinued && bonusContinued && benefitsContinued) := rfl

example : employeeBenefits true true true = true := rfl
example : employeeBenefits false true true = false := rfl

/- 原文
第三十七条　对处罚决定不服的单位和个人，可依法申请行政复议或者向人民法院提起诉讼，逾期既不申请复议也不提起诉讼又不履行处罚决定的，作出处罚决定的机关可申请有管辖权的人民法院强制执行。
-/

/- 申请强制执行。逾期未复议、未起诉且未履行，处罚机关可向有管辖权法院申请强制执行。 -/
def enforcementApplication (periodExpired noReview noSuit noCompliance : Bool) : Bool :=
  periodExpired && noReview && noSuit && noCompliance

theorem enforcementApplication_criterion (periodExpired noReview noSuit noCompliance : Bool) :
    enforcementApplication periodExpired noReview noSuit noCompliance = (periodExpired && noReview && noSuit && noCompliance) := rfl

example : enforcementApplication true true true true = true := rfl
example : enforcementApplication false true true true = false := rfl

end LocalLaw.«重庆市».«本级».«重庆市民兵预备役工作条例»


/- 《重庆市民兵预备役工作条例》
重庆市人民代表大会常务委员会 · 索引公布日 2026-07-30，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05acda9da5ccc
-/

namespace LocalLaw.«重庆市».«本级».«重庆市民兵预备役工作条例».Extra7

/- 原文
第七条　符合预备役条件的公民，经选拔补充成为预备役人员，预编到现役部队或者编入预备役部队服预备役。
凡十八周岁至三十五周岁符合服兵役条件的男性公民（以下称适龄人员），除应征服现役和预备役的以外，编入民兵组织。
民兵分为基干民兵和普通民兵。二十八周岁以下的退出现役的士兵和经过军事训练的人员，以及选定参加军事训练的人员，编为基干民兵；其余十八周岁至三十五周岁符合服兵役条件的男性公民，编为普通民兵。
根据需要，吸收女性公民参加基干民兵。
少数民族自治地区的基干民兵的年龄可以适当放宽。
-/

/- 普通编入年龄范围和身份。十八至三十五岁的适龄男性，符合服役条件且未应征现役或预备役时列入民兵。基干吸纳及自治地区放宽属另列分支。 -/
def militiaGeneralEnrollment (male eligibleForService activeOrReserveService : Bool) (age : Nat) : Bool :=
  male && eligibleForService && !activeOrReserveService && decide (18 ≤ age ∧ age ≤ 35)
theorem ageRangeForOrdinaryEnrolment (age : Nat) :
    militiaGeneralEnrollment true true false age = true ↔ 18 ≤ age ∧ age ≤ 35 := by
  simp [militiaGeneralEnrollment]
example : militiaGeneralEnrollment true true false 35 = true := by decide
example : militiaGeneralEnrollment true true false 36 = false := by decide
example : militiaGeneralEnrollment true true true 18 = false := by decide

/- 原文
第十三条　基干民兵的政治教育，采取集中教育与其它方式相结合的办法进行，集中教育纳入军事训练计划，与军事训练统一实施。
-/

/- 政治教育组织。集中教育与其他方式结合，纳入统一计划与实施。仅核对组织安排。 -/
def militiaPoliticalEducationGovernance (combinesGroupAndOtherTeaching includedInTrainingPlan implementedTogether : Bool) : Bool :=
  combinesGroupAndOtherTeaching && includedInTrainingPlan && implementedTogether

theorem militiaPoliticalEducationGovernanceIff (combinesGroupAndOtherTeaching includedInTrainingPlan implementedTogether : Bool) :
    militiaPoliticalEducationGovernance combinesGroupAndOtherTeaching includedInTrainingPlan implementedTogether = true ↔ combinesGroupAndOtherTeaching = true ∧ includedInTrainingPlan = true ∧ implementedTogether = true := by
  simp [militiaPoliticalEducationGovernance, Bool.and_eq_true, and_assoc]

example : militiaPoliticalEducationGovernance true true true = true := by decide
example : militiaPoliticalEducationGovernance false true true = false := by decide
example : militiaPoliticalEducationGovernance true false true = false := by decide
example : militiaPoliticalEducationGovernance true true false = false := by decide

/- 原文
第十五条　民兵组织的年度军事训练任务，由市人民政府和重庆警备区下达，区县（自治县）人民政府和军事领导指挥机关应当按要求完成任务。因特殊情况需要减少、免除当年训练任务的，须经市人民政府和重庆警备区批准。
-/

/- 年度任务下达及减免。市政府与警备区下达任务，区县履行；特殊情况需两者批准方可减免。 -/
def militiaTaskRelief (exceptionalCircumstances cityApproved garrisonApproved : Bool) : Bool :=
  exceptionalCircumstances && cityApproved && garrisonApproved
theorem militiaTaskReliefApprovalIff (exceptionalCircumstances cityApproved garrisonApproved : Bool) :
    militiaTaskRelief exceptionalCircumstances cityApproved garrisonApproved = true ↔
    exceptionalCircumstances = true ∧ cityApproved = true ∧ garrisonApproved = true := by
  simp [militiaTaskRelief, Bool.and_eq_true, and_assoc]
example : militiaTaskRelief true true true = true := by decide
example : militiaTaskRelief true true false = false := by decide

/- 原文
第十七条　各区县（自治县）应当建立民兵训练基地。训练基地由区县（自治县）人民武装部管理和使用。
民兵的军事训练必须在训练基地集中进行。
-/

/- 训练基地行政职责。区县建立基地，县级人武部管理使用，培训在基地集中实施。仅核对机构职责和范围。 -/
def countyTrainingSiteAdministration (countyEstablishesBase countyArmedForcesDepartmentManages designatedBaseUsed : Bool) : Bool :=
  countyEstablishesBase && countyArmedForcesDepartmentManages && designatedBaseUsed

theorem countyTrainingSiteAdministrationIff (countyEstablishesBase countyArmedForcesDepartmentManages designatedBaseUsed : Bool) :
    countyTrainingSiteAdministration countyEstablishesBase countyArmedForcesDepartmentManages designatedBaseUsed = true ↔ countyEstablishesBase = true ∧ countyArmedForcesDepartmentManages = true ∧ designatedBaseUsed = true := by
  simp [countyTrainingSiteAdministration, Bool.and_eq_true, and_assoc]

example : countyTrainingSiteAdministration true true true = true := by decide
example : countyTrainingSiteAdministration false true true = false := by decide
example : countyTrainingSiteAdministration true false true = false := by decide
example : countyTrainingSiteAdministration true true false = false := by decide

/- 原文
第十八条　民兵军事训练的教材、器材及其他必需物资，由军事领导指挥机关分级负责保障。
-/

/- 保障职责分配。培训物资由军事领导指挥机关按层级承担保障责任。 -/
def trainingLogisticsAdministrativeAssignment (responsibleCommandAuthority tieredAssignment coversNecessaryTrainingResources : Bool) : Bool :=
  responsibleCommandAuthority && tieredAssignment && coversNecessaryTrainingResources

theorem trainingLogisticsAdministrativeAssignmentIff (responsibleCommandAuthority tieredAssignment coversNecessaryTrainingResources : Bool) :
    trainingLogisticsAdministrativeAssignment responsibleCommandAuthority tieredAssignment coversNecessaryTrainingResources = true ↔ responsibleCommandAuthority = true ∧ tieredAssignment = true ∧ coversNecessaryTrainingResources = true := by
  simp [trainingLogisticsAdministrativeAssignment, Bool.and_eq_true, and_assoc]

example : trainingLogisticsAdministrativeAssignment true true true = true := by decide
example : trainingLogisticsAdministrativeAssignment false true true = false := by decide
example : trainingLogisticsAdministrativeAssignment true false true = false := by decide
example : trainingLogisticsAdministrativeAssignment true true false = false := by decide

/- 原文
第二十八条　区县（自治县）的民兵、预备役工作财政预算经费，由区县（自治县）人民武装部统一使用，专项用于专职人民武装干部和民兵的军事训练，组织预备役登记及预备役人员选拔补充，以及上级军事领导指挥机关组织的重大活动等。
各乡（镇）、街道办事处民兵、预备役工作经费，专项用于开展基层民兵、预备役工作。
-/

/- 专款预算管理。区县预算由县级人武部统一使用并专款专用，乡镇街道预算专用于基层工作。 -/
def militiaBudgetAdministration (countyArmedForcesDepartmentManagesCountyFunds countyFundsEarmarkedForListedPurposes townshipFundsEarmarkedForGrassrootsWork : Bool) : Bool :=
  countyArmedForcesDepartmentManagesCountyFunds && countyFundsEarmarkedForListedPurposes && townshipFundsEarmarkedForGrassrootsWork

theorem militiaBudgetAdministrationIff (countyArmedForcesDepartmentManagesCountyFunds countyFundsEarmarkedForListedPurposes townshipFundsEarmarkedForGrassrootsWork : Bool) :
    militiaBudgetAdministration countyArmedForcesDepartmentManagesCountyFunds countyFundsEarmarkedForListedPurposes townshipFundsEarmarkedForGrassrootsWork = true ↔ countyArmedForcesDepartmentManagesCountyFunds = true ∧ countyFundsEarmarkedForListedPurposes = true ∧ townshipFundsEarmarkedForGrassrootsWork = true := by
  simp [militiaBudgetAdministration, Bool.and_eq_true, and_assoc]

example : militiaBudgetAdministration true true true = true := by decide
example : militiaBudgetAdministration false true true = false := by decide
example : militiaBudgetAdministration true false true = false := by decide
example : militiaBudgetAdministration true true false = false := by decide

/- 原文
第三十八条　民兵的权利义务、工作职责、纪律及违纪责任，由重庆警备区制定。
-/

/- 制定权限。重庆警备区制定权利义务、职责、纪律与责任规则。 -/
def militiaAdministrativeRulemaking (rulesIssuedByChongqingGarrison coversRightsAndDuties coversWorkResponsibilities coversDisciplineAndLiability : Bool) : Bool :=
  rulesIssuedByChongqingGarrison && coversRightsAndDuties && coversWorkResponsibilities && coversDisciplineAndLiability

theorem militiaAdministrativeRulemakingIff (rulesIssuedByChongqingGarrison coversRightsAndDuties coversWorkResponsibilities coversDisciplineAndLiability : Bool) :
    militiaAdministrativeRulemaking rulesIssuedByChongqingGarrison coversRightsAndDuties coversWorkResponsibilities coversDisciplineAndLiability = true ↔ rulesIssuedByChongqingGarrison = true ∧ coversRightsAndDuties = true ∧ coversWorkResponsibilities = true ∧ coversDisciplineAndLiability = true := by
  simp [militiaAdministrativeRulemaking, Bool.and_eq_true, and_assoc]

example : militiaAdministrativeRulemaking true true true true = true := by decide
example : militiaAdministrativeRulemaking false true true true = false := by decide
example : militiaAdministrativeRulemaking true false true true = false := by decide
example : militiaAdministrativeRulemaking true true false true = false := by decide
example : militiaAdministrativeRulemaking true true true false = false := by decide

end LocalLaw.«重庆市».«本级».«重庆市民兵预备役工作条例».Extra7
