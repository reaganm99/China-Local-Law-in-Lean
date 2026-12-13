import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《内蒙古自治区国防动员条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016db4a3a661326e
原文节选
第二十九条（节选）　企业事业单位，应当
地方分句所列主体与事项类别
-/
def participants_12c85ed2d521_29 : List String := ["企业", "事业单位"]
def inClass_12c85ed2d521_29 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_12c85ed2d521_29)
def roleFor_12c85ed2d521_29 (p q e : Bool) (cat : String) : Option String :=
  if inClass_12c85ed2d521_29 p q e cat then some "应办事项" else none
theorem rule_12c85ed2d521_29 (p q e : Bool) (cat : String) :
    roleFor_12c85ed2d521_29 p q e cat = some "应办事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_12c85ed2d521_29 := by
  simp [roleFor_12c85ed2d521_29, inClass_12c85ed2d521_29, and_assoc]
example : roleFor_12c85ed2d521_29 true true false "企业" = some "应办事项" := by decide
example : roleFor_12c85ed2d521_29 true true false "事业单位" = some "应办事项" := by decide
example : roleFor_12c85ed2d521_29 true true false "未列入的其他类别" = none := by decide
example : roleFor_12c85ed2d521_29 true false false "企业" = none := by decide
example : roleFor_12c85ed2d521_29 true true true "企业" = none := by decide

/- 《内蒙古自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b50d745121d92
原文节选
第二条（节选）　组织和个人，均应当
地方分句所列主体与事项类别
-/
def participants_1ea174deb3c7_2 : List String := ["组织", "个人"]
def inClass_1ea174deb3c7_2 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_1ea174deb3c7_2)
def roleFor_1ea174deb3c7_2 (p q e : Bool) (cat : String) : Option String :=
  if inClass_1ea174deb3c7_2 p q e cat then some "应办事项" else none
theorem rule_1ea174deb3c7_2 (p q e : Bool) (cat : String) :
    roleFor_1ea174deb3c7_2 p q e cat = some "应办事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_1ea174deb3c7_2 := by
  simp [roleFor_1ea174deb3c7_2, inClass_1ea174deb3c7_2, and_assoc]
example : roleFor_1ea174deb3c7_2 true true false "组织" = some "应办事项" := by decide
example : roleFor_1ea174deb3c7_2 true true false "个人" = some "应办事项" := by decide
example : roleFor_1ea174deb3c7_2 true true false "未列入的其他类别" = none := by decide
example : roleFor_1ea174deb3c7_2 true false false "组织" = none := by decide
example : roleFor_1ea174deb3c7_2 true true true "组织" = none := by decide

/- 《内蒙古自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b50d745121d92
原文节选
第十九条（节选）　组织和个人不得
地方分句所列主体与事项类别
-/
def participants_1ea174deb3c7_19 : List String := ["组织", "个人"]
def inClass_1ea174deb3c7_19 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_1ea174deb3c7_19)
def roleFor_1ea174deb3c7_19 (p q e : Bool) (cat : String) : Option String :=
  if inClass_1ea174deb3c7_19 p q e cat then some "禁止事项" else none
theorem rule_1ea174deb3c7_19 (p q e : Bool) (cat : String) :
    roleFor_1ea174deb3c7_19 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_1ea174deb3c7_19 := by
  simp [roleFor_1ea174deb3c7_19, inClass_1ea174deb3c7_19, and_assoc]
example : roleFor_1ea174deb3c7_19 true true false "组织" = some "禁止事项" := by decide
example : roleFor_1ea174deb3c7_19 true true false "个人" = some "禁止事项" := by decide
example : roleFor_1ea174deb3c7_19 true true false "未列入的其他类别" = none := by decide
example : roleFor_1ea174deb3c7_19 true false false "组织" = none := by decide
example : roleFor_1ea174deb3c7_19 true true true "组织" = none := by decide

/- 《内蒙古自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b50d745121d92
原文节选
第二十五条（节选）　组织和个人不得
地方分句所列主体与事项类别
-/
def participants_1ea174deb3c7_25 : List String := ["组织", "个人"]
def inClass_1ea174deb3c7_25 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_1ea174deb3c7_25)
def roleFor_1ea174deb3c7_25 (p q e : Bool) (cat : String) : Option String :=
  if inClass_1ea174deb3c7_25 p q e cat then some "禁止事项" else none
theorem rule_1ea174deb3c7_25 (p q e : Bool) (cat : String) :
    roleFor_1ea174deb3c7_25 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_1ea174deb3c7_25 := by
  simp [roleFor_1ea174deb3c7_25, inClass_1ea174deb3c7_25, and_assoc]
example : roleFor_1ea174deb3c7_25 true true false "组织" = some "禁止事项" := by decide
example : roleFor_1ea174deb3c7_25 true true false "个人" = some "禁止事项" := by decide
example : roleFor_1ea174deb3c7_25 true true false "未列入的其他类别" = none := by decide
example : roleFor_1ea174deb3c7_25 true false false "组织" = none := by decide
example : roleFor_1ea174deb3c7_25 true true true "组织" = none := by decide

/- 《内蒙古自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b50d745121d92
原文节选
第二十七条（节选）　组织和个人不得
地方分句所列主体与事项类别
-/
def participants_1ea174deb3c7_27 : List String := ["组织", "个人"]
def inClass_1ea174deb3c7_27 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_1ea174deb3c7_27)
def roleFor_1ea174deb3c7_27 (p q e : Bool) (cat : String) : Option String :=
  if inClass_1ea174deb3c7_27 p q e cat then some "禁止事项" else none
theorem rule_1ea174deb3c7_27 (p q e : Bool) (cat : String) :
    roleFor_1ea174deb3c7_27 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_1ea174deb3c7_27 := by
  simp [roleFor_1ea174deb3c7_27, inClass_1ea174deb3c7_27, and_assoc]
example : roleFor_1ea174deb3c7_27 true true false "组织" = some "禁止事项" := by decide
example : roleFor_1ea174deb3c7_27 true true false "个人" = some "禁止事项" := by decide
example : roleFor_1ea174deb3c7_27 true true false "未列入的其他类别" = none := by decide
example : roleFor_1ea174deb3c7_27 true false false "组织" = none := by decide
example : roleFor_1ea174deb3c7_27 true true true "组织" = none := by decide

/- 《内蒙古自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b50d745121d92
原文节选
第二十八条（节选）　组织和个人不得
地方分句所列主体与事项类别
-/
def participants_1ea174deb3c7_28 : List String := ["组织", "个人"]
def inClass_1ea174deb3c7_28 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_1ea174deb3c7_28)
def roleFor_1ea174deb3c7_28 (p q e : Bool) (cat : String) : Option String :=
  if inClass_1ea174deb3c7_28 p q e cat then some "禁止事项" else none
theorem rule_1ea174deb3c7_28 (p q e : Bool) (cat : String) :
    roleFor_1ea174deb3c7_28 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_1ea174deb3c7_28 := by
  simp [roleFor_1ea174deb3c7_28, inClass_1ea174deb3c7_28, and_assoc]
example : roleFor_1ea174deb3c7_28 true true false "组织" = some "禁止事项" := by decide
example : roleFor_1ea174deb3c7_28 true true false "个人" = some "禁止事项" := by decide
example : roleFor_1ea174deb3c7_28 true true false "未列入的其他类别" = none := by decide
example : roleFor_1ea174deb3c7_28 true false false "组织" = none := by decide
example : roleFor_1ea174deb3c7_28 true true true "组织" = none := by decide

end LocalLaw.Supplement
