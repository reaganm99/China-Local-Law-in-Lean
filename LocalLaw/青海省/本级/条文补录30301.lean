import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《青海省儿童计划免疫条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174101de5315d3f
原文节选
第二十一条（节选）　单位或者个人
按并列称谓核对人员和机关范围
-/
def participants_b889432c816e_21 : List String := ["单位", "个人"]
def inClass_b889432c816e_21 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_b889432c816e_21)
def roleFor_b889432c816e_21 (p q e : Bool) (cat : String) : Option String :=
  if inClass_b889432c816e_21 p q e cat then some "原文并列范围" else none
theorem rule_b889432c816e_21 (p q e : Bool) (cat : String) :
    roleFor_b889432c816e_21 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_b889432c816e_21 := by
  simp [roleFor_b889432c816e_21, inClass_b889432c816e_21, and_assoc]
example : roleFor_b889432c816e_21 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_b889432c816e_21 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_b889432c816e_21 true true false "未列入的其他类别" = none := by decide
example : roleFor_b889432c816e_21 true false false "单位" = none := by decide
example : roleFor_b889432c816e_21 true true true "单位" = none := by decide

/- 《青海省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199f0f6a3492078
原文节选
第三条（节选）　乡（镇）人民政府、街道办事处
按并列称谓核对人员和机关范围
-/
def participants_00325e101a4f_3 : List String := ["乡人民政府", "镇人民政府", "街道办事处"]
def inClass_00325e101a4f_3 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_00325e101a4f_3)
def roleFor_00325e101a4f_3 (p q e : Bool) (cat : String) : Option String :=
  if inClass_00325e101a4f_3 p q e cat then some "原文并列范围" else none
theorem rule_00325e101a4f_3 (p q e : Bool) (cat : String) :
    roleFor_00325e101a4f_3 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_00325e101a4f_3 := by
  simp [roleFor_00325e101a4f_3, inClass_00325e101a4f_3, and_assoc]
example : roleFor_00325e101a4f_3 true true false "乡人民政府" = some "原文并列范围" := by decide
example : roleFor_00325e101a4f_3 true true false "街道办事处" = some "原文并列范围" := by decide
example : roleFor_00325e101a4f_3 true true false "未列入的其他类别" = none := by decide
example : roleFor_00325e101a4f_3 true false false "乡人民政府" = none := by decide
example : roleFor_00325e101a4f_3 true true true "乡人民政府" = none := by decide

/- 《青海省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199f0f6a3492078
原文节选
第八条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_00325e101a4f_8 : List String := ["单位", "个人"]
def inClass_00325e101a4f_8 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_00325e101a4f_8)
def roleFor_00325e101a4f_8 (p q e : Bool) (cat : String) : Option String :=
  if inClass_00325e101a4f_8 p q e cat then some "原文并列范围" else none
theorem rule_00325e101a4f_8 (p q e : Bool) (cat : String) :
    roleFor_00325e101a4f_8 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_00325e101a4f_8 := by
  simp [roleFor_00325e101a4f_8, inClass_00325e101a4f_8, and_assoc]
example : roleFor_00325e101a4f_8 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_00325e101a4f_8 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_00325e101a4f_8 true true false "未列入的其他类别" = none := by decide
example : roleFor_00325e101a4f_8 true false false "单位" = none := by decide
example : roleFor_00325e101a4f_8 true true true "单位" = none := by decide

/- 《青海省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199f0f6a3492078
原文节选
第三十四条（节选）　乡（镇）人民政府
按并列称谓核对人员和机关范围
-/
def participants_00325e101a4f_34 : List String := ["乡人民政府", "镇人民政府"]
def inClass_00325e101a4f_34 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_00325e101a4f_34)
def roleFor_00325e101a4f_34 (p q e : Bool) (cat : String) : Option String :=
  if inClass_00325e101a4f_34 p q e cat then some "原文并列范围" else none
theorem rule_00325e101a4f_34 (p q e : Bool) (cat : String) :
    roleFor_00325e101a4f_34 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_00325e101a4f_34 := by
  simp [roleFor_00325e101a4f_34, inClass_00325e101a4f_34, and_assoc]
example : roleFor_00325e101a4f_34 true true false "乡人民政府" = some "原文并列范围" := by decide
example : roleFor_00325e101a4f_34 true true false "镇人民政府" = some "原文并列范围" := by decide
example : roleFor_00325e101a4f_34 true true false "未列入的其他类别" = none := by decide
example : roleFor_00325e101a4f_34 true false false "乡人民政府" = none := by decide
example : roleFor_00325e101a4f_34 true true true "乡人民政府" = none := by decide

/- 《青海省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a9d79110ae5
原文节选
第五条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_a22419e101fd_5 : List String := ["单位", "个人"]
def inClass_a22419e101fd_5 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_a22419e101fd_5)
def roleFor_a22419e101fd_5 (p q e : Bool) (cat : String) : Option String :=
  if inClass_a22419e101fd_5 p q e cat then some "原文并列范围" else none
theorem rule_a22419e101fd_5 (p q e : Bool) (cat : String) :
    roleFor_a22419e101fd_5 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_a22419e101fd_5 := by
  simp [roleFor_a22419e101fd_5, inClass_a22419e101fd_5, and_assoc]
example : roleFor_a22419e101fd_5 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_a22419e101fd_5 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_a22419e101fd_5 true true false "未列入的其他类别" = none := by decide
example : roleFor_a22419e101fd_5 true false false "单位" = none := by decide
example : roleFor_a22419e101fd_5 true true true "单位" = none := by decide

/- 《青海省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128574c18169c
原文节选
第三十一条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_a0f29f0a6fec_31 : List String := ["单位", "个人"]
def inClass_a0f29f0a6fec_31 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_a0f29f0a6fec_31)
def roleFor_a0f29f0a6fec_31 (p q e : Bool) (cat : String) : Option String :=
  if inClass_a0f29f0a6fec_31 p q e cat then some "原文并列范围" else none
theorem rule_a0f29f0a6fec_31 (p q e : Bool) (cat : String) :
    roleFor_a0f29f0a6fec_31 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_a0f29f0a6fec_31 := by
  simp [roleFor_a0f29f0a6fec_31, inClass_a0f29f0a6fec_31, and_assoc]
example : roleFor_a0f29f0a6fec_31 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_a0f29f0a6fec_31 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_a0f29f0a6fec_31 true true false "未列入的其他类别" = none := by decide
example : roleFor_a0f29f0a6fec_31 true false false "单位" = none := by decide
example : roleFor_a0f29f0a6fec_31 true true true "单位" = none := by decide

/- 《青海省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b4cb6920eb5
原文节选
第二十六条（节选）　单位和个人，应当
地方分句所列主体与事项类别
-/
def participants_88d50fc3e043_26 : List String := ["单位", "个人"]
def inClass_88d50fc3e043_26 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_88d50fc3e043_26)
def roleFor_88d50fc3e043_26 (p q e : Bool) (cat : String) : Option String :=
  if inClass_88d50fc3e043_26 p q e cat then some "应办事项" else none
theorem rule_88d50fc3e043_26 (p q e : Bool) (cat : String) :
    roleFor_88d50fc3e043_26 p q e cat = some "应办事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_88d50fc3e043_26 := by
  simp [roleFor_88d50fc3e043_26, inClass_88d50fc3e043_26, and_assoc]
example : roleFor_88d50fc3e043_26 true true false "单位" = some "应办事项" := by decide
example : roleFor_88d50fc3e043_26 true true false "个人" = some "应办事项" := by decide
example : roleFor_88d50fc3e043_26 true true false "未列入的其他类别" = none := by decide
example : roleFor_88d50fc3e043_26 true false false "单位" = none := by decide
example : roleFor_88d50fc3e043_26 true true true "单位" = none := by decide

/- 《青海省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3d1ba0640719
原文节选
第五十条（节选）　乡（镇）人民政府、街道办事处
按并列称谓核对人员和机关范围
-/
def participants_dc3f6704bba5_50 : List String := ["乡人民政府", "镇人民政府", "街道办事处"]
def inClass_dc3f6704bba5_50 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_dc3f6704bba5_50)
def roleFor_dc3f6704bba5_50 (p q e : Bool) (cat : String) : Option String :=
  if inClass_dc3f6704bba5_50 p q e cat then some "原文并列范围" else none
theorem rule_dc3f6704bba5_50 (p q e : Bool) (cat : String) :
    roleFor_dc3f6704bba5_50 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_dc3f6704bba5_50 := by
  simp [roleFor_dc3f6704bba5_50, inClass_dc3f6704bba5_50, and_assoc]
example : roleFor_dc3f6704bba5_50 true true false "乡人民政府" = some "原文并列范围" := by decide
example : roleFor_dc3f6704bba5_50 true true false "街道办事处" = some "原文并列范围" := by decide
example : roleFor_dc3f6704bba5_50 true true false "未列入的其他类别" = none := by decide
example : roleFor_dc3f6704bba5_50 true false false "乡人民政府" = none := by decide
example : roleFor_dc3f6704bba5_50 true true true "乡人民政府" = none := by decide

/- 《青海省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d678e1c9d
原文节选
第十九条（节选）　组织和个人
按并列称谓核对人员和机关范围
-/
def participants_9bed4676d564_19 : List String := ["组织", "个人"]
def inClass_9bed4676d564_19 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_9bed4676d564_19)
def roleFor_9bed4676d564_19 (p q e : Bool) (cat : String) : Option String :=
  if inClass_9bed4676d564_19 p q e cat then some "原文并列范围" else none
theorem rule_9bed4676d564_19 (p q e : Bool) (cat : String) :
    roleFor_9bed4676d564_19 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_9bed4676d564_19 := by
  simp [roleFor_9bed4676d564_19, inClass_9bed4676d564_19, and_assoc]
example : roleFor_9bed4676d564_19 true true false "组织" = some "原文并列范围" := by decide
example : roleFor_9bed4676d564_19 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_9bed4676d564_19 true true false "未列入的其他类别" = none := by decide
example : roleFor_9bed4676d564_19 true false false "组织" = none := by decide
example : roleFor_9bed4676d564_19 true true true "组织" = none := by decide

/- 《青海省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174104efb8f5c25
原文节选
第五条（节选）　企业事业单位
按并列称谓核对人员和机关范围
-/
def participants_1c0ae4883950_5 : List String := ["企业", "事业单位"]
def inClass_1c0ae4883950_5 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_1c0ae4883950_5)
def roleFor_1c0ae4883950_5 (p q e : Bool) (cat : String) : Option String :=
  if inClass_1c0ae4883950_5 p q e cat then some "原文并列范围" else none
theorem rule_1c0ae4883950_5 (p q e : Bool) (cat : String) :
    roleFor_1c0ae4883950_5 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_1c0ae4883950_5 := by
  simp [roleFor_1c0ae4883950_5, inClass_1c0ae4883950_5, and_assoc]
example : roleFor_1c0ae4883950_5 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_1c0ae4883950_5 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_1c0ae4883950_5 true true false "未列入的其他类别" = none := by decide
example : roleFor_1c0ae4883950_5 true false false "企业" = none := by decide
example : roleFor_1c0ae4883950_5 true true true "企业" = none := by decide

/- 《青海省鼠疫防控条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f3af1d8f3b55
原文节选
第三十条（节选）　单位和个人不得
地方分句所列主体与事项类别
-/
def participants_58cc30052bb3_30 : List String := ["单位", "个人"]
def inClass_58cc30052bb3_30 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_58cc30052bb3_30)
def roleFor_58cc30052bb3_30 (p q e : Bool) (cat : String) : Option String :=
  if inClass_58cc30052bb3_30 p q e cat then some "禁止事项" else none
theorem rule_58cc30052bb3_30 (p q e : Bool) (cat : String) :
    roleFor_58cc30052bb3_30 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_58cc30052bb3_30 := by
  simp [roleFor_58cc30052bb3_30, inClass_58cc30052bb3_30, and_assoc]
example : roleFor_58cc30052bb3_30 true true false "单位" = some "禁止事项" := by decide
example : roleFor_58cc30052bb3_30 true true false "个人" = some "禁止事项" := by decide
example : roleFor_58cc30052bb3_30 true true false "未列入的其他类别" = none := by decide
example : roleFor_58cc30052bb3_30 true false false "单位" = none := by decide
example : roleFor_58cc30052bb3_30 true true true "单位" = none := by decide

end LocalLaw.Supplement
