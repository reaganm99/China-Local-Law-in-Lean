import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《河南省军人地位和权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca50d80906a91
原文节选
第四条（节选）　企业事业单位
按并列称谓核对人员和机关范围
-/
def participants_8de74ae6bae2_4 : List String := ["企业", "事业单位"]
def inClass_8de74ae6bae2_4 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_8de74ae6bae2_4)
def roleFor_8de74ae6bae2_4 (p q e : Bool) (cat : String) : Option String :=
  if inClass_8de74ae6bae2_4 p q e cat then some "原文并列范围" else none
theorem rule_8de74ae6bae2_4 (p q e : Bool) (cat : String) :
    roleFor_8de74ae6bae2_4 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_8de74ae6bae2_4 := by
  simp [roleFor_8de74ae6bae2_4, inClass_8de74ae6bae2_4, and_assoc]
example : roleFor_8de74ae6bae2_4 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_8de74ae6bae2_4 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_8de74ae6bae2_4 true true false "未列入的其他类别" = none := by decide
example : roleFor_8de74ae6bae2_4 true false false "企业" = none := by decide
example : roleFor_8de74ae6bae2_4 true true true "企业" = none := by decide

/- 《河南省军人地位和权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca50d80906a91
原文节选
第七条（节选）　人民法院、人民检察院
按并列称谓核对人员和机关范围
-/
def participants_8de74ae6bae2_7 : List String := ["人民法院", "人民检察院"]
def inClass_8de74ae6bae2_7 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_8de74ae6bae2_7)
def roleFor_8de74ae6bae2_7 (p q e : Bool) (cat : String) : Option String :=
  if inClass_8de74ae6bae2_7 p q e cat then some "原文并列范围" else none
theorem rule_8de74ae6bae2_7 (p q e : Bool) (cat : String) :
    roleFor_8de74ae6bae2_7 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_8de74ae6bae2_7 := by
  simp [roleFor_8de74ae6bae2_7, inClass_8de74ae6bae2_7, and_assoc]
example : roleFor_8de74ae6bae2_7 true true false "人民法院" = some "原文并列范围" := by decide
example : roleFor_8de74ae6bae2_7 true true false "人民检察院" = some "原文并列范围" := by decide
example : roleFor_8de74ae6bae2_7 true true false "未列入的其他类别" = none := by decide
example : roleFor_8de74ae6bae2_7 true false false "人民法院" = none := by decide
example : roleFor_8de74ae6bae2_7 true true true "人民法院" = none := by decide

/- 《河南省军人地位和权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca50d80906a91
原文节选
第九条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_8de74ae6bae2_9 : List String := ["单位", "个人"]
def inClass_8de74ae6bae2_9 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_8de74ae6bae2_9)
def roleFor_8de74ae6bae2_9 (p q e : Bool) (cat : String) : Option String :=
  if inClass_8de74ae6bae2_9 p q e cat then some "原文并列范围" else none
theorem rule_8de74ae6bae2_9 (p q e : Bool) (cat : String) :
    roleFor_8de74ae6bae2_9 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_8de74ae6bae2_9 := by
  simp [roleFor_8de74ae6bae2_9, inClass_8de74ae6bae2_9, and_assoc]
example : roleFor_8de74ae6bae2_9 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_8de74ae6bae2_9 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_8de74ae6bae2_9 true true false "未列入的其他类别" = none := by decide
example : roleFor_8de74ae6bae2_9 true false false "单位" = none := by decide
example : roleFor_8de74ae6bae2_9 true true true "单位" = none := by decide

/- 《河南省医学科学院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919324c1be1af2
原文节选
第二十四条（节选）　市、县（市、区）人民政府
按并列称谓核对人员和机关范围
-/
def participants_724feb0f9d73_24 : List String := ["市人民政府", "县人民政府", "县级市人民政府", "区人民政府"]
def inClass_724feb0f9d73_24 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_724feb0f9d73_24)
def roleFor_724feb0f9d73_24 (p q e : Bool) (cat : String) : Option String :=
  if inClass_724feb0f9d73_24 p q e cat then some "原文并列范围" else none
theorem rule_724feb0f9d73_24 (p q e : Bool) (cat : String) :
    roleFor_724feb0f9d73_24 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_724feb0f9d73_24 := by
  simp [roleFor_724feb0f9d73_24, inClass_724feb0f9d73_24, and_assoc]
example : roleFor_724feb0f9d73_24 true true false "市人民政府" = some "原文并列范围" := by decide
example : roleFor_724feb0f9d73_24 true true false "区人民政府" = some "原文并列范围" := by decide
example : roleFor_724feb0f9d73_24 true true false "未列入的其他类别" = none := by decide
example : roleFor_724feb0f9d73_24 true false false "市人民政府" = none := by decide
example : roleFor_724feb0f9d73_24 true true true "市人民政府" = none := by decide

/- 《河南省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182ee735dcd00a5
原文节选
第六条（节选）　人民法院、人民检察院
按并列称谓核对人员和机关范围
-/
def participants_88c8522c2377_6 : List String := ["人民法院", "人民检察院"]
def inClass_88c8522c2377_6 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_88c8522c2377_6)
def roleFor_88c8522c2377_6 (p q e : Bool) (cat : String) : Option String :=
  if inClass_88c8522c2377_6 p q e cat then some "原文并列范围" else none
theorem rule_88c8522c2377_6 (p q e : Bool) (cat : String) :
    roleFor_88c8522c2377_6 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_88c8522c2377_6 := by
  simp [roleFor_88c8522c2377_6, inClass_88c8522c2377_6, and_assoc]
example : roleFor_88c8522c2377_6 true true false "人民法院" = some "原文并列范围" := by decide
example : roleFor_88c8522c2377_6 true true false "人民检察院" = some "原文并列范围" := by decide
example : roleFor_88c8522c2377_6 true true false "未列入的其他类别" = none := by decide
example : roleFor_88c8522c2377_6 true false false "人民法院" = none := by decide
example : roleFor_88c8522c2377_6 true true true "人民法院" = none := by decide

/- 《河南省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182ee735dcd00a5
原文节选
第九条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_88c8522c2377_9 : List String := ["单位", "个人"]
def inClass_88c8522c2377_9 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_88c8522c2377_9)
def roleFor_88c8522c2377_9 (p q e : Bool) (cat : String) : Option String :=
  if inClass_88c8522c2377_9 p q e cat then some "原文并列范围" else none
theorem rule_88c8522c2377_9 (p q e : Bool) (cat : String) :
    roleFor_88c8522c2377_9 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_88c8522c2377_9 := by
  simp [roleFor_88c8522c2377_9, inClass_88c8522c2377_9, and_assoc]
example : roleFor_88c8522c2377_9 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_88c8522c2377_9 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_88c8522c2377_9 true true false "未列入的其他类别" = none := by decide
example : roleFor_88c8522c2377_9 true false false "单位" = none := by decide
example : roleFor_88c8522c2377_9 true true true "单位" = none := by decide

/- 《河南省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182ee735dcd00a5
原文节选
第二十九条（节选）　人民法院、人民检察院
按并列称谓核对人员和机关范围
-/
def participants_88c8522c2377_29 : List String := ["人民法院", "人民检察院"]
def inClass_88c8522c2377_29 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_88c8522c2377_29)
def roleFor_88c8522c2377_29 (p q e : Bool) (cat : String) : Option String :=
  if inClass_88c8522c2377_29 p q e cat then some "原文并列范围" else none
theorem rule_88c8522c2377_29 (p q e : Bool) (cat : String) :
    roleFor_88c8522c2377_29 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_88c8522c2377_29 := by
  simp [roleFor_88c8522c2377_29, inClass_88c8522c2377_29, and_assoc]
example : roleFor_88c8522c2377_29 true true false "人民法院" = some "原文并列范围" := by decide
example : roleFor_88c8522c2377_29 true true false "人民检察院" = some "原文并列范围" := by decide
example : roleFor_88c8522c2377_29 true true false "未列入的其他类别" = none := by decide
example : roleFor_88c8522c2377_29 true false false "人民法院" = none := by decide
example : roleFor_88c8522c2377_29 true true true "人民法院" = none := by decide

/- 《河南省国家安全技术保卫条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018594c8793d3301
原文节选
第十六条（节选）　公民、法人或者其他组织不得
地方分句所列主体与事项类别
-/
def participants_5dacc0773899_16 : List String := ["公民", "法人", "其他组织"]
def inClass_5dacc0773899_16 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_5dacc0773899_16)
def roleFor_5dacc0773899_16 (p q e : Bool) (cat : String) : Option String :=
  if inClass_5dacc0773899_16 p q e cat then some "禁止事项" else none
theorem rule_5dacc0773899_16 (p q e : Bool) (cat : String) :
    roleFor_5dacc0773899_16 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_5dacc0773899_16 := by
  simp [roleFor_5dacc0773899_16, inClass_5dacc0773899_16, and_assoc]
example : roleFor_5dacc0773899_16 true true false "公民" = some "禁止事项" := by decide
example : roleFor_5dacc0773899_16 true true false "其他组织" = some "禁止事项" := by decide
example : roleFor_5dacc0773899_16 true true false "未列入的其他类别" = none := by decide
example : roleFor_5dacc0773899_16 true false false "公民" = none := by decide
example : roleFor_5dacc0773899_16 true true true "公民" = none := by decide

/- 《河南省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843d5c20351
原文节选
第十五条（节选）　单位和个人不得
地方分句所列主体与事项类别
-/
def participants_7cfaf9c5b680_15 : List String := ["单位", "个人"]
def inClass_7cfaf9c5b680_15 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_7cfaf9c5b680_15)
def roleFor_7cfaf9c5b680_15 (p q e : Bool) (cat : String) : Option String :=
  if inClass_7cfaf9c5b680_15 p q e cat then some "禁止事项" else none
theorem rule_7cfaf9c5b680_15 (p q e : Bool) (cat : String) :
    roleFor_7cfaf9c5b680_15 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_7cfaf9c5b680_15 := by
  simp [roleFor_7cfaf9c5b680_15, inClass_7cfaf9c5b680_15, and_assoc]
example : roleFor_7cfaf9c5b680_15 true true false "单位" = some "禁止事项" := by decide
example : roleFor_7cfaf9c5b680_15 true true false "个人" = some "禁止事项" := by decide
example : roleFor_7cfaf9c5b680_15 true true false "未列入的其他类别" = none := by decide
example : roleFor_7cfaf9c5b680_15 true false false "单位" = none := by decide
example : roleFor_7cfaf9c5b680_15 true true true "单位" = none := by decide

/- 《河南省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844efa30456
原文节选
第二十七条（节选）　企业事业单位
按并列称谓核对人员和机关范围
-/
def participants_4b1068a9293d_27 : List String := ["企业", "事业单位"]
def inClass_4b1068a9293d_27 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_4b1068a9293d_27)
def roleFor_4b1068a9293d_27 (p q e : Bool) (cat : String) : Option String :=
  if inClass_4b1068a9293d_27 p q e cat then some "原文并列范围" else none
theorem rule_4b1068a9293d_27 (p q e : Bool) (cat : String) :
    roleFor_4b1068a9293d_27 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_4b1068a9293d_27 := by
  simp [roleFor_4b1068a9293d_27, inClass_4b1068a9293d_27, and_assoc]
example : roleFor_4b1068a9293d_27 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_4b1068a9293d_27 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_4b1068a9293d_27 true true false "未列入的其他类别" = none := by decide
example : roleFor_4b1068a9293d_27 true false false "企业" = none := by decide
example : roleFor_4b1068a9293d_27 true true true "企业" = none := by decide

/- 《河南省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dd640a52ae
原文节选
第四条（节选）　单位和个人不得
地方分句所列主体与事项类别
-/
def participants_e22dfacb51db_4 : List String := ["单位", "个人"]
def inClass_e22dfacb51db_4 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_e22dfacb51db_4)
def roleFor_e22dfacb51db_4 (p q e : Bool) (cat : String) : Option String :=
  if inClass_e22dfacb51db_4 p q e cat then some "禁止事项" else none
theorem rule_e22dfacb51db_4 (p q e : Bool) (cat : String) :
    roleFor_e22dfacb51db_4 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_e22dfacb51db_4 := by
  simp [roleFor_e22dfacb51db_4, inClass_e22dfacb51db_4, and_assoc]
example : roleFor_e22dfacb51db_4 true true false "单位" = some "禁止事项" := by decide
example : roleFor_e22dfacb51db_4 true true false "个人" = some "禁止事项" := by decide
example : roleFor_e22dfacb51db_4 true true false "未列入的其他类别" = none := by decide
example : roleFor_e22dfacb51db_4 true false false "单位" = none := by decide
example : roleFor_e22dfacb51db_4 true true true "单位" = none := by decide

/- 《河南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cfc5d7c72
原文节选
第十条（节选）　单位和个人给予表彰
地方分句所列主体与事项类别
-/
def participants_69a281abd2c7_10 : List String := ["单位", "个人"]
def inClass_69a281abd2c7_10 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_69a281abd2c7_10)
def roleFor_69a281abd2c7_10 (p q e : Bool) (cat : String) : Option String :=
  if inClass_69a281abd2c7_10 p q e cat then some "表彰对象" else none
theorem rule_69a281abd2c7_10 (p q e : Bool) (cat : String) :
    roleFor_69a281abd2c7_10 p q e cat = some "表彰对象" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_69a281abd2c7_10 := by
  simp [roleFor_69a281abd2c7_10, inClass_69a281abd2c7_10, and_assoc]
example : roleFor_69a281abd2c7_10 true true false "单位" = some "表彰对象" := by decide
example : roleFor_69a281abd2c7_10 true true false "个人" = some "表彰对象" := by decide
example : roleFor_69a281abd2c7_10 true true false "未列入的其他类别" = none := by decide
example : roleFor_69a281abd2c7_10 true false false "单位" = none := by decide
example : roleFor_69a281abd2c7_10 true true true "单位" = none := by decide

/- 《河南省植物检疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ddaca31c73
原文节选
第四条（节选）　单位或者个人
按并列称谓核对人员和机关范围
-/
def participants_1dfc8830a085_4 : List String := ["单位", "个人"]
def inClass_1dfc8830a085_4 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_1dfc8830a085_4)
def roleFor_1dfc8830a085_4 (p q e : Bool) (cat : String) : Option String :=
  if inClass_1dfc8830a085_4 p q e cat then some "原文并列范围" else none
theorem rule_1dfc8830a085_4 (p q e : Bool) (cat : String) :
    roleFor_1dfc8830a085_4 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_1dfc8830a085_4 := by
  simp [roleFor_1dfc8830a085_4, inClass_1dfc8830a085_4, and_assoc]
example : roleFor_1dfc8830a085_4 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_1dfc8830a085_4 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_1dfc8830a085_4 true true false "未列入的其他类别" = none := by decide
example : roleFor_1dfc8830a085_4 true false false "单位" = none := by decide
example : roleFor_1dfc8830a085_4 true true true "单位" = none := by decide

/- 《河南省植物检疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ddaca31c73
原文节选
第六条（节选）　单位或个人，应当
地方分句所列主体与事项类别
-/
def participants_1dfc8830a085_6 : List String := ["单位", "个人"]
def inClass_1dfc8830a085_6 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_1dfc8830a085_6)
def roleFor_1dfc8830a085_6 (p q e : Bool) (cat : String) : Option String :=
  if inClass_1dfc8830a085_6 p q e cat then some "应办事项" else none
theorem rule_1dfc8830a085_6 (p q e : Bool) (cat : String) :
    roleFor_1dfc8830a085_6 p q e cat = some "应办事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_1dfc8830a085_6 := by
  simp [roleFor_1dfc8830a085_6, inClass_1dfc8830a085_6, and_assoc]
example : roleFor_1dfc8830a085_6 true true false "单位" = some "应办事项" := by decide
example : roleFor_1dfc8830a085_6 true true false "个人" = some "应办事项" := by decide
example : roleFor_1dfc8830a085_6 true true false "未列入的其他类别" = none := by decide
example : roleFor_1dfc8830a085_6 true false false "单位" = none := by decide
example : roleFor_1dfc8830a085_6 true true true "单位" = none := by decide

/- 《河南省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca70f41140fa2
原文节选
第六条（节选）　鼓励公民、法人和其他组织
地方分句所列主体与事项类别
-/
def participants_cfdbd5f9f651_6 : List String := ["公民", "法人", "其他组织"]
def inClass_cfdbd5f9f651_6 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_cfdbd5f9f651_6)
def roleFor_cfdbd5f9f651_6 (p q e : Bool) (cat : String) : Option String :=
  if inClass_cfdbd5f9f651_6 p q e cat then some "鼓励事项" else none
theorem rule_cfdbd5f9f651_6 (p q e : Bool) (cat : String) :
    roleFor_cfdbd5f9f651_6 p q e cat = some "鼓励事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_cfdbd5f9f651_6 := by
  simp [roleFor_cfdbd5f9f651_6, inClass_cfdbd5f9f651_6, and_assoc]
example : roleFor_cfdbd5f9f651_6 true true false "公民" = some "鼓励事项" := by decide
example : roleFor_cfdbd5f9f651_6 true true false "其他组织" = some "鼓励事项" := by decide
example : roleFor_cfdbd5f9f651_6 true true false "未列入的其他类别" = none := by decide
example : roleFor_cfdbd5f9f651_6 true false false "公民" = none := by decide
example : roleFor_cfdbd5f9f651_6 true true true "公民" = none := by decide

end LocalLaw.Supplement
