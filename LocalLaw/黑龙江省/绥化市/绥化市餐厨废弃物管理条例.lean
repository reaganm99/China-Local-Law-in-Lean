import Std

/- 《绥化市餐厨废弃物管理条例》
绥化市人民代表大会常务委员会 · 索引公布日 2021-01-07，施行日 2021-05-01
https://flk.npc.gov.cn/detail?id=ff8080817703add201770536ead5080c
-/

namespace LocalLaw.«黑龙江省».«绥化市».«绥化市餐厨废弃物管理条例»

/- 原文
第二十二条　餐厨废弃物处置单位应当遵守下列规定：
（1） 按照餐厨废弃物处置经营协议的约定接收餐厨废弃物；不得接收未取得餐厨废弃物收集、运输特许经营权的单位或者个人运送来的餐厨废弃物；
（2） 不得使用淘汰的餐厨废弃物处置设备，或者采用淘汰的生产工艺；
（三）安装使用监测设备，实时监测污染物的排放情况，将监测数据实时公开；监测设备应当与所在地生态环境主管部门的监控设备联网；
（四）餐厨废弃物贮存、处置过程中排放的废气、废水、废渣等排放物应当符合环境保护和环境卫生要求，防止二次污染；
（五）利用餐厨废弃物生产的产品应当符合相关的质量标准。
-/

/- 第二十二条第一项。处置单位应按协议接收餐厨废弃物，并不得接收无收集、运输特许经营权的单位或个人运送的废弃物 -/
def kitchenWasteReceiptRequirementsMet (meetsAgreement carrierHasFranchise : Bool) : Bool :=
  meetsAgreement && carrierHasFranchise

theorem kitchenWasteReceiptRequiresFranchise (meetsAgreement : Bool) :
    kitchenWasteReceiptRequirementsMet meetsAgreement false = false := by
  simp [kitchenWasteReceiptRequirementsMet]

example : kitchenWasteReceiptRequirementsMet true true = true := by decide
example : kitchenWasteReceiptRequirementsMet false true = false := by decide

end LocalLaw.«黑龙江省».«绥化市».«绥化市餐厨废弃物管理条例»
