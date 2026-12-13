import Std

/- 《开封市城区停车管理条例》
开封市人民代表大会常务委员会 · 索引公布日 2024-10-25，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f093101930943ce470366
-/

namespace LocalLaw.«河南省».«开封市».«开封市城区停车管理条例»

/- 原文
第八条　公安机关依据国土空间总体规划，会同发展改革、自然资源和规划、住房城乡建设、交通运输、城市管理、人防等部门编制停车专项规划，报市人民政府批准后公布实施。经批准的停车专项规划不得擅自变更；确需变更的，报原批准机关审批。
经批准的停车专项规划确定的主要内容应当纳入详细规划。
-/

/- 经批准的停车专项规划变更。确需变更且须报原批准机关审批 -/
def parkingAmendmentAllowed (necessary approvedByOriginalAuthority : Bool) : Bool :=
  necessary && approvedByOriginalAuthority

theorem parking_amendment_requires_original_approval (necessary : Bool) :
    parkingAmendmentAllowed necessary false = false := by
  cases necessary <;> decide

example : parkingAmendmentAllowed true true = true := by decide
example : parkingAmendmentAllowed false true = false := by decide

/- 原文
第十条　住房城乡建设部门会同公安机关、自然资源和规划、财政等部门，根据停车专项规划制定公共停车场年度建设计划，报本级人民政府同意后组织实施。
公共停车场年度建设计划应当包括建设主体、建设时序、投资规模、资金来源和停车泊位数量等内容。
-/

/- 公共停车场年度建设计划的必备内容。计划列明建设主体、建设时序、投资规模、资金来源和泊位数量 -/
def parkingPlanRequiredContent (builder schedule investment funding spaces : Bool) : Bool :=
  builder && schedule && investment && funding && spaces

theorem parking_plan_needs_funding_source (builder schedule investment spaces : Bool) :
    parkingPlanRequiredContent builder schedule investment false spaces = false := by
  cases builder <;> cases schedule <;> cases investment <;> cases spaces <;> decide

example : parkingPlanRequiredContent true true true true true = true := by decide
example : parkingPlanRequiredContent true true true true false = false := by decide

end LocalLaw.«河南省».«开封市».«开封市城区停车管理条例»
