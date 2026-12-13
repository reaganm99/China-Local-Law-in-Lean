import Std

/- 《西安历史文化名城保护条例》
西安市人民代表大会常务委员会 · 索引公布日 2025-12-16，施行日 2026-03-01
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d4cd5922612
-/

namespace LocalLaw.«陕西省».«西安市».«西安历史文化名城保护条例»

/- 原文
第四条　西安历史文化名城保护坚持和完善党委领导、政府负责、社会协同、公众参与的工作格局。
-/

/- 历史文化名城保护工作格局。坚持和完善党委领导、政府负责、社会协同、公众参与。 -/
def art4WorkPattern (partyLeadership governmentResponsibility socialCoordination publicParticipation : Bool) : Bool :=
  partyLeadership && governmentResponsibility && socialCoordination && publicParticipation

theorem art4_public_participation_required (participation : Bool) :
    art4WorkPattern true true true participation = participation := by
  cases participation <;> rfl

example : art4WorkPattern true true true true = true := rfl
example : art4WorkPattern true true false true = false := rfl

/- 原文
第五十二条　在历史文化街区、历史文化名镇、名村核心保护范围内，拆除历史建筑以外的建筑物、构筑物或者其他设施的，应当向资源规划主管部门提出申请，由资源规划主管部门会同同级文物行政部门批准。
-/

/- 历史文化街区、名镇、名村核心范围内拆除非历史建筑的建筑物、构筑物或其他设施。向资源规划主管部门申请，并由其会同同级文物行政部门批准。 -/
def art52Compliant (inCore eligibleRemoval appliedToPlanning jointApproval : Bool) : Bool :=
  !(inCore && eligibleRemoval) || (appliedToPlanning && jointApproval)

theorem art52_planning_approval_alone_insufficient (appliedToPlanning : Bool) :
    art52Compliant true true appliedToPlanning false = false := by
  cases appliedToPlanning <;> rfl

example : art52Compliant true true true true = true := rfl
example : art52Compliant true true false true = false := rfl

end LocalLaw.«陕西省».«西安市».«西安历史文化名城保护条例»
