import Std

/- 《广州市社会医疗保险条例》
广州市人民代表大会常务委员会 · 索引公布日 2018-12-21，施行日 2018-12-21
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfde3ab75f12
-/

namespace LocalLaw.«广东省».«广州市».«广州市社会医疗保险条例»

/- 原文
第三条　本市建立与经济社会发展水平及参保人员基本医疗需求相适应、资金来源多渠道、待遇水平多层次、城乡一体化、可持续的社会医疗保险制度。
-/

/- 基本医疗保险制度建设。社会医疗保险制度应兼顾经济社会发展、参保人员的基本医疗需求及资金、待遇、城乡和可持续性要求。 -/
def socialInsuranceDesignRule (matchesDevelopment matchesBasicNeeds multipleFundingSources tieredBenefits urbanRuralIntegration sustainable : Bool) : Bool := matchesDevelopment && matchesBasicNeeds && multipleFundingSources && tieredBenefits && urbanRuralIntegration && sustainable

theorem socialInsuranceDesign (matchesDevelopment matchesBasicNeeds multipleFundingSources tieredBenefits urbanRuralIntegration sustainable : Bool) : socialInsuranceDesignRule matchesDevelopment matchesBasicNeeds multipleFundingSources tieredBenefits urbanRuralIntegration sustainable = true ↔ matchesDevelopment = true ∧ matchesBasicNeeds = true ∧ multipleFundingSources = true ∧ tieredBenefits = true ∧ urbanRuralIntegration = true ∧ sustainable = true := by
  simp [socialInsuranceDesignRule, Bool.and_eq_true, and_assoc]

example : socialInsuranceDesignRule true true true true true true = true := by decide
example : socialInsuranceDesignRule true true true true true false = false := by decide

/- 原文
第四条　本市建立、完善包括大病医疗保险在内的补充医疗保险制度，满足参保人员多层次的医疗保障需求。
-/

/- 补充医疗保险制度。建立完善涵盖大病医疗保险的补充制度，以满足多层次保障需求。 -/
def supplementalInsuranceDesignRule (establishedAndImproved includesCatastrophicCoverage addressesTieredNeeds : Bool) : Bool := establishedAndImproved && includesCatastrophicCoverage && addressesTieredNeeds

theorem supplementalInsuranceDesign (establishedAndImproved includesCatastrophicCoverage addressesTieredNeeds : Bool) : supplementalInsuranceDesignRule establishedAndImproved includesCatastrophicCoverage addressesTieredNeeds = true ↔ establishedAndImproved = true ∧ includesCatastrophicCoverage = true ∧ addressesTieredNeeds = true := by
  simp [supplementalInsuranceDesignRule, Bool.and_eq_true, and_assoc]

example : supplementalInsuranceDesignRule true true true = true := by decide
example : supplementalInsuranceDesignRule true true false = false := by decide

end LocalLaw.«广东省».«广州市».«广州市社会医疗保险条例»
