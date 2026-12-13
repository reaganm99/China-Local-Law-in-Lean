import Std

/- 仅按本条指定的机关、会议、主体和程序判断下列局部条件。身份、适用条文、例外及事实由外部确认。
重新提出不保证列入议程。同等效力只比较相应解释与所解释法规的效力层级。
自动节选，待人工复核。 -/

namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186113af40c4d6f
原文节选
第四十条（节选）　质询案未作答复前，提案人要求撤回的，经主任会议同意，对该质询案的审议即行终止。
撤回后终止审议或质询
-/
-- 只核对本条所列阶段内的撤回请求与有权主体同意。
def check_f9fdba8a2601_40 (beforeCutoff properMover withdrawalRequested authorizedAssent : Bool) : Bool :=
  beforeCutoff && properMover && withdrawalRequested && authorizedAssent
theorem rule_f9fdba8a2601_40 (beforeCutoff properMover withdrawalRequested authorizedAssent : Bool) :
    check_f9fdba8a2601_40 beforeCutoff properMover withdrawalRequested authorizedAssent = true ↔ beforeCutoff = true ∧ properMover = true ∧ withdrawalRequested = true ∧ authorizedAssent = true := by
  simp [check_f9fdba8a2601_40, and_assoc]
example : check_f9fdba8a2601_40 true true true true = true := rfl
example : check_f9fdba8a2601_40 false true true true = false := rfl
example : check_f9fdba8a2601_40 true false true true = false := rfl
example : check_f9fdba8a2601_40 true true false true = false := rfl
example : check_f9fdba8a2601_40 true true true false = false := rfl

end LocalLaw.Supplement
