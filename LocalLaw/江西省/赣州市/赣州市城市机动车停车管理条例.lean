import Std

/- 《赣州市城市机动车停车管理条例》
赣州市人民代表大会常务委员会 · 索引公布日 2024-10-12，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f12760192e16bd4024271
-/

namespace LocalLaw.«江西省».«赣州市».«赣州市城市机动车停车管理条例»

/- 原文
第二条　本市实行城市化管理区域内的机动车停车场规划、建设、管理和停车行为管理等活动，适用本条例。
公共交通车辆、危险化学品运输车辆等专业运输机动车以及二轮机动车停车场规划、建设、管理和停车行为管理等活动，按照国家和省、市有关规定执行。
-/

/- 通常停车管理的地域和车辆范围。通常机动车停车管理活动在本市实行城市化管理区域内适用条例；第二款车辆依有关规定执行。 -/
def ordinaryParkingScope (localUrbanManagement coveredParkingActivity specialVehicle : Bool) : Bool :=
  localUrbanManagement && coveredParkingActivity && !specialVehicle

theorem ordinaryParkingScopeRequiresLocalUrbanManagement (coveredParkingActivity specialVehicle : Bool) : ordinaryParkingScope false coveredParkingActivity specialVehicle = false := rfl

example : ordinaryParkingScope true true false = true := rfl
example : ordinaryParkingScope true true true = false := rfl

/- 原文
第六条　市、县（市、区）人民政府城市管理部门应当会同公安机关交通管理、市场监督管理、自然资源、消防救援等部门和单位，建立和完善信息共享、联合执法、案件移送等执法联动机制。
-/

/- 部门执法联动。城市管理部门会同相关部门建立和完善联动机制，其内容包括信息共享、联合执法和案件移送。 -/
def enforcementCoordination (informationSharing jointEnforcement caseReferral : Bool) : Bool :=
  informationSharing && jointEnforcement && caseReferral

theorem enforcementCoordinationRequiresInformationSharing (jointEnforcement caseReferral : Bool) : enforcementCoordination false jointEnforcement caseReferral = false := rfl

example : enforcementCoordination true true true = true := rfl
example : enforcementCoordination true false true = false := rfl

/- 原文
第九条　市、县（市、区）人民政府可以在待建土地、空闲厂区、边角空地等闲置场所，依法组织协调临时设置停车场，停车场的设置应当符合相关建设标准和设计规范要求。
居住区配建的停车泊位不能满足业主停车需求的，在符合相关法律、法规的规定且不影响道路通行、消防安全的前提下，经业主大会依法决定，在城市管理部门的指导下，可以利用建筑退让红线公共服务区域设置临时停车场。城市管理部门应当会同公安机关交通管理、自然资源、物业管理、消防救援等部门和单位，进行现场勘查指导。
-/

/- 闲置场所临时停车场。市、县级政府可依法协调在闲置场所设置临时停车场，设置须符合建设标准和设计规范。 -/
def idleSiteTemporaryParking (idleSite lawfulCoordination buildingStandards designSpecifications : Bool) : Bool :=
  idleSite && lawfulCoordination && buildingStandards && designSpecifications

theorem idleSiteTemporaryParkingRequiresIdleSite (lawfulCoordination buildingStandards designSpecifications : Bool) : idleSiteTemporaryParking false lawfulCoordination buildingStandards designSpecifications = false := rfl

example : idleSiteTemporaryParking true true true true = true := rfl
example : idleSiteTemporaryParking true true true false = false := rfl

/- 原文
第十条　道路临时停车泊位的设置应当与区域停车场供求状况、车辆通行条件和道路承载能力相适应，不得影响车辆、行人通行和其他市政设施正常使用。
居住区、医院、学校、服务窗口单位以及背街小巷等机动车停车供需矛盾突出的区域，由城市管理部门会同公安机关交通管理部门根据周边公共停车场的设置情况以及道路通行条件，合理设置道路临时停车泊位，或者设置夜间道路临时停车场所，明示停车时段、停车区域。
-/

/- 设置道路临时泊位的通行约束。道路临时泊位不得影响车辆、行人通行或其他市政设施正常使用。 -/
def roadParkingAccess (vehiclesUnaffected pedestriansUnaffected municipalUseUnaffected : Bool) : Bool :=
  vehiclesUnaffected && pedestriansUnaffected && municipalUseUnaffected

theorem roadParkingAccessRequiresVehiclesUnaffected (pedestriansUnaffected municipalUseUnaffected : Bool) : roadParkingAccess false pedestriansUnaffected municipalUseUnaffected = false := rfl

example : roadParkingAccess true true true = true := rfl
example : roadParkingAccess true false true = false := rfl

end LocalLaw.«江西省».«赣州市».«赣州市城市机动车停车管理条例»
