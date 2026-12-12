import Std

/- 《广西壮族自治区邮政条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2024-11-28，施行日 2024-11-28
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e268f02aba
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区邮政条例»

/- 原文
第十九条　邮政企业将邮政营业场所改变为委托代办场所的，应当在改变前三十日向邮政管理部门备案，不得减少或者限制信件、印刷品和包裹收寄以及邮政汇兑等邮政普遍服务、特殊服务的种类，不得降低邮政普遍服务标准。
-/

/- 全条。营业场所改为委托代办场所须提前满三十日备案，保持规定的服务种类和普遍服务标准。 -/
def postalAgencyConversionCompliant (filedWithPostalRegulator servicesPreserved
    universalStandardsPreserved : Bool) (advanceDays : Nat) : Prop :=
  filedWithPostalRegulator = true ∧ 30 ≤ advanceDays ∧
    servicesPreserved = true ∧ universalStandardsPreserved = true

theorem conversionNoticeMustPrecedeByThirtyDays (advanceDays : Nat)
    (compliant : postalAgencyConversionCompliant true true true advanceDays) :
    30 ≤ advanceDays := compliant.2.1

example : postalAgencyConversionCompliant true true true 30 := by
  simp [postalAgencyConversionCompliant]

example : ¬ postalAgencyConversionCompliant true true true 29 := by
  simp [postalAgencyConversionCompliant]

/- 原文
第三十条　快递服务组织应当按照快递服务国家标准规定的时限提供快递服务，同城快递服务时限不超过二十四小时；国内异地快递服务时限不超过七十二小时。快递服务组织与用户有约定的除外。
-/

/- 同城及国内异地快递时限与约定例外。以同城二十四小时及国内异地七十二小时为默认上限，有约定时适用约定例外。 -/
def withinDefaultExpressLimit (sameCity hasAgreement : Bool) (hours : Nat) : Prop :=
  hasAgreement = true ∨ hours ≤ (if sameCity then 24 else 72)

theorem domesticIntercityDefaultLimit (hours : Nat) :
    withinDefaultExpressLimit false false hours ↔ hours ≤ 72 := by
  simp [withinDefaultExpressLimit]

example : withinDefaultExpressLimit true false 24 := by
  simp [withinDefaultExpressLimit]

example : ¬ withinDefaultExpressLimit true false 25 := by
  simp [withinDefaultExpressLimit]

example : withinDefaultExpressLimit true true 25 := by
  simp [withinDefaultExpressLimit]

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区邮政条例»
