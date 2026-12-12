import Std

/- 《扬州市老年人优待条例》
扬州市人民代表大会常务委员会 · 索引公布日 2024-10-08，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32c95201a38
-/

namespace LocalLaw.«江苏省».«扬州市».«扬州市老年人优待条例»

/- 原文
第九条　本市户籍八十周岁以上的老年人享受高龄津贴和政府购买意外伤害保险服务，本市户籍计划生育特殊家庭老年人享受特别扶助金。
本市户籍无劳动能力、无生活来源又无赡养人和扶养人，或者其赡养人和扶养人确无赡养扶养能力的老年人，由政府按照有关规定实施救助供养。
本市户籍享受最低生活保障的七十周岁以上的老年人，由政府按照有关规定增发保障金。
-/

/- 第三款增发最低生活保障金。本市户籍且享受最低生活保障的七十周岁以上老人按规定增发保障金 -/
def additionalMinimumAllowance (age : Nat) (localHukou receivesMinimumAllowance : Bool) :
    Bool :=
  localHukou && receivesMinimumAllowance && decide (70 ≤ age)

theorem minimumAllowance_atSeventy (localHukou : Bool) :
    additionalMinimumAllowance 70 localHukou true = localHukou := by
  cases localHukou <;> decide

example : additionalMinimumAllowance 70 true true = true := by decide
example : additionalMinimumAllowance 69 true true = false := by decide
example : additionalMinimumAllowance 75 true false = false := by decide

/- 原文
第三十五条　公证机构对八十周岁以上老年人首次办理遗嘱公证的，免收公证服务费。对七十周岁以上老年人首次办理遗嘱公证的，减半收取公证服务费。
对属于法律援助受援人的老年人办理公证的，按照有关规定减免公证服务费。
-/

/- 第一款首次办理遗嘱公证的年龄优待。年满八十周岁免收服务费，七十至七十九周岁减半 -/
inductive FirstWillFeeRelief where
  | noAgeRelief
  | halfFee
  | exempt
  deriving DecidableEq

def firstWillFeeRelief (age : Nat) (firstWillNotarization : Bool) : FirstWillFeeRelief :=
  if !firstWillNotarization then .noAgeRelief
  else if 80 ≤ age then .exempt
  else if 70 ≤ age then .halfFee
  else .noAgeRelief

theorem firstWillNotarization_freeAtEighty (age : Nat) (eligible : 80 ≤ age) :
    firstWillFeeRelief age true = .exempt := by
  simp [firstWillFeeRelief, eligible]

example : firstWillFeeRelief 80 true = .exempt := by decide
example : firstWillFeeRelief 79 true = .halfFee := by decide
example : firstWillFeeRelief 69 true = .noAgeRelief := by decide
example : firstWillFeeRelief 80 false = .noAgeRelief := by decide

end LocalLaw.«江苏省».«扬州市».«扬州市老年人优待条例»
