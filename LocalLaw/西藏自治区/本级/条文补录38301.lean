import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《西藏自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802e88e4488
原文节选
第二十二条（节选）　特级教师、获得国家和自治区有突出贡献专家称号的教师，除享受国家和自治区规定的有关待遇外，每年加发一个月政府特殊津贴。
年度政府特殊津贴加发对象
-/
-- 专家称号按原文国家和自治区规定认定，仅核对每年加发一个月津贴的对象。
def appliesTo_6ebbc5830e5a_22 (teacher specialGrade recognizedExpert : Bool) : Bool :=
  teacher && (specialGrade || recognizedExpert)
theorem rule_6ebbc5830e5a_22 : appliesTo_6ebbc5830e5a_22 true false true = true ∧ appliesTo_6ebbc5830e5a_22 false false true = false := by decide
example : appliesTo_6ebbc5830e5a_22 true false true = true := by decide
example : appliesTo_6ebbc5830e5a_22 true true false = true := by decide
example : appliesTo_6ebbc5830e5a_22 false false true = false := by decide
example : appliesTo_6ebbc5830e5a_22 true false false = false := by decide

end LocalLaw.Supplement
