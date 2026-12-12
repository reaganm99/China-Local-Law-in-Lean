import Std

/- 《宁波市旅游景区条例》
宁波市人民代表大会常务委员会 · 索引公布日 2010-12-07
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e532e4eba
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市旅游景区条例»

/- 原文
第十二条　旅游景区建设应当根据旅游景区规划或者建设方案确定的旅游容量，配备必要的供水、排水、供电、游客服务中心、停车场、环境卫生、通讯、医疗、无障碍设施等配套服务设施，设置游览标识、引导系统。
-/

/- 旅游景区建设。旅游容量依据规划或建设方案确定，景区须按容量配备必要设施并设置游览标识和引导系统。 -/
def constructionRequirementsMet
    (capacityFromPlan capacityFromProposal necessaryFacilities signs guidance : Bool) : Bool :=
  (capacityFromPlan || capacityFromProposal) && necessaryFacilities && signs && guidance

theorem missingGuidanceFailsRequirements (plan proposal facilities signs : Bool) :
    constructionRequirementsMet plan proposal facilities signs false = false := by
  cases plan <;> cases proposal <;> cases facilities <;> cases signs <;> decide

example : constructionRequirementsMet false true true true true = true := by decide
example : constructionRequirementsMet true false true true false = false := by decide

/- 原文
第三十二条　旅游主管部门在旅游景区监督管理中发现违法行为，依法应当由其他部门处理的，应当及时告知有关部门处理。
-/

/- 旅游景区监督管理。旅游主管部门在景区监督管理中发现违法行为，依法归其他部门处理的，应当及时告知有关部门。 -/
def timelyNoticeRequired
    (foundDuringScenicSupervision unlawful otherDepartmentHandlesByLaw : Bool) : Bool :=
  foundDuringScenicSupervision && unlawful && otherDepartmentHandlesByLaw

theorem transferDutyDependsOnJurisdiction (otherDepartmentHandlesByLaw : Bool) :
    timelyNoticeRequired true true otherDepartmentHandlesByLaw = otherDepartmentHandlesByLaw := by
  cases otherDepartmentHandlesByLaw <;> decide

example : timelyNoticeRequired true true true = true := by decide
example : timelyNoticeRequired true true false = false := by decide

end LocalLaw.«浙江省».«宁波市».«宁波市旅游景区条例»
