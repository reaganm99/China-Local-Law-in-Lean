import Std

/- 《贵阳综合保税区管理条例》
贵阳市人民代表大会常务委员会 · 索引公布日 2021-06-07，施行日 2021-06-07
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3c7a7769b
-/

namespace LocalLaw.«贵州省».«贵阳市».«贵阳综合保税区管理条例»

/- 原文
第二十条　综保区应当设置符合海关监管、检验检疫要求的基础设施和配套设备，采用现代信息技术手段，支持海关、检验检疫机构按照经批准的创新制度、操作规程或者作业模式优化监管措施，提供通关便利。
-/

/- 行政合规。综保区设置符合监管检疫的设施及配套，并支持按获批规程便利通关。 -/
def bondedZoneSupport20 (bondedZone customsAndQuarantineInfrastructure approvedProcess supportsClearance : Bool) : Bool := bondedZone && customsAndQuarantineInfrastructure && approvedProcess && supportsClearance
theorem bondedZoneSupport20Positive : bondedZoneSupport20 true true true true = true := rfl
example : bondedZoneSupport20 true true true true = true := rfl
example : bondedZoneSupport20 true true false true = false := rfl

/- 原文
第二十一条　进出综保区的交通运输工具和人员，凭专用通行证件在指定通道通行，并且接受海关监管和检查。
-/

/- 全文。综保区进出人员车辆凭证从指定通道通行并接受海关监管检查。 -/
def bondedZonePass21 (vehicle person entersOrLeavesZone specialCredential designatedPassage customsInspection : Bool) : Bool := (vehicle || person) && entersOrLeavesZone && specialCredential && designatedPassage && customsInspection
theorem bondedZonePass21Positive : bondedZonePass21 false true true true true true = true := rfl
example : bondedZonePass21 false true true true true true = true := rfl
example : bondedZonePass21 false true true false true true = false := rfl

end LocalLaw.«贵州省».«贵阳市».«贵阳综合保税区管理条例»
