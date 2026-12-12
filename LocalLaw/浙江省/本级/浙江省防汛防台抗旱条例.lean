import Std

/- 《浙江省防汛防台抗旱条例》
浙江省人民代表大会常务委员会 · 索引公布日 2021-05-28，施行日 2021-07-01
https://flk.npc.gov.cn/detail?id=ff8081817a2e29f1017a32954046065d
-/

namespace LocalLaw.«浙江省».«本级».«浙江省防汛防台抗旱条例»

/- 原文
第九条　村（居）民委员会协助当地人民政府做好下列防汛防台抗旱工作：
（一）开展防汛防台抗旱知识宣传和应急演练；
（二）传达预报、预警、转移、避灾等信息；
（三）按照规定储备防汛防台抗旱应急物资；
（四）组织群众自救互救；
（五）协助统计灾情、发放救灾物资；
（六）法律、法规和规章规定的其他职责。
-/

/- 第三项和第五项。村居民委员会协助当地政府的工作包括按规定储备应急物资以及协助统计灾情和发放救灾物资。 -/
def completesSelectedAssistance (stockedAsRequired tallied distributed : Bool) : Bool :=
  stockedAsRequired && tallied && distributed

theorem suppliesAloneDoNotCompleteAssistance (distributed : Bool) :
    completesSelectedAssistance true false distributed = false := by
  rfl

example : completesSelectedAssistance true true true = true := by decide
example : completesSelectedAssistance true true false = false := by decide

/- 原文
第四十二条　应急响应期间，执行防汛防台抗旱抢险救援紧急任务的车辆实行优先通行，并按照国家有关规定免交车辆通行费用。具体办法由省应急管理部门会同省公安、交通运输等主管部门制定，经省人民政府批准后实施。
-/

/- 第一款。应急响应期间执行防汛防台抗旱抢险救援紧急任务的车辆优先通行，免交通行费用还须符合国家有关规定。 -/
def vehicleBenefits (responding urgentRescue meetsNationalWaiverRules : Bool) : Bool × Bool :=
  let priority := responding && urgentRescue
  (priority, priority && meetsNationalWaiverRules)

theorem priorityDoesNotDependOnFeeWaiver :
    vehicleBenefits true true false = (true, false) := by
  rfl

example : vehicleBenefits true true true = (true, true) := by decide
example : vehicleBenefits false true true = (false, false) := by decide

end LocalLaw.«浙江省».«本级».«浙江省防汛防台抗旱条例»
