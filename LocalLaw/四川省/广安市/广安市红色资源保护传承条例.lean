import Std

/- 《广安市红色资源保护传承条例》
广安市人民代表大会常务委员会 · 索引公布日 2024-12-06，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f09310194064b66241e79
-/

namespace LocalLaw.«四川省».«广安市».«广安市红色资源保护传承条例»

/- 原文
第十九条　可移动红色资源保护责任人应当根据红色资源的不同属性，按照法律、法规和相关技术规范要求，采取下列保护措施：
（一）开展日常巡查和维护保养；
（二）配备必要的防火、防盗、防尘、防潮、防光、防高温、防有害生物、防有害气体等保护设施，根据有关规定建立安全防护管理制度；
（三）对出现霉烂、虫蛀、破损、字迹褪变等情况的文献资料，以及出现粘连、发黄、褪色、磁化等情况的声像资料，及时采取有效措施进行抢救和保护；
（四）其他有利于保护的措施。
-/

/- 可移动红色资源的日常维护和受损资料抢救。按资源属性和适用规范开展日常巡查及维护保养。发现受损文献或声像资料时，及时采取有效措施抢救和保护。 -/
def routineCareAndRescueFulfilled (inspection maintenance damagedRecords timelyEffectiveRescue : Bool) : Bool :=
  inspection && maintenance && (!damagedRecords || timelyEffectiveRescue)

theorem inspectionDoesNotReplaceTimelyRescue :
    routineCareAndRescueFulfilled true true true false = false := by
  decide

example : routineCareAndRescueFulfilled true true true true = true := by decide
example : routineCareAndRescueFulfilled true false false true = false := by decide

end LocalLaw.«四川省».«广安市».«广安市红色资源保护传承条例»
