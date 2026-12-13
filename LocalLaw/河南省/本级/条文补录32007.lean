import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《河南省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bf93abd00e6
原文节选
第二条（节选）　单位和个人，均应当
地方分句所列主体与事项类别
-/
def participants_d12e171e09d9_2 : List String := ["单位", "个人"]
def inClass_d12e171e09d9_2 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_d12e171e09d9_2)
def roleFor_d12e171e09d9_2 (p q e : Bool) (cat : String) : Option String :=
  if inClass_d12e171e09d9_2 p q e cat then some "应办事项" else none
theorem rule_d12e171e09d9_2 (p q e : Bool) (cat : String) :
    roleFor_d12e171e09d9_2 p q e cat = some "应办事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_d12e171e09d9_2 := by
  simp [roleFor_d12e171e09d9_2, inClass_d12e171e09d9_2, and_assoc]
example : roleFor_d12e171e09d9_2 true true false "单位" = some "应办事项" := by decide
example : roleFor_d12e171e09d9_2 true true false "个人" = some "应办事项" := by decide
example : roleFor_d12e171e09d9_2 true true false "未列入的其他类别" = none := by decide
example : roleFor_d12e171e09d9_2 true false false "单位" = none := by decide
example : roleFor_d12e171e09d9_2 true true true "单位" = none := by decide

/- 《河南省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bf93abd00e6
原文节选
第十六条（节选）　单位或者个人不得
地方分句所列主体与事项类别
-/
def participants_d12e171e09d9_16 : List String := ["单位", "个人"]
def inClass_d12e171e09d9_16 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_d12e171e09d9_16)
def roleFor_d12e171e09d9_16 (p q e : Bool) (cat : String) : Option String :=
  if inClass_d12e171e09d9_16 p q e cat then some "禁止事项" else none
theorem rule_d12e171e09d9_16 (p q e : Bool) (cat : String) :
    roleFor_d12e171e09d9_16 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_d12e171e09d9_16 := by
  simp [roleFor_d12e171e09d9_16, inClass_d12e171e09d9_16, and_assoc]
example : roleFor_d12e171e09d9_16 true true false "单位" = some "禁止事项" := by decide
example : roleFor_d12e171e09d9_16 true true false "个人" = some "禁止事项" := by decide
example : roleFor_d12e171e09d9_16 true true false "未列入的其他类别" = none := by decide
example : roleFor_d12e171e09d9_16 true false false "单位" = none := by decide
example : roleFor_d12e171e09d9_16 true true true "单位" = none := by decide

/- 《河南省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bf93abd00e6
原文节选
第二十条（节选）　单位和个人不得
地方分句所列主体与事项类别
-/
def participants_d12e171e09d9_20 : List String := ["单位", "个人"]
def inClass_d12e171e09d9_20 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_d12e171e09d9_20)
def roleFor_d12e171e09d9_20 (p q e : Bool) (cat : String) : Option String :=
  if inClass_d12e171e09d9_20 p q e cat then some "禁止事项" else none
theorem rule_d12e171e09d9_20 (p q e : Bool) (cat : String) :
    roleFor_d12e171e09d9_20 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_d12e171e09d9_20 := by
  simp [roleFor_d12e171e09d9_20, inClass_d12e171e09d9_20, and_assoc]
example : roleFor_d12e171e09d9_20 true true false "单位" = some "禁止事项" := by decide
example : roleFor_d12e171e09d9_20 true true false "个人" = some "禁止事项" := by decide
example : roleFor_d12e171e09d9_20 true true false "未列入的其他类别" = none := by decide
example : roleFor_d12e171e09d9_20 true false false "单位" = none := by decide
example : roleFor_d12e171e09d9_20 true true true "单位" = none := by decide

/- 《河南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5091be56a5d
原文节选
第三十八条（节选）　单位和个人不得
地方分句所列主体与事项类别
-/
def participants_0534e4eb8b9b_38 : List String := ["单位", "个人"]
def inClass_0534e4eb8b9b_38 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_0534e4eb8b9b_38)
def roleFor_0534e4eb8b9b_38 (p q e : Bool) (cat : String) : Option String :=
  if inClass_0534e4eb8b9b_38 p q e cat then some "禁止事项" else none
theorem rule_0534e4eb8b9b_38 (p q e : Bool) (cat : String) :
    roleFor_0534e4eb8b9b_38 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_0534e4eb8b9b_38 := by
  simp [roleFor_0534e4eb8b9b_38, inClass_0534e4eb8b9b_38, and_assoc]
example : roleFor_0534e4eb8b9b_38 true true false "单位" = some "禁止事项" := by decide
example : roleFor_0534e4eb8b9b_38 true true false "个人" = some "禁止事项" := by decide
example : roleFor_0534e4eb8b9b_38 true true false "未列入的其他类别" = none := by decide
example : roleFor_0534e4eb8b9b_38 true false false "单位" = none := by decide
example : roleFor_0534e4eb8b9b_38 true true true "单位" = none := by decide

end LocalLaw.Supplement
