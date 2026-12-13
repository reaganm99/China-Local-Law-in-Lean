import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《天津市国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc9d5f0cef
原文节选
第十八条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_a3fc973fb8b5_18 : List String := ["单位", "个人"]
def inClass_a3fc973fb8b5_18 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_a3fc973fb8b5_18)
def roleFor_a3fc973fb8b5_18 (p q e : Bool) (cat : String) : Option String :=
  if inClass_a3fc973fb8b5_18 p q e cat then some "原文并列范围" else none
theorem rule_a3fc973fb8b5_18 (p q e : Bool) (cat : String) :
    roleFor_a3fc973fb8b5_18 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_a3fc973fb8b5_18 := by
  simp [roleFor_a3fc973fb8b5_18, inClass_a3fc973fb8b5_18, and_assoc]
example : roleFor_a3fc973fb8b5_18 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_a3fc973fb8b5_18 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_a3fc973fb8b5_18 true true false "未列入的其他类别" = none := by decide
example : roleFor_a3fc973fb8b5_18 true false false "单位" = none := by decide
example : roleFor_a3fc973fb8b5_18 true true true "单位" = none := by decide

/- 《天津市实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff4227664a9
原文节选
第十五条（节选）　市和区人民政府
按并列称谓核对人员和机关范围
-/
def participants_c64f659481e4_15 : List String := ["市人民政府", "区人民政府"]
def inClass_c64f659481e4_15 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_c64f659481e4_15)
def roleFor_c64f659481e4_15 (p q e : Bool) (cat : String) : Option String :=
  if inClass_c64f659481e4_15 p q e cat then some "原文并列范围" else none
theorem rule_c64f659481e4_15 (p q e : Bool) (cat : String) :
    roleFor_c64f659481e4_15 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_c64f659481e4_15 := by
  simp [roleFor_c64f659481e4_15, inClass_c64f659481e4_15, and_assoc]
example : roleFor_c64f659481e4_15 true true false "市人民政府" = some "原文并列范围" := by decide
example : roleFor_c64f659481e4_15 true true false "区人民政府" = some "原文并列范围" := by decide
example : roleFor_c64f659481e4_15 true true false "未列入的其他类别" = none := by decide
example : roleFor_c64f659481e4_15 true false false "市人民政府" = none := by decide
example : roleFor_c64f659481e4_15 true true true "市人民政府" = none := by decide

/- 《天津市实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff4227664a9
原文节选
第二十九条（节选）　市和区人民政府
按并列称谓核对人员和机关范围
-/
def participants_c64f659481e4_29 : List String := ["市人民政府", "区人民政府"]
def inClass_c64f659481e4_29 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_c64f659481e4_29)
def roleFor_c64f659481e4_29 (p q e : Bool) (cat : String) : Option String :=
  if inClass_c64f659481e4_29 p q e cat then some "原文并列范围" else none
theorem rule_c64f659481e4_29 (p q e : Bool) (cat : String) :
    roleFor_c64f659481e4_29 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_c64f659481e4_29 := by
  simp [roleFor_c64f659481e4_29, inClass_c64f659481e4_29, and_assoc]
example : roleFor_c64f659481e4_29 true true false "市人民政府" = some "原文并列范围" := by decide
example : roleFor_c64f659481e4_29 true true false "区人民政府" = some "原文并列范围" := by decide
example : roleFor_c64f659481e4_29 true true false "未列入的其他类别" = none := by decide
example : roleFor_c64f659481e4_29 true false false "市人民政府" = none := by decide
example : roleFor_c64f659481e4_29 true true true "市人民政府" = none := by decide

/- 《天津市网络安全和信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d763ae3b028eb
原文节选
第八条（节选）　市和区人民政府
按并列称谓核对人员和机关范围
-/
def participants_b60a6dd5fd31_8 : List String := ["市人民政府", "区人民政府"]
def inClass_b60a6dd5fd31_8 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_b60a6dd5fd31_8)
def roleFor_b60a6dd5fd31_8 (p q e : Bool) (cat : String) : Option String :=
  if inClass_b60a6dd5fd31_8 p q e cat then some "原文并列范围" else none
theorem rule_b60a6dd5fd31_8 (p q e : Bool) (cat : String) :
    roleFor_b60a6dd5fd31_8 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_b60a6dd5fd31_8 := by
  simp [roleFor_b60a6dd5fd31_8, inClass_b60a6dd5fd31_8, and_assoc]
example : roleFor_b60a6dd5fd31_8 true true false "市人民政府" = some "原文并列范围" := by decide
example : roleFor_b60a6dd5fd31_8 true true false "区人民政府" = some "原文并列范围" := by decide
example : roleFor_b60a6dd5fd31_8 true true false "未列入的其他类别" = none := by decide
example : roleFor_b60a6dd5fd31_8 true false false "市人民政府" = none := by decide
example : roleFor_b60a6dd5fd31_8 true true true "市人民政府" = none := by decide

end LocalLaw.Supplement
