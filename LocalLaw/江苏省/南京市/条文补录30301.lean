import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《南京市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83f772779
原文节选
第七条（节选）　单位和个人不得
地方分句所列主体与事项类别
-/
def participants_7856588b0f28_7 : List String := ["单位", "个人"]
def inClass_7856588b0f28_7 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_7856588b0f28_7)
def roleFor_7856588b0f28_7 (p q e : Bool) (cat : String) : Option String :=
  if inClass_7856588b0f28_7 p q e cat then some "禁止事项" else none
theorem rule_7856588b0f28_7 (p q e : Bool) (cat : String) :
    roleFor_7856588b0f28_7 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_7856588b0f28_7 := by
  simp [roleFor_7856588b0f28_7, inClass_7856588b0f28_7, and_assoc]
example : roleFor_7856588b0f28_7 true true false "单位" = some "禁止事项" := by decide
example : roleFor_7856588b0f28_7 true true false "个人" = some "禁止事项" := by decide
example : roleFor_7856588b0f28_7 true true false "未列入的其他类别" = none := by decide
example : roleFor_7856588b0f28_7 true false false "单位" = none := by decide
example : roleFor_7856588b0f28_7 true true true "单位" = none := by decide

/- 《南京市动物重大疫病免疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83b512775
原文节选
第五条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_7d869faea8dd_5 : List String := ["单位", "个人"]
def inClass_7d869faea8dd_5 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_7d869faea8dd_5)
def roleFor_7d869faea8dd_5 (p q e : Bool) (cat : String) : Option String :=
  if inClass_7d869faea8dd_5 p q e cat then some "原文并列范围" else none
theorem rule_7d869faea8dd_5 (p q e : Bool) (cat : String) :
    roleFor_7d869faea8dd_5 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_7d869faea8dd_5 := by
  simp [roleFor_7d869faea8dd_5, inClass_7d869faea8dd_5, and_assoc]
example : roleFor_7d869faea8dd_5 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_7d869faea8dd_5 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_7d869faea8dd_5 true true false "未列入的其他类别" = none := by decide
example : roleFor_7d869faea8dd_5 true false false "单位" = none := by decide
example : roleFor_7d869faea8dd_5 true true true "单位" = none := by decide

/- 《南京市动物重大疫病免疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83b512775
原文节选
第十八条（节选）　单位和个人不得
地方分句所列主体与事项类别
-/
def participants_7d869faea8dd_18 : List String := ["单位", "个人"]
def inClass_7d869faea8dd_18 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_7d869faea8dd_18)
def roleFor_7d869faea8dd_18 (p q e : Bool) (cat : String) : Option String :=
  if inClass_7d869faea8dd_18 p q e cat then some "禁止事项" else none
theorem rule_7d869faea8dd_18 (p q e : Bool) (cat : String) :
    roleFor_7d869faea8dd_18 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_7d869faea8dd_18 := by
  simp [roleFor_7d869faea8dd_18, inClass_7d869faea8dd_18, and_assoc]
example : roleFor_7d869faea8dd_18 true true false "单位" = some "禁止事项" := by decide
example : roleFor_7d869faea8dd_18 true true false "个人" = some "禁止事项" := by decide
example : roleFor_7d869faea8dd_18 true true false "未列入的其他类别" = none := by decide
example : roleFor_7d869faea8dd_18 true false false "单位" = none := by decide
example : roleFor_7d869faea8dd_18 true true true "单位" = none := by decide

/- 《南京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018929165ced45c4
原文节选
第二十七条（节选）　市、区人民政府
按并列称谓核对人员和机关范围
-/
def participants_6ccc1caf355f_27 : List String := ["市人民政府", "区人民政府"]
def inClass_6ccc1caf355f_27 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_6ccc1caf355f_27)
def roleFor_6ccc1caf355f_27 (p q e : Bool) (cat : String) : Option String :=
  if inClass_6ccc1caf355f_27 p q e cat then some "原文并列范围" else none
theorem rule_6ccc1caf355f_27 (p q e : Bool) (cat : String) :
    roleFor_6ccc1caf355f_27 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_6ccc1caf355f_27 := by
  simp [roleFor_6ccc1caf355f_27, inClass_6ccc1caf355f_27, and_assoc]
example : roleFor_6ccc1caf355f_27 true true false "市人民政府" = some "原文并列范围" := by decide
example : roleFor_6ccc1caf355f_27 true true false "区人民政府" = some "原文并列范围" := by decide
example : roleFor_6ccc1caf355f_27 true true false "未列入的其他类别" = none := by decide
example : roleFor_6ccc1caf355f_27 true false false "市人民政府" = none := by decide
example : roleFor_6ccc1caf355f_27 true true true "市人民政府" = none := by decide

/- 《南京市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf32f80f15
原文节选
第十五条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_da3237635d9a_15 : List String := ["单位", "个人"]
def inClass_da3237635d9a_15 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_da3237635d9a_15)
def roleFor_da3237635d9a_15 (p q e : Bool) (cat : String) : Option String :=
  if inClass_da3237635d9a_15 p q e cat then some "原文并列范围" else none
theorem rule_da3237635d9a_15 (p q e : Bool) (cat : String) :
    roleFor_da3237635d9a_15 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_da3237635d9a_15 := by
  simp [roleFor_da3237635d9a_15, inClass_da3237635d9a_15, and_assoc]
example : roleFor_da3237635d9a_15 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_da3237635d9a_15 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_da3237635d9a_15 true true false "未列入的其他类别" = none := by decide
example : roleFor_da3237635d9a_15 true false false "单位" = none := by decide
example : roleFor_da3237635d9a_15 true true true "单位" = none := by decide

/- 《南京市水库保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c5fbc815134
原文节选
第六条（节选）　市、区人民政府
按并列称谓核对人员和机关范围
-/
def participants_92795730f937_6 : List String := ["市人民政府", "区人民政府"]
def inClass_92795730f937_6 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_92795730f937_6)
def roleFor_92795730f937_6 (p q e : Bool) (cat : String) : Option String :=
  if inClass_92795730f937_6 p q e cat then some "原文并列范围" else none
theorem rule_92795730f937_6 (p q e : Bool) (cat : String) :
    roleFor_92795730f937_6 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_92795730f937_6 := by
  simp [roleFor_92795730f937_6, inClass_92795730f937_6, and_assoc]
example : roleFor_92795730f937_6 true true false "市人民政府" = some "原文并列范围" := by decide
example : roleFor_92795730f937_6 true true false "区人民政府" = some "原文并列范围" := by decide
example : roleFor_92795730f937_6 true true false "未列入的其他类别" = none := by decide
example : roleFor_92795730f937_6 true false false "市人民政府" = none := by decide
example : roleFor_92795730f937_6 true true true "市人民政府" = none := by decide

/- 《南京市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc43434d21d07
原文节选
第二十九条（节选）　企业事业单位
按并列称谓核对人员和机关范围
-/
def participants_3287e27298cb_29 : List String := ["企业", "事业单位"]
def inClass_3287e27298cb_29 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_3287e27298cb_29)
def roleFor_3287e27298cb_29 (p q e : Bool) (cat : String) : Option String :=
  if inClass_3287e27298cb_29 p q e cat then some "原文并列范围" else none
theorem rule_3287e27298cb_29 (p q e : Bool) (cat : String) :
    roleFor_3287e27298cb_29 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_3287e27298cb_29 := by
  simp [roleFor_3287e27298cb_29, inClass_3287e27298cb_29, and_assoc]
example : roleFor_3287e27298cb_29 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_3287e27298cb_29 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_3287e27298cb_29 true true false "未列入的其他类别" = none := by decide
example : roleFor_3287e27298cb_29 true false false "企业" = none := by decide
example : roleFor_3287e27298cb_29 true true true "企业" = none := by decide

end LocalLaw.Supplement
