import Std

/- 《合肥市民兵预备役工作条例》
合肥市人民代表大会常务委员会 · 施行日 1999-01-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283621907602
-/

namespace LocalLaw.«安徽省».«合肥市».«合肥市民兵预备役工作条例»

/- 原文
第一条　为了做好民兵、预备役工作，促进国防后备力量建设，根据《中华人民共和国国防法》、《中华人民共和国兵役法》和《民兵工作条例》等法律、法规的有关规定，结合本市实际，制定本条例。
-/

/- 立法目的涉及做好民兵工作和预备役工作。。立法目的涉及做好民兵工作和预备役工作。 -/
def ordinancePurpose (militiaWork reserveWork : Bool) : Bool :=
  militiaWork && reserveWork
theorem ordinancePurposeRule : ordinancePurpose true true = true := by decide
example : ordinancePurpose true true = true := by decide
example : ordinancePurpose true false = false := by decide

/- 原文
第二条　本行政区域内的公民和一切国家机关、团体、企业事业单位、村（居）民委员会，均应遵守本条例。
-/

/- 本市行政区内所列主体应遵守条例。。本市行政区内所列主体应遵守条例。 -/
def ordinanceApplies (withinCity listedSubject : Bool) : Bool :=
  withinCity && listedSubject
theorem ordinanceAppliesRule : ordinanceApplies true true = true := by decide
example : ordinanceApplies true true = true := by decide
example : ordinanceApplies true false = false := by decide

/- 原文
第三条　依法参加民兵组织和服预备役是适龄公民应尽的义务。
乡、民族乡、镇、街道和企业事业单位应依法建立民兵、预备役组织，完成民兵、预备役工作任务。
-/

/- 适龄公民依法负有参加组织与服预备役义务。。适龄公民依法负有参加组织与服预备役义务。 -/
def citizenObligation (eligibleAge statutoryConditions : Bool) : Bool :=
  eligibleAge && statutoryConditions
theorem citizenObligationRule : citizenObligation true true = true := by decide
example : citizenObligation true true = true := by decide
example : citizenObligation true false = false := by decide

/- 原文
第四条　军分区，县、市辖区（以下简称区）人民武装部是本地区的军事领导指挥机关（以下简称军事机关），负责本地区的民兵、预备役工作。
合肥高新技术产业开发区、合肥经济技术开发区和乡（镇）、街道、企业事业单位的人民武装部，是国防体制的组成部分，是民兵、预备役基层工作的领导机构，负责本区域、本单位的民兵、预备役工作。
-/

/- 基层机构负责本区域、本单位的相关工作。。基层机构负责本区域、本单位的相关工作。 -/
def localResponsibility (listedGrassrootsOffice withinItsJurisdiction : Bool) : Bool :=
  listedGrassrootsOffice && withinItsJurisdiction
theorem localResponsibilityRule : localResponsibility true true = true := by decide
example : localResponsibility true true = true := by decide
example : localResponsibility true false = false := by decide

/- 原文
第六条　乡（镇）、街道和中国共产党组织健全的企业事业单位，应当按国家有关规定设立基层人民武装部。
按规定不设基层人民武装部的企业事业单位，应当确定一个部门并指定专人负责民兵、预备役工作。
专职人民武装干部的选拔、配备、培训、使用和待遇按有关规定执行。
-/

/- 不设基层武装部的企事业单位须确定部门并指定专人。。不设基层武装部的企事业单位须确定部门并指定专人。 -/
def designatedPersonnel (designatedDepartment designatedStaff : Bool) : Bool :=
  designatedDepartment && designatedStaff
theorem designatedPersonnelRule : designatedPersonnel true true = true := by decide
example : designatedPersonnel true true = true := by decide
example : designatedPersonnel true false = false := by decide

/- 原文
第七条　未经市人民政府、军分区报请省人民政府和省军区批准，任何部门和单位不得擅自合并、撤销基层人民武装部。
-/

/- 基层机构的撤并不得未经规定的报请及批准程序。。基层机构的撤并不得未经规定的报请及批准程序。 -/
def mergerProceduralClearance (municipalJointReferral provincialJointApproval : Bool) : Bool :=
  municipalJointReferral && provincialJointApproval
theorem mergerProceduralClearanceRule : mergerProceduralClearance true true = true := by decide
example : mergerProceduralClearance true true = true := by decide
example : mergerProceduralClearance true false = false := by decide

/- 原文
第八条　民兵的组建原则和范围除执行有关法律、法规外，还应当执行下列规定：
（一）适龄公民满３０人的企业事业单位，应当建立民兵组织；
（二）分散经营或适龄公民不满３０人以及未建党组织的企业事业单位，应当以街道、行业系统或者企业主管部门为单位建立民兵组织；
（三）农村以行政村为单位建立民兵组织。符合条件的乡镇企业可以单独建立民兵组织。
（四）高等院校、科研机构附属的企业事业单位，邮电通信、交通运输、医疗卫生、民航气象以及与军队专业相关的单位，应当按当地军事机关的要求建立民兵专业技术分队。
-/

/- 企业事业单位适龄公民满三十人的法定组建门槛。。单位类别与人数门槛须同时满足。 -/
def organizationThreshold (enterpriseOrInstitution : Bool) (eligible : Nat) : Bool :=
  enterpriseOrInstitution && decide (30 ≤ eligible)
theorem organizationThresholdRule : organizationThreshold true 30 = true := by decide
example : organizationThreshold true 30 = true := by decide
example : organizationThreshold true 29 = false := by decide

/- 原文
第九条　按照规定不建立民兵组织的单位，应当对符合服兵役条件的男性公民，进行预备役登记。
-/

/- 依法不设民兵组织的单位应为符合条件的男性公民办理预备役登记。。依法不设民兵组织的单位应为符合条件的男性公民办理预备役登记。 -/
def registryObligation (noMilitiaOrganization eligibleMaleCitizen : Bool) : Bool :=
  noMilitiaOrganization && eligibleMaleCitizen
theorem registryObligationRule : registryObligation true true = true := by decide
example : registryObligation true true = true := by decide
example : registryObligation true false = false := by decide

/- 原文
第十一条　民兵、预备役人员的军事训练任务，由上级军事机关逐级下达，各单位必须保证完成。因特殊情况需要减少、免除当年训练任务的，须经市人民政府、军分区报请省人民政府、省军区批准。
-/

/- 特殊情况减少或免除当年任务须经市级共同报请、省级共同批准。。特殊情况减少或免除当年任务须经市级共同报请、省级共同批准。 -/
def annualTaskReductionProcedure (municipalJointReferral provincialJointApproval : Bool) : Bool :=
  municipalJointReferral && provincialJointApproval
theorem annualTaskReductionProcedureRule : annualTaskReductionProcedure true true = true := by decide
example : annualTaskReductionProcedure true true = true := by decide
example : annualTaskReductionProcedure true false = false := by decide

/- 原文
第十二条　民兵军事训练应当在市、县民兵训练基地进行，实施规范化训练。
市、县民兵训练基地由军分区、县人民武装部负责管理，任何单位和个人不得侵占。
-/

/- 对依法管理的基地，单位和个人均不得侵占。。对依法管理的基地，单位和个人均不得侵占。 -/
def occupationBarred (managedBase entityOrPersonOccupies : Bool) : Bool :=
  managedBase && entityOrPersonOccupies
theorem occupationBarredRule : occupationBarred true true = true := by decide
example : occupationBarred true true = true := by decide
example : occupationBarred true false = false := by decide

/- 原文
第十三条　民兵、预备役政治工作应当符合政治思想坚强、政治教育落实、思想工作活跃、带头作用明显的要求，确保民兵、预备役人员政治合格。
-/

/- 政治工作要求政治教育落实及思想工作活跃。。政治工作要求政治教育落实及思想工作活跃。 -/
def educationCriteria (educationImplemented activeIdeologicalWork : Bool) : Bool :=
  educationImplemented && activeIdeologicalWork
theorem educationCriteriaRule : educationCriteria true true = true := by decide
example : educationCriteria true true = true := by decide
example : educationCriteria true false = false := by decide

/- 原文
第十四条　基干民兵应当符合征集新兵的政治条件。基层人民武装部应当会同所在单位及有关部门，每年结合组织整顿对基干民兵进行一次政治审查。
-/

/- 基层机构应会同所在单位及有关部门进行年度审查。。基层机构应会同所在单位及有关部门进行年度审查。 -/
def annualReviewProcedure (annualReview jointReview : Bool) : Bool :=
  annualReview && jointReview
theorem annualReviewProcedureRule : annualReviewProcedure true true = true := by decide
example : annualReviewProcedure true true = true := by decide
example : annualReviewProcedure true false = false := by decide

/- 原文
第二十一条　民兵、预备役工作所需经费，由省人民政府下拨的民兵事业费和市、县、区人民政府财政拨款以及当地人民政府筹集的经费组成。
民兵事业费主要用于购置民兵训练教材、器材，维修武器装备，开展政治工作；财政拨款用于民兵训练基地建设、民兵武器装备仓库建设和民兵、预备役其它有关工作；筹集的费用用于民兵在参加军事训练期间的伙食补助、往返差旅费以及无工资收入民兵的误工补贴等。
-/

/- 本地筹集经费的列举用途含伙食补助及往返差旅费。。本地筹集经费的列举用途含伙食补助及往返差旅费。 -/
def raisedFundsSubsidy (locallyRaisedFunds mealOrTravelAllowance : Bool) : Bool :=
  locallyRaisedFunds && mealOrTravelAllowance
theorem raisedFundsSubsidyRule : raisedFundsSubsidy true true = true := by decide
example : raisedFundsSubsidy true true = true := by decide
example : raisedFundsSubsidy true false = false := by decide

/- 原文
第二十二条　农村的民兵训练经费，由乡（镇）人民政府在国家规定的农民合理负担范围内筹集，存入各乡（镇）设立的民兵训练费筹资专户，专款专用。
县、区统一组织的民兵集中训练经费，由县、区人民武装部根据上级军事机关当年下达的民兵训练任务确定，经县、区人民政府批准，由各乡（镇）按照均衡负担的原则支付。
-/

/- 农村筹资存入乡镇专户并专款专用。。农村筹资存入乡镇专户并专款专用。 -/
def ruralFundHandling (dedicatedAccount restrictedUse : Bool) : Bool :=
  dedicatedAccount && restrictedUse
theorem ruralFundHandlingRule : ruralFundHandling true true = true := by decide
example : ruralFundHandling true true = true := by decide
example : ruralFundHandling true false = false := by decide

/- 原文
第二十三条　城镇民兵训练经费的具体筹集办法由市人民政府根据国家有关规定另行制定。
-/

/- 城镇筹资办法由市政府依国家规定另行制定。。城镇筹资办法由市政府依国家规定另行制定。 -/
def urbanFundingRule (municipalGovernment followsNationalRules : Bool) : Bool :=
  municipalGovernment && followsNationalRules
theorem urbanFundingRuleRule : urbanFundingRule true true = true := by decide
example : urbanFundingRule true true = true := by decide
example : urbanFundingRule true false = false := by decide

/- 原文
第二十四条　城镇筹集的民兵训练经费分别存入市、县、区财政专户，纳入预算外资金管理，专项用于市、县、区组织的民兵集中训练，并接受同级财政、物价、审计等部门的监督。
-/

/- 城镇筹集经费须存入相应财政专户并接受同级监督。。城镇筹集经费须存入相应财政专户并接受同级监督。 -/
def urbanFundOversight (dedicatedTreasuryAccount sameLevelOversight : Bool) : Bool :=
  dedicatedTreasuryAccount && sameLevelOversight
theorem urbanFundOversightRule : urbanFundOversight true true = true := by decide
example : urbanFundOversight true true = true := by decide
example : urbanFundOversight true false = false := by decide

/- 原文
第二十五条　基层人民武装部日常工作经费，由所在单位承担；民兵担负勤务的报酬或者补助，由使用单位支付；企业事业单位武器装备库的修建和改建所需经费，由其自行解决。
-/

/- 基层日常工作经费归所在单位负担。。基层日常工作经费归所在单位负担。 -/
def dailyFundingResponsibility (grassrootsDailyExpense hostUnit : Bool) : Bool :=
  grassrootsDailyExpense && hostUnit
theorem dailyFundingResponsibilityRule : dailyFundingResponsibility true true = true := by decide
example : dailyFundingResponsibility true true = true := by decide
example : dailyFundingResponsibility true false = false := by decide

/- 原文
第二十六条　在民兵、预备役工作中做出显著成绩的单位和个人，由县级以上人民政府和军事机关给予表彰和奖励。
对民兵、预备役组织和个人的嘉奖，由基层人民武装部决定；记三等功，由县、区人民武装部会同同级人民政府决定；记二等功，由军分区会同市人民政府决定；记一等功和授予荣誉称号，由军分区、市人民政府报请省军区、省人民政府决定。
-/

/- 单位或个人成绩显著时，由县级以上政府和军事机关表彰奖励。。单位或个人成绩显著时，由县级以上政府和军事机关表彰奖励。 -/
def commendationAuthority (notableAchievement qualifiedJointAuthorities : Bool) : Bool :=
  notableAchievement && qualifiedJointAuthorities
theorem commendationAuthorityRule : commendationAuthority true true = true := by decide
example : commendationAuthority true true = true := by decide
example : commendationAuthority true false = false := by decide

/- 原文
第二十七条　适龄公民拒绝参加民兵组织和进行预备役登记，民兵、预备役人员逃避军事训练、抢险救灾、维护社会治安等任务，经教育不改的，除强制其履行义务外，并可按下列规定分别予以处理：
（一）国家机关、团体、企业事业单位的职工，给予行政处分；
（二）个体工商户由军事机关提请同级人民政府有关部门处以５００元至１０００元的罚款。
-/

/- 经教育不改的适用对象为个体工商户时，罚款金额在五百至一千元之间。。检验法定主体条件及金额上下限。 -/
def individualFine (coveredIndividualBusiness : Bool) (amount : Nat) : Bool :=
  coveredIndividualBusiness && decide (500 ≤ amount ∧ amount ≤ 1000)
theorem individualFineRule : individualFine true 1000 = true := by decide
example : individualFine true 1000 = true := by decide
example : individualFine true 1001 = false := by decide

/- 原文
第二十八条　应当建立民兵、预备役组织而拒绝建立，擅自合并、撤销基层人民武装部，或者建有民兵、预备役组织而拒不完成本条例规定的民兵、预备役工作任务的单位，由当地军事机关责令改正；拒不改正的，给予通报批评，并可提请同级人民政府有关部门给予该单位５０００元至１００００元的罚款；对负有直接领导责任的主管人员和其他直接责任人员，由所在单位或者上级主管部门给予行政处分。
-/

/- 单位拒不改正时，可按程序提请处以五千至一万元罚款。。检验拒不改正及罚款金额上下限。 -/
def organizationFine (refusedCorrection : Bool) (amount : Nat) : Bool :=
  refusedCorrection && decide (5000 ≤ amount ∧ amount ≤ 10000)
theorem organizationFineRule : organizationFine true 5000 = true := by decide
example : organizationFine true 5000 = true := by decide
example : organizationFine true 4999 = false := by decide

/- 原文
第三十条　专职人民武装干部未完成民兵、预备役工作任务的，由所在单位或者上级军事机关视情给予行政处分；玩忽职守构成犯罪的，依法追究刑事责任。
-/

/- 专职人员未完成规定任务时，由所在单位或上级机关视情给予行政处分。。专职人员未完成规定任务时，由所在单位或上级机关视情给予行政处分。 -/
def disciplineCompetence (taskUnfulfilled competentUnitOrAuthority : Bool) : Bool :=
  taskUnfulfilled && competentUnitOrAuthority
theorem disciplineCompetenceRule : disciplineCompetence true true = true := by decide
example : disciplineCompetence true true = true := by decide
example : disciplineCompetence true false = false := by decide

/- 原文
第三十一条　本条例具体应用中的问题由合肥军分区负责解释。
-/

/- 条例具体应用中的问题由合肥军分区负责解释。。条例具体应用中的问题由合肥军分区负责解释。 -/
def interpretationCompetence (applicationQuestion hefeiMilitarySubdistrict : Bool) : Bool :=
  applicationQuestion && hefeiMilitarySubdistrict
theorem interpretationCompetenceRule : interpretationCompetence true true = true := by decide
example : interpretationCompetence true true = true := by decide
example : interpretationCompetence true false = false := by decide

end LocalLaw.«安徽省».«合肥市».«合肥市民兵预备役工作条例»


/- 《合肥市民兵预备役工作条例》
合肥市人民代表大会常务委员会 · 施行日 1999-01-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283621907602
-/

namespace LocalLaw.«安徽省».«合肥市».«合肥市民兵预备役工作条例».Extra10

/- 原文
第十条　民兵、预备役人员应当依法参加军事训练。
民兵的军事训练由县、区人民武装部组织实施。专职人民武装干部的军事训练，由军分区组织实施。预备役人员的军事训练，由预备役部队组织实施。
-/

/- 训练组织机关的行政分工。民兵、预备役人员依法参加；民兵、专职干部及预备役人员的组织机关各异。 -/
inductive ServiceMemberCategory where
  | militia | professionalCadre | reservist
inductive TrainingAuthority where
  | countyArmedForcesDepartment | militarySubdistrict | reserveFormation
  deriving DecidableEq
def trainingAuthority : ServiceMemberCategory → TrainingAuthority
  | .militia => .countyArmedForcesDepartment
  | .professionalCadre => .militarySubdistrict
  | .reservist => .reserveFormation
theorem trainingCompetentOrganization : trainingAuthority .professionalCadre = .militarySubdistrict := by rfl
example : trainingAuthority .militia = .countyArmedForcesDepartment := by decide
example : trainingAuthority .reservist ≠ .militarySubdistrict := by decide

/- 原文
第十九条　民兵战备执勤的主要任务是：战时配合部队作战，担负各项战斗勤务；平时配合公安机关维护社会治安。
民兵应当完成上级赋予的抢险救灾等紧急任务。
-/

/- 平时协助行政义务节选。平时依法配合治安维护，并完成上级交付的抢险救灾等紧急任务。 -/
def militiaCivilSupportResponsibilities (peacetimePublicSafetyCoordination completesAssignedEmergencyRelief : Bool) : Bool :=
  peacetimePublicSafetyCoordination && completesAssignedEmergencyRelief

theorem militiaCivilSupportResponsibilitiesIff (peacetimePublicSafetyCoordination completesAssignedEmergencyRelief : Bool) :
    militiaCivilSupportResponsibilities peacetimePublicSafetyCoordination completesAssignedEmergencyRelief = true ↔ peacetimePublicSafetyCoordination = true ∧ completesAssignedEmergencyRelief = true := by
  simp [militiaCivilSupportResponsibilities, Bool.and_eq_true]

example : militiaCivilSupportResponsibilities true true = true := by decide
example : militiaCivilSupportResponsibilities false true = false := by decide
example : militiaCivilSupportResponsibilities true false = false := by decide

end LocalLaw.«安徽省».«合肥市».«合肥市民兵预备役工作条例».Extra10
