import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《甘肃省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285dffb51d37
原文节选
第二条（节选）　企业事业单位
按并列称谓核对人员和机关范围
-/
def participants_4bb9b6de2c35_2 : List String := ["企业", "事业单位"]
def inClass_4bb9b6de2c35_2 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_4bb9b6de2c35_2)
def roleFor_4bb9b6de2c35_2 (p q e : Bool) (cat : String) : Option String :=
  if inClass_4bb9b6de2c35_2 p q e cat then some "原文并列范围" else none
theorem rule_4bb9b6de2c35_2 (p q e : Bool) (cat : String) :
    roleFor_4bb9b6de2c35_2 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_4bb9b6de2c35_2 := by
  simp [roleFor_4bb9b6de2c35_2, inClass_4bb9b6de2c35_2, and_assoc]
example : roleFor_4bb9b6de2c35_2 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_4bb9b6de2c35_2 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_4bb9b6de2c35_2 true true false "未列入的其他类别" = none := by decide
example : roleFor_4bb9b6de2c35_2 true false false "企业" = none := by decide
example : roleFor_4bb9b6de2c35_2 true true true "企业" = none := by decide

/- 《甘肃省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285dffb51d37
原文节选
第七条（节选）　企业事业单位
按并列称谓核对人员和机关范围
-/
def participants_4bb9b6de2c35_7 : List String := ["企业", "事业单位"]
def inClass_4bb9b6de2c35_7 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_4bb9b6de2c35_7)
def roleFor_4bb9b6de2c35_7 (p q e : Bool) (cat : String) : Option String :=
  if inClass_4bb9b6de2c35_7 p q e cat then some "原文并列范围" else none
theorem rule_4bb9b6de2c35_7 (p q e : Bool) (cat : String) :
    roleFor_4bb9b6de2c35_7 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_4bb9b6de2c35_7 := by
  simp [roleFor_4bb9b6de2c35_7, inClass_4bb9b6de2c35_7, and_assoc]
example : roleFor_4bb9b6de2c35_7 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_4bb9b6de2c35_7 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_4bb9b6de2c35_7 true true false "未列入的其他类别" = none := by decide
example : roleFor_4bb9b6de2c35_7 true false false "企业" = none := by decide
example : roleFor_4bb9b6de2c35_7 true true true "企业" = none := by decide

/- 《甘肃省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcc5083dbc
原文节选
第十二条（节选）　单位或者个人
按并列称谓核对人员和机关范围
-/
def participants_42a50e4b00ba_12 : List String := ["单位", "个人"]
def inClass_42a50e4b00ba_12 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_42a50e4b00ba_12)
def roleFor_42a50e4b00ba_12 (p q e : Bool) (cat : String) : Option String :=
  if inClass_42a50e4b00ba_12 p q e cat then some "原文并列范围" else none
theorem rule_42a50e4b00ba_12 (p q e : Bool) (cat : String) :
    roleFor_42a50e4b00ba_12 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_42a50e4b00ba_12 := by
  simp [roleFor_42a50e4b00ba_12, inClass_42a50e4b00ba_12, and_assoc]
example : roleFor_42a50e4b00ba_12 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_42a50e4b00ba_12 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_42a50e4b00ba_12 true true false "未列入的其他类别" = none := by decide
example : roleFor_42a50e4b00ba_12 true false false "单位" = none := by decide
example : roleFor_42a50e4b00ba_12 true true true "单位" = none := by decide

/- 《甘肃省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcc5083dbc
原文节选
第十六条（节选）　企业事业单位
按并列称谓核对人员和机关范围
-/
def participants_42a50e4b00ba_16 : List String := ["企业", "事业单位"]
def inClass_42a50e4b00ba_16 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_42a50e4b00ba_16)
def roleFor_42a50e4b00ba_16 (p q e : Bool) (cat : String) : Option String :=
  if inClass_42a50e4b00ba_16 p q e cat then some "原文并列范围" else none
theorem rule_42a50e4b00ba_16 (p q e : Bool) (cat : String) :
    roleFor_42a50e4b00ba_16 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_42a50e4b00ba_16 := by
  simp [roleFor_42a50e4b00ba_16, inClass_42a50e4b00ba_16, and_assoc]
example : roleFor_42a50e4b00ba_16 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_42a50e4b00ba_16 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_42a50e4b00ba_16 true true false "未列入的其他类别" = none := by decide
example : roleFor_42a50e4b00ba_16 true false false "企业" = none := by decide
example : roleFor_42a50e4b00ba_16 true true true "企业" = none := by decide

end LocalLaw.Supplement
