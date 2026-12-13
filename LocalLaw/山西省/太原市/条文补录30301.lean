import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《太原市动物和动物产品检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cc1313cd022cd
原文节选
第五条（节选）　单位和个人有权
地方分句所列主体与事项类别
-/
def participants_6db6170ec30e_5 : List String := ["单位", "个人"]
def inClass_6db6170ec30e_5 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_6db6170ec30e_5)
def roleFor_6db6170ec30e_5 (p q e : Bool) (cat : String) : Option String :=
  if inClass_6db6170ec30e_5 p q e cat then some "权利事项" else none
theorem rule_6db6170ec30e_5 (p q e : Bool) (cat : String) :
    roleFor_6db6170ec30e_5 p q e cat = some "权利事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_6db6170ec30e_5 := by
  simp [roleFor_6db6170ec30e_5, inClass_6db6170ec30e_5, and_assoc]
example : roleFor_6db6170ec30e_5 true true false "单位" = some "权利事项" := by decide
example : roleFor_6db6170ec30e_5 true true false "个人" = some "权利事项" := by decide
example : roleFor_6db6170ec30e_5 true true false "未列入的其他类别" = none := by decide
example : roleFor_6db6170ec30e_5 true false false "单位" = none := by decide
example : roleFor_6db6170ec30e_5 true true true "单位" = none := by decide

/- 《太原市动物和动物产品检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cc1313cd022cd
原文节选
第二十八条（节选）　单位和个人不得
地方分句所列主体与事项类别
-/
def participants_6db6170ec30e_28 : List String := ["单位", "个人"]
def inClass_6db6170ec30e_28 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_6db6170ec30e_28)
def roleFor_6db6170ec30e_28 (p q e : Bool) (cat : String) : Option String :=
  if inClass_6db6170ec30e_28 p q e cat then some "禁止事项" else none
theorem rule_6db6170ec30e_28 (p q e : Bool) (cat : String) :
    roleFor_6db6170ec30e_28 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_6db6170ec30e_28 := by
  simp [roleFor_6db6170ec30e_28, inClass_6db6170ec30e_28, and_assoc]
example : roleFor_6db6170ec30e_28 true true false "单位" = some "禁止事项" := by decide
example : roleFor_6db6170ec30e_28 true true false "个人" = some "禁止事项" := by decide
example : roleFor_6db6170ec30e_28 true true false "未列入的其他类别" = none := by decide
example : roleFor_6db6170ec30e_28 true false false "单位" = none := by decide
example : roleFor_6db6170ec30e_28 true true true "单位" = none := by decide

/- 《太原市绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aaeae5bb3
原文节选
第十七条（节选）　县（市、区）人民政府
按并列称谓核对人员和机关范围
-/
def participants_85861e3d6f3a_17 : List String := ["县人民政府", "县级市人民政府", "区人民政府"]
def inClass_85861e3d6f3a_17 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_85861e3d6f3a_17)
def roleFor_85861e3d6f3a_17 (p q e : Bool) (cat : String) : Option String :=
  if inClass_85861e3d6f3a_17 p q e cat then some "原文并列范围" else none
theorem rule_85861e3d6f3a_17 (p q e : Bool) (cat : String) :
    roleFor_85861e3d6f3a_17 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_85861e3d6f3a_17 := by
  simp [roleFor_85861e3d6f3a_17, inClass_85861e3d6f3a_17, and_assoc]
example : roleFor_85861e3d6f3a_17 true true false "县人民政府" = some "原文并列范围" := by decide
example : roleFor_85861e3d6f3a_17 true true false "区人民政府" = some "原文并列范围" := by decide
example : roleFor_85861e3d6f3a_17 true true false "未列入的其他类别" = none := by decide
example : roleFor_85861e3d6f3a_17 true false false "县人民政府" = none := by decide
example : roleFor_85861e3d6f3a_17 true true true "县人民政府" = none := by decide

/- 《太原市绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aaeae5bb3
原文节选
第四十条（节选）　市、县（市、区）人民政府
按并列称谓核对人员和机关范围
-/
def participants_85861e3d6f3a_40 : List String := ["市人民政府", "县人民政府", "县级市人民政府", "区人民政府"]
def inClass_85861e3d6f3a_40 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_85861e3d6f3a_40)
def roleFor_85861e3d6f3a_40 (p q e : Bool) (cat : String) : Option String :=
  if inClass_85861e3d6f3a_40 p q e cat then some "原文并列范围" else none
theorem rule_85861e3d6f3a_40 (p q e : Bool) (cat : String) :
    roleFor_85861e3d6f3a_40 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_85861e3d6f3a_40 := by
  simp [roleFor_85861e3d6f3a_40, inClass_85861e3d6f3a_40, and_assoc]
example : roleFor_85861e3d6f3a_40 true true false "市人民政府" = some "原文并列范围" := by decide
example : roleFor_85861e3d6f3a_40 true true false "区人民政府" = some "原文并列范围" := by decide
example : roleFor_85861e3d6f3a_40 true true false "未列入的其他类别" = none := by decide
example : roleFor_85861e3d6f3a_40 true false false "市人民政府" = none := by decide
example : roleFor_85861e3d6f3a_40 true true true "市人民政府" = none := by decide

/- 《太原市绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aaeae5bb3
原文节选
第五十一条（节选）　市、县（市、区）人民政府
按并列称谓核对人员和机关范围
-/
def participants_85861e3d6f3a_51 : List String := ["市人民政府", "县人民政府", "县级市人民政府", "区人民政府"]
def inClass_85861e3d6f3a_51 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_85861e3d6f3a_51)
def roleFor_85861e3d6f3a_51 (p q e : Bool) (cat : String) : Option String :=
  if inClass_85861e3d6f3a_51 p q e cat then some "原文并列范围" else none
theorem rule_85861e3d6f3a_51 (p q e : Bool) (cat : String) :
    roleFor_85861e3d6f3a_51 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_85861e3d6f3a_51 := by
  simp [roleFor_85861e3d6f3a_51, inClass_85861e3d6f3a_51, and_assoc]
example : roleFor_85861e3d6f3a_51 true true false "市人民政府" = some "原文并列范围" := by decide
example : roleFor_85861e3d6f3a_51 true true false "区人民政府" = some "原文并列范围" := by decide
example : roleFor_85861e3d6f3a_51 true true false "未列入的其他类别" = none := by decide
example : roleFor_85861e3d6f3a_51 true false false "市人民政府" = none := by decide
example : roleFor_85861e3d6f3a_51 true true true "市人民政府" = none := by decide

end LocalLaw.Supplement
