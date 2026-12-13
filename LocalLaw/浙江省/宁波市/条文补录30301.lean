import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《宁波市环境污染防治规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9abcd89409e2
原文节选
第二十六条（节选）　企业事业单位
按并列称谓核对人员和机关范围
-/
def participants_2acdb610d04e_26 : List String := ["企业", "事业单位"]
def inClass_2acdb610d04e_26 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_2acdb610d04e_26)
def roleFor_2acdb610d04e_26 (p q e : Bool) (cat : String) : Option String :=
  if inClass_2acdb610d04e_26 p q e cat then some "原文并列范围" else none
theorem rule_2acdb610d04e_26 (p q e : Bool) (cat : String) :
    roleFor_2acdb610d04e_26 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_2acdb610d04e_26 := by
  simp [roleFor_2acdb610d04e_26, inClass_2acdb610d04e_26, and_assoc]
example : roleFor_2acdb610d04e_26 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_2acdb610d04e_26 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_2acdb610d04e_26 true true false "未列入的其他类别" = none := by decide
example : roleFor_2acdb610d04e_26 true false false "企业" = none := by decide
example : roleFor_2acdb610d04e_26 true true true "企业" = none := by decide

/- 《宁波市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181868d680801869c125cf341a8
原文节选
第二十九条（节选）　人民法院、人民检察院
按并列称谓核对人员和机关范围
-/
def participants_12ca3594e2e8_29 : List String := ["人民法院", "人民检察院"]
def inClass_12ca3594e2e8_29 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_12ca3594e2e8_29)
def roleFor_12ca3594e2e8_29 (p q e : Bool) (cat : String) : Option String :=
  if inClass_12ca3594e2e8_29 p q e cat then some "原文并列范围" else none
theorem rule_12ca3594e2e8_29 (p q e : Bool) (cat : String) :
    roleFor_12ca3594e2e8_29 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_12ca3594e2e8_29 := by
  simp [roleFor_12ca3594e2e8_29, inClass_12ca3594e2e8_29, and_assoc]
example : roleFor_12ca3594e2e8_29 true true false "人民法院" = some "原文并列范围" := by decide
example : roleFor_12ca3594e2e8_29 true true false "人民检察院" = some "原文并列范围" := by decide
example : roleFor_12ca3594e2e8_29 true true false "未列入的其他类别" = none := by decide
example : roleFor_12ca3594e2e8_29 true false false "人民法院" = none := by decide
example : roleFor_12ca3594e2e8_29 true true true "人民法院" = none := by decide

end LocalLaw.Supplement
