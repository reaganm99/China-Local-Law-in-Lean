import Std

/- 《河北省预算审查监督条例》
河北省人民代表大会常务委员会 · 索引公布日 2024-05-28，施行日 2024-06-01
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902e6aee97648a
-/

namespace LocalLaw.«河北省».«本级».«河北省预算审查监督条例»

/- 原文
第十一条　经本级人民代表大会或者其常务委员会批准的预算、预算调整、决算、上一年预算执行情况的报告及报表，应当在批准后二十日内由本级政府财政部门向社会公开。
县级以上人民代表大会常务委员会听取的本级政府关于预算执行情况报告和审计工作报告、专项审计报告、审计查出问题整改情况报告等，政府有关部门应当在人民代表大会常务委员会会议结束后二十日内向社会公开。
县级以上人大常委会预算工作机构应当对本级政府及其部门预算、审计等信息依法及时公开情况进行监督。
本条第一款、第二款规定的公开事项，涉及国家秘密的除外。
-/

/- 第一款、第二款和第四款。分别以本级人大或常委会批准及常委会会议结束为起算事件，检验非涉密事项是否在二十日内向社会公开 -/
inductive DisclosureTrigger where
  | approval (day : Nat)
  | meetingEnd (day : Nat)

def publicDisclosureTimely (trigger : DisclosureTrigger) (secret : Bool)
    (publicDay : Nat) : Bool :=
  let start := match trigger with
    | .approval day => day
    | .meetingEnd day => day
  !secret && decide (start ≤ publicDay ∧ publicDay ≤ start + 20)

theorem disclosure_deadline_uses_trigger (approvalDay meetingDay publicDay : Nat)
    (afterApprovalDeadline : approvalDay + 20 < publicDay)
    (afterMeeting : meetingDay ≤ publicDay)
    (withinMeetingDeadline : publicDay ≤ meetingDay + 20) :
    publicDisclosureTimely (.approval approvalDay) false publicDay = false ∧
    publicDisclosureTimely (.meetingEnd meetingDay) false publicDay = true := by
  simp [publicDisclosureTimely, Nat.not_le_of_lt afterApprovalDeadline,
    afterMeeting, withinMeetingDeadline]

example : publicDisclosureTimely (.approval 6) false 26 = true := by decide
example : publicDisclosureTimely (.approval 6) false 27 = false := by decide
example : publicDisclosureTimely (.meetingEnd 6) true 26 = false := by decide

/- 原文
第二十八条　经人民代表大会批准的预算，非经法定程序，不得调整。依法必须调整的，县级以上人民政府应当编制预算调整方案，提请本级人民代表大会常务委员会审查和批准。
预算调整方案包括预算调整报告和草案，并说明预算调整的理由、主要用途和规模。
-/

/- 第二款预算调整方案的组成和说明事项。方案包含报告和草案，并说明理由、主要用途和规模 -/
structure AdjustmentPlan where
  report : Bool
  draft : Bool
  reasons : Bool
  mainUses : Bool
  scale : Bool

def adjustmentPlanComplete (plan : AdjustmentPlan) : Bool :=
  plan.report && plan.draft && plan.reasons && plan.mainUses && plan.scale

theorem adjustment_plan_requires_draft (plan : AdjustmentPlan)
    (complete : adjustmentPlanComplete plan = true) : plan.draft = true := by
  cases plan with
  | mk report draft reasons mainUses scale =>
    cases draft <;> simp_all [adjustmentPlanComplete]

example : adjustmentPlanComplete ⟨true, true, true, true, true⟩ = true := by decide
example : adjustmentPlanComplete ⟨true, false, true, true, true⟩ = false := by decide

end LocalLaw.«河北省».«本级».«河北省预算审查监督条例»
