import Std

/- 《新余市孔目江水体保护条例》
新余市人民代表大会常务委员会 · 索引公布日 2024-10-10，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f09310192e15ebac0628d
-/

namespace LocalLaw.«江西省».«新余市».«新余市孔目江水体保护条例»

/- 原文
第十八条　孔目江流域饮用水水源一级保护区内水质不得低于国家《地表水环境质量标准》Ⅱ类标准，二级保护区和准保护区内水质不得低于国家《地表水环境质量标准》Ⅲ类标准。
-/

/- 饮用水水源保护区水质下限。一级保护区须达到至少Ⅱ类，二级和准保护区须达到至少Ⅲ类。按Ⅰ类至Ⅴ类由优到劣排列。 -/
inductive KongmuProtectionZone where
  | primary | secondary | buffer

inductive KongmuWaterQualityClass where
  | classI | classII | classIII | classIV | classV

def kongmuWaterQualityRank : KongmuWaterQualityClass → Nat
  | .classI => 1
  | .classII => 2
  | .classIII => 3
  | .classIV => 4
  | .classV => 5

def kongmuWaterQualityComplies
    (zone : KongmuProtectionZone) (quality : KongmuWaterQualityClass) : Bool :=
  decide (kongmuWaterQualityRank quality ≤
    match zone with
    | .primary => 2
    | .secondary | .buffer => 3)

theorem kongmuClassThreeMeetsOnlyLowerThreshold :
    kongmuWaterQualityComplies .primary .classIII = false ∧
    kongmuWaterQualityComplies .secondary .classIII = true ∧
    kongmuWaterQualityComplies .buffer .classIII = true := ⟨rfl, rfl, rfl⟩

example : kongmuWaterQualityComplies .primary .classII = true := rfl
example : kongmuWaterQualityComplies .buffer .classIV = false := rfl

end LocalLaw.«江西省».«新余市».«新余市孔目江水体保护条例»
