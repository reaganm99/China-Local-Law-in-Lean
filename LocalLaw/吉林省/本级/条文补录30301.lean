import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《吉林省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285859fc17af
原文节选
第十条（节选）　企业、事业单位
按并列称谓核对人员和机关范围
-/
def participants_4837add5bd72_10 : List String := ["企业", "事业单位"]
def inClass_4837add5bd72_10 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_4837add5bd72_10)
def roleFor_4837add5bd72_10 (p q e : Bool) (cat : String) : Option String :=
  if inClass_4837add5bd72_10 p q e cat then some "原文并列范围" else none
theorem rule_4837add5bd72_10 (p q e : Bool) (cat : String) :
    roleFor_4837add5bd72_10 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_4837add5bd72_10 := by
  simp [roleFor_4837add5bd72_10, inClass_4837add5bd72_10, and_assoc]
example : roleFor_4837add5bd72_10 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_4837add5bd72_10 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_4837add5bd72_10 true true false "未列入的其他类别" = none := by decide
example : roleFor_4837add5bd72_10 true false false "企业" = none := by decide
example : roleFor_4837add5bd72_10 true true true "企业" = none := by decide

/- 《吉林省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017452590e600d71
原文节选
第七条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_11c9488d5318_7 : List String := ["单位", "个人"]
def inClass_11c9488d5318_7 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_11c9488d5318_7)
def roleFor_11c9488d5318_7 (p q e : Bool) (cat : String) : Option String :=
  if inClass_11c9488d5318_7 p q e cat then some "原文并列范围" else none
theorem rule_11c9488d5318_7 (p q e : Bool) (cat : String) :
    roleFor_11c9488d5318_7 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_11c9488d5318_7 := by
  simp [roleFor_11c9488d5318_7, inClass_11c9488d5318_7, and_assoc]
example : roleFor_11c9488d5318_7 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_11c9488d5318_7 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_11c9488d5318_7 true true false "未列入的其他类别" = none := by decide
example : roleFor_11c9488d5318_7 true false false "单位" = none := by decide
example : roleFor_11c9488d5318_7 true true true "单位" = none := by decide

/- 《吉林省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d441431356
原文节选
第三十条（节选）　禁止任何单位和个人
地方分句所列主体与事项类别
-/
def participants_65f2c8c814b3_30 : List String := ["单位", "个人"]
def inClass_65f2c8c814b3_30 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_65f2c8c814b3_30)
def roleFor_65f2c8c814b3_30 (p q e : Bool) (cat : String) : Option String :=
  if inClass_65f2c8c814b3_30 p q e cat then some "禁止事项" else none
theorem rule_65f2c8c814b3_30 (p q e : Bool) (cat : String) :
    roleFor_65f2c8c814b3_30 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_65f2c8c814b3_30 := by
  simp [roleFor_65f2c8c814b3_30, inClass_65f2c8c814b3_30, and_assoc]
example : roleFor_65f2c8c814b3_30 true true false "单位" = some "禁止事项" := by decide
example : roleFor_65f2c8c814b3_30 true true false "个人" = some "禁止事项" := by decide
example : roleFor_65f2c8c814b3_30 true true false "未列入的其他类别" = none := by decide
example : roleFor_65f2c8c814b3_30 true false false "单位" = none := by decide
example : roleFor_65f2c8c814b3_30 true true true "单位" = none := by decide

/- 《吉林省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f271883245
原文节选
第四十八条（节选）　人民政府、人民法院和人民检察院
按并列称谓核对人员和机关范围
-/
def participants_1ff4c66268bc_48 : List String := ["人民政府", "人民法院", "人民检察院"]
def inClass_1ff4c66268bc_48 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_1ff4c66268bc_48)
def roleFor_1ff4c66268bc_48 (p q e : Bool) (cat : String) : Option String :=
  if inClass_1ff4c66268bc_48 p q e cat then some "原文并列范围" else none
theorem rule_1ff4c66268bc_48 (p q e : Bool) (cat : String) :
    roleFor_1ff4c66268bc_48 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_1ff4c66268bc_48 := by
  simp [roleFor_1ff4c66268bc_48, inClass_1ff4c66268bc_48, and_assoc]
example : roleFor_1ff4c66268bc_48 true true false "人民政府" = some "原文并列范围" := by decide
example : roleFor_1ff4c66268bc_48 true true false "人民检察院" = some "原文并列范围" := by decide
example : roleFor_1ff4c66268bc_48 true true false "未列入的其他类别" = none := by decide
example : roleFor_1ff4c66268bc_48 true false false "人民政府" = none := by decide
example : roleFor_1ff4c66268bc_48 true true true "人民政府" = none := by decide

/- 《吉林省收费罚款没收财物管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685005f2600c3c
原文节选
第二十六条（节选）　单位或个人
按并列称谓核对人员和机关范围
-/
def participants_bc76a49b776c_26 : List String := ["单位", "个人"]
def inClass_bc76a49b776c_26 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_bc76a49b776c_26)
def roleFor_bc76a49b776c_26 (p q e : Bool) (cat : String) : Option String :=
  if inClass_bc76a49b776c_26 p q e cat then some "原文并列范围" else none
theorem rule_bc76a49b776c_26 (p q e : Bool) (cat : String) :
    roleFor_bc76a49b776c_26 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_bc76a49b776c_26 := by
  simp [roleFor_bc76a49b776c_26, inClass_bc76a49b776c_26, and_assoc]
example : roleFor_bc76a49b776c_26 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_bc76a49b776c_26 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_bc76a49b776c_26 true true false "未列入的其他类别" = none := by decide
example : roleFor_bc76a49b776c_26 true false false "单位" = none := by decide
example : roleFor_bc76a49b776c_26 true true true "单位" = none := by decide

/- 《吉林省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f6293556fe6
原文节选
第二十七条（节选）　公民、法人和其他组织
按并列称谓核对人员和机关范围
-/
def participants_79b0a8d5c013_27 : List String := ["公民", "法人", "其他组织"]
def inClass_79b0a8d5c013_27 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_79b0a8d5c013_27)
def roleFor_79b0a8d5c013_27 (p q e : Bool) (cat : String) : Option String :=
  if inClass_79b0a8d5c013_27 p q e cat then some "原文并列范围" else none
theorem rule_79b0a8d5c013_27 (p q e : Bool) (cat : String) :
    roleFor_79b0a8d5c013_27 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_79b0a8d5c013_27 := by
  simp [roleFor_79b0a8d5c013_27, inClass_79b0a8d5c013_27, and_assoc]
example : roleFor_79b0a8d5c013_27 true true false "公民" = some "原文并列范围" := by decide
example : roleFor_79b0a8d5c013_27 true true false "其他组织" = some "原文并列范围" := by decide
example : roleFor_79b0a8d5c013_27 true true false "未列入的其他类别" = none := by decide
example : roleFor_79b0a8d5c013_27 true false false "公民" = none := by decide
example : roleFor_79b0a8d5c013_27 true true true "公民" = none := by decide

/- 《吉林省无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a5745a90b35
原文节选
第八条（节选）　乡镇人民政府
按并列称谓核对人员和机关范围
-/
def participants_788e56ce49a4_8 : List String := ["乡人民政府", "镇人民政府"]
def inClass_788e56ce49a4_8 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_788e56ce49a4_8)
def roleFor_788e56ce49a4_8 (p q e : Bool) (cat : String) : Option String :=
  if inClass_788e56ce49a4_8 p q e cat then some "原文并列范围" else none
theorem rule_788e56ce49a4_8 (p q e : Bool) (cat : String) :
    roleFor_788e56ce49a4_8 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_788e56ce49a4_8 := by
  simp [roleFor_788e56ce49a4_8, inClass_788e56ce49a4_8, and_assoc]
example : roleFor_788e56ce49a4_8 true true false "乡人民政府" = some "原文并列范围" := by decide
example : roleFor_788e56ce49a4_8 true true false "镇人民政府" = some "原文并列范围" := by decide
example : roleFor_788e56ce49a4_8 true true false "未列入的其他类别" = none := by decide
example : roleFor_788e56ce49a4_8 true false false "乡人民政府" = none := by decide
example : roleFor_788e56ce49a4_8 true true true "乡人民政府" = none := by decide

/- 《吉林省无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a5745a90b35
原文节选
第二十一条（节选）　单位或个人，应当
地方分句所列主体与事项类别
-/
def participants_788e56ce49a4_21 : List String := ["单位", "个人"]
def inClass_788e56ce49a4_21 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_788e56ce49a4_21)
def roleFor_788e56ce49a4_21 (p q e : Bool) (cat : String) : Option String :=
  if inClass_788e56ce49a4_21 p q e cat then some "应办事项" else none
theorem rule_788e56ce49a4_21 (p q e : Bool) (cat : String) :
    roleFor_788e56ce49a4_21 p q e cat = some "应办事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_788e56ce49a4_21 := by
  simp [roleFor_788e56ce49a4_21, inClass_788e56ce49a4_21, and_assoc]
example : roleFor_788e56ce49a4_21 true true false "单位" = some "应办事项" := by decide
example : roleFor_788e56ce49a4_21 true true false "个人" = some "应办事项" := by decide
example : roleFor_788e56ce49a4_21 true true false "未列入的其他类别" = none := by decide
example : roleFor_788e56ce49a4_21 true false false "单位" = none := by decide
example : roleFor_788e56ce49a4_21 true true true "单位" = none := by decide

/- 《吉林省无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a5745a90b35
原文节选
第二十七条（节选）　单位和个人不得
地方分句所列主体与事项类别
-/
def participants_788e56ce49a4_27 : List String := ["单位", "个人"]
def inClass_788e56ce49a4_27 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_788e56ce49a4_27)
def roleFor_788e56ce49a4_27 (p q e : Bool) (cat : String) : Option String :=
  if inClass_788e56ce49a4_27 p q e cat then some "禁止事项" else none
theorem rule_788e56ce49a4_27 (p q e : Bool) (cat : String) :
    roleFor_788e56ce49a4_27 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_788e56ce49a4_27 := by
  simp [roleFor_788e56ce49a4_27, inClass_788e56ce49a4_27, and_assoc]
example : roleFor_788e56ce49a4_27 true true false "单位" = some "禁止事项" := by decide
example : roleFor_788e56ce49a4_27 true true false "个人" = some "禁止事项" := by decide
example : roleFor_788e56ce49a4_27 true true false "未列入的其他类别" = none := by decide
example : roleFor_788e56ce49a4_27 true false false "单位" = none := by decide
example : roleFor_788e56ce49a4_27 true true true "单位" = none := by decide

/- 《吉林省无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a5745a90b35
原文节选
第三十三条（节选）　乡镇人民政府
按并列称谓核对人员和机关范围
-/
def participants_788e56ce49a4_33 : List String := ["乡人民政府", "镇人民政府"]
def inClass_788e56ce49a4_33 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_788e56ce49a4_33)
def roleFor_788e56ce49a4_33 (p q e : Bool) (cat : String) : Option String :=
  if inClass_788e56ce49a4_33 p q e cat then some "原文并列范围" else none
theorem rule_788e56ce49a4_33 (p q e : Bool) (cat : String) :
    roleFor_788e56ce49a4_33 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_788e56ce49a4_33 := by
  simp [roleFor_788e56ce49a4_33, inClass_788e56ce49a4_33, and_assoc]
example : roleFor_788e56ce49a4_33 true true false "乡人民政府" = some "原文并列范围" := by decide
example : roleFor_788e56ce49a4_33 true true false "镇人民政府" = some "原文并列范围" := by decide
example : roleFor_788e56ce49a4_33 true true false "未列入的其他类别" = none := by decide
example : roleFor_788e56ce49a4_33 true false false "乡人民政府" = none := by decide
example : roleFor_788e56ce49a4_33 true true true "乡人民政府" = none := by decide

/- 《吉林省无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a5745a90b35
原文节选
第五十三条（节选）　单位和个人不得
地方分句所列主体与事项类别
-/
def participants_788e56ce49a4_53 : List String := ["单位", "个人"]
def inClass_788e56ce49a4_53 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_788e56ce49a4_53)
def roleFor_788e56ce49a4_53 (p q e : Bool) (cat : String) : Option String :=
  if inClass_788e56ce49a4_53 p q e cat then some "禁止事项" else none
theorem rule_788e56ce49a4_53 (p q e : Bool) (cat : String) :
    roleFor_788e56ce49a4_53 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_788e56ce49a4_53 := by
  simp [roleFor_788e56ce49a4_53, inClass_788e56ce49a4_53, and_assoc]
example : roleFor_788e56ce49a4_53 true true false "单位" = some "禁止事项" := by decide
example : roleFor_788e56ce49a4_53 true true false "个人" = some "禁止事项" := by decide
example : roleFor_788e56ce49a4_53 true true false "未列入的其他类别" = none := by decide
example : roleFor_788e56ce49a4_53 true false false "单位" = none := by decide
example : roleFor_788e56ce49a4_53 true true true "单位" = none := by decide

/- 《吉林省无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a5745a90b35
原文节选
第六十六条（节选）　乡镇人民政府
按并列称谓核对人员和机关范围
-/
def participants_788e56ce49a4_66 : List String := ["乡人民政府", "镇人民政府"]
def inClass_788e56ce49a4_66 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_788e56ce49a4_66)
def roleFor_788e56ce49a4_66 (p q e : Bool) (cat : String) : Option String :=
  if inClass_788e56ce49a4_66 p q e cat then some "原文并列范围" else none
theorem rule_788e56ce49a4_66 (p q e : Bool) (cat : String) :
    roleFor_788e56ce49a4_66 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_788e56ce49a4_66 := by
  simp [roleFor_788e56ce49a4_66, inClass_788e56ce49a4_66, and_assoc]
example : roleFor_788e56ce49a4_66 true true false "乡人民政府" = some "原文并列范围" := by decide
example : roleFor_788e56ce49a4_66 true true false "镇人民政府" = some "原文并列范围" := by decide
example : roleFor_788e56ce49a4_66 true true false "未列入的其他类别" = none := by decide
example : roleFor_788e56ce49a4_66 true false false "乡人民政府" = none := by decide
example : roleFor_788e56ce49a4_66 true true true "乡人民政府" = none := by decide

/- 《吉林省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc7207e8b0217
原文节选
第十一条（节选）　乡镇人民政府、街道办事处
按并列称谓核对人员和机关范围
-/
def participants_49e360636412_11 : List String := ["乡人民政府", "镇人民政府", "街道办事处"]
def inClass_49e360636412_11 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_49e360636412_11)
def roleFor_49e360636412_11 (p q e : Bool) (cat : String) : Option String :=
  if inClass_49e360636412_11 p q e cat then some "原文并列范围" else none
theorem rule_49e360636412_11 (p q e : Bool) (cat : String) :
    roleFor_49e360636412_11 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_49e360636412_11 := by
  simp [roleFor_49e360636412_11, inClass_49e360636412_11, and_assoc]
example : roleFor_49e360636412_11 true true false "乡人民政府" = some "原文并列范围" := by decide
example : roleFor_49e360636412_11 true true false "街道办事处" = some "原文并列范围" := by decide
example : roleFor_49e360636412_11 true true false "未列入的其他类别" = none := by decide
example : roleFor_49e360636412_11 true false false "乡人民政府" = none := by decide
example : roleFor_49e360636412_11 true true true "乡人民政府" = none := by decide

/- 《吉林省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc7207e8b0217
原文节选
第二十二条（节选）　单位或者个人不得
地方分句所列主体与事项类别
-/
def participants_49e360636412_22 : List String := ["单位", "个人"]
def inClass_49e360636412_22 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_49e360636412_22)
def roleFor_49e360636412_22 (p q e : Bool) (cat : String) : Option String :=
  if inClass_49e360636412_22 p q e cat then some "禁止事项" else none
theorem rule_49e360636412_22 (p q e : Bool) (cat : String) :
    roleFor_49e360636412_22 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_49e360636412_22 := by
  simp [roleFor_49e360636412_22, inClass_49e360636412_22, and_assoc]
example : roleFor_49e360636412_22 true true false "单位" = some "禁止事项" := by decide
example : roleFor_49e360636412_22 true true false "个人" = some "禁止事项" := by decide
example : roleFor_49e360636412_22 true true false "未列入的其他类别" = none := by decide
example : roleFor_49e360636412_22 true false false "单位" = none := by decide
example : roleFor_49e360636412_22 true true true "单位" = none := by decide

/- 《吉林省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc7207e8b0217
原文节选
第三十四条（节选）　单位和个人不得
地方分句所列主体与事项类别
-/
def participants_49e360636412_34 : List String := ["单位", "个人"]
def inClass_49e360636412_34 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_49e360636412_34)
def roleFor_49e360636412_34 (p q e : Bool) (cat : String) : Option String :=
  if inClass_49e360636412_34 p q e cat then some "禁止事项" else none
theorem rule_49e360636412_34 (p q e : Bool) (cat : String) :
    roleFor_49e360636412_34 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_49e360636412_34 := by
  simp [roleFor_49e360636412_34, inClass_49e360636412_34, and_assoc]
example : roleFor_49e360636412_34 true true false "单位" = some "禁止事项" := by decide
example : roleFor_49e360636412_34 true true false "个人" = some "禁止事项" := by decide
example : roleFor_49e360636412_34 true true false "未列入的其他类别" = none := by decide
example : roleFor_49e360636412_34 true false false "单位" = none := by decide
example : roleFor_49e360636412_34 true true true "单位" = none := by decide

/- 《吉林省母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e88b8d27cc
原文节选
第三十六条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_ef929c25537b_36 : List String := ["单位", "个人"]
def inClass_ef929c25537b_36 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_ef929c25537b_36)
def roleFor_ef929c25537b_36 (p q e : Bool) (cat : String) : Option String :=
  if inClass_ef929c25537b_36 p q e cat then some "原文并列范围" else none
theorem rule_ef929c25537b_36 (p q e : Bool) (cat : String) :
    roleFor_ef929c25537b_36 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_ef929c25537b_36 := by
  simp [roleFor_ef929c25537b_36, inClass_ef929c25537b_36, and_assoc]
example : roleFor_ef929c25537b_36 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_ef929c25537b_36 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_ef929c25537b_36 true true false "未列入的其他类别" = none := by decide
example : roleFor_ef929c25537b_36 true false false "单位" = none := by decide
example : roleFor_ef929c25537b_36 true true true "单位" = none := by decide

/- 《吉林省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f4c56b0c3d
原文节选
第二十一条（节选）　人民法院、人民检察院
按并列称谓核对人员和机关范围
-/
def participants_b04da6b8ebff_21 : List String := ["人民法院", "人民检察院"]
def inClass_b04da6b8ebff_21 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_b04da6b8ebff_21)
def roleFor_b04da6b8ebff_21 (p q e : Bool) (cat : String) : Option String :=
  if inClass_b04da6b8ebff_21 p q e cat then some "原文并列范围" else none
theorem rule_b04da6b8ebff_21 (p q e : Bool) (cat : String) :
    roleFor_b04da6b8ebff_21 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_b04da6b8ebff_21 := by
  simp [roleFor_b04da6b8ebff_21, inClass_b04da6b8ebff_21, and_assoc]
example : roleFor_b04da6b8ebff_21 true true false "人民法院" = some "原文并列范围" := by decide
example : roleFor_b04da6b8ebff_21 true true false "人民检察院" = some "原文并列范围" := by decide
example : roleFor_b04da6b8ebff_21 true true false "未列入的其他类别" = none := by decide
example : roleFor_b04da6b8ebff_21 true false false "人民法院" = none := by decide
example : roleFor_b04da6b8ebff_21 true true true "人民法院" = none := by decide

/- 《吉林省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184175f05e136f1
原文节选
第三十三条（节选）　鼓励公民、法人和其他组织
地方分句所列主体与事项类别
-/
def participants_d544f69c1a05_33 : List String := ["公民", "法人", "其他组织"]
def inClass_d544f69c1a05_33 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_d544f69c1a05_33)
def roleFor_d544f69c1a05_33 (p q e : Bool) (cat : String) : Option String :=
  if inClass_d544f69c1a05_33 p q e cat then some "鼓励事项" else none
theorem rule_d544f69c1a05_33 (p q e : Bool) (cat : String) :
    roleFor_d544f69c1a05_33 p q e cat = some "鼓励事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_d544f69c1a05_33 := by
  simp [roleFor_d544f69c1a05_33, inClass_d544f69c1a05_33, and_assoc]
example : roleFor_d544f69c1a05_33 true true false "公民" = some "鼓励事项" := by decide
example : roleFor_d544f69c1a05_33 true true false "其他组织" = some "鼓励事项" := by decide
example : roleFor_d544f69c1a05_33 true true false "未列入的其他类别" = none := by decide
example : roleFor_d544f69c1a05_33 true false false "公民" = none := by decide
example : roleFor_d544f69c1a05_33 true true true "公民" = none := by decide

/- 《吉林省集体林业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69e065b538cd
原文节选
第七条（节选）　单位和个人不得
地方分句所列主体与事项类别
-/
def participants_97747815740f_7 : List String := ["单位", "个人"]
def inClass_97747815740f_7 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_97747815740f_7)
def roleFor_97747815740f_7 (p q e : Bool) (cat : String) : Option String :=
  if inClass_97747815740f_7 p q e cat then some "禁止事项" else none
theorem rule_97747815740f_7 (p q e : Bool) (cat : String) :
    roleFor_97747815740f_7 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_97747815740f_7 := by
  simp [roleFor_97747815740f_7, inClass_97747815740f_7, and_assoc]
example : roleFor_97747815740f_7 true true false "单位" = some "禁止事项" := by decide
example : roleFor_97747815740f_7 true true false "个人" = some "禁止事项" := by decide
example : roleFor_97747815740f_7 true true false "未列入的其他类别" = none := by decide
example : roleFor_97747815740f_7 true false false "单位" = none := by decide
example : roleFor_97747815740f_7 true true true "单位" = none := by decide

end LocalLaw.Supplement
