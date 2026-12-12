import Std

/- 《苏州市公共汽车客运管理条例》
苏州市人民代表大会常务委员会 · 索引公布日 2023-10-09，施行日 2023-12-01
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f020bb10f6b
-/

namespace LocalLaw.«江苏省».«苏州市».«苏州市公共汽车客运管理条例»

/- 原文
第九条　市、县级市（区）交通运输主管部门会同自然资源和规划、住房和城乡建设、公安、城市管理等部门组织编制公共交通规划，报本级人民政府批准后组织实施。
县级市（区）公共交通规划应当报市交通运输主管部门备案。
公共汽车客运规划是公共交通规划的重要组成部分，包含公共汽车线网规划、客运服务设施规划、车辆发展规划和公交专用道规划等内容。
-/

/- 公共交通规划的批准和备案。公共交通规划须经本级政府批准后组织实施，县级市或区的规划还须向市交通运输主管部门备案。 -/
def transitPlanChecks (countyOrDistrict approved filedWithCity : Bool) : Bool :=
  approved && (!countyOrDistrict || filedWithCity)

theorem countyPlanChecksRequireApprovalAndFiling (approved filedWithCity : Bool) :
    transitPlanChecks true approved filedWithCity = (approved && filedWithCity) := by
  rfl

example : transitPlanChecks true true true = true := by decide
example : transitPlanChecks true true false = false := by decide
example : transitPlanChecks false false true = false := by decide

/- 原文
第十二条　新建、改建、扩建城市道路等市政设施以及规模居住区、交通枢纽、商业中心、学校、医院、大型公共活动场所等建设项目，应当按照国家、省有关规定和公共交通规划以及配套建设规范配建公共汽车客运服务设施，并由自然资源和规划部门在规划条件中明确。
公共汽车客运服务设施配套建设规范由市交通运输主管部门会同自然资源和规划等部门制定。
-/

/- 公共汽车客运服务设施配建及规划条件。属于条文所列类别的新建、改建或扩建项目，须按规定配建设施，并在规划条件中明确。 -/
def transitFacilityChecks (coveredProject buildChangeOrExpansion
    providedAccordingToRules statedInPlanningConditions : Bool) : Bool :=
  !(coveredProject && buildChangeOrExpansion) ||
    (providedAccordingToRules && statedInPlanningConditions)

theorem coveredProjectChecksRequireBoth (provided stated : Bool) :
    transitFacilityChecks true true provided stated = (provided && stated) := by
  rfl

example : transitFacilityChecks true true true true = true := by decide
example : transitFacilityChecks true true true false = false := by decide
example : transitFacilityChecks true false false false = true := by decide

end LocalLaw.«江苏省».«苏州市».«苏州市公共汽车客运管理条例»
