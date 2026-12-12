import Std

/- 《重庆市实施《长江三峡工程建设移民条例》办法》
重庆市人民代表大会常务委员会 · 索引公布日 2011-11-29
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862b44821be
-/

namespace LocalLaw.«重庆市».«重庆市实施《长江三峡工程建设移民条例》办法»

/- 原文
第十二条　具备从事个体经营条件的农村移民，经本人申请，村、组同意，乡（镇）人民政府或街道办事处审查，区县（自治县）移民行政部门批准后，可以自谋职业，生产安置费发给移民本人。
-/

/- 农村移民自谋职业。具备个体经营条件的农村移民须本人申请，取得村和组同意，经乡镇政府或街道办事处审查，并由区县移民行政部门批准。 -/
def selfEmployment (rural qualified applied villageConsent groupConsent localReviewed countyApproved : Bool) : Bool :=
  rural && qualified && applied && villageConsent && groupConsent && localReviewed && countyApproved

theorem selfEmploymentRequiresGroupConsent (rural qualified applied villageConsent localReviewed countyApproved : Bool) :
    selfEmployment rural qualified applied villageConsent false localReviewed countyApproved = false := by
  simp [selfEmployment]

example : selfEmployment true true true true true true true = true := by decide
example : selfEmployment true true true true true true false = false := by decide

/- 原文
第十三条　因三峡工程建设移民迁建，土地被征用并在二、三产业安置或自谋职业的农村移民，经本人书面申请，由有关区县（自治县）人民政府批准，可以转为非农业户口。当地公安机关应依法办理相关手续。
-/

/- 农村移民转为非农业户口的条文条件。因工程移民迁建而被征地的农村移民，在二、三产业安置或者自谋职业，并经本人书面申请及区县政府批准，可以转为非农业户口。 -/
def householdConversion (rural engineeringTaking industryPlacement selfEmployed writtenApplication countyApproved : Bool) : Bool :=
  rural && engineeringTaking && (industryPlacement || selfEmployed) && writtenApplication && countyApproved

theorem selfEmploymentSatisfiesPlacementAlternative (industryPlacement : Bool) :
    householdConversion true true industryPlacement true true true = true := by
  cases industryPlacement <;> decide

example : householdConversion true true true false true true = true := by decide
example : householdConversion true true false true false true = false := by decide

/- 原文
第二十一条　三峡工程建设移民迁建用地按照规划批准的规模审批、划拨并依法办理土地权属变更登记手续。在完成移民迁建任务前，移民迁建用地不得转让，不得用于非移民项目。
移民迁建征地补偿费标准按照国家移民行政部门的规定执行。
-/

/- 移民迁建用地完成任务前的用途限制。完成移民迁建任务前，移民迁建用地不得转让或用于非移民项目。 -/
def prohibitedLandAction (completed transfer nonResettlementUse : Bool) : Bool :=
  !completed && (transfer || nonResettlementUse)

theorem transferOrNonResettlementUseProhibitedBeforeCompletion (transfer nonResettlementUse : Bool) :
    prohibitedLandAction false transfer nonResettlementUse = (transfer || nonResettlementUse) := by
  rfl

example : prohibitedLandAction false false true = true := by decide
example : prohibitedLandAction true true true = false := by decide

/- 原文
第二十四条　城镇迁建项目和专业设施复建项目应当在验收合格后的六个月内办理固定资产移交并完备移交手续。
迁建城镇的各种市政设施和公用设施，由区县（自治县）人民政府负责组织新城建设管理委员会（指挥部）或移民行政部门移交给相关行业主管部门或单位管理。
由业主或行业主管部门负责复建的各类专业设施工程，按国家规定程序直接转为固定资产管理。
移民行政部门应对移交的各类移民工程项目与迁建业主单位或主管部门签订淹没迁建（复建）补偿销号合同。
-/

/- 城镇迁建和专业设施复建项目的固定资产移交。适用项目应在验收合格后六个月内办理固定资产移交并完备手续。模型按自验收起已经过的月数判断。 -/
def handoverCompliant (elapsedMonths : Nat) (handoverDone proceduresComplete : Bool) : Bool :=
  decide (elapsedMonths ≤ 6) && handoverDone && proceduresComplete

theorem sixMonthHandoverBoundary : handoverCompliant 6 true true = true := by decide

example : handoverCompliant 4 true true = true := by decide
example : handoverCompliant 7 true true = false := by decide
example : handoverCompliant 6 true false = false := by decide

/- 原文
第六十四条　已经搬迁并得到补偿和安置后，不及时办理销号手续的，移民行政部门或有关部门在送达办理销号通知七日后，移民仍不办理销号手续的，可以作出销号决定。
拖延或拒绝领取移民补偿金的，移民行政部门或有关部门可以将补偿金以应领移民迁建单位或移民的名义存入法定的金融机构，并可办理销号手续。
-/

/- 主管部门依通知作出补偿销号决定的条件。已经搬迁、获补偿且获安置的移民，送达办理销号通知七日后仍未办理时，有关部门可以作出销号决定。日数取通知送达后已届满的完整日数。 -/
def cancellationDecision (moved compensated resettled noticeServed stillUnprocessed : Bool)
    (elapsedDays : Nat) : Bool :=
  moved && compensated && resettled && noticeServed && stillUnprocessed && decide (7 ≤ elapsedDays)

theorem sixDaysInsufficientForCancellation : cancellationDecision true true true true true 6 = false := by decide

example : cancellationDecision true true true true true 8 = true := by decide
example : cancellationDecision true true true false true 10 = false := by decide

end LocalLaw.«重庆市».«重庆市实施《长江三峡工程建设移民条例》办法»
