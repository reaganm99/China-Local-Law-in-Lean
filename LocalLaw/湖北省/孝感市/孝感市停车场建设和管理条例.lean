import Std

/- 《孝感市停车场建设和管理条例》
孝感市人民代表大会常务委员会 · 索引公布日 2025-10-14，施行日 2025-10-14
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a71e9cbbc04d6
-/

namespace LocalLaw.«湖北省».«孝感市».«孝感市停车场建设和管理条例»

/- 原文
第十七条　停车供需矛盾突出的居住区，其周边道路具备夜间、法定节假日等时段性临时停车条件的，由城市管理执法部门会同公安机关交通管理部门设置时段性道路停车泊位，明示允许免费停放时段、停放范围、违法停放处理等内容。
-/

/- 时段性道路停车。供需矛盾突出且道路适合临时停放时应设置泊位 -/
def requiresTimedSpaces (shortage suitableRoad : Bool) : Bool :=
  shortage && suitableRoad

theorem timedSpacesRequired : requiresTimedSpaces true true = true := by decide
example : requiresTimedSpaces true false = false := by decide
example : requiresTimedSpaces false true = false := by decide

/- 原文
第三十条　下列车辆，应当免收机动车停车服务费：
（一）停车时间不足三十分钟的车辆；
（二）在市人民政府批准的免费时段和场所停放的车辆；
（三）执行任务的军车、警车、消防车、救护车、救灾抢险车、邮递车、环卫车、市政设施维护维修车、殡葬车、救助管理车等；
（四）根据有关法律、法规规定，应当免收停车服务费的其他车辆。
-/

/- 停车服务费。不足三十分钟或符合其他法定免收费条件时免收 -/
def parkingFeeExempt (minutes : Nat)
    (approvedTime approvedPlace onDutyCovered otherLegalExemption : Bool) : Bool :=
  decide (minutes < 30) || (approvedTime && approvedPlace) ||
    onDutyCovered || otherLegalExemption

theorem exemptionAtThirty (time place duty other : Bool) :
    parkingFeeExempt 30 time place duty other = ((time && place) || duty || other) := rfl
example : parkingFeeExempt 29 false false false false = true := by decide
example : parkingFeeExempt 30 true false false false = false := by decide

end LocalLaw.«湖北省».«孝感市».«孝感市停车场建设和管理条例»
