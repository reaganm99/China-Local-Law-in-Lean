import Std

/- 《益阳市扬尘污染防治条例》
益阳市人民代表大会常务委员会 · 索引公布日 2020-10-20，施行日 2020-11-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a1002957c5d
-/

namespace LocalLaw.«湖南省».«益阳市».«益阳市扬尘污染防治条例»

/- 原文
第十五条　房屋建筑及其附属设施建设工程施工除符合本条例第十四条规定以外，还应当符合下列扬尘污染防治要求：
（一）建筑施工脚手架外侧设置符合标准的密目防尘安全网或者防尘布，拆除脚手架及密目防尘安全网或防尘布时采取喷淋、洒水等防尘措施；
（二）对楼层、高处平台等进行建筑垃圾清理时，采取喷淋、洒水等防尘措施；楼层内清扫出的建筑垃圾，应当密闭清运，禁止高空抛掷、扬撒。
-/

/- 第二项楼层内清扫出的建筑垃圾。楼层垃圾清理须防尘，清扫出的垃圾须密闭清运且不得高空抛掷、扬撒 -/
def floorWasteMeetsDustRules (dustMeasures sealedTransport highThrow scattering : Bool) : Bool :=
  dustMeasures && sealedTransport && !highThrow && !scattering

theorem floorWasteRequiresSealedTransport (dustMeasures highThrow scattering : Bool) :
    floorWasteMeetsDustRules dustMeasures false highThrow scattering = false := by
  cases dustMeasures <;> rfl

example : floorWasteMeetsDustRules true true false false = true := by decide
example : floorWasteMeetsDustRules true true false true = false := by decide

/- 原文
第三十九条　违反本条例规定，建筑施工或者贮存易产生扬尘的物料未采取有效措施防治扬尘污染以及拒不执行重污染天气应急措施的，受到罚款处罚，被责令改正，拒不改正的，依法作出处罚决定的行政机关可以自责令改正之日的次日起，按照原处罚数额按日连续处罚。
-/

/- 按日连续处罚的程序条件及起算日。对本条所列违法情形，已罚款、责令改正且拒不改正时，作出处罚决定的机关可以从次日起按原额连续日罚 -/
def dailyPenaltyTerms (coveredViolation alreadyFined orderedToCorrect refusesCorrection : Bool)
    (orderDay originalFine : Nat) : Option (Nat × Nat) :=
  if coveredViolation && alreadyFined && orderedToCorrect && refusesCorrection then
    some (orderDay + 1, originalFine)
  else none

theorem noDailyPenaltyWithoutRefusal (coveredViolation alreadyFined orderedToCorrect : Bool)
    (orderDay originalFine : Nat) :
    dailyPenaltyTerms coveredViolation alreadyFined orderedToCorrect false orderDay originalFine =
      none := by
  simp [dailyPenaltyTerms]

example : dailyPenaltyTerms true true true true 10 2000 = some (11, 2000) := by decide
example : dailyPenaltyTerms true false true true 10 2000 = none := by decide

end LocalLaw.«湖南省».«益阳市».«益阳市扬尘污染防治条例»
