import Std

/- 《长春市街道办事处工作条例》
长春市人民代表大会常务委员会 · 索引公布日 2022-12-16，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff80818186024df301862577b86747b3
-/

namespace LocalLaw.«吉林省».«长春市».«长春市街道办事处工作条例»

/- 原文
第三条　街道办事处是县（市）区人民政府的派出机关，在辖区内开展公共服务、公共管理、公共安全等工作，依法履行综合管理、统筹协调、应急处置和行政执法等职责，反映居民的意见和要求。
-/

/- 街道办事处的机关属性、职责及居民意见反映。县（市）区人民政府设置派出机关；街道办事处在辖区内履职并反映居民意见和要求。 -/
inductive TownshipOfficeDuty where
  | publicService | publicManagement | publicSafety | comprehensiveManagement
  | coordination | emergencyResponse | administrativeEnforcement
  | reflectResidentsOpinions | reflectResidentsRequests
  deriving DecidableEq

def article3OfficeParent (level : String) : Bool :=
  ["县人民政府", "县级市人民政府", "区人民政府"].contains level

def article3PerformsDuty (withinJurisdiction : Bool) (_ : TownshipOfficeDuty) : Bool :=
  withinJurisdiction

theorem article3_reflectResidentsWithinJurisdiction :
    article3PerformsDuty true .reflectResidentsOpinions = true := rfl

example : article3OfficeParent "区人民政府" = true := by decide
example : article3OfficeParent "省人民政府" = false := by decide
example : article3PerformsDuty false .reflectResidentsRequests = false := rfl

/- 原文
第二十四条　街道办事处应当配合有关部门在辖区开展社会治安、市场监管、卫生健康、安全生产、市政建设、市容环境、园林绿化、生态环境、公共交通、人民防空、文化市场、森林防火、抢险救灾、耕地保护、物业、水务、燃气、供热、应急、消防等服务管理工作。
-/

/- 辖区内市政建设等一般服务管理事项的配合职责。街道办事处应配合有关部门开展辖区内市政建设、市容环境、园林绿化、公共交通等服务管理工作。 -/
def article24Cooperation (withinJurisdiction : Bool) (field : String) : Bool :=
  withinJurisdiction &&
    ["市场监管", "市政建设", "市容环境", "园林绿化", "生态环境",
     "公共交通", "文化市场", "耕地保护", "物业", "水务", "供热"].contains field

theorem article24_municipalConstructionWithinJurisdiction :
    article24Cooperation true "市政建设" = true := by decide

example : article24Cooperation true "公共交通" = true := by decide
example : article24Cooperation false "市政建设" = false := by decide

end LocalLaw.«吉林省».«长春市».«长春市街道办事处工作条例»
