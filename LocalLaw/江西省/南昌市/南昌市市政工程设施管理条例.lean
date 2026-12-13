import Std

/- 《南昌市市政工程设施管理条例》
南昌市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161287591d53377
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287591d53377
-/

namespace LocalLaw.«江西省».«南昌市».«南昌市市政工程设施管理条例»

/- 原文
第三条　本条例所称市政工程设施是指：
（一）城市道路：车行道、人行道、路肩、路坡、广场、公共停车场、规划道路用地以及路名牌等附属设施；
（二）城市桥涵：跨河桥、涵洞、立交桥、人行天桥、人行地下通道等及其附属设施；
（三）城市排水设施：雨水管渠、污水管渠、排水（涝）泵站、污水处理工程等及其附属设施；
（四）城市照明设施：城市道路、桥涵、街巷、住宅小区、不收费的公共绿地等处的照明设施及其附属设备。
-/

/- 市政工程设施的列举分类。将条文点名的设施按附属关系或照明地点归入四类 -/
inductive MunicipalAsset where
  | carriageway | sidewalk | shoulder | roadSlope | square | publicParking
  | plannedRoadLand | roadNameSign | otherRoadAttachment
  | riverBridge | culvert | interchange | pedestrianBridge | pedestrianUnderpass
  | bridgeAttachment | stormwaterChannel | sewerChannel | drainagePumpStation
  | sewageTreatmentWorks | drainageAttachment
  | roadLighting | bridgeLighting | alleyLighting | residentialLighting
  | freePublicGreenLighting | lightingEquipment

inductive FacilityClass where
  | road | bridgeAndCulvert | drainage | lighting
  deriving DecidableEq

def classifyMunicipalAsset : MunicipalAsset → FacilityClass
  | .carriageway | .sidewalk | .shoulder | .roadSlope | .square | .publicParking
    | .plannedRoadLand | .roadNameSign | .otherRoadAttachment => .road
  | .riverBridge | .culvert | .interchange | .pedestrianBridge | .pedestrianUnderpass
    | .bridgeAttachment => .bridgeAndCulvert
  | .stormwaterChannel | .sewerChannel | .drainagePumpStation
    | .sewageTreatmentWorks | .drainageAttachment => .drainage
  | .roadLighting | .bridgeLighting | .alleyLighting | .residentialLighting
    | .freePublicGreenLighting | .lightingEquipment => .lighting

theorem listedFacilityClasses :
    classifyMunicipalAsset .freePublicGreenLighting = .lighting ∧
    classifyMunicipalAsset .publicParking = .road := by
  exact ⟨rfl, rfl⟩

example : classifyMunicipalAsset .pedestrianUnderpass = .bridgeAndCulvert := rfl
example : classifyMunicipalAsset .stormwaterChannel ≠ .road := by decide

end LocalLaw.«江西省».«南昌市».«南昌市市政工程设施管理条例»
