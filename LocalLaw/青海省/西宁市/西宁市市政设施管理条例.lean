import Std

/- 《西宁市市政设施管理条例》
西宁市人民代表大会常务委员会 · 索引公布日 2025-10-01，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f10959292252
-/

namespace LocalLaw.«青海省».«西宁市».«西宁市市政设施管理条例»

/- 原文
第三条　本条例所称市政设施，包括：
（一）城市道路：机动车道、非机动车道、人行道（含缘石坡道、盲道等无障碍设施）、道路分隔带等及其附属设施；
（二）城市桥涵：桥梁（含立交桥、跨河桥、高架桥、人行天桥、地下通道等）、隧道、涵洞等及其附属设施；
（三）城市排水设施：雨水管道、污水管道、中水管道、排水泵站、检查井具、污水处理设施等及其附属设施（含依附于城市道路建设的截流管、溢流管、溢流口等设施）；
（四）城市道路照明设施：城市道路、桥涵等处的照明器具和配电、监控、节能系统等及其附属设施。
-/

/- 市政设施类别。市政设施包括所列道路、桥涵、城市排水、道路照明及其附属设施。 -/
inductive FacilityClass where
  | road | bridgeOrCulvert | drainage | roadLighting | other
def isMunicipalFacility (facility : FacilityClass) (mainOrAccessory : Bool) : Bool :=
  mainOrAccessory && (match facility with
    | .other => false
    | _ => true)
theorem drainageAccessoriesCovered : isMunicipalFacility .drainage true = true := by decide
example : isMunicipalFacility .roadLighting true = true := by decide
example : isMunicipalFacility .other true = false := by decide

/- 原文
第三十七条　禁止实施下列危及城市排水设施安全的行为：
（一）损毁、盗窃城市排水设施；
（二）穿凿、堵塞城市排水设施；
（三）向城市排水设施排放、倾倒剧毒、易燃易爆、腐蚀性废液和废渣；
（四）向城市排水设施倾倒垃圾、渣土、施工泥浆、油脂、污泥等废弃物、易堵塞物；
（五）向城市排水设施排放有害气体和烹饪油烟；
（六）擅自拆卸、移动、接入城市排水设施；
（七）建设占压城市排水设施的建筑物、构筑物或者其他设施；
（八）其他危害城市排水设施的行为。
-/

/- 第六项擅自拆卸、移动或接入城市排水设施。城市排水设施的拆卸、移动、接入未经许可时落入第六项禁止。 -/
inductive DrainageChange where
  | dismantle | move | connect | other
def prohibitedAsUnauthorizedChange
    (urbanDrainage authorized : Bool) (change : DrainageChange) : Bool :=
  urbanDrainage && !authorized && (match change with
    | .dismantle | .move | .connect => true
    | .other => false)
theorem unauthorizedConnectionProhibited :
    prohibitedAsUnauthorizedChange true false .connect = true := by decide
example : prohibitedAsUnauthorizedChange true false .move = true := by decide
example : prohibitedAsUnauthorizedChange true true .move = false := by decide

end LocalLaw.«青海省».«西宁市».«西宁市市政设施管理条例»
