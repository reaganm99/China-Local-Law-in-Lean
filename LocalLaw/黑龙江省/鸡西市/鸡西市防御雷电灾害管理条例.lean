import Std

/- 《鸡西市防御雷电灾害管理条例》
鸡西市人民代表大会常务委员会 · 索引公布日 2021-11-01，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d225125c01bef
-/

namespace LocalLaw.«黑龙江省».«鸡西市».«鸡西市防御雷电灾害管理条例»

/- 原文
第三条　防御雷电灾害工作，实行安全第一、预防为主、防治结合、政府主导、部门联动、多方参与的原则。
-/

/- 工作原则。六项原则并列 -/
def preventionPrinciples (safetyFirst preventionFirst combined governmentLead coordination participation : Bool) : Bool :=
  safetyFirst && preventionFirst && combined && governmentLead && coordination && participation
theorem coordinationRequired (s p c g d m : Bool)
    (h : preventionPrinciples s p c g d m = true) : d = true := by
  cases d <;> simp_all [preventionPrinciples]
example : preventionPrinciples true true true true true true = true := by decide
example : preventionPrinciples true true true true false true = false := by decide

/- 原文
第十条　市、县（市）气象主管机构依法负责下列工程、场所雷电防护装置的设计审核和竣工验收：
（一）油库、气库、弹药库、化学品仓库和烟花爆竹、石化等易燃易爆建设工程和场所；
（二）雷电易发区内的矿区、旅游景点或者投入使用的建
（构）筑物、设施等需要单独安装雷电防护装置的场所；
（三）雷电风险高且没有防雷标准规范、需要进行特殊论 证的大型项目。
雷电防护装置未经设计审核或者设计审核不合格的，不得施工；未经竣工验收或者竣工验收不合格的，不得交付使用。
房屋建筑工程和市政基础设施工程雷电防护装置的设计审核、竣工验收由住建部门监管。公路、水路、铁路、民航、水利、电力、核电、通信等专业建设工程的防雷管理，由各专业部门负责。
-/

/- 主管分工与程序前置。按项目分类分工，分阶段要求通过审核和验收 -/
inductive ProjectClass where
  | listedHazardousSite | separatelyProtectedLightningProneSite | unusualLargeHighRiskProject
  | buildingOrMunicipalInfrastructure | specializedEngineering
deriving DecidableEq
inductive ResponsibleOffice where
  | meteorology | housingConstruction | specialist
deriving DecidableEq
def responsibleOffice : ProjectClass → ResponsibleOffice
  | .listedHazardousSite | .separatelyProtectedLightningProneSite | .unusualLargeHighRiskProject => .meteorology
  | .buildingOrMunicipalInfrastructure => .housingConstruction
  | .specializedEngineering => .specialist
inductive ReviewOutcome where
  | pending | failed | passed
deriving DecidableEq
def meteorologicalPrerequisites (category : ProjectClass) (design completion : ReviewOutcome)
    (construction delivery : Bool) : Prop :=
  responsibleOffice category = .meteorology →
    (construction = true → design = .passed) ∧ (delivery = true → completion = .passed)
theorem reviewDoesNotReplaceAcceptance (category : ProjectClass) (h : responsibleOffice category = .meteorology) :
    ¬ meteorologicalPrerequisites category .passed .pending true true := by
  intro compliant
  cases (compliant h).2 rfl
example : meteorologicalPrerequisites .listedHazardousSite .passed .passed true true :=
  fun _ => ⟨fun _ => rfl, fun _ => rfl⟩
example : ¬ meteorologicalPrerequisites .unusualLargeHighRiskProject .passed .failed true true := by
  intro compliant
  cases (compliant rfl).2 rfl

/- 原文
第十四条　任何单位违反本条例规定，受到行政处罚的，相关信息按照规定纳入公共信用信息系统，根据国家有关规定向社会公布。
-/

/- 行政处罚信息。单位因违反本条例受行政处罚时按规定纳入信用系统，依国家有关规定公开 -/
def creditObligations (unitViolated adminPenalty inclusionRule nationalPublicationRule : Bool) :
    Bool × Bool :=
  let trigger := unitViolated && adminPenalty
  (trigger && inclusionRule, trigger && nationalPublicationRule)
theorem publicityRequiresNationalRule (violation penalty inclusion : Bool) :
    (creditObligations violation penalty inclusion false).2 = false := by
  simp [creditObligations]
example : creditObligations true true true true = (true, true) := by decide
example : creditObligations true false true true = (false, false) := by decide

/- 原文
第十五条　违反本条例规定，有下列情形之一的，由气象主管机构责令改正，国家、省有关法律、法规和规章规定给予行政处罚的，按照有关规定予以处罚；给他人造成损失的，依法承担赔偿责任：
（一）擅自向社会发布雷电灾害预报预警信息的；
（二）应当安装雷电防护装置而拒不安装的；
（三）依法应由气象主管机构负责设计审核的雷电防护装
置未经设计审核或者设计审核不合格施工的；
（四）依法应由气象主管机构负责竣工验收的雷电防护装
置未经竣工验收或者竣工验收不合格交付使用的；
（五）使用不符合要求的雷电防护装置或者产品的；
（六）未按照要求对雷电防护装置进行检测或者经检测不 合格又拒不整改的；
（七）在雷电防护装置检测活动中弄虚作假的。
-/

/- 责令改正、处罚与赔偿。任一列举情形触发气象主管机构责令改正，处罚另依国家或省规定，造成他人损失时依法赔偿 -/
def enforcementTrigger (unauthorizedWarning refusedInstallation unreviewedConstruction
    unacceptedDelivery noncompliantProduct missedTestOrRefusedRemedy falseTesting : Bool) : Bool :=
  unauthorizedWarning || refusedInstallation || unreviewedConstruction || unacceptedDelivery ||
    noncompliantProduct || missedTestOrRefusedRemedy || falseTesting
def enforcementConsequences (listedViolation penaltyProvided othersLoss : Bool) : Bool × Bool × Bool :=
  (listedViolation, listedViolation && penaltyProvided, listedViolation && othersLoss)
theorem correctionIndependentOfPenalty (loss : Bool) :
    enforcementConsequences true false loss = (true, false, loss) := by
  simp [enforcementConsequences]
example : enforcementConsequences (enforcementTrigger false false false false false false true)
    true true = (true, true, true) := by decide
example : enforcementConsequences (enforcementTrigger false false false false false false false)
    true true = (false, false, false) := by decide

/- 原文
第十七条　本条例中下列用语的含义：
（一）雷电灾害是指由于直击雷、雷电感应、雷电波侵入、雷击电磁脉冲等造成的人员伤亡、财产损失。
（二）雷电防护装置是指接闪器、引下线、接地装置、电涌保护器及其连接导体等构成的，用以防御雷电灾害的设施或者系统。
-/

/- 用语定义的因果和用途要件。雷电造成伤亡或财产损失构成雷电灾害，符合装置构成的设施或系统还须有防御用途 -/
def lightningDisaster (lightningCause casualties propertyLoss : Bool) : Bool :=
  lightningCause && (casualties || propertyLoss)
def lightningProtectionSystem (facilityOrSystem specifiedComponents protectivePurpose : Bool) : Bool :=
  facilityOrSystem && specifiedComponents && protectivePurpose
theorem propertyLossSuffices : lightningDisaster true false true = true := by decide
example : lightningProtectionSystem true true true = true := by decide
example : lightningProtectionSystem true true false = false := by decide
example : lightningDisaster false true true = false := by decide

end LocalLaw.«黑龙江省».«鸡西市».«鸡西市防御雷电灾害管理条例»
