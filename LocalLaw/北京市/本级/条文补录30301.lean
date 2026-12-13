import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《北京市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197d4627e80563e
原文节选
第四十一条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_a8bf81800eda_41 : List String := ["单位", "个人"]
def inClass_a8bf81800eda_41 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_a8bf81800eda_41)
def roleFor_a8bf81800eda_41 (p q e : Bool) (cat : String) : Option String :=
  if inClass_a8bf81800eda_41 p q e cat then some "原文并列范围" else none
theorem rule_a8bf81800eda_41 (p q e : Bool) (cat : String) :
    roleFor_a8bf81800eda_41 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_a8bf81800eda_41 := by
  simp [roleFor_a8bf81800eda_41, inClass_a8bf81800eda_41, and_assoc]
example : roleFor_a8bf81800eda_41 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_a8bf81800eda_41 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_a8bf81800eda_41 true true false "未列入的其他类别" = none := by decide
example : roleFor_a8bf81800eda_41 true false false "单位" = none := by decide
example : roleFor_a8bf81800eda_41 true true true "单位" = none := by decide

/- 《北京市保守国家秘密条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017964c30df95172
原文节选
第二十九条（节选）　企业事业单位，应当
地方分句所列主体与事项类别
-/
def participants_b82d056c48b1_29 : List String := ["企业", "事业单位"]
def inClass_b82d056c48b1_29 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_b82d056c48b1_29)
def roleFor_b82d056c48b1_29 (p q e : Bool) (cat : String) : Option String :=
  if inClass_b82d056c48b1_29 p q e cat then some "应办事项" else none
theorem rule_b82d056c48b1_29 (p q e : Bool) (cat : String) :
    roleFor_b82d056c48b1_29 p q e cat = some "应办事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_b82d056c48b1_29 := by
  simp [roleFor_b82d056c48b1_29, inClass_b82d056c48b1_29, and_assoc]
example : roleFor_b82d056c48b1_29 true true false "企业" = some "应办事项" := by decide
example : roleFor_b82d056c48b1_29 true true false "事业单位" = some "应办事项" := by decide
example : roleFor_b82d056c48b1_29 true true false "未列入的其他类别" = none := by decide
example : roleFor_b82d056c48b1_29 true false false "企业" = none := by decide
example : roleFor_b82d056c48b1_29 true true true "企业" = none := by decide

/- 《北京市保守国家秘密条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017964c30df95172
原文节选
第三十条（节选）　企业事业单位
按并列称谓核对人员和机关范围
-/
def participants_b82d056c48b1_30 : List String := ["企业", "事业单位"]
def inClass_b82d056c48b1_30 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_b82d056c48b1_30)
def roleFor_b82d056c48b1_30 (p q e : Bool) (cat : String) : Option String :=
  if inClass_b82d056c48b1_30 p q e cat then some "原文并列范围" else none
theorem rule_b82d056c48b1_30 (p q e : Bool) (cat : String) :
    roleFor_b82d056c48b1_30 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_b82d056c48b1_30 := by
  simp [roleFor_b82d056c48b1_30, inClass_b82d056c48b1_30, and_assoc]
example : roleFor_b82d056c48b1_30 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_b82d056c48b1_30 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_b82d056c48b1_30 true true false "未列入的其他类别" = none := by decide
example : roleFor_b82d056c48b1_30 true false false "企业" = none := by decide
example : roleFor_b82d056c48b1_30 true true true "企业" = none := by decide

/- 《北京市保守国家秘密条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017964c30df95172
原文节选
第三十八条（节选）　企业事业单位
按并列称谓核对人员和机关范围
-/
def participants_b82d056c48b1_38 : List String := ["企业", "事业单位"]
def inClass_b82d056c48b1_38 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_b82d056c48b1_38)
def roleFor_b82d056c48b1_38 (p q e : Bool) (cat : String) : Option String :=
  if inClass_b82d056c48b1_38 p q e cat then some "原文并列范围" else none
theorem rule_b82d056c48b1_38 (p q e : Bool) (cat : String) :
    roleFor_b82d056c48b1_38 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_b82d056c48b1_38 := by
  simp [roleFor_b82d056c48b1_38, inClass_b82d056c48b1_38, and_assoc]
example : roleFor_b82d056c48b1_38 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_b82d056c48b1_38 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_b82d056c48b1_38 true true false "未列入的其他类别" = none := by decide
example : roleFor_b82d056c48b1_38 true false false "企业" = none := by decide
example : roleFor_b82d056c48b1_38 true true true "企业" = none := by decide

/- 《北京市实施《中华人民共和国国家通用语言文字法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280bdcb44c97
原文节选
第五条（节选）　组织和个人予以表彰
地方分句所列主体与事项类别
-/
def participants_99d9be40e227_5 : List String := ["组织", "个人"]
def inClass_99d9be40e227_5 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_99d9be40e227_5)
def roleFor_99d9be40e227_5 (p q e : Bool) (cat : String) : Option String :=
  if inClass_99d9be40e227_5 p q e cat then some "表彰对象" else none
theorem rule_99d9be40e227_5 (p q e : Bool) (cat : String) :
    roleFor_99d9be40e227_5 p q e cat = some "表彰对象" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_99d9be40e227_5 := by
  simp [roleFor_99d9be40e227_5, inClass_99d9be40e227_5, and_assoc]
example : roleFor_99d9be40e227_5 true true false "组织" = some "表彰对象" := by decide
example : roleFor_99d9be40e227_5 true true false "个人" = some "表彰对象" := by decide
example : roleFor_99d9be40e227_5 true true false "未列入的其他类别" = none := by decide
example : roleFor_99d9be40e227_5 true false false "组织" = none := by decide
example : roleFor_99d9be40e227_5 true true true "组织" = none := by decide

/- 《北京市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d6b19f14317fe
原文节选
第十九条（节选）　企业、事业单位
按并列称谓核对人员和机关范围
-/
def participants_b6dee3f2f244_19 : List String := ["企业", "事业单位"]
def inClass_b6dee3f2f244_19 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_b6dee3f2f244_19)
def roleFor_b6dee3f2f244_19 (p q e : Bool) (cat : String) : Option String :=
  if inClass_b6dee3f2f244_19 p q e cat then some "原文并列范围" else none
theorem rule_b6dee3f2f244_19 (p q e : Bool) (cat : String) :
    roleFor_b6dee3f2f244_19 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_b6dee3f2f244_19 := by
  simp [roleFor_b6dee3f2f244_19, inClass_b6dee3f2f244_19, and_assoc]
example : roleFor_b6dee3f2f244_19 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_b6dee3f2f244_19 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_b6dee3f2f244_19 true true false "未列入的其他类别" = none := by decide
example : roleFor_b6dee3f2f244_19 true false false "企业" = none := by decide
example : roleFor_b6dee3f2f244_19 true true true "企业" = none := by decide

/- 《北京市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811108e517d
原文节选
第八条（节选）　企业、事业单位
按并列称谓核对人员和机关范围
-/
def participants_c747a087ce4a_8 : List String := ["企业", "事业单位"]
def inClass_c747a087ce4a_8 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_c747a087ce4a_8)
def roleFor_c747a087ce4a_8 (p q e : Bool) (cat : String) : Option String :=
  if inClass_c747a087ce4a_8 p q e cat then some "原文并列范围" else none
theorem rule_c747a087ce4a_8 (p q e : Bool) (cat : String) :
    roleFor_c747a087ce4a_8 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_c747a087ce4a_8 := by
  simp [roleFor_c747a087ce4a_8, inClass_c747a087ce4a_8, and_assoc]
example : roleFor_c747a087ce4a_8 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_c747a087ce4a_8 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_c747a087ce4a_8 true true false "未列入的其他类别" = none := by decide
example : roleFor_c747a087ce4a_8 true false false "企业" = none := by decide
example : roleFor_c747a087ce4a_8 true true true "企业" = none := by decide

/- 《北京市烟花爆竹安全管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892e3454983
原文节选
第四条（节选）　居民委员会、村民委员会
按并列称谓核对人员和机关范围
-/
def participants_5f1c931419f0_4 : List String := ["村民委员会", "居民委员会"]
def inClass_5f1c931419f0_4 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_5f1c931419f0_4)
def roleFor_5f1c931419f0_4 (p q e : Bool) (cat : String) : Option String :=
  if inClass_5f1c931419f0_4 p q e cat then some "原文并列范围" else none
theorem rule_5f1c931419f0_4 (p q e : Bool) (cat : String) :
    roleFor_5f1c931419f0_4 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_5f1c931419f0_4 := by
  simp [roleFor_5f1c931419f0_4, inClass_5f1c931419f0_4, and_assoc]
example : roleFor_5f1c931419f0_4 true true false "村民委员会" = some "原文并列范围" := by decide
example : roleFor_5f1c931419f0_4 true true false "居民委员会" = some "原文并列范围" := by decide
example : roleFor_5f1c931419f0_4 true true false "未列入的其他类别" = none := by decide
example : roleFor_5f1c931419f0_4 true false false "村民委员会" = none := by decide
example : roleFor_5f1c931419f0_4 true true true "村民委员会" = none := by decide

/- 《北京市烟花爆竹安全管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892e3454983
原文节选
第五条（节选）　市、区人民政府
按并列称谓核对人员和机关范围
-/
def participants_5f1c931419f0_5 : List String := ["市人民政府", "区人民政府"]
def inClass_5f1c931419f0_5 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_5f1c931419f0_5)
def roleFor_5f1c931419f0_5 (p q e : Bool) (cat : String) : Option String :=
  if inClass_5f1c931419f0_5 p q e cat then some "原文并列范围" else none
theorem rule_5f1c931419f0_5 (p q e : Bool) (cat : String) :
    roleFor_5f1c931419f0_5 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_5f1c931419f0_5 := by
  simp [roleFor_5f1c931419f0_5, inClass_5f1c931419f0_5, and_assoc]
example : roleFor_5f1c931419f0_5 true true false "市人民政府" = some "原文并列范围" := by decide
example : roleFor_5f1c931419f0_5 true true false "区人民政府" = some "原文并列范围" := by decide
example : roleFor_5f1c931419f0_5 true true false "未列入的其他类别" = none := by decide
example : roleFor_5f1c931419f0_5 true false false "市人民政府" = none := by decide
example : roleFor_5f1c931419f0_5 true true true "市人民政府" = none := by decide

/- 《北京市烟花爆竹安全管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892e3454983
原文节选
第十三条（节选）　市、区人民政府
按并列称谓核对人员和机关范围
-/
def participants_5f1c931419f0_13 : List String := ["市人民政府", "区人民政府"]
def inClass_5f1c931419f0_13 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_5f1c931419f0_13)
def roleFor_5f1c931419f0_13 (p q e : Bool) (cat : String) : Option String :=
  if inClass_5f1c931419f0_13 p q e cat then some "原文并列范围" else none
theorem rule_5f1c931419f0_13 (p q e : Bool) (cat : String) :
    roleFor_5f1c931419f0_13 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_5f1c931419f0_13 := by
  simp [roleFor_5f1c931419f0_13, inClass_5f1c931419f0_13, and_assoc]
example : roleFor_5f1c931419f0_13 true true false "市人民政府" = some "原文并列范围" := by decide
example : roleFor_5f1c931419f0_13 true true false "区人民政府" = some "原文并列范围" := by decide
example : roleFor_5f1c931419f0_13 true true false "未列入的其他类别" = none := by decide
example : roleFor_5f1c931419f0_13 true false false "市人民政府" = none := by decide
example : roleFor_5f1c931419f0_13 true true true "市人民政府" = none := by decide

/- 《北京市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbbd1aa8b1a74
原文节选
第十五条（节选）　居民委员会、村民委员会
按并列称谓核对人员和机关范围
-/
def participants_04091771d681_15 : List String := ["村民委员会", "居民委员会"]
def inClass_04091771d681_15 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_04091771d681_15)
def roleFor_04091771d681_15 (p q e : Bool) (cat : String) : Option String :=
  if inClass_04091771d681_15 p q e cat then some "原文并列范围" else none
theorem rule_04091771d681_15 (p q e : Bool) (cat : String) :
    roleFor_04091771d681_15 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_04091771d681_15 := by
  simp [roleFor_04091771d681_15, inClass_04091771d681_15, and_assoc]
example : roleFor_04091771d681_15 true true false "村民委员会" = some "原文并列范围" := by decide
example : roleFor_04091771d681_15 true true false "居民委员会" = some "原文并列范围" := by decide
example : roleFor_04091771d681_15 true true false "未列入的其他类别" = none := by decide
example : roleFor_04091771d681_15 true false false "村民委员会" = none := by decide
example : roleFor_04091771d681_15 true true true "村民委员会" = none := by decide

/- 《北京市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbbd1aa8b1a74
原文节选
第三十六条（节选）　乡镇人民政府
按并列称谓核对人员和机关范围
-/
def participants_04091771d681_36 : List String := ["乡人民政府", "镇人民政府"]
def inClass_04091771d681_36 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_04091771d681_36)
def roleFor_04091771d681_36 (p q e : Bool) (cat : String) : Option String :=
  if inClass_04091771d681_36 p q e cat then some "原文并列范围" else none
theorem rule_04091771d681_36 (p q e : Bool) (cat : String) :
    roleFor_04091771d681_36 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_04091771d681_36 := by
  simp [roleFor_04091771d681_36, inClass_04091771d681_36, and_assoc]
example : roleFor_04091771d681_36 true true false "乡人民政府" = some "原文并列范围" := by decide
example : roleFor_04091771d681_36 true true false "镇人民政府" = some "原文并列范围" := by decide
example : roleFor_04091771d681_36 true true false "未列入的其他类别" = none := by decide
example : roleFor_04091771d681_36 true false false "乡人民政府" = none := by decide
example : roleFor_04091771d681_36 true true true "乡人民政府" = none := by decide

/- 《北京市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbbd1aa8b1a74
原文节选
第四十二条（节选）　居民委员会、村民委员会
按并列称谓核对人员和机关范围
-/
def participants_04091771d681_42 : List String := ["村民委员会", "居民委员会"]
def inClass_04091771d681_42 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_04091771d681_42)
def roleFor_04091771d681_42 (p q e : Bool) (cat : String) : Option String :=
  if inClass_04091771d681_42 p q e cat then some "原文并列范围" else none
theorem rule_04091771d681_42 (p q e : Bool) (cat : String) :
    roleFor_04091771d681_42 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_04091771d681_42 := by
  simp [roleFor_04091771d681_42, inClass_04091771d681_42, and_assoc]
example : roleFor_04091771d681_42 true true false "村民委员会" = some "原文并列范围" := by decide
example : roleFor_04091771d681_42 true true false "居民委员会" = some "原文并列范围" := by decide
example : roleFor_04091771d681_42 true true false "未列入的其他类别" = none := by decide
example : roleFor_04091771d681_42 true false false "村民委员会" = none := by decide
example : roleFor_04091771d681_42 true true true "村民委员会" = none := by decide

/- 《北京市禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3ea4191707b6
原文节选
第十六条（节选）　居民委员会、村民委员会
按并列称谓核对人员和机关范围
-/
def participants_ea0d759128f0_16 : List String := ["村民委员会", "居民委员会"]
def inClass_ea0d759128f0_16 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_ea0d759128f0_16)
def roleFor_ea0d759128f0_16 (p q e : Bool) (cat : String) : Option String :=
  if inClass_ea0d759128f0_16 p q e cat then some "原文并列范围" else none
theorem rule_ea0d759128f0_16 (p q e : Bool) (cat : String) :
    roleFor_ea0d759128f0_16 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_ea0d759128f0_16 := by
  simp [roleFor_ea0d759128f0_16, inClass_ea0d759128f0_16, and_assoc]
example : roleFor_ea0d759128f0_16 true true false "村民委员会" = some "原文并列范围" := by decide
example : roleFor_ea0d759128f0_16 true true false "居民委员会" = some "原文并列范围" := by decide
example : roleFor_ea0d759128f0_16 true true false "未列入的其他类别" = none := by decide
example : roleFor_ea0d759128f0_16 true false false "村民委员会" = none := by decide
example : roleFor_ea0d759128f0_16 true true true "村民委员会" = none := by decide

/- 《北京市突发公共卫生事件应急条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178685f400b1830
原文节选
第三十一条（节选）　市、区人民政府
按并列称谓核对人员和机关范围
-/
def participants_d0d3c410d074_31 : List String := ["市人民政府", "区人民政府"]
def inClass_d0d3c410d074_31 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_d0d3c410d074_31)
def roleFor_d0d3c410d074_31 (p q e : Bool) (cat : String) : Option String :=
  if inClass_d0d3c410d074_31 p q e cat then some "原文并列范围" else none
theorem rule_d0d3c410d074_31 (p q e : Bool) (cat : String) :
    roleFor_d0d3c410d074_31 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_d0d3c410d074_31 := by
  simp [roleFor_d0d3c410d074_31, inClass_d0d3c410d074_31, and_assoc]
example : roleFor_d0d3c410d074_31 true true false "市人民政府" = some "原文并列范围" := by decide
example : roleFor_d0d3c410d074_31 true true false "区人民政府" = some "原文并列范围" := by decide
example : roleFor_d0d3c410d074_31 true true false "未列入的其他类别" = none := by decide
example : roleFor_d0d3c410d074_31 true false false "市人民政府" = none := by decide
example : roleFor_d0d3c410d074_31 true true true "市人民政府" = none := by decide

/- 《北京市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f8ce9aea01c8
原文节选
第十条（节选）　鼓励单位和个人
地方分句所列主体与事项类别
-/
def participants_07bdbb0617bb_10 : List String := ["单位", "个人"]
def inClass_07bdbb0617bb_10 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_07bdbb0617bb_10)
def roleFor_07bdbb0617bb_10 (p q e : Bool) (cat : String) : Option String :=
  if inClass_07bdbb0617bb_10 p q e cat then some "鼓励事项" else none
theorem rule_07bdbb0617bb_10 (p q e : Bool) (cat : String) :
    roleFor_07bdbb0617bb_10 p q e cat = some "鼓励事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_07bdbb0617bb_10 := by
  simp [roleFor_07bdbb0617bb_10, inClass_07bdbb0617bb_10, and_assoc]
example : roleFor_07bdbb0617bb_10 true true false "单位" = some "鼓励事项" := by decide
example : roleFor_07bdbb0617bb_10 true true false "个人" = some "鼓励事项" := by decide
example : roleFor_07bdbb0617bb_10 true true false "未列入的其他类别" = none := by decide
example : roleFor_07bdbb0617bb_10 true false false "单位" = none := by decide
example : roleFor_07bdbb0617bb_10 true true true "单位" = none := by decide

end LocalLaw.Supplement
