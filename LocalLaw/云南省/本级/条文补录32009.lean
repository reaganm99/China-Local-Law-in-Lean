import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《云南省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93c341820
原文节选
第六条（节选）　禁止任何组织或者个人
地方分句所列主体与事项类别
-/
def participants_e58606bd90ad_6 : List String := ["组织", "个人"]
def inClass_e58606bd90ad_6 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_e58606bd90ad_6)
def roleFor_e58606bd90ad_6 (p q e : Bool) (cat : String) : Option String :=
  if inClass_e58606bd90ad_6 p q e cat then some "禁止事项" else none
theorem rule_e58606bd90ad_6 (p q e : Bool) (cat : String) :
    roleFor_e58606bd90ad_6 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_e58606bd90ad_6 := by
  simp [roleFor_e58606bd90ad_6, inClass_e58606bd90ad_6, and_assoc]
example : roleFor_e58606bd90ad_6 true true false "组织" = some "禁止事项" := by decide
example : roleFor_e58606bd90ad_6 true true false "个人" = some "禁止事项" := by decide
example : roleFor_e58606bd90ad_6 true true false "未列入的其他类别" = none := by decide
example : roleFor_e58606bd90ad_6 true false false "组织" = none := by decide
example : roleFor_e58606bd90ad_6 true true true "组织" = none := by decide

/- 《云南省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93c341820
原文节选
第二十条（节选）　组织或者个人不得
地方分句所列主体与事项类别
-/
def participants_e58606bd90ad_20 : List String := ["组织", "个人"]
def inClass_e58606bd90ad_20 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_e58606bd90ad_20)
def roleFor_e58606bd90ad_20 (p q e : Bool) (cat : String) : Option String :=
  if inClass_e58606bd90ad_20 p q e cat then some "禁止事项" else none
theorem rule_e58606bd90ad_20 (p q e : Bool) (cat : String) :
    roleFor_e58606bd90ad_20 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_e58606bd90ad_20 := by
  simp [roleFor_e58606bd90ad_20, inClass_e58606bd90ad_20, and_assoc]
example : roleFor_e58606bd90ad_20 true true false "组织" = some "禁止事项" := by decide
example : roleFor_e58606bd90ad_20 true true false "个人" = some "禁止事项" := by decide
example : roleFor_e58606bd90ad_20 true true false "未列入的其他类别" = none := by decide
example : roleFor_e58606bd90ad_20 true false false "组织" = none := by decide
example : roleFor_e58606bd90ad_20 true true true "组织" = none := by decide

end LocalLaw.Supplement
