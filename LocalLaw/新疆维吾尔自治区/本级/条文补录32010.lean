import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区国防教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6cd486516165
原文节选
第九条（节选）　工会、共青团、妇联
按并列称谓核对人员和机关范围
-/
def participants_53433dbe71d5_9 : List String := ["工会", "共产主义青年团", "妇女联合会"]
def inClass_53433dbe71d5_9 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_53433dbe71d5_9)
def roleFor_53433dbe71d5_9 (p q e : Bool) (cat : String) : Option String :=
  if inClass_53433dbe71d5_9 p q e cat then some "原文并列范围" else none
theorem rule_53433dbe71d5_9 (p q e : Bool) (cat : String) :
    roleFor_53433dbe71d5_9 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_53433dbe71d5_9 := by
  simp [roleFor_53433dbe71d5_9, inClass_53433dbe71d5_9, and_assoc]
example : roleFor_53433dbe71d5_9 true true false "工会" = some "原文并列范围" := by decide
example : roleFor_53433dbe71d5_9 true true false "妇女联合会" = some "原文并列范围" := by decide
example : roleFor_53433dbe71d5_9 true true false "未列入的其他类别" = none := by decide
example : roleFor_53433dbe71d5_9 true false false "工会" = none := by decide
example : roleFor_53433dbe71d5_9 true true true "工会" = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5a20cf43216
原文节选
第九条（节选）　村民委员会、居民委员会
按并列称谓核对人员和机关范围
-/
def participants_e68acf1bd3be_9 : List String := ["村民委员会", "居民委员会"]
def inClass_e68acf1bd3be_9 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_e68acf1bd3be_9)
def roleFor_e68acf1bd3be_9 (p q e : Bool) (cat : String) : Option String :=
  if inClass_e68acf1bd3be_9 p q e cat then some "原文并列范围" else none
theorem rule_e68acf1bd3be_9 (p q e : Bool) (cat : String) :
    roleFor_e68acf1bd3be_9 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_e68acf1bd3be_9 := by
  simp [roleFor_e68acf1bd3be_9, inClass_e68acf1bd3be_9, and_assoc]
example : roleFor_e68acf1bd3be_9 true true false "村民委员会" = some "原文并列范围" := by decide
example : roleFor_e68acf1bd3be_9 true true false "居民委员会" = some "原文并列范围" := by decide
example : roleFor_e68acf1bd3be_9 true true false "未列入的其他类别" = none := by decide
example : roleFor_e68acf1bd3be_9 true false false "村民委员会" = none := by decide
example : roleFor_e68acf1bd3be_9 true true true "村民委员会" = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5a20cf43216
原文节选
第二十九条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_e68acf1bd3be_29 : List String := ["单位", "个人"]
def inClass_e68acf1bd3be_29 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_e68acf1bd3be_29)
def roleFor_e68acf1bd3be_29 (p q e : Bool) (cat : String) : Option String :=
  if inClass_e68acf1bd3be_29 p q e cat then some "原文并列范围" else none
theorem rule_e68acf1bd3be_29 (p q e : Bool) (cat : String) :
    roleFor_e68acf1bd3be_29 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_e68acf1bd3be_29 := by
  simp [roleFor_e68acf1bd3be_29, inClass_e68acf1bd3be_29, and_assoc]
example : roleFor_e68acf1bd3be_29 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_e68acf1bd3be_29 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_e68acf1bd3be_29 true true false "未列入的其他类别" = none := by decide
example : roleFor_e68acf1bd3be_29 true false false "单位" = none := by decide
example : roleFor_e68acf1bd3be_29 true true true "单位" = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5a20cf43216
原文节选
第三十八条（节选）　工会、共青团、妇联
按并列称谓核对人员和机关范围
-/
def participants_e68acf1bd3be_38 : List String := ["工会", "共产主义青年团", "妇女联合会"]
def inClass_e68acf1bd3be_38 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_e68acf1bd3be_38)
def roleFor_e68acf1bd3be_38 (p q e : Bool) (cat : String) : Option String :=
  if inClass_e68acf1bd3be_38 p q e cat then some "原文并列范围" else none
theorem rule_e68acf1bd3be_38 (p q e : Bool) (cat : String) :
    roleFor_e68acf1bd3be_38 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_e68acf1bd3be_38 := by
  simp [roleFor_e68acf1bd3be_38, inClass_e68acf1bd3be_38, and_assoc]
example : roleFor_e68acf1bd3be_38 true true false "工会" = some "原文并列范围" := by decide
example : roleFor_e68acf1bd3be_38 true true false "妇女联合会" = some "原文并列范围" := by decide
example : roleFor_e68acf1bd3be_38 true true false "未列入的其他类别" = none := by decide
example : roleFor_e68acf1bd3be_38 true false false "工会" = none := by decide
example : roleFor_e68acf1bd3be_38 true true true "工会" = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5a20cf43216
原文节选
第五十五条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_e68acf1bd3be_55 : List String := ["单位", "个人"]
def inClass_e68acf1bd3be_55 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_e68acf1bd3be_55)
def roleFor_e68acf1bd3be_55 (p q e : Bool) (cat : String) : Option String :=
  if inClass_e68acf1bd3be_55 p q e cat then some "原文并列范围" else none
theorem rule_e68acf1bd3be_55 (p q e : Bool) (cat : String) :
    roleFor_e68acf1bd3be_55 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_e68acf1bd3be_55 := by
  simp [roleFor_e68acf1bd3be_55, inClass_e68acf1bd3be_55, and_assoc]
example : roleFor_e68acf1bd3be_55 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_e68acf1bd3be_55 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_e68acf1bd3be_55 true true false "未列入的其他类别" = none := by decide
example : roleFor_e68acf1bd3be_55 true false false "单位" = none := by decide
example : roleFor_e68acf1bd3be_55 true true true "单位" = none := by decide

end LocalLaw.Supplement
