import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《山西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281507ff55b4
原文节选
第十八条（节选）　鼓励公民、法人和其他组织
地方分句所列主体与事项类别
-/
def participants_eee1ab8ac9ee_18 : List String := ["公民", "法人", "其他组织"]
def inClass_eee1ab8ac9ee_18 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_eee1ab8ac9ee_18)
def roleFor_eee1ab8ac9ee_18 (p q e : Bool) (cat : String) : Option String :=
  if inClass_eee1ab8ac9ee_18 p q e cat then some "鼓励事项" else none
theorem rule_eee1ab8ac9ee_18 (p q e : Bool) (cat : String) :
    roleFor_eee1ab8ac9ee_18 p q e cat = some "鼓励事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_eee1ab8ac9ee_18 := by
  simp [roleFor_eee1ab8ac9ee_18, inClass_eee1ab8ac9ee_18, and_assoc]
example : roleFor_eee1ab8ac9ee_18 true true false "公民" = some "鼓励事项" := by decide
example : roleFor_eee1ab8ac9ee_18 true true false "其他组织" = some "鼓励事项" := by decide
example : roleFor_eee1ab8ac9ee_18 true true false "未列入的其他类别" = none := by decide
example : roleFor_eee1ab8ac9ee_18 true false false "公民" = none := by decide
example : roleFor_eee1ab8ac9ee_18 true true true "公民" = none := by decide

/- 《山西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281507ff55b4
原文节选
第二十条（节选）　单位和个人必须
地方分句所列主体与事项类别
-/
def participants_eee1ab8ac9ee_20 : List String := ["单位", "个人"]
def inClass_eee1ab8ac9ee_20 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_eee1ab8ac9ee_20)
def roleFor_eee1ab8ac9ee_20 (p q e : Bool) (cat : String) : Option String :=
  if inClass_eee1ab8ac9ee_20 p q e cat then some "必办事项" else none
theorem rule_eee1ab8ac9ee_20 (p q e : Bool) (cat : String) :
    roleFor_eee1ab8ac9ee_20 p q e cat = some "必办事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_eee1ab8ac9ee_20 := by
  simp [roleFor_eee1ab8ac9ee_20, inClass_eee1ab8ac9ee_20, and_assoc]
example : roleFor_eee1ab8ac9ee_20 true true false "单位" = some "必办事项" := by decide
example : roleFor_eee1ab8ac9ee_20 true true false "个人" = some "必办事项" := by decide
example : roleFor_eee1ab8ac9ee_20 true true false "未列入的其他类别" = none := by decide
example : roleFor_eee1ab8ac9ee_20 true false false "单位" = none := by decide
example : roleFor_eee1ab8ac9ee_20 true true true "单位" = none := by decide

/- 《山西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281507ff55b4
原文节选
第二十五条（节选）　组织和个人不得
地方分句所列主体与事项类别
-/
def participants_eee1ab8ac9ee_25 : List String := ["组织", "个人"]
def inClass_eee1ab8ac9ee_25 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_eee1ab8ac9ee_25)
def roleFor_eee1ab8ac9ee_25 (p q e : Bool) (cat : String) : Option String :=
  if inClass_eee1ab8ac9ee_25 p q e cat then some "禁止事项" else none
theorem rule_eee1ab8ac9ee_25 (p q e : Bool) (cat : String) :
    roleFor_eee1ab8ac9ee_25 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_eee1ab8ac9ee_25 := by
  simp [roleFor_eee1ab8ac9ee_25, inClass_eee1ab8ac9ee_25, and_assoc]
example : roleFor_eee1ab8ac9ee_25 true true false "组织" = some "禁止事项" := by decide
example : roleFor_eee1ab8ac9ee_25 true true false "个人" = some "禁止事项" := by decide
example : roleFor_eee1ab8ac9ee_25 true true false "未列入的其他类别" = none := by decide
example : roleFor_eee1ab8ac9ee_25 true false false "组织" = none := by decide
example : roleFor_eee1ab8ac9ee_25 true true true "组织" = none := by decide

/- 《山西省实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280197da4318
原文节选
第二十八条（节选）　组织和个人不得
地方分句所列主体与事项类别
-/
def participants_c3ed34ecc74f_28 : List String := ["组织", "个人"]
def inClass_c3ed34ecc74f_28 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_c3ed34ecc74f_28)
def roleFor_c3ed34ecc74f_28 (p q e : Bool) (cat : String) : Option String :=
  if inClass_c3ed34ecc74f_28 p q e cat then some "禁止事项" else none
theorem rule_c3ed34ecc74f_28 (p q e : Bool) (cat : String) :
    roleFor_c3ed34ecc74f_28 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_c3ed34ecc74f_28 := by
  simp [roleFor_c3ed34ecc74f_28, inClass_c3ed34ecc74f_28, and_assoc]
example : roleFor_c3ed34ecc74f_28 true true false "组织" = some "禁止事项" := by decide
example : roleFor_c3ed34ecc74f_28 true true false "个人" = some "禁止事项" := by decide
example : roleFor_c3ed34ecc74f_28 true true false "未列入的其他类别" = none := by decide
example : roleFor_c3ed34ecc74f_28 true false false "组织" = none := by decide
example : roleFor_c3ed34ecc74f_28 true true true "组织" = none := by decide

end LocalLaw.Supplement
