import Std

/- 《金华市城市市容和环境卫生管理规定》
金华市人民代表大会常务委员会 · 索引公布日 2019-04-09，施行日 2019-05-01
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709e4e28072dda
-/

namespace LocalLaw.«浙江省».«金华市».«金华市城市市容和环境卫生管理规定»

/- 原文
第四条　本规定的行政处罚，除本规定有特别规定的以外，依法由综合行政执法部门实施。
-/

/- 行政处罚实施机关的通常规则。本规定的行政处罚在本规定无特别规定时，依法由综合行政执法部门实施 -/
def usesDefaultEnforcement (penaltyUnderRegulation specialProvision : Bool) : Bool :=
  penaltyUnderRegulation && !specialProvision

theorem defaultEnforcement :
    usesDefaultEnforcement true false = true := rfl

example : usesDefaultEnforcement true true = false := rfl
example : usesDefaultEnforcement false false = false := rfl

/- 原文
第十六条　在机动车道、非机动车道公共免费停车泊位持续停放超过三十日的车辆，公安机关交通管理部门或者综合行政执法部门应当根据职责分工，责令车辆所有人或者使用人限期驶离；逾期不驶离或者无法联系车辆所有人、使用人的，由公安机关交通管理部门或者综合行政执法部门将车辆转移至指定场所，并告知或者公告车辆所有人申领。逾期不申领的，由公安机关交通管理部门或者综合行政执法部门依法处理。
-/

/- 超期停车的驶离命令及移车。机动车道或非机动车道的公共免费泊位连续停放超过三十日，依职责限期责令驶离。逾期未驶离或无法联系所有人和使用人时执行移车并告知或者公告 -/
inductive ParkingSite where
  | motorLanePublicFree
  | nonmotorLanePublicFree
  | other

def departureOrderApplies (site : ParkingSite) (days : Nat) : Bool :=
  match site with
  | .motorLanePublicFree | .nonmotorLanePublicFree => decide (30 < days)
  | .other => false

def transferAndNotifyApplies (site : ParkingSite) (days : Nat)
    (missedDepartureDeadline ownerReachable userReachable : Bool) : Bool :=
  departureOrderApplies site days &&
    (missedDepartureDeadline || !(ownerReachable || userReachable))

theorem unreachablePartiesTriggerTransfer (site : ParkingSite) (days : Nat)
    (missedDepartureDeadline : Bool) (applies : departureOrderApplies site days = true) :
    transferAndNotifyApplies site days missedDepartureDeadline false false = true := by
  simp [transferAndNotifyApplies, applies]

example : transferAndNotifyApplies .nonmotorLanePublicFree 31 true true false = true := rfl
example : transferAndNotifyApplies .motorLanePublicFree 30 true false false = false := rfl
example : transferAndNotifyApplies .motorLanePublicFree 31 false true false = false := rfl

end LocalLaw.«浙江省».«金华市».«金华市城市市容和环境卫生管理规定»
