import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《青海省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fad2a53bae
原文节选
第二条（节选）　机关、团体、企业事业单位
按并列称谓核对人员和机关范围
-/
def participants_36f94840e319_2 : List String := ["机关", "团体", "企业", "事业单位"]
def inClass_36f94840e319_2 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_36f94840e319_2)
def roleFor_36f94840e319_2 (p q e : Bool) (cat : String) : Option String :=
  if inClass_36f94840e319_2 p q e cat then some "原文并列范围" else none
theorem rule_36f94840e319_2 (p q e : Bool) (cat : String) :
    roleFor_36f94840e319_2 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_36f94840e319_2 := by
  simp [roleFor_36f94840e319_2, inClass_36f94840e319_2, and_assoc]
example : roleFor_36f94840e319_2 true true false "机关" = some "原文并列范围" := by decide
example : roleFor_36f94840e319_2 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_36f94840e319_2 true true false "未列入的其他类别" = none := by decide
example : roleFor_36f94840e319_2 true false false "机关" = none := by decide
example : roleFor_36f94840e319_2 true true true "机关" = none := by decide

/- 《青海省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fad2a53bae
原文节选
第十一条（节选）　县（市、区）人民政府
按并列称谓核对人员和机关范围
-/
def participants_36f94840e319_11 : List String := ["县人民政府", "县级市人民政府", "区人民政府"]
def inClass_36f94840e319_11 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_36f94840e319_11)
def roleFor_36f94840e319_11 (p q e : Bool) (cat : String) : Option String :=
  if inClass_36f94840e319_11 p q e cat then some "原文并列范围" else none
theorem rule_36f94840e319_11 (p q e : Bool) (cat : String) :
    roleFor_36f94840e319_11 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_36f94840e319_11 := by
  simp [roleFor_36f94840e319_11, inClass_36f94840e319_11, and_assoc]
example : roleFor_36f94840e319_11 true true false "县人民政府" = some "原文并列范围" := by decide
example : roleFor_36f94840e319_11 true true false "区人民政府" = some "原文并列范围" := by decide
example : roleFor_36f94840e319_11 true true false "未列入的其他类别" = none := by decide
example : roleFor_36f94840e319_11 true false false "县人民政府" = none := by decide
example : roleFor_36f94840e319_11 true true true "县人民政府" = none := by decide

end LocalLaw.Supplement
