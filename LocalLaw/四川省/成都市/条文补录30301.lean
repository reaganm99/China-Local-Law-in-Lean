import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《成都市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db93463434d14
原文节选
第七条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_8b551e7085db_7 : List String := ["单位", "个人"]
def inClass_8b551e7085db_7 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_8b551e7085db_7)
def roleFor_8b551e7085db_7 (p q e : Bool) (cat : String) : Option String :=
  if inClass_8b551e7085db_7 p q e cat then some "原文并列范围" else none
theorem rule_8b551e7085db_7 (p q e : Bool) (cat : String) :
    roleFor_8b551e7085db_7 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_8b551e7085db_7 := by
  simp [roleFor_8b551e7085db_7, inClass_8b551e7085db_7, and_assoc]
example : roleFor_8b551e7085db_7 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_8b551e7085db_7 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_8b551e7085db_7 true true false "未列入的其他类别" = none := by decide
example : roleFor_8b551e7085db_7 true false false "单位" = none := by decide
example : roleFor_8b551e7085db_7 true true true "单位" = none := by decide

/- 《成都市环城生态区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139e755032518
原文节选
第三十三条（节选）　单位和个人不得
地方分句所列主体与事项类别
-/
def participants_ab30fc61aa5b_33 : List String := ["单位", "个人"]
def inClass_ab30fc61aa5b_33 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_ab30fc61aa5b_33)
def roleFor_ab30fc61aa5b_33 (p q e : Bool) (cat : String) : Option String :=
  if inClass_ab30fc61aa5b_33 p q e cat then some "禁止事项" else none
theorem rule_ab30fc61aa5b_33 (p q e : Bool) (cat : String) :
    roleFor_ab30fc61aa5b_33 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_ab30fc61aa5b_33 := by
  simp [roleFor_ab30fc61aa5b_33, inClass_ab30fc61aa5b_33, and_assoc]
example : roleFor_ab30fc61aa5b_33 true true false "单位" = some "禁止事项" := by decide
example : roleFor_ab30fc61aa5b_33 true true false "个人" = some "禁止事项" := by decide
example : roleFor_ab30fc61aa5b_33 true true false "未列入的其他类别" = none := by decide
example : roleFor_ab30fc61aa5b_33 true false false "单位" = none := by decide
example : roleFor_ab30fc61aa5b_33 true true true "单位" = none := by decide

/- 《成都市计量管理监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288279763b75
原文节选
第六条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_0cf9e7f12707_6 : List String := ["单位", "个人"]
def inClass_0cf9e7f12707_6 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_0cf9e7f12707_6)
def roleFor_0cf9e7f12707_6 (p q e : Bool) (cat : String) : Option String :=
  if inClass_0cf9e7f12707_6 p q e cat then some "原文并列范围" else none
theorem rule_0cf9e7f12707_6 (p q e : Bool) (cat : String) :
    roleFor_0cf9e7f12707_6 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_0cf9e7f12707_6 := by
  simp [roleFor_0cf9e7f12707_6, inClass_0cf9e7f12707_6, and_assoc]
example : roleFor_0cf9e7f12707_6 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_0cf9e7f12707_6 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_0cf9e7f12707_6 true true false "未列入的其他类别" = none := by decide
example : roleFor_0cf9e7f12707_6 true false false "单位" = none := by decide
example : roleFor_0cf9e7f12707_6 true true true "单位" = none := by decide

end LocalLaw.Supplement
