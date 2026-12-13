import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《武汉市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5ec67acc4e46
原文节选
第四十二条（节选）　禁止任何单位和个人
地方分句所列主体与事项类别
-/
def participants_91bbf04d9f30_42 : List String := ["单位", "个人"]
def inClass_91bbf04d9f30_42 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_91bbf04d9f30_42)
def roleFor_91bbf04d9f30_42 (p q e : Bool) (cat : String) : Option String :=
  if inClass_91bbf04d9f30_42 p q e cat then some "禁止事项" else none
theorem rule_91bbf04d9f30_42 (p q e : Bool) (cat : String) :
    roleFor_91bbf04d9f30_42 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_91bbf04d9f30_42 := by
  simp [roleFor_91bbf04d9f30_42, inClass_91bbf04d9f30_42, and_assoc]
example : roleFor_91bbf04d9f30_42 true true false "单位" = some "禁止事项" := by decide
example : roleFor_91bbf04d9f30_42 true true false "个人" = some "禁止事项" := by decide
example : roleFor_91bbf04d9f30_42 true true false "未列入的其他类别" = none := by decide
example : roleFor_91bbf04d9f30_42 true false false "单位" = none := by decide
example : roleFor_91bbf04d9f30_42 true true true "单位" = none := by decide

/- 《武汉市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ab3de4bed
原文节选
第二十二条（节选）　公民、法人和其他组织
按并列称谓核对人员和机关范围
-/
def participants_be3d90d59304_22 : List String := ["公民", "法人", "其他组织"]
def inClass_be3d90d59304_22 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_be3d90d59304_22)
def roleFor_be3d90d59304_22 (p q e : Bool) (cat : String) : Option String :=
  if inClass_be3d90d59304_22 p q e cat then some "原文并列范围" else none
theorem rule_be3d90d59304_22 (p q e : Bool) (cat : String) :
    roleFor_be3d90d59304_22 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_be3d90d59304_22 := by
  simp [roleFor_be3d90d59304_22, inClass_be3d90d59304_22, and_assoc]
example : roleFor_be3d90d59304_22 true true false "公民" = some "原文并列范围" := by decide
example : roleFor_be3d90d59304_22 true true false "其他组织" = some "原文并列范围" := by decide
example : roleFor_be3d90d59304_22 true true false "未列入的其他类别" = none := by decide
example : roleFor_be3d90d59304_22 true false false "公民" = none := by decide
example : roleFor_be3d90d59304_22 true true true "公民" = none := by decide

end LocalLaw.Supplement
