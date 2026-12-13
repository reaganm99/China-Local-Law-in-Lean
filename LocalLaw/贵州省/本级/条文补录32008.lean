import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《贵州省人民防空条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019300d8484d06d4
原文节选
第二十四条（节选）　单位和个人不得
地方分句所列主体与事项类别
-/
def participants_73200ebca73d_24 : List String := ["单位", "个人"]
def inClass_73200ebca73d_24 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_73200ebca73d_24)
def roleFor_73200ebca73d_24 (p q e : Bool) (cat : String) : Option String :=
  if inClass_73200ebca73d_24 p q e cat then some "禁止事项" else none
theorem rule_73200ebca73d_24 (p q e : Bool) (cat : String) :
    roleFor_73200ebca73d_24 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_73200ebca73d_24 := by
  simp [roleFor_73200ebca73d_24, inClass_73200ebca73d_24, and_assoc]
example : roleFor_73200ebca73d_24 true true false "单位" = some "禁止事项" := by decide
example : roleFor_73200ebca73d_24 true true false "个人" = some "禁止事项" := by decide
example : roleFor_73200ebca73d_24 true true false "未列入的其他类别" = none := by decide
example : roleFor_73200ebca73d_24 true false false "单位" = none := by decide
example : roleFor_73200ebca73d_24 true true true "单位" = none := by decide

/- 《贵州省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c56d670644
原文节选
第八条（节选）　企业事业单位，应当
地方分句所列主体与事项类别
-/
def participants_c1eca703cd1d_8 : List String := ["企业", "事业单位"]
def inClass_c1eca703cd1d_8 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_c1eca703cd1d_8)
def roleFor_c1eca703cd1d_8 (p q e : Bool) (cat : String) : Option String :=
  if inClass_c1eca703cd1d_8 p q e cat then some "应办事项" else none
theorem rule_c1eca703cd1d_8 (p q e : Bool) (cat : String) :
    roleFor_c1eca703cd1d_8 p q e cat = some "应办事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_c1eca703cd1d_8 := by
  simp [roleFor_c1eca703cd1d_8, inClass_c1eca703cd1d_8, and_assoc]
example : roleFor_c1eca703cd1d_8 true true false "企业" = some "应办事项" := by decide
example : roleFor_c1eca703cd1d_8 true true false "事业单位" = some "应办事项" := by decide
example : roleFor_c1eca703cd1d_8 true true false "未列入的其他类别" = none := by decide
example : roleFor_c1eca703cd1d_8 true false false "企业" = none := by decide
example : roleFor_c1eca703cd1d_8 true true true "企业" = none := by decide

end LocalLaw.Supplement
