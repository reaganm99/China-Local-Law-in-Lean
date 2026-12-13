import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《广西壮族自治区民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128424b7f01cc
原文节选
第七条（节选）　企业、事业单位
按并列称谓核对人员和机关范围
-/
def participants_50dd268ac7a5_7 : List String := ["企业", "事业单位"]
def inClass_50dd268ac7a5_7 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_50dd268ac7a5_7)
def roleFor_50dd268ac7a5_7 (p q e : Bool) (cat : String) : Option String :=
  if inClass_50dd268ac7a5_7 p q e cat then some "原文并列范围" else none
theorem rule_50dd268ac7a5_7 (p q e : Bool) (cat : String) :
    roleFor_50dd268ac7a5_7 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_50dd268ac7a5_7 := by
  simp [roleFor_50dd268ac7a5_7, inClass_50dd268ac7a5_7, and_assoc]
example : roleFor_50dd268ac7a5_7 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_50dd268ac7a5_7 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_50dd268ac7a5_7 true true false "未列入的其他类别" = none := by decide
example : roleFor_50dd268ac7a5_7 true false false "企业" = none := by decide
example : roleFor_50dd268ac7a5_7 true true true "企业" = none := by decide

/- 《广西壮族自治区民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128424b7f01cc
原文节选
第十四条（节选）　乡、镇人民政府
按并列称谓核对人员和机关范围
-/
def participants_50dd268ac7a5_14 : List String := ["乡人民政府", "镇人民政府"]
def inClass_50dd268ac7a5_14 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_50dd268ac7a5_14)
def roleFor_50dd268ac7a5_14 (p q e : Bool) (cat : String) : Option String :=
  if inClass_50dd268ac7a5_14 p q e cat then some "原文并列范围" else none
theorem rule_50dd268ac7a5_14 (p q e : Bool) (cat : String) :
    roleFor_50dd268ac7a5_14 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_50dd268ac7a5_14 := by
  simp [roleFor_50dd268ac7a5_14, inClass_50dd268ac7a5_14, and_assoc]
example : roleFor_50dd268ac7a5_14 true true false "乡人民政府" = some "原文并列范围" := by decide
example : roleFor_50dd268ac7a5_14 true true false "镇人民政府" = some "原文并列范围" := by decide
example : roleFor_50dd268ac7a5_14 true true false "未列入的其他类别" = none := by decide
example : roleFor_50dd268ac7a5_14 true false false "乡人民政府" = none := by decide
example : roleFor_50dd268ac7a5_14 true true true "乡人民政府" = none := by decide

/- 《广西壮族自治区民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128424b7f01cc
原文节选
第十五条（节选）　县（市、区）人民政府
按并列称谓核对人员和机关范围
-/
def participants_50dd268ac7a5_15 : List String := ["县人民政府", "县级市人民政府", "区人民政府"]
def inClass_50dd268ac7a5_15 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_50dd268ac7a5_15)
def roleFor_50dd268ac7a5_15 (p q e : Bool) (cat : String) : Option String :=
  if inClass_50dd268ac7a5_15 p q e cat then some "原文并列范围" else none
theorem rule_50dd268ac7a5_15 (p q e : Bool) (cat : String) :
    roleFor_50dd268ac7a5_15 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_50dd268ac7a5_15 := by
  simp [roleFor_50dd268ac7a5_15, inClass_50dd268ac7a5_15, and_assoc]
example : roleFor_50dd268ac7a5_15 true true false "县人民政府" = some "原文并列范围" := by decide
example : roleFor_50dd268ac7a5_15 true true false "区人民政府" = some "原文并列范围" := by decide
example : roleFor_50dd268ac7a5_15 true true false "未列入的其他类别" = none := by decide
example : roleFor_50dd268ac7a5_15 true false false "县人民政府" = none := by decide
example : roleFor_50dd268ac7a5_15 true true true "县人民政府" = none := by decide

/- 《广西壮族自治区民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128424b7f01cc
原文节选
第十八条（节选）　企业、事业单位
按并列称谓核对人员和机关范围
-/
def participants_50dd268ac7a5_18 : List String := ["企业", "事业单位"]
def inClass_50dd268ac7a5_18 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_50dd268ac7a5_18)
def roleFor_50dd268ac7a5_18 (p q e : Bool) (cat : String) : Option String :=
  if inClass_50dd268ac7a5_18 p q e cat then some "原文并列范围" else none
theorem rule_50dd268ac7a5_18 (p q e : Bool) (cat : String) :
    roleFor_50dd268ac7a5_18 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_50dd268ac7a5_18 := by
  simp [roleFor_50dd268ac7a5_18, inClass_50dd268ac7a5_18, and_assoc]
example : roleFor_50dd268ac7a5_18 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_50dd268ac7a5_18 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_50dd268ac7a5_18 true true false "未列入的其他类别" = none := by decide
example : roleFor_50dd268ac7a5_18 true false false "企业" = none := by decide
example : roleFor_50dd268ac7a5_18 true true true "企业" = none := by decide

end LocalLaw.Supplement
