import Std

/- 《淄博市房地产开发经营管理条例》
淄博市人民代表大会常务委员会 · 索引公布日 2023-12-06，施行日 2024-03-01
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafbcefc731c2
-/

namespace LocalLaw.«山东省».«淄博市».«淄博市房地产开发经营管理条例»

/- 原文
第四十九条　本条例相关用语含义如下：
（一）基础设施包括：开发项目区划红线内道路、景观绿化、雨污水管线、路灯、环卫、公共健身设施、雨水收集、非机动车停车棚、机动车停车场（库）、充电桩、智能化监控、安防、消防等设施设备；封闭运行的太阳能热水、管道直饮水系统、地源热泵等设施设备；供水、供电、供气、供暖、通信、有线电视等专业经营设施设备以及相关管线和计量装置。
（二）公共服务配套设施包括：开发项目内教育、卫生健康、养老服务、文化体育、邮政、社区服务、商业服务、物业管理与服务等房屋建筑。
-/

/- 设施分类。基础设施条目按红线内设施、封闭运行系统和专业经营设施分类；公共服务配套涵盖项目内条文所列用途的房屋建筑。 -/
inductive FacilityGroup where
  | redLineInfrastructure | closedUtilitySystem | specializedUtility | publicServiceBuilding | other
inductive DevelopmentFacilityClass where
  | infrastructure | publicServiceSupport | outsideScope
  deriving DecidableEq
def classifyDevelopmentFacility (group : FacilityGroup) (insideProjectOrRedLine : Bool) :
    DevelopmentFacilityClass :=
  match group with
  | .closedUtilitySystem | .specializedUtility => .infrastructure
  | .redLineInfrastructure => if insideProjectOrRedLine then .infrastructure else .outsideScope
  | .publicServiceBuilding => if insideProjectOrRedLine then .publicServiceSupport else .outsideScope
  | .other => .outsideScope
theorem supportBuildingClassificationIff (insideProject : Bool) :
    classifyDevelopmentFacility .publicServiceBuilding insideProject = .publicServiceSupport ↔
    insideProject = true := by
  cases insideProject <;> decide
example : classifyDevelopmentFacility .specializedUtility true = .infrastructure := by decide
example : classifyDevelopmentFacility .publicServiceBuilding false ≠ .publicServiceSupport := by decide

end LocalLaw.«山东省».«淄博市».«淄博市房地产开发经营管理条例»
