import Std

/- 《昆明市松华坝水库保护条例》
昆明市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127f110ab30d6
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f110ab30d6
-/

namespace LocalLaw.«云南省».«昆明市».«昆明市松华坝水库保护条例»

/- 原文
第二条　松华坝水库径流区629.8平方公里及水库枢纽工程为松华坝水库水源保护区（以下简称水源保护区）范围。
-/

/- 松华坝水库水源保护区构成。保护区包括松华坝水库径流区629.8平方公里和水库枢纽工程。 -/
def runoffAreaTenthsKm2 : Nat := 6298

def inWaterSourceArea (inRunoffArea inHydraulicHub : Bool) : Bool :=
  inRunoffArea || inHydraulicHub

theorem hydraulicHubInWaterSourceArea (runoff : Bool) :
    inWaterSourceArea runoff true = true := by simp [inWaterSourceArea]

example : inWaterSourceArea true false = true ∧ runoffAreaTenthsKm2 = 6298 := by decide
example : inWaterSourceArea false false = false := by decide

/- 原文
第八条　水源保护区范围按照水域功能和防护要求，划分为一、二、三级保护区：
（一）一级保护区为水库正常水位线（黄海高程1965.5米）沿地表外延200米的水域和陆域内；冷水河、牧羊河河道上口线两侧沿地表外延100米的区域内；
（二）二级保护区为一级保护区外延1500米的区域内；
（三）三级保护区为一、二级保护区以外的径流区域。
-/

/- 松华坝水库三级保护区边界。一级按正常水位线和两条河道上口线的地表外延确定，二级按一级外延确定，三级为其余径流区域。 -/
def normalWaterLevelDecimetres : Nat := 19655

def protectionTier (reservoirSurface riverBankSurface firstTierOutward : Option Nat)
    (inRunoffArea : Bool) : Option Nat :=
  if reservoirSurface.any (· ≤ 200) || riverBankSurface.any (· ≤ 100) then some 1
  else if firstTierOutward.any (· ≤ 1500) then some 2
  else if inRunoffArea then some 3 else none

theorem firstTierTakesPriority (distance : Nat) (river outward : Option Nat) (runoff : Bool)
    (inside : distance ≤ 200) : protectionTier (some distance) river outward runoff = some 1 := by
  simp [protectionTier, inside]

example : protectionTier none (some 100) (some 1500) true = some 1 := by decide
example : protectionTier (some 201) (some 101) (some 1500) true = some 2 := by decide
example : protectionTier none none (some 1501) true = some 3 := by decide
example : protectionTier none none (some 1501) false = none := by decide

/- 原文
第十五条　按照水域功能水质标准和防护要求，对进入水源保护区的外来人员及车辆实行有效控制。
-/

/- 外来人员及车辆进入水源保护区时的管理对象。外来人员及车辆进入水源保护区时，按水域功能水质标准和防护要求实行控制。 -/
inductive EntrySubject where
  | outsidePerson | vehicle | other
  deriving DecidableEq

def coveredEntry (enters : Bool) (subject : EntrySubject) : Bool :=
  enters && (decide (subject = .outsidePerson) || decide (subject = .vehicle))

theorem entryIsRequiredForCoverage (subject : EntrySubject) :
    coveredEntry false subject = false := rfl

example : coveredEntry true .outsidePerson = true ∧ coveredEntry true .vehicle = true := by decide
example : coveredEntry true .other = false := by decide

/- 原文
第十七条　水源保护区发展生态农业，推广平衡施肥和生物防治技术，提倡施用生物肥、有机肥和生物农药。
-/

/- 生态农业及有机肥倡导。水源保护区发展生态农业，推广平衡施肥，提倡施用有机肥。模型覆盖上述三项，不含生物防治相关细节。 -/
inductive AgriculturalPolicy where
  | developEcologicalAgriculture | promoteBalancedFertilization | encourageOrganicFertilizer

def appliesAgriculturalPolicy (inProtectionArea : Bool) (policy : AgriculturalPolicy) : Bool :=
  match policy with
  | .developEcologicalAgriculture => inProtectionArea
  | .promoteBalancedFertilization => inProtectionArea
  | .encourageOrganicFertilizer => inProtectionArea

theorem outsideAreaDoesNotTriggerPolicy (policy : AgriculturalPolicy) :
    appliesAgriculturalPolicy false policy = false := by cases policy <;> rfl

example : appliesAgriculturalPolicy true .promoteBalancedFertilization = true := by decide
example : appliesAgriculturalPolicy false .encourageOrganicFertilizer = false := by decide

/- 原文
第三十一条　违反本条例第十一条第（二）、（三）、（四）项，第十二条第（五）、（六）、（七）项，第十三条第（三）、（六）、（七）项规定的，由县级以上水、环境保护、林业、农业、公安等行政主管部门依照有关法律法规的规定给予处罚。
-/

/- 本条转引的违法款项和行政处罚机关层级。本条将九个款项的违法行为交由县级以上有关行政主管部门依法处罚。 -/
def listedViolation (article item : Nat) : Bool :=
  match article with
  | 11 => [2, 3, 4].contains item
  | 12 => [5, 6, 7].contains item
  | 13 => [3, 6, 7].contains item
  | _ => false

def referredForAdministrativePenalty (article item : Nat)
    (atLeastCounty competentDepartment : Bool) : Bool :=
  listedViolation article item && atLeastCounty && competentDepartment

theorem articleTwelveSixRequiresCountyLevel (atLeastCounty competent : Bool) :
    referredForAdministrativePenalty 12 6 atLeastCounty competent =
      (atLeastCounty && competent) := rfl

example : referredForAdministrativePenalty 13 3 true true = true := by decide
example : referredForAdministrativePenalty 13 5 true true = false := by decide
example : referredForAdministrativePenalty 11 2 false true = false := by decide

end LocalLaw.«云南省».«昆明市».«昆明市松华坝水库保护条例»
