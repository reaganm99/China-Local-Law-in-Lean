import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《海南省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977da8bea65670
原文节选
第九条（节选）　组织和个人
按并列称谓核对人员和机关范围
-/
def participants_6023e6f6b01e_9 : List String := ["组织", "个人"]
def inClass_6023e6f6b01e_9 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_6023e6f6b01e_9)
def roleFor_6023e6f6b01e_9 (p q e : Bool) (cat : String) : Option String :=
  if inClass_6023e6f6b01e_9 p q e cat then some "原文并列范围" else none
theorem rule_6023e6f6b01e_9 (p q e : Bool) (cat : String) :
    roleFor_6023e6f6b01e_9 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_6023e6f6b01e_9 := by
  simp [roleFor_6023e6f6b01e_9, inClass_6023e6f6b01e_9, and_assoc]
example : roleFor_6023e6f6b01e_9 true true false "组织" = some "原文并列范围" := by decide
example : roleFor_6023e6f6b01e_9 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_6023e6f6b01e_9 true true false "未列入的其他类别" = none := by decide
example : roleFor_6023e6f6b01e_9 true false false "组织" = none := by decide
example : roleFor_6023e6f6b01e_9 true true true "组织" = none := by decide

/- 《海南省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f859ec38f3
原文节选
第二条（节选）　企业事业单位
按并列称谓核对人员和机关范围
-/
def participants_40bead4a1e9c_2 : List String := ["企业", "事业单位"]
def inClass_40bead4a1e9c_2 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_40bead4a1e9c_2)
def roleFor_40bead4a1e9c_2 (p q e : Bool) (cat : String) : Option String :=
  if inClass_40bead4a1e9c_2 p q e cat then some "原文并列范围" else none
theorem rule_40bead4a1e9c_2 (p q e : Bool) (cat : String) :
    roleFor_40bead4a1e9c_2 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_40bead4a1e9c_2 := by
  simp [roleFor_40bead4a1e9c_2, inClass_40bead4a1e9c_2, and_assoc]
example : roleFor_40bead4a1e9c_2 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_40bead4a1e9c_2 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_40bead4a1e9c_2 true true false "未列入的其他类别" = none := by decide
example : roleFor_40bead4a1e9c_2 true false false "企业" = none := by decide
example : roleFor_40bead4a1e9c_2 true true true "企业" = none := by decide

/- 《海南省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f859ec38f3
原文节选
第十一条（节选）　企业事业单位
按并列称谓核对人员和机关范围
-/
def participants_40bead4a1e9c_11 : List String := ["企业", "事业单位"]
def inClass_40bead4a1e9c_11 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_40bead4a1e9c_11)
def roleFor_40bead4a1e9c_11 (p q e : Bool) (cat : String) : Option String :=
  if inClass_40bead4a1e9c_11 p q e cat then some "原文并列范围" else none
theorem rule_40bead4a1e9c_11 (p q e : Bool) (cat : String) :
    roleFor_40bead4a1e9c_11 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_40bead4a1e9c_11 := by
  simp [roleFor_40bead4a1e9c_11, inClass_40bead4a1e9c_11, and_assoc]
example : roleFor_40bead4a1e9c_11 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_40bead4a1e9c_11 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_40bead4a1e9c_11 true true false "未列入的其他类别" = none := by decide
example : roleFor_40bead4a1e9c_11 true false false "企业" = none := by decide
example : roleFor_40bead4a1e9c_11 true true true "企业" = none := by decide

/- 《海南省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f859ec38f3
原文节选
第十二条（节选）　企业事业单位
按并列称谓核对人员和机关范围
-/
def participants_40bead4a1e9c_12 : List String := ["企业", "事业单位"]
def inClass_40bead4a1e9c_12 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_40bead4a1e9c_12)
def roleFor_40bead4a1e9c_12 (p q e : Bool) (cat : String) : Option String :=
  if inClass_40bead4a1e9c_12 p q e cat then some "原文并列范围" else none
theorem rule_40bead4a1e9c_12 (p q e : Bool) (cat : String) :
    roleFor_40bead4a1e9c_12 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_40bead4a1e9c_12 := by
  simp [roleFor_40bead4a1e9c_12, inClass_40bead4a1e9c_12, and_assoc]
example : roleFor_40bead4a1e9c_12 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_40bead4a1e9c_12 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_40bead4a1e9c_12 true true false "未列入的其他类别" = none := by decide
example : roleFor_40bead4a1e9c_12 true false false "企业" = none := by decide
example : roleFor_40bead4a1e9c_12 true true true "企业" = none := by decide

end LocalLaw.Supplement
