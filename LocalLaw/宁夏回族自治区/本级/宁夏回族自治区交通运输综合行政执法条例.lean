import Std

/- 《宁夏回族自治区交通运输综合行政执法条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2025-03-28，施行日 2025-05-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633369b01721b
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区交通运输综合行政执法条例»

/- 原文
第五条　县级以上人民政府应当建立健全交通运输综合行政执法体制，完善执法监督和执法保障机制，统筹协调解决行政执法工作中的重大问题，并将交通运输综合行政执法经费列入本级财政预算。
-/

/- 第五条财政预算职责。县级以上人民政府应将交通运输综合行政执法经费列入本级财政预算。 -/
def budgetDutyMet (atLeastCounty includedInOwnBudget : Bool) : Bool :=
  !atLeastCounty || includedInOwnBudget

theorem omittedBudgetViolatesDuty :
    budgetDutyMet true false = false := rfl

example : budgetDutyMet true true = true := rfl
example : budgetDutyMet false false = true := rfl

/- 原文
第十条　自治区人民政府交通运输主管部门应当编制全区交通运输综合行政执法事项目录，明确执法事项、实施主体、实施依据、责任层级等内容，及时向社会公布。
设区的市、县（市、区）人民政府交通运输主管部门可以结合本地实际补充编制本级交通运输综合行政执法事项目录，及时向社会公布，并报自治区人民政府交通运输主管部门备案。
交通运输综合行政执法事项目录应当根据编制依据的变化及时进行动态调整，并向社会公布。
-/

/- 第十条第二款。设区的市和县级交通运输主管部门补充编制本级目录时，应及时公布并向自治区交通运输主管部门备案。 -/
def supplementDutiesMet (supplemented timelyPublished filedWithRegion : Bool) : Bool :=
  !supplemented || (timelyPublished && filedWithRegion)

theorem publicationAloneInsufficient :
    supplementDutiesMet true true false = false := rfl

example : supplementDutiesMet true true true = true := rfl
example : supplementDutiesMet true false true = false := rfl

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区交通运输综合行政执法条例»
