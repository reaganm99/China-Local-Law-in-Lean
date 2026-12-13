import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《山东省人民代表大会常务委员会制定地方性法规听证规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed932b7ec5cbf
原文节选
第十六条（节选）　公民、法人和其他组织可以
地方分句所列主体与事项类别
-/
def participants_a853768c455c_16 : List String := ["公民", "法人", "其他组织"]
def inClass_a853768c455c_16 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_a853768c455c_16)
def roleFor_a853768c455c_16 (p q e : Bool) (cat : String) : Option String :=
  if inClass_a853768c455c_16 p q e cat then some "可选事项" else none
theorem rule_a853768c455c_16 (p q e : Bool) (cat : String) :
    roleFor_a853768c455c_16 p q e cat = some "可选事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_a853768c455c_16 := by
  simp [roleFor_a853768c455c_16, inClass_a853768c455c_16, and_assoc]
example : roleFor_a853768c455c_16 true true false "公民" = some "可选事项" := by decide
example : roleFor_a853768c455c_16 true true false "其他组织" = some "可选事项" := by decide
example : roleFor_a853768c455c_16 true true false "未列入的其他类别" = none := by decide
example : roleFor_a853768c455c_16 true false false "公民" = none := by decide
example : roleFor_a853768c455c_16 true true true "公民" = none := by decide

/- 《山东省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b83f6acb4c31
原文节选
第三十五条（节选）　单位和个人，应当
地方分句所列主体与事项类别
-/
def participants_5717aae8232a_35 : List String := ["单位", "个人"]
def inClass_5717aae8232a_35 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_5717aae8232a_35)
def roleFor_5717aae8232a_35 (p q e : Bool) (cat : String) : Option String :=
  if inClass_5717aae8232a_35 p q e cat then some "应办事项" else none
theorem rule_5717aae8232a_35 (p q e : Bool) (cat : String) :
    roleFor_5717aae8232a_35 p q e cat = some "应办事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_5717aae8232a_35 := by
  simp [roleFor_5717aae8232a_35, inClass_5717aae8232a_35, and_assoc]
example : roleFor_5717aae8232a_35 true true false "单位" = some "应办事项" := by decide
example : roleFor_5717aae8232a_35 true true false "个人" = some "应办事项" := by decide
example : roleFor_5717aae8232a_35 true true false "未列入的其他类别" = none := by decide
example : roleFor_5717aae8232a_35 true false false "单位" = none := by decide
example : roleFor_5717aae8232a_35 true true true "单位" = none := by decide

/- 《山东省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017423e232ce6fac
原文节选
第三十一条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_cac238dd912a_31 : List String := ["单位", "个人"]
def inClass_cac238dd912a_31 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_cac238dd912a_31)
def roleFor_cac238dd912a_31 (p q e : Bool) (cat : String) : Option String :=
  if inClass_cac238dd912a_31 p q e cat then some "原文并列范围" else none
theorem rule_cac238dd912a_31 (p q e : Bool) (cat : String) :
    roleFor_cac238dd912a_31 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_cac238dd912a_31 := by
  simp [roleFor_cac238dd912a_31, inClass_cac238dd912a_31, and_assoc]
example : roleFor_cac238dd912a_31 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_cac238dd912a_31 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_cac238dd912a_31 true true false "未列入的其他类别" = none := by decide
example : roleFor_cac238dd912a_31 true false false "单位" = none := by decide
example : roleFor_cac238dd912a_31 true true true "单位" = none := by decide

/- 《山东省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e28e9ab045ec9
原文节选
第七条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_25adf47f94ad_7 : List String := ["单位", "个人"]
def inClass_25adf47f94ad_7 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_25adf47f94ad_7)
def roleFor_25adf47f94ad_7 (p q e : Bool) (cat : String) : Option String :=
  if inClass_25adf47f94ad_7 p q e cat then some "原文并列范围" else none
theorem rule_25adf47f94ad_7 (p q e : Bool) (cat : String) :
    roleFor_25adf47f94ad_7 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_25adf47f94ad_7 := by
  simp [roleFor_25adf47f94ad_7, inClass_25adf47f94ad_7, and_assoc]
example : roleFor_25adf47f94ad_7 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_25adf47f94ad_7 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_25adf47f94ad_7 true true false "未列入的其他类别" = none := by decide
example : roleFor_25adf47f94ad_7 true false false "单位" = none := by decide
example : roleFor_25adf47f94ad_7 true true true "单位" = none := by decide

/- 《山东省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e28e9ab045ec9
原文节选
第十四条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_25adf47f94ad_14 : List String := ["单位", "个人"]
def inClass_25adf47f94ad_14 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_25adf47f94ad_14)
def roleFor_25adf47f94ad_14 (p q e : Bool) (cat : String) : Option String :=
  if inClass_25adf47f94ad_14 p q e cat then some "原文并列范围" else none
theorem rule_25adf47f94ad_14 (p q e : Bool) (cat : String) :
    roleFor_25adf47f94ad_14 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_25adf47f94ad_14 := by
  simp [roleFor_25adf47f94ad_14, inClass_25adf47f94ad_14, and_assoc]
example : roleFor_25adf47f94ad_14 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_25adf47f94ad_14 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_25adf47f94ad_14 true true false "未列入的其他类别" = none := by decide
example : roleFor_25adf47f94ad_14 true false false "单位" = none := by decide
example : roleFor_25adf47f94ad_14 true true true "单位" = none := by decide

/- 《山东省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e28e9ab045ec9
原文节选
第十五条（节选）　单位和个人，应当
地方分句所列主体与事项类别
-/
def participants_25adf47f94ad_15 : List String := ["单位", "个人"]
def inClass_25adf47f94ad_15 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_25adf47f94ad_15)
def roleFor_25adf47f94ad_15 (p q e : Bool) (cat : String) : Option String :=
  if inClass_25adf47f94ad_15 p q e cat then some "应办事项" else none
theorem rule_25adf47f94ad_15 (p q e : Bool) (cat : String) :
    roleFor_25adf47f94ad_15 p q e cat = some "应办事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_25adf47f94ad_15 := by
  simp [roleFor_25adf47f94ad_15, inClass_25adf47f94ad_15, and_assoc]
example : roleFor_25adf47f94ad_15 true true false "单位" = some "应办事项" := by decide
example : roleFor_25adf47f94ad_15 true true false "个人" = some "应办事项" := by decide
example : roleFor_25adf47f94ad_15 true true false "未列入的其他类别" = none := by decide
example : roleFor_25adf47f94ad_15 true false false "单位" = none := by decide
example : roleFor_25adf47f94ad_15 true true true "单位" = none := by decide

/- 《山东省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e28e9ab045ec9
原文节选
第三十四条（节选）　单位和个人，应当
地方分句所列主体与事项类别
-/
def participants_25adf47f94ad_34 : List String := ["单位", "个人"]
def inClass_25adf47f94ad_34 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_25adf47f94ad_34)
def roleFor_25adf47f94ad_34 (p q e : Bool) (cat : String) : Option String :=
  if inClass_25adf47f94ad_34 p q e cat then some "应办事项" else none
theorem rule_25adf47f94ad_34 (p q e : Bool) (cat : String) :
    roleFor_25adf47f94ad_34 p q e cat = some "应办事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_25adf47f94ad_34 := by
  simp [roleFor_25adf47f94ad_34, inClass_25adf47f94ad_34, and_assoc]
example : roleFor_25adf47f94ad_34 true true false "单位" = some "应办事项" := by decide
example : roleFor_25adf47f94ad_34 true true false "个人" = some "应办事项" := by decide
example : roleFor_25adf47f94ad_34 true true false "未列入的其他类别" = none := by decide
example : roleFor_25adf47f94ad_34 true false false "单位" = none := by decide
example : roleFor_25adf47f94ad_34 true true true "单位" = none := by decide

/- 《山东省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e28e9ab045ec9
原文节选
第四十五条（节选）　单位和个人不得
地方分句所列主体与事项类别
-/
def participants_25adf47f94ad_45 : List String := ["单位", "个人"]
def inClass_25adf47f94ad_45 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_25adf47f94ad_45)
def roleFor_25adf47f94ad_45 (p q e : Bool) (cat : String) : Option String :=
  if inClass_25adf47f94ad_45 p q e cat then some "禁止事项" else none
theorem rule_25adf47f94ad_45 (p q e : Bool) (cat : String) :
    roleFor_25adf47f94ad_45 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_25adf47f94ad_45 := by
  simp [roleFor_25adf47f94ad_45, inClass_25adf47f94ad_45, and_assoc]
example : roleFor_25adf47f94ad_45 true true false "单位" = some "禁止事项" := by decide
example : roleFor_25adf47f94ad_45 true true false "个人" = some "禁止事项" := by decide
example : roleFor_25adf47f94ad_45 true true false "未列入的其他类别" = none := by decide
example : roleFor_25adf47f94ad_45 true false false "单位" = none := by decide
example : roleFor_25adf47f94ad_45 true true true "单位" = none := by decide

/- 《山东省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854b8eccd0d2b
原文节选
第十八条（节选）　工会、共产主义青年团、妇女联合会
按并列称谓核对人员和机关范围
-/
def participants_056e36bc6b07_18 : List String := ["工会", "共产主义青年团", "妇女联合会"]
def inClass_056e36bc6b07_18 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_056e36bc6b07_18)
def roleFor_056e36bc6b07_18 (p q e : Bool) (cat : String) : Option String :=
  if inClass_056e36bc6b07_18 p q e cat then some "原文并列范围" else none
theorem rule_056e36bc6b07_18 (p q e : Bool) (cat : String) :
    roleFor_056e36bc6b07_18 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_056e36bc6b07_18 := by
  simp [roleFor_056e36bc6b07_18, inClass_056e36bc6b07_18, and_assoc]
example : roleFor_056e36bc6b07_18 true true false "工会" = some "原文并列范围" := by decide
example : roleFor_056e36bc6b07_18 true true false "妇女联合会" = some "原文并列范围" := by decide
example : roleFor_056e36bc6b07_18 true true false "未列入的其他类别" = none := by decide
example : roleFor_056e36bc6b07_18 true false false "工会" = none := by decide
example : roleFor_056e36bc6b07_18 true true true "工会" = none := by decide

/- 《山东省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854b8eccd0d2b
原文节选
第二十五条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_056e36bc6b07_25 : List String := ["单位", "个人"]
def inClass_056e36bc6b07_25 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_056e36bc6b07_25)
def roleFor_056e36bc6b07_25 (p q e : Bool) (cat : String) : Option String :=
  if inClass_056e36bc6b07_25 p q e cat then some "原文并列范围" else none
theorem rule_056e36bc6b07_25 (p q e : Bool) (cat : String) :
    roleFor_056e36bc6b07_25 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_056e36bc6b07_25 := by
  simp [roleFor_056e36bc6b07_25, inClass_056e36bc6b07_25, and_assoc]
example : roleFor_056e36bc6b07_25 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_056e36bc6b07_25 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_056e36bc6b07_25 true true false "未列入的其他类别" = none := by decide
example : roleFor_056e36bc6b07_25 true false false "单位" = none := by decide
example : roleFor_056e36bc6b07_25 true true true "单位" = none := by decide

/- 《山东省国有林场条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163ecac47ca6da1
原文节选
第二十八条（节选）　单位和个人都不得
地方分句所列主体与事项类别
-/
def participants_da28f18c756f_28 : List String := ["单位", "个人"]
def inClass_da28f18c756f_28 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_da28f18c756f_28)
def roleFor_da28f18c756f_28 (p q e : Bool) (cat : String) : Option String :=
  if inClass_da28f18c756f_28 p q e cat then some "禁止事项" else none
theorem rule_da28f18c756f_28 (p q e : Bool) (cat : String) :
    roleFor_da28f18c756f_28 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_da28f18c756f_28 := by
  simp [roleFor_da28f18c756f_28, inClass_da28f18c756f_28, and_assoc]
example : roleFor_da28f18c756f_28 true true false "单位" = some "禁止事项" := by decide
example : roleFor_da28f18c756f_28 true true false "个人" = some "禁止事项" := by decide
example : roleFor_da28f18c756f_28 true true false "未列入的其他类别" = none := by decide
example : roleFor_da28f18c756f_28 true false false "单位" = none := by decide
example : roleFor_da28f18c756f_28 true true true "单位" = none := by decide

/- 《山东省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d128b610cf
原文节选
第三十九条（节选）　组织或者个人
按并列称谓核对人员和机关范围
-/
def participants_9c7edd3960be_39 : List String := ["组织", "个人"]
def inClass_9c7edd3960be_39 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_9c7edd3960be_39)
def roleFor_9c7edd3960be_39 (p q e : Bool) (cat : String) : Option String :=
  if inClass_9c7edd3960be_39 p q e cat then some "原文并列范围" else none
theorem rule_9c7edd3960be_39 (p q e : Bool) (cat : String) :
    roleFor_9c7edd3960be_39 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_9c7edd3960be_39 := by
  simp [roleFor_9c7edd3960be_39, inClass_9c7edd3960be_39, and_assoc]
example : roleFor_9c7edd3960be_39 true true false "组织" = some "原文并列范围" := by decide
example : roleFor_9c7edd3960be_39 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_9c7edd3960be_39 true true false "未列入的其他类别" = none := by decide
example : roleFor_9c7edd3960be_39 true false false "组织" = none := by decide
example : roleFor_9c7edd3960be_39 true true true "组织" = none := by decide

/- 《山东省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b617d960d04d8
原文节选
第二十六条（节选）　组织和个人
按并列称谓核对人员和机关范围
-/
def participants_8d42223c7d3d_26 : List String := ["组织", "个人"]
def inClass_8d42223c7d3d_26 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_8d42223c7d3d_26)
def roleFor_8d42223c7d3d_26 (p q e : Bool) (cat : String) : Option String :=
  if inClass_8d42223c7d3d_26 p q e cat then some "原文并列范围" else none
theorem rule_8d42223c7d3d_26 (p q e : Bool) (cat : String) :
    roleFor_8d42223c7d3d_26 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_8d42223c7d3d_26 := by
  simp [roleFor_8d42223c7d3d_26, inClass_8d42223c7d3d_26, and_assoc]
example : roleFor_8d42223c7d3d_26 true true false "组织" = some "原文并列范围" := by decide
example : roleFor_8d42223c7d3d_26 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_8d42223c7d3d_26 true true false "未列入的其他类别" = none := by decide
example : roleFor_8d42223c7d3d_26 true false false "组织" = none := by decide
example : roleFor_8d42223c7d3d_26 true true true "组织" = none := by decide

/- 《山东省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287262883067
原文节选
第五条（节选）　单位和个人不得
地方分句所列主体与事项类别
-/
def participants_feb9c044a4c4_5 : List String := ["单位", "个人"]
def inClass_feb9c044a4c4_5 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_feb9c044a4c4_5)
def roleFor_feb9c044a4c4_5 (p q e : Bool) (cat : String) : Option String :=
  if inClass_feb9c044a4c4_5 p q e cat then some "禁止事项" else none
theorem rule_feb9c044a4c4_5 (p q e : Bool) (cat : String) :
    roleFor_feb9c044a4c4_5 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_feb9c044a4c4_5 := by
  simp [roleFor_feb9c044a4c4_5, inClass_feb9c044a4c4_5, and_assoc]
example : roleFor_feb9c044a4c4_5 true true false "单位" = some "禁止事项" := by decide
example : roleFor_feb9c044a4c4_5 true true false "个人" = some "禁止事项" := by decide
example : roleFor_feb9c044a4c4_5 true true false "未列入的其他类别" = none := by decide
example : roleFor_feb9c044a4c4_5 true false false "单位" = none := by decide
example : roleFor_feb9c044a4c4_5 true true true "单位" = none := by decide

/- 《山东省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283037ac73c0
原文节选
第五十二条（节选）　鼓励公民、法人和其他组织
地方分句所列主体与事项类别
-/
def participants_6858842852fa_52 : List String := ["公民", "法人", "其他组织"]
def inClass_6858842852fa_52 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_6858842852fa_52)
def roleFor_6858842852fa_52 (p q e : Bool) (cat : String) : Option String :=
  if inClass_6858842852fa_52 p q e cat then some "鼓励事项" else none
theorem rule_6858842852fa_52 (p q e : Bool) (cat : String) :
    roleFor_6858842852fa_52 p q e cat = some "鼓励事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_6858842852fa_52 := by
  simp [roleFor_6858842852fa_52, inClass_6858842852fa_52, and_assoc]
example : roleFor_6858842852fa_52 true true false "公民" = some "鼓励事项" := by decide
example : roleFor_6858842852fa_52 true true false "其他组织" = some "鼓励事项" := by decide
example : roleFor_6858842852fa_52 true true false "未列入的其他类别" = none := by decide
example : roleFor_6858842852fa_52 true false false "公民" = none := by decide
example : roleFor_6858842852fa_52 true true true "公民" = none := by decide

end LocalLaw.Supplement
