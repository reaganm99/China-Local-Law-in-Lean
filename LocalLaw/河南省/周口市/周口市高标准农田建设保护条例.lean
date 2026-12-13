import Std

/- 《周口市高标准农田建设保护条例》
周口市人民代表大会常务委员会 · 索引公布日 2025-10-24，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a771c88e722e8
-/

namespace LocalLaw.«河南省».«周口市».«周口市高标准农田建设保护条例»

/- 原文
第三条　高标准农田建设和保护坚持政府主导、社会参与，统筹规划、分步实施，建管并重、量质并举，绿色发展、永续利用原则。
-/

/- 政府主导与社会参与原则。建设保护工作坚持政府主导和社会参与。 -/
def farmlandGovernancePrinciples (governmentLed publicParticipation : Bool) : Bool :=
  governmentLed && publicParticipation

theorem farmlandGovernancePrinciplesRequiresBoth (governmentLed publicParticipation : Bool) (h : farmlandGovernancePrinciples governmentLed publicParticipation = true) :
    governmentLed = true ∧ publicParticipation = true := by
  cases governmentLed <;> cases publicParticipation <;> simp_all [farmlandGovernancePrinciples]

example : farmlandGovernancePrinciples true true = true := by decide
example : farmlandGovernancePrinciples true false = false := by decide

/- 原文
第十条　下列区域为高标准农田建设限制区域：
（一）生态脆弱区域；
（二）历史遗留的挖损、塌陷、压占等造成土地严重损毁且难以恢复的区域；
（三）安全利用类耕地；
（四）易受自然灾害损毁且难以恢复的区域；
（五）建设限制的其他区域。
-/

/- 首项和第三项限制情形。生态脆弱区域与安全利用类耕地分别属于建设限制区域。 -/
def someRestrictedFarmland (ecologicallyFragile safeUseCropland : Bool) : Bool :=
  ecologicallyFragile || safeUseCropland

theorem someRestrictedFarmlandFromSecond (ecologicallyFragile : Bool) : someRestrictedFarmland ecologicallyFragile true = true := by
  cases ecologicallyFragile <;> decide

example : someRestrictedFarmland false true = true := by decide
example : someRestrictedFarmland false false = false := by decide

/- 原文
第十七条　市、县（市）、区人民政府鼓励高标准农田数字化建设，应用物联网、大数据、人工智能等新质生产力技术，推动水肥一体化、智能灌溉、墒情病情虫情苗情灾情自动监测、智慧气象服务等，提高生产精准化、智能化水平。
-/

/- 数字化建设的两类用途。智能灌溉与智慧气象服务均是条文列举的数字化建设方向。 -/
def digitalFarmingApplications (smartIrrigation smartWeatherService : Bool) : Bool :=
  smartIrrigation && smartWeatherService

theorem digitalFarmingApplicationsRequiresBoth (smartIrrigation smartWeatherService : Bool) (h : digitalFarmingApplications smartIrrigation smartWeatherService = true) :
    smartIrrigation = true ∧ smartWeatherService = true := by
  cases smartIrrigation <;> cases smartWeatherService <;> simp_all [digitalFarmingApplications]

example : digitalFarmingApplications true true = true := by decide
example : digitalFarmingApplications true false = false := by decide

/- 原文
第二十三条　高标准农田设施按照谁受益、谁管护，谁使用、谁管护的原则，确定管护主体：
（一）村集体统一经营使用的，由农村集体经济组织负责管护；
（二）流转给新型农业经营主体的，由经营主体负责管护；
（三）自主组织实施建设的，由项目建设主体负责管护；
（四）县（市）、区农业农村部门会同乡镇人民政府确定的其他管护主体。
-/

/- 前三项管护主体。集体统一经营、向新型农业经营主体流转和自主组织建设分别对应法定管护人。 -/
inductive FacilityArrangement where
  | collectiveOperation | transferred | selfBuilt
  deriving DecidableEq

inductive ResponsibleParty where
  | ruralCollective | agriculturalOperator | projectBuilder
  deriving DecidableEq

def facilityManager : FacilityArrangement → ResponsibleParty
  | .collectiveOperation => .ruralCollective
  | .transferred => .agriculturalOperator
  | .selfBuilt => .projectBuilder

theorem transferredFacilityManagedByOperator :
    facilityManager .transferred = .agriculturalOperator := by rfl

example : facilityManager .collectiveOperation = .ruralCollective := by decide
example : facilityManager .selfBuilt ≠ .agriculturalOperator := by decide

/- 原文
第三十三条　本条例自2026年1月1日施行。
-/

/- 施行日起点。以 YYYYMMDD 编码的有效日期自 2026 年 1 月 1 日起满足本条起点。 -/
def onOrAfterCommencement (date : Nat) : Bool :=
  decide (20260101 ≤ date)

theorem previousDayBeforeCommencement :
    onOrAfterCommencement 20251231 = false := by decide

example : onOrAfterCommencement 20260101 = true := by decide
example : onOrAfterCommencement 20251231 ≠ true := by decide

end LocalLaw.«河南省».«周口市».«周口市高标准农田建设保护条例»
