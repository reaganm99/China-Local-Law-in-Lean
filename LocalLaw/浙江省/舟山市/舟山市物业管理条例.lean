import Std

/- 《舟山市物业管理条例》
舟山市人民代表大会常务委员会 · 索引公布日 2024-06-15，施行日 2024-06-15
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e10d84b572d
-/

namespace LocalLaw.«浙江省».«舟山市».«舟山市物业管理条例»

/- 原文
第二十九条　分期开发建设且划定为一个物业管理区域的，已交付部分物业符合成立业主大会条件的，可以先行筹备成立业主大会，选举产生业主委员会，但应当为后期开发的物业预留业主委员会委员名额，并在业主大会议事规则中明确增补办法。
-/

/- 第二十九条先行筹备及后期增补。分期开发、同一物业管理区域及已交付部分符合成立条件是先行筹备的前提；先行筹备并选举委员时须预留名额并在议事规则中明确增补办法 -/
def advanceAssemblyRequirements
    (phased singleArea deliveredPartQualifies reservedSeats additionRule : Bool) : Bool :=
  phased && singleArea && deliveredPartQualifies && reservedSeats && additionRule

theorem advanceAssemblyRequiresReplacementRules
    (phased singleArea deliveredPartQualifies reservedSeats : Bool) :
    advanceAssemblyRequirements phased singleArea deliveredPartQualifies reservedSeats false =
      false := by
  simp [advanceAssemblyRequirements]

example : advanceAssemblyRequirements true true true true true = true := by decide
example : advanceAssemblyRequirements true false true true true = false := by decide

/- 原文
第五十二条　物业管理区域内规划用于停放汽车的车位、车库应当首先满足业主的需要。建设单位在销售物业时应当将拟出售、附赠或者出租的车位和车库的数量、价格等相关信息在销售场所显著位置公示。
-/

/- 第五十二条第二句列明的销售公示要素。建设单位销售物业时应在销售场所显著位置公示拟出售、附赠或出租的车位和车库的数量、价格等相关信息；这里只表示条文点名的要素 -/
def specifiedParkingDisclosure (prominentAtSalesSite quantity price : Bool) : Bool :=
  prominentAtSalesSite && quantity && price

theorem parkingDisclosureRequiresPrice (prominentAtSalesSite quantity : Bool) :
    specifiedParkingDisclosure prominentAtSalesSite quantity false = false := by
  simp [specifiedParkingDisclosure]

example : specifiedParkingDisclosure true true true = true := by decide
example : specifiedParkingDisclosure false true true = false := by decide

end LocalLaw.«浙江省».«舟山市».«舟山市物业管理条例»
