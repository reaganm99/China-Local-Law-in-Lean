import Std

/- 《重庆市国防教育条例》
重庆市人民代表大会常务委员会 · 索引公布日 2010-11-25
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128091c424b06
-/

namespace LocalLaw.«重庆市».«重庆市国防教育条例»

/- 原文
第十条　教育部门应当把国防教育列入教育工作规划和计划，加强对学校国防教育的指导、监督和检查考核。
-/

/- 教育部门对学校国防教育的规划和管理职责。教育部门应将国防教育纳入教育工作规划和计划，并加强指导、监督、检查考核。 -/
def educationDepartmentMeetsDuties
    (inStrategy inPlan guidance supervision inspectionAssessment : Bool) : Bool :=
  inStrategy && inPlan && guidance && supervision && inspectionAssessment

theorem educationDepartmentRequiresAllItems
    (inStrategy inPlan guidance supervision inspectionAssessment : Bool) :
    educationDepartmentMeetsDuties inStrategy inPlan guidance supervision inspectionAssessment = true ↔
      inStrategy = true ∧ inPlan = true ∧ guidance = true ∧ supervision = true ∧
      inspectionAssessment = true := by
  simp [educationDepartmentMeetsDuties, and_assoc]

example : educationDepartmentMeetsDuties true true true true true = true := by decide
example : educationDepartmentMeetsDuties true true true true false = false := by decide

/- 原文
第十五条　广播电台、电视台、报刊等媒体和政府网站应当开设国防教育节目或者栏目，进行普及国防知识的公益宣传。
-/

/- 媒体及政府网站的公益宣传。适用主体应开设节目或栏目，并据此开展普及国防知识的公益宣传。 -/
def publicEducationMeetsDuty (program column publicInterestEducation : Bool) : Bool :=
  (program || column) && publicInterestEducation

theorem publicEducationRequiresAnOutlet (program column publicInterestEducation : Bool) :
    publicEducationMeetsDuty program column publicInterestEducation = true ↔
      (program = true ∨ column = true) ∧ publicInterestEducation = true := by
  simp [publicEducationMeetsDuty]

example : publicEducationMeetsDuty false true true = true := by decide
example : publicEducationMeetsDuty true true false = false := by decide

/- 原文
第二十条　学校的国防教育是全民国防教育的基础，是素质教育的重要内容。
学校应当把国防教育纳入工作和教学计划，保证国防教育的质量和效果。
-/

/- 学校工作和教学计划及教育质量、效果。学校应将国防教育纳入工作计划和教学计划，并保证质量和效果。 -/
def schoolEducationMeetsDuties
    (inWorkPlan inTeachingPlan quality effectiveness : Bool) : Bool :=
  inWorkPlan && inTeachingPlan && quality && effectiveness

theorem schoolPlanningStillRequiresEffectiveness (effectiveness : Bool) :
    schoolEducationMeetsDuties true true true effectiveness = effectiveness := by
  rfl

example : schoolEducationMeetsDuties true true true true = true := by decide
example : schoolEducationMeetsDuties true false true true = false := by decide

/- 原文
第二十六条　市、区县（自治县）人民政府应当将国防教育工作纳入国民经济和社会发展规划和计划，将国防教育经费列入同级年度财政预算安排，并随着国民经济和社会的发展逐步增加。
-/

/- 市、区县（自治县）政府的发展规划和年度财政预算安排。政府应纳入发展规划及计划，经费纳入同级年度财政预算，并随经济社会发展逐步增加。 -/
def educationFundingMeetsDuties
    (inDevelopmentStrategy inDevelopmentPlan inAnnualBudget increasesWithDevelopment : Bool) : Bool :=
  inDevelopmentStrategy && inDevelopmentPlan && inAnnualBudget && increasesWithDevelopment

theorem developmentPlanningStillRequiresAnnualBudget (inAnnualBudget : Bool) :
    educationFundingMeetsDuties true true inAnnualBudget true = inAnnualBudget := by
  cases inAnnualBudget <;> rfl

example : educationFundingMeetsDuties true true true true = true := by decide
example : educationFundingMeetsDuties true true false true = false := by decide

end LocalLaw.«重庆市».«重庆市国防教育条例»
