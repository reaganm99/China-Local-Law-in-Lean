import Std

/- 《荆门市苏家垄遗址保护条例》
荆门市人民代表大会常务委员会 · 索引公布日 2026-04-09，施行日 2026-06-13
https://flk.npc.gov.cn/detail?id=ff8081819dfcb305019e06d95e873d83
-/

namespace LocalLaw.«湖北省».«荆门市».«荆门市苏家垄遗址保护条例»

/- 原文
第十条　在苏家垄遗址保护范围内，禁止从事下列活动：
（一）未经批准进行与苏家垄遗址保护无关的建设工程或者爆破、钻探、挖掘等作业；
（二）进行采砂、采石、打井、建坟、挖建沟渠池塘、深翻土地等影响苏家垄遗址安全的活动；
（三）种植危害苏家垄遗址地下文物安全的深根植物；
（四）刻划、涂污或者以其他方式故意损坏文物；
（五）法律、法规禁止的其他活动。
-/

/- 遗址保护范围内与保护无关的建设工程。工程位于保护范围内、与遗址保护无关且未经批准时，触发第一项建设工程禁令。 -/
def unrelatedConstructionProhibited
    (withinProtectionArea relatedToProtection approved : Bool) : Bool :=
  withinProtectionArea && !relatedToProtection && !approved

theorem unapprovedUnrelatedConstructionProhibited :
    unrelatedConstructionProhibited true false false = true := by decide

example : unrelatedConstructionProhibited false false false = false := by decide
example : unrelatedConstructionProhibited true false true = false := by decide
example : unrelatedConstructionProhibited true true false = false := by decide

end LocalLaw.«湖北省».«荆门市».«荆门市苏家垄遗址保护条例»
