import Std

/- 《南通市质量促进条例》
南通市人民代表大会常务委员会 · 索引公布日 2021-06-07，施行日 2021-09-01
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37c807030603
-/

namespace LocalLaw.«江苏省».«南通市».«南通市质量促进条例»

/- 原文
第十八条　加强城市轨道交通等公共交通基础设施建设，优化线路、站点。扩大公交专用道规模，提高公交优先通行交叉口设置比例。
优化公交场站设施建设，新建、改建的城市主干道应当设置港湾式公交站台，推广设置电子站牌。
-/

/- 第二款港湾式公交站台义务。城市主干道在新建或改建时应当设置港湾式公交站台。 -/
def busBayRequired (arterial newConstruction reconstruction : Bool) : Bool :=
  arterial && (newConstruction || reconstruction)

theorem reconstructionRequiresBusBay (newConstruction : Bool) :
    busBayRequired true newConstruction true = true := by
  cases newConstruction <;> rfl

example : busBayRequired true true false = true := rfl
example : busBayRequired false true true = false := rfl
example : busBayRequired true false false = false := rfl

/- 原文
第二十五条　建立计量工作联席会议制度，构建协调统一的计量工作体系。
加强现代测量体系建设，建立符合产业结构的计量科技基础服务、产业计量测试体系、区域计量支撑体系，计量标准和量传溯源体系覆盖率应当不低于省有关标准。
完善贸易结算、安全防护、医疗卫生、环境监测等领域社会公用计量标准，重点管理计量器具受检率应当不低于省有关标准。
-/

/- 第二、三款两项省级标准。计量标准和量传溯源体系覆盖率、重点管理计量器具受检率分别不得低于相应省级标准。 -/
def metrologyRatesMeetStandards
    (coverage inspection coverageStandard inspectionStandard : Nat) : Prop :=
  coverageStandard ≤ coverage ∧ inspectionStandard ≤ inspection

theorem inspectionShortfallPreventsJointCompliance
    {coverage inspection coverageStandard inspectionStandard : Nat}
    (shortfall : inspection < inspectionStandard) :
    ¬ metrologyRatesMeetStandards coverage inspection coverageStandard inspectionStandard :=
  fun compliance => Nat.not_lt_of_ge compliance.2 shortfall

example : metrologyRatesMeetStandards 95 90 95 90 := by
  unfold metrologyRatesMeetStandards
  decide
example : ¬ metrologyRatesMeetStandards 100 89 95 90 := by
  unfold metrologyRatesMeetStandards
  decide

end LocalLaw.«江苏省».«南通市».«南通市质量促进条例»


/- 《南通市质量促进条例》
南通市人民代表大会常务委员会 · 索引公布日 2021-06-07，施行日 2021-09-01
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37c807030603
-/

namespace LocalLaw.«江苏省».«南通市».«南通市质量促进条例».Extra28

/- 原文
第二十八条　建设质量基础设施一站式服务平台，为企业质量促进提供检验检测、标准化、计量检定、认证认可、质量管理等服务。
-/

/- 一站式质量服务。建设一站式质量基础设施平台，向企业提供检验检测、标准化、计量检定、认证认可、质量管理等服务。 -/
def qualityServicePlatform (oneStopPlatform servesEnterpriseQuality inspectionTesting standardization metrologyVerification certificationAndAccreditation qualityManagement : Bool) : Bool :=
  oneStopPlatform && servesEnterpriseQuality && inspectionTesting && standardization && metrologyVerification && certificationAndAccreditation && qualityManagement

theorem qualityServicePlatformIff (oneStopPlatform servesEnterpriseQuality inspectionTesting standardization metrologyVerification certificationAndAccreditation qualityManagement : Bool) :
    qualityServicePlatform oneStopPlatform servesEnterpriseQuality inspectionTesting standardization metrologyVerification certificationAndAccreditation qualityManagement = true ↔ oneStopPlatform = true ∧ servesEnterpriseQuality = true ∧ inspectionTesting = true ∧ standardization = true ∧ metrologyVerification = true ∧ certificationAndAccreditation = true ∧ qualityManagement = true := by
  simp [qualityServicePlatform, Bool.and_eq_true, and_assoc]

example : qualityServicePlatform true true true true true true true = true := by decide
example : qualityServicePlatform false true true true true true true = false := by decide
example : qualityServicePlatform true false true true true true true = false := by decide
example : qualityServicePlatform true true false true true true true = false := by decide
example : qualityServicePlatform true true true false true true true = false := by decide
example : qualityServicePlatform true true true true false true true = false := by decide
example : qualityServicePlatform true true true true true false true = false := by decide
example : qualityServicePlatform true true true true true true false = false := by decide

end LocalLaw.«江苏省».«南通市».«南通市质量促进条例».Extra28
