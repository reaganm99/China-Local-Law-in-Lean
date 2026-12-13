import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《陕西省反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db9843d03512d
原文节选
第六条（节选）　企业事业单位
按并列称谓核对人员和机关范围
-/
def participants_956a310048d6_6 : List String := ["企业", "事业单位"]
def inClass_956a310048d6_6 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_956a310048d6_6)
def roleFor_956a310048d6_6 (p q e : Bool) (cat : String) : Option String :=
  if inClass_956a310048d6_6 p q e cat then some "原文并列范围" else none
theorem rule_956a310048d6_6 (p q e : Bool) (cat : String) :
    roleFor_956a310048d6_6 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_956a310048d6_6 := by
  simp [roleFor_956a310048d6_6, inClass_956a310048d6_6, and_assoc]
example : roleFor_956a310048d6_6 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_956a310048d6_6 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_956a310048d6_6 true true false "未列入的其他类别" = none := by decide
example : roleFor_956a310048d6_6 true false false "企业" = none := by decide
example : roleFor_956a310048d6_6 true true true "企业" = none := by decide

/- 《陕西省反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db9843d03512d
原文节选
第十七条（节选）　企业事业单位
按并列称谓核对人员和机关范围
-/
def participants_956a310048d6_17 : List String := ["企业", "事业单位"]
def inClass_956a310048d6_17 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_956a310048d6_17)
def roleFor_956a310048d6_17 (p q e : Bool) (cat : String) : Option String :=
  if inClass_956a310048d6_17 p q e cat then some "原文并列范围" else none
theorem rule_956a310048d6_17 (p q e : Bool) (cat : String) :
    roleFor_956a310048d6_17 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_956a310048d6_17 := by
  simp [roleFor_956a310048d6_17, inClass_956a310048d6_17, and_assoc]
example : roleFor_956a310048d6_17 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_956a310048d6_17 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_956a310048d6_17 true true false "未列入的其他类别" = none := by decide
example : roleFor_956a310048d6_17 true false false "企业" = none := by decide
example : roleFor_956a310048d6_17 true true true "企业" = none := by decide

/- 《陕西省国防教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db983fcdd512a
原文节选
第十一条（节选）　工会、共青团、妇联
按并列称谓核对人员和机关范围
-/
def participants_828322b7f24b_11 : List String := ["工会", "共产主义青年团", "妇女联合会"]
def inClass_828322b7f24b_11 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_828322b7f24b_11)
def roleFor_828322b7f24b_11 (p q e : Bool) (cat : String) : Option String :=
  if inClass_828322b7f24b_11 p q e cat then some "原文并列范围" else none
theorem rule_828322b7f24b_11 (p q e : Bool) (cat : String) :
    roleFor_828322b7f24b_11 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_828322b7f24b_11 := by
  simp [roleFor_828322b7f24b_11, inClass_828322b7f24b_11, and_assoc]
example : roleFor_828322b7f24b_11 true true false "工会" = some "原文并列范围" := by decide
example : roleFor_828322b7f24b_11 true true false "妇女联合会" = some "原文并列范围" := by decide
example : roleFor_828322b7f24b_11 true true false "未列入的其他类别" = none := by decide
example : roleFor_828322b7f24b_11 true false false "工会" = none := by decide
example : roleFor_828322b7f24b_11 true true true "工会" = none := by decide

/- 《陕西省国防教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db983fcdd512a
原文节选
第二十一条（节选）　企业事业单位
按并列称谓核对人员和机关范围
-/
def participants_828322b7f24b_21 : List String := ["企业", "事业单位"]
def inClass_828322b7f24b_21 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_828322b7f24b_21)
def roleFor_828322b7f24b_21 (p q e : Bool) (cat : String) : Option String :=
  if inClass_828322b7f24b_21 p q e cat then some "原文并列范围" else none
theorem rule_828322b7f24b_21 (p q e : Bool) (cat : String) :
    roleFor_828322b7f24b_21 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_828322b7f24b_21 := by
  simp [roleFor_828322b7f24b_21, inClass_828322b7f24b_21, and_assoc]
example : roleFor_828322b7f24b_21 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_828322b7f24b_21 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_828322b7f24b_21 true true false "未列入的其他类别" = none := by decide
example : roleFor_828322b7f24b_21 true false false "企业" = none := by decide
example : roleFor_828322b7f24b_21 true true true "企业" = none := by decide

/- 《陕西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841eb74016e
原文节选
第二十二条（节选）　企业事业单位
按并列称谓核对人员和机关范围
-/
def participants_b125842349c3_22 : List String := ["企业", "事业单位"]
def inClass_b125842349c3_22 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_b125842349c3_22)
def roleFor_b125842349c3_22 (p q e : Bool) (cat : String) : Option String :=
  if inClass_b125842349c3_22 p q e cat then some "原文并列范围" else none
theorem rule_b125842349c3_22 (p q e : Bool) (cat : String) :
    roleFor_b125842349c3_22 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_b125842349c3_22 := by
  simp [roleFor_b125842349c3_22, inClass_b125842349c3_22, and_assoc]
example : roleFor_b125842349c3_22 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_b125842349c3_22 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_b125842349c3_22 true true false "未列入的其他类别" = none := by decide
example : roleFor_b125842349c3_22 true false false "企业" = none := by decide
example : roleFor_b125842349c3_22 true true true "企业" = none := by decide

/- 《陕西省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a3923799f
原文节选
第二条（节选）　机关、团体、企业事业单位
按并列称谓核对人员和机关范围
-/
def participants_44d0d7093bf8_2 : List String := ["机关", "团体", "企业", "事业单位"]
def inClass_44d0d7093bf8_2 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_44d0d7093bf8_2)
def roleFor_44d0d7093bf8_2 (p q e : Bool) (cat : String) : Option String :=
  if inClass_44d0d7093bf8_2 p q e cat then some "原文并列范围" else none
theorem rule_44d0d7093bf8_2 (p q e : Bool) (cat : String) :
    roleFor_44d0d7093bf8_2 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_44d0d7093bf8_2 := by
  simp [roleFor_44d0d7093bf8_2, inClass_44d0d7093bf8_2, and_assoc]
example : roleFor_44d0d7093bf8_2 true true false "机关" = some "原文并列范围" := by decide
example : roleFor_44d0d7093bf8_2 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_44d0d7093bf8_2 true true false "未列入的其他类别" = none := by decide
example : roleFor_44d0d7093bf8_2 true false false "机关" = none := by decide
example : roleFor_44d0d7093bf8_2 true true true "机关" = none := by decide

/- 《陕西省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a3923799f
原文节选
第十条（节选）　企业事业单位
按并列称谓核对人员和机关范围
-/
def participants_44d0d7093bf8_10 : List String := ["企业", "事业单位"]
def inClass_44d0d7093bf8_10 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_44d0d7093bf8_10)
def roleFor_44d0d7093bf8_10 (p q e : Bool) (cat : String) : Option String :=
  if inClass_44d0d7093bf8_10 p q e cat then some "原文并列范围" else none
theorem rule_44d0d7093bf8_10 (p q e : Bool) (cat : String) :
    roleFor_44d0d7093bf8_10 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_44d0d7093bf8_10 := by
  simp [roleFor_44d0d7093bf8_10, inClass_44d0d7093bf8_10, and_assoc]
example : roleFor_44d0d7093bf8_10 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_44d0d7093bf8_10 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_44d0d7093bf8_10 true true false "未列入的其他类别" = none := by decide
example : roleFor_44d0d7093bf8_10 true false false "企业" = none := by decide
example : roleFor_44d0d7093bf8_10 true true true "企业" = none := by decide

/- 《陕西省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a3923799f
原文节选
第十四条（节选）　县（市、区）人民政府
按并列称谓核对人员和机关范围
-/
def participants_44d0d7093bf8_14 : List String := ["县人民政府", "县级市人民政府", "区人民政府"]
def inClass_44d0d7093bf8_14 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_44d0d7093bf8_14)
def roleFor_44d0d7093bf8_14 (p q e : Bool) (cat : String) : Option String :=
  if inClass_44d0d7093bf8_14 p q e cat then some "原文并列范围" else none
theorem rule_44d0d7093bf8_14 (p q e : Bool) (cat : String) :
    roleFor_44d0d7093bf8_14 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_44d0d7093bf8_14 := by
  simp [roleFor_44d0d7093bf8_14, inClass_44d0d7093bf8_14, and_assoc]
example : roleFor_44d0d7093bf8_14 true true false "县人民政府" = some "原文并列范围" := by decide
example : roleFor_44d0d7093bf8_14 true true false "区人民政府" = some "原文并列范围" := by decide
example : roleFor_44d0d7093bf8_14 true true false "未列入的其他类别" = none := by decide
example : roleFor_44d0d7093bf8_14 true false false "县人民政府" = none := by decide
example : roleFor_44d0d7093bf8_14 true true true "县人民政府" = none := by decide

/- 《陕西省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a3923799f
原文节选
第三十九条（节选）　市、县（市、区）人民政府
按并列称谓核对人员和机关范围
-/
def participants_44d0d7093bf8_39 : List String := ["市人民政府", "县人民政府", "县级市人民政府", "区人民政府"]
def inClass_44d0d7093bf8_39 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_44d0d7093bf8_39)
def roleFor_44d0d7093bf8_39 (p q e : Bool) (cat : String) : Option String :=
  if inClass_44d0d7093bf8_39 p q e cat then some "原文并列范围" else none
theorem rule_44d0d7093bf8_39 (p q e : Bool) (cat : String) :
    roleFor_44d0d7093bf8_39 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_44d0d7093bf8_39 := by
  simp [roleFor_44d0d7093bf8_39, inClass_44d0d7093bf8_39, and_assoc]
example : roleFor_44d0d7093bf8_39 true true false "市人民政府" = some "原文并列范围" := by decide
example : roleFor_44d0d7093bf8_39 true true false "区人民政府" = some "原文并列范围" := by decide
example : roleFor_44d0d7093bf8_39 true true false "未列入的其他类别" = none := by decide
example : roleFor_44d0d7093bf8_39 true false false "市人民政府" = none := by decide
example : roleFor_44d0d7093bf8_39 true true true "市人民政府" = none := by decide

end LocalLaw.Supplement
