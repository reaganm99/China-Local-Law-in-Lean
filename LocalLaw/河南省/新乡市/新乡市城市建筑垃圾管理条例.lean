import Std

/- 《新乡市城市建筑垃圾管理条例》
新乡市人民代表大会常务委员会 · 索引公布日 2026-08-13，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f4e586046b4
-/

namespace LocalLaw.«河南省».«新乡市».«新乡市城市建筑垃圾管理条例»

/- 原文
第五条　市人民政府城市管理主管部门应当会同公安、自然资源和规划、生态环境、住房城乡建设、交通运输、政务大数据等部门，建立全市互联共享的建筑垃圾管理综合信息平台，对下列信息实行动态管理，并向社会公开，推进建筑垃圾全过程监控和信息化追溯：
（一）建筑垃圾产生与需求信息；
（二）建筑垃圾处置核准、处理方案备案信息；
（三）建筑垃圾运输单位名录及运输车辆信息；
（四）建筑垃圾处置场所、综合利用场所和中转场所信息；
（五）相关行政执法信息；
（六）其他应当公开的信息。
-/

/- 建筑垃圾管理综合信息平台。对六类信息同时实施动态管理和社会公开，由市城市管理主管部门会同相关部门建立互联共享平台。 -/
inductive WasteInformation where
  | generationAndDemand
  | approvalAndPlanFiling
  | carriersAndVehicles
  | disposalUtilizationAndTransferSites
  | administrativeEnforcement
  | other (publicationRequired : Bool)

def requiresWasteDisclosure : WasteInformation → Bool
  | .other required => required
  | _ => true

def wastePlatformRecordComplies (info : WasteInformation)
    (dynamicallyManaged publicAccess : Bool) : Bool :=
  !requiresWasteDisclosure info || (dynamicallyManaged && publicAccess)

def requiredPlatformEstablished (cityManagementLed jointlyEstablished
    citywideInterconnected shared : Bool) : Bool :=
  cityManagementLed && jointlyEstablished && citywideInterconnected && shared

theorem unpublishedRequiredInformation (info : WasteInformation)
    (h : requiresWasteDisclosure info = true) :
    wastePlatformRecordComplies info true false = false := by
  simp [wastePlatformRecordComplies, h]

example : wastePlatformRecordComplies .carriersAndVehicles true true = true := by decide
example : wastePlatformRecordComplies .approvalAndPlanFiling false true = false := by decide
example : requiredPlatformEstablished true true false true = false := by decide

end LocalLaw.«河南省».«新乡市».«新乡市城市建筑垃圾管理条例»
