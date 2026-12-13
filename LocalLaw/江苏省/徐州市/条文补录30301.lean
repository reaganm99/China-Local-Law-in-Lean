import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《徐州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef931600a92
原文节选
第二十条（节选）　单位和个人不得
地方分句所列主体与事项类别
-/
def participants_8d4a2f4ec2d1_20 : List String := ["单位", "个人"]
def inClass_8d4a2f4ec2d1_20 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_8d4a2f4ec2d1_20)
def roleFor_8d4a2f4ec2d1_20 (p q e : Bool) (cat : String) : Option String :=
  if inClass_8d4a2f4ec2d1_20 p q e cat then some "禁止事项" else none
theorem rule_8d4a2f4ec2d1_20 (p q e : Bool) (cat : String) :
    roleFor_8d4a2f4ec2d1_20 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_8d4a2f4ec2d1_20 := by
  simp [roleFor_8d4a2f4ec2d1_20, inClass_8d4a2f4ec2d1_20, and_assoc]
example : roleFor_8d4a2f4ec2d1_20 true true false "单位" = some "禁止事项" := by decide
example : roleFor_8d4a2f4ec2d1_20 true true false "个人" = some "禁止事项" := by decide
example : roleFor_8d4a2f4ec2d1_20 true true false "未列入的其他类别" = none := by decide
example : roleFor_8d4a2f4ec2d1_20 true false false "单位" = none := by decide
example : roleFor_8d4a2f4ec2d1_20 true true true "单位" = none := by decide

/- 《徐州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807098530f5c
原文节选
第三十八条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_daf7360b461e_38 : List String := ["单位", "个人"]
def inClass_daf7360b461e_38 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_daf7360b461e_38)
def roleFor_daf7360b461e_38 (p q e : Bool) (cat : String) : Option String :=
  if inClass_daf7360b461e_38 p q e cat then some "原文并列范围" else none
theorem rule_daf7360b461e_38 (p q e : Bool) (cat : String) :
    roleFor_daf7360b461e_38 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_daf7360b461e_38 := by
  simp [roleFor_daf7360b461e_38, inClass_daf7360b461e_38, and_assoc]
example : roleFor_daf7360b461e_38 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_daf7360b461e_38 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_daf7360b461e_38 true true false "未列入的其他类别" = none := by decide
example : roleFor_daf7360b461e_38 true false false "单位" = none := by decide
example : roleFor_daf7360b461e_38 true true true "单位" = none := by decide

/- 《徐州市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef12cb50a37
原文节选
第四十八条（节选）　人民政府、人民法院、人民检察院履行
地方分句所列主体与事项类别
-/
def participants_a94ebaa7eec6_48 : List String := ["人民政府", "人民法院", "人民检察院"]
def inClass_a94ebaa7eec6_48 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_a94ebaa7eec6_48)
def roleFor_a94ebaa7eec6_48 (p q e : Bool) (cat : String) : Option String :=
  if inClass_a94ebaa7eec6_48 p q e cat then some "履行事项" else none
theorem rule_a94ebaa7eec6_48 (p q e : Bool) (cat : String) :
    roleFor_a94ebaa7eec6_48 p q e cat = some "履行事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_a94ebaa7eec6_48 := by
  simp [roleFor_a94ebaa7eec6_48, inClass_a94ebaa7eec6_48, and_assoc]
example : roleFor_a94ebaa7eec6_48 true true false "人民政府" = some "履行事项" := by decide
example : roleFor_a94ebaa7eec6_48 true true false "人民检察院" = some "履行事项" := by decide
example : roleFor_a94ebaa7eec6_48 true true false "未列入的其他类别" = none := by decide
example : roleFor_a94ebaa7eec6_48 true false false "人民政府" = none := by decide
example : roleFor_a94ebaa7eec6_48 true true true "人民政府" = none := by decide

end LocalLaw.Supplement
