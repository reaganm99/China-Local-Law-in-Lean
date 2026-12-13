import Std

/- 仅按本条指定的机关、会议、主体和程序判断下列局部条件。身份、适用条文、例外及事实由外部确认。
重新提出不保证列入议程。同等效力只比较相应解释与所解释法规的效力层级。
自动节选，待人工复核。 -/

namespace LocalLaw.Supplement

/- 《陕西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f26d4ae386585
原文节选
第四十条（节选）　乡镇人民代表大会代表在本级人民代表大会会议上的发言和表决，不受法律追究。
代表发言表决范围
-/
-- 仅指相应代表或组成人员在指定会议上的发言或表决。
def check_3a51a5bc3d4f_40 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) : Bool :=
  eligibleMember && inSpecifiedMeeting && speechOrVote
theorem rule_3a51a5bc3d4f_40 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) :
    check_3a51a5bc3d4f_40 eligibleMember inSpecifiedMeeting speechOrVote = true ↔ eligibleMember = true ∧ inSpecifiedMeeting = true ∧ speechOrVote = true := by
  simp [check_3a51a5bc3d4f_40, and_assoc]
example : check_3a51a5bc3d4f_40 true true true = true := rfl
example : check_3a51a5bc3d4f_40 false true true = false := rfl
example : check_3a51a5bc3d4f_40 true false true = false := rfl
example : check_3a51a5bc3d4f_40 true true false = false := rfl

/- 《陕西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b6c278f3b97
原文节选
第四十三条（节选）　常务委员会组成人员在常务委员会会议上的发言和表决，不受法律追究。
代表发言表决范围
-/
-- 仅指相应代表或组成人员在指定会议上的发言或表决。
def check_52d9ef2a5f71_43 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) : Bool :=
  eligibleMember && inSpecifiedMeeting && speechOrVote
theorem rule_52d9ef2a5f71_43 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) :
    check_52d9ef2a5f71_43 eligibleMember inSpecifiedMeeting speechOrVote = true ↔ eligibleMember = true ∧ inSpecifiedMeeting = true ∧ speechOrVote = true := by
  simp [check_52d9ef2a5f71_43, and_assoc]
example : check_52d9ef2a5f71_43 true true true = true := rfl
example : check_52d9ef2a5f71_43 false true true = false := rfl
example : check_52d9ef2a5f71_43 true false true = false := rfl
example : check_52d9ef2a5f71_43 true true false = false := rfl

/- 《陕西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784a7c29756ba4
原文节选
第五十二条（节选）　代表在省人民代表大会各种会议上的发言和表决不受法律追究。
代表发言表决范围
-/
-- 仅指相应代表或组成人员在指定会议上的发言或表决。
def check_39dd36ea59f5_52 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) : Bool :=
  eligibleMember && inSpecifiedMeeting && speechOrVote
theorem rule_39dd36ea59f5_52 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) :
    check_39dd36ea59f5_52 eligibleMember inSpecifiedMeeting speechOrVote = true ↔ eligibleMember = true ∧ inSpecifiedMeeting = true ∧ speechOrVote = true := by
  simp [check_39dd36ea59f5_52, and_assoc]
example : check_39dd36ea59f5_52 true true true = true := rfl
example : check_39dd36ea59f5_52 false true true = false := rfl
example : check_39dd36ea59f5_52 true false true = false := rfl
example : check_39dd36ea59f5_52 true true false = false := rfl

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
原文节选
第四十七条（节选）　省人民代表大会常务委员会的法规解释同省地方性法规具有同等效力。
地方解释的效力层级
-/
-- 本条授权的解释与对应法规适用时，核对所记录效力层级是否一致。
def check_83bf6fcfef56_47 (authorized matchingLaw sameRank : Bool) : Bool :=
  authorized && matchingLaw && sameRank
theorem rule_83bf6fcfef56_47 (authorized matchingLaw sameRank : Bool) :
    check_83bf6fcfef56_47 authorized matchingLaw sameRank = true ↔ authorized = true ∧ matchingLaw = true ∧ sameRank = true := by
  simp [check_83bf6fcfef56_47, and_assoc]
example : check_83bf6fcfef56_47 true true true = true := rfl
example : check_83bf6fcfef56_47 false true true = false := rfl
example : check_83bf6fcfef56_47 true false true = false := rfl
example : check_83bf6fcfef56_47 true true false = false := rfl

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
原文节选
第五十五条（节选）　交付省人民代表大会及其常务委员会全体会议表决未获通过的法规案，如果提案人认为必须制定该地方性法规，可以按照本条例规定的程序重新提出，由主席团、常务委员会主任会议决定是否列入会议议程；
未通过议案重新提出
-/
-- 核对表决未通过、提案人认为必须制定及按规定程序再提的条件。后续议程决定另核。
def check_83bf6fcfef56_55 (failedVote proposerFindsNecessary prescribedProcedure : Bool) : Bool :=
  failedVote && proposerFindsNecessary && prescribedProcedure
theorem rule_83bf6fcfef56_55 (failedVote proposerFindsNecessary prescribedProcedure : Bool) :
    check_83bf6fcfef56_55 failedVote proposerFindsNecessary prescribedProcedure = true ↔ failedVote = true ∧ proposerFindsNecessary = true ∧ prescribedProcedure = true := by
  simp [check_83bf6fcfef56_55, and_assoc]
example : check_83bf6fcfef56_55 true true true = true := rfl
example : check_83bf6fcfef56_55 false true true = false := rfl
example : check_83bf6fcfef56_55 true false true = false := rfl
example : check_83bf6fcfef56_55 true true false = false := rfl

end LocalLaw.Supplement
