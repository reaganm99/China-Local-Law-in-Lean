import Std

/- 《徐州市停车场管理条例》
徐州市人民代表大会常务委员会 · 索引公布日 2018-08-07，施行日 2018-10-01
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601658a47b1430e75
-/

namespace LocalLaw.«江苏省».«徐州市».«徐州市停车场管理条例»

/- 原文
第十八条　政府全额投资建设的公共停车场，经验收合格后，纳入城市管理行政主管部门管理。
政府全额投资建设的公共停车场和道路停车泊位，纳入年度市政基础设施建设和运行维护管理计划。
单独新建的公共停车场，在不改变用地性质、不减少停车泊位的前提下，可以配建附属商业设施，其面积不超过停车场建筑面积的百分之二十。
-/

/- 第三款单独新建公共停车场附属商业设施。不改变用地性质、不减少停车泊位时，附属商业设施建筑面积最多为停车场建筑面积的百分之二十，两个面积按同一计量单位表示 -/
def accessoryCommerceAllowed (landUseUnchanged spacesNotReduced : Bool)
    (commercialArea parkingBuildingArea : Nat) : Bool :=
  landUseUnchanged && spacesNotReduced && decide (5 * commercialArea ≤ parkingBuildingArea)

theorem commercialAreaAtOneFifthAllowed (commercialArea : Nat) :
    accessoryCommerceAllowed true true commercialArea (5 * commercialArea) = true := by
  simp [accessoryCommerceAllowed]

example : accessoryCommerceAllowed true true 21 100 = false := by decide
example : accessoryCommerceAllowed true true 20 100 = true := by decide
example : accessoryCommerceAllowed true false 10 100 = false := by decide

/- 原文
第二十三条　公共停车场经营管理者不提供合法票据、未实施有效收费（价格）公示或者超过价格主管部门规定的标准收取停车费的，机动车停放者有权拒付停车费。
-/

/- 公共停车场停车费拒付权。经营管理者缺少合法票据、没有有效收费公示或收费超标准时，机动车停放者有权拒付 -/
def mayRefusePublicParkingFee (legitimateReceipt effectivePriceNotice excessCharge : Bool) : Bool :=
  !legitimateReceipt || !effectivePriceNotice || excessCharge

theorem excessChargeAloneAllowsRefusal :
    mayRefusePublicParkingFee true true true = true := by decide

example : mayRefusePublicParkingFee true false false = true := by decide
example : mayRefusePublicParkingFee false true false = true := by decide
example : mayRefusePublicParkingFee true true false = false := by decide

end LocalLaw.«江苏省».«徐州市».«徐州市停车场管理条例»
