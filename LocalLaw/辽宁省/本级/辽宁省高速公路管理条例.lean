import Std

/- 《辽宁省高速公路管理条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2015-07-30
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128681c2826cf
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省高速公路管理条例»

/- 原文
第三十二条　违反本条例规定，有下列行为之一的，由高速公路管理部门责令限期拆除，可以按照下列规定处以罚款；逾期不拆除的，由高速公路管理部门拆除，有关费用由违法行为人承担：
（一）在公路建筑控制区内构筑永久性工程设施的，处5万元罚款；
（二）在公路建筑控制区外修建的建筑物、地面构筑物以及其他设施遮挡公路标志或者妨碍安全视距的，处3万元罚款。
-/

/- 两项违法行为与可处金额。控制区内永久性工程对应五万元，控制区外建筑物等遮挡标志或妨碍视距对应三万元。 -/
def article32FineAmount (inside permanent outsideFacility blocksSign blocksSight : Bool) : Option Nat :=
  if inside && permanent then some 50000
  else if !inside && outsideFacility && (blocksSign || blocksSight) then some 30000
  else none

theorem outsideSignObstructionAmount (permanent blocksSight : Bool) :
    article32FineAmount false permanent true true blocksSight = some 30000 := by
  cases permanent <;> cases blocksSight <;> decide

example : article32FineAmount true true false false false = some 50000 := by decide
example : article32FineAmount false true true false false = none := by decide

/- 原文
第三十三条　违反本条例规定，有下列行为之一的，由高速公路管理部门责令限期清除，可以按照下列规定处以罚款；逾期不清除的，由高速公路管理部门清除，有关费用由设置者负担：
（一）擅自在高速公路用地及收费站等设施上张贴标语和宣传物品的，处3000元罚款；
（二）擅自在高速公路用地及收费站等设施上设置标志牌、广告牌的，处1万元罚款。
-/

/- 擅自张贴及设置的可处金额。高速公路用地及收费站等设施上擅自张贴对应三千元，擅自设置标志牌或广告牌对应一万元。 -/
inductive DisplayKind where
  | postedMaterial
  | installedSign

def article33FineAmount (coveredLocation authorized : Bool) (kind : DisplayKind) : Option Nat :=
  if coveredLocation && !authorized then
    match kind with
    | .postedMaterial => some 3000
    | .installedSign => some 10000
  else none

theorem authorizedDisplayHasNoArticle33Amount (coveredLocation : Bool) (kind : DisplayKind) :
    article33FineAmount coveredLocation true kind = none := by
  cases coveredLocation <;> cases kind <;> decide

example : article33FineAmount true false .installedSign = some 10000 := by decide
example : article33FineAmount false false .postedMaterial = none := by decide

end LocalLaw.«辽宁省».«本级».«辽宁省高速公路管理条例»
