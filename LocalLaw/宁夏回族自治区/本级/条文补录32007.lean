import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区人民武装工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a2598798c
原文节选
第二条（节选）　机关、团体、企业事业单位
按并列称谓核对人员和机关范围
-/
def participants_256171ac2db3_2 : List String := ["机关", "团体", "企业", "事业单位"]
def inClass_256171ac2db3_2 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_256171ac2db3_2)
def roleFor_256171ac2db3_2 (p q e : Bool) (cat : String) : Option String :=
  if inClass_256171ac2db3_2 p q e cat then some "原文并列范围" else none
theorem rule_256171ac2db3_2 (p q e : Bool) (cat : String) :
    roleFor_256171ac2db3_2 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_256171ac2db3_2 := by
  simp [roleFor_256171ac2db3_2, inClass_256171ac2db3_2, and_assoc]
example : roleFor_256171ac2db3_2 true true false "机关" = some "原文并列范围" := by decide
example : roleFor_256171ac2db3_2 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_256171ac2db3_2 true true false "未列入的其他类别" = none := by decide
example : roleFor_256171ac2db3_2 true false false "机关" = none := by decide
example : roleFor_256171ac2db3_2 true true true "机关" = none := by decide

/- 《宁夏回族自治区人民武装工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a2598798c
原文节选
第二十七条（节选）　企业事业单位
按并列称谓核对人员和机关范围
-/
def participants_256171ac2db3_27 : List String := ["企业", "事业单位"]
def inClass_256171ac2db3_27 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_256171ac2db3_27)
def roleFor_256171ac2db3_27 (p q e : Bool) (cat : String) : Option String :=
  if inClass_256171ac2db3_27 p q e cat then some "原文并列范围" else none
theorem rule_256171ac2db3_27 (p q e : Bool) (cat : String) :
    roleFor_256171ac2db3_27 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_256171ac2db3_27 := by
  simp [roleFor_256171ac2db3_27, inClass_256171ac2db3_27, and_assoc]
example : roleFor_256171ac2db3_27 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_256171ac2db3_27 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_256171ac2db3_27 true true false "未列入的其他类别" = none := by decide
example : roleFor_256171ac2db3_27 true false false "企业" = none := by decide
example : roleFor_256171ac2db3_27 true true true "企业" = none := by decide

/- 《宁夏回族自治区人民武装工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a2598798c
原文节选
第四十三条（节选）　企业事业单位
按并列称谓核对人员和机关范围
-/
def participants_256171ac2db3_43 : List String := ["企业", "事业单位"]
def inClass_256171ac2db3_43 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_256171ac2db3_43)
def roleFor_256171ac2db3_43 (p q e : Bool) (cat : String) : Option String :=
  if inClass_256171ac2db3_43 p q e cat then some "原文并列范围" else none
theorem rule_256171ac2db3_43 (p q e : Bool) (cat : String) :
    roleFor_256171ac2db3_43 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_256171ac2db3_43 := by
  simp [roleFor_256171ac2db3_43, inClass_256171ac2db3_43, and_assoc]
example : roleFor_256171ac2db3_43 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_256171ac2db3_43 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_256171ac2db3_43 true true false "未列入的其他类别" = none := by decide
example : roleFor_256171ac2db3_43 true false false "企业" = none := by decide
example : roleFor_256171ac2db3_43 true true true "企业" = none := by decide

/- 《宁夏回族自治区实施《中华人民共和国国防教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb80da87151a
原文节选
第二条（节选）　企业事业单位
按并列称谓核对人员和机关范围
-/
def participants_d3b9d52bebc2_2 : List String := ["企业", "事业单位"]
def inClass_d3b9d52bebc2_2 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_d3b9d52bebc2_2)
def roleFor_d3b9d52bebc2_2 (p q e : Bool) (cat : String) : Option String :=
  if inClass_d3b9d52bebc2_2 p q e cat then some "原文并列范围" else none
theorem rule_d3b9d52bebc2_2 (p q e : Bool) (cat : String) :
    roleFor_d3b9d52bebc2_2 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_d3b9d52bebc2_2 := by
  simp [roleFor_d3b9d52bebc2_2, inClass_d3b9d52bebc2_2, and_assoc]
example : roleFor_d3b9d52bebc2_2 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_d3b9d52bebc2_2 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_d3b9d52bebc2_2 true true false "未列入的其他类别" = none := by decide
example : roleFor_d3b9d52bebc2_2 true false false "企业" = none := by decide
example : roleFor_d3b9d52bebc2_2 true true true "企业" = none := by decide

/- 《宁夏回族自治区实施《中华人民共和国国防教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb80da87151a
原文节选
第十六条（节选）　企业事业单位
按并列称谓核对人员和机关范围
-/
def participants_d3b9d52bebc2_16 : List String := ["企业", "事业单位"]
def inClass_d3b9d52bebc2_16 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_d3b9d52bebc2_16)
def roleFor_d3b9d52bebc2_16 (p q e : Bool) (cat : String) : Option String :=
  if inClass_d3b9d52bebc2_16 p q e cat then some "原文并列范围" else none
theorem rule_d3b9d52bebc2_16 (p q e : Bool) (cat : String) :
    roleFor_d3b9d52bebc2_16 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_d3b9d52bebc2_16 := by
  simp [roleFor_d3b9d52bebc2_16, inClass_d3b9d52bebc2_16, and_assoc]
example : roleFor_d3b9d52bebc2_16 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_d3b9d52bebc2_16 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_d3b9d52bebc2_16 true true false "未列入的其他类别" = none := by decide
example : roleFor_d3b9d52bebc2_16 true false false "企业" = none := by decide
example : roleFor_d3b9d52bebc2_16 true true true "企业" = none := by decide

end LocalLaw.Supplement
