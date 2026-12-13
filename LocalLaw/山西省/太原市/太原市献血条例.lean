import Std

/- 《太原市献血条例》
太原市人民代表大会常务委员会 · 施行日 2015-01-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c31d05d52
-/

namespace LocalLaw.«山西省».«太原市».«太原市献血条例»

/- 原文
第三十二条　在本市献血的献血者及其配偶、父母、子女临床用血时，凭身份证、无偿献血证等有效证件享受下列优惠用血：
（一）自献血之日起，五年内献血者按献血量的五倍免费用血；五年后按献血量的两倍免费用血；献血量超过八百毫升的终身免费用血。
（二）自献血之日起，献血者的配偶、父母、子女按献血量等量免费用血。
（三）捐献单采血小板的，按照省有关规定执行。
-/

/- 配偶父母子女的用血费用优惠。在本市捐献全血且凭有效证件时，列明亲属按献血量享受等量免费额度 -/
def relativeAllowance (localWholeBlood eligibleRelative validDocuments : Bool)
    (donatedMl : Nat) : Option Nat :=
  if localWholeBlood && eligibleRelative && validDocuments then some donatedMl else none

theorem relativeAllowanceMatchesDonation (donatedMl : Nat) :
    relativeAllowance true true true donatedMl = some donatedMl := by
  rfl

example : relativeAllowance true true true 400 = some 400 := by decide
example : relativeAllowance true true false 400 = none := by decide
example : relativeAllowance true false true 400 = none := by decide

/- 原文
第三十三条　献血者及其配偶、父母、子女免交临床用血费用的，免费部分在就诊的医疗机构予以核销；医疗机构不具备核销条件的，凭身份证、无偿献血证等有效证件到市血液中心报销。
-/

/- 免费用血费用核销。有免费待遇时先依据就诊机构能否核销确定途径，无法在就诊机构核销时凭有效证件到市血液中心报销 -/
inductive Settlement where
  | hospital | cityBloodCenter
  deriving DecidableEq

def settlement (freeEligible hospitalCanSettle validDocuments : Bool) :
    Option Settlement :=
  if freeEligible then
    if hospitalCanSettle then some .hospital
    else if validDocuments then some .cityBloodCenter
    else none
  else none

theorem centerReimbursementWhenHospitalCannotSettle (validDocuments : Bool) :
    settlement true false validDocuments = some .cityBloodCenter ↔
      validDocuments = true := by
  cases validDocuments <;> decide

example : settlement true false true = some .cityBloodCenter := by decide
example : settlement true false false = none := by decide
example : settlement true true true = some .hospital := by decide

end LocalLaw.«山西省».«太原市».«太原市献血条例»
