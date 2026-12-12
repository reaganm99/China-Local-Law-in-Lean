import Std

/- 《浙江省国有土地上房屋征收与补偿条例》
浙江省人民代表大会常务委员会 · 索引公布日 2020-09-24，施行日 2020-09-24
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175abd964a46fec
-/

namespace LocalLaw.«浙江省».«本级».«浙江省国有土地上房屋征收与补偿条例»

/- 原文
第十三条　房屋征收涉及一百个以上被征收人或者符合设区的市、县（市、区）人民政府规定的其他情形的，房屋征收决定应当经政府常务会议讨论决定。
-/

/- 房屋征收决定的政府常务会议程序。以户计的被征收人达到一百，或者符合政府规定的其他情形，即应当经政府常务会议讨论决定 -/
def needsStandingMeeting (households : Nat) (otherTrigger : Bool) : Bool :=
  decide (100 ≤ households) || otherTrigger

theorem standingMeetingAtThresholdAndAbove (extra : Nat) (otherTrigger : Bool) :
    needsStandingMeeting (100 + extra) otherTrigger = true := by
  simp [needsStandingMeeting, Nat.le_add_right 100 extra]

example : needsStandingMeeting 100 false = true := by decide
example : needsStandingMeeting 99 false = false := by decide
example : needsStandingMeeting 99 true = true := by decide

/- 原文
第二十一条　征收个人住宅，被征收人选择房屋产权调换的，设区的市、县（市、区）人民政府提供的用于产权调换房屋的建筑面积应当不小于被征收房屋的建筑面积，但被征收人要求小于被征收房屋建筑面积的除外。
用于产权调换房屋的建筑面积，不考虑被征收房屋的共有人数量、登记户口等因素。
-/

/- 个人住宅产权调换的建筑面积。在个人住宅征收且选择产权调换时，面积须不小于原建筑面积，被征收人要求较小面积的除外 -/
def meetsSwapAreaRule (original replacement : Nat) (requestsSmaller : Bool) : Bool :=
  decide (original ≤ replacement) || requestsSmaller

theorem smallerAreaFailsWithoutRequest (original replacement : Nat)
    (smaller : replacement < original) :
    meetsSwapAreaRule original replacement false = false := by
  simp [meetsSwapAreaRule, Nat.not_le_of_gt smaller]

example : meetsSwapAreaRule 80 80 false = true := by decide
example : meetsSwapAreaRule 80 79 false = false := by decide
example : meetsSwapAreaRule 80 79 true = true := by decide

end LocalLaw.«浙江省».«本级».«浙江省国有土地上房屋征收与补偿条例»
