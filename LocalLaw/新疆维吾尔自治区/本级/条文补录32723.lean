import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9ccb2ec3514
原文节选
第八条（节选）　企业事业单位
按并列称谓核对人员和机关范围
-/
def participants_0c077ca88687_8 : List String := ["企业", "事业单位"]
def inClass_0c077ca88687_8 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_0c077ca88687_8)
def roleFor_0c077ca88687_8 (p q e : Bool) (cat : String) : Option String :=
  if inClass_0c077ca88687_8 p q e cat then some "原文并列范围" else none
theorem rule_0c077ca88687_8 (p q e : Bool) (cat : String) :
    roleFor_0c077ca88687_8 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_0c077ca88687_8 := by
  simp [roleFor_0c077ca88687_8, inClass_0c077ca88687_8, and_assoc]
example : roleFor_0c077ca88687_8 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_0c077ca88687_8 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_0c077ca88687_8 true true false "未列入的其他类别" = none := by decide
example : roleFor_0c077ca88687_8 true false false "企业" = none := by decide
example : roleFor_0c077ca88687_8 true true true "企业" = none := by decide

/- 《新疆维吾尔自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71edddb02e2d
原文节选
第三十条（节选）　企业、事业单位
按并列称谓核对人员和机关范围
-/
def participants_141abe6d9494_30 : List String := ["企业", "事业单位"]
def inClass_141abe6d9494_30 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_141abe6d9494_30)
def roleFor_141abe6d9494_30 (p q e : Bool) (cat : String) : Option String :=
  if inClass_141abe6d9494_30 p q e cat then some "原文并列范围" else none
theorem rule_141abe6d9494_30 (p q e : Bool) (cat : String) :
    roleFor_141abe6d9494_30 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_141abe6d9494_30 := by
  simp [roleFor_141abe6d9494_30, inClass_141abe6d9494_30, and_assoc]
example : roleFor_141abe6d9494_30 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_141abe6d9494_30 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_141abe6d9494_30 true true false "未列入的其他类别" = none := by decide
example : roleFor_141abe6d9494_30 true false false "企业" = none := by decide
example : roleFor_141abe6d9494_30 true true true "企业" = none := by decide

end LocalLaw.Supplement
