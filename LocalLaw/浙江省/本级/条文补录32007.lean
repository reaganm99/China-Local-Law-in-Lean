import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《浙江省国防教育条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752eef14be0634
原文节选
第二十四条（节选）　企业、事业单位
按并列称谓核对人员和机关范围
-/
def participants_f85d4123949c_24 : List String := ["企业", "事业单位"]
def inClass_f85d4123949c_24 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_f85d4123949c_24)
def roleFor_f85d4123949c_24 (p q e : Bool) (cat : String) : Option String :=
  if inClass_f85d4123949c_24 p q e cat then some "原文并列范围" else none
theorem rule_f85d4123949c_24 (p q e : Bool) (cat : String) :
    roleFor_f85d4123949c_24 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_f85d4123949c_24 := by
  simp [roleFor_f85d4123949c_24, inClass_f85d4123949c_24, and_assoc]
example : roleFor_f85d4123949c_24 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_f85d4123949c_24 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_f85d4123949c_24 true true false "未列入的其他类别" = none := by decide
example : roleFor_f85d4123949c_24 true false false "企业" = none := by decide
example : roleFor_f85d4123949c_24 true true true "企业" = none := by decide

/- 《浙江省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176845009f9117a
原文节选
第十二条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_c32c259efb03_12 : List String := ["单位", "个人"]
def inClass_c32c259efb03_12 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_c32c259efb03_12)
def roleFor_c32c259efb03_12 (p q e : Bool) (cat : String) : Option String :=
  if inClass_c32c259efb03_12 p q e cat then some "原文并列范围" else none
theorem rule_c32c259efb03_12 (p q e : Bool) (cat : String) :
    roleFor_c32c259efb03_12 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_c32c259efb03_12 := by
  simp [roleFor_c32c259efb03_12, inClass_c32c259efb03_12, and_assoc]
example : roleFor_c32c259efb03_12 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_c32c259efb03_12 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_c32c259efb03_12 true true false "未列入的其他类别" = none := by decide
example : roleFor_c32c259efb03_12 true false false "单位" = none := by decide
example : roleFor_c32c259efb03_12 true true true "单位" = none := by decide

/- 《浙江省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a4cc217cc0336
原文节选
第三十八条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_e6d1aa177d08_38 : List String := ["单位", "个人"]
def inClass_e6d1aa177d08_38 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_e6d1aa177d08_38)
def roleFor_e6d1aa177d08_38 (p q e : Bool) (cat : String) : Option String :=
  if inClass_e6d1aa177d08_38 p q e cat then some "原文并列范围" else none
theorem rule_e6d1aa177d08_38 (p q e : Bool) (cat : String) :
    roleFor_e6d1aa177d08_38 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_e6d1aa177d08_38 := by
  simp [roleFor_e6d1aa177d08_38, inClass_e6d1aa177d08_38, and_assoc]
example : roleFor_e6d1aa177d08_38 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_e6d1aa177d08_38 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_e6d1aa177d08_38 true true false "未列入的其他类别" = none := by decide
example : roleFor_e6d1aa177d08_38 true false false "单位" = none := by decide
example : roleFor_e6d1aa177d08_38 true true true "单位" = none := by decide

end LocalLaw.Supplement
