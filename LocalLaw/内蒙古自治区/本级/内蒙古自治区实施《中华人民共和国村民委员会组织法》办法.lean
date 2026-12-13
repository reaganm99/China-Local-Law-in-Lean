import Std

/- 《内蒙古自治区实施《中华人民共和国村民委员会组织法》办法》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2020-07-23，施行日 2020-07-23
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b62ba69060ac7
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区实施《中华人民共和国村民委员会组织法》办法»

/- 原文
第六条　嘎查村民委员会由主任、副主任和委员共三至七人组成。具体职数由苏木、乡、民族乡、镇人民政府根据嘎查村实际情况提出，经嘎查村民会议或者嘎查村民代表会议讨论决定。
嘎查村民委员会成员中，应当有妇女成员，多民族居住的嘎查村应当有人数较少的民族的成员。
嘎查村民委员会成员之间不得有近亲属关系，嘎查村民委员会主任及其近亲属不得兼任本嘎查村的财务工作。
对嘎查村民委员会成员，根据工作情况，给予适当补贴。
-/

/- 嘎查村民委员会成员组成。核对成员人数、妇女成员及多民族村的较少人数民族代表条件。 -/
def compositionChecks (members : Nat) (hasWoman multiEthnic hasMinorityMember : Bool) : Prop :=
  3 ≤ members ∧ members ≤ 7 ∧ hasWoman = true ∧
    (multiEthnic = true → hasMinorityMember = true)

theorem minorityMemberRequired {members : Nat}
    {hasWoman hasMinorityMember : Bool}
    (h : compositionChecks members hasWoman true hasMinorityMember) :
    hasMinorityMember = true :=
  h.2.2.2 rfl

example : compositionChecks 7 true true true := by unfold compositionChecks; decide
example : ¬ compositionChecks 8 true false false := by unfold compositionChecks; decide
example : ¬ compositionChecks 3 true true false := by unfold compositionChecks; decide

/- 原文
第三十二条　每次选举收回的选票，等于或者少于发出的选票，选举有效。
每一选票所选的名额，等于或者少于应选人数的有效；多于应选人数的为废票。填写的选票部分无法辨认的，无法辨认的部分无效；全部无法辨认的，全部无效。废票和无效票应当经嘎查村民选举委员会过半数成员确认。
-/

/- 收回选票、选票名额及确认票数。分别核对收回选票数、单张选票所选名额，以及废票和无效票的确认票数。 -/
def withinIssuedBallots (returned issued : Nat) : Prop := returned ≤ issued

def withinSeatLimit (choices seats : Nat) : Prop := choices ≤ seats

def confirmedByMajority (confirmed members : Nat) : Prop :=
  confirmed ≤ members ∧ members < 2 * confirmed

theorem halfDoesNotConfirm (confirmed members : Nat)
    (h : 2 * confirmed = members) : ¬ confirmedByMajority confirmed members := by
  intro valid
  exact (Nat.lt_irrefl members) (h ▸ valid.2)

example : withinIssuedBallots 40 40 ∧ withinSeatLimit 5 5 ∧ confirmedByMajority 3 5 := by
  unfold withinIssuedBallots withinSeatLimit confirmedByMajority
  decide
example : ¬ withinIssuedBallots 41 40 ∧ ¬ withinSeatLimit 6 5 ∧ ¬ confirmedByMajority 3 6 := by
  unfold withinIssuedBallots withinSeatLimit confirmedByMajority
  decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区实施《中华人民共和国村民委员会组织法》办法»
