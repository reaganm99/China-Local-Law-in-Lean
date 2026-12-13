import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce8a39ebb63f1
原文节选
第三十二条（节选）　宗教活动场所可以依法兴办自养事业，其收入应当用于与本场所宗旨相符的活动。
自养事业的收入用途
-/
-- 只核对自养收入用于与本场所宗旨相符的活动。
def appliesTo_bffa01816302_32 (religiousVenue lawfulSelfSupport incomeFromBusiness consistentPurpose : Bool) : Bool :=
  religiousVenue && lawfulSelfSupport && incomeFromBusiness && consistentPurpose
theorem rule_bffa01816302_32 : appliesTo_bffa01816302_32 true true true true = true ∧ appliesTo_bffa01816302_32 false true true true = false := by decide
example : appliesTo_bffa01816302_32 true true true true = true := by decide
example : appliesTo_bffa01816302_32 false true true true = false := by decide
example : appliesTo_bffa01816302_32 true false true true = false := by decide
example : appliesTo_bffa01816302_32 true true false true = false := by decide
example : appliesTo_bffa01816302_32 true true true false = false := by decide

end LocalLaw.Supplement
