import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《内蒙古自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b75248a1d6d
原文节选
第三十九条（节选）　（三）受患者委托，按照本医疗机构医师处方应用煅、煨、炒、炙、烘、焙、漂、洗、泡、蒸、煮、烫、润、淬、水飞等中药传统工艺加工而成的制品。
内蒙古中药制剂管理的患者委托排除项
-/
-- 本条首句为「下列情形不作为医疗机构中药制剂管理」，仅核对受托、按本医疗机构医师处方及传统工艺条件，不作工艺判断。
def appliesTo_ee63266b09b3_39 (patientCommission prescriberAtSameInstitution traditionalProcess : Bool) : Bool :=
  patientCommission && prescriberAtSameInstitution && traditionalProcess
theorem rule_ee63266b09b3_39 : appliesTo_ee63266b09b3_39 true true true = true ∧ appliesTo_ee63266b09b3_39 false true true = false := by decide
example : appliesTo_ee63266b09b3_39 true true true = true := by decide
example : appliesTo_ee63266b09b3_39 false true true = false := by decide
example : appliesTo_ee63266b09b3_39 true false true = false := by decide
example : appliesTo_ee63266b09b3_39 true true false = false := by decide

end LocalLaw.Supplement
