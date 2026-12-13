import Std

/- 《临沂市养老服务条例》
临沂市人民代表大会常务委员会 · 索引公布日 2021-12-03，施行日 2022-05-01
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a4af6642688
-/

namespace LocalLaw.«山东省».«临沂市».«临沂市养老服务条例»

/- 原文
第二十条　未经法定程序，任何组织和个人不得擅自改变养老服务设施建设用地用途或者依法规划建设、配置的养老服务设施使用性质。
-/

/- 养老服务设施及建设用地用途变更。未经法定程序，不得擅自改变养老服务设施建设用地用途或依法规划建设、配置的养老服务设施使用性质。 -/
def unauthorizedElderCareChange
    (landUseChanged plannedFacilityUseChanged statutoryProcedure : Bool) : Bool :=
  (landUseChanged || plannedFacilityUseChanged) && !statutoryProcedure

theorem statutoryProcedureExcludesUnauthorizedChange
    (landUseChanged plannedFacilityUseChanged : Bool) :
    unauthorizedElderCareChange landUseChanged plannedFacilityUseChanged true = false := by
  simp [unauthorizedElderCareChange]

example : unauthorizedElderCareChange false true false = true := by decide
example : unauthorizedElderCareChange true true true = false := by decide

/- 原文
第三十二条　县（区）人民政府民政部门应当会同乡镇人民政府、街道办事处制定社区养老服务设施统一利用方案，统筹利用社区养老服务资源，优化社区养老服务功能布局，推进"十五分钟"居家社区养老服务圈建设。
-/

/- 社区养老服务设施统一利用方案。县（区）民政部门应当会同乡镇人民政府、街道办事处制定统一利用方案。 -/
def jointCommunityCarePlanComplete
    (planPrepared townshipCollaboration streetOfficeCollaboration : Bool) : Bool :=
  planPrepared && townshipCollaboration && streetOfficeCollaboration

theorem jointPlanRequiresBothCollaborations (townshipCollaboration streetOfficeCollaboration : Bool) :
    jointCommunityCarePlanComplete true townshipCollaboration streetOfficeCollaboration =
      (townshipCollaboration && streetOfficeCollaboration) := rfl

example : jointCommunityCarePlanComplete true true true = true := by decide
example : jointCommunityCarePlanComplete true true false = false := by decide

end LocalLaw.«山东省».«临沂市».«临沂市养老服务条例»
