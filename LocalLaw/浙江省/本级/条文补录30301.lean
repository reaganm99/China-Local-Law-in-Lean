import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《浙江省保障“最多跑一次”改革规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c05ff3a42adf
原文节选
第四十条（节选）　市、县（市、区）人民政府
按并列称谓核对人员和机关范围
-/
def participants_75335300d542_40 : List String := ["市人民政府", "县人民政府", "县级市人民政府", "区人民政府"]
def inClass_75335300d542_40 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_75335300d542_40)
def roleFor_75335300d542_40 (p q e : Bool) (cat : String) : Option String :=
  if inClass_75335300d542_40 p q e cat then some "原文并列范围" else none
theorem rule_75335300d542_40 (p q e : Bool) (cat : String) :
    roleFor_75335300d542_40 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_75335300d542_40 := by
  simp [roleFor_75335300d542_40, inClass_75335300d542_40, and_assoc]
example : roleFor_75335300d542_40 true true false "市人民政府" = some "原文并列范围" := by decide
example : roleFor_75335300d542_40 true true false "区人民政府" = some "原文并列范围" := by decide
example : roleFor_75335300d542_40 true true false "未列入的其他类别" = none := by decide
example : roleFor_75335300d542_40 true false false "市人民政府" = none := by decide
example : roleFor_75335300d542_40 true true true "市人民政府" = none := by decide

/- 《浙江省保障“最多跑一次”改革规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c05ff3a42adf
原文节选
第四十七条（节选）　企业事业单位
按并列称谓核对人员和机关范围
-/
def participants_75335300d542_47 : List String := ["企业", "事业单位"]
def inClass_75335300d542_47 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_75335300d542_47)
def roleFor_75335300d542_47 (p q e : Bool) (cat : String) : Option String :=
  if inClass_75335300d542_47 p q e cat then some "原文并列范围" else none
theorem rule_75335300d542_47 (p q e : Bool) (cat : String) :
    roleFor_75335300d542_47 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_75335300d542_47 := by
  simp [roleFor_75335300d542_47, inClass_75335300d542_47, and_assoc]
example : roleFor_75335300d542_47 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_75335300d542_47 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_75335300d542_47 true true false "未列入的其他类别" = none := by decide
example : roleFor_75335300d542_47 true false false "企业" = none := by decide
example : roleFor_75335300d542_47 true true true "企业" = none := by decide

/- 《浙江省公共数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9134da5a40a3
原文节选
第五十条（节选）　法人或者非法人组织
按并列称谓核对人员和机关范围
-/
def participants_45e0a4ea979f_50 : List String := ["法人", "非法人组织"]
def inClass_45e0a4ea979f_50 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_45e0a4ea979f_50)
def roleFor_45e0a4ea979f_50 (p q e : Bool) (cat : String) : Option String :=
  if inClass_45e0a4ea979f_50 p q e cat then some "原文并列范围" else none
theorem rule_45e0a4ea979f_50 (p q e : Bool) (cat : String) :
    roleFor_45e0a4ea979f_50 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_45e0a4ea979f_50 := by
  simp [roleFor_45e0a4ea979f_50, inClass_45e0a4ea979f_50, and_assoc]
example : roleFor_45e0a4ea979f_50 true true false "法人" = some "原文并列范围" := by decide
example : roleFor_45e0a4ea979f_50 true true false "非法人组织" = some "原文并列范围" := by decide
example : roleFor_45e0a4ea979f_50 true true false "未列入的其他类别" = none := by decide
example : roleFor_45e0a4ea979f_50 true false false "法人" = none := by decide
example : roleFor_45e0a4ea979f_50 true true true "法人" = none := by decide

/- 《浙江省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905d9a44312f09
原文节选
第七条（节选）　工会、共产主义青年团、妇女联合会
按并列称谓核对人员和机关范围
-/
def participants_27f7e175cdb4_7 : List String := ["工会", "共产主义青年团", "妇女联合会"]
def inClass_27f7e175cdb4_7 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_27f7e175cdb4_7)
def roleFor_27f7e175cdb4_7 (p q e : Bool) (cat : String) : Option String :=
  if inClass_27f7e175cdb4_7 p q e cat then some "原文并列范围" else none
theorem rule_27f7e175cdb4_7 (p q e : Bool) (cat : String) :
    roleFor_27f7e175cdb4_7 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_27f7e175cdb4_7 := by
  simp [roleFor_27f7e175cdb4_7, inClass_27f7e175cdb4_7, and_assoc]
example : roleFor_27f7e175cdb4_7 true true false "工会" = some "原文并列范围" := by decide
example : roleFor_27f7e175cdb4_7 true true false "妇女联合会" = some "原文并列范围" := by decide
example : roleFor_27f7e175cdb4_7 true true false "未列入的其他类别" = none := by decide
example : roleFor_27f7e175cdb4_7 true false false "工会" = none := by decide
example : roleFor_27f7e175cdb4_7 true true true "工会" = none := by decide

/- 《浙江省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128559be31500
原文节选
第五十四条（节选）　乡（镇）人民政府
按并列称谓核对人员和机关范围
-/
def participants_368ae3638870_54 : List String := ["乡人民政府", "镇人民政府"]
def inClass_368ae3638870_54 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_368ae3638870_54)
def roleFor_368ae3638870_54 (p q e : Bool) (cat : String) : Option String :=
  if inClass_368ae3638870_54 p q e cat then some "原文并列范围" else none
theorem rule_368ae3638870_54 (p q e : Bool) (cat : String) :
    roleFor_368ae3638870_54 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_368ae3638870_54 := by
  simp [roleFor_368ae3638870_54, inClass_368ae3638870_54, and_assoc]
example : roleFor_368ae3638870_54 true true false "乡人民政府" = some "原文并列范围" := by decide
example : roleFor_368ae3638870_54 true true false "镇人民政府" = some "原文并列范围" := by decide
example : roleFor_368ae3638870_54 true true false "未列入的其他类别" = none := by decide
example : roleFor_368ae3638870_54 true false false "乡人民政府" = none := by decide
example : roleFor_368ae3638870_54 true true true "乡人民政府" = none := by decide

/- 《浙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017da39f31eb2ba8
原文节选
第十三条（节选）　乡镇人民政府、街道办事处
按并列称谓核对人员和机关范围
-/
def participants_3c86310b273e_13 : List String := ["乡人民政府", "镇人民政府", "街道办事处"]
def inClass_3c86310b273e_13 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_3c86310b273e_13)
def roleFor_3c86310b273e_13 (p q e : Bool) (cat : String) : Option String :=
  if inClass_3c86310b273e_13 p q e cat then some "原文并列范围" else none
theorem rule_3c86310b273e_13 (p q e : Bool) (cat : String) :
    roleFor_3c86310b273e_13 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_3c86310b273e_13 := by
  simp [roleFor_3c86310b273e_13, inClass_3c86310b273e_13, and_assoc]
example : roleFor_3c86310b273e_13 true true false "乡人民政府" = some "原文并列范围" := by decide
example : roleFor_3c86310b273e_13 true true false "街道办事处" = some "原文并列范围" := by decide
example : roleFor_3c86310b273e_13 true true false "未列入的其他类别" = none := by decide
example : roleFor_3c86310b273e_13 true false false "乡人民政府" = none := by decide
example : roleFor_3c86310b273e_13 true true true "乡人民政府" = none := by decide

/- 《浙江省爱国卫生促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4f11e3515
原文节选
第三十六条（节选）　企业事业单位
按并列称谓核对人员和机关范围
-/
def participants_798d0aa54709_36 : List String := ["企业", "事业单位"]
def inClass_798d0aa54709_36 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_798d0aa54709_36)
def roleFor_798d0aa54709_36 (p q e : Bool) (cat : String) : Option String :=
  if inClass_798d0aa54709_36 p q e cat then some "原文并列范围" else none
theorem rule_798d0aa54709_36 (p q e : Bool) (cat : String) :
    roleFor_798d0aa54709_36 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_798d0aa54709_36 := by
  simp [roleFor_798d0aa54709_36, inClass_798d0aa54709_36, and_assoc]
example : roleFor_798d0aa54709_36 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_798d0aa54709_36 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_798d0aa54709_36 true true false "未列入的其他类别" = none := by decide
example : roleFor_798d0aa54709_36 true false false "企业" = none := by decide
example : roleFor_798d0aa54709_36 true true true "企业" = none := by decide

/- 《浙江省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8e08235473d
原文节选
第四十九条（节选）　单位或者个人
按并列称谓核对人员和机关范围
-/
def participants_2f95ac4c9517_49 : List String := ["单位", "个人"]
def inClass_2f95ac4c9517_49 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_2f95ac4c9517_49)
def roleFor_2f95ac4c9517_49 (p q e : Bool) (cat : String) : Option String :=
  if inClass_2f95ac4c9517_49 p q e cat then some "原文并列范围" else none
theorem rule_2f95ac4c9517_49 (p q e : Bool) (cat : String) :
    roleFor_2f95ac4c9517_49 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_2f95ac4c9517_49 := by
  simp [roleFor_2f95ac4c9517_49, inClass_2f95ac4c9517_49, and_assoc]
example : roleFor_2f95ac4c9517_49 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_2f95ac4c9517_49 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_2f95ac4c9517_49 true true false "未列入的其他类别" = none := by decide
example : roleFor_2f95ac4c9517_49 true false false "单位" = none := by decide
example : roleFor_2f95ac4c9517_49 true true true "单位" = none := by decide

/- 《浙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01826831bad744f2
原文节选
第八十条（节选）　单位或者个人
按并列称谓核对人员和机关范围
-/
def participants_d5b278273081_80 : List String := ["单位", "个人"]
def inClass_d5b278273081_80 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_d5b278273081_80)
def roleFor_d5b278273081_80 (p q e : Bool) (cat : String) : Option String :=
  if inClass_d5b278273081_80 p q e cat then some "原文并列范围" else none
theorem rule_d5b278273081_80 (p q e : Bool) (cat : String) :
    roleFor_d5b278273081_80 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_d5b278273081_80 := by
  simp [roleFor_d5b278273081_80, inClass_d5b278273081_80, and_assoc]
example : roleFor_d5b278273081_80 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_d5b278273081_80 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_d5b278273081_80 true true false "未列入的其他类别" = none := by decide
example : roleFor_d5b278273081_80 true false false "单位" = none := by decide
example : roleFor_d5b278273081_80 true true true "单位" = none := by decide

end LocalLaw.Supplement
