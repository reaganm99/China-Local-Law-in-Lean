import Std

/- 《徐州市水路交通运输条例》
徐州市人民代表大会常务委员会 · 索引公布日 2026-08-11，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08073c7830f7e
-/

namespace LocalLaw.«江苏省».«徐州市».«徐州市水路交通运输条例»

/- 原文
第九条　县（市）、区人民政府应当逐步撤渡建桥。
有下列情形之一的渡口应当予以撤销：
（一）已经完成渡改桥的；
（二）非因特殊情况，连续停渡一年以上的；
（三）其他应当予以撤销的情形。
撤销的渡口应当按照防洪标准恢复堤防。
-/

/- 渡口撤销。完成渡改桥、非因特殊情况连续停渡一年以上或有其他法定情形的，应撤销渡口。 -/
def ferryClosureRequired (bridgeCompleted special otherGround : Bool)
    (continuousSuspensionMonths : Nat) : Bool :=
  bridgeCompleted || (!special && decide (12 ≤ continuousSuspensionMonths)) || otherGround

theorem specialCircumstancesBlockSuspensionGround (months : Nat) :
    ferryClosureRequired false true false months = false := by
  rfl

example : ferryClosureRequired false false false 12 = true := by decide
example : ferryClosureRequired false false false 11 = false := by decide
example : ferryClosureRequired true true false 0 = true := by decide

/- 原文
第三十六条　船舶污染物、废弃物的送交、接收、转运和处理处置应当使用规定的监管与服务信息系统，实行联单闭环管理。
船舶污染物、废弃物接入市政管网或者公共转运处置系统的，视同完成处置。
-/

/- 污染物、废弃物处置。接入市政管网或者公共转运处置系统的船舶污染物、废弃物视同完成处置。 -/
def shipWasteDeemedDisposed (municipalNetwork publicTransferDisposal : Bool) : Bool :=
  municipalNetwork || publicTransferDisposal

theorem publicSystemSufficesForDeemedDisposal (municipalNetwork : Bool) :
    shipWasteDeemedDisposed municipalNetwork true = true := by
  cases municipalNetwork <;> decide

example : shipWasteDeemedDisposed true false = true := by decide
example : shipWasteDeemedDisposed false false = false := by decide

end LocalLaw.«江苏省».«徐州市».«徐州市水路交通运输条例»
