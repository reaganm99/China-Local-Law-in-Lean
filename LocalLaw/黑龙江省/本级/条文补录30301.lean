import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省产品质量条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48812873cdf
原文节选
第四条（节选）　组织和个人给予奖励
地方分句所列主体与事项类别
-/
def participants_d5e72f3df432_4 : List String := ["组织", "个人"]
def inClass_d5e72f3df432_4 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_d5e72f3df432_4)
def roleFor_d5e72f3df432_4 (p q e : Bool) (cat : String) : Option String :=
  if inClass_d5e72f3df432_4 p q e cat then some "奖励对象" else none
theorem rule_d5e72f3df432_4 (p q e : Bool) (cat : String) :
    roleFor_d5e72f3df432_4 p q e cat = some "奖励对象" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_d5e72f3df432_4 := by
  simp [roleFor_d5e72f3df432_4, inClass_d5e72f3df432_4, and_assoc]
example : roleFor_d5e72f3df432_4 true true false "组织" = some "奖励对象" := by decide
example : roleFor_d5e72f3df432_4 true true false "个人" = some "奖励对象" := by decide
example : roleFor_d5e72f3df432_4 true true false "未列入的其他类别" = none := by decide
example : roleFor_d5e72f3df432_4 true false false "组织" = none := by decide
example : roleFor_d5e72f3df432_4 true true true "组织" = none := by decide

/- 《黑龙江省企业事业单位职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfd6b21eba
原文节选
第三条（节选）　企业、事业单位
按并列称谓核对人员和机关范围
-/
def participants_6093593b1cdf_3 : List String := ["企业", "事业单位"]
def inClass_6093593b1cdf_3 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_6093593b1cdf_3)
def roleFor_6093593b1cdf_3 (p q e : Bool) (cat : String) : Option String :=
  if inClass_6093593b1cdf_3 p q e cat then some "原文并列范围" else none
theorem rule_6093593b1cdf_3 (p q e : Bool) (cat : String) :
    roleFor_6093593b1cdf_3 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_6093593b1cdf_3 := by
  simp [roleFor_6093593b1cdf_3, inClass_6093593b1cdf_3, and_assoc]
example : roleFor_6093593b1cdf_3 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_6093593b1cdf_3 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_6093593b1cdf_3 true true false "未列入的其他类别" = none := by decide
example : roleFor_6093593b1cdf_3 true false false "企业" = none := by decide
example : roleFor_6093593b1cdf_3 true true true "企业" = none := by decide

/- 《黑龙江省促进大数据发展应用条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3c5afd12775
原文节选
第八条（节选）　法人和非法人组织
按并列称谓核对人员和机关范围
-/
def participants_c60da1b0126d_8 : List String := ["法人", "非法人组织"]
def inClass_c60da1b0126d_8 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_c60da1b0126d_8)
def roleFor_c60da1b0126d_8 (p q e : Bool) (cat : String) : Option String :=
  if inClass_c60da1b0126d_8 p q e cat then some "原文并列范围" else none
theorem rule_c60da1b0126d_8 (p q e : Bool) (cat : String) :
    roleFor_c60da1b0126d_8 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_c60da1b0126d_8 := by
  simp [roleFor_c60da1b0126d_8, inClass_c60da1b0126d_8, and_assoc]
example : roleFor_c60da1b0126d_8 true true false "法人" = some "原文并列范围" := by decide
example : roleFor_c60da1b0126d_8 true true false "非法人组织" = some "原文并列范围" := by decide
example : roleFor_c60da1b0126d_8 true true false "未列入的其他类别" = none := by decide
example : roleFor_c60da1b0126d_8 true false false "法人" = none := by decide
example : roleFor_c60da1b0126d_8 true true true "法人" = none := by decide

/- 《黑龙江省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aa7d9b4259c
原文节选
第二十五条（节选）　居民委员会、村民委员会
按并列称谓核对人员和机关范围
-/
def participants_b1f945b5241f_25 : List String := ["村民委员会", "居民委员会"]
def inClass_b1f945b5241f_25 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_b1f945b5241f_25)
def roleFor_b1f945b5241f_25 (p q e : Bool) (cat : String) : Option String :=
  if inClass_b1f945b5241f_25 p q e cat then some "原文并列范围" else none
theorem rule_b1f945b5241f_25 (p q e : Bool) (cat : String) :
    roleFor_b1f945b5241f_25 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_b1f945b5241f_25 := by
  simp [roleFor_b1f945b5241f_25, inClass_b1f945b5241f_25, and_assoc]
example : roleFor_b1f945b5241f_25 true true false "村民委员会" = some "原文并列范围" := by decide
example : roleFor_b1f945b5241f_25 true true false "居民委员会" = some "原文并列范围" := by decide
example : roleFor_b1f945b5241f_25 true true false "未列入的其他类别" = none := by decide
example : roleFor_b1f945b5241f_25 true false false "村民委员会" = none := by decide
example : roleFor_b1f945b5241f_25 true true true "村民委员会" = none := by decide

/- 《黑龙江省城镇公有房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d8c0f7d08
原文节选
第五条（节选）　机关、团体、企业、事业单位
按并列称谓核对人员和机关范围
-/
def participants_3cb78e362f64_5 : List String := ["机关", "团体", "企业", "事业单位"]
def inClass_3cb78e362f64_5 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_3cb78e362f64_5)
def roleFor_3cb78e362f64_5 (p q e : Bool) (cat : String) : Option String :=
  if inClass_3cb78e362f64_5 p q e cat then some "原文并列范围" else none
theorem rule_3cb78e362f64_5 (p q e : Bool) (cat : String) :
    roleFor_3cb78e362f64_5 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_3cb78e362f64_5 := by
  simp [roleFor_3cb78e362f64_5, inClass_3cb78e362f64_5, and_assoc]
example : roleFor_3cb78e362f64_5 true true false "机关" = some "原文并列范围" := by decide
example : roleFor_3cb78e362f64_5 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_3cb78e362f64_5 true true false "未列入的其他类别" = none := by decide
example : roleFor_3cb78e362f64_5 true false false "机关" = none := by decide
example : roleFor_3cb78e362f64_5 true true true "机关" = none := by decide

/- 《黑龙江省城镇公有房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d8c0f7d08
原文节选
第十条（节选）　单位或个人
按并列称谓核对人员和机关范围
-/
def participants_3cb78e362f64_10 : List String := ["单位", "个人"]
def inClass_3cb78e362f64_10 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_3cb78e362f64_10)
def roleFor_3cb78e362f64_10 (p q e : Bool) (cat : String) : Option String :=
  if inClass_3cb78e362f64_10 p q e cat then some "原文并列范围" else none
theorem rule_3cb78e362f64_10 (p q e : Bool) (cat : String) :
    roleFor_3cb78e362f64_10 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_3cb78e362f64_10 := by
  simp [roleFor_3cb78e362f64_10, inClass_3cb78e362f64_10, and_assoc]
example : roleFor_3cb78e362f64_10 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_3cb78e362f64_10 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_3cb78e362f64_10 true true false "未列入的其他类别" = none := by decide
example : roleFor_3cb78e362f64_10 true false false "单位" = none := by decide
example : roleFor_3cb78e362f64_10 true true true "单位" = none := by decide

/- 《黑龙江省实施《中华人民共和国义务教育法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837c4707748
原文节选
第十一条（节选）　乡（镇）人民政府
按并列称谓核对人员和机关范围
-/
def participants_32b7abce4e02_11 : List String := ["乡人民政府", "镇人民政府"]
def inClass_32b7abce4e02_11 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_32b7abce4e02_11)
def roleFor_32b7abce4e02_11 (p q e : Bool) (cat : String) : Option String :=
  if inClass_32b7abce4e02_11 p q e cat then some "原文并列范围" else none
theorem rule_32b7abce4e02_11 (p q e : Bool) (cat : String) :
    roleFor_32b7abce4e02_11 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_32b7abce4e02_11 := by
  simp [roleFor_32b7abce4e02_11, inClass_32b7abce4e02_11, and_assoc]
example : roleFor_32b7abce4e02_11 true true false "乡人民政府" = some "原文并列范围" := by decide
example : roleFor_32b7abce4e02_11 true true false "镇人民政府" = some "原文并列范围" := by decide
example : roleFor_32b7abce4e02_11 true true false "未列入的其他类别" = none := by decide
example : roleFor_32b7abce4e02_11 true false false "乡人民政府" = none := by decide
example : roleFor_32b7abce4e02_11 true true true "乡人民政府" = none := by decide

/- 《黑龙江省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284ab4eb0992
原文节选
第六条（节选）　单位和个人，应当
地方分句所列主体与事项类别
-/
def participants_ba49bb382bdf_6 : List String := ["单位", "个人"]
def inClass_ba49bb382bdf_6 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_ba49bb382bdf_6)
def roleFor_ba49bb382bdf_6 (p q e : Bool) (cat : String) : Option String :=
  if inClass_ba49bb382bdf_6 p q e cat then some "应办事项" else none
theorem rule_ba49bb382bdf_6 (p q e : Bool) (cat : String) :
    roleFor_ba49bb382bdf_6 p q e cat = some "应办事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_ba49bb382bdf_6 := by
  simp [roleFor_ba49bb382bdf_6, inClass_ba49bb382bdf_6, and_assoc]
example : roleFor_ba49bb382bdf_6 true true false "单位" = some "应办事项" := by decide
example : roleFor_ba49bb382bdf_6 true true false "个人" = some "应办事项" := by decide
example : roleFor_ba49bb382bdf_6 true true false "未列入的其他类别" = none := by decide
example : roleFor_ba49bb382bdf_6 true false false "单位" = none := by decide
example : roleFor_ba49bb382bdf_6 true true true "单位" = none := by decide

/- 《黑龙江省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284ab4eb0992
原文节选
第十五条（节选）　单位和个人，不得
地方分句所列主体与事项类别
-/
def participants_ba49bb382bdf_15 : List String := ["单位", "个人"]
def inClass_ba49bb382bdf_15 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_ba49bb382bdf_15)
def roleFor_ba49bb382bdf_15 (p q e : Bool) (cat : String) : Option String :=
  if inClass_ba49bb382bdf_15 p q e cat then some "禁止事项" else none
theorem rule_ba49bb382bdf_15 (p q e : Bool) (cat : String) :
    roleFor_ba49bb382bdf_15 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_ba49bb382bdf_15 := by
  simp [roleFor_ba49bb382bdf_15, inClass_ba49bb382bdf_15, and_assoc]
example : roleFor_ba49bb382bdf_15 true true false "单位" = some "禁止事项" := by decide
example : roleFor_ba49bb382bdf_15 true true false "个人" = some "禁止事项" := by decide
example : roleFor_ba49bb382bdf_15 true true false "未列入的其他类别" = none := by decide
example : roleFor_ba49bb382bdf_15 true false false "单位" = none := by decide
example : roleFor_ba49bb382bdf_15 true true true "单位" = none := by decide

/- 《黑龙江省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284ab4eb0992
原文节选
第二十五条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_ba49bb382bdf_25 : List String := ["单位", "个人"]
def inClass_ba49bb382bdf_25 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_ba49bb382bdf_25)
def roleFor_ba49bb382bdf_25 (p q e : Bool) (cat : String) : Option String :=
  if inClass_ba49bb382bdf_25 p q e cat then some "原文并列范围" else none
theorem rule_ba49bb382bdf_25 (p q e : Bool) (cat : String) :
    roleFor_ba49bb382bdf_25 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_ba49bb382bdf_25 := by
  simp [roleFor_ba49bb382bdf_25, inClass_ba49bb382bdf_25, and_assoc]
example : roleFor_ba49bb382bdf_25 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_ba49bb382bdf_25 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_ba49bb382bdf_25 true true false "未列入的其他类别" = none := by decide
example : roleFor_ba49bb382bdf_25 true false false "单位" = none := by decide
example : roleFor_ba49bb382bdf_25 true true true "单位" = none := by decide

/- 《黑龙江省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284ab4eb0992
原文节选
第二十八条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_ba49bb382bdf_28 : List String := ["单位", "个人"]
def inClass_ba49bb382bdf_28 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_ba49bb382bdf_28)
def roleFor_ba49bb382bdf_28 (p q e : Bool) (cat : String) : Option String :=
  if inClass_ba49bb382bdf_28 p q e cat then some "原文并列范围" else none
theorem rule_ba49bb382bdf_28 (p q e : Bool) (cat : String) :
    roleFor_ba49bb382bdf_28 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_ba49bb382bdf_28 := by
  simp [roleFor_ba49bb382bdf_28, inClass_ba49bb382bdf_28, and_assoc]
example : roleFor_ba49bb382bdf_28 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_ba49bb382bdf_28 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_ba49bb382bdf_28 true true false "未列入的其他类别" = none := by decide
example : roleFor_ba49bb382bdf_28 true false false "单位" = none := by decide
example : roleFor_ba49bb382bdf_28 true true true "单位" = none := by decide

/- 《黑龙江省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284ab4eb0992
原文节选
第三十五条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_ba49bb382bdf_35 : List String := ["单位", "个人"]
def inClass_ba49bb382bdf_35 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_ba49bb382bdf_35)
def roleFor_ba49bb382bdf_35 (p q e : Bool) (cat : String) : Option String :=
  if inClass_ba49bb382bdf_35 p q e cat then some "原文并列范围" else none
theorem rule_ba49bb382bdf_35 (p q e : Bool) (cat : String) :
    roleFor_ba49bb382bdf_35 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_ba49bb382bdf_35 := by
  simp [roleFor_ba49bb382bdf_35, inClass_ba49bb382bdf_35, and_assoc]
example : roleFor_ba49bb382bdf_35 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_ba49bb382bdf_35 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_ba49bb382bdf_35 true true false "未列入的其他类别" = none := by decide
example : roleFor_ba49bb382bdf_35 true false false "单位" = none := by decide
example : roleFor_ba49bb382bdf_35 true true true "单位" = none := by decide

/- 《黑龙江省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284ab4eb0992
原文节选
第三十六条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_ba49bb382bdf_36 : List String := ["单位", "个人"]
def inClass_ba49bb382bdf_36 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_ba49bb382bdf_36)
def roleFor_ba49bb382bdf_36 (p q e : Bool) (cat : String) : Option String :=
  if inClass_ba49bb382bdf_36 p q e cat then some "原文并列范围" else none
theorem rule_ba49bb382bdf_36 (p q e : Bool) (cat : String) :
    roleFor_ba49bb382bdf_36 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_ba49bb382bdf_36 := by
  simp [roleFor_ba49bb382bdf_36, inClass_ba49bb382bdf_36, and_assoc]
example : roleFor_ba49bb382bdf_36 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_ba49bb382bdf_36 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_ba49bb382bdf_36 true true false "未列入的其他类别" = none := by decide
example : roleFor_ba49bb382bdf_36 true false false "单位" = none := by decide
example : roleFor_ba49bb382bdf_36 true true true "单位" = none := by decide

/- 《黑龙江省文明单位建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816e7327db016e7d668ee8101e
原文节选
第二条（节选）　企业、事业单位
按并列称谓核对人员和机关范围
-/
def participants_199f3cada03f_2 : List String := ["企业", "事业单位"]
def inClass_199f3cada03f_2 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_199f3cada03f_2)
def roleFor_199f3cada03f_2 (p q e : Bool) (cat : String) : Option String :=
  if inClass_199f3cada03f_2 p q e cat then some "原文并列范围" else none
theorem rule_199f3cada03f_2 (p q e : Bool) (cat : String) :
    roleFor_199f3cada03f_2 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_199f3cada03f_2 := by
  simp [roleFor_199f3cada03f_2, inClass_199f3cada03f_2, and_assoc]
example : roleFor_199f3cada03f_2 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_199f3cada03f_2 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_199f3cada03f_2 true true false "未列入的其他类别" = none := by decide
example : roleFor_199f3cada03f_2 true false false "企业" = none := by decide
example : roleFor_199f3cada03f_2 true true true "企业" = none := by decide

/- 《黑龙江省文明单位建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816e7327db016e7d668ee8101e
原文节选
第五条（节选）　企业、事业单位
按并列称谓核对人员和机关范围
-/
def participants_199f3cada03f_5 : List String := ["企业", "事业单位"]
def inClass_199f3cada03f_5 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_199f3cada03f_5)
def roleFor_199f3cada03f_5 (p q e : Bool) (cat : String) : Option String :=
  if inClass_199f3cada03f_5 p q e cat then some "原文并列范围" else none
theorem rule_199f3cada03f_5 (p q e : Bool) (cat : String) :
    roleFor_199f3cada03f_5 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_199f3cada03f_5 := by
  simp [roleFor_199f3cada03f_5, inClass_199f3cada03f_5, and_assoc]
example : roleFor_199f3cada03f_5 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_199f3cada03f_5 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_199f3cada03f_5 true true false "未列入的其他类别" = none := by decide
example : roleFor_199f3cada03f_5 true false false "企业" = none := by decide
example : roleFor_199f3cada03f_5 true true true "企业" = none := by decide

/- 《黑龙江省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb46c0010216
原文节选
第九条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_ca5fde6b4452_9 : List String := ["单位", "个人"]
def inClass_ca5fde6b4452_9 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_ca5fde6b4452_9)
def roleFor_ca5fde6b4452_9 (p q e : Bool) (cat : String) : Option String :=
  if inClass_ca5fde6b4452_9 p q e cat then some "原文并列范围" else none
theorem rule_ca5fde6b4452_9 (p q e : Bool) (cat : String) :
    roleFor_ca5fde6b4452_9 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_ca5fde6b4452_9 := by
  simp [roleFor_ca5fde6b4452_9, inClass_ca5fde6b4452_9, and_assoc]
example : roleFor_ca5fde6b4452_9 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_ca5fde6b4452_9 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_ca5fde6b4452_9 true true false "未列入的其他类别" = none := by decide
example : roleFor_ca5fde6b4452_9 true false false "单位" = none := by decide
example : roleFor_ca5fde6b4452_9 true true true "单位" = none := by decide

/- 《黑龙江省献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec070c2f87d04
原文节选
第十五条（节选）　企业事业单位
按并列称谓核对人员和机关范围
-/
def participants_0bad8bc0616e_15 : List String := ["企业", "事业单位"]
def inClass_0bad8bc0616e_15 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_0bad8bc0616e_15)
def roleFor_0bad8bc0616e_15 (p q e : Bool) (cat : String) : Option String :=
  if inClass_0bad8bc0616e_15 p q e cat then some "原文并列范围" else none
theorem rule_0bad8bc0616e_15 (p q e : Bool) (cat : String) :
    roleFor_0bad8bc0616e_15 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_0bad8bc0616e_15 := by
  simp [roleFor_0bad8bc0616e_15, inClass_0bad8bc0616e_15, and_assoc]
example : roleFor_0bad8bc0616e_15 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_0bad8bc0616e_15 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_0bad8bc0616e_15 true true false "未列入的其他类别" = none := by decide
example : roleFor_0bad8bc0616e_15 true false false "企业" = none := by decide
example : roleFor_0bad8bc0616e_15 true true true "企业" = none := by decide

end LocalLaw.Supplement
