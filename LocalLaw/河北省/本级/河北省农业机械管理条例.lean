import Std

/- 《河北省农业机械管理条例》
河北省人民代表大会常务委员会 · 索引公布日 2021-09-29，施行日 2021-09-29
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb152a794ff4
-/

namespace LocalLaw.«河北省».«本级».«河北省农业机械管理条例»

/- 原文
第十条　农业机械新产品、新技术的推广应当尊重农民和农业生产经营组织的意愿，适应当地农业生产发展的需要，并应当依照农业技术推广法的规定，在推广地区经过试验证明具有先进性、适用性。
-/

/- 新产品、新技术的推广条件。推广须尊重农民和农业生产经营组织意愿，适应当地生产需要，并按法律规定由推广地区试验证明先进性及适用性 -/
def meetsMachineryPromotionRequirements (respectsWishes meetsLocalNeeds lawfulLocalTrial
    demonstratesAdvancement demonstratesSuitability : Bool) : Bool :=
  respectsWishes && meetsLocalNeeds && lawfulLocalTrial &&
    demonstratesAdvancement && demonstratesSuitability

theorem localTrialMustDemonstrateSuitability (respectsWishes meetsLocalNeeds
    lawfulLocalTrial demonstratesAdvancement : Bool) :
    meetsMachineryPromotionRequirements respectsWishes meetsLocalNeeds lawfulLocalTrial
      demonstratesAdvancement false = false := by
  simp [meetsMachineryPromotionRequirements]

example : meetsMachineryPromotionRequirements true true true true true = true := by decide
example : meetsMachineryPromotionRequirements true true false true true = false := by decide

/- 原文
第十九条　农业机械生产者、销售者应当按照国家有关规定为使用者提供零配件供应、培训等售后服务，对不符合质量要求的农业机械产品，应当负责修理或者更换、退货，给农业机械使用者造成损失的，应当依法赔偿。
-/

/- 质量不合格产品的补救及损失赔偿。质量不合格须修理或更换、退货，造成使用者损失时还须依法赔偿 -/
def meetsDefectRemedyAndCompensationDuties (qualityDefect userLoss repaired replaced
    acceptedReturn compensatedAsRequired : Bool) : Bool :=
  (!qualityDefect || repaired || replaced || acceptedReturn) &&
    (!userLoss || compensatedAsRequired)

theorem repairAloneInsufficientWhenUserSuffersLoss :
    meetsDefectRemedyAndCompensationDuties true true true false false false = false := by
  decide

example : meetsDefectRemedyAndCompensationDuties true true false true false true = true := by
  decide
example : meetsDefectRemedyAndCompensationDuties true false false false true false = true := by
  decide
example : meetsDefectRemedyAndCompensationDuties true false false false false false = false := by
  decide

end LocalLaw.«河北省».«本级».«河北省农业机械管理条例»
