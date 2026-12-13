import Std

/- 《河北省实施《中华人民共和国集会游行示威法》办法》
河北省人民代表大会常务委员会 · 索引公布日 2024-03-28，施行日 2024-03-28
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc9bff53693b
-/

namespace LocalLaw.«河北省».«本级».«河北省实施《中华人民共和国集会游行示威法》办法»

/- 原文
第四条　集会、游行、示威的主管机关是集会、游行、示威举行地的市、县公安局、城市公安分局；游行、示威路线经过两个以上区、县的，主管机关为所经过区、县的公安机关的共同上一级公安机关。
-/

/- 主管机关的地域管辖。游行、示威路线跨两个以上区、县时，由所经区、县公安机关的共同上一级公安机关主管；通常由举行地对应公安机关主管。 -/
inductive GatheringKind where
  | assembly | march | demonstration

inductive GatheringAuthority where
  | policeAtVenue | commonNextHigherPolice
  deriving DecidableEq

def gatheringAuthority (kind : GatheringKind) (routeDistrictsOrCounties : Nat) :
    GatheringAuthority :=
  match kind with
  | .assembly => .policeAtVenue
  | .march | .demonstration =>
    if 2 ≤ routeDistrictsOrCounties then .commonNextHigherPolice else .policeAtVenue

theorem marchAcrossTwoDistricts :
    gatheringAuthority .march 2 = .commonNextHigherPolice := by decide

example : gatheringAuthority .demonstration 3 = .commonNextHigherPolice := by decide
example : gatheringAuthority .march 1 ≠ .commonNextHigherPolice := by decide

/- 原文
第五条　举行集会、游行、示威，必须有负责人。
组织领导集会、游行、示威活动的人是集会、游行、示威的负责人。负责人有两个以上的，应确定一人为主要负责人。
-/

/- 集会、游行、示威的负责人。组织领导活动的人是负责人；活动至少有一名负责人，负责人有两名以上时须确定一名主要负责人。 -/
def gatheringLeadershipComplies (organizerCount designatedLeadCount : Nat) : Bool :=
  decide (1 ≤ organizerCount) &&
    (if 2 ≤ organizerCount then decide (designatedLeadCount = 1) else true)

theorem twoOrganizersWithOneLead : gatheringLeadershipComplies 2 1 = true := by decide

example : gatheringLeadershipComplies 1 0 = true := by decide
example : gatheringLeadershipComplies 2 0 = false := by decide
example : gatheringLeadershipComplies 0 0 = false := by decide

end LocalLaw.«河北省».«本级».«河北省实施《中华人民共和国集会游行示威法》办法»
