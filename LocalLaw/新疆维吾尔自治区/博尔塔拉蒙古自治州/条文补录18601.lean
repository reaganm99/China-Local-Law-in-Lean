import Std

/- 仅按本条指定的机关、会议、主体和程序判断下列局部条件。身份、适用条文、例外及事实由外部确认。
重新提出不保证列入议程。同等效力只比较相应解释与所解释法规的效力层级。
自动节选，待人工复核。 -/

namespace LocalLaw.Supplement

/- 《博尔塔拉蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce7c2f191952
原文节选
第四十四条（节选）　经常务委员会全体会议表决未获得通过的法规案，如果提案人认为必须制定该法规，可以按照本章规定的程序重新提出。
未通过议案重新提出
-/
-- 核对表决未通过、提案人认为必须制定及按规定程序再提的条件。后续议程决定另核。
def check_1d541eeecafa_44 (failedVote proposerFindsNecessary prescribedProcedure : Bool) : Bool :=
  failedVote && proposerFindsNecessary && prescribedProcedure
theorem rule_1d541eeecafa_44 (failedVote proposerFindsNecessary prescribedProcedure : Bool) :
    check_1d541eeecafa_44 failedVote proposerFindsNecessary prescribedProcedure = true ↔ failedVote = true ∧ proposerFindsNecessary = true ∧ prescribedProcedure = true := by
  simp [check_1d541eeecafa_44, and_assoc]
example : check_1d541eeecafa_44 true true true = true := rfl
example : check_1d541eeecafa_44 false true true = false := rfl
example : check_1d541eeecafa_44 true false true = false := rfl
example : check_1d541eeecafa_44 true true false = false := rfl

/- 《博尔塔拉蒙古自治州人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aa973782e91
原文节选
第四十条（节选）　质询案未作答复前，提案人要求撤回的，经主任会议同意，对该质询案的审议即行终止。
撤回后终止审议或质询
-/
-- 只核对本条所列阶段内的撤回请求与有权主体同意。
def check_f49b044c4245_40 (beforeCutoff properMover withdrawalRequested authorizedAssent : Bool) : Bool :=
  beforeCutoff && properMover && withdrawalRequested && authorizedAssent
theorem rule_f49b044c4245_40 (beforeCutoff properMover withdrawalRequested authorizedAssent : Bool) :
    check_f49b044c4245_40 beforeCutoff properMover withdrawalRequested authorizedAssent = true ↔ beforeCutoff = true ∧ properMover = true ∧ withdrawalRequested = true ∧ authorizedAssent = true := by
  simp [check_f49b044c4245_40, and_assoc]
example : check_f49b044c4245_40 true true true true = true := rfl
example : check_f49b044c4245_40 false true true true = false := rfl
example : check_f49b044c4245_40 true false true true = false := rfl
example : check_f49b044c4245_40 true true false true = false := rfl
example : check_f49b044c4245_40 true true true false = false := rfl

end LocalLaw.Supplement
