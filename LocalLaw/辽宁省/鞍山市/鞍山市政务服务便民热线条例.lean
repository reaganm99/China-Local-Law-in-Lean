import Std

/- 《鞍山市政务服务便民热线条例》
鞍山市人民代表大会常务委员会 · 索引公布日 2025-12-17，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bab0bdc350fe8
-/

namespace LocalLaw.«辽宁省».«鞍山市».«鞍山市政务服务便民热线条例»

/- 原文
第十三条　热线诉求办理实行工单运行管理制度。热线工作人员应当认真听取诉求人陈述，使用规范用语耐心解答，引导诉求人明确诉求内容，全面、准确记录诉求提出时间、诉求事项、联系方式、保密事项等要素，形成诉求工单，并为诉求人查询办理进度和办理结果提供便利。
对热线工作人员态度生硬、作风粗暴、敷衍塞责等不规范的服务行为，诉求人有权投诉举报。
-/

/- 热线诉求工单列明的记录要素。聚焦条文明列的四项，工单记录包括诉求提出时间、诉求事项、联系方式和保密事项。 -/
def listedWorkOrderFieldsComplete (time matter contact confidentiality : Bool) : Bool :=
  time && matter && contact && confidentiality

theorem missingContactPreventsCompleteRecord (time matter confidentiality : Bool) :
    listedWorkOrderFieldsComplete time matter false confidentiality = false := by
  simp [listedWorkOrderFieldsComplete]

example : listedWorkOrderFieldsComplete true true true true = true := by decide
example : listedWorkOrderFieldsComplete true true false true = false := by decide

end LocalLaw.«辽宁省».«鞍山市».«鞍山市政务服务便民热线条例»


/- 《鞍山市政务服务便民热线条例》
鞍山市人民代表大会常务委员会 · 索引公布日 2025-12-17，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bab0bdc350fe8
-/

namespace LocalLaw.«辽宁省».«鞍山市».«鞍山市政务服务便民热线条例».Extra3

/- 原文
第三条　热线工作坚持以人民为中心，遵循党委领导、政府负责、部门协同、社会参与、主动治理、高效快捷的原则。
-/

/- 热线工作原则。热线工作以人民为中心，并遵循党委领导、政府负责、部门协同、社会参与、主动治理和高效快捷原则。 -/
def hotlinePrinciples
    (peopleCentered partyLeadership governmentResponsibility departmentCoordination
      socialParticipation proactiveGovernance promptEfficiency : Bool) : Bool :=
  peopleCentered && partyLeadership && governmentResponsibility && departmentCoordination &&
    socialParticipation && proactiveGovernance && promptEfficiency

theorem principlesNeedPromptEfficiency (prompt : Bool) :
    hotlinePrinciples true true true true true true prompt = prompt := rfl

example : hotlinePrinciples true true true true true true true = true := by decide
example : hotlinePrinciples true true true false true true true = false := by decide

/- 原文
第六条　市、县（市）区人民政府有关部门、县（市）区人民政府派出机构、乡镇人民政府、街道办事处以及承担公共服务职能的单位等是诉求事项的承办单位，依法履行诉求办理职责。
-/

/- 热线诉求事项承办单位。条文明示的各级部门、派出机构、乡镇政府、街道办事处及承担公共服务职能的单位，须依法办理其承办的诉求事项。“等”所含其他主体须另有认定。 -/
inductive UnitKind where
  | municipalDepartment | countyLevelDepartment | countyLevelDispatchedAgency
  | townshipGovernment | subdistrictOffice | publicServiceUnit | other

def lawfulProcessingDuty (kind : UnitKind) (otherwiseRecognized assigned : Bool) : Bool :=
  match kind with
  | .other => otherwiseRecognized && assigned
  | _ => assigned

theorem assignedPublicServiceUnitMustProcess (otherwiseRecognized : Bool) :
    lawfulProcessingDuty .publicServiceUnit otherwiseRecognized true = true := rfl

example : lawfulProcessingDuty .countyLevelDispatchedAgency false true = true := by decide
example : lawfulProcessingDuty .other false true = false := by decide
example : lawfulProcessingDuty .townshipGovernment false false = false := by decide

end LocalLaw.«辽宁省».«鞍山市».«鞍山市政务服务便民热线条例».Extra3
