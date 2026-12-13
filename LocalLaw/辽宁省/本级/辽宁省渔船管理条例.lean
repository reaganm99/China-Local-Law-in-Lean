import Std

/- 《辽宁省渔船管理条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2010-07-30，施行日 1996-09-28
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8fd823700921
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省渔船管理条例»

/- 原文
第五条　新造、更新改造、购置、进口海洋捕捞渔船，必须按照国家的规定报省渔业行政主管部门审批、或者经省渔业行政主管部门审核同意后报国家渔业行政主管部门审批。\
-/

/- 海洋捕捞渔船新造、更新改造、购置和进口的审批路径。按国家规定选择省级审批，或经省级审核同意后报国家审批。 -/
inductive Art5ApprovalRoute where
  | provincial
  | national

def art5ApprovalComplete (route : Art5ApprovalRoute)
    (provincialApproval provincialReview nationalApproval : Bool) : Bool :=
  match route with
  | .provincial => provincialApproval
  | .national => provincialReview && nationalApproval

theorem nationalApprovalNeedsProvincialReview (provincialApproval review : Bool) :
    art5ApprovalComplete .national provincialApproval review true = review := by
  cases review <;> rfl

example : art5ApprovalComplete .national false true true = true := rfl
example : art5ApprovalComplete .national true false true = false := rfl
example : art5ApprovalComplete .provincial true false false = true := rfl

/- 原文
第十九条　报废、灭失渔船的有关证件无法递交，应登报声明作废。超过六个月不办理注销手续的，其渔船主机功率指标和各种证件视为自行放弃。\
-/

/- 报废、灭失渔船逾期未办理注销的后果。报废或灭失渔船超过六个月未办理注销时，主机功率指标和各种证件视为自行放弃。 -/
def art19DeemedAbandonment (scrappedOrLost cancellationCompleted : Bool)
    (elapsedWholeMonths : Nat) : Bool :=
  scrappedOrLost && !cancellationCompleted && decide (6 < elapsedWholeMonths)

theorem noDeemedAbandonmentAtSixMonths (scrappedOrLost cancelled : Bool) :
    art19DeemedAbandonment scrappedOrLost cancelled 6 = false := by
  cases scrappedOrLost <;> cases cancelled <;> rfl

example : art19DeemedAbandonment true false 7 = true := rfl
example : art19DeemedAbandonment true false 6 = false := rfl
example : art19DeemedAbandonment true true 7 = false := rfl

end LocalLaw.«辽宁省».«本级».«辽宁省渔船管理条例»
