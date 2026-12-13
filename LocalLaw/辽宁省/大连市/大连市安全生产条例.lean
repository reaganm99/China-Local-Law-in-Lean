import Std

/- 《大连市安全生产条例》
大连市人民代表大会常务委员会 · 索引公布日 2026-04-10，施行日 2026-06-01
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e38ef6b3d4237
-/

namespace LocalLaw.«辽宁省».«大连市».«大连市安全生产条例»

/- 原文
第四十七条　市及区（市）县人民政府负有安全生产监督管理职责的部门重点对以下生产经营单位进行监督检查：
（一）危险物品生产、经营、储存、使用单位以及其他高危行业、领域的生产经营单位；
（二）存在重大危险源、重大事故隐患以及事故风险较高的生产经营单位；
（三）有安全生产不良记录以及被举报、投诉的生产经营单位；
（四）近三年内曾发生较大以上生产安全事故的生产经营单位；
（五）其他纳入国家和省、市重点监管调度范围的生产经营单位。
-/

/- 第三项及第五项重点监督检查对象。按不良记录、举报、投诉或列入其他重点监管调度范围判断这两项是否触发 -/
def listedPriorityInspection (adverseRecord reported complained scheduled : Bool) : Bool :=
  adverseRecord || reported || complained || scheduled

theorem complaintTriggersPriorityInspection (adverseRecord reported scheduled : Bool) :
    listedPriorityInspection adverseRecord reported true scheduled = true := by
  cases adverseRecord <;> cases reported <;> cases scheduled <;> decide

example : listedPriorityInspection false false false true = true := by decide
example : listedPriorityInspection false false false false = false := by decide

end LocalLaw.«辽宁省».«大连市».«大连市安全生产条例»


/- 《大连市安全生产条例》
大连市人民代表大会常务委员会 · 索引公布日 2026-04-10，施行日 2026-06-01
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e38ef6b3d4237
-/

namespace LocalLaw.«辽宁省».«大连市».«大连市安全生产条例».Extra5

/- 原文
第五条　生产经营单位主要负责人和实际控制人同为本单位安全生产的第一责任人，对本单位的安全生产工作全面负责；分管安全生产的负责人对本单位的安全生产工作具体负责；其他负责人、相关人员在履行岗位职责的同时履行相应的安全生产工作职责。
-/

/- 生产经营单位岗位责任。区分两个第一责任人、分管负责人和其余岗位人员的职责层级。 -/
inductive Position where
  | principal | actualController | safetyLead | otherLeader | relevantPersonnel
inductive Responsibility where
  | comprehensive | specific | correspondingToPost
  deriving DecidableEq
def safetyResponsibility : Position → Responsibility
  | .principal | .actualController => .comprehensive
  | .safetyLead => .specific
  | .otherLeader | .relevantPersonnel => .correspondingToPost
theorem principalAndControllerBothAccountable :
    safetyResponsibility .principal = .comprehensive ∧
    safetyResponsibility .actualController = .comprehensive := by decide
example : safetyResponsibility .safetyLead = .specific := by decide
example : safetyResponsibility .relevantPersonnel ≠ .comprehensive := by decide

/- 原文
第十九条　生产经营单位班组长或者现场带班人员应当履行下列安全生产职责：
（一）组织做好安全风险班组辨识，布置当班安全生产工作，检查确认作业场所、设施、设备、工具以及防护用品等符合要求；
（二）巡查作业现场、安全设施及生产系统，及时排查事故隐患；
（三）组织实施安全标准化管理，及时纠正和制止不符合安全操作规程的行为，总结当班安全作业情况；
（四）掌握并执行本岗位生产安全事故应急处置内容；
（五）法律、法规和国家标准或者行业标准规定的其他安全生产职责。
-/

/- 班组长和现场带班人员的职责类别。两类岗位均承担列明的五组职责，仅表示行政义务类别。 -/
inductive ShiftRole where
  | teamLead | onSiteLead | other
inductive ShiftDuty where
  | organizeShiftAndCheckReadiness | inspectAndIdentifyHazards
  | administerStandardsAndCorrectConduct | fulfillPostEmergencyDuty | otherPrescribed
  deriving DecidableEq
def shiftDuties : ShiftRole → List ShiftDuty
  | .teamLead | .onSiteLead =>
    [.organizeShiftAndCheckReadiness, .inspectAndIdentifyHazards,
      .administerStandardsAndCorrectConduct, .fulfillPostEmergencyDuty, .otherPrescribed]
  | .other => []
theorem bothCoveredRolesOweInspection :
    ShiftDuty.inspectAndIdentifyHazards ∈ shiftDuties .teamLead ∧
    ShiftDuty.inspectAndIdentifyHazards ∈ shiftDuties .onSiteLead := by decide
example : ShiftDuty.fulfillPostEmergencyDuty ∈ shiftDuties .onSiteLead := by decide
example : ShiftDuty.otherPrescribed ∉ shiftDuties .other := by decide

/- 原文
第三十一条　新建、扩建危险化学品生产建设项目应当进入化工园区，与其他行业生产装置配套建设的项目和符合国家规定的其他项目除外。
除为化工企业提供配套服务的企业外，非化工企业禁止进入化工园区。
-/

/- 化工园区准入边界。记录危险化学品生产新建、扩建项目的园区要求与两类例外，以及非化工企业限制。 -/
def requiresChemicalPark (newOrExpandedHazardousProduction supportsOtherIndustry
    otherNationalException : Bool) : Bool :=
  newOrExpandedHazardousProduction && !supportsOtherIndustry && !otherNationalException
def barredNonChemicalEnterprise (isChemical supportsChemicalEnterprises : Bool) : Bool :=
  !isChemical && !supportsChemicalEnterprises
theorem nationalExceptionRemovesParkRequirement (covered supporting : Bool) :
    requiresChemicalPark covered supporting true = false := by
  cases covered <;> cases supporting <;> decide
example : requiresChemicalPark true false false = true := by decide
example : requiresChemicalPark true true false = false := by decide
example : barredNonChemicalEnterprise false false = true := by decide
example : barredNonChemicalEnterprise false true = false := by decide

/- 原文
第三十四条　生产、储存、使用危险化学品的单位，应当在其作业场所设置通信、报警装置，并保证处于适用状态。
生产、储存、使用危险化学品的单位，不得关闭、破坏直接关系生产安全的监控、报警、防护、救生设备、设施，或者以其他任何方式影响其正常使用，不得篡改、隐瞒、销毁其相关数据、信息。
-/

/- 相关单位的设备和信息管理义务。以生产、储存或使用作为适用条件，记录设置适用装置、维持相关设备正常使用及保护信息的合规状态。 -/
def article34DutiesMet (produces stores uses devicesReady equipmentUnaffected
    recordsUntampered : Bool) : Bool :=
  !(produces || stores || uses) || (devicesReady && equipmentUnaffected && recordsUntampered)
theorem inadequateDevicesPreventCompliance (equipment records : Bool) :
    article34DutiesMet true false false false equipment records = false := by
  simp [article34DutiesMet]
example : article34DutiesMet false true false true true true = true := by decide
example : article34DutiesMet false false true true true false = false := by decide

/- 原文
第三十六条　生产经营单位、学校、科研机构、医疗卫生机构等设立实验室使用危险化学品的，应当进行全面安全风险辨识与评估，建立健全分级分类管理制度，根据实验室类别、风险等级配备具有相应专业能力和工作经验的人员负责安全管理，严格落实各类人员安全教育和实验室人员出入规定，对危险化学品的购买、储存、使用、处置等活动进行全流程监管，采取必要的安全防护措施，并建立档案记录监管情况。
-/

/- 实验室危险化学品行政管理。按设立实验室并使用危险化学品判定适用，以抽象状态记录各项行政管理义务。 -/
structure LabAdministration where
  riskAssessment : Bool
  gradedManagement : Bool
  qualifiedExperiencedStaff : Bool
  safetyEducation : Bool
  accessRulesImplemented : Bool
  lifecycleOversight : Bool
  protectiveMeasures : Bool
  oversightRecords : Bool
def article36DutiesMet (establishesLab usesHazardousChemicals : Bool)
    (a : LabAdministration) : Bool :=
  !(establishesLab && usesHazardousChemicals) ||
    (a.riskAssessment && a.gradedManagement && a.qualifiedExperiencedStaff &&
      a.safetyEducation && a.accessRulesImplemented && a.lifecycleOversight &&
      a.protectiveMeasures && a.oversightRecords)
theorem missingRecordsPreventCompliance (a : LabAdministration)
    (h : a.oversightRecords = false) : article36DutiesMet true true a = false := by
  simp [article36DutiesMet, h]
example : article36DutiesMet true true ⟨true, true, true, true, true, true, true, true⟩ =
    true := by decide
example : article36DutiesMet true true ⟨true, false, true, true, true, true, true, true⟩ =
    false := by decide

/- 原文
第五十九条　本条例所称高危行业、领域的生产经营单位包括：
从事矿山、危险化学品、烟花爆竹、交通运输、建筑施工、民用爆炸物品、金属冶炼、渔业生产等生产经营活动的单位，以及法律、法规、规章和国务院文件规定从事其他高危生产经营活动的单位。
-/

/- 高危行业和领域的定义。列举明列行业，并以外部规范认定为其他活动纳入条件。 -/
inductive Activity where
  | mining | hazardousChemicals | fireworks | transport | construction
  | civilianExplosives | metalSmelting | fishery | other
def isHighRisk (activity : Activity) (externallyDesignated : Bool) : Bool :=
  match activity with
  | .other => externallyDesignated
  | _ => true
theorem otherActivityDependsOnExternalDesignation (designated : Bool) :
    isHighRisk .other designated = designated := by rfl
example : isHighRisk .fishery false = true := by decide
example : isHighRisk .other false = false := by decide

end LocalLaw.«辽宁省».«大连市».«大连市安全生产条例».Extra5
