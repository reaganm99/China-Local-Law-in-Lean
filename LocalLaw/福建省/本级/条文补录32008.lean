import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《福建省人民防空条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612868f925279e
原文节选
第十六条（节选）　组织和个人不得
地方分句所列主体与事项类别
-/
def participants_2dcc2e042df1_16 : List String := ["组织", "个人"]
def inClass_2dcc2e042df1_16 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_2dcc2e042df1_16)
def roleFor_2dcc2e042df1_16 (p q e : Bool) (cat : String) : Option String :=
  if inClass_2dcc2e042df1_16 p q e cat then some "禁止事项" else none
theorem rule_2dcc2e042df1_16 (p q e : Bool) (cat : String) :
    roleFor_2dcc2e042df1_16 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_2dcc2e042df1_16 := by
  simp [roleFor_2dcc2e042df1_16, inClass_2dcc2e042df1_16, and_assoc]
example : roleFor_2dcc2e042df1_16 true true false "组织" = some "禁止事项" := by decide
example : roleFor_2dcc2e042df1_16 true true false "个人" = some "禁止事项" := by decide
example : roleFor_2dcc2e042df1_16 true true false "未列入的其他类别" = none := by decide
example : roleFor_2dcc2e042df1_16 true false false "组织" = none := by decide
example : roleFor_2dcc2e042df1_16 true true true "组织" = none := by decide

/- 《福建省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db4bcf5aa3556
原文节选
第九条（节选）　禁止任何组织或者个人
地方分句所列主体与事项类别
-/
def participants_491f1fac0240_9 : List String := ["组织", "个人"]
def inClass_491f1fac0240_9 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_491f1fac0240_9)
def roleFor_491f1fac0240_9 (p q e : Bool) (cat : String) : Option String :=
  if inClass_491f1fac0240_9 p q e cat then some "禁止事项" else none
theorem rule_491f1fac0240_9 (p q e : Bool) (cat : String) :
    roleFor_491f1fac0240_9 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_491f1fac0240_9 := by
  simp [roleFor_491f1fac0240_9, inClass_491f1fac0240_9, and_assoc]
example : roleFor_491f1fac0240_9 true true false "组织" = some "禁止事项" := by decide
example : roleFor_491f1fac0240_9 true true false "个人" = some "禁止事项" := by decide
example : roleFor_491f1fac0240_9 true true false "未列入的其他类别" = none := by decide
example : roleFor_491f1fac0240_9 true false false "组织" = none := by decide
example : roleFor_491f1fac0240_9 true true true "组织" = none := by decide

/- 《福建省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db4bcf5aa3556
原文节选
第二十六条（节选）　乡镇人民政府、街道办事处负责
地方分句所列主体与事项类别
-/
def participants_491f1fac0240_26 : List String := ["乡人民政府", "镇人民政府", "街道办事处"]
def inClass_491f1fac0240_26 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_491f1fac0240_26)
def roleFor_491f1fac0240_26 (p q e : Bool) (cat : String) : Option String :=
  if inClass_491f1fac0240_26 p q e cat then some "职责范围" else none
theorem rule_491f1fac0240_26 (p q e : Bool) (cat : String) :
    roleFor_491f1fac0240_26 p q e cat = some "职责范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_491f1fac0240_26 := by
  simp [roleFor_491f1fac0240_26, inClass_491f1fac0240_26, and_assoc]
example : roleFor_491f1fac0240_26 true true false "乡人民政府" = some "职责范围" := by decide
example : roleFor_491f1fac0240_26 true true false "街道办事处" = some "职责范围" := by decide
example : roleFor_491f1fac0240_26 true true false "未列入的其他类别" = none := by decide
example : roleFor_491f1fac0240_26 true false false "乡人民政府" = none := by decide
example : roleFor_491f1fac0240_26 true true true "乡人民政府" = none := by decide

/- 《福建省国防动员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128113f3351b0
原文节选
第二十一条（节选）　企业事业单位，应当
地方分句所列主体与事项类别
-/
def participants_d3a595e3c30e_21 : List String := ["企业", "事业单位"]
def inClass_d3a595e3c30e_21 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_d3a595e3c30e_21)
def roleFor_d3a595e3c30e_21 (p q e : Bool) (cat : String) : Option String :=
  if inClass_d3a595e3c30e_21 p q e cat then some "应办事项" else none
theorem rule_d3a595e3c30e_21 (p q e : Bool) (cat : String) :
    roleFor_d3a595e3c30e_21 p q e cat = some "应办事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_d3a595e3c30e_21 := by
  simp [roleFor_d3a595e3c30e_21, inClass_d3a595e3c30e_21, and_assoc]
example : roleFor_d3a595e3c30e_21 true true false "企业" = some "应办事项" := by decide
example : roleFor_d3a595e3c30e_21 true true false "事业单位" = some "应办事项" := by decide
example : roleFor_d3a595e3c30e_21 true true false "未列入的其他类别" = none := by decide
example : roleFor_d3a595e3c30e_21 true false false "企业" = none := by decide
example : roleFor_d3a595e3c30e_21 true true true "企业" = none := by decide

end LocalLaw.Supplement
