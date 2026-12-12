import Std

/- 《南京市红色文化资源保护利用条例》
南京市人民代表大会常务委员会 · 索引公布日 2021-06-10，施行日 2021-07-01
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a37b5f57c0590
-/

namespace LocalLaw.«江苏省».«南京市».«南京市红色文化资源保护利用条例»

/- 原文
第十三条　根据资源调查、收集、整理情况，区、江北新区文化和旅游行政主管部门会同党史部门提出红色文化资源认定建议名单，经区人民政府、江北新区管理机构同意后报送市红色文化资源保护利用联席会议。
市红色文化资源保护利用联席会议应当组织专家委员会进行资源认定和级别评审，提出红色文化资源名单，由市人民政府核定后公布。
有关单位和个人可以向文化和旅游行政主管部门、党史部门提出红色文化资源认定申请，认定程序参照前款规定执行。
-/

/- 红色文化资源认定名单的公布流程。市联席会议组织专家委员会进行认定及级别评审并提出名单，名单由市人民政府核定后公布。 -/
def resourceListReadyToPublish
    (recognitionAndGrading listProposed municipalApproval : Bool) : Bool :=
  recognitionAndGrading && listProposed && municipalApproval

theorem municipalApprovalCompletesPublicationPrerequisites :
    resourceListReadyToPublish true true true = true := by decide

example : resourceListReadyToPublish true true false = false := by decide
example : resourceListReadyToPublish false true true = false := by decide

/- 原文
第四十二条　违反本条例规定，在红色文化资源保护范围内从事有损不可移动红色文化资源环境和氛围以及违反公序良俗活动的，保护责任人应当及时劝阻；不听劝阻的，由文化和旅游行政主管部门给予批评教育，责令改正；拒不改正的，给予警告或者通报批评；构成违反治安管理行为的，由公安机关依法给予治安管理处罚。
-/

/- 保护范围内已认定违规活动的劝阻和整改。已认定属本条所列违规活动的，应及时劝阻。不听劝阻的，给予批评教育并责令改正。拒不改正的，给予警告或者通报批评。 -/
inductive ProtectionResponse where
  | noResponseUnderThisRule
  | deterPromptly
  | educateAndOrderCorrection
  | warnOrPubliclyCriticize
  deriving DecidableEq

def protectionResponse (coveredViolation ignoredDiscouragement refusedCorrection : Bool) :
    ProtectionResponse :=
  if coveredViolation then
    if ignoredDiscouragement then
      if refusedCorrection then .warnOrPubliclyCriticize else .educateAndOrderCorrection
    else .deterPromptly
  else .noResponseUnderThisRule

theorem ignoredDiscouragementRequiresCorrection :
    protectionResponse true true false = .educateAndOrderCorrection := by decide

example : protectionResponse true true true = .warnOrPubliclyCriticize := by decide
example : protectionResponse true false false = .deterPromptly := by decide
example : protectionResponse false false false = .noResponseUnderThisRule := by decide

end LocalLaw.«江苏省».«南京市».«南京市红色文化资源保护利用条例»
