import Std

/- 《秦皇岛市长城保护条例》
秦皇岛市人民代表大会常务委员会 · 索引公布日 2024-07-30，施行日 2024-07-30
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169911ba236a6
-/

namespace LocalLaw.«河北省».«秦皇岛市».«秦皇岛市长城保护条例»

/- 原文
第二条　条例所称长城，是指本市行政区域内长城的墙体、城堡、关隘、烽火台、敌楼、长城窑址以及附属建筑等相关历史遗存。
本条例所称长城段落，是指经国务院文物主管部门认定并由国务院或者省人民政府公布为文物保护单位的长城段落。
本条例所称长城保护范围和建设控制地带，按照河北省人民政府划定并公布的范围执行。
-/

/- 第二款的长城段落认定。须经国务院文物主管部门认定，并由国务院或者省人民政府公布为文物保护单位 -/
def isGreatWallSection (recognized publishedByStateCouncil publishedByProvince : Bool) : Bool :=
  recognized && (publishedByStateCouncil || publishedByProvince)

theorem recognitionWithoutPublicationInsufficient :
    isGreatWallSection true false false = false := by decide

example : isGreatWallSection true false true = true := by decide
example : isGreatWallSection false true false = false := by decide

/- 原文
第二十条　在长城保护范围内禁止下列活动：
（一）取土、采矿、采石、采砂；
（二）倾倒垃圾、排放污水、丢弃危害长城安全的废弃物；
（三）存放易燃易爆物品及其他危险品；
（四）种植危害长城安全的植物；
（五）法律、法规禁止的其他活动。
-/

/- 第二项的倾倒垃圾。在长城保护范围内禁止倾倒垃圾 -/
def garbageDumpingProhibitionApplies (inProtectionArea dumpsGarbage : Bool) : Bool :=
  inProtectionArea && dumpsGarbage

theorem dumpingGarbageInProtectedAreaProhibited :
    garbageDumpingProhibitionApplies true true = true := by decide

example : garbageDumpingProhibitionApplies true true = true := by decide
example : garbageDumpingProhibitionApplies false true = false := by decide

end LocalLaw.«河北省».«秦皇岛市».«秦皇岛市长城保护条例»
