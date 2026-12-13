import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《内蒙古自治区国防教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f22a48bca0e13
原文节选
第二条（节选）　企业事业单位
按并列称谓核对人员和机关范围
-/
def participants_1c798feebd99_2 : List String := ["企业", "事业单位"]
def inClass_1c798feebd99_2 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_1c798feebd99_2)
def roleFor_1c798feebd99_2 (p q e : Bool) (cat : String) : Option String :=
  if inClass_1c798feebd99_2 p q e cat then some "原文并列范围" else none
theorem rule_1c798feebd99_2 (p q e : Bool) (cat : String) :
    roleFor_1c798feebd99_2 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_1c798feebd99_2 := by
  simp [roleFor_1c798feebd99_2, inClass_1c798feebd99_2, and_assoc]
example : roleFor_1c798feebd99_2 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_1c798feebd99_2 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_1c798feebd99_2 true true false "未列入的其他类别" = none := by decide
example : roleFor_1c798feebd99_2 true false false "企业" = none := by decide
example : roleFor_1c798feebd99_2 true true true "企业" = none := by decide

/- 《内蒙古自治区国防教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f22a48bca0e13
原文节选
第五条（节选）　企业事业单位
按并列称谓核对人员和机关范围
-/
def participants_1c798feebd99_5 : List String := ["企业", "事业单位"]
def inClass_1c798feebd99_5 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_1c798feebd99_5)
def roleFor_1c798feebd99_5 (p q e : Bool) (cat : String) : Option String :=
  if inClass_1c798feebd99_5 p q e cat then some "原文并列范围" else none
theorem rule_1c798feebd99_5 (p q e : Bool) (cat : String) :
    roleFor_1c798feebd99_5 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_1c798feebd99_5 := by
  simp [roleFor_1c798feebd99_5, inClass_1c798feebd99_5, and_assoc]
example : roleFor_1c798feebd99_5 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_1c798feebd99_5 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_1c798feebd99_5 true true false "未列入的其他类别" = none := by decide
example : roleFor_1c798feebd99_5 true false false "企业" = none := by decide
example : roleFor_1c798feebd99_5 true true true "企业" = none := by decide

end LocalLaw.Supplement
