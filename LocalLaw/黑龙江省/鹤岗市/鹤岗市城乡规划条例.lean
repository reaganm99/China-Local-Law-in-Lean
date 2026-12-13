import Std

/- 《鹤岗市城乡规划条例》
鹤岗市人民代表大会常务委员会 · 索引公布日 2018-06-28，施行日 2018-06-28
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164ac4a60c60487
-/

namespace LocalLaw.«黑龙江省».«鹤岗市».«鹤岗市城乡规划条例»

/- 原文
第四十一条　下列建设工程应当按照有关法律、法规、城市容貌标准以及城乡建设、市容环卫、交通运输、公安交警等有关部门的要求进行建设，免予申请核发建设工程规划许可证：
（一）候车亭、电话亭、岗亭、公共自行车站点；
（二）市、县人民政府确定的主要街道两侧和重要区块的建筑物以外的建筑外立面装修装饰，建筑外墙空调架、防盗窗、太阳能设备等设施以及建筑室内装修装饰；
（三）经城乡规划主管部门依法批准的公园或者住宅小区内部的景观水池、园林小品等构筑物；
（四）充电桩、环网柜以及用于安装灯光、旗杆、音像等设施的基座；
（五）交通信号灯、护栏等道路交通管理设施以及各类标志、标线、界桩、监测和监控设施；
（六）不改变道路线形、断面的道路维修；
（七）雨水口连接管、入户管等零星管线，不改变管位轴线、管径的地下管线局部更新以及建设工程用地范围内的管线；
（八）法律、法规、规章规定的其他免予申请核发建设工程规划许可证的建设工程。
-/

/- 第六项道路维修。道路维修未改变道路线形和断面时，适用本项建设工程规划许可证申请豁免 -/
def roadRepairPermitExemption (roadRepair changesAlignment changesSection : Bool) : Bool :=
  roadRepair && !changesAlignment && !changesSection

theorem roadRepairExceptionFailsIfChanged (roadRepair changesAlignment changesSection : Bool)
    (changed : changesAlignment = true ∨ changesSection = true) :
    roadRepairPermitExemption roadRepair changesAlignment changesSection = false := by
  rcases changed with h | h <;> simp [roadRepairPermitExemption, h]

example : roadRepairPermitExemption true false false = true := by decide
example : roadRepairPermitExemption true false true = false := by decide

/- 原文
第五十七条　任何单位和个人有权就建设活动是否符合规划的要求向城乡规划主管部门查询，有权就涉嫌违法的建设活动向城乡规划主管部门或者其他有关部门举报。
-/

/- 查询权与举报权。单位和个人可向城乡规划主管部门查询建设活动是否符合规划，并可就涉嫌违法的建设活动向该部门或其他有关部门举报 -/
inductive PlanningRequest where
  | inquiry
  | report

def planningRequestCovered (request : PlanningRequest)
    (toPlanningAuthority toOtherRelevantAuthority suspectedViolation : Bool) : Bool :=
  match request with
  | .inquiry => toPlanningAuthority
  | .report => suspectedViolation && (toPlanningAuthority || toOtherRelevantAuthority)

theorem planningInquiryNeedsNoSuspectedViolation (otherRelevant suspectedViolation : Bool) :
    planningRequestCovered .inquiry true otherRelevant suspectedViolation = true := rfl

example : planningRequestCovered .report false true true = true := by decide
example : planningRequestCovered .report true false false = false := by decide

end LocalLaw.«黑龙江省».«鹤岗市».«鹤岗市城乡规划条例»
