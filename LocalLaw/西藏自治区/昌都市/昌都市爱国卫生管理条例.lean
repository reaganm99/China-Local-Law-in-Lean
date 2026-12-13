import Std

/- 《昌都市爱国卫生管理条例》
昌都市人民代表大会常务委员会 · 索引公布日 2020-09-30，施行日 2020-09-30
https://flk.npc.gov.cn/detail?id=ff80808175265dd401766fedd2f7761b
-/

namespace LocalLaw.«西藏自治区».«昌都市».«昌都市爱国卫生管理条例»

/- 原文
第二条　爱国卫生工作是指以强化社会公共卫生意识，预防和控制疾病，减少危害健康因素，改善卫生环境，倡导文明卫生习惯，提高人民健康水平为目的，由政府组织，全社会参与的社会卫生活动。
-/

/- 社会卫生活动的组织与参与。爱国卫生工作由政府组织并有全社会参与 -/
def meetsPatrioticSanitationOrganization (governmentOrganized communityWideParticipation : Bool) : Bool :=
  governmentOrganized && communityWideParticipation
theorem governmentOrganizationRequired (participation : Bool) :
    meetsPatrioticSanitationOrganization false participation = false := by rfl
example : meetsPatrioticSanitationOrganization true true = true := by decide
example : meetsPatrioticSanitationOrganization true false = false := by decide

/- 原文
第九条　各级爱国卫生促进中心的主要职责是：
（一）执行爱卫会的决议，拟订爱国卫生工作年度计划和专项工作安排并组织实施；
（二）组织开展本辖区内环境卫生、单位和居民区卫生、村镇卫生、除病防害、农村改水改厕及健康教育等爱国卫生各项工作的督导、检查和评比；
（三）总结交流爱国卫生工作并开展应用技术的推广工作；
（四）组织动员社会全体成员参加爱国卫生活动和开展全民健康教育活动；
（五）组织协调有关部门制定重大疫情、中毒事故等公共卫生突发事件的防范措施和应急对策；
（六）组织开展消灭病媒生物的活动；
（七）进行爱国卫生工作宣传、培训、技术指导，对各部门、各单位爱国卫生工作进行检查、考核，组织开展业务培训；
（八）协调与自治区及各地市爱国卫生工作关系；
（九）完成市爱卫会交办的其他爱国卫生方面的工作。
-/

/- 促进中心一般行政职责。执行决议，拟订和实施计划，并开展动员、检查考核及工作协调 -/
inductive CenterAdministrativeTask where
  | implementCommitteeDecisions | planAndImplementAnnualAndSpecialWork
  | mobilizePublic | publicityTrainingAndAssessment | coordinateAcrossRegions
  | assignedCommitteeWork | issueBusinessLicenses
  deriving DecidableEq
def centerAdministrativeResponsibility (task : CenterAdministrativeTask) : Bool :=
  task != .issueBusinessLicenses
theorem annualPlanningIsResponsibility :
    centerAdministrativeResponsibility .planAndImplementAnnualAndSpecialWork = true := by decide
example : centerAdministrativeResponsibility .mobilizePublic = true := by decide
example : centerAdministrativeResponsibility .issueBusinessLicenses = false := by decide

/- 原文
第十二条　本市实行以下爱国卫生制度：
（一）每年四月爱国卫生活动月制度；
（二）周末卫生清扫日制度；
（三）各单位、各个体经营户、车站、停车场、建筑工地等实行"包卫生（文明）、包秩序、包绿化、包整洁、包设施""门前五包"制度；
（四）爱国卫生义务劳动制度；
（五）爱国卫生检查评比制度。
-/

/- 活动月及周末清扫制度。每年四月为活动月并设周末卫生清扫日 -/
inductive SanitationCalendarDuty where
  | activityMonth | weekendCleaning
def sanitationCalendarApplies (duty : SanitationCalendarDuty) (month : Nat) (weekend : Bool) : Bool :=
  match duty with
  | .activityMonth => decide (month = 4)
  | .weekendCleaning => weekend && decide (1 ≤ month ∧ month ≤ 12)
theorem weekdaysDoNotTriggerWeekendCleaning (month : Nat) :
    sanitationCalendarApplies .weekendCleaning month false = false := by rfl
example : sanitationCalendarApplies .activityMonth 4 false = true := by decide
example : sanitationCalendarApplies .activityMonth 5 true = false := by decide

/- 原文
第三十四条　本条例自公布之日起施行
-/

/- 施行起点。自档案索引记载的公布日施行 -/
def sanitationAfterCommencement (yyyymmdd : Nat) : Bool := decide (20200930 ≤ yyyymmdd)
theorem sanitationRuleStartsOnPublication : sanitationAfterCommencement 20200930 = true := by decide
example : sanitationAfterCommencement 20201001 = true := by decide
example : sanitationAfterCommencement 20200929 = false := by decide

end LocalLaw.«西藏自治区».«昌都市».«昌都市爱国卫生管理条例»


/- 《昌都市爱国卫生管理条例》
昌都市人民代表大会常务委员会 · 索引公布日 2020-09-30，施行日 2020-09-30
https://flk.npc.gov.cn/detail?id=ff80808175265dd401766fedd2f7761b
-/

namespace LocalLaw.«西藏自治区».«昌都市».«昌都市爱国卫生管理条例».Extra16

/- 原文
第十六条　禁止生产、销售、使用不符合产品安全卫生质量标准和国家禁止使用的卫生杀虫药剂和器械。
-/

/- 药剂和器械的生产销售使用禁令。不符合安全卫生质量标准或属国家禁用的卫生药剂器械禁止生产销售使用 -/
def nonconformingSanitationProductsProhibited (coveredSanitationProduct meetsSafetyHygieneStandards nationallyProhibited produces sells uses : Bool) : Bool :=
  coveredSanitationProduct && (!meetsSafetyHygieneStandards || nationallyProhibited) && (produces || sells || uses)

theorem nonconformingSanitationProductsProhibitedBoundary :
    nonconformingSanitationProductsProhibited true true true true true true = true ∧ nonconformingSanitationProductsProhibited true true false true true true = false := by decide

example : nonconformingSanitationProductsProhibited true true true true true true = true := by decide
example : nonconformingSanitationProductsProhibited true true false true true true = false := by decide

/- 原文
第三十三条　本条例所称的卫生杀灭病媒生物药剂，是指用于环境卫生，国家允许使用的原药。按一定配方制出的高效、低毒、低残留的杀灭病媒生物的药品，主要包括粉剂、乳剂、溶液、缓释剂、气雾剂、驱避剂等。
-/

/- 环境卫生用途和国家许可的术语条件。卫生杀灭病媒生物药剂应具有环境卫生用途，使用国家允许的原药并符合条列产品特性 -/
def statutorySanitationProductDefinition (environmentalHygienePurpose nationallyAllowedActiveProduct meetsStatutoryEfficacyAndSafetyProfile : Bool) : Bool :=
  environmentalHygienePurpose && nationallyAllowedActiveProduct && meetsStatutoryEfficacyAndSafetyProfile

theorem statutorySanitationProductDefinitionBoundary :
    statutorySanitationProductDefinition true true true = true ∧ statutorySanitationProductDefinition true true false = false := by decide

example : statutorySanitationProductDefinition true true true = true := by decide
example : statutorySanitationProductDefinition true true false = false := by decide

end LocalLaw.«西藏自治区».«昌都市».«昌都市爱国卫生管理条例».Extra16
