import Std

/- 《本溪市森林资源流转条例》
本溪市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127f42891343a
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f42891343a
-/

namespace LocalLaw.«辽宁省».«本溪市».«本溪市森林资源流转条例»

/- 原文
第十八条　法律、法规规定的森林资源保护义务和责任在森林资源流转时同时转移。
-/

/- 森林资源流转。法律、法规规定的保护义务与责任均随森林资源流转同时转移。 -/
def protectionTransferTimes (transferTime : Option Nat)
    (statutoryDuty statutoryLiability : Bool) : Option Nat × Option Nat :=
  (if statutoryDuty then transferTime else none,
   if statutoryLiability then transferTime else none)

theorem statutoryProtectionTransfersTogether (time : Nat) :
    protectionTransferTimes (some time) true true = (some time, some time) := rfl

example : protectionTransferTimes (some 5) true false = (some 5, none) := rfl
example : protectionTransferTimes none true true = (none, none) := rfl

end LocalLaw.«辽宁省».«本溪市».«本溪市森林资源流转条例»
