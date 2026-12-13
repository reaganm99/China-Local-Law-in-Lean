import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区人民武装工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a2598798c
原文节选
第二十一条（节选）　严禁任何组织和个人
地方分句所列主体与事项类别
-/
def participants_256171ac2db3_21 : List String := ["组织", "个人"]
def inClass_256171ac2db3_21 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_256171ac2db3_21)
def roleFor_256171ac2db3_21 (p q e : Bool) (cat : String) : Option String :=
  if inClass_256171ac2db3_21 p q e cat then some "禁止事项" else none
theorem rule_256171ac2db3_21 (p q e : Bool) (cat : String) :
    roleFor_256171ac2db3_21 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_256171ac2db3_21 := by
  simp [roleFor_256171ac2db3_21, inClass_256171ac2db3_21, and_assoc]
example : roleFor_256171ac2db3_21 true true false "组织" = some "禁止事项" := by decide
example : roleFor_256171ac2db3_21 true true false "个人" = some "禁止事项" := by decide
example : roleFor_256171ac2db3_21 true true false "未列入的其他类别" = none := by decide
example : roleFor_256171ac2db3_21 true false false "组织" = none := by decide
example : roleFor_256171ac2db3_21 true true true "组织" = none := by decide

/- 《宁夏回族自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638ffca04151d8
原文节选
第二十条（节选）　单位和个人不得
地方分句所列主体与事项类别
-/
def participants_9d7d8f4f1e0e_20 : List String := ["单位", "个人"]
def inClass_9d7d8f4f1e0e_20 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_9d7d8f4f1e0e_20)
def roleFor_9d7d8f4f1e0e_20 (p q e : Bool) (cat : String) : Option String :=
  if inClass_9d7d8f4f1e0e_20 p q e cat then some "禁止事项" else none
theorem rule_9d7d8f4f1e0e_20 (p q e : Bool) (cat : String) :
    roleFor_9d7d8f4f1e0e_20 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_9d7d8f4f1e0e_20 := by
  simp [roleFor_9d7d8f4f1e0e_20, inClass_9d7d8f4f1e0e_20, and_assoc]
example : roleFor_9d7d8f4f1e0e_20 true true false "单位" = some "禁止事项" := by decide
example : roleFor_9d7d8f4f1e0e_20 true true false "个人" = some "禁止事项" := by decide
example : roleFor_9d7d8f4f1e0e_20 true true false "未列入的其他类别" = none := by decide
example : roleFor_9d7d8f4f1e0e_20 true false false "单位" = none := by decide
example : roleFor_9d7d8f4f1e0e_20 true true true "单位" = none := by decide

/- 《宁夏回族自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638ffca04151d8
原文节选
第二十一条（节选）　组织和个人不得
地方分句所列主体与事项类别
-/
def participants_9d7d8f4f1e0e_21 : List String := ["组织", "个人"]
def inClass_9d7d8f4f1e0e_21 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_9d7d8f4f1e0e_21)
def roleFor_9d7d8f4f1e0e_21 (p q e : Bool) (cat : String) : Option String :=
  if inClass_9d7d8f4f1e0e_21 p q e cat then some "禁止事项" else none
theorem rule_9d7d8f4f1e0e_21 (p q e : Bool) (cat : String) :
    roleFor_9d7d8f4f1e0e_21 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_9d7d8f4f1e0e_21 := by
  simp [roleFor_9d7d8f4f1e0e_21, inClass_9d7d8f4f1e0e_21, and_assoc]
example : roleFor_9d7d8f4f1e0e_21 true true false "组织" = some "禁止事项" := by decide
example : roleFor_9d7d8f4f1e0e_21 true true false "个人" = some "禁止事项" := by decide
example : roleFor_9d7d8f4f1e0e_21 true true false "未列入的其他类别" = none := by decide
example : roleFor_9d7d8f4f1e0e_21 true false false "组织" = none := by decide
example : roleFor_9d7d8f4f1e0e_21 true true true "组织" = none := by decide

/- 《宁夏回族自治区实施《中华人民共和国国防教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb80da87151a
原文节选
第十五条（节选）　企业事业单位，应当
地方分句所列主体与事项类别
-/
def participants_d3b9d52bebc2_15 : List String := ["企业", "事业单位"]
def inClass_d3b9d52bebc2_15 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_d3b9d52bebc2_15)
def roleFor_d3b9d52bebc2_15 (p q e : Bool) (cat : String) : Option String :=
  if inClass_d3b9d52bebc2_15 p q e cat then some "应办事项" else none
theorem rule_d3b9d52bebc2_15 (p q e : Bool) (cat : String) :
    roleFor_d3b9d52bebc2_15 p q e cat = some "应办事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_d3b9d52bebc2_15 := by
  simp [roleFor_d3b9d52bebc2_15, inClass_d3b9d52bebc2_15, and_assoc]
example : roleFor_d3b9d52bebc2_15 true true false "企业" = some "应办事项" := by decide
example : roleFor_d3b9d52bebc2_15 true true false "事业单位" = some "应办事项" := by decide
example : roleFor_d3b9d52bebc2_15 true true false "未列入的其他类别" = none := by decide
example : roleFor_d3b9d52bebc2_15 true false false "企业" = none := by decide
example : roleFor_d3b9d52bebc2_15 true true true "企业" = none := by decide

end LocalLaw.Supplement
