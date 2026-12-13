import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《福建省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128013db342b2
原文节选
第十五条（节选）　企业事业单位
按并列称谓核对人员和机关范围
-/
def participants_05f9d2d1a38a_15 : List String := ["企业", "事业单位"]
def inClass_05f9d2d1a38a_15 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_05f9d2d1a38a_15)
def roleFor_05f9d2d1a38a_15 (p q e : Bool) (cat : String) : Option String :=
  if inClass_05f9d2d1a38a_15 p q e cat then some "原文并列范围" else none
theorem rule_05f9d2d1a38a_15 (p q e : Bool) (cat : String) :
    roleFor_05f9d2d1a38a_15 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_05f9d2d1a38a_15 := by
  simp [roleFor_05f9d2d1a38a_15, inClass_05f9d2d1a38a_15, and_assoc]
example : roleFor_05f9d2d1a38a_15 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_05f9d2d1a38a_15 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_05f9d2d1a38a_15 true true false "未列入的其他类别" = none := by decide
example : roleFor_05f9d2d1a38a_15 true false false "企业" = none := by decide
example : roleFor_05f9d2d1a38a_15 true true true "企业" = none := by decide

/- 《福建省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182d99d7d0182eddbfa372c72
原文节选
第六条（节选）　国家机关、企业事业单位、社会团体
按并列称谓核对人员和机关范围
-/
def participants_9a3a72d2880f_6 : List String := ["国家机关", "企业", "事业单位", "社会团体"]
def inClass_9a3a72d2880f_6 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_9a3a72d2880f_6)
def roleFor_9a3a72d2880f_6 (p q e : Bool) (cat : String) : Option String :=
  if inClass_9a3a72d2880f_6 p q e cat then some "原文并列范围" else none
theorem rule_9a3a72d2880f_6 (p q e : Bool) (cat : String) :
    roleFor_9a3a72d2880f_6 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_9a3a72d2880f_6 := by
  simp [roleFor_9a3a72d2880f_6, inClass_9a3a72d2880f_6, and_assoc]
example : roleFor_9a3a72d2880f_6 true true false "国家机关" = some "原文并列范围" := by decide
example : roleFor_9a3a72d2880f_6 true true false "社会团体" = some "原文并列范围" := by decide
example : roleFor_9a3a72d2880f_6 true true false "未列入的其他类别" = none := by decide
example : roleFor_9a3a72d2880f_6 true false false "国家机关" = none := by decide
example : roleFor_9a3a72d2880f_6 true true true "国家机关" = none := by decide

end LocalLaw.Supplement
