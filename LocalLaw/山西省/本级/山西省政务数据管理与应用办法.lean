import Std

/- 《山西省政务数据管理与应用办法》
山西省人民代表大会常务委员会 · 索引公布日 2020-11-27，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177d7ffd3a45f54
-/

namespace LocalLaw.«山西省».«本级».«山西省政务数据管理与应用办法»

/- 原文
第七条　省人民政府应当依托全省一体化在线政务服务平台，推动政务数据应用，加强业务协同，优化服务流程，提升"一网通办"服务效能。
全省政务服务事项应当全部纳入全省一体化在线政务服务平台，实现咨询、申请、受理、审查、决定、收费、证照制作等全流程在线办理。
县级以上人民政府及其有关部门政务服务业务办理系统应当与全省一体化在线政务服务平台全面对接，并依托其支撑能力，实现系统间事项集中发布、服务集中提供、功能深度融合、业务协同办理。
-/

/- 第二款：事项纳入与在线办理。以省内政务服务事项为适用条件，要求纳入统一平台并支持各办理阶段 -/
def onlineServiceCompliant (provincialService onUnifiedPlatform allApplicableStepsOnline : Bool) : Bool :=
  !provincialService || (onUnifiedPlatform && allApplicableStepsOnline)

theorem incompleteOnlineServiceFails :
    onlineServiceCompliant true true false = false := by decide

example : onlineServiceCompliant true true true = true := by decide
example : onlineServiceCompliant true false true = false := by decide

/- 原文
第十四条　政务服务实施机构应当在确保国家安全、商业秘密和个人合法权益不受损害的前提下，及时确定可开放的政务数据，但是依法不予公开的除外。
依法不予公开的政务数据涉及特定自然人、法人和非法人组织重大利益关系的，经利害关系人申请，根据有关规定可以向其开放。
-/

/- 第二款：定向开放。以依法不予公开、重大利益关系、利害关系人申请和有关规定允许为定向开放条件 -/
def targetedOpeningAllowed
    (legallyNonpublic significantInterest interestedPartyApplied rulesPermit : Bool) : Bool :=
  legallyNonpublic && significantInterest && interestedPartyApplied && rulesPermit

theorem targetedOpeningNeedsApplication (nonpublic related permitted : Bool) :
    targetedOpeningAllowed nonpublic related false permitted = false := by
  simp [targetedOpeningAllowed]

example : targetedOpeningAllowed true true true true = true := by decide
example : targetedOpeningAllowed true false true true = false := by decide

end LocalLaw.«山西省».«本级».«山西省政务数据管理与应用办法»
