import Std

/- 《宁夏回族自治区水工程管理条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2022-06-02，施行日 2022-06-02
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a491a00643a0
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区水工程管理条例»

/- 原文
第三十三条　农业灌溉用水实行计划管理。水工程管理机构根据用水申请和可供水量进行总量平衡，编制年度供用水计划，报有管辖权的水行政主管部门批准后实施。
用水户年度内用水过程发生变化，确需调整用水指标的，由用水户向有管辖权的水工程管理机构提出申请。
水工程管理机构应当与农业用水户签订计划供用水协议，明确双方的责任以及权利、义务。
-/

/- 农业灌溉年度供用水计划及指标调整。年度计划根据用水申请和可供水量进行总量平衡后编制，经有管辖权的水行政主管部门批准后实施。年度内用水过程变化且确需调整指标时，由用水户提出申请。 -/
def annualPlanReady (balanced compiled approved : Bool) : Bool :=
  balanced && compiled && approved

def adjustmentApplicationRequired (usageChanged adjustmentNeeded : Bool) : Bool :=
  usageChanged && adjustmentNeeded

theorem annualPlanRequiresApproval (balanced compiled : Bool) :
    annualPlanReady balanced compiled false = false := by
  cases balanced <;> cases compiled <;> rfl

example : annualPlanReady true true true = true := rfl
example : annualPlanReady true true false = false := rfl
example : adjustmentApplicationRequired true true = true := rfl
example : adjustmentApplicationRequired true false = false := rfl

/- 原文
第三十四条　超计划用水的，应当向水工程管理机构提出超计划用水申请。
因水源或气象等原因，水工程管理机构可以变更供水计划，并应当及时告知用水户，报上级主管部门备案。
因自然灾害等特殊情况确需变更供水计划的，基层水工程管理组织有权作出减轻灾害的紧急措施。
-/

/- 因水源、气象等原因变更供水计划。水工程管理机构因水源或气象等原因变更计划时，应及时告知用水户并报上级主管部门备案。 -/
def planChangeProcedure (coveredCause timelyNotice filedAbove : Bool) : Bool :=
  coveredCause && timelyNotice && filedAbove

theorem planChangeRequiresNoticeAndFiling (cause notice filing : Bool)
    (h : planChangeProcedure cause notice filing = true) :
    notice = true ∧ filing = true := by
  cases cause <;> cases notice <;> cases filing <;> simp_all [planChangeProcedure]

example : planChangeProcedure true true true = true := rfl
example : planChangeProcedure true true false = false := rfl
example : planChangeProcedure true false true = false := rfl

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区水工程管理条例»
