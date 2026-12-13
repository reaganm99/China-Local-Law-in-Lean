import Std

/- 《南宁市消防条例》
南宁市人民代表大会常务委员会 · 索引公布日 2026-04-03，施行日 2026-04-03
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea31c61144d
-/

namespace LocalLaw.«广西壮族自治区».«南宁市».«南宁市消防条例»

/- 原文
第七条　每年11月为本市消防安全宣传月。
-/

/- 每年消防安全宣传月。以公历月份编号表达每年十一月的宣传月安排 -/
def isFireSafetyAwarenessMonth (month : Nat) : Bool :=
  month == 11

theorem novemberIsAwarenessMonth : isFireSafetyAwarenessMonth 11 = true := rfl

example : isFireSafetyAwarenessMonth 11 = true := rfl
example : isFireSafetyAwarenessMonth 10 = false := rfl

/- 原文
第二十八条　公安派出所接受消防救援机构的业务指导，协助消防救援机构开展灭火救援，维护火灾现场秩序，并根据消防救援机构的委托，查处适用简易程序的消防案件。
-/

/- 公安派出所接受业务指导及受委托查处案件的行政职责。公安派出所接受消防救援机构业务指导，条文所述查处职责以该机构委托且案件适用简易程序为条件 -/
inductive GuidanceSource where
  | fireRescueAgency | other
  deriving DecidableEq

def stationMustAcceptGuidance (source : GuidanceSource) : Bool :=
  decide (source = .fireRescueAgency)

def delegatedHandlingApplies (delegated summaryProcedure : Bool) : Bool :=
  delegated && summaryProcedure

theorem noDelegationNoDelegatedHandling (summaryProcedure : Bool) :
    delegatedHandlingApplies false summaryProcedure = false := rfl

example : stationMustAcceptGuidance .fireRescueAgency = true := rfl
example : delegatedHandlingApplies true true = true := rfl
example : delegatedHandlingApplies true false = false := rfl

end LocalLaw.«广西壮族自治区».«南宁市».«南宁市消防条例»
