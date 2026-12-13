import Std

/- 《上海市民兵预备役工作条例》
上海市人民代表大会常务委员会 · 索引公布日 2007-10-10
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f72f6337a7
-/

namespace LocalLaw.«上海市».«本级».«上海市民兵预备役工作条例»

/- 原文
第一条　为了做好民兵工作和预备役工作（以下统称民兵预备役工作），加强国防后备力量建设，根据《中华人民共和国国防法》、《中华人民共和国兵役法》等有关法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的与依据。条例根据国防法、兵役法等有关法律法规，结合本市实际制定。 -/
inductive ReserveBasis where
  | nationalDefenseLaw | militaryServiceLaw
  | localCircumstances

def isNamedReserveBasis : ReserveBasis → Bool
  | .localCircumstances => false
  | _ => true

theorem ReserveNamed : isNamedReserveBasis .militaryServiceLaw = true := by decide

example : isNamedReserveBasis .militaryServiceLaw = true := by decide
example : isNamedReserveBasis .localCircumstances = false := by decide

/- 原文
第六条　各级人民政府、上海警备区、区县人民武装部和预备役部队对在民兵预备役工作中做出显著成绩的单位和个人，给予表彰和奖励。
-/

/- 表彰和奖励。对作出显著成绩的单位或个人给予表彰和奖励。 -/
def reserveRecognition (significantAchievement unit individual : Bool) : Bool :=
  significantAchievement && (unit || individual)

theorem reserveRecognitionApplies : reserveRecognition true false true = true := by decide

example : reserveRecognition true false true = true := by decide
example : reserveRecognition false true false = false := by decide

/- 原文
第十一条　预编入现役部队、编入预备役部队的人员，其工作单位、住所等发生变更的，应当及时向原登记部门报告。
人民武装部和预备役部队应当加强对民兵预备役人员的管理，及时掌握和更新民兵预备役人员的相关信息。
-/

/- 登记资料变更报告。预编入现役或编入预备役部队人员工作单位、住所等变化需及时向原登记部门报告。 -/
def reportRegistryChange (preassigned assignedToReserve relevantChange : Bool) : Bool :=
  (preassigned || assignedToReserve) && relevantChange

theorem reportRegistryChangeApplies : reportRegistryChange false true true = true := by decide

example : reportRegistryChange false true true = true := by decide
example : reportRegistryChange false true false = false := by decide

/- 原文
第十二条　市和区、县人民政府应当把民兵预备役人员的政治教育工作纳入国防教育工作规划。
文化、新闻、出版、广播、电影、电视等部门和单位，应当配合上海警备区、区县人民武装部和预备役部队做好民兵预备役工作的宣传教育。
-/

/- 教育规划。市及区县人民政府将民兵预备役人员的政治教育纳入国防教育规划。 -/
def includeReservePoliticalEducation (cityGovernment districtOrCountyGovernment reservePoliticalEducation : Bool) : Bool :=
  (cityGovernment || districtOrCountyGovernment) && reservePoliticalEducation

theorem includeReservePoliticalEducationApplies : includeReservePoliticalEducation false true true = true := by decide

example : includeReservePoliticalEducation false true true = true := by decide
example : includeReservePoliticalEducation false true false = false := by decide

/- 原文
第十四条　基层人民武装部应当按照有关规定配备专职人民武装干部。专职人民武装干部应当具备政治可靠、身体健康、有一定的军事素质和组织指挥能力等条件。
未经市人民政府和上海警备区批准，不得撤销、合并基层人民武装部。
-/

/- 基层机构的撤销和合并审批。撤销或合并基层人民武装部须经市人民政府和上海警备区共同批准。 -/
def basicDepartmentChangeApproved (municipalApproval garrisonApproval : Bool) : Bool :=
  municipalApproval && garrisonApproval

theorem basicDepartmentChangeApprovedApplies : basicDepartmentChangeApproved true true = true := by decide

example : basicDepartmentChangeApproved true true = true := by decide
example : basicDepartmentChangeApproved true false = false := by decide

/- 原文
第二十四条　民兵事业费由市和区、县分级保障。上海警备区和区、县人民武装部根据年度民兵工作任务，编制民兵事业费预算，由同级人民政府纳入财政预算。
民兵事业费主要用于民兵的军事训练、组织建设、政治工作、武器装备管理以及对企业事业单位保管民兵武器装备的补贴等项开支。
-/

/- 民兵事业费财政预算。依据年度任务编制的民兵事业费预算由同级人民政府纳入财政预算。 -/
def militiaBudgetRecipient (annualTaskBudget sameLevelGovernment : Bool) : Bool :=
  annualTaskBudget && sameLevelGovernment

theorem militiaBudgetRecipientApplies : militiaBudgetRecipient true true = true := by decide

example : militiaBudgetRecipient true true = true := by decide
example : militiaBudgetRecipient true false = false := by decide

/- 原文
第二十五条　预备役部队建设所需经费根据国家和本市有关规定，由部队和本市各级人民政府共同保障。
预编入现役部队或者编入预备役部队的预备役人员，参加训练所需经费由上级军事机关按计划下拨，不足部分由市和区、县人民政府给予补助。
-/

/- 训练经费补助。预编入现役或编入预备役人员的训练经费不足部分由市和区县人民政府补助。 -/
def reserveFundingSupplement (preassigned assignedToReserve fundingShortfall : Bool) : Bool :=
  (preassigned || assignedToReserve) && fundingShortfall

theorem reserveFundingSupplementApplies : reserveFundingSupplement false true true = true := by decide

example : reserveFundingSupplement false true true = true := by decide
example : reserveFundingSupplement false true false = false := by decide

/- 原文
第二十六条　民兵事业费和预备役部队建设经费应当专款专用，严格管理，接受上级军事机关和同级人民政府财政、审计机关监督。
-/

/- 经费专用。民兵事业费和预备役部队建设经费应专款专用。 -/
def reserveFundsRestricted (militiaWorkFunds reserveConstructionFunds : Bool) : Bool :=
  militiaWorkFunds || reserveConstructionFunds

theorem reserveFundsRestrictedApplies : reserveFundsRestricted false true = true := by decide

example : reserveFundsRestricted false true = true := by decide
example : reserveFundsRestricted false false = false := by decide

/- 原文
第二十七条　民兵预备役人员参加军事训练或者执行战备执勤任务期间，其所在单位不得降低其应当享受的工资、奖金等待遇。
民兵预备役人员参加军事训练或者执行战备执勤任务，按照国家和本市有关规定给予补助。
民兵预备役人员参加军事训练或者执行战备执勤任务牺牲、致残的，由当地人民政府按照国家有关规定给予抚恤优待。
-/

/- 工资奖金保护。参加军事训练或执行战备执勤任务期间所在单位不得降低待遇。 -/
def reservePayProtected (duringTraining duringDuty : Bool) : Bool :=
  duringTraining || duringDuty

theorem reservePayProtectedApplies : reservePayProtected false true = true := by decide

example : reservePayProtected false true = true := by decide
example : reservePayProtected false false = false := by decide

/- 原文
第三十四条　区、县人民政府对违反本条例的单位和个人实施行政处罚，由区、县人民政府兵役机关会同有关部门具体办理。
-/

/- 地方行政处罚办理。区县政府对违反条例的单位或个人实施处罚，由本级兵役机关会同有关部门办理。 -/
def districtReservePenaltyHandled (districtOrCountyPenalty violationOfRegulation : Bool) : Bool :=
  districtOrCountyPenalty && violationOfRegulation

theorem districtReservePenaltyHandledApplies : districtReservePenaltyHandled true true = true := by decide

example : districtReservePenaltyHandled true true = true := by decide
example : districtReservePenaltyHandled true false = false := by decide

/- 原文
第三十五条　当事人对区、县人民政府依照本条例做出的行政处罚决定不服的，可以依法向上一级人民政府申请行政复议，也可以依法向人民法院提起行政诉讼，逾期不申请行政复议、不提起诉讼，又不履行处罚决定的，做出行政处罚决定的机关可以申请人民法院强制执行。
-/

/- 强制执行申请条件。期限届满未申请复议、未提起诉讼又不履行处罚决定时，作出处罚的机关可申请法院强制执行。 -/
def reservePenaltyEnforcement (deadlinePassed reviewFiled suitFiled decisionPerformed : Bool) : Bool :=
  deadlinePassed && !reviewFiled && !suitFiled && !decisionPerformed

theorem reservePenaltyEnforcementApplies : reservePenaltyEnforcement true false false false = true := by decide

example : reservePenaltyEnforcement true false false false = true := by decide
example : reservePenaltyEnforcement true true false false = false := by decide

end LocalLaw.«上海市».«本级».«上海市民兵预备役工作条例»


/- 《上海市民兵预备役工作条例》
上海市人民代表大会常务委员会 · 索引公布日 2007-10-10
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f72f6337a7
-/

namespace LocalLaw.«上海市».«本级».«上海市民兵预备役工作条例».Extra8

/- 原文
第八条　民兵预备役人员的编组工作应当根据有利于组织领导、有利于提高质量、有利于执行任务、有利于均衡负担的原则，按照现役部队预编预备役人员、预备役部队预备役人员、基干民兵、普通民兵的顺序进行。
-/

/- 行政原则。行政编组原则包含组织领导、质量、任务执行及负担均衡。 -/
def militiaAdministrativePrinciples8 (administrativeOrganization organizationalLeadership personnelQuality taskReadiness balancedBurden : Bool) : Bool := administrativeOrganization && organizationalLeadership && personnelQuality && taskReadiness && balancedBurden
theorem militiaAdministrativePrinciples8Positive : militiaAdministrativePrinciples8 true true true true true = true := rfl
example : militiaAdministrativePrinciples8 true true true true true = true := rfl
example : militiaAdministrativePrinciples8 true true true true false = false := rfl

/- 原文
第十条　民兵组织和预备役部队每年进行一次组织整顿，并应当接受上海警备区、区县人民武装部和预备役部队上级军事机关的指导和验收。
-/

/- 年度验收程序。组织整顿每年一次，接受规定机关指导验收。 -/
def annualAdministrativeReviewComplies10 (competentReview : Bool) (annualOccurrences : Nat) : Bool :=
  competentReview && decide (annualOccurrences = 1)
theorem annualAdministrativeReview10 : annualAdministrativeReviewComplies10 true 1 = true := by decide
example : annualAdministrativeReviewComplies10 true 2 = false := by decide
example : annualAdministrativeReviewComplies10 false 1 = false := by decide

end LocalLaw.«上海市».«本级».«上海市民兵预备役工作条例».Extra8
