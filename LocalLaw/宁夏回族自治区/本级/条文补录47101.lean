import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016371379db84588
原文节选
第二十一条（节选）　应当按井控操作规程操作，
分项核对（规程适用）
-/
-- 仅译本条列明作业未遵循井控操作规程的情形，作业与合规事实由外部给定。
def appliesTo_0e915245e41b_21 (coveredOperation followsRequiredCode : Bool) : Bool :=
  coveredOperation && !followsRequiredCode
theorem rule_0e915245e41b_21 (coveredOperation followsRequiredCode : Bool) :
    appliesTo_0e915245e41b_21 coveredOperation followsRequiredCode = true ↔ coveredOperation = true ∧ followsRequiredCode = false := by
  simp [appliesTo_0e915245e41b_21]
example : appliesTo_0e915245e41b_21 true false = true := by decide
example : appliesTo_0e915245e41b_21 true true = false := by decide
example : appliesTo_0e915245e41b_21 false true = false := by decide
example : appliesTo_0e915245e41b_21 false false = false := by decide

end LocalLaw.Supplement
