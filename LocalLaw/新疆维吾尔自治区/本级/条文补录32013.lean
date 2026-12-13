import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f33325d45185
原文节选
第十八条（节选）　单位和个人不得
地方分句所列主体与事项类别
-/
def participants_5696afbbb09f_18 : List String := ["单位", "个人"]
def inClass_5696afbbb09f_18 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_5696afbbb09f_18)
def roleFor_5696afbbb09f_18 (p q e : Bool) (cat : String) : Option String :=
  if inClass_5696afbbb09f_18 p q e cat then some "禁止事项" else none
theorem rule_5696afbbb09f_18 (p q e : Bool) (cat : String) :
    roleFor_5696afbbb09f_18 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_5696afbbb09f_18 := by
  simp [roleFor_5696afbbb09f_18, inClass_5696afbbb09f_18, and_assoc]
example : roleFor_5696afbbb09f_18 true true false "单位" = some "禁止事项" := by decide
example : roleFor_5696afbbb09f_18 true true false "个人" = some "禁止事项" := by decide
example : roleFor_5696afbbb09f_18 true true false "未列入的其他类别" = none := by decide
example : roleFor_5696afbbb09f_18 true false false "单位" = none := by decide
example : roleFor_5696afbbb09f_18 true true true "单位" = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f33325d45185
原文节选
第二十六条（节选）　单位和个人不得
地方分句所列主体与事项类别
-/
def participants_5696afbbb09f_26 : List String := ["单位", "个人"]
def inClass_5696afbbb09f_26 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_5696afbbb09f_26)
def roleFor_5696afbbb09f_26 (p q e : Bool) (cat : String) : Option String :=
  if inClass_5696afbbb09f_26 p q e cat then some "禁止事项" else none
theorem rule_5696afbbb09f_26 (p q e : Bool) (cat : String) :
    roleFor_5696afbbb09f_26 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_5696afbbb09f_26 := by
  simp [roleFor_5696afbbb09f_26, inClass_5696afbbb09f_26, and_assoc]
example : roleFor_5696afbbb09f_26 true true false "单位" = some "禁止事项" := by decide
example : roleFor_5696afbbb09f_26 true true false "个人" = some "禁止事项" := by decide
example : roleFor_5696afbbb09f_26 true true false "未列入的其他类别" = none := by decide
example : roleFor_5696afbbb09f_26 true false false "单位" = none := by decide
example : roleFor_5696afbbb09f_26 true true true "单位" = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f33325d45185
原文节选
第二十九条（节选）　单位和个人不得
地方分句所列主体与事项类别
-/
def participants_5696afbbb09f_29 : List String := ["单位", "个人"]
def inClass_5696afbbb09f_29 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_5696afbbb09f_29)
def roleFor_5696afbbb09f_29 (p q e : Bool) (cat : String) : Option String :=
  if inClass_5696afbbb09f_29 p q e cat then some "禁止事项" else none
theorem rule_5696afbbb09f_29 (p q e : Bool) (cat : String) :
    roleFor_5696afbbb09f_29 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_5696afbbb09f_29 := by
  simp [roleFor_5696afbbb09f_29, inClass_5696afbbb09f_29, and_assoc]
example : roleFor_5696afbbb09f_29 true true false "单位" = some "禁止事项" := by decide
example : roleFor_5696afbbb09f_29 true true false "个人" = some "禁止事项" := by decide
example : roleFor_5696afbbb09f_29 true true false "未列入的其他类别" = none := by decide
example : roleFor_5696afbbb09f_29 true false false "单位" = none := by decide
example : roleFor_5696afbbb09f_29 true true true "单位" = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5a20cf43216
原文节选
第三十六条（节选）　单位和个人不得
地方分句所列主体与事项类别
-/
def participants_e68acf1bd3be_36 : List String := ["单位", "个人"]
def inClass_e68acf1bd3be_36 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_e68acf1bd3be_36)
def roleFor_e68acf1bd3be_36 (p q e : Bool) (cat : String) : Option String :=
  if inClass_e68acf1bd3be_36 p q e cat then some "禁止事项" else none
theorem rule_e68acf1bd3be_36 (p q e : Bool) (cat : String) :
    roleFor_e68acf1bd3be_36 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_e68acf1bd3be_36 := by
  simp [roleFor_e68acf1bd3be_36, inClass_e68acf1bd3be_36, and_assoc]
example : roleFor_e68acf1bd3be_36 true true false "单位" = some "禁止事项" := by decide
example : roleFor_e68acf1bd3be_36 true true false "个人" = some "禁止事项" := by decide
example : roleFor_e68acf1bd3be_36 true true false "未列入的其他类别" = none := by decide
example : roleFor_e68acf1bd3be_36 true false false "单位" = none := by decide
example : roleFor_e68acf1bd3be_36 true true true "单位" = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5a20cf43216
原文节选
第四十九条（节选）　组织和个人不得
地方分句所列主体与事项类别
-/
def participants_e68acf1bd3be_49 : List String := ["组织", "个人"]
def inClass_e68acf1bd3be_49 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_e68acf1bd3be_49)
def roleFor_e68acf1bd3be_49 (p q e : Bool) (cat : String) : Option String :=
  if inClass_e68acf1bd3be_49 p q e cat then some "禁止事项" else none
theorem rule_e68acf1bd3be_49 (p q e : Bool) (cat : String) :
    roleFor_e68acf1bd3be_49 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_e68acf1bd3be_49 := by
  simp [roleFor_e68acf1bd3be_49, inClass_e68acf1bd3be_49, and_assoc]
example : roleFor_e68acf1bd3be_49 true true false "组织" = some "禁止事项" := by decide
example : roleFor_e68acf1bd3be_49 true true false "个人" = some "禁止事项" := by decide
example : roleFor_e68acf1bd3be_49 true true false "未列入的其他类别" = none := by decide
example : roleFor_e68acf1bd3be_49 true false false "组织" = none := by decide
example : roleFor_e68acf1bd3be_49 true true true "组织" = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5a20cf43216
原文节选
第五十一条（节选）　鼓励单位和个人
地方分句所列主体与事项类别
-/
def participants_e68acf1bd3be_51 : List String := ["单位", "个人"]
def inClass_e68acf1bd3be_51 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_e68acf1bd3be_51)
def roleFor_e68acf1bd3be_51 (p q e : Bool) (cat : String) : Option String :=
  if inClass_e68acf1bd3be_51 p q e cat then some "鼓励事项" else none
theorem rule_e68acf1bd3be_51 (p q e : Bool) (cat : String) :
    roleFor_e68acf1bd3be_51 p q e cat = some "鼓励事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_e68acf1bd3be_51 := by
  simp [roleFor_e68acf1bd3be_51, inClass_e68acf1bd3be_51, and_assoc]
example : roleFor_e68acf1bd3be_51 true true false "单位" = some "鼓励事项" := by decide
example : roleFor_e68acf1bd3be_51 true true false "个人" = some "鼓励事项" := by decide
example : roleFor_e68acf1bd3be_51 true true false "未列入的其他类别" = none := by decide
example : roleFor_e68acf1bd3be_51 true false false "单位" = none := by decide
example : roleFor_e68acf1bd3be_51 true true true "单位" = none := by decide

/- 《新疆维吾尔自治区民用爆炸物品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21944196dec
原文节选
第十条（节选）　单位或者个人不得
地方分句所列主体与事项类别
-/
def participants_b385f943b587_10 : List String := ["单位", "个人"]
def inClass_b385f943b587_10 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_b385f943b587_10)
def roleFor_b385f943b587_10 (p q e : Bool) (cat : String) : Option String :=
  if inClass_b385f943b587_10 p q e cat then some "禁止事项" else none
theorem rule_b385f943b587_10 (p q e : Bool) (cat : String) :
    roleFor_b385f943b587_10 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_b385f943b587_10 := by
  simp [roleFor_b385f943b587_10, inClass_b385f943b587_10, and_assoc]
example : roleFor_b385f943b587_10 true true false "单位" = some "禁止事项" := by decide
example : roleFor_b385f943b587_10 true true false "个人" = some "禁止事项" := by decide
example : roleFor_b385f943b587_10 true true false "未列入的其他类别" = none := by decide
example : roleFor_b385f943b587_10 true false false "单位" = none := by decide
example : roleFor_b385f943b587_10 true true true "单位" = none := by decide

end LocalLaw.Supplement
