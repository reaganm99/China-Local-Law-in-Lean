import Std

/- 《山西省矿产资源管理条例》
山西省人民代表大会常务委员会 · 索引公布日 1998-09-29
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815006955aa
-/

namespace LocalLaw.«山西省».«本级».«山西省矿产资源管理条例»

/- 原文
第四十条　违反本条例规定，未取得采矿许可证擅自采矿的，擅自进入国家规划矿区、对国民经济具有重要价值的矿区和他人矿区范围采矿的，擅自开采国家规定实行保护性开采的特定矿种，经责令停止开采后拒不停止开采，造成矿产资源破坏，价值总额在10万元以上的，或者采取破坏性的开采方法开采，造成矿产资源严重破坏，价值总额在50万元以上的，当地地质矿产主管部门应当移送司法机关依法追究刑事责任。
-/

/- 矿产资源破坏案件移送。所列擅自采矿经责令停止后拒不停止并造成价值十万元以上破坏，或以破坏性方法造成价值五十万元以上严重破坏，应当移送司法机关 -/
def referralRequired (specifiedUnauthorizedMining stopOrdered refusedToStop resourceDamage
    destructiveMethod seriousDamage : Bool) (damageYuan : Nat) : Bool :=
  (specifiedUnauthorizedMining && stopOrdered && refusedToStop && resourceDamage &&
    decide (100000 ≤ damageYuan)) ||
  (destructiveMethod && seriousDamage && decide (500000 ≤ damageYuan))

theorem referral_includes_thresholds :
    referralRequired true true true true false false 100000 = true ∧
    referralRequired false false false false true true 500000 = true := by decide

example : referralRequired true true true true false false 100000 = true := by decide
example : referralRequired true true false true false false 100000 = false := by decide
example : referralRequired true true true true false false 99999 = false := by decide
example : referralRequired false false false false true true 499999 = false := by decide

/- 原文
第四十二条　违反本条例规定，在矿区收购明知是非法开采的矿产品进行经营的，由县级以上地质矿产主管部门没收收购的矿产品和违法所得，可以并处违法所得百分之五十以下的罚款。
-/

/- 收购非法开采矿产品的处分。在矿区收购明知非法开采的矿产品用于经营时，没收产品和违法所得，可以并处不超过违法所得一半的罚款 -/
def confiscationRequired (inMiningArea purchasedForBusiness knewIllegallyMined : Bool) : Bool :=
  inMiningArea && purchasedForBusiness && knewIllegallyMined

def additionalFineAllowed (inMiningArea purchasedForBusiness knewIllegallyMined : Bool)
    (proceeds fine : Nat) : Prop :=
  confiscationRequired inMiningArea purchasedForBusiness knewIllegallyMined = true ∧
    2 * fine ≤ proceeds

theorem additional_fine_within_limit (inMiningArea purchasedForBusiness knewIllegallyMined : Bool)
    (proceeds fine : Nat)
    (h : additionalFineAllowed inMiningArea purchasedForBusiness knewIllegallyMined proceeds fine) :
    2 * fine ≤ proceeds :=
  h.2

example : additionalFineAllowed true true true 100 50 := by
  unfold additionalFineAllowed
  decide
example : ¬ additionalFineAllowed true true true 100 51 := by
  unfold additionalFineAllowed
  decide
example : ¬ additionalFineAllowed true true false 100 50 := by
  unfold additionalFineAllowed
  decide

end LocalLaw.«山西省».«本级».«山西省矿产资源管理条例»
