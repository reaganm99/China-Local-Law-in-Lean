import Std

/- 《台州市母婴设施建设管理规定》
台州市人民代表大会常务委员会 · 索引公布日 2025-12-11，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9207dac04bb9
-/

namespace LocalLaw.«浙江省».«台州市».«台州市母婴设施建设管理规定»

/- 原文
第六条　下列公共场所建筑面积或者人流量达到省有关规定标准的，公共场所管理单位应当建设母婴室：
（一）机场、火车站、客运码头、汽车客运站、高速公路服务区、城市轨道交通枢纽站等交通运输场所；
（二）图书馆、博物馆、文化馆、美术馆、展览馆、影剧院、体育场馆等文化体育场所；
（三）政务服务中心、乡镇（街道）便民服务中心、社区服务（邻里）中心等提供公共服务的办事场所；
（四）游乐场所、旅游景区、公园等旅游休闲场所；
（五）商场、商业综合体等购物消费场所；
（六）其他应当建设母婴室的公共场所。
助产医疗机构、设有儿科或者儿童保健门诊的医疗卫生机构应当建设母婴室。
既有的公共场所，按照规定应当建设母婴室而未建设的，公共场所管理单位应当进行补建，确实无法设置固定母婴室的，可以设置移动母婴室。
鼓励本条第一款、第二款规定之外的公共场所建设母婴室。
第三卫生间应当配置多功能台等婴幼儿护理设施，鼓励未设置第三卫生间的环卫公共厕所配置母婴设施。
-/

/- 第六条第一款、第三款。列举范围内的公共场所达到省定面积或人流量标准即须建设，既有场所应建未建而确实无法设置固定母婴室时可设置移动母婴室 -/
def mustBuildListedNursingRoom (listed areaMeetsStandard trafficMeetsStandard : Bool) : Bool :=
  listed && (areaMeetsStandard || trafficMeetsStandard)

def mayUseMobileNursingRoom (mustBuild existing alreadyBuilt cannotInstallFixed : Bool) : Bool :=
  mustBuild && existing && !alreadyBuilt && cannotInstallFixed

theorem trafficThresholdAllowsMobileFallback (areaMeetsStandard : Bool) :
    mayUseMobileNursingRoom (mustBuildListedNursingRoom true areaMeetsStandard true)
      true false true = true := by
  cases areaMeetsStandard <;> decide

example : mayUseMobileNursingRoom (mustBuildListedNursingRoom true true false)
    true false true = true := by decide
example : mayUseMobileNursingRoom (mustBuildListedNursingRoom true false true)
    true false false = false := by decide

/- 原文
第七条　新建本规定第六条第一款、第二款规定的公共场所，自然资源和规划部门应当在规划条件和相关文件中明确母婴室的建设要求，审查建设工程设计方案时，应当征求卫生健康等相关部门意见。
-/

/- 新建项目的规划条件及方案审查。新建第六条第一、二款规定场所的，规划条件及相关文件须写明母婴室建设要求，审查设计方案时还须征求卫生健康等相关部门意见 -/
def nursingRoomPlanningDuties (newConstruction coveredByArticleSix reviewingDesign : Bool) :
    Bool × Bool :=
  let mustSpecifyRequirements := newConstruction && coveredByArticleSix
  (mustSpecifyRequirements, mustSpecifyRequirements && reviewingDesign)

theorem coveredNewSiteReviewRequiresBothSteps (newConstruction coveredByArticleSix : Bool)
    (applies : (newConstruction && coveredByArticleSix) = true) :
    nursingRoomPlanningDuties newConstruction coveredByArticleSix true = (true, true) := by
  simp [nursingRoomPlanningDuties, applies]

example : nursingRoomPlanningDuties true true false = (true, false) := by decide
example : nursingRoomPlanningDuties false true true = (false, false) := by decide

end LocalLaw.«浙江省».«台州市».«台州市母婴设施建设管理规定»
