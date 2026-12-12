import Std

/- 《徐州市河湖管理条例》
徐州市人民代表大会常务委员会 · 索引公布日 2021-08-10，施行日 2021-10-01
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7630d2db23d1
-/

namespace LocalLaw.«江苏省».«徐州市».«徐州市河湖管理条例»

/- 原文
第二十七条　河道保护范围应当根据河道分级分类情况，以管理范围界线外五至十五米为界。
湖泊、水库保护范围以管理范围界线外不小于十米为界。
-/

/- 河湖保护范围的外延距离。河道保护范围依分级分类确定，外延距离为五至十五米；湖泊、水库为不小于十米。 -/
inductive WaterbodyKind where
  | river | lake | reservoir

def protectionDistance (kind : WaterbodyKind) (meters : Rat) : Bool :=
  match kind with
  | .river => decide (5 ≤ meters ∧ meters ≤ 15)
  | .lake | .reservoir => decide (10 ≤ meters)

theorem tenMetersMeetsProtectionDistance (kind : WaterbodyKind) :
    protectionDistance kind 10 = true := by
  cases kind <;> decide

example : protectionDistance .river 15 = true := by decide
example : protectionDistance .river 16 = false := by decide
example : protectionDistance .reservoir 9 = false := by decide

/- 原文
第四十二条　在河湖管理范围内，确需建设跨河湖、穿河湖、临河湖、穿堤坝的桥梁、码头、道路、渡口、管道、缆线、取水、排水、监测等工程设施的，其工程建设方案、工程位置和界限应当报水行政主管部门批准，但由流域管理机构管理的除外。
-/

/- 河湖管理范围内特定工程设施的报批。在管理范围内确需建设条文所列工程设施的，应将建设方案、位置和界限报水行政主管部门批准；由流域管理机构管理的除外。 -/
def requiresWaterAuthorityApproval
    (insideManagementArea necessary coveredType basinManaged : Bool) : Bool :=
  insideManagementArea && necessary && coveredType && !basinManaged

theorem basinAuthorityException (insideManagementArea necessary coveredType : Bool) :
    requiresWaterAuthorityApproval insideManagementArea necessary coveredType true = false := by
  simp [requiresWaterAuthorityApproval]

example : requiresWaterAuthorityApproval true true true false = true := by decide
example : requiresWaterAuthorityApproval false true true false = false := by decide

end LocalLaw.«江苏省».«徐州市».«徐州市河湖管理条例»
