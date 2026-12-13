import Std

/- 《昆明市清水海保护条例》
昆明市人民代表大会常务委员会 · 索引公布日 2026-09-30，施行日 2026-09-30
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1d58d629c8
-/

namespace LocalLaw.«云南省».«昆明市».«昆明市清水海保护条例»

/- 原文
第二条　本条例所称的清水海包括清水海水源保护区和清水海输水工程设施保护区。
-/

/- 清水海的法规范围。清水海包括水源保护区和输水工程设施保护区。 -/
def inQingshuihai (inWaterSourceArea inConveyanceProtectionArea : Bool) : Bool :=
  inWaterSourceArea || inConveyanceProtectionArea

theorem conveyanceFacilityInQingshuihai (waterSource : Bool) :
    inQingshuihai waterSource true = true := by simp [inQingshuihai]

example : inQingshuihai true false = true := by decide
example : inQingshuihai false false = false := by decide

/- 原文
第九条　清水海水源保护区总面积314.81平方公里，划分为一级饮用水源保护区（以下简称一级保护区）、二级饮用水源保护区（以下简称二级保护区），包括清水海水库、石桥河水库、板桥河水库、新田河水库、金钟山水库和塌鼻子龙潭径流区。
-/

/- 清水海水源保护区面积、等级和地域列举。保护区共314.81平方公里，分一级与二级，地域包括五处水库和塌鼻子龙潭径流区。 -/
inductive WaterSourceSite where
  | qingshuihai | shiqiaohe | banqiaohe | xintianhe | jinzhongshan | tabiziLongtanRunoff | other
  deriving DecidableEq

def waterAreaHundredthsKm2 : Nat := 31481

def recognizedWaterSourceDesignation (site : WaterSourceSite) (tier : Nat) : Bool :=
  decide (site ≠ .other) && (tier == 1 || tier == 2)

theorem tabiziCoveredAtSecondTier :
    recognizedWaterSourceDesignation .tabiziLongtanRunoff 2 = true := by decide

example : recognizedWaterSourceDesignation .shiqiaohe 1 = true := by decide
example : recognizedWaterSourceDesignation .jinzhongshan 3 = false := by decide
example : recognizedWaterSourceDesignation .other 1 = false := by decide

/- 原文
第十二条　清水海输水工程设施保护区划分为管理范围和保护范围。
清水海输水工程设施保护区的管理范围包括箱涵、渡槽、倒虹吸及隧洞的工程征地区域。
清水海输水工程设施保护区的保护范围包括箱涵、渡槽、倒虹吸及隧洞两侧水平外延50米以内的区域。
-/

/- 输水工程设施管理范围及保护范围。箱涵、渡槽、倒虹吸及隧洞的工程征地区域属管理范围，设施两侧水平外延50米以内属保护范围。 -/
inductive ConveyanceFacility where
  | boxCulvert | aqueduct | invertedSiphon | tunnel | other
  deriving DecidableEq

def inManagementExtent (facility : ConveyanceFacility) (inAcquiredLand : Bool) : Bool :=
  decide (facility ≠ .other) && inAcquiredLand

def inProtectionExtent (facility : ConveyanceFacility) (sideDistanceCm : Nat) : Bool :=
  decide (facility ≠ .other) && decide (sideDistanceCm ≤ 5000)

theorem fiftyMetresWithinProtectionExtent (facility : ConveyanceFacility)
    (covered : facility ≠ .other) : inProtectionExtent facility 5000 = true := by
  simp [inProtectionExtent, covered]

example : inManagementExtent .aqueduct true = true := by decide
example : inManagementExtent .invertedSiphon false = false := by decide
example : inProtectionExtent .tunnel 5001 = false := by decide

end LocalLaw.«云南省».«昆明市».«昆明市清水海保护条例»
