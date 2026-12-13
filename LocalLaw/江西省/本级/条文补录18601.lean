import Std

/- 仅按本条指定的机关、会议、主体和程序判断下列局部条件。身份、适用条文、例外及事实由外部确认。
重新提出不保证列入议程。同等效力只比较相应解释与所解释法规的效力层级。
自动节选，待人工复核。 -/

namespace LocalLaw.Supplement

/- 《江西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018369ab06791091
原文节选
第三条（节选）　乡镇人民代表大会每届任期五年。
地方会议名义任期
-/
-- 仅核对本条指定的人民代表大会及名义任期五年，不推算具体起止日。
def check_7056a9596333_3 (specifiedCongress : Bool) (years : Nat) : Bool :=
  specifiedCongress && years == 5
theorem rule_7056a9596333_3 (c : Bool) (n : Nat) :
    check_7056a9596333_3 c n = true ↔ c = true ∧ n = 5 := by simp [check_7056a9596333_3]
example : check_7056a9596333_3 true 5 = true := rfl
example : check_7056a9596333_3 true 4 = false := rfl
example : check_7056a9596333_3 false 5 = false := rfl

/- 《江西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ae10f1a40
原文节选
第三十条（节选）　常务委员会组成人员在常务委员会各种会议上的发言与表决不受法律追究。
代表发言表决范围
-/
-- 仅指相应代表或组成人员在指定会议上的发言或表决。
def check_5b9d75f7c1e4_30 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) : Bool :=
  eligibleMember && inSpecifiedMeeting && speechOrVote
theorem rule_5b9d75f7c1e4_30 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) :
    check_5b9d75f7c1e4_30 eligibleMember inSpecifiedMeeting speechOrVote = true ↔ eligibleMember = true ∧ inSpecifiedMeeting = true ∧ speechOrVote = true := by
  simp [check_5b9d75f7c1e4_30, and_assoc]
example : check_5b9d75f7c1e4_30 true true true = true := rfl
example : check_5b9d75f7c1e4_30 false true true = false := rfl
example : check_5b9d75f7c1e4_30 true false true = false := rfl
example : check_5b9d75f7c1e4_30 true true false = false := rfl

/- 《江西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b3e951a97
原文节选
第六十一条（节选）　省人民代表大会代表在省人民代表大会各种会议上的发言和表决，不受法律追究。
代表发言表决范围
-/
-- 仅指相应代表或组成人员在指定会议上的发言或表决。
def check_c00bf9c04d49_61 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) : Bool :=
  eligibleMember && inSpecifiedMeeting && speechOrVote
theorem rule_c00bf9c04d49_61 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) :
    check_c00bf9c04d49_61 eligibleMember inSpecifiedMeeting speechOrVote = true ↔ eligibleMember = true ∧ inSpecifiedMeeting = true ∧ speechOrVote = true := by
  simp [check_c00bf9c04d49_61, and_assoc]
example : check_c00bf9c04d49_61 true true true = true := rfl
example : check_c00bf9c04d49_61 false true true = false := rfl
example : check_c00bf9c04d49_61 true false true = false := rfl
example : check_c00bf9c04d49_61 true true false = false := rfl

/- 《江西省立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f19f7e73062
原文节选
第七十一条（节选）　省人民代表大会常务委员会和设区的市的人民代表大会常务委员会的法规解释同地方性法规具有同等效力。
地方解释的效力层级
-/
-- 本条授权的解释与对应法规适用时，核对所记录效力层级是否一致。
def check_797d3d25c0f4_71 (authorized matchingLaw sameRank : Bool) : Bool :=
  authorized && matchingLaw && sameRank
theorem rule_797d3d25c0f4_71 (authorized matchingLaw sameRank : Bool) :
    check_797d3d25c0f4_71 authorized matchingLaw sameRank = true ↔ authorized = true ∧ matchingLaw = true ∧ sameRank = true := by
  simp [check_797d3d25c0f4_71, and_assoc]
example : check_797d3d25c0f4_71 true true true = true := rfl
example : check_797d3d25c0f4_71 false true true = false := rfl
example : check_797d3d25c0f4_71 true false true = false := rfl
example : check_797d3d25c0f4_71 true true false = false := rfl

end LocalLaw.Supplement
