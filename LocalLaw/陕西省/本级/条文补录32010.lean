import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《陕西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841eb74016e
原文节选
第十七条（节选）　单位或者个人，不得
地方分句所列主体与事项类别
-/
def participants_b125842349c3_17 : List String := ["单位", "个人"]
def inClass_b125842349c3_17 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_b125842349c3_17)
def roleFor_b125842349c3_17 (p q e : Bool) (cat : String) : Option String :=
  if inClass_b125842349c3_17 p q e cat then some "禁止事项" else none
theorem rule_b125842349c3_17 (p q e : Bool) (cat : String) :
    roleFor_b125842349c3_17 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_b125842349c3_17 := by
  simp [roleFor_b125842349c3_17, inClass_b125842349c3_17, and_assoc]
example : roleFor_b125842349c3_17 true true false "单位" = some "禁止事项" := by decide
example : roleFor_b125842349c3_17 true true false "个人" = some "禁止事项" := by decide
example : roleFor_b125842349c3_17 true true false "未列入的其他类别" = none := by decide
example : roleFor_b125842349c3_17 true false false "单位" = none := by decide
example : roleFor_b125842349c3_17 true true true "单位" = none := by decide

/- 《陕西省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a3923799f
原文节选
第十一条（节选）　企业事业单位，应当
地方分句所列主体与事项类别
-/
def participants_44d0d7093bf8_11 : List String := ["企业", "事业单位"]
def inClass_44d0d7093bf8_11 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_44d0d7093bf8_11)
def roleFor_44d0d7093bf8_11 (p q e : Bool) (cat : String) : Option String :=
  if inClass_44d0d7093bf8_11 p q e cat then some "应办事项" else none
theorem rule_44d0d7093bf8_11 (p q e : Bool) (cat : String) :
    roleFor_44d0d7093bf8_11 p q e cat = some "应办事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_44d0d7093bf8_11 := by
  simp [roleFor_44d0d7093bf8_11, inClass_44d0d7093bf8_11, and_assoc]
example : roleFor_44d0d7093bf8_11 true true false "企业" = some "应办事项" := by decide
example : roleFor_44d0d7093bf8_11 true true false "事业单位" = some "应办事项" := by decide
example : roleFor_44d0d7093bf8_11 true true false "未列入的其他类别" = none := by decide
example : roleFor_44d0d7093bf8_11 true false false "企业" = none := by decide
example : roleFor_44d0d7093bf8_11 true true true "企业" = none := by decide

/- 《陕西省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a3923799f
原文节选
第二十九条（节选）　单位和个人不得
地方分句所列主体与事项类别
-/
def participants_44d0d7093bf8_29 : List String := ["单位", "个人"]
def inClass_44d0d7093bf8_29 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_44d0d7093bf8_29)
def roleFor_44d0d7093bf8_29 (p q e : Bool) (cat : String) : Option String :=
  if inClass_44d0d7093bf8_29 p q e cat then some "禁止事项" else none
theorem rule_44d0d7093bf8_29 (p q e : Bool) (cat : String) :
    roleFor_44d0d7093bf8_29 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_44d0d7093bf8_29 := by
  simp [roleFor_44d0d7093bf8_29, inClass_44d0d7093bf8_29, and_assoc]
example : roleFor_44d0d7093bf8_29 true true false "单位" = some "禁止事项" := by decide
example : roleFor_44d0d7093bf8_29 true true false "个人" = some "禁止事项" := by decide
example : roleFor_44d0d7093bf8_29 true true false "未列入的其他类别" = none := by decide
example : roleFor_44d0d7093bf8_29 true false false "单位" = none := by decide
example : roleFor_44d0d7093bf8_29 true true true "单位" = none := by decide

end LocalLaw.Supplement
