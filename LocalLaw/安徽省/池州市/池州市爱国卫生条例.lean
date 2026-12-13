import Std

/- 《池州市爱国卫生条例》
池州市人民代表大会常务委员会 · 索引公布日 2023-10-07，施行日 2023-11-01
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b8497fa484167
-/

namespace LocalLaw.«安徽省».«池州市».«池州市爱国卫生条例»

/- 原文
第一条　为了加强爱国卫生工作，提升公众健康水平，推进健康池州建设，根据《中华人民共和国基本医疗卫生与健康促进法》和有关法律、行政法规，结合本市实际，制定本条例。
-/

/- 立法目的。条例旨在加强爱国卫生工作，提升公众健康水平并推进健康池州建设。 -/
def patrioticHealthPurpose (strengthensWork improvesPublicHealth advancesHealthyChizhou : Bool) : Bool :=
  strengthensWork && improvesPublicHealth && advancesHealthyChizhou

theorem patrioticHealthPurposePositive : patrioticHealthPurpose true true true = true := by decide

example : patrioticHealthPurpose true true true = true := by decide
example : patrioticHealthPurpose true true false = false := by decide

/- 原文
第五条　市和县、区人民政府爱国卫生运动委员会（以下简称爱卫会）在本级人民政府领导下，负责组织协调本行政区域内的爱国卫生工作。
爱卫会下设办公室，负责日常工作。办公室设在同级卫生健康主管部门。
-/

/- 爱卫会办公室。爱卫会办公室设在同级卫生健康主管部门并负责日常工作。 -/
def committeeOfficeArranged (locatedAtSameLevelHealthDepartment handlesDailyWork : Bool) : Bool :=
  locatedAtSameLevelHealthDepartment && handlesDailyWork

theorem committeeOfficeArrangedPositive : committeeOfficeArranged true true = true := by decide

example : committeeOfficeArranged true true = true := by decide
example : committeeOfficeArranged false true = false := by decide

/- 原文
第八条　每年四月为爱国卫生月，集中开展健康知识科普、病媒生物防治等群众性爱国卫生活动以及血吸虫病等地方病防治宣传工作。
-/

/- 爱国卫生月。每年四月为爱国卫生月。 -/
def isPatrioticHealthMonth (month : Nat) : Bool :=
  decide (month = 4)

theorem isPatrioticHealthMonthPositive : isPatrioticHealthMonth 4 = true := by decide

example : isPatrioticHealthMonth 4 = true := by decide
example : isPatrioticHealthMonth 3 = false := by decide

/- 原文
第十二条　市和县、区人民政府应当制定病媒生物预防控制工作计划，统一开展以环境治理为主、药物控制等为辅的病媒生物预防控制工作，实施病媒生物监测和预防控制效果评估。
卫生健康主管部门应当建立病媒生物监测网络，加强预防控制技术指导，定期报告监测结果。
机关、社会团体、企业事业单位和其他组织应当采取有效措施治理病媒生物孳生地，将病媒生物密度控制在国家规定的标准范围内。
-/

/- 工作计划和定期报告。市和县、区人民政府制定工作计划，卫生健康主管部门定期报告监测结果。 -/
def planningAndReportingDutiesMet (governmentPlan regularReportsByHealthAuthority : Bool) : Bool :=
  governmentPlan && regularReportsByHealthAuthority

theorem planningAndReportingDutiesMetPositive : planningAndReportingDutiesMet true true = true := by decide

example : planningAndReportingDutiesMet true true = true := by decide
example : planningAndReportingDutiesMet true false = false := by decide

/- 原文
第十七条　市和县、区人民政府应当持续推进无烟机关、无烟医院、无烟学校等无烟环境建设，开展吸烟危害和控制吸烟宣传教育，严格实施公共场所、区域内禁止吸烟。禁止吸烟的公共场所、区域，按照国家和省有关规定执行。
-/

/- 公共场所禁烟。公共场所和区域的禁烟范围按照国家和省有关规定认定。 -/
def smokingIsProhibitedInPublicArea (publicPlaceOrArea designatedUnderApplicableRules : Bool) : Bool :=
  publicPlaceOrArea && designatedUnderApplicableRules

theorem smokingIsProhibitedInPublicAreaPositive : smokingIsProhibitedInPublicArea true true = true := by decide

example : smokingIsProhibitedInPublicArea true true = true := by decide
example : smokingIsProhibitedInPublicArea true false = false := by decide

/- 原文
第二十条　爱卫会对违反本条例规定的单位，应当督促其改正；拒不改正的，予以通报批评。
-/

/- 拒不改正的处理。爱卫会应督促违规单位改正，单位拒不改正时予以通报批评。 -/
def publicCriticismRequired (unitViolated ordinanceCorrectionUrged refusesCorrection : Bool) : Bool :=
  unitViolated && ordinanceCorrectionUrged && refusesCorrection

theorem publicCriticismRequiredPositive : publicCriticismRequired true true true = true := by decide

example : publicCriticismRequired true true true = true := by decide
example : publicCriticismRequired true true false = false := by decide

end LocalLaw.«安徽省».«池州市».«池州市爱国卫生条例»


/- 《池州市爱国卫生条例》
池州市人民代表大会常务委员会 · 索引公布日 2023-10-07，施行日 2023-11-01
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b8497fa484167
-/

namespace LocalLaw.«安徽省».«池州市».«池州市爱国卫生条例».Extra23

/- 原文
第二十三条　本条例所称病媒生物，是指能够将病原体从人或者其他动物传染给人的蚊、蝇、蟑螂、鼠和省级以上爱卫会规定的其他病媒生物。
-/

/- 病媒生物定义。可从人或其他动物将病原体传染给人的蚊蝇蟑螂鼠，以及符合条件且由省级以上爱卫会规定的其他病媒生物。 -/
inductive VectorType where
  | mosquito | fly | cockroach | rodent | other
def chizhouDiseaseVector (kind : VectorType) (transmitsToPeople fromHumanOrOtherAnimal
    designatedByProvincialOrHigherCommittee : Bool) : Bool :=
  transmitsToPeople && fromHumanOrOtherAnimal && match kind with
  | .other => designatedByProvincialOrHigherCommittee
  | _ => true
theorem otherVectorCommitteeDesignationIff (transmitsToPeople fromHumanOrOtherAnimal designation : Bool) :
    chizhouDiseaseVector .other transmitsToPeople fromHumanOrOtherAnimal designation = true ↔
    transmitsToPeople = true ∧ fromHumanOrOtherAnimal = true ∧ designation = true := by
  simp [chizhouDiseaseVector, Bool.and_eq_true, and_assoc]
example : chizhouDiseaseVector .mosquito true true false = true := by decide
example : chizhouDiseaseVector .other true true false = false := by decide

end LocalLaw.«安徽省».«池州市».«池州市爱国卫生条例».Extra23
