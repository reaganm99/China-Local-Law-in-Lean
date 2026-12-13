import Std

/- 仅按本条指定的机关、会议、主体和程序判断下列局部条件。身份、适用条文、例外及事实由外部确认。
重新提出不保证列入议程。同等效力只比较相应解释与所解释法规的效力层级。
自动节选，待人工复核。 -/

namespace LocalLaw.Supplement

/- 《黑龙江省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c77014cf2
原文节选
第五条（节选）　乡镇人民代表大会每届任期五年。
地方会议名义任期
-/
-- 仅核对本条指定的人民代表大会及名义任期五年，不推算具体起止日。
def check_a5e50f10c443_5 (specifiedCongress : Bool) (years : Nat) : Bool :=
  specifiedCongress && years == 5
theorem rule_a5e50f10c443_5 (c : Bool) (n : Nat) :
    check_a5e50f10c443_5 c n = true ↔ c = true ∧ n = 5 := by simp [check_a5e50f10c443_5]
example : check_a5e50f10c443_5 true 5 = true := rfl
example : check_a5e50f10c443_5 true 4 = false := rfl
example : check_a5e50f10c443_5 false 5 = false := rfl

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第九十五条（节选）　常务委员会的地方性法规解释同地方性法规具有同等效力。
地方解释的效力层级
-/
-- 本条授权的解释与对应法规适用时，核对所记录效力层级是否一致。
def check_56ec4f7d4708_95 (authorized matchingLaw sameRank : Bool) : Bool :=
  authorized && matchingLaw && sameRank
theorem rule_56ec4f7d4708_95 (authorized matchingLaw sameRank : Bool) :
    check_56ec4f7d4708_95 authorized matchingLaw sameRank = true ↔ authorized = true ∧ matchingLaw = true ∧ sameRank = true := by
  simp [check_56ec4f7d4708_95, and_assoc]
example : check_56ec4f7d4708_95 true true true = true := rfl
example : check_56ec4f7d4708_95 false true true = false := rfl
example : check_56ec4f7d4708_95 true false true = false := rfl
example : check_56ec4f7d4708_95 true true false = false := rfl

/- 《黑龙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894937b9952116
原文节选
第五十二条（节选）　交付表决的议案，有修正案的，先表决修正案。
修正案优先表决
-/
-- 对交付表决且有修正案的议案，核对两次表决的先后次序。
def check_7e6495edd671_52 (submitted hasAmendment amendmentVotedFirst : Bool) : Bool :=
  submitted && hasAmendment && amendmentVotedFirst
theorem rule_7e6495edd671_52 (submitted hasAmendment amendmentVotedFirst : Bool) :
    check_7e6495edd671_52 submitted hasAmendment amendmentVotedFirst = true ↔ submitted = true ∧ hasAmendment = true ∧ amendmentVotedFirst = true := by
  simp [check_7e6495edd671_52, and_assoc]
example : check_7e6495edd671_52 true true true = true := rfl
example : check_7e6495edd671_52 false true true = false := rfl
example : check_7e6495edd671_52 true false true = false := rfl
example : check_7e6495edd671_52 true true false = false := rfl

/- 《黑龙江省县、乡两级人民代表大会代表选举工作实施细则》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017704d3a4801b2e
原文节选
第三条（节选）　县、乡两级人民代表大会每届任期五年。
地方会议名义任期
-/
-- 仅核对本条指定的人民代表大会及名义任期五年，不推算具体起止日。
def check_187968d4aeae_3 (specifiedCongress : Bool) (years : Nat) : Bool :=
  specifiedCongress && years == 5
theorem rule_187968d4aeae_3 (c : Bool) (n : Nat) :
    check_187968d4aeae_3 c n = true ↔ c = true ∧ n = 5 := by simp [check_187968d4aeae_3]
example : check_187968d4aeae_3 true 5 = true := rfl
example : check_187968d4aeae_3 true 4 = false := rfl
example : check_187968d4aeae_3 false 5 = false := rfl

/- 《黑龙江省地方各级人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e871e340c4403
原文节选
第三十七条（节选）　代表在人民代表大会各种会议上的发言和表决，不受法律追究。
代表发言表决范围
-/
-- 仅指相应代表或组成人员在指定会议上的发言或表决。
def check_84ad85b43a94_37 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) : Bool :=
  eligibleMember && inSpecifiedMeeting && speechOrVote
theorem rule_84ad85b43a94_37 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) :
    check_84ad85b43a94_37 eligibleMember inSpecifiedMeeting speechOrVote = true ↔ eligibleMember = true ∧ inSpecifiedMeeting = true ∧ speechOrVote = true := by
  simp [check_84ad85b43a94_37, and_assoc]
example : check_84ad85b43a94_37 true true true = true := rfl
example : check_84ad85b43a94_37 false true true = false := rfl
example : check_84ad85b43a94_37 true false true = false := rfl
example : check_84ad85b43a94_37 true true false = false := rfl

end LocalLaw.Supplement
