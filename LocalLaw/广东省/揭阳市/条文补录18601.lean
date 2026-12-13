import Std

/- 仅按本条指定的机关、会议、主体和程序判断下列局部条件。身份、适用条文、例外及事实由外部确认。
重新提出不保证列入议程。同等效力只比较相应解释与所解释法规的效力层级。
自动节选，待人工复核。 -/

namespace LocalLaw.Supplement

/- 《揭阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd74d31bd404d
原文节选
第三十七条（节选）　交付市人民代表大会全体会议表决未获得通过的地方性法规案，如果提案人认为必须制定该法规，可以按照法定程序重新提出，由主席团决定是否列入会议议程。
未通过议案重新提出
-/
-- 核对表决未通过、提案人认为必须制定及按规定程序再提的条件。后续议程决定另核。
def check_7c8889f3aa24_37 (failedVote proposerFindsNecessary prescribedProcedure : Bool) : Bool :=
  failedVote && proposerFindsNecessary && prescribedProcedure
theorem rule_7c8889f3aa24_37 (failedVote proposerFindsNecessary prescribedProcedure : Bool) :
    check_7c8889f3aa24_37 failedVote proposerFindsNecessary prescribedProcedure = true ↔ failedVote = true ∧ proposerFindsNecessary = true ∧ prescribedProcedure = true := by
  simp [check_7c8889f3aa24_37, and_assoc]
example : check_7c8889f3aa24_37 true true true = true := rfl
example : check_7c8889f3aa24_37 false true true = false := rfl
example : check_7c8889f3aa24_37 true false true = false := rfl
example : check_7c8889f3aa24_37 true true false = false := rfl

/- 《揭阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd74d31bd404d
原文节选
第六十四条（节选）　交付市人民代表大会常务委员会全体会议表决未获得通过的地方性法规案，提案人认为必须制定该法规的，可以按照法定程序重新提出，由主任会议决定是否列入会议议程。
未通过议案重新提出
-/
-- 核对表决未通过、提案人认为必须制定及按规定程序再提的条件。后续议程决定另核。
def check_7c8889f3aa24_64 (failedVote proposerFindsNecessary prescribedProcedure : Bool) : Bool :=
  failedVote && proposerFindsNecessary && prescribedProcedure
theorem rule_7c8889f3aa24_64 (failedVote proposerFindsNecessary prescribedProcedure : Bool) :
    check_7c8889f3aa24_64 failedVote proposerFindsNecessary prescribedProcedure = true ↔ failedVote = true ∧ proposerFindsNecessary = true ∧ prescribedProcedure = true := by
  simp [check_7c8889f3aa24_64, and_assoc]
example : check_7c8889f3aa24_64 true true true = true := rfl
example : check_7c8889f3aa24_64 false true true = false := rfl
example : check_7c8889f3aa24_64 true false true = false := rfl
example : check_7c8889f3aa24_64 true true false = false := rfl

end LocalLaw.Supplement
