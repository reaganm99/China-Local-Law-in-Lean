import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《北京市人民防空条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dd4aa4e42
原文节选
第四十二条（节选）　乡镇人民政府
按并列称谓核对人员和机关范围
-/
def participants_233cc09763ac_42 : List String := ["乡人民政府", "镇人民政府"]
def inClass_233cc09763ac_42 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_233cc09763ac_42)
def roleFor_233cc09763ac_42 (p q e : Bool) (cat : String) : Option String :=
  if inClass_233cc09763ac_42 p q e cat then some "原文并列范围" else none
theorem rule_233cc09763ac_42 (p q e : Bool) (cat : String) :
    roleFor_233cc09763ac_42 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_233cc09763ac_42 := by
  simp [roleFor_233cc09763ac_42, inClass_233cc09763ac_42, and_assoc]
example : roleFor_233cc09763ac_42 true true false "乡人民政府" = some "原文并列范围" := by decide
example : roleFor_233cc09763ac_42 true true false "镇人民政府" = some "原文并列范围" := by decide
example : roleFor_233cc09763ac_42 true true false "未列入的其他类别" = none := by decide
example : roleFor_233cc09763ac_42 true false false "乡人民政府" = none := by decide
example : roleFor_233cc09763ac_42 true true true "乡人民政府" = none := by decide

/- 《北京市民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f56854fbd
原文节选
第五条（节选）　企业、事业单位
按并列称谓核对人员和机关范围
-/
def participants_c5e5fcb31220_5 : List String := ["企业", "事业单位"]
def inClass_c5e5fcb31220_5 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_c5e5fcb31220_5)
def roleFor_c5e5fcb31220_5 (p q e : Bool) (cat : String) : Option String :=
  if inClass_c5e5fcb31220_5 p q e cat then some "原文并列范围" else none
theorem rule_c5e5fcb31220_5 (p q e : Bool) (cat : String) :
    roleFor_c5e5fcb31220_5 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_c5e5fcb31220_5 := by
  simp [roleFor_c5e5fcb31220_5, inClass_c5e5fcb31220_5, and_assoc]
example : roleFor_c5e5fcb31220_5 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_c5e5fcb31220_5 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_c5e5fcb31220_5 true true false "未列入的其他类别" = none := by decide
example : roleFor_c5e5fcb31220_5 true false false "企业" = none := by decide
example : roleFor_c5e5fcb31220_5 true true true "企业" = none := by decide

/- 《北京市民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f56854fbd
原文节选
第九条（节选）　乡、镇人民政府和街道办事处
按并列称谓核对人员和机关范围
-/
def participants_c5e5fcb31220_9 : List String := ["乡人民政府", "镇人民政府", "街道办事处"]
def inClass_c5e5fcb31220_9 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_c5e5fcb31220_9)
def roleFor_c5e5fcb31220_9 (p q e : Bool) (cat : String) : Option String :=
  if inClass_c5e5fcb31220_9 p q e cat then some "原文并列范围" else none
theorem rule_c5e5fcb31220_9 (p q e : Bool) (cat : String) :
    roleFor_c5e5fcb31220_9 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_c5e5fcb31220_9 := by
  simp [roleFor_c5e5fcb31220_9, inClass_c5e5fcb31220_9, and_assoc]
example : roleFor_c5e5fcb31220_9 true true false "乡人民政府" = some "原文并列范围" := by decide
example : roleFor_c5e5fcb31220_9 true true false "街道办事处" = some "原文并列范围" := by decide
example : roleFor_c5e5fcb31220_9 true true false "未列入的其他类别" = none := by decide
example : roleFor_c5e5fcb31220_9 true false false "乡人民政府" = none := by decide
example : roleFor_c5e5fcb31220_9 true true true "乡人民政府" = none := by decide

/- 《北京市民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f56854fbd
原文节选
第十七条（节选）　企业、事业单位
按并列称谓核对人员和机关范围
-/
def participants_c5e5fcb31220_17 : List String := ["企业", "事业单位"]
def inClass_c5e5fcb31220_17 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_c5e5fcb31220_17)
def roleFor_c5e5fcb31220_17 (p q e : Bool) (cat : String) : Option String :=
  if inClass_c5e5fcb31220_17 p q e cat then some "原文并列范围" else none
theorem rule_c5e5fcb31220_17 (p q e : Bool) (cat : String) :
    roleFor_c5e5fcb31220_17 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_c5e5fcb31220_17 := by
  simp [roleFor_c5e5fcb31220_17, inClass_c5e5fcb31220_17, and_assoc]
example : roleFor_c5e5fcb31220_17 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_c5e5fcb31220_17 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_c5e5fcb31220_17 true true false "未列入的其他类别" = none := by decide
example : roleFor_c5e5fcb31220_17 true false false "企业" = none := by decide
example : roleFor_c5e5fcb31220_17 true true true "企业" = none := by decide

end LocalLaw.Supplement
