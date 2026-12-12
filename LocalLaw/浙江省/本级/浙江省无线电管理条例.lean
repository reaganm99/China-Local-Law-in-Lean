import Std

/- 《浙江省无线电管理条例》
浙江省人民代表大会常务委员会 · 索引公布日 2025-03-28，施行日 2025-03-28
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964812d4e417c4
-/

namespace LocalLaw.«浙江省».«本级».«浙江省无线电管理条例»

/- 原文
第六条　单位或者个人需要使用无线电频率的，应当依照《中华人民共和国无线电管理条例》规定的条件和程序，向国家或者省无线电管理机构申请取得无线电频率使用许可。法律、行政法规规定不需要取得无线电频率使用许可的除外。
-/

/- 第六条频率使用许可及法定例外。单位或个人需要使用无线电频率且无法律、行政法规规定的免许可情形时，应按规定向国家或省无线电管理机构申请取得许可。 -/
def frequencyLicenseRequired (needsUse statutoryExemption : Bool) : Bool :=
  needsUse && !statutoryExemption

theorem statutoryExemptionDisappliesFrequencyLicenseDuty (needsUse : Bool) :
    frequencyLicenseRequired needsUse true = false := by
  cases needsUse <;> rfl

example : frequencyLicenseRequired true false = true := by decide
example : frequencyLicenseRequired true true = false := by decide
example : frequencyLicenseRequired false false = false := by decide

/- 原文
第十三条　电子商务经营者销售依法应当取得型号核准的无线电发射设备的，鼓励其在产品信息页面的显著位置持续公示无线电发射设备型号核准代码；销售微功率短距离无线电发射设备的，鼓励其在产品信息页面的显著位置明确标注产品符合国家微功率短距离无线电发射设备目录和技术要求的具体类别和使用场景。
-/

/- 第十三条电子商务经营者的公示鼓励。两类商品分别对应型号核准代码的持续显著公示，以及适用目录和技术要求的具体类别、使用场景的显著标注。 -/
def transmitterDisclosureEncouragement
    (ecommerceOperator sellsApprovalRequired sellsShortRangeLowPower : Bool) :
    Bool × Bool :=
  (ecommerceOperator && sellsApprovalRequired,
    ecommerceOperator && sellsShortRangeLowPower)

theorem bothProductCategoriesTriggerBothDisclosureEncouragements :
    transmitterDisclosureEncouragement true true true = (true, true) := rfl

example : transmitterDisclosureEncouragement true true false = (true, false) := by decide
example : transmitterDisclosureEncouragement true false true = (false, true) := by decide
example : transmitterDisclosureEncouragement false true true = (false, false) := by decide

end LocalLaw.«浙江省».«本级».«浙江省无线电管理条例»
