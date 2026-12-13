import Std

/- 《河北省湿地保护条例》
河北省人民代表大会常务委员会 · 索引公布日 2026-07-23，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0197069392362
-/

namespace LocalLaw.«河北省».«本级».«河北省湿地保护条例»

/- 原文
第十三条　本省实行湿地面积总量管控制度，将湿地面积总量管控目标纳入湿地保护目标责任制，落实湿地面积总量管控目标的要求。
省人民政府林业草原、自然资源主管部门会同有关部门根据国家确定的本省湿地面积总量管控目标、湿地资源状况和自然变化情况，确定设区的市湿地面积总量管控目标，报省人民政府批准。
-/

/- 设区的市湿地面积总量管控目标。设区的市目标制定考虑国家确定的本省目标、湿地资源状况和自然变化，并报省政府批准 -/
def municipalWetlandTargetRequirements
    (provincialTarget wetlandResources naturalChanges provincialApproval : Bool) : Bool :=
  provincialTarget && wetlandResources && naturalChanges && provincialApproval

theorem approvalDoesNotReplaceNaturalChangeReview (target resources : Bool) :
    municipalWetlandTargetRequirements target resources false true = false := by
  cases target <;> cases resources <;> decide

example : municipalWetlandTargetRequirements true true true true = true := by decide
example : municipalWetlandTargetRequirements true true true false = false := by decide

/- 原文
第十四条　本省对湿地实行分级管理，按照生态区位、面积以及维护生态功能、生物多样性的重要程度，分为重要湿地和一般湿地。重要湿地包括国家重要湿地和省级重要湿地，重要湿地以外的湿地为一般湿地。重要湿地依法划入生态保护红线。
-/

/- 湿地分级及生态保护红线。将国家和省级重要湿地归为重要湿地并适用依法划入生态保护红线的要求 -/
inductive WetlandLevel where
  | nationalImportant | provincialImportant | general

def requiredRedlineInclusion (level : WetlandLevel) : Bool :=
  match level with
  | .nationalImportant | .provincialImportant => true
  | .general => false

theorem importantWetlandLevelsRequireRedline :
    (requiredRedlineInclusion .nationalImportant &&
     requiredRedlineInclusion .provincialImportant) = true := by decide

example : requiredRedlineInclusion .provincialImportant = true := by decide
example : requiredRedlineInclusion .general = false := by decide

end LocalLaw.«河北省».«本级».«河北省湿地保护条例»
