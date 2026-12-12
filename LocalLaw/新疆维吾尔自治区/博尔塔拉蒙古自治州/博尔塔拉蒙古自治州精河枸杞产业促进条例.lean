import Std

/- 《博尔塔拉蒙古自治州精河枸杞产业促进条例》
博尔塔拉蒙古自治州人民代表大会常务委员会 · 索引公布日 2022-12-08，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff80818186024df301861150f7de6af6
-/

namespace LocalLaw.«新疆维吾尔自治区».«博尔塔拉蒙古自治州».«博尔塔拉蒙古自治州精河枸杞产业促进条例»

/- 原文
第八条　自治州人民政府应当组织林业和草原、农业农村主管部门和有关县（市）人民政府编制精河枸杞产业发展方案，并向社会公布。
精河枸杞产业发展方案应当包括发展目标、具体措施、扶持政策等内容，并符合国土空间规划、生态环境保护规划等的要求。
-/

/- 精河枸杞产业发展方案的公布、列明内容与规划约束。产业发展方案须向社会公布，须包括发展目标、具体措施和扶持政策，且须符合国土空间规划、生态环境保护规划等要求。仅检查列明的事项。 -/
abbrev PlanCompliant (published hasGoals hasMeasures hasSupportPolicies
    conformsToSpatialPlan conformsToEnvironmentalPlan : Bool) : Prop :=
  published = true ∧ hasGoals = true ∧ hasMeasures = true ∧ hasSupportPolicies = true ∧
    conformsToSpatialPlan = true ∧ conformsToEnvironmentalPlan = true

theorem unpublished_plan_fails : ¬ PlanCompliant false true true true true true := by
  decide

example : PlanCompliant true true true true true true := by decide
example : ¬ PlanCompliant true true true false true true := by decide

/- 原文
第三十六条　精河枸杞区域公用品牌持有者应当严格执行准入管理规范，提升产品外在形态、内在品质、包装标识的统一性，定期评估授权对象的品牌使用情况，并对授权对象进行动态调整。
鼓励精河枸杞生产经营主体申请使用精河枸杞区域公用品牌。禁止未经授权或者违反管理规范使用精河枸杞区域公用品牌。
-/

/- 第二款区域公用品牌使用禁令。使用精河枸杞区域公用品牌，未经授权或者违反管理规范即属于该款所禁止的使用。 -/
abbrev BrandUseProhibited (usesBrand authorized compliesWithRules : Bool) : Prop :=
  usesBrand = true ∧ (authorized = false ∨ compliesWithRules = false)

theorem authorization_does_not_cure_noncompliance :
    BrandUseProhibited true true false :=
  ⟨rfl, Or.inr rfl⟩

example : BrandUseProhibited true false true := by decide
example : ¬ BrandUseProhibited true true true := by decide

end LocalLaw.«新疆维吾尔自治区».«博尔塔拉蒙古自治州».«博尔塔拉蒙古自治州精河枸杞产业促进条例»
