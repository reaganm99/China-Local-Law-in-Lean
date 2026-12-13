import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《福州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3704be534406
原文节选
第二十四条（节选）　乡（镇）人民政府、街道办事处
按并列称谓核对人员和机关范围
-/
def participants_d74f3835b931_24 : List String := ["乡人民政府", "镇人民政府", "街道办事处"]
def inClass_d74f3835b931_24 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_d74f3835b931_24)
def roleFor_d74f3835b931_24 (p q e : Bool) (cat : String) : Option String :=
  if inClass_d74f3835b931_24 p q e cat then some "原文并列范围" else none
theorem rule_d74f3835b931_24 (p q e : Bool) (cat : String) :
    roleFor_d74f3835b931_24 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_d74f3835b931_24 := by
  simp [roleFor_d74f3835b931_24, inClass_d74f3835b931_24, and_assoc]
example : roleFor_d74f3835b931_24 true true false "乡人民政府" = some "原文并列范围" := by decide
example : roleFor_d74f3835b931_24 true true false "街道办事处" = some "原文并列范围" := by decide
example : roleFor_d74f3835b931_24 true true false "未列入的其他类别" = none := by decide
example : roleFor_d74f3835b931_24 true false false "乡人民政府" = none := by decide
example : roleFor_d74f3835b931_24 true true true "乡人民政府" = none := by decide

/- 《福建省“福建土楼”世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b8c0f4c66
原文节选
第十三条（节选）　单位和个人不得
地方分句所列主体与事项类别
-/
def participants_1a48c0d79d73_13 : List String := ["单位", "个人"]
def inClass_1a48c0d79d73_13 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_1a48c0d79d73_13)
def roleFor_1a48c0d79d73_13 (p q e : Bool) (cat : String) : Option String :=
  if inClass_1a48c0d79d73_13 p q e cat then some "禁止事项" else none
theorem rule_1a48c0d79d73_13 (p q e : Bool) (cat : String) :
    roleFor_1a48c0d79d73_13 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_1a48c0d79d73_13 := by
  simp [roleFor_1a48c0d79d73_13, inClass_1a48c0d79d73_13, and_assoc]
example : roleFor_1a48c0d79d73_13 true true false "单位" = some "禁止事项" := by decide
example : roleFor_1a48c0d79d73_13 true true false "个人" = some "禁止事项" := by decide
example : roleFor_1a48c0d79d73_13 true true false "未列入的其他类别" = none := by decide
example : roleFor_1a48c0d79d73_13 true false false "单位" = none := by decide
example : roleFor_1a48c0d79d73_13 true true true "单位" = none := by decide

/- 《福建省保护华侨房屋租赁权益的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285452fc13d4
原文节选
第三条（节选）　个人和单位不得
地方分句所列主体与事项类别
-/
def participants_6e78ac9ad7a7_3 : List String := ["个人", "单位"]
def inClass_6e78ac9ad7a7_3 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_6e78ac9ad7a7_3)
def roleFor_6e78ac9ad7a7_3 (p q e : Bool) (cat : String) : Option String :=
  if inClass_6e78ac9ad7a7_3 p q e cat then some "禁止事项" else none
theorem rule_6e78ac9ad7a7_3 (p q e : Bool) (cat : String) :
    roleFor_6e78ac9ad7a7_3 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_6e78ac9ad7a7_3 := by
  simp [roleFor_6e78ac9ad7a7_3, inClass_6e78ac9ad7a7_3, and_assoc]
example : roleFor_6e78ac9ad7a7_3 true true false "个人" = some "禁止事项" := by decide
example : roleFor_6e78ac9ad7a7_3 true true false "单位" = some "禁止事项" := by decide
example : roleFor_6e78ac9ad7a7_3 true true false "未列入的其他类别" = none := by decide
example : roleFor_6e78ac9ad7a7_3 true false false "个人" = none := by decide
example : roleFor_6e78ac9ad7a7_3 true true true "个人" = none := by decide

/- 《福建省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5532e3580
原文节选
第八条（节选）　公民、法人和其他组织
按并列称谓核对人员和机关范围
-/
def participants_7241dc953955_8 : List String := ["公民", "法人", "其他组织"]
def inClass_7241dc953955_8 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_7241dc953955_8)
def roleFor_7241dc953955_8 (p q e : Bool) (cat : String) : Option String :=
  if inClass_7241dc953955_8 p q e cat then some "原文并列范围" else none
theorem rule_7241dc953955_8 (p q e : Bool) (cat : String) :
    roleFor_7241dc953955_8 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_7241dc953955_8 := by
  simp [roleFor_7241dc953955_8, inClass_7241dc953955_8, and_assoc]
example : roleFor_7241dc953955_8 true true false "公民" = some "原文并列范围" := by decide
example : roleFor_7241dc953955_8 true true false "其他组织" = some "原文并列范围" := by decide
example : roleFor_7241dc953955_8 true true false "未列入的其他类别" = none := by decide
example : roleFor_7241dc953955_8 true false false "公民" = none := by decide
example : roleFor_7241dc953955_8 true true true "公民" = none := by decide

/- 《福建省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a046ba8499283f
原文节选
第二十三条（节选）　企业事业单位
按并列称谓核对人员和机关范围
-/
def participants_b68f96ee18c7_23 : List String := ["企业", "事业单位"]
def inClass_b68f96ee18c7_23 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_b68f96ee18c7_23)
def roleFor_b68f96ee18c7_23 (p q e : Bool) (cat : String) : Option String :=
  if inClass_b68f96ee18c7_23 p q e cat then some "原文并列范围" else none
theorem rule_b68f96ee18c7_23 (p q e : Bool) (cat : String) :
    roleFor_b68f96ee18c7_23 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_b68f96ee18c7_23 := by
  simp [roleFor_b68f96ee18c7_23, inClass_b68f96ee18c7_23, and_assoc]
example : roleFor_b68f96ee18c7_23 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_b68f96ee18c7_23 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_b68f96ee18c7_23 true true false "未列入的其他类别" = none := by decide
example : roleFor_b68f96ee18c7_23 true false false "企业" = none := by decide
example : roleFor_b68f96ee18c7_23 true true true "企业" = none := by decide

/- 《福建省沿海防护林条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fcd4f2704b4e
原文节选
第十四条（节选）　企业事业单位
按并列称谓核对人员和机关范围
-/
def participants_dadd7591e1dd_14 : List String := ["企业", "事业单位"]
def inClass_dadd7591e1dd_14 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_dadd7591e1dd_14)
def roleFor_dadd7591e1dd_14 (p q e : Bool) (cat : String) : Option String :=
  if inClass_dadd7591e1dd_14 p q e cat then some "原文并列范围" else none
theorem rule_dadd7591e1dd_14 (p q e : Bool) (cat : String) :
    roleFor_dadd7591e1dd_14 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_dadd7591e1dd_14 := by
  simp [roleFor_dadd7591e1dd_14, inClass_dadd7591e1dd_14, and_assoc]
example : roleFor_dadd7591e1dd_14 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_dadd7591e1dd_14 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_dadd7591e1dd_14 true true false "未列入的其他类别" = none := by decide
example : roleFor_dadd7591e1dd_14 true false false "企业" = none := by decide
example : roleFor_dadd7591e1dd_14 true true true "企业" = none := by decide

/- 《福建省海岸治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05a1a30e6df4
原文节选
第十条（节选）　企业事业单位
按并列称谓核对人员和机关范围
-/
def participants_2a297d8fe7c6_10 : List String := ["企业", "事业单位"]
def inClass_2a297d8fe7c6_10 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_2a297d8fe7c6_10)
def roleFor_2a297d8fe7c6_10 (p q e : Bool) (cat : String) : Option String :=
  if inClass_2a297d8fe7c6_10 p q e cat then some "原文并列范围" else none
theorem rule_2a297d8fe7c6_10 (p q e : Bool) (cat : String) :
    roleFor_2a297d8fe7c6_10 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_2a297d8fe7c6_10 := by
  simp [roleFor_2a297d8fe7c6_10, inClass_2a297d8fe7c6_10, and_assoc]
example : roleFor_2a297d8fe7c6_10 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_2a297d8fe7c6_10 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_2a297d8fe7c6_10 true true false "未列入的其他类别" = none := by decide
example : roleFor_2a297d8fe7c6_10 true false false "企业" = none := by decide
example : roleFor_2a297d8fe7c6_10 true true true "企业" = none := by decide

/- 《福建省海岸治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05a1a30e6df4
原文节选
第二十七条（节选）　乡镇人民政府、街道办事处可以
地方分句所列主体与事项类别
-/
def participants_2a297d8fe7c6_27 : List String := ["乡人民政府", "镇人民政府", "街道办事处"]
def inClass_2a297d8fe7c6_27 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_2a297d8fe7c6_27)
def roleFor_2a297d8fe7c6_27 (p q e : Bool) (cat : String) : Option String :=
  if inClass_2a297d8fe7c6_27 p q e cat then some "可选事项" else none
theorem rule_2a297d8fe7c6_27 (p q e : Bool) (cat : String) :
    roleFor_2a297d8fe7c6_27 p q e cat = some "可选事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_2a297d8fe7c6_27 := by
  simp [roleFor_2a297d8fe7c6_27, inClass_2a297d8fe7c6_27, and_assoc]
example : roleFor_2a297d8fe7c6_27 true true false "乡人民政府" = some "可选事项" := by decide
example : roleFor_2a297d8fe7c6_27 true true false "街道办事处" = some "可选事项" := by decide
example : roleFor_2a297d8fe7c6_27 true true false "未列入的其他类别" = none := by decide
example : roleFor_2a297d8fe7c6_27 true false false "乡人民政府" = none := by decide
example : roleFor_2a297d8fe7c6_27 true true true "乡人民政府" = none := by decide

end LocalLaw.Supplement
