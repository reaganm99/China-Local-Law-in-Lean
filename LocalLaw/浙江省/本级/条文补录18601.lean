import Std

/- 仅按本条指定的机关、会议、主体和程序判断下列局部条件。身份、适用条文、例外及事实由外部确认。
重新提出不保证列入议程。同等效力只比较相应解释与所解释法规的效力层级。
自动节选，待人工复核。 -/

namespace LocalLaw.Supplement

/- 《浙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684324215038b
原文节选
第三十九条（节选）　经主任会议决定提请常务委员会会议审议或者交由有关的专门委员会审议的质询案，在受质询机关答复前，提案人要求撤回的，经主任会议同意，对该质询案的审议即行终止。
撤回后终止审议或质询
-/
-- 只核对本条所列阶段内的撤回请求与有权主体同意。
def check_47248d851c8c_39 (beforeCutoff properMover withdrawalRequested authorizedAssent : Bool) : Bool :=
  beforeCutoff && properMover && withdrawalRequested && authorizedAssent
theorem rule_47248d851c8c_39 (beforeCutoff properMover withdrawalRequested authorizedAssent : Bool) :
    check_47248d851c8c_39 beforeCutoff properMover withdrawalRequested authorizedAssent = true ↔ beforeCutoff = true ∧ properMover = true ∧ withdrawalRequested = true ∧ authorizedAssent = true := by
  simp [check_47248d851c8c_39, and_assoc]
example : check_47248d851c8c_39 true true true true = true := rfl
example : check_47248d851c8c_39 false true true true = false := rfl
example : check_47248d851c8c_39 true false true true = false := rfl
example : check_47248d851c8c_39 true true false true = false := rfl
example : check_47248d851c8c_39 true true true false = false := rfl

/- 《浙江省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad
原文节选
第九十二条（节选）　省人民代表大会常务委员会的地方性法规解释同地方性法规具有同等效力。
地方解释的效力层级
-/
-- 本条授权的解释与对应法规适用时，核对所记录效力层级是否一致。
def check_c36d7bfedabb_92 (authorized matchingLaw sameRank : Bool) : Bool :=
  authorized && matchingLaw && sameRank
theorem rule_c36d7bfedabb_92 (authorized matchingLaw sameRank : Bool) :
    check_c36d7bfedabb_92 authorized matchingLaw sameRank = true ↔ authorized = true ∧ matchingLaw = true ∧ sameRank = true := by
  simp [check_c36d7bfedabb_92, and_assoc]
example : check_c36d7bfedabb_92 true true true = true := rfl
example : check_c36d7bfedabb_92 false true true = false := rfl
example : check_c36d7bfedabb_92 true false true = false := rfl
example : check_c36d7bfedabb_92 true true false = false := rfl

end LocalLaw.Supplement
