import Std

/- 《宁夏回族自治区突发事件应对条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2025-09-29，施行日 2025-09-29
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a157c4c7f82
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区突发事件应对条例»

/- 原文
第七条　县级以上人民政府应当将突发事件应对工作所需经费列入财政预算，保证突发事件应对需要。
鼓励公民、法人和其他组织为突发事件处置工作提供物资、资金、技术支持和捐赠。
-/

/- 经费预算保障。县级以上人民政府应当将应对工作所需经费列入财政预算，保证应对需要。 -/
def budgetDutySatisfied7
    (atLeastCounty includesRequiredFunding coversResponseNeeds : Bool) : Bool :=
  !atLeastCounty || (includesRequiredFunding && coversResponseNeeds)

theorem budgetMustCoverResponseNeeds (included sufficient : Bool) :
    budgetDutySatisfied7 true included sufficient = true ↔
    included = true ∧ sufficient = true := by
  cases included <;> cases sufficient <;> decide

example : budgetDutySatisfied7 true true true = true := by decide
example : budgetDutySatisfied7 true true false = false := by decide

/- 原文
第三十五条　县级以上人民政府及其部门为应对突发事件的紧急需要，可以征用单位和个人的设备、设施、场地、交通工具等财产。被征用的财产在使用完毕或者突发事件应急处置工作结束后，应当及时返还。财产被征用或者征用后毁损、灭失的，应当给予公平、合理的补偿。
-/

/- 征用财产的返还和补偿。使用完毕或应急处置结束后应当及时返还被征用财产。财产被征用或征用后毁损、灭失的，应当给予公平合理的补偿。 -/
def promptReturnRequired35 (requisitioned useFinished responseEnded : Bool) : Bool :=
  requisitioned && (useFinished || responseEnded)

def fairReasonableCompensationRequired35 (requisitioned : Bool) : Bool :=
  requisitioned

theorem returnAfterUseEvenBeforeResponseEnds :
    promptReturnRequired35 true true false = true := by decide

example : promptReturnRequired35 true false true = true := by decide
example : promptReturnRequired35 true false false = false := by decide
example : fairReasonableCompensationRequired35 true = true := by decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区突发事件应对条例»
