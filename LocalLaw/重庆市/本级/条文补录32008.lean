import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《重庆市国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128091c424b06
原文节选
第十八条（节选）　企业事业单位
按并列称谓核对人员和机关范围
-/
def participants_ea413b64fcc3_18 : List String := ["企业", "事业单位"]
def inClass_ea413b64fcc3_18 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_ea413b64fcc3_18)
def roleFor_ea413b64fcc3_18 (p q e : Bool) (cat : String) : Option String :=
  if inClass_ea413b64fcc3_18 p q e cat then some "原文并列范围" else none
theorem rule_ea413b64fcc3_18 (p q e : Bool) (cat : String) :
    roleFor_ea413b64fcc3_18 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_ea413b64fcc3_18 := by
  simp [roleFor_ea413b64fcc3_18, inClass_ea413b64fcc3_18, and_assoc]
example : roleFor_ea413b64fcc3_18 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_ea413b64fcc3_18 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_ea413b64fcc3_18 true true false "未列入的其他类别" = none := by decide
example : roleFor_ea413b64fcc3_18 true false false "企业" = none := by decide
example : roleFor_ea413b64fcc3_18 true true true "企业" = none := by decide

/- 《重庆市国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128091c424b06
原文节选
第三十四条（节选）　企业事业单位
按并列称谓核对人员和机关范围
-/
def participants_ea413b64fcc3_34 : List String := ["企业", "事业单位"]
def inClass_ea413b64fcc3_34 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_ea413b64fcc3_34)
def roleFor_ea413b64fcc3_34 (p q e : Bool) (cat : String) : Option String :=
  if inClass_ea413b64fcc3_34 p q e cat then some "原文并列范围" else none
theorem rule_ea413b64fcc3_34 (p q e : Bool) (cat : String) :
    roleFor_ea413b64fcc3_34 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_ea413b64fcc3_34 := by
  simp [roleFor_ea413b64fcc3_34, inClass_ea413b64fcc3_34, and_assoc]
example : roleFor_ea413b64fcc3_34 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_ea413b64fcc3_34 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_ea413b64fcc3_34 true true false "未列入的其他类别" = none := by decide
example : roleFor_ea413b64fcc3_34 true false false "企业" = none := by decide
example : roleFor_ea413b64fcc3_34 true true true "企业" = none := by decide

end LocalLaw.Supplement
