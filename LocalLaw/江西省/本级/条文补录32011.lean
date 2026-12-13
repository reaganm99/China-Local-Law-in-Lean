import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《江西省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701922d71d1f10f22
原文节选
第十二条（节选）　企业事业单位
按并列称谓核对人员和机关范围
-/
def participants_a2d805f53855_12 : List String := ["企业", "事业单位"]
def inClass_a2d805f53855_12 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_a2d805f53855_12)
def roleFor_a2d805f53855_12 (p q e : Bool) (cat : String) : Option String :=
  if inClass_a2d805f53855_12 p q e cat then some "原文并列范围" else none
theorem rule_a2d805f53855_12 (p q e : Bool) (cat : String) :
    roleFor_a2d805f53855_12 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_a2d805f53855_12 := by
  simp [roleFor_a2d805f53855_12, inClass_a2d805f53855_12, and_assoc]
example : roleFor_a2d805f53855_12 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_a2d805f53855_12 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_a2d805f53855_12 true true false "未列入的其他类别" = none := by decide
example : roleFor_a2d805f53855_12 true false false "企业" = none := by decide
example : roleFor_a2d805f53855_12 true true true "企业" = none := by decide

/- 《江西省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701922d71d1f10f22
原文节选
第二十八条（节选）　个人和单位
按并列称谓核对人员和机关范围
-/
def participants_a2d805f53855_28 : List String := ["个人", "单位"]
def inClass_a2d805f53855_28 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_a2d805f53855_28)
def roleFor_a2d805f53855_28 (p q e : Bool) (cat : String) : Option String :=
  if inClass_a2d805f53855_28 p q e cat then some "原文并列范围" else none
theorem rule_a2d805f53855_28 (p q e : Bool) (cat : String) :
    roleFor_a2d805f53855_28 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_a2d805f53855_28 := by
  simp [roleFor_a2d805f53855_28, inClass_a2d805f53855_28, and_assoc]
example : roleFor_a2d805f53855_28 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_a2d805f53855_28 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_a2d805f53855_28 true true false "未列入的其他类别" = none := by decide
example : roleFor_a2d805f53855_28 true false false "个人" = none := by decide
example : roleFor_a2d805f53855_28 true true true "个人" = none := by decide

/- 《江西省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701922d71d1f10f22
原文节选
第五十条（节选）　企业事业单位
按并列称谓核对人员和机关范围
-/
def participants_a2d805f53855_50 : List String := ["企业", "事业单位"]
def inClass_a2d805f53855_50 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_a2d805f53855_50)
def roleFor_a2d805f53855_50 (p q e : Bool) (cat : String) : Option String :=
  if inClass_a2d805f53855_50 p q e cat then some "原文并列范围" else none
theorem rule_a2d805f53855_50 (p q e : Bool) (cat : String) :
    roleFor_a2d805f53855_50 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_a2d805f53855_50 := by
  simp [roleFor_a2d805f53855_50, inClass_a2d805f53855_50, and_assoc]
example : roleFor_a2d805f53855_50 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_a2d805f53855_50 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_a2d805f53855_50 true true false "未列入的其他类别" = none := by decide
example : roleFor_a2d805f53855_50 true false false "企业" = none := by decide
example : roleFor_a2d805f53855_50 true true true "企业" = none := by decide

/- 《江西省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285dea0b1d22
原文节选
第十二条（节选）　企业事业单位
按并列称谓核对人员和机关范围
-/
def participants_6946faa686b2_12 : List String := ["企业", "事业单位"]
def inClass_6946faa686b2_12 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_6946faa686b2_12)
def roleFor_6946faa686b2_12 (p q e : Bool) (cat : String) : Option String :=
  if inClass_6946faa686b2_12 p q e cat then some "原文并列范围" else none
theorem rule_6946faa686b2_12 (p q e : Bool) (cat : String) :
    roleFor_6946faa686b2_12 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_6946faa686b2_12 := by
  simp [roleFor_6946faa686b2_12, inClass_6946faa686b2_12, and_assoc]
example : roleFor_6946faa686b2_12 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_6946faa686b2_12 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_6946faa686b2_12 true true false "未列入的其他类别" = none := by decide
example : roleFor_6946faa686b2_12 true false false "企业" = none := by decide
example : roleFor_6946faa686b2_12 true true true "企业" = none := by decide

/- 《江西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad8117e3c1b
原文节选
第十条（节选）　单位或者个人
按并列称谓核对人员和机关范围
-/
def participants_313f0374b5f5_10 : List String := ["单位", "个人"]
def inClass_313f0374b5f5_10 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_313f0374b5f5_10)
def roleFor_313f0374b5f5_10 (p q e : Bool) (cat : String) : Option String :=
  if inClass_313f0374b5f5_10 p q e cat then some "原文并列范围" else none
theorem rule_313f0374b5f5_10 (p q e : Bool) (cat : String) :
    roleFor_313f0374b5f5_10 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_313f0374b5f5_10 := by
  simp [roleFor_313f0374b5f5_10, inClass_313f0374b5f5_10, and_assoc]
example : roleFor_313f0374b5f5_10 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_313f0374b5f5_10 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_313f0374b5f5_10 true true false "未列入的其他类别" = none := by decide
example : roleFor_313f0374b5f5_10 true false false "单位" = none := by decide
example : roleFor_313f0374b5f5_10 true true true "单位" = none := by decide

end LocalLaw.Supplement
