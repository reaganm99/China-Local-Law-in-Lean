import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《云南省动物防疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca750c0afc
原文节选
第二十八条（节选）　单位和个人，应当
地方分句所列主体与事项类别
-/
def participants_423421a802a5_28 : List String := ["单位", "个人"]
def inClass_423421a802a5_28 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_423421a802a5_28)
def roleFor_423421a802a5_28 (p q e : Bool) (cat : String) : Option String :=
  if inClass_423421a802a5_28 p q e cat then some "应办事项" else none
theorem rule_423421a802a5_28 (p q e : Bool) (cat : String) :
    roleFor_423421a802a5_28 p q e cat = some "应办事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_423421a802a5_28 := by
  simp [roleFor_423421a802a5_28, inClass_423421a802a5_28, and_assoc]
example : roleFor_423421a802a5_28 true true false "单位" = some "应办事项" := by decide
example : roleFor_423421a802a5_28 true true false "个人" = some "应办事项" := by decide
example : roleFor_423421a802a5_28 true true false "未列入的其他类别" = none := by decide
example : roleFor_423421a802a5_28 true false false "单位" = none := by decide
example : roleFor_423421a802a5_28 true true true "单位" = none := by decide

/- 《云南省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017682e09ecf0ed9
原文节选
第二十五条（节选）　居民委员会、村民委员会
按并列称谓核对人员和机关范围
-/
def participants_169c35ea7c19_25 : List String := ["村民委员会", "居民委员会"]
def inClass_169c35ea7c19_25 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_169c35ea7c19_25)
def roleFor_169c35ea7c19_25 (p q e : Bool) (cat : String) : Option String :=
  if inClass_169c35ea7c19_25 p q e cat then some "原文并列范围" else none
theorem rule_169c35ea7c19_25 (p q e : Bool) (cat : String) :
    roleFor_169c35ea7c19_25 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_169c35ea7c19_25 := by
  simp [roleFor_169c35ea7c19_25, inClass_169c35ea7c19_25, and_assoc]
example : roleFor_169c35ea7c19_25 true true false "村民委员会" = some "原文并列范围" := by decide
example : roleFor_169c35ea7c19_25 true true false "居民委员会" = some "原文并列范围" := by decide
example : roleFor_169c35ea7c19_25 true true false "未列入的其他类别" = none := by decide
example : roleFor_169c35ea7c19_25 true false false "村民委员会" = none := by decide
example : roleFor_169c35ea7c19_25 true true true "村民委员会" = none := by decide

/- 《云南省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192940b6a7d3a87
原文节选
第十条（节选）　单位和个人，应当
地方分句所列主体与事项类别
-/
def participants_401aef5601ea_10 : List String := ["单位", "个人"]
def inClass_401aef5601ea_10 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_401aef5601ea_10)
def roleFor_401aef5601ea_10 (p q e : Bool) (cat : String) : Option String :=
  if inClass_401aef5601ea_10 p q e cat then some "应办事项" else none
theorem rule_401aef5601ea_10 (p q e : Bool) (cat : String) :
    roleFor_401aef5601ea_10 p q e cat = some "应办事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_401aef5601ea_10 := by
  simp [roleFor_401aef5601ea_10, inClass_401aef5601ea_10, and_assoc]
example : roleFor_401aef5601ea_10 true true false "单位" = some "应办事项" := by decide
example : roleFor_401aef5601ea_10 true true false "个人" = some "应办事项" := by decide
example : roleFor_401aef5601ea_10 true true false "未列入的其他类别" = none := by decide
example : roleFor_401aef5601ea_10 true false false "单位" = none := by decide
example : roleFor_401aef5601ea_10 true true true "单位" = none := by decide

/- 《云南省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192940b6a7d3a87
原文节选
第十六条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_401aef5601ea_16 : List String := ["单位", "个人"]
def inClass_401aef5601ea_16 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_401aef5601ea_16)
def roleFor_401aef5601ea_16 (p q e : Bool) (cat : String) : Option String :=
  if inClass_401aef5601ea_16 p q e cat then some "原文并列范围" else none
theorem rule_401aef5601ea_16 (p q e : Bool) (cat : String) :
    roleFor_401aef5601ea_16 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_401aef5601ea_16 := by
  simp [roleFor_401aef5601ea_16, inClass_401aef5601ea_16, and_assoc]
example : roleFor_401aef5601ea_16 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_401aef5601ea_16 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_401aef5601ea_16 true true false "未列入的其他类别" = none := by decide
example : roleFor_401aef5601ea_16 true false false "单位" = none := by decide
example : roleFor_401aef5601ea_16 true true true "单位" = none := by decide

/- 《云南省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192940b6a7d3a87
原文节选
第十八条（节选）　单位和个人，应当
地方分句所列主体与事项类别
-/
def participants_401aef5601ea_18 : List String := ["单位", "个人"]
def inClass_401aef5601ea_18 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_401aef5601ea_18)
def roleFor_401aef5601ea_18 (p q e : Bool) (cat : String) : Option String :=
  if inClass_401aef5601ea_18 p q e cat then some "应办事项" else none
theorem rule_401aef5601ea_18 (p q e : Bool) (cat : String) :
    roleFor_401aef5601ea_18 p q e cat = some "应办事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_401aef5601ea_18 := by
  simp [roleFor_401aef5601ea_18, inClass_401aef5601ea_18, and_assoc]
example : roleFor_401aef5601ea_18 true true false "单位" = some "应办事项" := by decide
example : roleFor_401aef5601ea_18 true true false "个人" = some "应办事项" := by decide
example : roleFor_401aef5601ea_18 true true false "未列入的其他类别" = none := by decide
example : roleFor_401aef5601ea_18 true false false "单位" = none := by decide
example : roleFor_401aef5601ea_18 true true true "单位" = none := by decide

/- 《云南省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192940b6a7d3a87
原文节选
第二十条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_401aef5601ea_20 : List String := ["单位", "个人"]
def inClass_401aef5601ea_20 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_401aef5601ea_20)
def roleFor_401aef5601ea_20 (p q e : Bool) (cat : String) : Option String :=
  if inClass_401aef5601ea_20 p q e cat then some "原文并列范围" else none
theorem rule_401aef5601ea_20 (p q e : Bool) (cat : String) :
    roleFor_401aef5601ea_20 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_401aef5601ea_20 := by
  simp [roleFor_401aef5601ea_20, inClass_401aef5601ea_20, and_assoc]
example : roleFor_401aef5601ea_20 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_401aef5601ea_20 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_401aef5601ea_20 true true false "未列入的其他类别" = none := by decide
example : roleFor_401aef5601ea_20 true false false "单位" = none := by decide
example : roleFor_401aef5601ea_20 true true true "单位" = none := by decide

/- 《云南省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192940b6a7d3a87
原文节选
第二十五条（节选）　单位和个人，应当
地方分句所列主体与事项类别
-/
def participants_401aef5601ea_25 : List String := ["单位", "个人"]
def inClass_401aef5601ea_25 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_401aef5601ea_25)
def roleFor_401aef5601ea_25 (p q e : Bool) (cat : String) : Option String :=
  if inClass_401aef5601ea_25 p q e cat then some "应办事项" else none
theorem rule_401aef5601ea_25 (p q e : Bool) (cat : String) :
    roleFor_401aef5601ea_25 p q e cat = some "应办事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_401aef5601ea_25 := by
  simp [roleFor_401aef5601ea_25, inClass_401aef5601ea_25, and_assoc]
example : roleFor_401aef5601ea_25 true true false "单位" = some "应办事项" := by decide
example : roleFor_401aef5601ea_25 true true false "个人" = some "应办事项" := by decide
example : roleFor_401aef5601ea_25 true true false "未列入的其他类别" = none := by decide
example : roleFor_401aef5601ea_25 true false false "单位" = none := by decide
example : roleFor_401aef5601ea_25 true true true "单位" = none := by decide

/- 《云南省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192940b6a7d3a87
原文节选
第二十八条（节选）　单位和个人，应当
地方分句所列主体与事项类别
-/
def participants_401aef5601ea_28 : List String := ["单位", "个人"]
def inClass_401aef5601ea_28 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_401aef5601ea_28)
def roleFor_401aef5601ea_28 (p q e : Bool) (cat : String) : Option String :=
  if inClass_401aef5601ea_28 p q e cat then some "应办事项" else none
theorem rule_401aef5601ea_28 (p q e : Bool) (cat : String) :
    roleFor_401aef5601ea_28 p q e cat = some "应办事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_401aef5601ea_28 := by
  simp [roleFor_401aef5601ea_28, inClass_401aef5601ea_28, and_assoc]
example : roleFor_401aef5601ea_28 true true false "单位" = some "应办事项" := by decide
example : roleFor_401aef5601ea_28 true true false "个人" = some "应办事项" := by decide
example : roleFor_401aef5601ea_28 true true false "未列入的其他类别" = none := by decide
example : roleFor_401aef5601ea_28 true false false "单位" = none := by decide
example : roleFor_401aef5601ea_28 true true true "单位" = none := by decide

/- 《云南省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da00a118e7
原文节选
第七条（节选）　企业事业单位
按并列称谓核对人员和机关范围
-/
def participants_1b19e59470e3_7 : List String := ["企业", "事业单位"]
def inClass_1b19e59470e3_7 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_1b19e59470e3_7)
def roleFor_1b19e59470e3_7 (p q e : Bool) (cat : String) : Option String :=
  if inClass_1b19e59470e3_7 p q e cat then some "原文并列范围" else none
theorem rule_1b19e59470e3_7 (p q e : Bool) (cat : String) :
    roleFor_1b19e59470e3_7 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_1b19e59470e3_7 := by
  simp [roleFor_1b19e59470e3_7, inClass_1b19e59470e3_7, and_assoc]
example : roleFor_1b19e59470e3_7 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_1b19e59470e3_7 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_1b19e59470e3_7 true true false "未列入的其他类别" = none := by decide
example : roleFor_1b19e59470e3_7 true false false "企业" = none := by decide
example : roleFor_1b19e59470e3_7 true true true "企业" = none := by decide

/- 《云南省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019addde29743146
原文节选
第三十一条（节选）　企业事业单位
按并列称谓核对人员和机关范围
-/
def participants_88ed7bdd31cf_31 : List String := ["企业", "事业单位"]
def inClass_88ed7bdd31cf_31 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_88ed7bdd31cf_31)
def roleFor_88ed7bdd31cf_31 (p q e : Bool) (cat : String) : Option String :=
  if inClass_88ed7bdd31cf_31 p q e cat then some "原文并列范围" else none
theorem rule_88ed7bdd31cf_31 (p q e : Bool) (cat : String) :
    roleFor_88ed7bdd31cf_31 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_88ed7bdd31cf_31 := by
  simp [roleFor_88ed7bdd31cf_31, inClass_88ed7bdd31cf_31, and_assoc]
example : roleFor_88ed7bdd31cf_31 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_88ed7bdd31cf_31 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_88ed7bdd31cf_31 true true false "未列入的其他类别" = none := by decide
example : roleFor_88ed7bdd31cf_31 true false false "企业" = none := by decide
example : roleFor_88ed7bdd31cf_31 true true true "企业" = none := by decide

/- 《云南省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1380fabe50f34
原文节选
第三十六条（节选）　单位和个人，应当
地方分句所列主体与事项类别
-/
def participants_7c44ac69deaa_36 : List String := ["单位", "个人"]
def inClass_7c44ac69deaa_36 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_7c44ac69deaa_36)
def roleFor_7c44ac69deaa_36 (p q e : Bool) (cat : String) : Option String :=
  if inClass_7c44ac69deaa_36 p q e cat then some "应办事项" else none
theorem rule_7c44ac69deaa_36 (p q e : Bool) (cat : String) :
    roleFor_7c44ac69deaa_36 p q e cat = some "应办事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_7c44ac69deaa_36 := by
  simp [roleFor_7c44ac69deaa_36, inClass_7c44ac69deaa_36, and_assoc]
example : roleFor_7c44ac69deaa_36 true true false "单位" = some "应办事项" := by decide
example : roleFor_7c44ac69deaa_36 true true false "个人" = some "应办事项" := by decide
example : roleFor_7c44ac69deaa_36 true true false "未列入的其他类别" = none := by decide
example : roleFor_7c44ac69deaa_36 true false false "单位" = none := by decide
example : roleFor_7c44ac69deaa_36 true true true "单位" = none := by decide

/- 《云南省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b886e9e87044
原文节选
第二十条（节选）　禁止任何单位和个人
地方分句所列主体与事项类别
-/
def participants_b5cedd6ce132_20 : List String := ["单位", "个人"]
def inClass_b5cedd6ce132_20 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_b5cedd6ce132_20)
def roleFor_b5cedd6ce132_20 (p q e : Bool) (cat : String) : Option String :=
  if inClass_b5cedd6ce132_20 p q e cat then some "禁止事项" else none
theorem rule_b5cedd6ce132_20 (p q e : Bool) (cat : String) :
    roleFor_b5cedd6ce132_20 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_b5cedd6ce132_20 := by
  simp [roleFor_b5cedd6ce132_20, inClass_b5cedd6ce132_20, and_assoc]
example : roleFor_b5cedd6ce132_20 true true false "单位" = some "禁止事项" := by decide
example : roleFor_b5cedd6ce132_20 true true false "个人" = some "禁止事项" := by decide
example : roleFor_b5cedd6ce132_20 true true false "未列入的其他类别" = none := by decide
example : roleFor_b5cedd6ce132_20 true false false "单位" = none := by decide
example : roleFor_b5cedd6ce132_20 true true true "单位" = none := by decide

/- 《云南省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d793751382dd7
原文节选
第五十一条（节选）　人民政府、人民法院、人民检察院履行
地方分句所列主体与事项类别
-/
def participants_107e7062defb_51 : List String := ["人民政府", "人民法院", "人民检察院"]
def inClass_107e7062defb_51 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_107e7062defb_51)
def roleFor_107e7062defb_51 (p q e : Bool) (cat : String) : Option String :=
  if inClass_107e7062defb_51 p q e cat then some "履行事项" else none
theorem rule_107e7062defb_51 (p q e : Bool) (cat : String) :
    roleFor_107e7062defb_51 p q e cat = some "履行事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_107e7062defb_51 := by
  simp [roleFor_107e7062defb_51, inClass_107e7062defb_51, and_assoc]
example : roleFor_107e7062defb_51 true true false "人民政府" = some "履行事项" := by decide
example : roleFor_107e7062defb_51 true true false "人民检察院" = some "履行事项" := by decide
example : roleFor_107e7062defb_51 true true false "未列入的其他类别" = none := by decide
example : roleFor_107e7062defb_51 true false false "人民政府" = none := by decide
example : roleFor_107e7062defb_51 true true true "人民政府" = none := by decide

/- 《云南省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da04e218eb
原文节选
第二条（节选）　企业事业单位
按并列称谓核对人员和机关范围
-/
def participants_38bcbcf0f3e8_2 : List String := ["企业", "事业单位"]
def inClass_38bcbcf0f3e8_2 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_38bcbcf0f3e8_2)
def roleFor_38bcbcf0f3e8_2 (p q e : Bool) (cat : String) : Option String :=
  if inClass_38bcbcf0f3e8_2 p q e cat then some "原文并列范围" else none
theorem rule_38bcbcf0f3e8_2 (p q e : Bool) (cat : String) :
    roleFor_38bcbcf0f3e8_2 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_38bcbcf0f3e8_2 := by
  simp [roleFor_38bcbcf0f3e8_2, inClass_38bcbcf0f3e8_2, and_assoc]
example : roleFor_38bcbcf0f3e8_2 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_38bcbcf0f3e8_2 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_38bcbcf0f3e8_2 true true false "未列入的其他类别" = none := by decide
example : roleFor_38bcbcf0f3e8_2 true false false "企业" = none := by decide
example : roleFor_38bcbcf0f3e8_2 true true true "企业" = none := by decide

/- 《云南省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929408b0a2310e
原文节选
第二条（节选）　单位和个人，必须
地方分句所列主体与事项类别
-/
def participants_517a249f2352_2 : List String := ["单位", "个人"]
def inClass_517a249f2352_2 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_517a249f2352_2)
def roleFor_517a249f2352_2 (p q e : Bool) (cat : String) : Option String :=
  if inClass_517a249f2352_2 p q e cat then some "必办事项" else none
theorem rule_517a249f2352_2 (p q e : Bool) (cat : String) :
    roleFor_517a249f2352_2 p q e cat = some "必办事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_517a249f2352_2 := by
  simp [roleFor_517a249f2352_2, inClass_517a249f2352_2, and_assoc]
example : roleFor_517a249f2352_2 true true false "单位" = some "必办事项" := by decide
example : roleFor_517a249f2352_2 true true false "个人" = some "必办事项" := by decide
example : roleFor_517a249f2352_2 true true false "未列入的其他类别" = none := by decide
example : roleFor_517a249f2352_2 true false false "单位" = none := by decide
example : roleFor_517a249f2352_2 true true true "单位" = none := by decide

end LocalLaw.Supplement
