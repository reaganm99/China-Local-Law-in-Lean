import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《陕西省中小学保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842c6820240
原文节选
第三条（节选）　企业事业单位
按并列称谓核对人员和机关范围
-/
def participants_4ad3348aae31_3 : List String := ["企业", "事业单位"]
def inClass_4ad3348aae31_3 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_4ad3348aae31_3)
def roleFor_4ad3348aae31_3 (p q e : Bool) (cat : String) : Option String :=
  if inClass_4ad3348aae31_3 p q e cat then some "原文并列范围" else none
theorem rule_4ad3348aae31_3 (p q e : Bool) (cat : String) :
    roleFor_4ad3348aae31_3 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_4ad3348aae31_3 := by
  simp [roleFor_4ad3348aae31_3, inClass_4ad3348aae31_3, and_assoc]
example : roleFor_4ad3348aae31_3 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_4ad3348aae31_3 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_4ad3348aae31_3 true true false "未列入的其他类别" = none := by decide
example : roleFor_4ad3348aae31_3 true false false "企业" = none := by decide
example : roleFor_4ad3348aae31_3 true true true "企业" = none := by decide

/- 《陕西省地方病防治条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a5036874b5
原文节选
第二十二条（节选）　村民委员会、居民委员会
按并列称谓核对人员和机关范围
-/
def participants_b07df037f05a_22 : List String := ["村民委员会", "居民委员会"]
def inClass_b07df037f05a_22 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_b07df037f05a_22)
def roleFor_b07df037f05a_22 (p q e : Bool) (cat : String) : Option String :=
  if inClass_b07df037f05a_22 p q e cat then some "原文并列范围" else none
theorem rule_b07df037f05a_22 (p q e : Bool) (cat : String) :
    roleFor_b07df037f05a_22 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_b07df037f05a_22 := by
  simp [roleFor_b07df037f05a_22, inClass_b07df037f05a_22, and_assoc]
example : roleFor_b07df037f05a_22 true true false "村民委员会" = some "原文并列范围" := by decide
example : roleFor_b07df037f05a_22 true true false "居民委员会" = some "原文并列范围" := by decide
example : roleFor_b07df037f05a_22 true true false "未列入的其他类别" = none := by decide
example : roleFor_b07df037f05a_22 true false false "村民委员会" = none := by decide
example : roleFor_b07df037f05a_22 true true true "村民委员会" = none := by decide

/- 《陕西省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a2a619747bc
原文节选
第三条（节选）　乡（镇）人民政府、街道办事处
按并列称谓核对人员和机关范围
-/
def participants_ea4629deffd2_3 : List String := ["乡人民政府", "镇人民政府", "街道办事处"]
def inClass_ea4629deffd2_3 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_ea4629deffd2_3)
def roleFor_ea4629deffd2_3 (p q e : Bool) (cat : String) : Option String :=
  if inClass_ea4629deffd2_3 p q e cat then some "原文并列范围" else none
theorem rule_ea4629deffd2_3 (p q e : Bool) (cat : String) :
    roleFor_ea4629deffd2_3 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_ea4629deffd2_3 := by
  simp [roleFor_ea4629deffd2_3, inClass_ea4629deffd2_3, and_assoc]
example : roleFor_ea4629deffd2_3 true true false "乡人民政府" = some "原文并列范围" := by decide
example : roleFor_ea4629deffd2_3 true true false "街道办事处" = some "原文并列范围" := by decide
example : roleFor_ea4629deffd2_3 true true false "未列入的其他类别" = none := by decide
example : roleFor_ea4629deffd2_3 true false false "乡人民政府" = none := by decide
example : roleFor_ea4629deffd2_3 true true true "乡人民政府" = none := by decide

/- 《陕西省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a2a619747bc
原文节选
第八条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_ea4629deffd2_8 : List String := ["单位", "个人"]
def inClass_ea4629deffd2_8 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_ea4629deffd2_8)
def roleFor_ea4629deffd2_8 (p q e : Bool) (cat : String) : Option String :=
  if inClass_ea4629deffd2_8 p q e cat then some "原文并列范围" else none
theorem rule_ea4629deffd2_8 (p q e : Bool) (cat : String) :
    roleFor_ea4629deffd2_8 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_ea4629deffd2_8 := by
  simp [roleFor_ea4629deffd2_8, inClass_ea4629deffd2_8, and_assoc]
example : roleFor_ea4629deffd2_8 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_ea4629deffd2_8 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_ea4629deffd2_8 true true false "未列入的其他类别" = none := by decide
example : roleFor_ea4629deffd2_8 true false false "单位" = none := by decide
example : roleFor_ea4629deffd2_8 true true true "单位" = none := by decide

/- 《陕西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a105a8842346
原文节选
第六十四条（节选）　人民法院或者人民检察院
按并列称谓核对人员和机关范围
-/
def participants_221747cf4789_64 : List String := ["人民法院", "人民检察院"]
def inClass_221747cf4789_64 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_221747cf4789_64)
def roleFor_221747cf4789_64 (p q e : Bool) (cat : String) : Option String :=
  if inClass_221747cf4789_64 p q e cat then some "原文并列范围" else none
theorem rule_221747cf4789_64 (p q e : Bool) (cat : String) :
    roleFor_221747cf4789_64 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_221747cf4789_64 := by
  simp [roleFor_221747cf4789_64, inClass_221747cf4789_64, and_assoc]
example : roleFor_221747cf4789_64 true true false "人民法院" = some "原文并列范围" := by decide
example : roleFor_221747cf4789_64 true true false "人民检察院" = some "原文并列范围" := by decide
example : roleFor_221747cf4789_64 true true false "未列入的其他类别" = none := by decide
example : roleFor_221747cf4789_64 true false false "人民法院" = none := by decide
example : roleFor_221747cf4789_64 true true true "人民法院" = none := by decide

/- 《陕西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b0c6afd3ab6
原文节选
第三十五条（节选）　市、县（市、区）人民政府
按并列称谓核对人员和机关范围
-/
def participants_1882bff3fd14_35 : List String := ["市人民政府", "县人民政府", "县级市人民政府", "区人民政府"]
def inClass_1882bff3fd14_35 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_1882bff3fd14_35)
def roleFor_1882bff3fd14_35 (p q e : Bool) (cat : String) : Option String :=
  if inClass_1882bff3fd14_35 p q e cat then some "原文并列范围" else none
theorem rule_1882bff3fd14_35 (p q e : Bool) (cat : String) :
    roleFor_1882bff3fd14_35 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_1882bff3fd14_35 := by
  simp [roleFor_1882bff3fd14_35, inClass_1882bff3fd14_35, and_assoc]
example : roleFor_1882bff3fd14_35 true true false "市人民政府" = some "原文并列范围" := by decide
example : roleFor_1882bff3fd14_35 true true false "区人民政府" = some "原文并列范围" := by decide
example : roleFor_1882bff3fd14_35 true true false "未列入的其他类别" = none := by decide
example : roleFor_1882bff3fd14_35 true false false "市人民政府" = none := by decide
example : roleFor_1882bff3fd14_35 true true true "市人民政府" = none := by decide

/- 《陕西省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018eb676a65a487c
原文节选
第十八条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_94e5dbdee1f6_18 : List String := ["单位", "个人"]
def inClass_94e5dbdee1f6_18 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_94e5dbdee1f6_18)
def roleFor_94e5dbdee1f6_18 (p q e : Bool) (cat : String) : Option String :=
  if inClass_94e5dbdee1f6_18 p q e cat then some "原文并列范围" else none
theorem rule_94e5dbdee1f6_18 (p q e : Bool) (cat : String) :
    roleFor_94e5dbdee1f6_18 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_94e5dbdee1f6_18 := by
  simp [roleFor_94e5dbdee1f6_18, inClass_94e5dbdee1f6_18, and_assoc]
example : roleFor_94e5dbdee1f6_18 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_94e5dbdee1f6_18 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_94e5dbdee1f6_18 true true false "未列入的其他类别" = none := by decide
example : roleFor_94e5dbdee1f6_18 true false false "单位" = none := by decide
example : roleFor_94e5dbdee1f6_18 true true true "单位" = none := by decide

/- 《陕西省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0e26d1
原文节选
第十条（节选）　单位或者个人不得
地方分句所列主体与事项类别
-/
def participants_f7d01ea47b07_10 : List String := ["单位", "个人"]
def inClass_f7d01ea47b07_10 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_f7d01ea47b07_10)
def roleFor_f7d01ea47b07_10 (p q e : Bool) (cat : String) : Option String :=
  if inClass_f7d01ea47b07_10 p q e cat then some "禁止事项" else none
theorem rule_f7d01ea47b07_10 (p q e : Bool) (cat : String) :
    roleFor_f7d01ea47b07_10 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_f7d01ea47b07_10 := by
  simp [roleFor_f7d01ea47b07_10, inClass_f7d01ea47b07_10, and_assoc]
example : roleFor_f7d01ea47b07_10 true true false "单位" = some "禁止事项" := by decide
example : roleFor_f7d01ea47b07_10 true true false "个人" = some "禁止事项" := by decide
example : roleFor_f7d01ea47b07_10 true true false "未列入的其他类别" = none := by decide
example : roleFor_f7d01ea47b07_10 true false false "单位" = none := by decide
example : roleFor_f7d01ea47b07_10 true true true "单位" = none := by decide

/- 《陕西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a4e7db6
原文节选
第四十一条（节选）　乡镇人民政府
按并列称谓核对人员和机关范围
-/
def participants_9aa1d2537adf_41 : List String := ["乡人民政府", "镇人民政府"]
def inClass_9aa1d2537adf_41 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_9aa1d2537adf_41)
def roleFor_9aa1d2537adf_41 (p q e : Bool) (cat : String) : Option String :=
  if inClass_9aa1d2537adf_41 p q e cat then some "原文并列范围" else none
theorem rule_9aa1d2537adf_41 (p q e : Bool) (cat : String) :
    roleFor_9aa1d2537adf_41 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_9aa1d2537adf_41 := by
  simp [roleFor_9aa1d2537adf_41, inClass_9aa1d2537adf_41, and_assoc]
example : roleFor_9aa1d2537adf_41 true true false "乡人民政府" = some "原文并列范围" := by decide
example : roleFor_9aa1d2537adf_41 true true false "镇人民政府" = some "原文并列范围" := by decide
example : roleFor_9aa1d2537adf_41 true true false "未列入的其他类别" = none := by decide
example : roleFor_9aa1d2537adf_41 true false false "乡人民政府" = none := by decide
example : roleFor_9aa1d2537adf_41 true true true "乡人民政府" = none := by decide

/- 《陕西省林业有害生物防治检疫条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768a635e2f1b42
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处
按并列称谓核对人员和机关范围
-/
def participants_c71534bd0c83_4 : List String := ["乡人民政府", "镇人民政府", "街道办事处"]
def inClass_c71534bd0c83_4 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_c71534bd0c83_4)
def roleFor_c71534bd0c83_4 (p q e : Bool) (cat : String) : Option String :=
  if inClass_c71534bd0c83_4 p q e cat then some "原文并列范围" else none
theorem rule_c71534bd0c83_4 (p q e : Bool) (cat : String) :
    roleFor_c71534bd0c83_4 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_c71534bd0c83_4 := by
  simp [roleFor_c71534bd0c83_4, inClass_c71534bd0c83_4, and_assoc]
example : roleFor_c71534bd0c83_4 true true false "乡人民政府" = some "原文并列范围" := by decide
example : roleFor_c71534bd0c83_4 true true false "街道办事处" = some "原文并列范围" := by decide
example : roleFor_c71534bd0c83_4 true true false "未列入的其他类别" = none := by decide
example : roleFor_c71534bd0c83_4 true false false "乡人民政府" = none := by decide
example : roleFor_c71534bd0c83_4 true true true "乡人民政府" = none := by decide

/- 《陕西省林业有害生物防治检疫条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768a635e2f1b42
原文节选
第九条（节选）　单位和个人，给予表彰
地方分句所列主体与事项类别
-/
def participants_c71534bd0c83_9 : List String := ["单位", "个人"]
def inClass_c71534bd0c83_9 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_c71534bd0c83_9)
def roleFor_c71534bd0c83_9 (p q e : Bool) (cat : String) : Option String :=
  if inClass_c71534bd0c83_9 p q e cat then some "表彰对象" else none
theorem rule_c71534bd0c83_9 (p q e : Bool) (cat : String) :
    roleFor_c71534bd0c83_9 p q e cat = some "表彰对象" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_c71534bd0c83_9 := by
  simp [roleFor_c71534bd0c83_9, inClass_c71534bd0c83_9, and_assoc]
example : roleFor_c71534bd0c83_9 true true false "单位" = some "表彰对象" := by decide
example : roleFor_c71534bd0c83_9 true true false "个人" = some "表彰对象" := by decide
example : roleFor_c71534bd0c83_9 true true false "未列入的其他类别" = none := by decide
example : roleFor_c71534bd0c83_9 true false false "单位" = none := by decide
example : roleFor_c71534bd0c83_9 true true true "单位" = none := by decide

/- 《陕西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9905390c99
原文节选
第六条（节选）　单位和个人都有权
地方分句所列主体与事项类别
-/
def participants_a983eb2c3aed_6 : List String := ["单位", "个人"]
def inClass_a983eb2c3aed_6 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_a983eb2c3aed_6)
def roleFor_a983eb2c3aed_6 (p q e : Bool) (cat : String) : Option String :=
  if inClass_a983eb2c3aed_6 p q e cat then some "权利事项" else none
theorem rule_a983eb2c3aed_6 (p q e : Bool) (cat : String) :
    roleFor_a983eb2c3aed_6 p q e cat = some "权利事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_a983eb2c3aed_6 := by
  simp [roleFor_a983eb2c3aed_6, inClass_a983eb2c3aed_6, and_assoc]
example : roleFor_a983eb2c3aed_6 true true false "单位" = some "权利事项" := by decide
example : roleFor_a983eb2c3aed_6 true true false "个人" = some "权利事项" := by decide
example : roleFor_a983eb2c3aed_6 true true false "未列入的其他类别" = none := by decide
example : roleFor_a983eb2c3aed_6 true false false "单位" = none := by decide
example : roleFor_a983eb2c3aed_6 true true true "单位" = none := by decide

/- 《陕西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9905390c99
原文节选
第十三条（节选）　乡镇人民政府、街道办事处承担
地方分句所列主体与事项类别
-/
def participants_a983eb2c3aed_13 : List String := ["乡人民政府", "镇人民政府", "街道办事处"]
def inClass_a983eb2c3aed_13 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_a983eb2c3aed_13)
def roleFor_a983eb2c3aed_13 (p q e : Bool) (cat : String) : Option String :=
  if inClass_a983eb2c3aed_13 p q e cat then some "承担事项" else none
theorem rule_a983eb2c3aed_13 (p q e : Bool) (cat : String) :
    roleFor_a983eb2c3aed_13 p q e cat = some "承担事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_a983eb2c3aed_13 := by
  simp [roleFor_a983eb2c3aed_13, inClass_a983eb2c3aed_13, and_assoc]
example : roleFor_a983eb2c3aed_13 true true false "乡人民政府" = some "承担事项" := by decide
example : roleFor_a983eb2c3aed_13 true true false "街道办事处" = some "承担事项" := by decide
example : roleFor_a983eb2c3aed_13 true true false "未列入的其他类别" = none := by decide
example : roleFor_a983eb2c3aed_13 true false false "乡人民政府" = none := by decide
example : roleFor_a983eb2c3aed_13 true true true "乡人民政府" = none := by decide

/- 《陕西省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba8cfdeb684d
原文节选
第八条（节选）　居民委员会、村民委员会
按并列称谓核对人员和机关范围
-/
def participants_ef23a25d815c_8 : List String := ["村民委员会", "居民委员会"]
def inClass_ef23a25d815c_8 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_ef23a25d815c_8)
def roleFor_ef23a25d815c_8 (p q e : Bool) (cat : String) : Option String :=
  if inClass_ef23a25d815c_8 p q e cat then some "原文并列范围" else none
theorem rule_ef23a25d815c_8 (p q e : Bool) (cat : String) :
    roleFor_ef23a25d815c_8 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_ef23a25d815c_8 := by
  simp [roleFor_ef23a25d815c_8, inClass_ef23a25d815c_8, and_assoc]
example : roleFor_ef23a25d815c_8 true true false "村民委员会" = some "原文并列范围" := by decide
example : roleFor_ef23a25d815c_8 true true false "居民委员会" = some "原文并列范围" := by decide
example : roleFor_ef23a25d815c_8 true true false "未列入的其他类别" = none := by decide
example : roleFor_ef23a25d815c_8 true false false "村民委员会" = none := by decide
example : roleFor_ef23a25d815c_8 true true true "村民委员会" = none := by decide

/- 《陕西省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017433fd38357ca1
原文节选
第五十一条（节选）　单位和个人不得
地方分句所列主体与事项类别
-/
def participants_cd25b39cb4e5_51 : List String := ["单位", "个人"]
def inClass_cd25b39cb4e5_51 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_cd25b39cb4e5_51)
def roleFor_cd25b39cb4e5_51 (p q e : Bool) (cat : String) : Option String :=
  if inClass_cd25b39cb4e5_51 p q e cat then some "禁止事项" else none
theorem rule_cd25b39cb4e5_51 (p q e : Bool) (cat : String) :
    roleFor_cd25b39cb4e5_51 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_cd25b39cb4e5_51 := by
  simp [roleFor_cd25b39cb4e5_51, inClass_cd25b39cb4e5_51, and_assoc]
example : roleFor_cd25b39cb4e5_51 true true false "单位" = some "禁止事项" := by decide
example : roleFor_cd25b39cb4e5_51 true true false "个人" = some "禁止事项" := by decide
example : roleFor_cd25b39cb4e5_51 true true false "未列入的其他类别" = none := by decide
example : roleFor_cd25b39cb4e5_51 true false false "单位" = none := by decide
example : roleFor_cd25b39cb4e5_51 true true true "单位" = none := by decide

/- 《陕西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348e27aa7f34
原文节选
第八条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_1dd78c77459d_8 : List String := ["单位", "个人"]
def inClass_1dd78c77459d_8 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_1dd78c77459d_8)
def roleFor_1dd78c77459d_8 (p q e : Bool) (cat : String) : Option String :=
  if inClass_1dd78c77459d_8 p q e cat then some "原文并列范围" else none
theorem rule_1dd78c77459d_8 (p q e : Bool) (cat : String) :
    roleFor_1dd78c77459d_8 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_1dd78c77459d_8 := by
  simp [roleFor_1dd78c77459d_8, inClass_1dd78c77459d_8, and_assoc]
example : roleFor_1dd78c77459d_8 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_1dd78c77459d_8 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_1dd78c77459d_8 true true false "未列入的其他类别" = none := by decide
example : roleFor_1dd78c77459d_8 true false false "单位" = none := by decide
example : roleFor_1dd78c77459d_8 true true true "单位" = none := by decide

/- 《陕西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b7d90281034
原文节选
第十条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_0e4ea36d8450_10 : List String := ["单位", "个人"]
def inClass_0e4ea36d8450_10 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_0e4ea36d8450_10)
def roleFor_0e4ea36d8450_10 (p q e : Bool) (cat : String) : Option String :=
  if inClass_0e4ea36d8450_10 p q e cat then some "原文并列范围" else none
theorem rule_0e4ea36d8450_10 (p q e : Bool) (cat : String) :
    roleFor_0e4ea36d8450_10 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_0e4ea36d8450_10 := by
  simp [roleFor_0e4ea36d8450_10, inClass_0e4ea36d8450_10, and_assoc]
example : roleFor_0e4ea36d8450_10 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_0e4ea36d8450_10 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_0e4ea36d8450_10 true true false "未列入的其他类别" = none := by decide
example : roleFor_0e4ea36d8450_10 true false false "单位" = none := by decide
example : roleFor_0e4ea36d8450_10 true true true "单位" = none := by decide

end LocalLaw.Supplement
