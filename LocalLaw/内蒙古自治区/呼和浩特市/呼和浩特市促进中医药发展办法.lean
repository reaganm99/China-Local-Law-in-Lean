import Std

/- 《呼和浩特市促进中医药发展办法》
呼和浩特市人民代表大会常务委员会 · 索引公布日 2024-04-12，施行日 2024-04-12
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f74b1e82c1d2a
-/

namespace LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市促进中医药发展办法»

/- 原文
第六条　市、旗县区人民政府应当将中医药事业发展经费列入本级财政预算，保障中医药事业发展。争取国家和自治区医药卫生、民族文化融合发展、科技研发等方面的项目资金，用于中医药事业发展。
-/

/- 第一款财政预算。市和旗县区政府须将事业发展经费列入本级财政预算 -/
def localBudgetRequirement (cityOrBannerCountyDistrict ownBudget : Bool) : Bool :=
  !cityOrBannerCountyDistrict || ownBudget

theorem coveredGovernmentBudgetRequirement (ownBudget : Bool) :
    localBudgetRequirement true ownBudget = ownBudget := by
  cases ownBudget <;> decide

example : localBudgetRequirement true true = true := by decide
example : localBudgetRequirement true false = false := by decide

/- 原文
第七条　市、旗县区人民政府可以设立蒙医药事业发展基金，通过市场化运作的方式，为蒙医药事业发展筹措资金，保障蒙医药事业可持续健康发展。
鼓励公民、法人和其他组织等社会力量通过捐赠、资助等方式支持发展蒙医药事业，市、旗县区人民政府应当对做出突出贡献的单位和个人给予表彰奖励。
-/

/- 第二款表彰奖励。市和旗县区政府对有突出贡献的单位和个人负有表彰奖励义务 -/
def contributionAwardDue (unit individual outstanding : Bool) : Bool :=
  (unit || individual) && outstanding

theorem unitOrIndividualAward (outstanding : Bool) :
    contributionAwardDue true false outstanding = outstanding ∧
      contributionAwardDue false true outstanding = outstanding := by
  cases outstanding <;> decide

example : contributionAwardDue false true true = true := by decide
example : contributionAwardDue true false false = false := by decide

/- 原文
第八条　市、旗县区人民政府卫生健康行政主管部门应当建立和完善蒙医药从业人员继续教育培训机制，每年继续教育培训率应当达到100%。蒙医医疗以及科研机构，应当按照每年不低于10%的比例选派蒙医药从业人员到高级别医疗机构以及教学科研机构学习深造，提高业务水平。
-/

/- 继续教育年度比例。继续教育培训率须达到百分之百，医疗及科研机构年度选派比例不得低于百分之十 -/
def annualEducationTargets (personnel trained selected : Nat) : Prop :=
  trained = personnel ∧ personnel ≤ 10 * selected

theorem tenPersonnelThresholds (trained selected : Nat) :
    annualEducationTargets 10 trained selected ↔ trained = 10 ∧ 1 ≤ selected := by
  unfold annualEducationTargets
  omega

example : annualEducationTargets 10 10 1 := by unfold annualEducationTargets; decide
example : ¬ annualEducationTargets 10 10 0 := by unfold annualEducationTargets; decide
example : ¬ annualEducationTargets 10 9 1 := by unfold annualEducationTargets; decide

/- 原文
第九条　市、旗县区人民政府卫生健康行政主管部门以及医疗和科研机构，应当建立蒙医药骨干人才培养、引进机制。医疗和科研机构在人才引进、聘任技术岗位、绩效工资分配时应当向蒙医药从业人员倾斜，重点突出蒙医药特色专业和优秀人才。
公立医疗和科研机构在编制外聘用的蒙医药从业人员的专业技术职务晋升及基本薪酬标准，参照事业编制人员标准执行。
-/

/- 第二款编外聘用待遇。公立医疗和科研机构编外聘用的蒙医药从业人员，其专业技术职务晋升及基本薪酬标准参照事业编制人员标准 -/
def usesEstablishedStaffStandards (coveredPublicInstitution outsideEstablishment practitioner : Bool) : Bool :=
  coveredPublicInstitution && outsideEstablishment && practitioner

theorem contractPersonnelReferenceConditions (outsideEstablishment practitioner : Bool) :
    usesEstablishedStaffStandards true outsideEstablishment practitioner = true ↔
      outsideEstablishment = true ∧ practitioner = true := by
  cases outsideEstablishment <;> cases practitioner <;> decide

example : usesEstablishedStaffStandards true true true = true := by decide
example : usesEstablishedStaffStandards false true true = false := by decide

end LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市促进中医药发展办法»


/- 《呼和浩特市促进中医药发展办法》
呼和浩特市人民代表大会常务委员会 · 索引公布日 2024-04-12，施行日 2024-04-12
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f74b1e82c1d2a
-/

namespace LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市促进中医药发展办法».Extra15

/- 原文
第十五条　推广设立名医工作室，鼓励知名蒙医药专家带徒授业，传授蒙医药理论、学术思想、临床经验和诊疗技法，发挥蒙医专家在蒙医诊疗、蒙医药历史文化传承等方面的作用。
-/

/- 蒙医药传承的行政安排。推广工作室，鼓励知名专家带徒授业并在服务和历史文化传承方面发挥作用。 -/
def mongolianMedicineMentorshipPolicy (promotesExpertStudios encouragesExpertApprenticeships promotesTeachingAndKnowledgeTransmission supportsExpertsServiceAndCulturalRoles : Bool) : Bool :=
  promotesExpertStudios && encouragesExpertApprenticeships && promotesTeachingAndKnowledgeTransmission && supportsExpertsServiceAndCulturalRoles

theorem mongolianMedicineMentorshipPolicyIff (promotesExpertStudios encouragesExpertApprenticeships promotesTeachingAndKnowledgeTransmission supportsExpertsServiceAndCulturalRoles : Bool) :
    mongolianMedicineMentorshipPolicy promotesExpertStudios encouragesExpertApprenticeships promotesTeachingAndKnowledgeTransmission supportsExpertsServiceAndCulturalRoles = true ↔ promotesExpertStudios = true ∧ encouragesExpertApprenticeships = true ∧ promotesTeachingAndKnowledgeTransmission = true ∧ supportsExpertsServiceAndCulturalRoles = true := by
  simp [mongolianMedicineMentorshipPolicy, Bool.and_eq_true, and_assoc]

example : mongolianMedicineMentorshipPolicy true true true true = true := by decide
example : mongolianMedicineMentorshipPolicy false true true true = false := by decide
example : mongolianMedicineMentorshipPolicy true false true true = false := by decide
example : mongolianMedicineMentorshipPolicy true true false true = false := by decide
example : mongolianMedicineMentorshipPolicy true true true false = false := by decide

/- 原文
第十六条　鼓励支持将符合条件的蒙医医疗服务项目、蒙药成药、院内制剂和饮片纳入医疗保障范围。
-/

/- 蒙医药医保支持。鼓励符合资格的所列蒙医项目以及蒙药类别进入医保。 -/
def mongolianMedicineInsuranceSupport (coveredServiceOrMedicine qualifies : Bool) : Bool :=
  coveredServiceOrMedicine && qualifies
theorem mongolianMedicineInsuranceSupportIff (coveredServiceOrMedicine qualifies : Bool) :
    mongolianMedicineInsuranceSupport coveredServiceOrMedicine qualifies = true ↔
    coveredServiceOrMedicine = true ∧ qualifies = true := by
  simp [mongolianMedicineInsuranceSupport, Bool.and_eq_true]
example : mongolianMedicineInsuranceSupport true true = true := by decide
example : mongolianMedicineInsuranceSupport true false = false := by decide

end LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市促进中医药发展办法».Extra15
