import Std

/- 《黄冈市白莲河库区水环境保护条例》
黄冈市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04751cb3e32fb
-/

namespace LocalLaw.«湖北省».«黄冈市».«黄冈市白莲河库区水环境保护条例»

/- 原文
第二条　本条例所称白莲河库区是指东经115°26'5"～115°39'52"，北纬30°33'44"～30°44'34"之间，涉库的县79个行政村所涵括的范围，面积约286.7平方公里。
-/

/- 库区的经纬度与涉库村范围。使用角秒表示经纬度，并要求处在涉库行政村涵括的范围。 -/
def inReservoirArea (longitude latitude : Nat) (covered : Bool) : Bool :=
  decide (415565 ≤ longitude ∧ longitude ≤ 416392 ∧ 110024 ≤ latitude ∧ latitude ≤ 110674) && covered

theorem inReservoirAreaRule : inReservoirArea 416392 110674 true = true := by decide

example : inReservoirArea 416392 110674 true = true := by decide
example : inReservoirArea 416393 110674 true = false := by decide

/- 原文
第十七条　白莲河库区饮用水水源保护区的保护与管理遵循国家、省有关法律法规的有关规定。
-/

/- 饮用水水源保护区的保护管理。保护区保护和管理同时遵循国家和省的有关法律法规。 -/
def followsProtectionRules (national provincial : Bool) : Bool :=
  national && provincial

theorem followsProtectionRulesRule : followsProtectionRules true true = true := by decide

example : followsProtectionRules true true = true := by decide
example : followsProtectionRules true false = false := by decide

/- 原文
第十九条　禁止在白莲河库区范围内从事下列活动：
（一）违反生态环境准入清单的规定进行生产建设；
（二）擅自开垦林地，破坏水源涵养林、水土保持林；
（三）生产、销售和使用国家明令禁止或者淘汰的农药；
（四）建设规模化畜禽养殖场和屠宰场（厂）；
（五）在入库河道滩地和岸坡堆放、贮存、掩埋固体废物和其他污染物；
（六）擅自采砂、采石、采矿；
（七）运输剧毒化学品和国家规定禁止通过内河运输的其他危险化学品；
（八）法律法规禁止的其他行为。
-/

/- 违反准入清单进行生产建设。在库区内违反准入清单进行生产建设属于禁止情形。 -/
def prohibitedListViolation (inArea productionOrConstruction violatesList : Bool) : Bool :=
  inArea && productionOrConstruction && violatesList

theorem prohibitedListViolationRule : prohibitedListViolation true true true = true := by decide

example : prohibitedListViolation true true true = true := by decide
example : prohibitedListViolation true true false = false := by decide

/- 原文
第二十条　禁止在水域及岸线范围内从事下列活动：
（一）网箱养殖、围网（堰）养殖、投饵养殖、投肥（粪、药）养殖；
（二）毒鱼、炸鱼、电鱼以及使用其他禁用的渔具进行捕鱼；
（三）围填水库、排干湿地、截断湿地水源；
（四）损毁水库保护标识；
（五）不符合环境保护标准的船舶航行、停靠、作业，向水体排放船舶垃圾、残油、废油；
（六）非法设置水上浮动设施；
（七）建造坟墓；
（八）在水库消落区使用农药、化肥；
（九）清洗装贮过油类、有毒污染物的车辆和物品；
（十）向水体排放污染物、倾倒固体废物、丢弃动物尸体；
（十一）法律法规禁止的其他行为。
-/

/- 水库保护标识。在水域及岸线范围内损毁水库保护标识属于禁止情形。 -/
def prohibitedMarkerDamage (inWatersOrShoreline damage : Bool) : Bool :=
  inWatersOrShoreline && damage

theorem prohibitedMarkerDamageRule : prohibitedMarkerDamage true true = true := by decide

example : prohibitedMarkerDamage true true = true := by decide
example : prohibitedMarkerDamage false true = false := by decide

end LocalLaw.«湖北省».«黄冈市».«黄冈市白莲河库区水环境保护条例»
