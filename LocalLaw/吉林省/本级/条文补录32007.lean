import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《吉林省兵役工作若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8905427d1
原文节选
第二条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_d11e8bc92dbf_2 : List String := ["单位", "个人"]
def inClass_d11e8bc92dbf_2 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_d11e8bc92dbf_2)
def roleFor_d11e8bc92dbf_2 (p q e : Bool) (cat : String) : Option String :=
  if inClass_d11e8bc92dbf_2 p q e cat then some "原文并列范围" else none
theorem rule_d11e8bc92dbf_2 (p q e : Bool) (cat : String) :
    roleFor_d11e8bc92dbf_2 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_d11e8bc92dbf_2 := by
  simp [roleFor_d11e8bc92dbf_2, inClass_d11e8bc92dbf_2, and_assoc]
example : roleFor_d11e8bc92dbf_2 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_d11e8bc92dbf_2 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_d11e8bc92dbf_2 true true false "未列入的其他类别" = none := by decide
example : roleFor_d11e8bc92dbf_2 true false false "单位" = none := by decide
example : roleFor_d11e8bc92dbf_2 true true true "单位" = none := by decide

/- 《吉林省兵役工作若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8905427d1
原文节选
第四条（节选）　企业事业单位
按并列称谓核对人员和机关范围
-/
def participants_d11e8bc92dbf_4 : List String := ["企业", "事业单位"]
def inClass_d11e8bc92dbf_4 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_d11e8bc92dbf_4)
def roleFor_d11e8bc92dbf_4 (p q e : Bool) (cat : String) : Option String :=
  if inClass_d11e8bc92dbf_4 p q e cat then some "原文并列范围" else none
theorem rule_d11e8bc92dbf_4 (p q e : Bool) (cat : String) :
    roleFor_d11e8bc92dbf_4 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_d11e8bc92dbf_4 := by
  simp [roleFor_d11e8bc92dbf_4, inClass_d11e8bc92dbf_4, and_assoc]
example : roleFor_d11e8bc92dbf_4 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_d11e8bc92dbf_4 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_d11e8bc92dbf_4 true true false "未列入的其他类别" = none := by decide
example : roleFor_d11e8bc92dbf_4 true false false "企业" = none := by decide
example : roleFor_d11e8bc92dbf_4 true true true "企业" = none := by decide

end LocalLaw.Supplement
