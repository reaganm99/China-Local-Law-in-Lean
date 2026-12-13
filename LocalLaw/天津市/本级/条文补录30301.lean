import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《天津市人民代表大会常务委员会和区人民代表大会常务委员会听取和审议专项工作报告办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7e65095118c
原文节选
第十九条（节选）　人民法院或者人民检察院
按并列称谓核对人员和机关范围
-/
def participants_cbb8d993db2b_19 : List String := ["人民法院", "人民检察院"]
def inClass_cbb8d993db2b_19 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_cbb8d993db2b_19)
def roleFor_cbb8d993db2b_19 (p q e : Bool) (cat : String) : Option String :=
  if inClass_cbb8d993db2b_19 p q e cat then some "原文并列范围" else none
theorem rule_cbb8d993db2b_19 (p q e : Bool) (cat : String) :
    roleFor_cbb8d993db2b_19 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_cbb8d993db2b_19 := by
  simp [roleFor_cbb8d993db2b_19, inClass_cbb8d993db2b_19, and_assoc]
example : roleFor_cbb8d993db2b_19 true true false "人民法院" = some "原文并列范围" := by decide
example : roleFor_cbb8d993db2b_19 true true false "人民检察院" = some "原文并列范围" := by decide
example : roleFor_cbb8d993db2b_19 true true false "未列入的其他类别" = none := by decide
example : roleFor_cbb8d993db2b_19 true false false "人民法院" = none := by decide
example : roleFor_cbb8d993db2b_19 true true true "人民法院" = none := by decide

/- 《天津市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0b61343e289a
原文节选
第七十一条（节选）　常务委员会主任、副主任、秘书长、委员
按并列称谓核对人员和机关范围
-/
def participants_afc2181346ad_71 : List String := ["常务委员会主任", "常务委员会副主任", "常务委员会秘书长", "常务委员会委员"]
def inClass_afc2181346ad_71 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_afc2181346ad_71)
def roleFor_afc2181346ad_71 (p q e : Bool) (cat : String) : Option String :=
  if inClass_afc2181346ad_71 p q e cat then some "原文并列范围" else none
theorem rule_afc2181346ad_71 (p q e : Bool) (cat : String) :
    roleFor_afc2181346ad_71 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_afc2181346ad_71 := by
  simp [roleFor_afc2181346ad_71, inClass_afc2181346ad_71, and_assoc]
example : roleFor_afc2181346ad_71 true true false "常务委员会主任" = some "原文并列范围" := by decide
example : roleFor_afc2181346ad_71 true true false "常务委员会委员" = some "原文并列范围" := by decide
example : roleFor_afc2181346ad_71 true true false "未列入的其他类别" = none := by decide
example : roleFor_afc2181346ad_71 true false false "常务委员会主任" = none := by decide
example : roleFor_afc2181346ad_71 true true true "常务委员会主任" = none := by decide

/- 《天津市促进大数据发展应用条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ee680a6e49d3
原文节选
第二十一条（节选）　公民、法人和其他组织
按并列称谓核对人员和机关范围
-/
def participants_2523c83fab3b_21 : List String := ["公民", "法人", "其他组织"]
def inClass_2523c83fab3b_21 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_2523c83fab3b_21)
def roleFor_2523c83fab3b_21 (p q e : Bool) (cat : String) : Option String :=
  if inClass_2523c83fab3b_21 p q e cat then some "原文并列范围" else none
theorem rule_2523c83fab3b_21 (p q e : Bool) (cat : String) :
    roleFor_2523c83fab3b_21 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_2523c83fab3b_21 := by
  simp [roleFor_2523c83fab3b_21, inClass_2523c83fab3b_21, and_assoc]
example : roleFor_2523c83fab3b_21 true true false "公民" = some "原文并列范围" := by decide
example : roleFor_2523c83fab3b_21 true true false "其他组织" = some "原文并列范围" := by decide
example : roleFor_2523c83fab3b_21 true true false "未列入的其他类别" = none := by decide
example : roleFor_2523c83fab3b_21 true false false "公民" = none := by decide
example : roleFor_2523c83fab3b_21 true true true "公民" = none := by decide

/- 《天津市促进精神文明建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5e79fa63291
原文节选
第八条（节选）　企业事业单位
按并列称谓核对人员和机关范围
-/
def participants_11b3d906f18f_8 : List String := ["企业", "事业单位"]
def inClass_11b3d906f18f_8 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_11b3d906f18f_8)
def roleFor_11b3d906f18f_8 (p q e : Bool) (cat : String) : Option String :=
  if inClass_11b3d906f18f_8 p q e cat then some "原文并列范围" else none
theorem rule_11b3d906f18f_8 (p q e : Bool) (cat : String) :
    roleFor_11b3d906f18f_8 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_11b3d906f18f_8 := by
  simp [roleFor_11b3d906f18f_8, inClass_11b3d906f18f_8, and_assoc]
example : roleFor_11b3d906f18f_8 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_11b3d906f18f_8 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_11b3d906f18f_8 true true false "未列入的其他类别" = none := by decide
example : roleFor_11b3d906f18f_8 true false false "企业" = none := by decide
example : roleFor_11b3d906f18f_8 true true true "企业" = none := by decide

/- 《天津市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d003f30fd1
原文节选
第十二条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_47538edad17c_12 : List String := ["单位", "个人"]
def inClass_47538edad17c_12 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_47538edad17c_12)
def roleFor_47538edad17c_12 (p q e : Bool) (cat : String) : Option String :=
  if inClass_47538edad17c_12 p q e cat then some "原文并列范围" else none
theorem rule_47538edad17c_12 (p q e : Bool) (cat : String) :
    roleFor_47538edad17c_12 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_47538edad17c_12 := by
  simp [roleFor_47538edad17c_12, inClass_47538edad17c_12, and_assoc]
example : roleFor_47538edad17c_12 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_47538edad17c_12 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_47538edad17c_12 true true false "未列入的其他类别" = none := by decide
example : roleFor_47538edad17c_12 true false false "单位" = none := by decide
example : roleFor_47538edad17c_12 true true true "单位" = none := by decide

/- 《天津市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93ff5019ae84adbe23ab5
原文节选
第七条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_b8083ba54a43_7 : List String := ["单位", "个人"]
def inClass_b8083ba54a43_7 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_b8083ba54a43_7)
def roleFor_b8083ba54a43_7 (p q e : Bool) (cat : String) : Option String :=
  if inClass_b8083ba54a43_7 p q e cat then some "原文并列范围" else none
theorem rule_b8083ba54a43_7 (p q e : Bool) (cat : String) :
    roleFor_b8083ba54a43_7 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_b8083ba54a43_7 := by
  simp [roleFor_b8083ba54a43_7, inClass_b8083ba54a43_7, and_assoc]
example : roleFor_b8083ba54a43_7 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_b8083ba54a43_7 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_b8083ba54a43_7 true true false "未列入的其他类别" = none := by decide
example : roleFor_b8083ba54a43_7 true false false "单位" = none := by decide
example : roleFor_b8083ba54a43_7 true true true "单位" = none := by decide

/- 《天津市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e874243ee4e44
原文节选
第四十五条（节选）　人民法院、人民检察院
按并列称谓核对人员和机关范围
-/
def participants_28bde0b0a6f8_45 : List String := ["人民法院", "人民检察院"]
def inClass_28bde0b0a6f8_45 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_28bde0b0a6f8_45)
def roleFor_28bde0b0a6f8_45 (p q e : Bool) (cat : String) : Option String :=
  if inClass_28bde0b0a6f8_45 p q e cat then some "原文并列范围" else none
theorem rule_28bde0b0a6f8_45 (p q e : Bool) (cat : String) :
    roleFor_28bde0b0a6f8_45 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_28bde0b0a6f8_45 := by
  simp [roleFor_28bde0b0a6f8_45, inClass_28bde0b0a6f8_45, and_assoc]
example : roleFor_28bde0b0a6f8_45 true true false "人民法院" = some "原文并列范围" := by decide
example : roleFor_28bde0b0a6f8_45 true true false "人民检察院" = some "原文并列范围" := by decide
example : roleFor_28bde0b0a6f8_45 true true false "未列入的其他类别" = none := by decide
example : roleFor_28bde0b0a6f8_45 true false false "人民法院" = none := by decide
example : roleFor_28bde0b0a6f8_45 true true true "人民法院" = none := by decide

/- 《天津市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d4a1820628
原文节选
第十六条（节选）　机关、团体、企业事业单位
按并列称谓核对人员和机关范围
-/
def participants_a01d2347a516_16 : List String := ["机关", "团体", "企业", "事业单位"]
def inClass_a01d2347a516_16 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_a01d2347a516_16)
def roleFor_a01d2347a516_16 (p q e : Bool) (cat : String) : Option String :=
  if inClass_a01d2347a516_16 p q e cat then some "原文并列范围" else none
theorem rule_a01d2347a516_16 (p q e : Bool) (cat : String) :
    roleFor_a01d2347a516_16 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_a01d2347a516_16 := by
  simp [roleFor_a01d2347a516_16, inClass_a01d2347a516_16, and_assoc]
example : roleFor_a01d2347a516_16 true true false "机关" = some "原文并列范围" := by decide
example : roleFor_a01d2347a516_16 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_a01d2347a516_16 true true false "未列入的其他类别" = none := by decide
example : roleFor_a01d2347a516_16 true false false "机关" = none := by decide
example : roleFor_a01d2347a516_16 true true true "机关" = none := by decide

/- 《天津市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d4a1820628
原文节选
第五十二条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_a01d2347a516_52 : List String := ["单位", "个人"]
def inClass_a01d2347a516_52 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_a01d2347a516_52)
def roleFor_a01d2347a516_52 (p q e : Bool) (cat : String) : Option String :=
  if inClass_a01d2347a516_52 p q e cat then some "原文并列范围" else none
theorem rule_a01d2347a516_52 (p q e : Bool) (cat : String) :
    roleFor_a01d2347a516_52 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_a01d2347a516_52 := by
  simp [roleFor_a01d2347a516_52, inClass_a01d2347a516_52, and_assoc]
example : roleFor_a01d2347a516_52 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_a01d2347a516_52 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_a01d2347a516_52 true true false "未列入的其他类别" = none := by decide
example : roleFor_a01d2347a516_52 true false false "单位" = none := by decide
example : roleFor_a01d2347a516_52 true true true "单位" = none := by decide

/- 《天津市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c98bdc0a6a
原文节选
第十六条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_42d4e63e4bc2_16 : List String := ["单位", "个人"]
def inClass_42d4e63e4bc2_16 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_42d4e63e4bc2_16)
def roleFor_42d4e63e4bc2_16 (p q e : Bool) (cat : String) : Option String :=
  if inClass_42d4e63e4bc2_16 p q e cat then some "原文并列范围" else none
theorem rule_42d4e63e4bc2_16 (p q e : Bool) (cat : String) :
    roleFor_42d4e63e4bc2_16 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_42d4e63e4bc2_16 := by
  simp [roleFor_42d4e63e4bc2_16, inClass_42d4e63e4bc2_16, and_assoc]
example : roleFor_42d4e63e4bc2_16 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_42d4e63e4bc2_16 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_42d4e63e4bc2_16 true true false "未列入的其他类别" = none := by decide
example : roleFor_42d4e63e4bc2_16 true false false "单位" = none := by decide
example : roleFor_42d4e63e4bc2_16 true true true "单位" = none := by decide

/- 《天津市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a156a6a14a3ce3
原文节选
第六十九条（节选）　市和区人民政府
按并列称谓核对人员和机关范围
-/
def participants_17aebc376d83_69 : List String := ["市人民政府", "区人民政府"]
def inClass_17aebc376d83_69 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_17aebc376d83_69)
def roleFor_17aebc376d83_69 (p q e : Bool) (cat : String) : Option String :=
  if inClass_17aebc376d83_69 p q e cat then some "原文并列范围" else none
theorem rule_17aebc376d83_69 (p q e : Bool) (cat : String) :
    roleFor_17aebc376d83_69 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_17aebc376d83_69 := by
  simp [roleFor_17aebc376d83_69, inClass_17aebc376d83_69, and_assoc]
example : roleFor_17aebc376d83_69 true true false "市人民政府" = some "原文并列范围" := by decide
example : roleFor_17aebc376d83_69 true true false "区人民政府" = some "原文并列范围" := by decide
example : roleFor_17aebc376d83_69 true true false "未列入的其他类别" = none := by decide
example : roleFor_17aebc376d83_69 true false false "市人民政府" = none := by decide
example : roleFor_17aebc376d83_69 true true true "市人民政府" = none := by decide

end LocalLaw.Supplement
