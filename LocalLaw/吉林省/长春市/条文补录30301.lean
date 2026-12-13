import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《长春市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b2e8d34b72
原文节选
第二十四条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_08b28a7c83e7_24 : List String := ["单位", "个人"]
def inClass_08b28a7c83e7_24 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_08b28a7c83e7_24)
def roleFor_08b28a7c83e7_24 (p q e : Bool) (cat : String) : Option String :=
  if inClass_08b28a7c83e7_24 p q e cat then some "原文并列范围" else none
theorem rule_08b28a7c83e7_24 (p q e : Bool) (cat : String) :
    roleFor_08b28a7c83e7_24 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_08b28a7c83e7_24 := by
  simp [roleFor_08b28a7c83e7_24, inClass_08b28a7c83e7_24, and_assoc]
example : roleFor_08b28a7c83e7_24 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_08b28a7c83e7_24 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_08b28a7c83e7_24 true true false "未列入的其他类别" = none := by decide
example : roleFor_08b28a7c83e7_24 true false false "单位" = none := by decide
example : roleFor_08b28a7c83e7_24 true true true "单位" = none := by decide

/- 《长春市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101812380c6742232
原文节选
第七十二条（节选）　单位和个人承担
地方分句所列主体与事项类别
-/
def participants_61cff7ee9619_72 : List String := ["单位", "个人"]
def inClass_61cff7ee9619_72 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_61cff7ee9619_72)
def roleFor_61cff7ee9619_72 (p q e : Bool) (cat : String) : Option String :=
  if inClass_61cff7ee9619_72 p q e cat then some "承担事项" else none
theorem rule_61cff7ee9619_72 (p q e : Bool) (cat : String) :
    roleFor_61cff7ee9619_72 p q e cat = some "承担事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_61cff7ee9619_72 := by
  simp [roleFor_61cff7ee9619_72, inClass_61cff7ee9619_72, and_assoc]
example : roleFor_61cff7ee9619_72 true true false "单位" = some "承担事项" := by decide
example : roleFor_61cff7ee9619_72 true true false "个人" = some "承担事项" := by decide
example : roleFor_61cff7ee9619_72 true true false "未列入的其他类别" = none := by decide
example : roleFor_61cff7ee9619_72 true false false "单位" = none := by decide
example : roleFor_61cff7ee9619_72 true true true "单位" = none := by decide

end LocalLaw.Supplement
