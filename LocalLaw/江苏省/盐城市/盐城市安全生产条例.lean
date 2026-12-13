import Std

/- 《盐城市安全生产条例》
盐城市人民代表大会常务委员会 · 索引公布日 2020-10-09，施行日 2020-12-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175886ab12755d7
-/

namespace LocalLaw.«江苏省».«盐城市».«盐城市安全生产条例»

/- 原文
第九条　市、县（市、区）人民政府及其有关部门对在改善安全生产条件、防止和减少生产安全事故、参加抢险救护、报告重大事故隐患、举报安全生产违法行为、研究和推广安全生产科学技术和先进管理经验等方面取得显著成绩的单位和个人，应当给予奖励。
-/

/- 市、县（市、区）人民政府及其有关部门的奖励职责。单位或者个人须在条文所列等领域取得显著成绩。 -/
inductive SafetyRecognitionRecipient where
  | organization | individual | other

def safetyRecognitionRequired (recipient : SafetyRecognitionRecipient)
    (coveredAchievementField significantAchievement : Bool) : Bool :=
  match recipient with
  | .organization | .individual => coveredAchievementField && significantAchievement
  | .other => false

theorem safetyRecognitionRequiresAllConditions (recipient : SafetyRecognitionRecipient)
    (covered significant : Bool) :
    safetyRecognitionRequired recipient covered significant = true ↔
    (recipient = .organization ∨ recipient = .individual) ∧
      (covered = true ∧ significant = true) := by
  cases recipient <;> simp [safetyRecognitionRequired]

example : safetyRecognitionRequired .organization true true = true := rfl
example : safetyRecognitionRequired .individual true false = false := rfl

/- 原文
第五十五条　市、县（市、区）人民政府及其负有安全生产监督管理职责的部门，镇人民政府、街道办事处以及开发区、工业园区、港区等功能区的管理机构应当针对可能发生的生产安全事故的特点和危害，进行风险辨识和评估，制定相应的生产安全事故应急救援预案，每年至少组织一次生产安全事故应急救援演练，并对本行政区域内重点生产经营单位生产安全事故应急救援演练进行抽查。
-/

/- 政府及有关监管部门等机构的年度应急救援管理职责。用风险辨识及评估、制定相应预案、每年至少一次演练和重点生产经营单位演练抽查表示履职状态。 -/
def annualEmergencyDutiesMet (riskIdentifiedAndAssessed planAdopted : Bool)
    (annualDrills : Nat) (keyUnitDrillsSpotChecked : Bool) : Bool :=
  riskIdentifiedAndAssessed && planAdopted &&
    decide (1 ≤ annualDrills) && keyUnitDrillsSpotChecked

theorem annualEmergencyDutiesRequireSpotChecks
    (risk plan : Bool) (drills : Nat) :
    annualEmergencyDutiesMet risk plan drills false = false := by
  simp [annualEmergencyDutiesMet]

example : annualEmergencyDutiesMet true true 1 true = true := rfl
example : annualEmergencyDutiesMet true true 0 true = false := rfl

end LocalLaw.«江苏省».«盐城市».«盐城市安全生产条例»


/- 《盐城市安全生产条例》
盐城市人民代表大会常务委员会 · 索引公布日 2020-10-09，施行日 2020-12-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175886ab12755d7
-/

namespace LocalLaw.«江苏省».«盐城市».«盐城市安全生产条例».Extra10

/- 原文
第十条　生产经营单位应当具备下列安全生产条件：
（一）生产经营场所和设施、设备符合安全技术标准以及国家、省相关规定，生产经营布局满足安全防护距离的要求，功能分区布置合理，公共配套设施和安全保障设施配备完善；
（二）落实全员安全生产责任制，建立全体职工参与的安全生产工作机制，健全安全生产规章制度、安全生产操作规程和应急救援预案；
（三）保证安全生产所必需的资金投入；
（四）设置安全生产管理机构，或者配备专、兼职安全生产管理人员；
（五）主要负责人和安全生产管理人员等具备相应的安全生产知识和管理能力；
（六）配备符合规定的劳动防护用品；
（七）法律、法规以及国家标准、行业标准规定的其他条件。
-/

/- 第三、四项。同时核查资金投入和管理机构或人员配备。 -/
def meetsFundingAndStaffing (funded institution dedicated partTime : Bool) : Bool :=
  funded && (institution || dedicated || partTime)

theorem meetsFundingAndStaffingCriterion (funded institution dedicated partTime : Bool) : meetsFundingAndStaffing funded institution dedicated partTime = true ↔ funded = true ∧ ((institution = true ∨ dedicated = true) ∨ partTime = true) := by
  simp [meetsFundingAndStaffing, Bool.and_eq_true, Bool.or_eq_true]

example : meetsFundingAndStaffing true false false true = true := by decide
example : meetsFundingAndStaffing true false false false = false := by decide

/- 原文
第十三条　生产经营单位的技术机构和技术人员应当履行下列安全生产职责：
（一）参与制定并实施本单位的安全操作规程、安全技术标准，保障产品或者工艺设计符合安全生产要求；
（二）组织制定并实施本单位安全生产技术措施、隐患整改技术措施、事故应急救援技术措施；
（三）检查本单位生产经营中存在的事故隐患和安全技术问题并及时组织处理；
（四）开展安全生产科学技术研究；
（五）法律、法规规定的其他安全生产职责。
-/

/- 第四项。核查生产经营单位的技术机构或技术人员是否承担安全生产科研职责。 -/
def owesSafetyResearch (unit institution technician : Bool) : Bool :=
  unit && (institution || technician)

theorem owesSafetyResearchCriterion (unit institution technician : Bool) : owesSafetyResearch unit institution technician = true ↔ unit = true ∧ (institution = true ∨ technician = true) := by
  simp [owesSafetyResearch, Bool.and_eq_true, Bool.or_eq_true]

example : owesSafetyResearch true false true = true := by decide
example : owesSafetyResearch false true true = false := by decide

/- 原文
第十四条　生产经营单位班组长和现场带班人员应当履行下列安全生产职责：
（一）布置当班安全生产工作，组织检查确认作业场所、设施、设备、工具以及防护用品等符合要求；
（二）巡回检查作业环境、安全设施以及生产系统，及时排查并按照规定处理生产安全事故隐患；
（三）模范遵守安全操作规程，制止和纠正不安全行为。
-/

/- 第一项布置当班工作。班组长和现场带班人员各须布置当班安全生产工作。 -/
def owesShiftPlanning (unit teamLeader shiftSupervisor : Bool) : Bool :=
  unit && (teamLeader || shiftSupervisor)

theorem owesShiftPlanningCriterion (unit teamLeader shiftSupervisor : Bool) : owesShiftPlanning unit teamLeader shiftSupervisor = true ↔ unit = true ∧ (teamLeader = true ∨ shiftSupervisor = true) := by
  simp [owesShiftPlanning, Bool.and_eq_true, Bool.or_eq_true]

example : owesShiftPlanning true false true = true := by decide
example : owesShiftPlanning true false false = false := by decide

/- 原文
第二十八条　危险化学品生产经营单位在设备检修中进行动火作业、动土作业、受限空间作业、盲板抽堵作业、高处作业、吊装作业、临时用电作业、断路作业等，应当遵守有关规定，不得委托不具备相应资质的单位或者个人进行相关作业。
鼓励危险化学品生产经营单位对动火作业实施第三方监督。
-/

/- 第一款受托方资质。条款所列检修委托中，受托单位或个人不具备相应资质时触发禁止。 -/
def prohibitedMaintenanceCommission (coveredCommission qualified : Bool) : Bool :=
  coveredCommission && !qualified

theorem prohibitedMaintenanceCommissionCriterion (coveredCommission qualified : Bool) : prohibitedMaintenanceCommission coveredCommission qualified = true ↔ coveredCommission = true ∧ qualified = false := by
  simp [prohibitedMaintenanceCommission, Bool.and_eq_true]

example : prohibitedMaintenanceCommission true false = true := by decide
example : prohibitedMaintenanceCommission true true = false := by decide

/- 原文
第二十九条　鼓励和支持危险化学品生产企业的主要负责人、分管安全生产的负责人通过教育培训取得化工类专业大专及以上学历。
鼓励危险化学品生产企业优先录用具备中级及以上化工专业技术职称或者化工安全类注册安全工程师资格的人员担任专职安全管理人员；优先录用具备化工职业教育背景或者普通高中及以上学历的人员从事生产性岗位工作，组织其参加危险化学品安全培训并通过专业考核。
-/

/- 第二款专职安全管理人员优先录用。中级及以上化工专业技术职称或相关注册资格是专职岗位优先录用的两条鼓励路径。 -/
def encouragedSafetyHire (coveredEmployer dedicatedRole technicalTitle engineerCredential : Bool) : Bool :=
  coveredEmployer && dedicatedRole && (technicalTitle || engineerCredential)

theorem encouragedSafetyHireCriterion (coveredEmployer dedicatedRole technicalTitle engineerCredential : Bool) : encouragedSafetyHire coveredEmployer dedicatedRole technicalTitle engineerCredential = true ↔ coveredEmployer = true ∧ dedicatedRole = true ∧ (technicalTitle = true ∨ engineerCredential = true) := by
  simp [encouragedSafetyHire, Bool.and_eq_true, Bool.or_eq_true, and_assoc]

example : encouragedSafetyHire true true false true = true := by decide
example : encouragedSafetyHire true false true true = false := by decide

/- 原文
第三十条　任何单位使用危险化学品，应当符合法律、法规的规定和国家标准、行业标准的要求，并根据所使用的危险化学品的种类、危险特性以及使用量和使用方式，建立、健全使用危险化学品的安全管理规章制度和安全操作规程。
-/

/- 使用单位行政合规。相关法律法规、国家和行业标准的符合性与建立健全两类内部规范是并行要求。 -/
def meetsUseGovernance (laws standards managementRules procedures : Bool) : Bool :=
  laws && standards && managementRules && procedures

theorem meetsUseGovernanceCriterion (laws standards managementRules procedures : Bool) : meetsUseGovernance laws standards managementRules procedures = true ↔ laws = true ∧ standards = true ∧ managementRules = true ∧ procedures = true := by
  simp [meetsUseGovernance, Bool.and_eq_true, and_assoc]

example : meetsUseGovernance true true true true = true := by decide
example : meetsUseGovernance true true false true = false := by decide

/- 原文
第五十六条　易燃易爆物品、危险化学品等危险物品的生产、经营、储存、运输单位，金属冶炼、建筑施工单位，以及宾馆、商场、娱乐场所、旅游景区等人员密集的经营单位，应当至少每半年组织一次生产安全事故应急救援演练，并将演练情况报送市或者县（市、区）人民政府负有安全生产监督管理职责的部门。
规模较大、危险性较高的易燃易爆物品、危险化学品等危险物品的生产、经营、储存、运输单位应当成立应急处置技术组，应急处置技术组实行每天二十四小时应急值班。
-/

/- 第一款演练频次及报送。本款所列单位按半年核查演练频次，情况报送市或县级政府有监督管理职责的部门。 -/
def meetsDrillAdministration (drilledThisHalfYear cityReport countyReport : Bool) : Bool :=
  drilledThisHalfYear && (cityReport || countyReport)

theorem meetsDrillAdministrationCriterion (drilledThisHalfYear cityReport countyReport : Bool) : meetsDrillAdministration drilledThisHalfYear cityReport countyReport = true ↔ drilledThisHalfYear = true ∧ (cityReport = true ∨ countyReport = true) := by
  simp [meetsDrillAdministration, Bool.and_eq_true, Bool.or_eq_true]

example : meetsDrillAdministration true false true = true := by decide
example : meetsDrillAdministration false true true = false := by decide

end LocalLaw.«江苏省».«盐城市».«盐城市安全生产条例».Extra10
