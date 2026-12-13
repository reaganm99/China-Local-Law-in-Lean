import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《内蒙古自治区特种设备安全监察条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b7e242c1db7
原文节选
第三十五条（节选）　特种设备检验检测机构不得在规定的检验检测周期内对同一特种设备重复检验检测，特种设备生产、使用单位提出检验检测申请的除外。
同设备同周期重复检验的例外
-/
-- 核对重复检验禁令，生产或使用单位提出检验申请均排除一般禁令。
def appliesTo_9e1afc177b30_35 (inspectionBody sameEquipment withinCycle repeatInspection producerRequest userRequest : Bool) : Bool :=
  inspectionBody && sameEquipment && withinCycle && repeatInspection && !producerRequest && !userRequest
theorem rule_9e1afc177b30_35 : appliesTo_9e1afc177b30_35 true true true true false false = true ∧ appliesTo_9e1afc177b30_35 false true true true false false = false := by decide
example : appliesTo_9e1afc177b30_35 true true true true false false = true := by decide
example : appliesTo_9e1afc177b30_35 false true true true false false = false := by decide
example : appliesTo_9e1afc177b30_35 true false true true false false = false := by decide
example : appliesTo_9e1afc177b30_35 true true false true false false = false := by decide
example : appliesTo_9e1afc177b30_35 true true true false false false = false := by decide
example : appliesTo_9e1afc177b30_35 true true true true true false = false := by decide
example : appliesTo_9e1afc177b30_35 true true true true false true = false := by decide

end LocalLaw.Supplement
