import Std

/- 《长春市安全生产条例》
长春市人民代表大会常务委员会 · 索引公布日 2019-04-09，施行日 2019-05-01
https://flk.npc.gov.cn/detail?id=ff8080816e885374016ea0e18e586fc3
-/

namespace LocalLaw.«吉林省».«长春市».«长春市安全生产条例»

/- 原文
第三十条　生产经营单位必须依法参加工伤保险，为从业人员缴纳保险费。
在矿山、危险化学品、烟花爆竹、道路运输、建筑施工、民用爆炸物品、金属冶炼、渔业生产等高危行业领域强制实施安全生产责任保险制度。
鼓励其他生产经营单位投保安全生产责任保险；鼓励保险机构参与生产经营单位的风险评估管控。
-/

/- 生产经营单位的工伤保险义务。第一款要求生产经营单位依法参加工伤保险并为从业人员缴纳保险费。 -/
def compliesWithWorkInjuryInsurance
    (productionOperator enrolledLawfully contributionsPaid : Bool) : Prop :=
  productionOperator = true → enrolledLawfully = true ∧ contributionsPaid = true

theorem enrollment_does_not_replace_contributions
    (productionOperator enrolledLawfully contributionsPaid : Bool)
    (operator : productionOperator = true) (unpaid : contributionsPaid = false) :
    ¬ compliesWithWorkInjuryInsurance productionOperator enrolledLawfully contributionsPaid := by
  intro compliant
  exact Bool.noConfusion (unpaid.symm.trans (compliant operator).2)

example : compliesWithWorkInjuryInsurance true true true := by
  unfold compliesWithWorkInjuryInsurance
  decide
example : ¬ compliesWithWorkInjuryInsurance true true false := by
  unfold compliesWithWorkInjuryInsurance
  decide

end LocalLaw.«吉林省».«长春市».«长春市安全生产条例»


/- 《长春市安全生产条例》
长春市人民代表大会常务委员会 · 索引公布日 2019-04-09，施行日 2019-05-01
https://flk.npc.gov.cn/detail?id=ff8080816e885374016ea0e18e586fc3
-/

namespace LocalLaw.«吉林省».«长春市».«长春市安全生产条例».Extra23

/- 原文
第二十三条　生产经营单位班组长或者现场带班人员应当履行下列安全生产职责：
（一）布置当班安全生产工作，组织检查作业场所、设施、设备、工具以及防护用品等是否符合要求；
（二）巡回检查作业环境、安全设施及生产系统，及时排查并按照规定处理事故隐患；
（三）实施岗位安全标准化作业，模范遵守安全操作规程，纠正和制止不安全行为。
-/

/- 班组和现场带班安全职责。安排当班安全、组织和巡回检查、依法处理隐患、标准化作业并纠正制止不安全行为。 -/
def onsiteTeamSafetyResponsibilities (plansShiftSafety organizesWorksiteEquipmentAndGearChecks conductsRegularRounds identifiesAndHandlesHazards standardizesWorkSafety setsProceduralExample correctsAndStopsUnsafeConduct : Bool) : Bool :=
  plansShiftSafety && organizesWorksiteEquipmentAndGearChecks && conductsRegularRounds && identifiesAndHandlesHazards && standardizesWorkSafety && setsProceduralExample && correctsAndStopsUnsafeConduct

theorem onsiteTeamSafetyResponsibilitiesIff (plansShiftSafety organizesWorksiteEquipmentAndGearChecks conductsRegularRounds identifiesAndHandlesHazards standardizesWorkSafety setsProceduralExample correctsAndStopsUnsafeConduct : Bool) :
    onsiteTeamSafetyResponsibilities plansShiftSafety organizesWorksiteEquipmentAndGearChecks conductsRegularRounds identifiesAndHandlesHazards standardizesWorkSafety setsProceduralExample correctsAndStopsUnsafeConduct = true ↔ plansShiftSafety = true ∧ organizesWorksiteEquipmentAndGearChecks = true ∧ conductsRegularRounds = true ∧ identifiesAndHandlesHazards = true ∧ standardizesWorkSafety = true ∧ setsProceduralExample = true ∧ correctsAndStopsUnsafeConduct = true := by
  simp [onsiteTeamSafetyResponsibilities, Bool.and_eq_true, and_assoc]

example : onsiteTeamSafetyResponsibilities true true true true true true true = true := by decide
example : onsiteTeamSafetyResponsibilities false true true true true true true = false := by decide
example : onsiteTeamSafetyResponsibilities true false true true true true true = false := by decide
example : onsiteTeamSafetyResponsibilities true true false true true true true = false := by decide
example : onsiteTeamSafetyResponsibilities true true true false true true true = false := by decide
example : onsiteTeamSafetyResponsibilities true true true true false true true = false := by decide
example : onsiteTeamSafetyResponsibilities true true true true true false true = false := by decide
example : onsiteTeamSafetyResponsibilities true true true true true true false = false := by decide

/- 原文
第二十六条　取得不带储存设施危险化学品经营许可证的单位，应当将其经营的危险化学品储存在供货单位符合安全条件的场所。
-/

/- 无储存设施许可的储存责任。取得不带储存设施危险化学品经营许可时，储存地点为供货方符合安全条件的场所。 -/
def nonStorageChemicalLicenseCompliance (nonStorageLicenseHolder coveredChemicalBeingStored supplierPremises premisesMeetSafetyRequirements : Bool) : Bool :=
  !(nonStorageLicenseHolder && coveredChemicalBeingStored) || (supplierPremises && premisesMeetSafetyRequirements)
theorem nonStorageChemicalLicenseComplianceRequired (supplierPremises premisesMeetSafetyRequirements : Bool) :
    nonStorageChemicalLicenseCompliance true true supplierPremises premisesMeetSafetyRequirements = true ↔ supplierPremises = true ∧ premisesMeetSafetyRequirements = true := by
  simp [nonStorageChemicalLicenseCompliance, Bool.and_eq_true]
example : nonStorageChemicalLicenseCompliance true true true true = true := by decide
example : nonStorageChemicalLicenseCompliance true true false true = false := by decide

end LocalLaw.«吉林省».«长春市».«长春市安全生产条例».Extra23
