import Std

/- 《江苏省无线电管理条例》
江苏省人民代表大会常务委员会 · 索引公布日 2026-05-27，施行日 2026-07-01
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee3570bd5a4c
-/

namespace LocalLaw.«江苏省».«本级».«江苏省无线电管理条例»

/- 原文
第十一条　无线电管理部门应当建立健全无线电频率使用率评价制度，根据不同用频性质开展频率使用率评价，并将评价结果作为科学配置和管理无线电频谱资源的依据。
除因不可抗力外，取得无线电频率使用许可后超过两年不使用，或者频率使用率达不到许可证规定要求的，无线电管理部门有权撤销其作出的无线电频率使用许可，收回无线电频率。
-/

/- 第二款的无线电频率使用许可撤销和频率收回。已取得许可且不存在不可抗力时，获许可后连续不使用时间超过两年，或者使用率低于许可要求，管理部门有权撤销其作出的许可并收回频率。以月为时间单位。 -/
def mayWithdrawFrequencyPermit (licensed forceMajeure meetsRequiredUtilization : Bool)
    (unusedMonths : Nat) : Prop :=
  licensed = true ∧ forceMajeure = false ∧
    (24 < unusedMonths ∨ meetsRequiredUtilization = false)

theorem frequencyPermitAtTwoYearBoundary :
    ¬ mayWithdrawFrequencyPermit true false true 24 := by
  unfold mayWithdrawFrequencyPermit
  decide

example : mayWithdrawFrequencyPermit true false true 25 := by
  unfold mayWithdrawFrequencyPermit
  decide

example : mayWithdrawFrequencyPermit true false false 6 := by
  unfold mayWithdrawFrequencyPermit
  decide

example : ¬ mayWithdrawFrequencyPermit true true false 25 := by
  unfold mayWithdrawFrequencyPermit
  decide

/- 原文
第三十五条　无线电管理部门应当创新无线电管理领域行政许可服务方式，优化办理流程，为单位和个人提供规范、便利和高效服务。
-/

/- 无线电管理部门行政许可服务要求。将创新服务方式、优化办理流程及向单位和个人提供规范便利高效服务作为并行要求。 -/
def radioLicensingServiceMeetsRequirements (innovated optimized entityService individualService : Bool) : Prop :=
  innovated = true ∧ optimized = true ∧ entityService = true ∧ individualService = true

theorem licensingServiceMustCoverIndividuals :
    ¬ radioLicensingServiceMeetsRequirements true true true false := by
  unfold radioLicensingServiceMeetsRequirements
  decide

example : radioLicensingServiceMeetsRequirements true true true true := by
  unfold radioLicensingServiceMeetsRequirements
  decide

example : ¬ radioLicensingServiceMeetsRequirements true false true true := by
  unfold radioLicensingServiceMeetsRequirements
  decide

end LocalLaw.«江苏省».«本级».«江苏省无线电管理条例»
