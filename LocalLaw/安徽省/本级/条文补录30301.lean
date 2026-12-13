import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《安徽省促进战略性新兴产业集聚发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b4dab6e48
原文节选
第六十一条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_7e7f5cd456b2_61 : List String := ["单位", "个人"]
def inClass_7e7f5cd456b2_61 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_7e7f5cd456b2_61)
def roleFor_7e7f5cd456b2_61 (p q e : Bool) (cat : String) : Option String :=
  if inClass_7e7f5cd456b2_61 p q e cat then some "原文并列范围" else none
theorem rule_7e7f5cd456b2_61 (p q e : Bool) (cat : String) :
    roleFor_7e7f5cd456b2_61 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_7e7f5cd456b2_61 := by
  simp [roleFor_7e7f5cd456b2_61, inClass_7e7f5cd456b2_61, and_assoc]
example : roleFor_7e7f5cd456b2_61 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_7e7f5cd456b2_61 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_7e7f5cd456b2_61 true true false "未列入的其他类别" = none := by decide
example : roleFor_7e7f5cd456b2_61 true false false "单位" = none := by decide
example : roleFor_7e7f5cd456b2_61 true true true "单位" = none := by decide

/- 《安徽省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174438b12f501e8
原文节选
第三十八条（节选）　公民、法人和其他组织，依法给予表彰
地方分句所列主体与事项类别
-/
def participants_295adec6670b_38 : List String := ["公民", "法人", "其他组织"]
def inClass_295adec6670b_38 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_295adec6670b_38)
def roleFor_295adec6670b_38 (p q e : Bool) (cat : String) : Option String :=
  if inClass_295adec6670b_38 p q e cat then some "表彰对象" else none
theorem rule_295adec6670b_38 (p q e : Bool) (cat : String) :
    roleFor_295adec6670b_38 p q e cat = some "表彰对象" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_295adec6670b_38 := by
  simp [roleFor_295adec6670b_38, inClass_295adec6670b_38, and_assoc]
example : roleFor_295adec6670b_38 true true false "公民" = some "表彰对象" := by decide
example : roleFor_295adec6670b_38 true true false "其他组织" = some "表彰对象" := by decide
example : roleFor_295adec6670b_38 true true false "未列入的其他类别" = none := by decide
example : roleFor_295adec6670b_38 true false false "公民" = none := by decide
example : roleFor_295adec6670b_38 true true true "公民" = none := by decide

/- 《安徽省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ececb3b0308ca
原文节选
第二十条（节选）　单位和个人，应当
地方分句所列主体与事项类别
-/
def participants_41386f0ad75b_20 : List String := ["单位", "个人"]
def inClass_41386f0ad75b_20 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_41386f0ad75b_20)
def roleFor_41386f0ad75b_20 (p q e : Bool) (cat : String) : Option String :=
  if inClass_41386f0ad75b_20 p q e cat then some "应办事项" else none
theorem rule_41386f0ad75b_20 (p q e : Bool) (cat : String) :
    roleFor_41386f0ad75b_20 p q e cat = some "应办事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_41386f0ad75b_20 := by
  simp [roleFor_41386f0ad75b_20, inClass_41386f0ad75b_20, and_assoc]
example : roleFor_41386f0ad75b_20 true true false "单位" = some "应办事项" := by decide
example : roleFor_41386f0ad75b_20 true true false "个人" = some "应办事项" := by decide
example : roleFor_41386f0ad75b_20 true true false "未列入的其他类别" = none := by decide
example : roleFor_41386f0ad75b_20 true false false "单位" = none := by decide
example : roleFor_41386f0ad75b_20 true true true "单位" = none := by decide

/- 《安徽省各级人民代表大会常务委员会监督司法工作的若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba05aa6db493d
原文节选
第二条（节选）　人民法院、人民检察院
按并列称谓核对人员和机关范围
-/
def participants_2610cae826b7_2 : List String := ["人民法院", "人民检察院"]
def inClass_2610cae826b7_2 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_2610cae826b7_2)
def roleFor_2610cae826b7_2 (p q e : Bool) (cat : String) : Option String :=
  if inClass_2610cae826b7_2 p q e cat then some "原文并列范围" else none
theorem rule_2610cae826b7_2 (p q e : Bool) (cat : String) :
    roleFor_2610cae826b7_2 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_2610cae826b7_2 := by
  simp [roleFor_2610cae826b7_2, inClass_2610cae826b7_2, and_assoc]
example : roleFor_2610cae826b7_2 true true false "人民法院" = some "原文并列范围" := by decide
example : roleFor_2610cae826b7_2 true true false "人民检察院" = some "原文并列范围" := by decide
example : roleFor_2610cae826b7_2 true true false "未列入的其他类别" = none := by decide
example : roleFor_2610cae826b7_2 true false false "人民法院" = none := by decide
example : roleFor_2610cae826b7_2 true true true "人民法院" = none := by decide

/- 《安徽省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831be8c3376d6f
原文节选
第十八条（节选）　单位、个人
按并列称谓核对人员和机关范围
-/
def participants_d3fa09ece13e_18 : List String := ["单位", "个人"]
def inClass_d3fa09ece13e_18 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_d3fa09ece13e_18)
def roleFor_d3fa09ece13e_18 (p q e : Bool) (cat : String) : Option String :=
  if inClass_d3fa09ece13e_18 p q e cat then some "原文并列范围" else none
theorem rule_d3fa09ece13e_18 (p q e : Bool) (cat : String) :
    roleFor_d3fa09ece13e_18 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_d3fa09ece13e_18 := by
  simp [roleFor_d3fa09ece13e_18, inClass_d3fa09ece13e_18, and_assoc]
example : roleFor_d3fa09ece13e_18 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_d3fa09ece13e_18 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_d3fa09ece13e_18 true true false "未列入的其他类别" = none := by decide
example : roleFor_d3fa09ece13e_18 true false false "单位" = none := by decide
example : roleFor_d3fa09ece13e_18 true true true "单位" = none := by decide

/- 《安徽省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a1790501a06
原文节选
第三十一条（节选）　居民委员会、村民委员会
按并列称谓核对人员和机关范围
-/
def participants_129b2d25c469_31 : List String := ["村民委员会", "居民委员会"]
def inClass_129b2d25c469_31 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_129b2d25c469_31)
def roleFor_129b2d25c469_31 (p q e : Bool) (cat : String) : Option String :=
  if inClass_129b2d25c469_31 p q e cat then some "原文并列范围" else none
theorem rule_129b2d25c469_31 (p q e : Bool) (cat : String) :
    roleFor_129b2d25c469_31 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_129b2d25c469_31 := by
  simp [roleFor_129b2d25c469_31, inClass_129b2d25c469_31, and_assoc]
example : roleFor_129b2d25c469_31 true true false "村民委员会" = some "原文并列范围" := by decide
example : roleFor_129b2d25c469_31 true true false "居民委员会" = some "原文并列范围" := by decide
example : roleFor_129b2d25c469_31 true true false "未列入的其他类别" = none := by decide
example : roleFor_129b2d25c469_31 true false false "村民委员会" = none := by decide
example : roleFor_129b2d25c469_31 true true true "村民委员会" = none := by decide

/- 《安徽省文化市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128472fa00645
原文节选
第八条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_fe34fe33036a_8 : List String := ["单位", "个人"]
def inClass_fe34fe33036a_8 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_fe34fe33036a_8)
def roleFor_fe34fe33036a_8 (p q e : Bool) (cat : String) : Option String :=
  if inClass_fe34fe33036a_8 p q e cat then some "原文并列范围" else none
theorem rule_fe34fe33036a_8 (p q e : Bool) (cat : String) :
    roleFor_fe34fe33036a_8 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_fe34fe33036a_8 := by
  simp [roleFor_fe34fe33036a_8, inClass_fe34fe33036a_8, and_assoc]
example : roleFor_fe34fe33036a_8 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_fe34fe33036a_8 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_fe34fe33036a_8 true true false "未列入的其他类别" = none := by decide
example : roleFor_fe34fe33036a_8 true false false "单位" = none := by decide
example : roleFor_fe34fe33036a_8 true true true "单位" = none := by decide

/- 《安徽省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827a2ed6a64
原文节选
第九条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_60c97001bf12_9 : List String := ["单位", "个人"]
def inClass_60c97001bf12_9 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_60c97001bf12_9)
def roleFor_60c97001bf12_9 (p q e : Bool) (cat : String) : Option String :=
  if inClass_60c97001bf12_9 p q e cat then some "原文并列范围" else none
theorem rule_60c97001bf12_9 (p q e : Bool) (cat : String) :
    roleFor_60c97001bf12_9 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_60c97001bf12_9 := by
  simp [roleFor_60c97001bf12_9, inClass_60c97001bf12_9, and_assoc]
example : roleFor_60c97001bf12_9 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_60c97001bf12_9 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_60c97001bf12_9 true true false "未列入的其他类别" = none := by decide
example : roleFor_60c97001bf12_9 true false false "单位" = none := by decide
example : roleFor_60c97001bf12_9 true true true "单位" = none := by decide

/- 《安徽省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827a2ed6a64
原文节选
第二十条（节选）　单位和个人，应当
地方分句所列主体与事项类别
-/
def participants_60c97001bf12_20 : List String := ["单位", "个人"]
def inClass_60c97001bf12_20 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_60c97001bf12_20)
def roleFor_60c97001bf12_20 (p q e : Bool) (cat : String) : Option String :=
  if inClass_60c97001bf12_20 p q e cat then some "应办事项" else none
theorem rule_60c97001bf12_20 (p q e : Bool) (cat : String) :
    roleFor_60c97001bf12_20 p q e cat = some "应办事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_60c97001bf12_20 := by
  simp [roleFor_60c97001bf12_20, inClass_60c97001bf12_20, and_assoc]
example : roleFor_60c97001bf12_20 true true false "单位" = some "应办事项" := by decide
example : roleFor_60c97001bf12_20 true true false "个人" = some "应办事项" := by decide
example : roleFor_60c97001bf12_20 true true false "未列入的其他类别" = none := by decide
example : roleFor_60c97001bf12_20 true false false "单位" = none := by decide
example : roleFor_60c97001bf12_20 true true true "单位" = none := by decide

/- 《安徽省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827a2ed6a64
原文节选
第二十七条（节选）　单位和个人，应当
地方分句所列主体与事项类别
-/
def participants_60c97001bf12_27 : List String := ["单位", "个人"]
def inClass_60c97001bf12_27 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_60c97001bf12_27)
def roleFor_60c97001bf12_27 (p q e : Bool) (cat : String) : Option String :=
  if inClass_60c97001bf12_27 p q e cat then some "应办事项" else none
theorem rule_60c97001bf12_27 (p q e : Bool) (cat : String) :
    roleFor_60c97001bf12_27 p q e cat = some "应办事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_60c97001bf12_27 := by
  simp [roleFor_60c97001bf12_27, inClass_60c97001bf12_27, and_assoc]
example : roleFor_60c97001bf12_27 true true false "单位" = some "应办事项" := by decide
example : roleFor_60c97001bf12_27 true true false "个人" = some "应办事项" := by decide
example : roleFor_60c97001bf12_27 true true false "未列入的其他类别" = none := by decide
example : roleFor_60c97001bf12_27 true false false "单位" = none := by decide
example : roleFor_60c97001bf12_27 true true true "单位" = none := by decide

/- 《安徽省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eced22df4098e
原文节选
第二十二条（节选）　组织和个人不得
地方分句所列主体与事项类别
-/
def participants_bbd810c42320_22 : List String := ["组织", "个人"]
def inClass_bbd810c42320_22 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_bbd810c42320_22)
def roleFor_bbd810c42320_22 (p q e : Bool) (cat : String) : Option String :=
  if inClass_bbd810c42320_22 p q e cat then some "禁止事项" else none
theorem rule_bbd810c42320_22 (p q e : Bool) (cat : String) :
    roleFor_bbd810c42320_22 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_bbd810c42320_22 := by
  simp [roleFor_bbd810c42320_22, inClass_bbd810c42320_22, and_assoc]
example : roleFor_bbd810c42320_22 true true false "组织" = some "禁止事项" := by decide
example : roleFor_bbd810c42320_22 true true false "个人" = some "禁止事项" := by decide
example : roleFor_bbd810c42320_22 true true false "未列入的其他类别" = none := by decide
example : roleFor_bbd810c42320_22 true false false "组织" = none := by decide
example : roleFor_bbd810c42320_22 true true true "组织" = none := by decide

/- 《安徽省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d62222151e
原文节选
第九条（节选）　企业事业单位
按并列称谓核对人员和机关范围
-/
def participants_2c3c4f340eb3_9 : List String := ["企业", "事业单位"]
def inClass_2c3c4f340eb3_9 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_2c3c4f340eb3_9)
def roleFor_2c3c4f340eb3_9 (p q e : Bool) (cat : String) : Option String :=
  if inClass_2c3c4f340eb3_9 p q e cat then some "原文并列范围" else none
theorem rule_2c3c4f340eb3_9 (p q e : Bool) (cat : String) :
    roleFor_2c3c4f340eb3_9 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_2c3c4f340eb3_9 := by
  simp [roleFor_2c3c4f340eb3_9, inClass_2c3c4f340eb3_9, and_assoc]
example : roleFor_2c3c4f340eb3_9 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_2c3c4f340eb3_9 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_2c3c4f340eb3_9 true true false "未列入的其他类别" = none := by decide
example : roleFor_2c3c4f340eb3_9 true false false "企业" = none := by decide
example : roleFor_2c3c4f340eb3_9 true true true "企业" = none := by decide

/- 《安徽省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d62222151e
原文节选
第十条（节选）　企业事业单位
按并列称谓核对人员和机关范围
-/
def participants_2c3c4f340eb3_10 : List String := ["企业", "事业单位"]
def inClass_2c3c4f340eb3_10 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_2c3c4f340eb3_10)
def roleFor_2c3c4f340eb3_10 (p q e : Bool) (cat : String) : Option String :=
  if inClass_2c3c4f340eb3_10 p q e cat then some "原文并列范围" else none
theorem rule_2c3c4f340eb3_10 (p q e : Bool) (cat : String) :
    roleFor_2c3c4f340eb3_10 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_2c3c4f340eb3_10 := by
  simp [roleFor_2c3c4f340eb3_10, inClass_2c3c4f340eb3_10, and_assoc]
example : roleFor_2c3c4f340eb3_10 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_2c3c4f340eb3_10 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_2c3c4f340eb3_10 true true false "未列入的其他类别" = none := by decide
example : roleFor_2c3c4f340eb3_10 true false false "企业" = none := by decide
example : roleFor_2c3c4f340eb3_10 true true true "企业" = none := by decide

/- 《安徽省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892405448df
原文节选
第二条（节选）　单位和个人依法可以
地方分句所列主体与事项类别
-/
def participants_5438c35b5889_2 : List String := ["单位", "个人"]
def inClass_5438c35b5889_2 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_5438c35b5889_2)
def roleFor_5438c35b5889_2 (p q e : Bool) (cat : String) : Option String :=
  if inClass_5438c35b5889_2 p q e cat then some "可选事项" else none
theorem rule_5438c35b5889_2 (p q e : Bool) (cat : String) :
    roleFor_5438c35b5889_2 p q e cat = some "可选事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_5438c35b5889_2 := by
  simp [roleFor_5438c35b5889_2, inClass_5438c35b5889_2, and_assoc]
example : roleFor_5438c35b5889_2 true true false "单位" = some "可选事项" := by decide
example : roleFor_5438c35b5889_2 true true false "个人" = some "可选事项" := by decide
example : roleFor_5438c35b5889_2 true true false "未列入的其他类别" = none := by decide
example : roleFor_5438c35b5889_2 true false false "单位" = none := by decide
example : roleFor_5438c35b5889_2 true true true "单位" = none := by decide

end LocalLaw.Supplement
