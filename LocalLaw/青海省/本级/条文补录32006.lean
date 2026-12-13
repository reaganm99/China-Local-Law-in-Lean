import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《青海省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943af66f9e3e19
原文节选
第十七条（节选）　鼓励公民、法人和其他组织
地方分句所列主体与事项类别
-/
def participants_68c14068fbf3_17 : List String := ["公民", "法人", "其他组织"]
def inClass_68c14068fbf3_17 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_68c14068fbf3_17)
def roleFor_68c14068fbf3_17 (p q e : Bool) (cat : String) : Option String :=
  if inClass_68c14068fbf3_17 p q e cat then some "鼓励事项" else none
theorem rule_68c14068fbf3_17 (p q e : Bool) (cat : String) :
    roleFor_68c14068fbf3_17 p q e cat = some "鼓励事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_68c14068fbf3_17 := by
  simp [roleFor_68c14068fbf3_17, inClass_68c14068fbf3_17, and_assoc]
example : roleFor_68c14068fbf3_17 true true false "公民" = some "鼓励事项" := by decide
example : roleFor_68c14068fbf3_17 true true false "其他组织" = some "鼓励事项" := by decide
example : roleFor_68c14068fbf3_17 true true false "未列入的其他类别" = none := by decide
example : roleFor_68c14068fbf3_17 true false false "公民" = none := by decide
example : roleFor_68c14068fbf3_17 true true true "公民" = none := by decide

/- 《青海省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943af66f9e3e19
原文节选
第十八条（节选）　组织和个人不得
地方分句所列主体与事项类别
-/
def participants_68c14068fbf3_18 : List String := ["组织", "个人"]
def inClass_68c14068fbf3_18 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_68c14068fbf3_18)
def roleFor_68c14068fbf3_18 (p q e : Bool) (cat : String) : Option String :=
  if inClass_68c14068fbf3_18 p q e cat then some "禁止事项" else none
theorem rule_68c14068fbf3_18 (p q e : Bool) (cat : String) :
    roleFor_68c14068fbf3_18 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_68c14068fbf3_18 := by
  simp [roleFor_68c14068fbf3_18, inClass_68c14068fbf3_18, and_assoc]
example : roleFor_68c14068fbf3_18 true true false "组织" = some "禁止事项" := by decide
example : roleFor_68c14068fbf3_18 true true false "个人" = some "禁止事项" := by decide
example : roleFor_68c14068fbf3_18 true true false "未列入的其他类别" = none := by decide
example : roleFor_68c14068fbf3_18 true false false "组织" = none := by decide
example : roleFor_68c14068fbf3_18 true true true "组织" = none := by decide

/- 《青海省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943af66f9e3e19
原文节选
第三十条（节选）　个人或者单位，有权
地方分句所列主体与事项类别
-/
def participants_68c14068fbf3_30 : List String := ["个人", "单位"]
def inClass_68c14068fbf3_30 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_68c14068fbf3_30)
def roleFor_68c14068fbf3_30 (p q e : Bool) (cat : String) : Option String :=
  if inClass_68c14068fbf3_30 p q e cat then some "权利事项" else none
theorem rule_68c14068fbf3_30 (p q e : Bool) (cat : String) :
    roleFor_68c14068fbf3_30 p q e cat = some "权利事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_68c14068fbf3_30 := by
  simp [roleFor_68c14068fbf3_30, inClass_68c14068fbf3_30, and_assoc]
example : roleFor_68c14068fbf3_30 true true false "个人" = some "权利事项" := by decide
example : roleFor_68c14068fbf3_30 true true false "单位" = some "权利事项" := by decide
example : roleFor_68c14068fbf3_30 true true false "未列入的其他类别" = none := by decide
example : roleFor_68c14068fbf3_30 true false false "个人" = none := by decide
example : roleFor_68c14068fbf3_30 true true true "个人" = none := by decide

/- 《青海省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fad2a53bae
原文节选
第十四条（节选）　企业事业单位，应当
地方分句所列主体与事项类别
-/
def participants_36f94840e319_14 : List String := ["企业", "事业单位"]
def inClass_36f94840e319_14 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_36f94840e319_14)
def roleFor_36f94840e319_14 (p q e : Bool) (cat : String) : Option String :=
  if inClass_36f94840e319_14 p q e cat then some "应办事项" else none
theorem rule_36f94840e319_14 (p q e : Bool) (cat : String) :
    roleFor_36f94840e319_14 p q e cat = some "应办事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_36f94840e319_14 := by
  simp [roleFor_36f94840e319_14, inClass_36f94840e319_14, and_assoc]
example : roleFor_36f94840e319_14 true true false "企业" = some "应办事项" := by decide
example : roleFor_36f94840e319_14 true true false "事业单位" = some "应办事项" := by decide
example : roleFor_36f94840e319_14 true true false "未列入的其他类别" = none := by decide
example : roleFor_36f94840e319_14 true false false "企业" = none := by decide
example : roleFor_36f94840e319_14 true true true "企业" = none := by decide

/- 《青海省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fad2a53bae
原文节选
第二十六条（节选）　单位和个人不得
地方分句所列主体与事项类别
-/
def participants_36f94840e319_26 : List String := ["单位", "个人"]
def inClass_36f94840e319_26 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_36f94840e319_26)
def roleFor_36f94840e319_26 (p q e : Bool) (cat : String) : Option String :=
  if inClass_36f94840e319_26 p q e cat then some "禁止事项" else none
theorem rule_36f94840e319_26 (p q e : Bool) (cat : String) :
    roleFor_36f94840e319_26 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_36f94840e319_26 := by
  simp [roleFor_36f94840e319_26, inClass_36f94840e319_26, and_assoc]
example : roleFor_36f94840e319_26 true true false "单位" = some "禁止事项" := by decide
example : roleFor_36f94840e319_26 true true false "个人" = some "禁止事项" := by decide
example : roleFor_36f94840e319_26 true true false "未列入的其他类别" = none := by decide
example : roleFor_36f94840e319_26 true false false "单位" = none := by decide
example : roleFor_36f94840e319_26 true true true "单位" = none := by decide

end LocalLaw.Supplement
