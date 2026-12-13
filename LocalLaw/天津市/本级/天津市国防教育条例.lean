import Std

/- 《天津市国防教育条例》
天津市人民代表大会常务委员会 · 索引公布日 1991-01-29
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc9d5f0cef
-/

namespace LocalLaw.«天津市».«天津市国防教育条例»

/- 原文
第六条　本条例适用于本市行政区域的国家机关、武装力量、社会团体、企业事业单位、居民委员会、村民委员会以及年满六周岁以上的公民。
-/

/- 公民的适用范围。本市行政区域内年满六周岁的公民处于该条规定的适用范围 -/
def article6CitizenCovered (inTianjin : Bool) (ageInYears : Nat) : Prop :=
  inTianjin = true ∧ 6 ≤ ageInYears

theorem fiveYearsOldOutsideScope :
    ¬ article6CitizenCovered true 5 := by
  unfold article6CitizenCovered
  decide

example : article6CitizenCovered true 6 := by
  unfold article6CitizenCovered
  decide

example : ¬ article6CitizenCovered false 18 := by
  unfold article6CitizenCovered
  decide

end LocalLaw.«天津市».«天津市国防教育条例»


/- 《天津市国防教育条例》
天津市人民代表大会常务委员会 · 索引公布日 1991-01-29
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc9d5f0cef
-/

namespace LocalLaw.«天津市».«本级».«天津市国防教育条例».Extra1

/- 原文
第一条　为增强公民的国防观念，振奋民族精神，促进国防建设、经济建设和社会主义精神文明建设，根据宪法、法律的有关规定，结合本市实际情况，制定本条例。
-/

/- 国防教育立法目的。依宪法法律并结合本市实际，增强公民国防观念及促进国防经济精神文明建设 -/
def civilDefenseEducationLegislativeGoals (constitutionalAndStatutoryBasis reflectsLocalCircumstances strengthensCitizenAwareness promotesPublicDevelopment : Bool) : Bool :=
  constitutionalAndStatutoryBasis && reflectsLocalCircumstances && strengthensCitizenAwareness && promotesPublicDevelopment

theorem civilDefenseEducationLegislativeGoalsBoundary :
    civilDefenseEducationLegislativeGoals true true true true = true ∧ civilDefenseEducationLegislativeGoals true true true false = false := by decide

example : civilDefenseEducationLegislativeGoals true true true true = true := by decide
example : civilDefenseEducationLegislativeGoals true true true false = false := by decide

/- 原文
第二条　本条例所称国防教育，是指对公民进行以爱国主义为核心的国防观念、国防知识和启发公民依法履行保卫祖国以及其他国防义务的教育。
-/

/- 国防教育教育对象和内容。对公民开展以爱国主义为核心的国防知识观念与依法履行义务教育 -/
def nationalDefenseEducationDefinition (citizenAudience patriotismCentral defenseAwareness defenseKnowledge legalDutyEducation : Bool) : Bool :=
  citizenAudience && patriotismCentral && (defenseAwareness || defenseKnowledge || legalDutyEducation)

theorem nationalDefenseEducationDefinitionBoundary :
    nationalDefenseEducationDefinition true true true true true = true ∧ nationalDefenseEducationDefinition true false true true true = false := by decide

example : nationalDefenseEducationDefinition true true true true true = true := by decide
example : nationalDefenseEducationDefinition true false true true true = false := by decide

/- 原文
第三条　国防教育的内容，包括国防理论、国防历史、国防法制、国防常识、军事训练、国防体育和形势教育等。
-/

/- 国防教育的民事教学范围。包括国防理论历史法制常识和形势等教育 -/
def civilianDefenseEducationSubjects (defenseEducation theory history legalSystem basicKnowledge publicAffairs : Bool) : Bool :=
  defenseEducation && (theory || history || legalSystem || basicKnowledge || publicAffairs)

theorem civilianDefenseEducationSubjectsBoundary :
    civilianDefenseEducationSubjects true true true true true true = true ∧ civilianDefenseEducationSubjects false true true true true true = false := by decide

example : civilianDefenseEducationSubjects true true true true true true = true := by decide
example : civilianDefenseEducationSubjects false true true true true true = false := by decide

/- 原文
第八条　市和区、县国防教育委员会指定有关部门为其办事机构，负责国防教育的日常工作。
-/

/- 教育委员会日常工作机构。市区县委员会指定有关部门负责日常工作 -/
def defenseEducationCommissionOffice (municipalDistrictOrCountyEducationCommission designatedAgency dailyEducationAdministration : Bool) : Bool :=
  municipalDistrictOrCountyEducationCommission && designatedAgency && dailyEducationAdministration

theorem defenseEducationCommissionOfficeBoundary :
    defenseEducationCommissionOffice true true true = true ∧ defenseEducationCommissionOffice true true false = false := by decide

example : defenseEducationCommissionOffice true true true = true := by decide
example : defenseEducationCommissionOffice true true false = false := by decide

/- 原文
第九条　下列人员为接受国防教育的重点对象：
（一）国家机关、社会团体、企业事业单位的负责人；
（二）高等学校、高中、中等专业学校、中等技工学校以及职业学校的学生；
（三）现役军人、民兵、预备役人员。
-/

/- 重点教育对象。列举单位负责人、所列学校学生及现役民兵预备役为重点对象 -/
def priorityDefenseEducationAudience (institutionalHead listedSchoolStudent activeMilitaryMilitiaOrReservist : Bool) : Bool :=
  institutionalHead || listedSchoolStudent || activeMilitaryMilitiaOrReservist

theorem priorityDefenseEducationAudienceBoundary :
    priorityDefenseEducationAudience true true true = true ∧ priorityDefenseEducationAudience false false false = false := by decide

example : priorityDefenseEducationAudience true true true = true := by decide
example : priorityDefenseEducationAudience false false false = false := by decide

/- 原文
第十条　各级国防教育委员会和各部门、各单位，要在每年建军节、春节前后，开展集中性的国防教育活动，并结合征兵工作或者其他工作，开展多种形式的国防教育活动。
-/

/- 集中教育时点及结合安排。各级有关主体在建军节春节前后开展集中教育，并结合相关工作开展多种活动 -/
def defenseEducationSeasonalArrangements (coveredCommissionOrAgencyOrUnit armyDayPeriod springFestivalPeriod concentratedEducation : Bool) : Bool :=
  coveredCommissionOrAgencyOrUnit && (armyDayPeriod || springFestivalPeriod) && concentratedEducation

theorem defenseEducationSeasonalArrangementsBoundary :
    defenseEducationSeasonalArrangements true true true true = true ∧ defenseEducationSeasonalArrangements true true true false = false := by decide

example : defenseEducationSeasonalArrangements true true true true = true := by decide
example : defenseEducationSeasonalArrangements true true true false = false := by decide

/- 原文
第十二条　各级各类学校应当把国防教育列入教学计划。高等学校、高中、中等专业学校、中等技工学校以及职业学校，通过开设国防教育课、组织实施军事训练等形式进行国防教育；初中和小学结合教学和课外活动进行国防教育。
-/

/- 学校国防教育教学义务。各级各类学校纳入教学计划，中小学依法通过相应课堂和课外方式组织 -/
def schoolDefenseEducationCurriculum (school includedInTeachingPlan listedSecondaryOrHigherSchool primaryOrJuniorHighSchool : Bool) : Bool :=
  school && includedInTeachingPlan && (listedSecondaryOrHigherSchool || primaryOrJuniorHighSchool)

theorem schoolDefenseEducationCurriculumBoundary :
    schoolDefenseEducationCurriculum true true true true = true ∧ schoolDefenseEducationCurriculum true false true true = false := by decide

example : schoolDefenseEducationCurriculum true true true true = true := by decide
example : schoolDefenseEducationCurriculum true false true true = false := by decide

/- 原文
第十三条　人民武装部门和预备役部队应当结合军事训练、政治教育和组织整顿等工作，对民兵、预备役人员进行国防教育。
-/

/- 武装部门与预备役部队教育责任。人民武装部门和预备役部队对民兵预备役开展国防教育 -/
def militiaReservistEducationResponsibility (armedForcesDepartment reserveUnit militia reserveMember education : Bool) : Bool :=
  (armedForcesDepartment || reserveUnit) && (militia || reserveMember) && education

theorem militiaReservistEducationResponsibilityBoundary :
    militiaReservistEducationResponsibility true true true true true = true ∧ militiaReservistEducationResponsibility true true true true false = false := by decide

example : militiaReservistEducationResponsibility true true true true true = true := by decide
example : militiaReservistEducationResponsibility true true true true false = false := by decide

/- 原文
第十五条　新闻、出版、广播、电视和其他文化宣传部门，应当利用报刊和其他出版物、广播、电视、文学艺术等形式以及各种文化场所，做好国防教育工作。
-/

/- 文化宣传部门的教育职责。新闻出版广播电视等文化宣传部门利用媒体文化场所做好国防教育 -/
def mediaDefensePublicEducation (culturalPublicityBody pressOrPublication broadcasting literaryArts culturalVenue education : Bool) : Bool :=
  culturalPublicityBody && (pressOrPublication || broadcasting || literaryArts || culturalVenue) && education

theorem mediaDefensePublicEducationBoundary :
    mediaDefensePublicEducation true true true true true true = true ∧ mediaDefensePublicEducation true true true true true false = false := by decide

example : mediaDefensePublicEducation true true true true true true = true := by decide
example : mediaDefensePublicEducation true true true true true false = false := by decide

/- 原文
第十六条　国防教育的教员从下列人员中选聘：
（一）各部门、各单位的负责人、离退休人员、政治工作人员以及中等以上学校的教员；
（二）人民武装人员、复员转业军人和民兵、预备役人员中能够担任国防教育工作的人员；
（三）现役军人、军事院校的教员。
各级国防教育委员会应当采取措施，培养、培训国防教育师资。
-/

/- 国防教育教员的选聘与培养主体。教员从列举人员中选聘，各级委员会培养培训师资 -/
def defenseEducationInstructorSelection (defenseEducation listedInstructorPool instructorSelected educationCommission instructorTraining : Bool) : Bool :=
  defenseEducation && ((listedInstructorPool && instructorSelected) || (educationCommission && instructorTraining))

theorem defenseEducationInstructorSelectionBoundary :
    defenseEducationInstructorSelection true true true true true = true ∧ defenseEducationInstructorSelection false true true true true = false := by decide

example : defenseEducationInstructorSelection true true true true true = true := by decide
example : defenseEducationInstructorSelection false true true true true = false := by decide

end LocalLaw.«天津市».«本级».«天津市国防教育条例».Extra1
