import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《辽宁省兵役工作条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017206cd986f3b3c
原文节选
第五条（节选）　机关、团体、企业事业单位
按并列称谓核对人员和机关范围
-/
def participants_766e483c27e4_5 : List String := ["机关", "团体", "企业", "事业单位"]
def inClass_766e483c27e4_5 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_766e483c27e4_5)
def roleFor_766e483c27e4_5 (p q e : Bool) (cat : String) : Option String :=
  if inClass_766e483c27e4_5 p q e cat then some "原文并列范围" else none
theorem rule_766e483c27e4_5 (p q e : Bool) (cat : String) :
    roleFor_766e483c27e4_5 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_766e483c27e4_5 := by
  simp [roleFor_766e483c27e4_5, inClass_766e483c27e4_5, and_assoc]
example : roleFor_766e483c27e4_5 true true false "机关" = some "原文并列范围" := by decide
example : roleFor_766e483c27e4_5 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_766e483c27e4_5 true true false "未列入的其他类别" = none := by decide
example : roleFor_766e483c27e4_5 true false false "机关" = none := by decide
example : roleFor_766e483c27e4_5 true true true "机关" = none := by decide

/- 《辽宁省兵役工作条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017206cd986f3b3c
原文节选
第九条（节选）　省、市、县人民政府
按并列称谓核对人员和机关范围
-/
def participants_766e483c27e4_9 : List String := ["省人民政府", "市人民政府", "县人民政府"]
def inClass_766e483c27e4_9 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_766e483c27e4_9)
def roleFor_766e483c27e4_9 (p q e : Bool) (cat : String) : Option String :=
  if inClass_766e483c27e4_9 p q e cat then some "原文并列范围" else none
theorem rule_766e483c27e4_9 (p q e : Bool) (cat : String) :
    roleFor_766e483c27e4_9 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_766e483c27e4_9 := by
  simp [roleFor_766e483c27e4_9, inClass_766e483c27e4_9, and_assoc]
example : roleFor_766e483c27e4_9 true true false "省人民政府" = some "原文并列范围" := by decide
example : roleFor_766e483c27e4_9 true true false "县人民政府" = some "原文并列范围" := by decide
example : roleFor_766e483c27e4_9 true true false "未列入的其他类别" = none := by decide
example : roleFor_766e483c27e4_9 true false false "省人民政府" = none := by decide
example : roleFor_766e483c27e4_9 true true true "省人民政府" = none := by decide

/- 《辽宁省兵役工作条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017206cd986f3b3c
原文节选
第十六条（节选）　企业事业单位
按并列称谓核对人员和机关范围
-/
def participants_766e483c27e4_16 : List String := ["企业", "事业单位"]
def inClass_766e483c27e4_16 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_766e483c27e4_16)
def roleFor_766e483c27e4_16 (p q e : Bool) (cat : String) : Option String :=
  if inClass_766e483c27e4_16 p q e cat then some "原文并列范围" else none
theorem rule_766e483c27e4_16 (p q e : Bool) (cat : String) :
    roleFor_766e483c27e4_16 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_766e483c27e4_16 := by
  simp [roleFor_766e483c27e4_16, inClass_766e483c27e4_16, and_assoc]
example : roleFor_766e483c27e4_16 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_766e483c27e4_16 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_766e483c27e4_16 true true false "未列入的其他类别" = none := by decide
example : roleFor_766e483c27e4_16 true false false "企业" = none := by decide
example : roleFor_766e483c27e4_16 true true true "企业" = none := by decide

/- 《辽宁省兵役工作条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017206cd986f3b3c
原文节选
第二十八条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_766e483c27e4_28 : List String := ["单位", "个人"]
def inClass_766e483c27e4_28 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_766e483c27e4_28)
def roleFor_766e483c27e4_28 (p q e : Bool) (cat : String) : Option String :=
  if inClass_766e483c27e4_28 p q e cat then some "原文并列范围" else none
theorem rule_766e483c27e4_28 (p q e : Bool) (cat : String) :
    roleFor_766e483c27e4_28 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_766e483c27e4_28 := by
  simp [roleFor_766e483c27e4_28, inClass_766e483c27e4_28, and_assoc]
example : roleFor_766e483c27e4_28 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_766e483c27e4_28 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_766e483c27e4_28 true true false "未列入的其他类别" = none := by decide
example : roleFor_766e483c27e4_28 true false false "单位" = none := by decide
example : roleFor_766e483c27e4_28 true true true "单位" = none := by decide

end LocalLaw.Supplement
