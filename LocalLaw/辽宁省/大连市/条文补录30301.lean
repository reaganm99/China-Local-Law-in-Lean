import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《大连市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec01821a8ec69a7f6e
原文节选
第十八条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_24e467591258_18 : List String := ["单位", "个人"]
def inClass_24e467591258_18 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_24e467591258_18)
def roleFor_24e467591258_18 (p q e : Bool) (cat : String) : Option String :=
  if inClass_24e467591258_18 p q e cat then some "原文并列范围" else none
theorem rule_24e467591258_18 (p q e : Bool) (cat : String) :
    roleFor_24e467591258_18 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_24e467591258_18 := by
  simp [roleFor_24e467591258_18, inClass_24e467591258_18, and_assoc]
example : roleFor_24e467591258_18 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_24e467591258_18 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_24e467591258_18 true true false "未列入的其他类别" = none := by decide
example : roleFor_24e467591258_18 true false false "单位" = none := by decide
example : roleFor_24e467591258_18 true true true "单位" = none := by decide

/- 《大连市旅游条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f01821a90fae40a98
原文节选
第三十一条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_fbac4d2b03b2_31 : List String := ["单位", "个人"]
def inClass_fbac4d2b03b2_31 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_fbac4d2b03b2_31)
def roleFor_fbac4d2b03b2_31 (p q e : Bool) (cat : String) : Option String :=
  if inClass_fbac4d2b03b2_31 p q e cat then some "原文并列范围" else none
theorem rule_fbac4d2b03b2_31 (p q e : Bool) (cat : String) :
    roleFor_fbac4d2b03b2_31 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_fbac4d2b03b2_31 := by
  simp [roleFor_fbac4d2b03b2_31, inClass_fbac4d2b03b2_31, and_assoc]
example : roleFor_fbac4d2b03b2_31 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_fbac4d2b03b2_31 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_fbac4d2b03b2_31 true true false "未列入的其他类别" = none := by decide
example : roleFor_fbac4d2b03b2_31 true false false "单位" = none := by decide
example : roleFor_fbac4d2b03b2_31 true true true "单位" = none := by decide

end LocalLaw.Supplement
