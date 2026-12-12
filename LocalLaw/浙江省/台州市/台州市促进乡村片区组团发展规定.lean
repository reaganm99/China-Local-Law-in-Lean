import Std

/- 《台州市促进乡村片区组团发展规定》
台州市人民代表大会常务委员会 · 索引公布日 2025-04-09，施行日 2025-05-01
https://flk.npc.gov.cn/detail?id=ff808181927f12760196579a5d246baf
-/

namespace LocalLaw.«浙江省».«台州市».«台州市促进乡村片区组团发展规定»

/- 原文
第五条　村民委员会、农村集体经济组织在乡镇党委和村党组织的领导下，依法开展片区组团发展相关工作，保障村民各项合法权益，鼓励、引导村民参与片区组团发展，调动村民的积极性、主动性、创造性。
涉及村民利益的片区组团发展事项，经村民会议或者授权村民代表会议讨论决定。
-/

/- 涉及村民利益的片区组团发展事项的议决程序。村民会议讨论决定即可，村民代表会议讨论决定须有授权 -/
def meetsVillageDecisionRule
    (affectsVillagerInterests villageMeetingDecided representativesAuthorized
      representativeMeetingDecided : Bool) : Bool :=
  !affectsVillagerInterests ||
    villageMeetingDecided || (representativesAuthorized && representativeMeetingDecided)

theorem unauthorizedRepresentativesInsufficient (representativeMeetingDecided : Bool) :
    meetsVillageDecisionRule true false false representativeMeetingDecided = false := by
  cases representativeMeetingDecided <;> decide

example : meetsVillageDecisionRule true false true true = true := by decide
example : meetsVillageDecisionRule true false true false = false := by decide

/- 原文
第十五条　市、县（市、区）人民政府及其相关部门应当以片区为单元，有效整合、统筹配置片区公共资源，持续推进交通、通信、环卫、物流等基础设施建设，合理布局教育、医疗、文化、体育、养老、托育等领域公共服务设施，构建节约集约、共建共享的片区基础设施和公共服务设施网络。
-/

/- 市县政府及相关部门的片区资源配置与设施工作。片区是统筹单位，资源整合配置、基础设施建设、公共服务设施布局及网络构建均属本条任务 -/
def meetsAreaPlanningRequirements
    (byArea resourcesCoordinated infrastructureAdvanced servicesLaidOut networkBuilt : Bool) :
    Bool :=
  byArea && resourcesCoordinated && infrastructureAdvanced && servicesLaidOut && networkBuilt

theorem areaUnitRequired
    (resourcesCoordinated infrastructureAdvanced servicesLaidOut networkBuilt : Bool) :
    meetsAreaPlanningRequirements false resourcesCoordinated infrastructureAdvanced
      servicesLaidOut networkBuilt = false := rfl

example : meetsAreaPlanningRequirements true true true true true = true := by decide
example : meetsAreaPlanningRequirements true true true false true = false := by decide

end LocalLaw.«浙江省».«台州市».«台州市促进乡村片区组团发展规定»
