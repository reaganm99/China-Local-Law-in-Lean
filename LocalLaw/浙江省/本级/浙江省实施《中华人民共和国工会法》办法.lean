import Std

/- 《浙江省实施《中华人民共和国工会法》办法》
浙江省人民代表大会常务委员会 · 索引公布日 2023-09-28，施行日 2023-10-01
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b37af5e6921de
-/

namespace LocalLaw.«浙江省».«本级».«浙江省实施《中华人民共和国工会法》办法»

/- 原文
第十条　基层工会委员会每届任期三年或者五年。各级地方总工会委员会和产业工会委员会每届任期五年。
基层工会委员会任期届满应当按期换届。遇有特殊情况的，经上一级工会批准可以提前或者延期换届，延期时间一般不超过半年。
基层工会委员会每年至少组织召开一次会员大会或者会员代表大会，讨论决定工会工作的重大事项。
经三分之一以上的工会会员提议，可以临时召开会员大会或者会员代表大会。
-/

/- 基层工会临时召开会员大会或会员代表大会。以提议人数乘三比较会员总人数，包含正好三分之一的情形。模型限于人数大于零的基层工会。 -/
def mayCallTemporaryMeeting (members proposers : Nat) : Prop :=
  0 < members ∧ proposers ≤ members ∧ members ≤ 3 * proposers

theorem temporaryMeetingAtOneThird (n : Nat) (positive : 0 < n) :
    mayCallTemporaryMeeting (3 * n) n := by
  unfold mayCallTemporaryMeeting
  omega

example : mayCallTemporaryMeeting 12 4 := by
  unfold mayCallTemporaryMeeting
  decide

example : ¬ mayCallTemporaryMeeting 13 4 := by
  unfold mayCallTemporaryMeeting
  decide

/- 原文
第三十八条　建立工会组织的用人单位，应当按照每月全部职工工资总额的百分之二向工会拨缴当月的经费。未按规定拨缴或者逾期拨缴工会经费的，按日加收拖欠金额千分之五滞纳金。
各级工会应当按规定的比例向上级工会上缴经费。
企业、事业单位、社会组织拨缴的工会经费按照规定在税前列支。
用人单位按月拨缴的工会经费可以由税务机关代收。
-/

/- 已建立工会的用人单位月度经费和拖欠滞纳金。月经费按全部职工工资总额的百分之二计取。对拖欠金额恒定的期间，滞纳金按日以千分之五计取。结果用原金额单位的千分之一表示，以精确计算条文费率。 -/
def unionContributionInThousandths (wages : Nat) : Nat :=
  wages * 20

def unionLateChargeInThousandths (arrears days : Nat) : Nat :=
  arrears * days * 5

theorem tenDaysLateCharge (arrears : Nat) :
    unionLateChargeInThousandths arrears 10 = arrears * 50 := by
  unfold unionLateChargeInThousandths
  rw [Nat.mul_assoc]

example : unionContributionInThousandths 25000 = 500000 := by decide
example : unionContributionInThousandths 25000 ≠ 501000 := by decide
example : unionLateChargeInThousandths 2000 3 = 30000 := by decide

end LocalLaw.«浙江省».«本级».«浙江省实施《中华人民共和国工会法》办法»
