import Std

/-
《北京市精神卫生条例》 · 2006年12月8日通过，2007年3月1日起施行
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f523b4fb8
-/

namespace LocalLaw.«北京市».«精神卫生»

/- 原文
第四十五条 精神疾病患者康复后，依法享有受教育、就业等方面的权利。

精神疾病患者康复后，有权参加职业技能培训，提高就业能力，劳动和社会保障部门、残联应当推动其就业培训、安置等工作。

在劳动关系存续期间或者聘用合同期内，用人单位不得在规定的医疗期内以罹患精神疾病为由解除与精神疾病患者的劳动关系或者聘用关系；精神疾病患者康复后，在劳动关系存续期间或者聘用合同期内，其所在单位应当为其安排适当的工作，在待遇和福利等方面不得歧视。
-/

-- 仅建模第三款关于解除关系的禁止，不涉及康复后的工作安排和待遇。
@[reducible]
def dismissalProhibited (activeRelation medicalPeriod illnessGround : Bool) : Prop :=
  activeRelation = true ∧ medicalPeriod = true ∧ illnessGround = true

theorem protectionAppliesDuringMedicalPeriod (medicalPeriod : Bool) :
    dismissalProhibited true medicalPeriod true ↔ medicalPeriod = true := by
  simp [dismissalProhibited]

example : dismissalProhibited true true true := by decide
example : ¬ dismissalProhibited true false true := by decide
example : ¬ dismissalProhibited true true false := by decide
example : ¬ dismissalProhibited false true true := by decide

end LocalLaw.«北京市».«精神卫生»


/- 《北京市精神卫生条例》
北京市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161280f523b4fb8
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f523b4fb8
-/

namespace LocalLaw.«北京市».«本级».«北京市精神卫生条例».Extra44

/- 原文
第四十四条　精神疾病患者享有通讯、会见来访者、处理私人财物等合法权益；因病情或者治疗等原因需要限制住院精神疾病患者上述权益时，医师或者护士应当将理由告知该精神疾病患者或者其监护人、近亲属，并由医疗机构在病历中记录。
-/

/- 限制住院患者权益的通知记录程序。受限制时医师护士应告知患者或其监护人近亲属理由，医疗机构记入病历 -/
def psychiatricInpatientRightsRestrictionProcedure (psychiatricInpatient restrictionsOnListedRights physicianOrNurseNotice patientNotified guardianNotified closeRelativeNotified recordedByInstitution : Bool) : Bool :=
  psychiatricInpatient && restrictionsOnListedRights && physicianOrNurseNotice && (patientNotified || guardianNotified || closeRelativeNotified) && recordedByInstitution

theorem psychiatricInpatientRightsRestrictionProcedureBoundary :
    psychiatricInpatientRightsRestrictionProcedure true true true true true true true = true ∧ psychiatricInpatientRightsRestrictionProcedure true true true true true true false = false := by decide

example : psychiatricInpatientRightsRestrictionProcedure true true true true true true true = true := by decide
example : psychiatricInpatientRightsRestrictionProcedure true true true true true true false = false := by decide

/- 原文
第四十六条　参加本市基本医疗保险的精神疾病患者的医疗费用，按照国家和本市基本医疗保险的规定执行。农村精神疾病患者的医疗费用，按照新型农村合作医疗制度的规定执行。
-/

/- 精神疾病患者医疗费的制度适用。参加本市基本医保依国家本市规定，农村患者医疗费用依新农合规定 -/
def psychiatricMedicalExpenseRegime (psychiatricPatient enrolledMunicipalInsurance appliesBasicInsuranceRules ruralPatient appliesRuralCooperativeRules : Bool) : Bool :=
  psychiatricPatient && ((enrolledMunicipalInsurance && appliesBasicInsuranceRules) || (ruralPatient && appliesRuralCooperativeRules))

theorem psychiatricMedicalExpenseRegimeBoundary :
    psychiatricMedicalExpenseRegime true true true true true = true ∧ psychiatricMedicalExpenseRegime false true true true true = false := by decide

example : psychiatricMedicalExpenseRegime true true true true true = true := by decide
example : psychiatricMedicalExpenseRegime false true true true true = false := by decide

/- 原文
第四十七条　具有本市户籍，无生活来源和劳动能力，又无法定赡养人、抚（扶）养人，或者法定赡养人、抚（扶）养人没有赡养、抚（扶）养能力的精神疾病患者，由民政部门指定的精神卫生医疗机构收治，医疗费用按照有关规定执行。
服现役期间罹患精神疾病的具有本市户籍的退伍、转业军人，其精神疾病的医疗费用，按照有关规定执行。
-/

/- 民政指定机构收治的资格。本市户籍、无生活来源和劳动能力、无法定扶养人或扶养人无扶养能力者由指定机构收治 -/
def civilAffairsDesignatedCareEligibility (psychiatricPatient beijingHouseholdRegistration noLivelihood noWorkCapacity hasLegalSupporter supporterUnable : Bool) : Bool :=
  psychiatricPatient && beijingHouseholdRegistration && noLivelihood && noWorkCapacity && (!hasLegalSupporter || supporterUnable)

theorem civilAffairsDesignatedCareEligibilityBoundary :
    civilAffairsDesignatedCareEligibility true true true true true true = true ∧ civilAffairsDesignatedCareEligibility true true true true true false = false := by decide

example : civilAffairsDesignatedCareEligibility true true true true true true = true := by decide
example : civilAffairsDesignatedCareEligibility true true true true true false = false := by decide

end LocalLaw.«北京市».«本级».«北京市精神卫生条例».Extra44
