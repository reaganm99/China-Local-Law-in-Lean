import Std

/- 《包头市城市更新条例》
包头市人民代表大会常务委员会 · 索引公布日 2026-06-01，施行日 2026-07-01
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9766b4d4e4d
-/

namespace LocalLaw.«内蒙古自治区».«包头市».«包头市城市更新条例»

/- 原文
第三十九条　在符合规划和相关规定的前提下，可以优先将可利用空地和闲置用房等空间资源用于增加公共空间、完善配套基础设施与公共服务设施。
-/

/- 可利用空间资源优先用途。符合规划和相关规定时，可优先将可利用空地和闲置用房等资源用于增加公共空间或完善配套基础设施与公共服务设施。 -/
def priorityUsePermitted
    (plan regulations available publicSpace infrastructure publicServices : Bool) : Bool :=
  plan && regulations && available && (publicSpace || infrastructure || publicServices)

theorem planMismatchBlocksPriority
    (regulations available publicSpace infrastructure publicServices : Bool) :
    priorityUsePermitted false regulations available publicSpace infrastructure publicServices =
      false := rfl

example : priorityUsePermitted true true true false false true = true := by decide

example : priorityUsePermitted true true true false false false = false := by decide

/- 原文
第四十条　城市更新项目中，不具备独立占地建设公共服务设施条件的，应当经项目范围内相关业主依法共同决定，满足安全、消防、环保、卫生等法律、法规和强制性标准要求，并经住房和城乡建设、自然资源等有关部门同意的，可以将公共服务设施复合建设在商业服务业用地、商业服务业与城镇住宅混合用地上。
-/

/- 城市更新公共服务设施复合建设。城市更新项目不具备独立占地建设条件时，复合建设须同时具备相关业主依法共同决定、满足法定和强制性要求及有关部门同意，并使用条文规定的两类用地之一。 -/
inductive FacilitySite where
  | commercial
  | commercialResidential
  | other

def qualifiesForCombinedConstruction
    (renewal canBuildSeparately owners standards departmentConsent : Bool)
    (site : FacilitySite) : Bool :=
  let eligibleSite := match site with
    | .commercial | .commercialResidential => true
    | .other => false
  renewal && !canBuildSeparately && owners && standards && departmentConsent && eligibleSite

theorem missingDepartmentConsentBlocksCombinedConstruction (site : FacilitySite) :
    qualifiesForCombinedConstruction true false true true false site = false := rfl

example : qualifiesForCombinedConstruction true false true true true .commercialResidential =
    true := by decide

example : qualifiesForCombinedConstruction true false true true true .other = false := by decide

example : qualifiesForCombinedConstruction true true true true true .commercial = false := by decide

end LocalLaw.«内蒙古自治区».«包头市».«包头市城市更新条例»
