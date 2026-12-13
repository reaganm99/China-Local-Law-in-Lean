import Std

/- 《平顶山市建设工地扬尘污染防治条例》
平顶山市人民代表大会常务委员会 · 索引公布日 2026-08-13，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b89881f465e
-/

namespace LocalLaw.«河南省».«平顶山市».«平顶山市建设工地扬尘污染防治条例»

/- 原文
第十七条　实行城市化管理区域内的建设工地禁止现场搅拌混凝土和配制砂浆。
实行城市化管理区域的具体范围，由市、县（市）、石龙区人民政府划定。
-/

/- 城市化管理区域的施工现场及划定机关。城市化管理区域内禁止现场搅拌混凝土或者配制砂浆，具体范围由市、县（市）、石龙区人民政府划定。 -/
inductive DelimitingGovernment where
  | municipality
  | countyOrCountyLevelCity
  | shilongDistrict
  | other

def mayDelimitUrbanManagementArea (government : DelimitingGovernment) : Bool :=
  match government with
  | .municipality | .countyOrCountyLevelCity | .shilongDistrict => true
  | .other => false

def onsiteWorkProhibited (urbanManagement mixesConcrete preparesMortar : Bool) : Bool :=
  urbanManagement && (mixesConcrete || preparesMortar)

theorem eitherOperationTriggersProhibition :
    onsiteWorkProhibited true true false = true ∧
    onsiteWorkProhibited true false true = true := by decide

example : onsiteWorkProhibited true true true = true := by decide
example : onsiteWorkProhibited false true true = false := by decide
example : mayDelimitUrbanManagementArea .shilongDistrict = true := by decide
example : mayDelimitUrbanManagementArea .other = false := by decide

end LocalLaw.«河南省».«平顶山市».«平顶山市建设工地扬尘污染防治条例»
