import Std

/- 《铜陵市机动车和非道路移动机械排气污染防治条例》
铜陵市人民代表大会常务委员会 · 索引公布日 2026-04-14，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd827f0055315
-/

namespace LocalLaw.«安徽省».«铜陵市».«铜陵市机动车和非道路移动机械排气污染防治条例»

/- 原文
第十六条　排气检测、抽测不达标的机动车和非道路移动机械应当停用。经维修后检测达标的，方可继续使用。
-/

/- 检测不达标后的恢复使用条件。检测不达标后，须经维修并且复检达标方可继续使用 -/
def mayResumeUseAfterFailedEmissionTest (repaired retestPassed : Bool) : Bool :=
  repaired && retestPassed

theorem repairWithoutPassingRetestInsufficient (repaired : Bool) :
    mayResumeUseAfterFailedEmissionTest repaired false = false := by
  simp [mayResumeUseAfterFailedEmissionTest]

example : mayResumeUseAfterFailedEmissionTest true true = true := by decide
example : mayResumeUseAfterFailedEmissionTest true false = false := by decide

/- 原文
第二十四条　违反本条例第十四条、第十六条规定，机动车驾驶人驾驶排放检验不合格的机动车上道路行驶的，由公安机关交通管理部门依法予以处罚。
-/

/- 机动车道路行驶的处罚触发条件。在本条所引条款适用情形中，驾驶排放检验不合格的机动车上路触发处罚 -/
def articleTwentyFourPenaltyTriggered (coveredViolation failedEmissionTest drivenOnRoad : Bool) : Bool :=
  coveredViolation && failedEmissionTest && drivenOnRoad

theorem noRoadDrivingNoPenaltyUnderArticle (coveredViolation failedEmissionTest : Bool) :
    articleTwentyFourPenaltyTriggered coveredViolation failedEmissionTest false = false := by
  simp [articleTwentyFourPenaltyTriggered]

example : articleTwentyFourPenaltyTriggered true true true = true := by decide
example : articleTwentyFourPenaltyTriggered true true false = false := by decide

end LocalLaw.«安徽省».«铜陵市».«铜陵市机动车和非道路移动机械排气污染防治条例»
