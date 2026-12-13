import Std

/- 《湘潭市住宅小区电动车充电和停放安全管理若干规定》
湘潭市人民代表大会常务委员会 · 索引公布日 2024-10-25，施行日 2024-12-01
https://flk.npc.gov.cn/detail?id=ff808181927f1276019324d605ee3b8c
-/

namespace LocalLaw.«湖南省».«湘潭市».«湘潭市住宅小区电动车充电和停放安全管理若干规定»

/- 原文
第六条　未依法履行电动车充电和停放安全管理责任的单位，有下列情形之一的，市、县（市、区）人民政府根据情节轻重，可以采用通报、督办等形式督促其限期整改。
（一）电动车充电和停放安全管理工作相关措施未落实到位的；
（二）本地区本系统在一年内连续发生电动车充电和停放安全事故的；
（三）对群众反映强烈的电动车充电和停放安全问题，没有采取有效措施的；
（四）无正当理由拒不接受监督检查的；
（五）其他需要督促整改的情形。
-/

/- 安全管理整改行政程序。未依法履责且出现所列情形之一，市、县级人民政府可依情节督促限期整改 -/
def mayUrgeRectification (cityOrCountyGovernment failedDuty measuresIncomplete
    repeatedIncidentsWithinYear strongPublicConcern noEffectiveMeasures
    refusedInspection legitimateReason otherGround : Bool) : Bool :=
  cityOrCountyGovernment && failedDuty &&
    (measuresIncomplete || repeatedIncidentsWithinYear ||
      (strongPublicConcern && noEffectiveMeasures) ||
      (refusedInspection && !legitimateReason) || otherGround)

theorem unjustifiedRefusalSupportsRectification :
    mayUrgeRectification true true false false false false true false false = true := rfl

example : mayUrgeRectification true true true false false false false false false = true := by decide
example : mayUrgeRectification true true false false false false true true false = false := by decide

/- 原文
第八条　本规定所称电动车，包括电动自行车、电动摩托车、电动三轮车。
本规定自2024年12月1日起施行。
-/

/- 施行日。列举电动自行车、电动摩托车、电动三轮车，自2024年12月1日起施行。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
inductive VehicleKind where
  | electricBicycle | electricMotorcycle | electricTricycle | other

def enumeratedElectricVehicle (kind : VehicleKind) : Bool :=
  match kind with
  | .other => false
  | _ => true

def fromCommencement (calendarDate : Nat) : Bool :=
  decide (20241201 ≤ calendarDate)

theorem commencementBoundary :
    fromCommencement 20241201 = true ∧ fromCommencement 20241130 = false := by decide

example : enumeratedElectricVehicle .electricTricycle = true := by decide
example : enumeratedElectricVehicle .other = false := by decide
example : fromCommencement 20241201 = true := by decide
example : fromCommencement 20241130 = false := by decide

end LocalLaw.«湖南省».«湘潭市».«湘潭市住宅小区电动车充电和停放安全管理若干规定»
