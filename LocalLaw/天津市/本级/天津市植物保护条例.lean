import Std

/- 《天津市植物保护条例》
天津市人民代表大会常务委员会 · 索引公布日 2018-12-14，施行日 2018-12-14
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc03683931ac
-/

namespace LocalLaw.«天津市».«本级».«天津市植物保护条例»

/- 原文
第二条　本条例所称植物保护，是指对农业、林业有害生物的监测、预报、预防、治理和控制。
-/

/- 定义。植物保护包括对农业林业有害生物开展的所列活动 -/
inductive ProtectionActivity where
  | monitoring | forecast | prevention | management | control | other
  deriving DecidableEq

def plantProtectionActivity (agricultureOrForestryPest : Bool) (activity : ProtectionActivity) : Bool :=
  agricultureOrForestryPest && decide (activity ≠ .other)

theorem monitoringFallsWithinPlantProtection :
    plantProtectionActivity true .monitoring = true := by decide
example : plantProtectionActivity true .forecast = true := by decide
example : plantProtectionActivity false .monitoring = false := by decide

/- 原文
第十一条　全市及跨区农业、林业有害生物的预报和警报，分别由市农业、林业植物保护机构发布。
区行政区域内农业、林业有害生物的预报和警报，分别由区农业、林业植物保护机构发布。
其他任何组织和个人不得擅自向社会发布农业、林业有害生物的预报和警报。
-/

/- 预报警报发布职责。按预警地域与农业林业类别确定负责发布的机构 -/
inductive Coverage where
  | citywide | crossDistrict | oneDistrict
  deriving DecidableEq
inductive Sector where
  | agriculture | forestry
  deriving DecidableEq
inductive Publisher where
  | city (sector : Sector) | district (sector : Sector) | other
  deriving DecidableEq

def authorizedPublisher (coverage : Coverage) (sector : Sector) (publisher : Publisher) : Bool :=
  match coverage with
  | .citywide | .crossDistrict => decide (publisher = .city sector)
  | .oneDistrict => decide (publisher = .district sector)

theorem crossDistrictForestryPublication :
    authorizedPublisher .crossDistrict .forestry (.city .forestry) = true := by decide
example : authorizedPublisher .oneDistrict .agriculture (.district .agriculture) = true := by decide
example : authorizedPublisher .citywide .forestry .other = false := by decide

/- 原文
第十四条　农业、林业生产经营组织和个人应当按照“谁经营、谁防治”的原则，对农业、林业有害生物进行预防和治理。
在发生有害生物危害时，有关农业、林业生产经营组织或者个人应当及时除治，并对被有害生物污染的植物残株进行无害化处理，防止有害生物扩散蔓延。
-/

/- 经营者责任。农业林业生产经营组织和个人对自身经营活动承担预防治理职责 -/
inductive Operator where
  | organization | individual | nonOperator
  deriving DecidableEq

def responsibleForPlantProtection (agricultureOrForestry : Bool) (operator : Operator) : Bool :=
  agricultureOrForestry && decide (operator ≠ .nonOperator)

theorem individualOperatorResponsible : responsibleForPlantProtection true .individual = true := by decide
example : responsibleForPlantProtection true .organization = true := by decide
example : responsibleForPlantProtection false .organization = false := by decide

/- 原文
第十五条　市农业、林业行政主管部门根据农业、林业有害生物的抗药性、农林产品质量安全和环境保护的要求，提出在一定区域或者时段内禁用、限用的植物保护技术和产品的目录，报市人民政府批准并公布实施。
-/

/- 目录审批程序。市农业林业主管部门提出目录，经市政府批准并公布实施 -/
def catalogProcedureComplete (proposedByCitySectorAuthorities cityGovernmentApproved published : Bool) : Bool :=
  proposedByCitySectorAuthorities && cityGovernmentApproved && published

theorem catalogRequiresCityApproval (p u : Bool) : catalogProcedureComplete p false u = false := by
  simp [catalogProcedureComplete]
example : catalogProcedureComplete true true true = true := by decide
example : catalogProcedureComplete true true false = false := by decide

/- 原文
第十九条　发生重大农业、林业有害生物灾害或者外来有害生物入侵突发事件时，农业、林业植物保护机构应当及时将灾情、疫情向本级农业、林业行政主管部门和上级植物保护机构报告，市和区农业、林业行政主管部门核实灾情、疫情后，应当立即报告同级人民政府。
-/

/- 机构报告职责。重大灾害或外来入侵突发事件触发植物保护机构及时双线报告，同级主管部门核实后立即报告同级政府 -/
inductive ReportRecipient where
  | sameLevelSectorAuthority | superiorProtectionInstitution | sameLevelGovernment | other
  deriving DecidableEq

def protectionInstitutionReport (majorDisaster invasionEmergency : Bool) (recipient : ReportRecipient) : Bool :=
  (majorDisaster || invasionEmergency) &&
    (decide (recipient = .sameLevelSectorAuthority) || decide (recipient = .superiorProtectionInstitution))

def authorityReportsImmediately (majorDisaster invasionEmergency verified : Bool) (recipient : ReportRecipient) : Bool :=
  (majorDisaster || invasionEmergency) && verified && decide (recipient = .sameLevelGovernment)

theorem invasionReportRecipients :
    protectionInstitutionReport false true .sameLevelSectorAuthority = true ∧
    protectionInstitutionReport false true .superiorProtectionInstitution = true := by decide
example : authorityReportsImmediately true false true .sameLevelGovernment = true := by decide
example : authorityReportsImmediately true false false .sameLevelGovernment = false := by decide

/- 原文
第二十条　重大农业、林业有害生物灾区和外来有害生物入侵疫区的划定及撤销，由市农业、林业行政主管部门提出，报市人民政府批准并公布。
-/

/- 划定和撤销程序。灾区和疫区的划定或撤销均由市主管部门提出，报市政府批准并公布 -/
inductive ZoneDecision where
  | designate | revoke | other
  deriving DecidableEq

def zoneProcedureComplete (decision : ZoneDecision) (cityAuthoritiesProposed cityGovernmentApproved published : Bool) : Bool :=
  decide (decision ≠ .other) && cityAuthoritiesProposed && cityGovernmentApproved && published

theorem revocationRequiresApprovalAndPublication (approved published : Bool) :
    zoneProcedureComplete .revoke true approved published = (approved && published) := by
  simp [zoneProcedureComplete]
example : zoneProcedureComplete .designate true true true = true := by decide
example : zoneProcedureComplete .revoke false true true = false := by decide

/- 原文
第二十六条　任何组织和个人不得擅自引进本市未曾发生的农业、林业有害生物活体，因教学、科学研究等特殊情况确需引进的，应当经市农业、林业行政主管部门批准，并采取严密措施，防止扩散。
-/

/- 许可的必要条件。对法定引进例外抽象表示主管部门批准的必要性 -/
def introductionExceptionConditionsMet (demonstratedSpecialNeed citySectorApproval containmentSafeguards : Bool) : Bool :=
  demonstratedSpecialNeed && citySectorApproval && containmentSafeguards

theorem exceptionRequiresSectorApproval (n s : Bool) :
    introductionExceptionConditionsMet n false s = false := by
  simp [introductionExceptionConditionsMet]
example : introductionExceptionConditionsMet true true true = true := by decide
example : introductionExceptionConditionsMet false true true = false := by decide

/- 原文
第三十四条　本条例下列用语的含义：
（一）农业、林业有害生物，是指对农业、林业植物及产品产生危害的病（有害微生物）、虫（害虫、害螨）、草、鼠及其他有害动物和植物。
（二）重大农业、林业有害生物灾害，是指对农业、林业植物及产品造成重大危害和严重损失的迁飞性、暴发性虫害和流行性植物病害及其他生物灾害。
（三）农业、林业外来有害生物入侵，是指某种有害生物由本市以外经自然的或者人为的途径侵入到本市，并对农林生产、生物多样性、人身健康造成危害的过程。
-/

/- 法定概念。以法定对象、重大危害和严重损失及外来地点与危害要素描述定义 -/
def statutoryPest (listedOrganismType harmsPlantOrProduct : Bool) : Bool :=
  listedOrganismType && harmsPlantOrProduct

def statutoryMajorDisaster (listedDisasterType majorHarm severeLoss : Bool) : Bool :=
  listedDisasterType && majorHarm && severeLoss

def statutoryInvasion (pest entersFromOutside statutoryHarm : Bool) : Bool :=
  pest && entersFromOutside && statutoryHarm

theorem majorDisasterRequiresSevereLoss (t h : Bool) : statutoryMajorDisaster t h false = false := by
  simp [statutoryMajorDisaster]
example : statutoryPest true true = true := by decide
example : statutoryInvasion true false true = false := by decide

/- 原文
第三十五条　植物保护工作中的植物检疫和农药管理，法律、法规另有规定的从其规定。
-/

/- 适用顺序。植物检疫或者农药管理有法律法规另行规定时适用另行规定 -/
inductive PlantMatter where
  | quarantine | pesticideManagement | other
  deriving DecidableEq

def followsSeparateRules (matter : PlantMatter) (separateLawOrRegulation : Bool) : Bool :=
  decide (matter ≠ .other) && separateLawOrRegulation

theorem separateQuarantineRulesTakePrecedence : followsSeparateRules .quarantine true = true := by decide
example : followsSeparateRules .pesticideManagement true = true := by decide
example : followsSeparateRules .quarantine false = false := by decide

/- 原文
第三十六条　城市管理部门管理的林木等植物，其病虫害防治工作由城市管理部门参照本条例执行。
-/

/- 城市管理部门职责。城市管理部门对其管理植物的病虫害防治参照本条例执行 -/
def urbanDepartmentFollowsRules (managedPlants protectionWork : Bool) : Bool :=
  managedPlants && protectionWork

theorem urbanManagementAppliesRulesByReference :
    urbanDepartmentFollowsRules true true = true := by decide
example : urbanDepartmentFollowsRules true false = false := by decide
example : urbanDepartmentFollowsRules false true = false := by decide

end LocalLaw.«天津市».«本级».«天津市植物保护条例»
