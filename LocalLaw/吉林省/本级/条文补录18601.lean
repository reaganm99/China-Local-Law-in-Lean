import Std

/- 仅按本条指定的机关、会议、主体和程序判断下列局部条件。身份、适用条文、例外及事实由外部确认。
重新提出不保证列入议程。同等效力只比较相应解释与所解释法规的效力层级。
自动节选，待人工复核。 -/

namespace LocalLaw.Supplement

/- 《吉林省乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818996d8fa0189a0cbfbd20fac
原文节选
第三条（节选）　乡镇人民代表大会每届任期五年。
地方会议名义任期
-/
-- 仅核对本条指定的人民代表大会及名义任期五年，不推算具体起止日。
def check_337714c0de42_3 (specifiedCongress : Bool) (years : Nat) : Bool :=
  specifiedCongress && years == 5
theorem rule_337714c0de42_3 (c : Bool) (n : Nat) :
    check_337714c0de42_3 c n = true ↔ c = true ∧ n = 5 := by simp [check_337714c0de42_3]
example : check_337714c0de42_3 true 5 = true := rfl
example : check_337714c0de42_3 true 4 = false := rfl
example : check_337714c0de42_3 false 5 = false := rfl

/- 《吉林省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2becf2b53e5e
原文节选
第四十条（节选）　交付表决的议案，有修正案的，先表决修正案。
修正案优先表决
-/
-- 对交付表决且有修正案的议案，核对两次表决的先后次序。
def check_f38deb8c9401_40 (submitted hasAmendment amendmentVotedFirst : Bool) : Bool :=
  submitted && hasAmendment && amendmentVotedFirst
theorem rule_f38deb8c9401_40 (submitted hasAmendment amendmentVotedFirst : Bool) :
    check_f38deb8c9401_40 submitted hasAmendment amendmentVotedFirst = true ↔ submitted = true ∧ hasAmendment = true ∧ amendmentVotedFirst = true := by
  simp [check_f38deb8c9401_40, and_assoc]
example : check_f38deb8c9401_40 true true true = true := rfl
example : check_f38deb8c9401_40 false true true = false := rfl
example : check_f38deb8c9401_40 true false true = false := rfl
example : check_f38deb8c9401_40 true true false = false := rfl

/- 《吉林省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabdb536617e
原文节选
第六十四条（节选）　省人民代表大会代表在省人民代表大会各种会议上的发言和表决，不受法律追究。
代表发言表决范围
-/
-- 仅指相应代表或组成人员在指定会议上的发言或表决。
def check_d63fdf5fb53d_64 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) : Bool :=
  eligibleMember && inSpecifiedMeeting && speechOrVote
theorem rule_d63fdf5fb53d_64 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) :
    check_d63fdf5fb53d_64 eligibleMember inSpecifiedMeeting speechOrVote = true ↔ eligibleMember = true ∧ inSpecifiedMeeting = true ∧ speechOrVote = true := by
  simp [check_d63fdf5fb53d_64, and_assoc]
example : check_d63fdf5fb53d_64 true true true = true := rfl
example : check_d63fdf5fb53d_64 false true true = false := rfl
example : check_d63fdf5fb53d_64 true false true = false := rfl
example : check_d63fdf5fb53d_64 true true false = false := rfl

end LocalLaw.Supplement
