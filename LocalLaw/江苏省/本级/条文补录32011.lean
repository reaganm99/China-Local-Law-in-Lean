import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《江苏省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3ca799d3ba4
原文节选
第三条（节选）　禁止任何组织或者个人
地方分句所列主体与事项类别
-/
def participants_51d89eaec1fd_3 : List String := ["组织", "个人"]
def inClass_51d89eaec1fd_3 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_51d89eaec1fd_3)
def roleFor_51d89eaec1fd_3 (p q e : Bool) (cat : String) : Option String :=
  if inClass_51d89eaec1fd_3 p q e cat then some "禁止事项" else none
theorem rule_51d89eaec1fd_3 (p q e : Bool) (cat : String) :
    roleFor_51d89eaec1fd_3 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_51d89eaec1fd_3 := by
  simp [roleFor_51d89eaec1fd_3, inClass_51d89eaec1fd_3, and_assoc]
example : roleFor_51d89eaec1fd_3 true true false "组织" = some "禁止事项" := by decide
example : roleFor_51d89eaec1fd_3 true true false "个人" = some "禁止事项" := by decide
example : roleFor_51d89eaec1fd_3 true true false "未列入的其他类别" = none := by decide
example : roleFor_51d89eaec1fd_3 true false false "组织" = none := by decide
example : roleFor_51d89eaec1fd_3 true true true "组织" = none := by decide

/- 《江苏省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3ca799d3ba4
原文节选
第十五条（节选）　单位和个人不得
地方分句所列主体与事项类别
-/
def participants_51d89eaec1fd_15 : List String := ["单位", "个人"]
def inClass_51d89eaec1fd_15 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_51d89eaec1fd_15)
def roleFor_51d89eaec1fd_15 (p q e : Bool) (cat : String) : Option String :=
  if inClass_51d89eaec1fd_15 p q e cat then some "禁止事项" else none
theorem rule_51d89eaec1fd_15 (p q e : Bool) (cat : String) :
    roleFor_51d89eaec1fd_15 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_51d89eaec1fd_15 := by
  simp [roleFor_51d89eaec1fd_15, inClass_51d89eaec1fd_15, and_assoc]
example : roleFor_51d89eaec1fd_15 true true false "单位" = some "禁止事项" := by decide
example : roleFor_51d89eaec1fd_15 true true false "个人" = some "禁止事项" := by decide
example : roleFor_51d89eaec1fd_15 true true false "未列入的其他类别" = none := by decide
example : roleFor_51d89eaec1fd_15 true false false "单位" = none := by decide
example : roleFor_51d89eaec1fd_15 true true true "单位" = none := by decide

/- 《江苏省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3ca799d3ba4
原文节选
第十八条（节选）　组织或者个人不得
地方分句所列主体与事项类别
-/
def participants_51d89eaec1fd_18 : List String := ["组织", "个人"]
def inClass_51d89eaec1fd_18 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_51d89eaec1fd_18)
def roleFor_51d89eaec1fd_18 (p q e : Bool) (cat : String) : Option String :=
  if inClass_51d89eaec1fd_18 p q e cat then some "禁止事项" else none
theorem rule_51d89eaec1fd_18 (p q e : Bool) (cat : String) :
    roleFor_51d89eaec1fd_18 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_51d89eaec1fd_18 := by
  simp [roleFor_51d89eaec1fd_18, inClass_51d89eaec1fd_18, and_assoc]
example : roleFor_51d89eaec1fd_18 true true false "组织" = some "禁止事项" := by decide
example : roleFor_51d89eaec1fd_18 true true false "个人" = some "禁止事项" := by decide
example : roleFor_51d89eaec1fd_18 true true false "未列入的其他类别" = none := by decide
example : roleFor_51d89eaec1fd_18 true false false "组织" = none := by decide
example : roleFor_51d89eaec1fd_18 true true true "组织" = none := by decide

/- 《江苏省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c87a6b095a
原文节选
第十二条（节选）　企业事业单位，应当
地方分句所列主体与事项类别
-/
def participants_3c2745aeaba3_12 : List String := ["企业", "事业单位"]
def inClass_3c2745aeaba3_12 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_3c2745aeaba3_12)
def roleFor_3c2745aeaba3_12 (p q e : Bool) (cat : String) : Option String :=
  if inClass_3c2745aeaba3_12 p q e cat then some "应办事项" else none
theorem rule_3c2745aeaba3_12 (p q e : Bool) (cat : String) :
    roleFor_3c2745aeaba3_12 p q e cat = some "应办事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_3c2745aeaba3_12 := by
  simp [roleFor_3c2745aeaba3_12, inClass_3c2745aeaba3_12, and_assoc]
example : roleFor_3c2745aeaba3_12 true true false "企业" = some "应办事项" := by decide
example : roleFor_3c2745aeaba3_12 true true false "事业单位" = some "应办事项" := by decide
example : roleFor_3c2745aeaba3_12 true true false "未列入的其他类别" = none := by decide
example : roleFor_3c2745aeaba3_12 true false false "企业" = none := by decide
example : roleFor_3c2745aeaba3_12 true true true "企业" = none := by decide

/- 《江苏省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c87a6b095a
原文节选
第二十四条（节选）　单位和个人不得
地方分句所列主体与事项类别
-/
def participants_3c2745aeaba3_24 : List String := ["单位", "个人"]
def inClass_3c2745aeaba3_24 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_3c2745aeaba3_24)
def roleFor_3c2745aeaba3_24 (p q e : Bool) (cat : String) : Option String :=
  if inClass_3c2745aeaba3_24 p q e cat then some "禁止事项" else none
theorem rule_3c2745aeaba3_24 (p q e : Bool) (cat : String) :
    roleFor_3c2745aeaba3_24 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_3c2745aeaba3_24 := by
  simp [roleFor_3c2745aeaba3_24, inClass_3c2745aeaba3_24, and_assoc]
example : roleFor_3c2745aeaba3_24 true true false "单位" = some "禁止事项" := by decide
example : roleFor_3c2745aeaba3_24 true true false "个人" = some "禁止事项" := by decide
example : roleFor_3c2745aeaba3_24 true true false "未列入的其他类别" = none := by decide
example : roleFor_3c2745aeaba3_24 true false false "单位" = none := by decide
example : roleFor_3c2745aeaba3_24 true true true "单位" = none := by decide

/- 《江苏省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c87a6b095a
原文节选
第二十七条（节选）　企业事业单位，应当
地方分句所列主体与事项类别
-/
def participants_3c2745aeaba3_27 : List String := ["企业", "事业单位"]
def inClass_3c2745aeaba3_27 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_3c2745aeaba3_27)
def roleFor_3c2745aeaba3_27 (p q e : Bool) (cat : String) : Option String :=
  if inClass_3c2745aeaba3_27 p q e cat then some "应办事项" else none
theorem rule_3c2745aeaba3_27 (p q e : Bool) (cat : String) :
    roleFor_3c2745aeaba3_27 p q e cat = some "应办事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_3c2745aeaba3_27 := by
  simp [roleFor_3c2745aeaba3_27, inClass_3c2745aeaba3_27, and_assoc]
example : roleFor_3c2745aeaba3_27 true true false "企业" = some "应办事项" := by decide
example : roleFor_3c2745aeaba3_27 true true false "事业单位" = some "应办事项" := by decide
example : roleFor_3c2745aeaba3_27 true true false "未列入的其他类别" = none := by decide
example : roleFor_3c2745aeaba3_27 true false false "企业" = none := by decide
example : roleFor_3c2745aeaba3_27 true true true "企业" = none := by decide

end LocalLaw.Supplement
