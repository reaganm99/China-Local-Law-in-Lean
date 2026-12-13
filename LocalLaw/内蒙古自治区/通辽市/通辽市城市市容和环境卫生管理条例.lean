import Std

/- 《通辽市城市市容和环境卫生管理条例》
通辽市人民代表大会常务委员会 · 索引公布日 2025-08-07，施行日 2025-08-07
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbcc5c4944d3
-/

namespace LocalLaw.«内蒙古自治区».«通辽市».«通辽市城市市容和环境卫生管理条例»

/- 原文
第四十三条　运输建筑垃圾的车辆应当安装和使用行驶记录仪、装卸记录仪，有密闭运输机械装置或者密闭苫盖装置，在指定的地点装载和消纳建筑垃圾，并按照规定的路线、时间行驶。
建筑施工企业运输建筑垃圾应当使用符合本条第一款规定条件的专用运输车辆。
-/

/- 车辆运输建筑垃圾。车辆应安装并使用两种记录仪，配备任一种密闭装置，在指定地点装载和消纳，并遵守路线和时间；建筑施工企业还应使用专用运输车辆 -/
structure WasteTransport where
  usesInstalledTravelRecorder : Bool
  usesInstalledLoadingRecorder : Bool
  hasSealedMechanism : Bool
  hasSealedCover : Bool
  loadsAtDesignatedSite : Bool
  disposesAtDesignatedSite : Bool
  followsRoute : Bool
  followsTime : Bool

def wasteVehicleMeetsRequirements (trip : WasteTransport) : Bool :=
  trip.usesInstalledTravelRecorder && trip.usesInstalledLoadingRecorder &&
    (trip.hasSealedMechanism || trip.hasSealedCover) &&
    trip.loadsAtDesignatedSite && trip.disposesAtDesignatedSite &&
    trip.followsRoute && trip.followsTime

def constructionEnterpriseMeetsTransportRule (trip : WasteTransport) (dedicated : Bool) : Bool :=
  dedicated && wasteVehicleMeetsRequirements trip

theorem constructionEnterpriseNeedsDedicatedVehicle (trip : WasteTransport) :
    constructionEnterpriseMeetsTransportRule trip false = false := by rfl

example : constructionEnterpriseMeetsTransportRule
    ⟨true, true, false, true, true, true, true, true⟩ true = true := by decide
example : constructionEnterpriseMeetsTransportRule
    ⟨true, true, false, false, true, true, true, true⟩ true = false := by decide
example : constructionEnterpriseMeetsTransportRule
    ⟨true, true, true, false, true, true, true, true⟩ false = false := by decide

end LocalLaw.«内蒙古自治区».«通辽市».«通辽市城市市容和环境卫生管理条例»
