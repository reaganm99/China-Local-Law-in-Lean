import Std

/- 《来宾市秸秆露天禁烧和综合利用管理条例》
来宾市人民代表大会常务委员会 · 索引公布日 2021-10-09，施行日 2021-11-01
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cde30053c0f43
-/

namespace LocalLaw.«广西壮族自治区».«来宾市».«来宾市秸秆露天禁烧和综合利用管理条例»

/- 原文
第三条　秸秆露天禁烧和综合利用坚持政府主导、社会参与、源头防控、因地制宜、疏堵结合的原则。
-/

/- 五项原则。秸秆露天禁烧与综合利用须同时遵循五项列举原则 -/
def followsStrawManagementPrinciples (governmentLeadership publicParticipation sourcePrevention localAdaptation guidanceAndRestriction : Bool) : Bool :=
  governmentLeadership && publicParticipation && sourcePrevention && localAdaptation && guidanceAndRestriction
theorem sourcePreventionRequired :
    followsStrawManagementPrinciples true true false true true = false := by decide
example : followsStrawManagementPrinciples true true true true true = true := by decide
example : followsStrawManagementPrinciples true true true false true = false := by decide

/- 原文
第二十一条　市、县（市、区）人民政府农业农村主管部门负责秸秆肥料化利用相关工作，根据不同类型秸秆的生物特性和当地实际情况，引导农业生产经营者将秸秆科学还田，推进秸秆还田方式的转变和农机农艺融合，提升秸秆还田效果。
-/

/- 肥料化利用主管职责。市和县级人民政府农业农村主管部门负责秸秆肥料化相关工作 -/
inductive FertilizerUseAuthority where
  | cityAgriculture | countyAgriculture | other
def responsibleForFertilizerUse : FertilizerUseAuthority → Bool
  | .cityAgriculture | .countyAgriculture => true
  | .other => false
theorem countyAgricultureDepartmentResponsible :
    responsibleForFertilizerUse .countyAgriculture = true := by decide
example : responsibleForFertilizerUse .cityAgriculture = true := by decide
example : responsibleForFertilizerUse .other = false := by decide

/- 原文
第二十四条　市、县（市、区）人民政府农业农村主管部门负责秸秆基料化利用相关工作，积极发展以当地秸秆为基料的食用菌生产和秸秆育苗等生产。
-/

/- 基料化利用主管职责。市和县级人民政府农业农村主管部门负责秸秆基料化利用相关工作 -/
inductive SubstrateOversightLevel where
  | city | county | township
def responsibleForSubstrateUse (level : SubstrateOversightLevel) (isAgricultureDepartment : Bool) : Bool :=
  match level with
  | .city | .county => isAgricultureDepartment
  | .township => false
theorem countyLevelAloneInsufficientForSubstrateOversight :
    responsibleForSubstrateUse .county false = false := by decide
example : responsibleForSubstrateUse .city true = true := by decide
example : responsibleForSubstrateUse .township true = false := by decide

/- 原文
第二十九条　市、县（市、区）人民政府糖业发展主管部门或者县（市、区）人民政府确定的监督管理部门和科技主管部门按照各自职责，负责指导制糖及相关企业加大技术改造，增强机收糖料蔗能力，推进带叶进厂、蔗叶燃料化利用等试点，科学制定糖料蔗砍、收计划，提升糖料蔗机械化作业比例。
-/

/- 职责范围内的企业指导。糖业发展部门或县级指定监管部门及科技主管部门按各自职责开展企业指导 -/
inductive SugarcaneGuidanceAuthority where
  | sugarDevelopment | countyDesignatedSupervisor | scienceAndTechnology | other
def guidesSugarEnterprises (authority : SugarcaneGuidanceAuthority) (withinRemit : Bool) : Bool :=
  match authority with
  | .sugarDevelopment | .countyDesignatedSupervisor | .scienceAndTechnology => withinRemit
  | .other => false
theorem scienceGuidanceRequiresAssignedRemit :
    guidesSugarEnterprises .scienceAndTechnology false = false := by decide
example : guidesSugarEnterprises .countyDesignatedSupervisor true = true := by decide
example : guidesSugarEnterprises .other true = false := by decide

end LocalLaw.«广西壮族自治区».«来宾市».«来宾市秸秆露天禁烧和综合利用管理条例»
