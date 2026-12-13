import Std

/- 《大连市水资源管理条例》
大连市人民代表大会常务委员会 · 索引公布日 2017-10-16，施行日 2018-01-01
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f09e30b24084
-/

namespace LocalLaw.«辽宁省».«大连市».«大连市水资源管理条例»

/- 原文
第二十四条　严格控制地下水开采。新建地下水取水工程应当经过科学论证，防止地面沉降、水体污染和海水入侵。
在省人民政府划定的地下水资源保护区及其以外的公共供水管网覆盖的区域，可以利用水库、江河等地表水的区域，以及无防止地下水资源污染措施和设施的区域，不得批准新建地下水取水工程。但应急取水、地温空调取水以及开采矿泉水、地热温泉等对水质有特殊要求的取水工程除外。
在公共供水管网、地表水供水能够满足用水需求的地区，还应当限期封闭原有地下水取水工程。
-/

/- 新建地下水取水工程的区域禁批与例外。有任一禁批区域条件且无列明例外时，适用该款禁批规则 -/
def areaBarsNewGroundwaterProject (protectedArea publicNetworkOutsideProtectedArea
    surfaceWaterAvailable lacksPollutionPrevention listedException : Bool) : Bool :=
  (protectedArea || publicNetworkOutsideProtectedArea || surfaceWaterAvailable ||
    lacksPollutionPrevention) && !listedException

theorem listedGroundwaterExceptionRemovesAreaBar (protectedArea
    publicNetworkOutsideProtectedArea surfaceWaterAvailable lacksPollutionPrevention : Bool) :
    areaBarsNewGroundwaterProject protectedArea publicNetworkOutsideProtectedArea
      surfaceWaterAvailable lacksPollutionPrevention true = false := by
  simp [areaBarsNewGroundwaterProject]

example : areaBarsNewGroundwaterProject false true false false false = true := by decide
example : areaBarsNewGroundwaterProject true false false false true = false := by decide

/- 原文
第二十九条　下列取水不需要办理取水许可：
（一）农村集体经济组织及其成员使用本集体经济组织的水塘、水库中的水的；
（二）农村家庭生活和零星散养、圈养畜禽饮用水等年取水量低于一千立方米；
（三）法律、法规规定的其他情形。
前款各项取水，不得妨碍公共用水、环境安全或者损害他人用水合法权益。
-/

/- 免办理取水许可的取水及限制。按本集体水塘水库、低于一千立方米的列明农村用水和其他法定情形判定免证，另检查公共与他人用水限制 -/
def exemptFromWaterPermit (collectiveOwnPondOrReservoir ruralListedUse
    otherStatutoryExemption : Bool) (annualCubicMetres : Nat) : Bool :=
  collectiveOwnPondOrReservoir ||
    (ruralListedUse && decide (annualCubicMetres < 1000)) || otherStatutoryExemption

def exemptWaterUseMeetsRestrictions (collectiveOwnPondOrReservoir ruralListedUse
    otherStatutoryExemption : Bool) (annualCubicMetres : Nat)
    (obstructsPublicSupply harmsEnvironmentalSafety harmsOthersWaterRights : Bool) : Bool :=
  exemptFromWaterPermit collectiveOwnPondOrReservoir ruralListedUse
    otherStatutoryExemption annualCubicMetres &&
    !(obstructsPublicSupply || harmsEnvironmentalSafety || harmsOthersWaterRights)

theorem noRuralVolumeExemptionAtOrAboveThreshold (annualCubicMetres : Nat)
    (h : 1000 ≤ annualCubicMetres) :
    exemptFromWaterPermit false true false annualCubicMetres = false := by
  simp [exemptFromWaterPermit, Nat.not_lt.mpr h]

example : exemptWaterUseMeetsRestrictions false true false 999 false false false = true := by decide
example : exemptFromWaterPermit false true false 1000 = false := by decide
example : exemptWaterUseMeetsRestrictions true false false 1200 false false true = false := by decide

end LocalLaw.«辽宁省».«大连市».«大连市水资源管理条例»
