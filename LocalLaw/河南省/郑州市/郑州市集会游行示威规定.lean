import Std

/- 《郑州市集会游行示威规定》
郑州市人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612844c35b042d
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844c35b042d
-/

namespace LocalLaw.«河南省».«郑州市».«郑州市集会游行示威规定»

/- 原文
第六条　本市集会、游行、示威的主管机关，是集会、游行、示威举行地的区公安局、县（市）公安局；游行、示威路线经过本市两个以上区、县（市）的，主管机关为市公安局。
-/

/- 集会、游行、示威主管机关。属地公安局一般主管，本市跨两个以上区、县（市）的游行或示威由市公安局主管。 -/
inductive EventKind where
  | assembly
  | march
  | demonstration

inductive CompetentAuthority where
  | localPolice
  | cityPolice
  deriving DecidableEq

def eventAuthority (kind : EventKind) (districtsOnRoute : Nat) : CompetentAuthority :=
  match kind with
  | .assembly => .localPolice
  | .march | .demonstration =>
    if 2 ≤ districtsOnRoute then .cityPolice else .localPolice

theorem singleDistrictMarchHasLocalJurisdiction (districts : Nat) (h : districts < 2) :
    eventAuthority .march districts = .localPolice := by
  simp [eventAuthority, Nat.not_le_of_gt h]

example : eventAuthority .demonstration 2 = .cityPolice := by decide
example : eventAuthority .march 1 = .localPolice := by decide

/- 原文
第二十七条　举行集会、游行、示威的时间限于六时至二十二时，经当地人民政府决定或者批准的除外。
-/

/- 活动举行时段。默认允许六时到二十二时，当地人民政府决定或批准可以例外。 -/
def eventTimeAllowed (minuteOfDay : Nat) (localDecision localApproval : Bool) : Bool :=
  (decide (360 ≤ minuteOfDay) && decide (minuteOfDay ≤ 1320)) ||
    localDecision || localApproval

theorem localApprovalPermitsTimeException (minuteOfDay : Nat) (localDecision : Bool) :
    eventTimeAllowed minuteOfDay localDecision true = true := by
  simp [eventTimeAllowed]

example : eventTimeAllowed 360 false false = true := by decide
example : eventTimeAllowed 1320 false false = true := by decide
example : eventTimeAllowed 1321 false false = false := by decide

end LocalLaw.«河南省».«郑州市».«郑州市集会游行示威规定»
