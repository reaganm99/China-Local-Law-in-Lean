import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《湖南省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769364f51015c0
原文节选
第六条（节选）　单位或者个人不得
地方分句所列主体与事项类别
-/
def participants_e41c11b29d9b_6 : List String := ["单位", "个人"]
def inClass_e41c11b29d9b_6 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_e41c11b29d9b_6)
def roleFor_e41c11b29d9b_6 (p q e : Bool) (cat : String) : Option String :=
  if inClass_e41c11b29d9b_6 p q e cat then some "禁止事项" else none
theorem rule_e41c11b29d9b_6 (p q e : Bool) (cat : String) :
    roleFor_e41c11b29d9b_6 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_e41c11b29d9b_6 := by
  simp [roleFor_e41c11b29d9b_6, inClass_e41c11b29d9b_6, and_assoc]
example : roleFor_e41c11b29d9b_6 true true false "单位" = some "禁止事项" := by decide
example : roleFor_e41c11b29d9b_6 true true false "个人" = some "禁止事项" := by decide
example : roleFor_e41c11b29d9b_6 true true false "未列入的其他类别" = none := by decide
example : roleFor_e41c11b29d9b_6 true false false "单位" = none := by decide
example : roleFor_e41c11b29d9b_6 true true true "单位" = none := by decide

/- 《湖南省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769364f51015c0
原文节选
第七条（节选）　单位或者个人不得
地方分句所列主体与事项类别
-/
def participants_e41c11b29d9b_7 : List String := ["单位", "个人"]
def inClass_e41c11b29d9b_7 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_e41c11b29d9b_7)
def roleFor_e41c11b29d9b_7 (p q e : Bool) (cat : String) : Option String :=
  if inClass_e41c11b29d9b_7 p q e cat then some "禁止事项" else none
theorem rule_e41c11b29d9b_7 (p q e : Bool) (cat : String) :
    roleFor_e41c11b29d9b_7 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_e41c11b29d9b_7 := by
  simp [roleFor_e41c11b29d9b_7, inClass_e41c11b29d9b_7, and_assoc]
example : roleFor_e41c11b29d9b_7 true true false "单位" = some "禁止事项" := by decide
example : roleFor_e41c11b29d9b_7 true true false "个人" = some "禁止事项" := by decide
example : roleFor_e41c11b29d9b_7 true true false "未列入的其他类别" = none := by decide
example : roleFor_e41c11b29d9b_7 true false false "单位" = none := by decide
example : roleFor_e41c11b29d9b_7 true true true "单位" = none := by decide

/- 《湖南省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769364f51015c0
原文节选
第二十八条（节选）　单位或者个人不得
地方分句所列主体与事项类别
-/
def participants_e41c11b29d9b_28 : List String := ["单位", "个人"]
def inClass_e41c11b29d9b_28 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_e41c11b29d9b_28)
def roleFor_e41c11b29d9b_28 (p q e : Bool) (cat : String) : Option String :=
  if inClass_e41c11b29d9b_28 p q e cat then some "禁止事项" else none
theorem rule_e41c11b29d9b_28 (p q e : Bool) (cat : String) :
    roleFor_e41c11b29d9b_28 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_e41c11b29d9b_28 := by
  simp [roleFor_e41c11b29d9b_28, inClass_e41c11b29d9b_28, and_assoc]
example : roleFor_e41c11b29d9b_28 true true false "单位" = some "禁止事项" := by decide
example : roleFor_e41c11b29d9b_28 true true false "个人" = some "禁止事项" := by decide
example : roleFor_e41c11b29d9b_28 true true false "未列入的其他类别" = none := by decide
example : roleFor_e41c11b29d9b_28 true false false "单位" = none := by decide
example : roleFor_e41c11b29d9b_28 true true true "单位" = none := by decide

/- 《湖南省实施《中华人民共和国军事设施保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01851a5419a85ce8
原文节选
第十三条（节选）　单位和个人不得
地方分句所列主体与事项类别
-/
def participants_99c123dc9228_13 : List String := ["单位", "个人"]
def inClass_99c123dc9228_13 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_99c123dc9228_13)
def roleFor_99c123dc9228_13 (p q e : Bool) (cat : String) : Option String :=
  if inClass_99c123dc9228_13 p q e cat then some "禁止事项" else none
theorem rule_99c123dc9228_13 (p q e : Bool) (cat : String) :
    roleFor_99c123dc9228_13 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_99c123dc9228_13 := by
  simp [roleFor_99c123dc9228_13, inClass_99c123dc9228_13, and_assoc]
example : roleFor_99c123dc9228_13 true true false "单位" = some "禁止事项" := by decide
example : roleFor_99c123dc9228_13 true true false "个人" = some "禁止事项" := by decide
example : roleFor_99c123dc9228_13 true true false "未列入的其他类别" = none := by decide
example : roleFor_99c123dc9228_13 true false false "单位" = none := by decide
example : roleFor_99c123dc9228_13 true true true "单位" = none := by decide

/- 《湖南省细胞和基因产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05bffcde32295
原文节选
第二十三条（节选）　单位和个人不得
地方分句所列主体与事项类别
-/
def participants_872ae7fb70a9_23 : List String := ["单位", "个人"]
def inClass_872ae7fb70a9_23 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_872ae7fb70a9_23)
def roleFor_872ae7fb70a9_23 (p q e : Bool) (cat : String) : Option String :=
  if inClass_872ae7fb70a9_23 p q e cat then some "禁止事项" else none
theorem rule_872ae7fb70a9_23 (p q e : Bool) (cat : String) :
    roleFor_872ae7fb70a9_23 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_872ae7fb70a9_23 := by
  simp [roleFor_872ae7fb70a9_23, inClass_872ae7fb70a9_23, and_assoc]
example : roleFor_872ae7fb70a9_23 true true false "单位" = some "禁止事项" := by decide
example : roleFor_872ae7fb70a9_23 true true false "个人" = some "禁止事项" := by decide
example : roleFor_872ae7fb70a9_23 true true false "未列入的其他类别" = none := by decide
example : roleFor_872ae7fb70a9_23 true false false "单位" = none := by decide
example : roleFor_872ae7fb70a9_23 true true true "单位" = none := by decide

end LocalLaw.Supplement
