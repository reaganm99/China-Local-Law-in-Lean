import Std

/- 《阜阳市生活垃圾管理条例》
阜阳市人民代表大会常务委员会 · 索引公布日 2026-08-03，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a085517bf33b38
-/

namespace LocalLaw.«安徽省».«阜阳市».«阜阳市生活垃圾管理条例»

/- 原文
第二十一条　生活垃圾分类管理实行责任人制度。责任人按照下列规定确定：
（一）实行物业管理的住宅小区，物业服务企业为责任人；未实行物业管理的住宅小区，所在地社区居民委员会为责任人；
（二）机场、车站、码头、旅游景点、公园等公共场所，经营管理者为责任人；
（三）商场、集贸市场、超市、饭店、展览展销等经营场所，经营管理者为责任人；
（四）机关、部队、企业事业单位、社会团体以及其他组织的办公或者生产经营场所，单位为责任人；
（五）建设工地的施工现场，施工单位为责任人；待建地块，业主为责任人；
（六）河湖水面及其管理范围，管理单位为责任人；
（七）城市道路、公路及其附属设施，管理单位为责任人；
（八）农村居住区，所在地村民委员会为责任人。
按照前款规定不能确定生活垃圾分类管理责任人的，所在地乡镇人民政府或者街道办事处为责任人。
-/

/- 住宅小区与兜底的分类管理责任人。实行物业管理的小区由物业服务企业负责，未实行物业管理的由所在地社区居民委员会负责。按第一款不能确定的，由所在地乡镇人民政府或者街道办事处负责 -/
inductive WasteManager where
  | propertyEnterprise | residentsCommittee | townshipOrSubdistrict
  deriving DecidableEq

def districtWasteManager (hasPropertyManagement : Bool) : WasteManager :=
  if hasPropertyManagement then .propertyEnterprise else .residentsCommittee

def wasteManagerWithFallback (primary : Option WasteManager) : WasteManager :=
  primary.getD .townshipOrSubdistrict

theorem residentialDistrictUsesPrimaryManager (hasPropertyManagement : Bool) :
    wasteManagerWithFallback (some (districtWasteManager hasPropertyManagement)) =
      districtWasteManager hasPropertyManagement := rfl

example : wasteManagerWithFallback (some (districtWasteManager true)) = .propertyEnterprise := rfl
example : wasteManagerWithFallback (some (districtWasteManager false)) = .residentsCommittee := rfl
example : wasteManagerWithFallback none = .townshipOrSubdistrict := rfl
example : wasteManagerWithFallback (some (districtWasteManager false)) ≠ .townshipOrSubdistrict := by decide

end LocalLaw.«安徽省».«阜阳市».«阜阳市生活垃圾管理条例»


/- 《阜阳市生活垃圾管理条例》
阜阳市人民代表大会常务委员会 · 索引公布日 2026-08-03，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a085517bf33b38
-/

namespace LocalLaw.«安徽省».«阜阳市».«阜阳市生活垃圾管理条例».Extra24

/- 原文
第二十四条　物业服务企业以及业主可就生活垃圾分类投放的要求以及不按要求投放的责任等内容进行约定。
-/

/- 物业服务企业与业主之间的生活垃圾分类投放约定。双方可以约定分类投放的要求，也可以约定不按要求投放的责任。这里检验本条所列主体和约定事项。 -/
inductive WasteAgreementTopic where
  | sortingRequirements
  | responsibilityForNoncompliance
  | other
  deriving DecidableEq

def wasteAgreementCovered (hasPropertyServiceEnterprise hasOwners : Bool)
    (topic : WasteAgreementTopic) : Bool :=
  hasPropertyServiceEnterprise && hasOwners && (topic != .other)

theorem ownersMayAgreeOnMisplacementResponsibility :
    wasteAgreementCovered true true .responsibilityForNoncompliance = true := by decide

example : wasteAgreementCovered true true .sortingRequirements = true := by decide
example : wasteAgreementCovered true false .responsibilityForNoncompliance = false := by decide

end LocalLaw.«安徽省».«阜阳市».«阜阳市生活垃圾管理条例».Extra24
