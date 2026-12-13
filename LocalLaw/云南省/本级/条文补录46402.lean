import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《云南省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93c341820
原文节选
第八条（节选）　军事管理区是指国家采取严格措施予以保护的军事设施区域。
分项核对（军事管理区法定分类）
-/
-- 仅译第二句定义，国家保护类别和设施区域性质均由外部认定，不推断具体区域及其措施。
def appliesTo_e58606bd90ad_8 (militaryFacilityArea classifiedStrictProtection : Bool) : Bool :=
  militaryFacilityArea && classifiedStrictProtection
theorem rule_e58606bd90ad_8 (militaryFacilityArea classifiedStrictProtection : Bool) :
    appliesTo_e58606bd90ad_8 militaryFacilityArea classifiedStrictProtection = true ↔ militaryFacilityArea = true ∧ classifiedStrictProtection = true := by
  simp [appliesTo_e58606bd90ad_8]
example : appliesTo_e58606bd90ad_8 true true = true := by decide
example : appliesTo_e58606bd90ad_8 true false = false := by decide
example : appliesTo_e58606bd90ad_8 false true = false := by decide
example : appliesTo_e58606bd90ad_8 false false = false := by decide

end LocalLaw.Supplement
