import Std

/- 《镇江市电梯安全管理条例》
镇江市人民代表大会常务委员会 · 索引公布日 2020-10-10，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588731209528c
-/

namespace LocalLaw.«江苏省».«镇江市».«镇江市电梯安全管理条例»

/- 原文
第二条　本市行政区域内电梯的生产、使用、维护保养、检验、检测、应急处置和监督管理等活动，适用本条例。
本条例所称电梯是指按照国家规定的特种设备目录确定的载人电梯、载货电梯、自动扶梯和自动人行道等。仅供单一家庭使用的电梯不适用本条例，改作公共使用的，适用本条例。
-/

/- 地域和活动适用范围。在本市、属于目录且从事列举活动时，单一家庭专用电梯改作公共使用后纳入范围。 -/
def applies (inCity catalogued listedActivity singleFamily convertedToPublic : Bool) : Bool :=
  inCity && catalogued && listedActivity && (!singleFamily || convertedToPublic)

theorem publicConversionApplies (singleFamily : Bool) :
    applies true true true singleFamily true = true := by
  cases singleFamily <;> decide

example : applies true true true true false = false := by decide
example : applies true true true false false = true := by decide

/- 原文
第十一条　电梯安装、改造、重大修理经检验合格后，电梯施工单位将钥匙以及技术资料等移交给电梯使用单位，即为交付。
-/

/- 交付认定。对安装、改造、重大修理，约定以检验合格且施工单位向使用单位移交钥匙、技术资料等为交付条件。 -/
def delivered (passedInspection keysHandedOver materialsHandedOver : Bool) : Bool :=
  passedInspection && keysHandedOver && materialsHandedOver

theorem deliveryRequiresHandover (passedInspection keysHandedOver materialsHandedOver : Bool)
    (h : delivered passedInspection keysHandedOver materialsHandedOver = true) :
    keysHandedOver = true ∧ materialsHandedOver = true := by
  cases passedInspection <;> cases keysHandedOver <;> cases materialsHandedOver <;>
    simp_all [delivered]

example : delivered true true true = true := by decide
example : delivered true true false = false := by decide

end LocalLaw.«江苏省».«镇江市».«镇江市电梯安全管理条例»
