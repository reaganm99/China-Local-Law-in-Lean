import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《海西蒙古族藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282936256c08
原文节选
第二十九条（节选）　市、县人民政府
按并列称谓核对人员和机关范围
-/
def participants_0a398d4df8c8_29 : List String := ["市人民政府", "县人民政府"]
def inClass_0a398d4df8c8_29 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_0a398d4df8c8_29)
def roleFor_0a398d4df8c8_29 (p q e : Bool) (cat : String) : Option String :=
  if inClass_0a398d4df8c8_29 p q e cat then some "原文并列范围" else none
theorem rule_0a398d4df8c8_29 (p q e : Bool) (cat : String) :
    roleFor_0a398d4df8c8_29 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_0a398d4df8c8_29 := by
  simp [roleFor_0a398d4df8c8_29, inClass_0a398d4df8c8_29, and_assoc]
example : roleFor_0a398d4df8c8_29 true true false "市人民政府" = some "原文并列范围" := by decide
example : roleFor_0a398d4df8c8_29 true true false "县人民政府" = some "原文并列范围" := by decide
example : roleFor_0a398d4df8c8_29 true true false "未列入的其他类别" = none := by decide
example : roleFor_0a398d4df8c8_29 true false false "市人民政府" = none := by decide
example : roleFor_0a398d4df8c8_29 true true true "市人民政府" = none := by decide

end LocalLaw.Supplement
