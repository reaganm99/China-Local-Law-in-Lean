import Std

/- 《淄博市公共汽车客运管理条例》
淄博市人民代表大会常务委员会 · 索引公布日 2001-12-10
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3aa5122b5
-/

namespace LocalLaw.«山东省».«淄博市».«淄博市公共汽车客运管理条例»

/- 原文
第一条　为了加强公共汽车客运管理，维护营运秩序，提高服务质量，保障乘客和经营者的合法权益，根据本市实际，制定本条例。
-/

/- 立法目的。条例目的包括维护营运秩序、提高服务质量并保障乘客和经营者的合法权益。 -/
def busPurpose (order quality passengerRights operatorRights : Bool) : Bool := order && quality && passengerRights && operatorRights

theorem busPurpose_rule (order quality passengerRights operatorRights : Bool) :
    busPurpose order quality passengerRights operatorRights = (order && quality && passengerRights && operatorRights) := rfl

example : busPurpose true true true true = true := by decide
example : busPurpose true true false true = false := by decide

/- 原文
第二十四条　遇有抢险救灾或者其他特殊情况时，经营者和驾驶员应当服从交通行政主管部门或者公安交通管理部门统一调度用车。
-/

/- 特殊情形调度义务。遇抢险救灾或其他特殊情形，经营者或驾驶员服从两类主管机关之一的统一用车调度。 -/
def dispatchDuty (rescue special operator driver transportAgency trafficPolice : Bool) : Bool := (rescue || special) && (operator || driver) && (transportAgency || trafficPolice)

theorem dispatchDuty_rule (rescue special operator driver transportAgency trafficPolice : Bool) :
    dispatchDuty rescue special operator driver transportAgency trafficPolice = ((rescue || special) && (operator || driver) && (transportAgency || trafficPolice)) := rfl

example : dispatchDuty true false false true true false = true := by decide
example : dispatchDuty false false true true true true = false := by decide

end LocalLaw.«山东省».«淄博市».«淄博市公共汽车客运管理条例»
