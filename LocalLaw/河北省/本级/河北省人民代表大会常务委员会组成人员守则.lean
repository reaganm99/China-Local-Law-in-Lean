import Std

/- 《河北省人民代表大会常务委员会组成人员守则》
河北省人民代表大会常务委员会 · 索引公布日 2018-05-31，施行日 2018-05-31
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164e9ad8a120881
-/

namespace LocalLaw.«河北省».«本级».«河北省人民代表大会常务委员会组成人员守则»

/- 原文
第十三条　担任省人民代表大会专门委员会主任委员、副主任委员、委员的常务委员会组成人员，应当积极参加专门委员会的活动，遵守专门委员会的工作规则和制度。其他常务委员会组成人员应当按照常务委员会的工作安排，积极参与有关工作委员会的工作，遵守有关工作规则和制度。
-/

/- 两类常务委员会组成人员的参与和守规义务。担任专门委员会职务者适用专门委员会活动及规则义务，其他人员按安排参与工作委员会工作并遵守有关规则。 -/
def committeeDutiesMet (holdsSpecialCommitteeRole attendsSpecialWork followsSpecialRules
    attendsAssignedWork followsWorkRules : Bool) : Bool :=
  if holdsSpecialCommitteeRole then attendsSpecialWork && followsSpecialRules
  else attendsAssignedWork && followsWorkRules

theorem participationAloneInsufficient (holdsSpecialCommitteeRole : Bool) :
    committeeDutiesMet holdsSpecialCommitteeRole true false true false = false := by
  cases holdsSpecialCommitteeRole <;> rfl

example : committeeDutiesMet true true true false false = true := rfl
example : committeeDutiesMet false true true false true = false := rfl

/- 原文
第十九条　常务委员会组成人员未请假或者请假未经批准缺席常务委员会会议，以及一年内不能保证至少参加两次常务委员会执法检查、视察、调查研究活动的，应当向主任会议作出书面检查，由主任会议研究提出处理意见；情节严重的，建议按照有关程序辞去常务委员会组成人员职务。
-/

/- 须向主任会议作出书面检查的情形。未经批准缺席常务委员会会议，或者年度相关活动参加不足两次，触发书面检查。 -/
def writtenSelfReviewRequired (absent leaveApproved : Bool) (annualActivityCount : Nat) : Bool :=
  (absent && !leaveApproved) || decide (annualActivityCount < 2)

theorem unapprovedAbsenceTriggersReviewAtMinimum :
    writtenSelfReviewRequired true false 2 = true := rfl

example : writtenSelfReviewRequired false false 1 = true := rfl
example : writtenSelfReviewRequired true true 2 = false := rfl

end LocalLaw.«河北省».«本级».«河北省人民代表大会常务委员会组成人员守则»
