import Std

/- 《苏州市节约用水条例》
苏州市人民代表大会常务委员会 · 索引公布日 2026-08-12，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a083ffb4012c00
-/

namespace LocalLaw.«江苏省».«苏州市».«苏州市节约用水条例»

/- 原文
第十条　节约用水实行居民生活用水和单位用水分类管理。
直接取用地下水、地表水和年使用公共供水一万立方米以上的单位（以下简称计划用水单位），实行计划用水管理；其他使用公共供水的单位和居民生活用水，实行定额用水管理。
本条例所称居民生活用水是指居民因日常生活需要在居住场所发生的用水，单位用水是指机关、团体、部队、企业和事业等单位在生产、经营、科研、教学、管理等过程中发生的用水。
-/

/- 单位计划用水管理的适用范围。直接取用地下水或地表水，或者年使用公共供水达到一万立方米的单位，实行计划用水管理。 -/
def waterPlanManagement (directGroundwater directSurfaceWater : Bool)
    (annualPublicCubicMetres : Nat) : Bool :=
  directGroundwater || directSurfaceWater || decide (10000 ≤ annualPublicCubicMetres)

theorem directSurfaceWaterTriggersPlanManagement (groundwater : Bool) (amount : Nat) :
    waterPlanManagement groundwater true amount = true := by
  cases groundwater <;> rfl

example : waterPlanManagement false false 10000 = true := by decide
example : waterPlanManagement false false 9999 = false := by decide
example : waterPlanManagement true false 0 = true := by decide

/- 原文
第二十条　本市建立用水审计制度。市、县级市（区）水行政主管部门应当对重点计划用水单位定期进行用水审计。超计划用水百分之三十以上的计划用水单位，应当接受水行政主管部门的用水审计，并根据审计结果采取提高用水效率的措施。
-/

/- 计划用水单位超计划用水的审计及整改。实际用水超计划达到百分之三十的计划用水单位，应接受审计并根据结果采取节水增效措施。以正的计划用水量计算超额比例。 -/
def overPlanAudit (plannedUnit : Bool) (planned actual : Nat) : Bool :=
  plannedUnit && decide (0 < planned) && decide (130 * planned ≤ 100 * actual)

theorem overPlanAuditRequiresPlannedUnit (planned actual : Nat) :
    overPlanAudit false planned actual = false := by
  rfl

example : overPlanAudit true 100 130 = true := by decide
example : overPlanAudit true 100 129 = false := by decide
example : overPlanAudit false 100 131 = false := by decide

end LocalLaw.«江苏省».«苏州市».«苏州市节约用水条例»
