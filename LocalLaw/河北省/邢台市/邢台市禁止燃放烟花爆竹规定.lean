import Std

/- 《邢台市禁止燃放烟花爆竹规定》
邢台市人民代表大会常务委员会 · 索引公布日 2020-10-15，施行日 2020-11-01
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175d900b391049a
-/

namespace LocalLaw.«河北省».«邢台市».«邢台市禁止燃放烟花爆竹规定»

/- 原文
第十一条　公民、法人和其他组织对违法燃放烟花爆竹的行为，有权向公安机关举报。公安机关应设立专门的举报电话，收到举报后应当按职责权限及时调查处理或移交相关部门。对举报属实的，应当给予奖励，具体办法由市人民政府制定。
-/

/- 举报奖励触发条件。向公安机关举报的事项属于本条所指违法行为且举报属实的，应给予奖励 -/
def rewardRequired (reportWithinScope reportConfirmed : Bool) : Bool :=
  reportWithinScope && reportConfirmed

theorem unconfirmedReportDoesNotTriggerReward (reportWithinScope : Bool) :
    rewardRequired reportWithinScope false = false := by
  cases reportWithinScope <;> decide

example : rewardRequired true true = true := by decide
example : rewardRequired true false = false := by decide
example : rewardRequired false true = false := by decide

/- 原文
第十二条　任何单位和个人违反本规定并受到行政处罚的，相关信息依法计入社会信用信息公示系统。
-/

/- 行政处罚信息归集触发条件。单位或个人违反本规定并受到行政处罚的，相关信息依法计入社会信用信息公示系统 -/
def creditEntryRequired (violatedRegulation administrativelyPenalized : Bool) : Bool :=
  violatedRegulation && administrativelyPenalized

theorem creditEntryRequiresViolation (violatedRegulation : Bool)
    (entry : creditEntryRequired violatedRegulation true = true) :
    violatedRegulation = true := by
  cases violatedRegulation with
  | false => contradiction
  | true => rfl

example : creditEntryRequired true true = true := by decide
example : creditEntryRequired true false = false := by decide
example : creditEntryRequired false true = false := by decide

end LocalLaw.«河北省».«邢台市».«邢台市禁止燃放烟花爆竹规定»
