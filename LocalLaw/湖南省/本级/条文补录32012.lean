import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《湖南省实施《中华人民共和国军事设施保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01851a5419a85ce8
原文节选
第五条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_99c123dc9228_5 : List String := ["单位", "个人"]
def inClass_99c123dc9228_5 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_99c123dc9228_5)
def roleFor_99c123dc9228_5 (p q e : Bool) (cat : String) : Option String :=
  if inClass_99c123dc9228_5 p q e cat then some "原文并列范围" else none
theorem rule_99c123dc9228_5 (p q e : Bool) (cat : String) :
    roleFor_99c123dc9228_5 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_99c123dc9228_5 := by
  simp [roleFor_99c123dc9228_5, inClass_99c123dc9228_5, and_assoc]
example : roleFor_99c123dc9228_5 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_99c123dc9228_5 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_99c123dc9228_5 true true false "未列入的其他类别" = none := by decide
example : roleFor_99c123dc9228_5 true false false "单位" = none := by decide
example : roleFor_99c123dc9228_5 true true true "单位" = none := by decide

/- 《湖南省实施《中华人民共和国军事设施保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01851a5419a85ce8
原文节选
第十八条（节选）　公民、法人或者其他组织
按并列称谓核对人员和机关范围
-/
def participants_99c123dc9228_18 : List String := ["公民", "法人", "其他组织"]
def inClass_99c123dc9228_18 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_99c123dc9228_18)
def roleFor_99c123dc9228_18 (p q e : Bool) (cat : String) : Option String :=
  if inClass_99c123dc9228_18 p q e cat then some "原文并列范围" else none
theorem rule_99c123dc9228_18 (p q e : Bool) (cat : String) :
    roleFor_99c123dc9228_18 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_99c123dc9228_18 := by
  simp [roleFor_99c123dc9228_18, inClass_99c123dc9228_18, and_assoc]
example : roleFor_99c123dc9228_18 true true false "公民" = some "原文并列范围" := by decide
example : roleFor_99c123dc9228_18 true true false "其他组织" = some "原文并列范围" := by decide
example : roleFor_99c123dc9228_18 true true false "未列入的其他类别" = none := by decide
example : roleFor_99c123dc9228_18 true false false "公民" = none := by decide
example : roleFor_99c123dc9228_18 true true true "公民" = none := by decide

/- 《湖南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688ee0a441683
原文节选
第七条（节选）　国家机关、企业事业单位、社会团体
按并列称谓核对人员和机关范围
-/
def participants_22c157c3bc7f_7 : List String := ["国家机关", "企业", "事业单位", "社会团体"]
def inClass_22c157c3bc7f_7 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_22c157c3bc7f_7)
def roleFor_22c157c3bc7f_7 (p q e : Bool) (cat : String) : Option String :=
  if inClass_22c157c3bc7f_7 p q e cat then some "原文并列范围" else none
theorem rule_22c157c3bc7f_7 (p q e : Bool) (cat : String) :
    roleFor_22c157c3bc7f_7 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_22c157c3bc7f_7 := by
  simp [roleFor_22c157c3bc7f_7, inClass_22c157c3bc7f_7, and_assoc]
example : roleFor_22c157c3bc7f_7 true true false "国家机关" = some "原文并列范围" := by decide
example : roleFor_22c157c3bc7f_7 true true false "社会团体" = some "原文并列范围" := by decide
example : roleFor_22c157c3bc7f_7 true true false "未列入的其他类别" = none := by decide
example : roleFor_22c157c3bc7f_7 true false false "国家机关" = none := by decide
example : roleFor_22c157c3bc7f_7 true true true "国家机关" = none := by decide

/- 《湖南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688ee0a441683
原文节选
第二十五条（节选）　企业事业单位
按并列称谓核对人员和机关范围
-/
def participants_22c157c3bc7f_25 : List String := ["企业", "事业单位"]
def inClass_22c157c3bc7f_25 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_22c157c3bc7f_25)
def roleFor_22c157c3bc7f_25 (p q e : Bool) (cat : String) : Option String :=
  if inClass_22c157c3bc7f_25 p q e cat then some "原文并列范围" else none
theorem rule_22c157c3bc7f_25 (p q e : Bool) (cat : String) :
    roleFor_22c157c3bc7f_25 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_22c157c3bc7f_25 := by
  simp [roleFor_22c157c3bc7f_25, inClass_22c157c3bc7f_25, and_assoc]
example : roleFor_22c157c3bc7f_25 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_22c157c3bc7f_25 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_22c157c3bc7f_25 true true false "未列入的其他类别" = none := by decide
example : roleFor_22c157c3bc7f_25 true false false "企业" = none := by decide
example : roleFor_22c157c3bc7f_25 true true true "企业" = none := by decide

/- 《湖南省实施《中华人民共和国国防教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281967135a3e
原文节选
第四条（节选）　企业事业单位
按并列称谓核对人员和机关范围
-/
def participants_6a3d19fac669_4 : List String := ["企业", "事业单位"]
def inClass_6a3d19fac669_4 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_6a3d19fac669_4)
def roleFor_6a3d19fac669_4 (p q e : Bool) (cat : String) : Option String :=
  if inClass_6a3d19fac669_4 p q e cat then some "原文并列范围" else none
theorem rule_6a3d19fac669_4 (p q e : Bool) (cat : String) :
    roleFor_6a3d19fac669_4 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_6a3d19fac669_4 := by
  simp [roleFor_6a3d19fac669_4, inClass_6a3d19fac669_4, and_assoc]
example : roleFor_6a3d19fac669_4 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_6a3d19fac669_4 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_6a3d19fac669_4 true true false "未列入的其他类别" = none := by decide
example : roleFor_6a3d19fac669_4 true false false "企业" = none := by decide
example : roleFor_6a3d19fac669_4 true true true "企业" = none := by decide

end LocalLaw.Supplement
