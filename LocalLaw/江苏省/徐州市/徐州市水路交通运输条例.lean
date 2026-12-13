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


/- 《徐州市水路交通运输条例》
徐州市人民代表大会常务委员会 · 索引公布日 2026-08-11，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08073c7830f7e
-/

namespace LocalLaw.«江苏省».«徐州市».«徐州市水路交通运输条例».Extra22

/- 原文
第二十二条　在内河通航水域或者岸线上从事下列作业、活动，应当依法设置标志、显示信号，并采取相应安全防护措施：
（一）气象观测、测量、地质调查；
（二）航道日常养护；
（三）大面积清除水面漂浮物；
（四）水上大型群众性活动或者体育比赛；
（五）施工作业；
（六）可能影响水路交通安全的其他行为。
-/

/- 全文。内河通航水域、岸线上开展规定活动须设标志、显示信号及采取安全措施。 -/
def navigationWorkSafeguards22 (navigableWater shoreline coveredOperation signs signals protectiveMeasures : Bool) : Bool := (navigableWater || shoreline) && coveredOperation && signs && signals && protectiveMeasures
theorem navigationWorkSafeguards22Positive : navigationWorkSafeguards22 false true true true true true = true := rfl
example : navigationWorkSafeguards22 false true true true true true = true := rfl
example : navigationWorkSafeguards22 false true true true false true = false := rfl

end LocalLaw.«江苏省».«徐州市».«徐州市水路交通运输条例».Extra22
