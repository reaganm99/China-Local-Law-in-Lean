import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《西藏自治区反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b30177658d117d0ed3
原文节选
第二十七条（节选）　工会、共青团、妇联
按并列称谓核对人员和机关范围
-/
def participants_2e27e3878e01_27 : List String := ["工会", "共产主义青年团", "妇女联合会"]
def inClass_2e27e3878e01_27 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_2e27e3878e01_27)
def roleFor_2e27e3878e01_27 (p q e : Bool) (cat : String) : Option String :=
  if inClass_2e27e3878e01_27 p q e cat then some "原文并列范围" else none
theorem rule_2e27e3878e01_27 (p q e : Bool) (cat : String) :
    roleFor_2e27e3878e01_27 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_2e27e3878e01_27 := by
  simp [roleFor_2e27e3878e01_27, inClass_2e27e3878e01_27, and_assoc]
example : roleFor_2e27e3878e01_27 true true false "工会" = some "原文并列范围" := by decide
example : roleFor_2e27e3878e01_27 true true false "妇女联合会" = some "原文并列范围" := by decide
example : roleFor_2e27e3878e01_27 true true false "未列入的其他类别" = none := by decide
example : roleFor_2e27e3878e01_27 true false false "工会" = none := by decide
example : roleFor_2e27e3878e01_27 true true true "工会" = none := by decide

/- 《西藏自治区反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b30177658d117d0ed3
原文节选
第二十九条（节选）　企业事业单位
按并列称谓核对人员和机关范围
-/
def participants_2e27e3878e01_29 : List String := ["企业", "事业单位"]
def inClass_2e27e3878e01_29 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_2e27e3878e01_29)
def roleFor_2e27e3878e01_29 (p q e : Bool) (cat : String) : Option String :=
  if inClass_2e27e3878e01_29 p q e cat then some "原文并列范围" else none
theorem rule_2e27e3878e01_29 (p q e : Bool) (cat : String) :
    roleFor_2e27e3878e01_29 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_2e27e3878e01_29 := by
  simp [roleFor_2e27e3878e01_29, inClass_2e27e3878e01_29, and_assoc]
example : roleFor_2e27e3878e01_29 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_2e27e3878e01_29 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_2e27e3878e01_29 true true false "未列入的其他类别" = none := by decide
example : roleFor_2e27e3878e01_29 true false false "企业" = none := by decide
example : roleFor_2e27e3878e01_29 true true true "企业" = none := by decide

end LocalLaw.Supplement
