import Std

/- 仅按本条指定的机关、会议、主体和程序判断下列局部条件。身份、适用条文、例外及事实由外部确认。
重新提出不保证列入议程。同等效力只比较相应解释与所解释法规的效力层级。
自动节选，待人工复核。 -/

namespace LocalLaw.Supplement

/- 《长沙市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad87bed31c67
原文节选
第四十三条（节选）　常务委员会的地方性法规解释与地方性法规具有同等效力。
地方解释的效力层级
-/
-- 本条授权的解释与对应法规适用时，核对所记录效力层级是否一致。
def check_d3f3ca786257_43 (authorized matchingLaw sameRank : Bool) : Bool :=
  authorized && matchingLaw && sameRank
theorem rule_d3f3ca786257_43 (authorized matchingLaw sameRank : Bool) :
    check_d3f3ca786257_43 authorized matchingLaw sameRank = true ↔ authorized = true ∧ matchingLaw = true ∧ sameRank = true := by
  simp [check_d3f3ca786257_43, and_assoc]
example : check_d3f3ca786257_43 true true true = true := rfl
example : check_d3f3ca786257_43 false true true = false := rfl
example : check_d3f3ca786257_43 true false true = false := rfl
example : check_d3f3ca786257_43 true true false = false := rfl

/- 《长沙市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad87bed31c67
原文节选
第四十八条（节选）　交付市人民代表大会及其常务委员会全体会议表决未获得通过的地方性法规案，如果提案人认为必须制定该地方性法规，可以按照本条例规定的程序重新提出，由主席团、主任会议决定是否列入会议议程；
未通过议案重新提出
-/
-- 核对表决未通过、提案人认为必须制定及按规定程序再提的条件。后续议程决定另核。
def check_d3f3ca786257_48 (failedVote proposerFindsNecessary prescribedProcedure : Bool) : Bool :=
  failedVote && proposerFindsNecessary && prescribedProcedure
theorem rule_d3f3ca786257_48 (failedVote proposerFindsNecessary prescribedProcedure : Bool) :
    check_d3f3ca786257_48 failedVote proposerFindsNecessary prescribedProcedure = true ↔ failedVote = true ∧ proposerFindsNecessary = true ∧ prescribedProcedure = true := by
  simp [check_d3f3ca786257_48, and_assoc]
example : check_d3f3ca786257_48 true true true = true := rfl
example : check_d3f3ca786257_48 false true true = false := rfl
example : check_d3f3ca786257_48 true false true = false := rfl
example : check_d3f3ca786257_48 true true false = false := rfl

end LocalLaw.Supplement
