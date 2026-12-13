import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《湖北省军事设施保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128624ee9215b
原文节选
第三十一条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_bed2130fce79_31 : List String := ["单位", "个人"]
def inClass_bed2130fce79_31 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_bed2130fce79_31)
def roleFor_bed2130fce79_31 (p q e : Bool) (cat : String) : Option String :=
  if inClass_bed2130fce79_31 p q e cat then some "原文并列范围" else none
theorem rule_bed2130fce79_31 (p q e : Bool) (cat : String) :
    roleFor_bed2130fce79_31 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_bed2130fce79_31 := by
  simp [roleFor_bed2130fce79_31, inClass_bed2130fce79_31, and_assoc]
example : roleFor_bed2130fce79_31 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_bed2130fce79_31 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_bed2130fce79_31 true true false "未列入的其他类别" = none := by decide
example : roleFor_bed2130fce79_31 true false false "单位" = none := by decide
example : roleFor_bed2130fce79_31 true true true "单位" = none := by decide

/- 《湖北省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286234342146
原文节选
第十一条（节选）　工会、共产主义青年团、妇女联合会
按并列称谓核对人员和机关范围
-/
def participants_767fbe7d3fb1_11 : List String := ["工会", "共产主义青年团", "妇女联合会"]
def inClass_767fbe7d3fb1_11 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_767fbe7d3fb1_11)
def roleFor_767fbe7d3fb1_11 (p q e : Bool) (cat : String) : Option String :=
  if inClass_767fbe7d3fb1_11 p q e cat then some "原文并列范围" else none
theorem rule_767fbe7d3fb1_11 (p q e : Bool) (cat : String) :
    roleFor_767fbe7d3fb1_11 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_767fbe7d3fb1_11 := by
  simp [roleFor_767fbe7d3fb1_11, inClass_767fbe7d3fb1_11, and_assoc]
example : roleFor_767fbe7d3fb1_11 true true false "工会" = some "原文并列范围" := by decide
example : roleFor_767fbe7d3fb1_11 true true false "妇女联合会" = some "原文并列范围" := by decide
example : roleFor_767fbe7d3fb1_11 true true false "未列入的其他类别" = none := by decide
example : roleFor_767fbe7d3fb1_11 true false false "工会" = none := by decide
example : roleFor_767fbe7d3fb1_11 true true true "工会" = none := by decide

/- 《湖北省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286234342146
原文节选
第十七条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_767fbe7d3fb1_17 : List String := ["单位", "个人"]
def inClass_767fbe7d3fb1_17 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_767fbe7d3fb1_17)
def roleFor_767fbe7d3fb1_17 (p q e : Bool) (cat : String) : Option String :=
  if inClass_767fbe7d3fb1_17 p q e cat then some "原文并列范围" else none
theorem rule_767fbe7d3fb1_17 (p q e : Bool) (cat : String) :
    roleFor_767fbe7d3fb1_17 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_767fbe7d3fb1_17 := by
  simp [roleFor_767fbe7d3fb1_17, inClass_767fbe7d3fb1_17, and_assoc]
example : roleFor_767fbe7d3fb1_17 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_767fbe7d3fb1_17 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_767fbe7d3fb1_17 true true false "未列入的其他类别" = none := by decide
example : roleFor_767fbe7d3fb1_17 true false false "单位" = none := by decide
example : roleFor_767fbe7d3fb1_17 true true true "单位" = none := by decide

/- 《湖北省实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810ae2e5114
原文节选
第十七条（节选）　企业事业单位
按并列称谓核对人员和机关范围
-/
def participants_34a2ba448c9c_17 : List String := ["企业", "事业单位"]
def inClass_34a2ba448c9c_17 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_34a2ba448c9c_17)
def roleFor_34a2ba448c9c_17 (p q e : Bool) (cat : String) : Option String :=
  if inClass_34a2ba448c9c_17 p q e cat then some "原文并列范围" else none
theorem rule_34a2ba448c9c_17 (p q e : Bool) (cat : String) :
    roleFor_34a2ba448c9c_17 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_34a2ba448c9c_17 := by
  simp [roleFor_34a2ba448c9c_17, inClass_34a2ba448c9c_17, and_assoc]
example : roleFor_34a2ba448c9c_17 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_34a2ba448c9c_17 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_34a2ba448c9c_17 true true false "未列入的其他类别" = none := by decide
example : roleFor_34a2ba448c9c_17 true false false "企业" = none := by decide
example : roleFor_34a2ba448c9c_17 true true true "企业" = none := by decide

/- 《湖北省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8c23e3966
原文节选
第八条（节选）　企业事业单位
按并列称谓核对人员和机关范围
-/
def participants_0a42eeb04ecb_8 : List String := ["企业", "事业单位"]
def inClass_0a42eeb04ecb_8 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_0a42eeb04ecb_8)
def roleFor_0a42eeb04ecb_8 (p q e : Bool) (cat : String) : Option String :=
  if inClass_0a42eeb04ecb_8 p q e cat then some "原文并列范围" else none
theorem rule_0a42eeb04ecb_8 (p q e : Bool) (cat : String) :
    roleFor_0a42eeb04ecb_8 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_0a42eeb04ecb_8 := by
  simp [roleFor_0a42eeb04ecb_8, inClass_0a42eeb04ecb_8, and_assoc]
example : roleFor_0a42eeb04ecb_8 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_0a42eeb04ecb_8 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_0a42eeb04ecb_8 true true false "未列入的其他类别" = none := by decide
example : roleFor_0a42eeb04ecb_8 true false false "企业" = none := by decide
example : roleFor_0a42eeb04ecb_8 true true true "企业" = none := by decide

end LocalLaw.Supplement
