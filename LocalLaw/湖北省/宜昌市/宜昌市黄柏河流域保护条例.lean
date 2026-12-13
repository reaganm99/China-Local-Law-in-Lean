import Std

/- 《宜昌市黄柏河流域保护条例》
宜昌市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a032c903c81527
-/

namespace LocalLaw.«湖北省».«宜昌市».«宜昌市黄柏河流域保护条例»

/- 原文
第二十七条　流域内的船舶应当按照规定配备污水、废油、垃圾、粪便等污染物、废弃物收集设施，不得向水体排放、弃置船舶污染物和废弃物。
流域内车辆载运货物的，应当采取密闭、覆盖等措施，防止货物脱落、扬撒、滴漏造成污染。载运有毒有害货物的，还应当根据货物危险特性采取相应的安全防护措施，并配备必要的防溢、防漏、防晒等防护用品和应急救援器材。
-/

/- 流域内船舶污染物和废弃物管理。船舶须按规定配备收集设施，且不得向水体排放或弃置船舶污染物和废弃物 -/
def vesselMeetsWasteRules (equipped dischargesToWater discardsToWater : Bool) : Bool :=
  equipped && !dischargesToWater && !discardsToWater

theorem equipped_vessel_cannot_discharge (discard : Bool) :
    vesselMeetsWasteRules true true discard = false := by
  simp [vesselMeetsWasteRules]

example : vesselMeetsWasteRules true false false = true := by decide
example : vesselMeetsWasteRules true false true = false := by decide
example : vesselMeetsWasteRules false false false = false := by decide

/- 原文
第二十九条　流域内禁止从事下列活动：
（一）新建引水式水电站；
（二）使用剧毒、高毒、高残留农药（含除草剂）等对水土有害的农业投入品；
（三）在经批准的渣场以外的区域堆放、存贮、弃置固体废弃物和其他污染物；
（四）未经许可或者在禁止采砂区和禁止采砂期从事采砂、采石、取土等；
（五）向水体丢弃畜禽尸体；
（六）网箱养殖；
（七）法律法规禁止在流域内从事的其他活动。
-/

/- 流域内渣场外堆放、存贮或弃置。流域内禁止在经批准的渣场以外堆放、存贮或弃置固体废弃物和其他污染物 -/
def prohibitedWasteHandling (inBasin approvedSite piles stores discards : Bool) : Bool :=
  inBasin && !approvedSite && (piles || stores || discards)

theorem storage_outside_approved_site_prohibited (piles discards : Bool) :
    prohibitedWasteHandling true false piles true discards = true := by
  simp [prohibitedWasteHandling]

example : prohibitedWasteHandling true false false false true = true := by decide
example : prohibitedWasteHandling true true true false false = false := by decide
example : prohibitedWasteHandling false false false true false = false := by decide

end LocalLaw.«湖北省».«宜昌市».«宜昌市黄柏河流域保护条例»
