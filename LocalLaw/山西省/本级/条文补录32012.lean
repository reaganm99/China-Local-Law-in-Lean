import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《山西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281507ff55b4
原文节选
第二条（节选）　组织和个人
按并列称谓核对人员和机关范围
-/
def participants_eee1ab8ac9ee_2 : List String := ["组织", "个人"]
def inClass_eee1ab8ac9ee_2 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_eee1ab8ac9ee_2)
def roleFor_eee1ab8ac9ee_2 (p q e : Bool) (cat : String) : Option String :=
  if inClass_eee1ab8ac9ee_2 p q e cat then some "原文并列范围" else none
theorem rule_eee1ab8ac9ee_2 (p q e : Bool) (cat : String) :
    roleFor_eee1ab8ac9ee_2 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_eee1ab8ac9ee_2 := by
  simp [roleFor_eee1ab8ac9ee_2, inClass_eee1ab8ac9ee_2, and_assoc]
example : roleFor_eee1ab8ac9ee_2 true true false "组织" = some "原文并列范围" := by decide
example : roleFor_eee1ab8ac9ee_2 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_eee1ab8ac9ee_2 true true false "未列入的其他类别" = none := by decide
example : roleFor_eee1ab8ac9ee_2 true false false "组织" = none := by decide
example : roleFor_eee1ab8ac9ee_2 true true true "组织" = none := by decide

/- 《山西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281507ff55b4
原文节选
第八条（节选）　企业、事业单位
按并列称谓核对人员和机关范围
-/
def participants_eee1ab8ac9ee_8 : List String := ["企业", "事业单位"]
def inClass_eee1ab8ac9ee_8 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_eee1ab8ac9ee_8)
def roleFor_eee1ab8ac9ee_8 (p q e : Bool) (cat : String) : Option String :=
  if inClass_eee1ab8ac9ee_8 p q e cat then some "原文并列范围" else none
theorem rule_eee1ab8ac9ee_8 (p q e : Bool) (cat : String) :
    roleFor_eee1ab8ac9ee_8 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_eee1ab8ac9ee_8 := by
  simp [roleFor_eee1ab8ac9ee_8, inClass_eee1ab8ac9ee_8, and_assoc]
example : roleFor_eee1ab8ac9ee_8 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_eee1ab8ac9ee_8 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_eee1ab8ac9ee_8 true true false "未列入的其他类别" = none := by decide
example : roleFor_eee1ab8ac9ee_8 true false false "企业" = none := by decide
example : roleFor_eee1ab8ac9ee_8 true true true "企业" = none := by decide

/- 《山西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281507ff55b4
原文节选
第二十六条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_eee1ab8ac9ee_26 : List String := ["单位", "个人"]
def inClass_eee1ab8ac9ee_26 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_eee1ab8ac9ee_26)
def roleFor_eee1ab8ac9ee_26 (p q e : Bool) (cat : String) : Option String :=
  if inClass_eee1ab8ac9ee_26 p q e cat then some "原文并列范围" else none
theorem rule_eee1ab8ac9ee_26 (p q e : Bool) (cat : String) :
    roleFor_eee1ab8ac9ee_26 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_eee1ab8ac9ee_26 := by
  simp [roleFor_eee1ab8ac9ee_26, inClass_eee1ab8ac9ee_26, and_assoc]
example : roleFor_eee1ab8ac9ee_26 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_eee1ab8ac9ee_26 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_eee1ab8ac9ee_26 true true false "未列入的其他类别" = none := by decide
example : roleFor_eee1ab8ac9ee_26 true false false "单位" = none := by decide
example : roleFor_eee1ab8ac9ee_26 true true true "单位" = none := by decide

/- 《山西省实施《中华人民共和国国防教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d092a5e41
原文节选
第五条（节选）　工会、共产主义青年团、妇女联合会
按并列称谓核对人员和机关范围
-/
def participants_f9f04e62cf01_5 : List String := ["工会", "共产主义青年团", "妇女联合会"]
def inClass_f9f04e62cf01_5 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_f9f04e62cf01_5)
def roleFor_f9f04e62cf01_5 (p q e : Bool) (cat : String) : Option String :=
  if inClass_f9f04e62cf01_5 p q e cat then some "原文并列范围" else none
theorem rule_f9f04e62cf01_5 (p q e : Bool) (cat : String) :
    roleFor_f9f04e62cf01_5 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_f9f04e62cf01_5 := by
  simp [roleFor_f9f04e62cf01_5, inClass_f9f04e62cf01_5, and_assoc]
example : roleFor_f9f04e62cf01_5 true true false "工会" = some "原文并列范围" := by decide
example : roleFor_f9f04e62cf01_5 true true false "妇女联合会" = some "原文并列范围" := by decide
example : roleFor_f9f04e62cf01_5 true true false "未列入的其他类别" = none := by decide
example : roleFor_f9f04e62cf01_5 true false false "工会" = none := by decide
example : roleFor_f9f04e62cf01_5 true true true "工会" = none := by decide

/- 《山西省实施《中华人民共和国国防教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d092a5e41
原文节选
第八条（节选）　企业、事业单位
按并列称谓核对人员和机关范围
-/
def participants_f9f04e62cf01_8 : List String := ["企业", "事业单位"]
def inClass_f9f04e62cf01_8 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_f9f04e62cf01_8)
def roleFor_f9f04e62cf01_8 (p q e : Bool) (cat : String) : Option String :=
  if inClass_f9f04e62cf01_8 p q e cat then some "原文并列范围" else none
theorem rule_f9f04e62cf01_8 (p q e : Bool) (cat : String) :
    roleFor_f9f04e62cf01_8 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_f9f04e62cf01_8 := by
  simp [roleFor_f9f04e62cf01_8, inClass_f9f04e62cf01_8, and_assoc]
example : roleFor_f9f04e62cf01_8 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_f9f04e62cf01_8 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_f9f04e62cf01_8 true true false "未列入的其他类别" = none := by decide
example : roleFor_f9f04e62cf01_8 true false false "企业" = none := by decide
example : roleFor_f9f04e62cf01_8 true true true "企业" = none := by decide

end LocalLaw.Supplement
