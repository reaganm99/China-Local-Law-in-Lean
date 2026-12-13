import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区公共卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39bb2a9f0345
原文节选
第二十五条（节选）　公民、法人和其他组织
按并列称谓核对人员和机关范围
-/
def participants_fe6b5380da82_25 : List String := ["公民", "法人", "其他组织"]
def inClass_fe6b5380da82_25 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_fe6b5380da82_25)
def roleFor_fe6b5380da82_25 (p q e : Bool) (cat : String) : Option String :=
  if inClass_fe6b5380da82_25 p q e cat then some "原文并列范围" else none
theorem rule_fe6b5380da82_25 (p q e : Bool) (cat : String) :
    roleFor_fe6b5380da82_25 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_fe6b5380da82_25 := by
  simp [roleFor_fe6b5380da82_25, inClass_fe6b5380da82_25, and_assoc]
example : roleFor_fe6b5380da82_25 true true false "公民" = some "原文并列范围" := by decide
example : roleFor_fe6b5380da82_25 true true false "其他组织" = some "原文并列范围" := by decide
example : roleFor_fe6b5380da82_25 true true false "未列入的其他类别" = none := by decide
example : roleFor_fe6b5380da82_25 true false false "公民" = none := by decide
example : roleFor_fe6b5380da82_25 true true true "公民" = none := by decide

/- 《宁夏回族自治区公共卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39bb2a9f0345
原文节选
第二十六条（节选）　公民、法人和其他组织
按并列称谓核对人员和机关范围
-/
def participants_fe6b5380da82_26 : List String := ["公民", "法人", "其他组织"]
def inClass_fe6b5380da82_26 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_fe6b5380da82_26)
def roleFor_fe6b5380da82_26 (p q e : Bool) (cat : String) : Option String :=
  if inClass_fe6b5380da82_26 p q e cat then some "原文并列范围" else none
theorem rule_fe6b5380da82_26 (p q e : Bool) (cat : String) :
    roleFor_fe6b5380da82_26 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_fe6b5380da82_26 := by
  simp [roleFor_fe6b5380da82_26, inClass_fe6b5380da82_26, and_assoc]
example : roleFor_fe6b5380da82_26 true true false "公民" = some "原文并列范围" := by decide
example : roleFor_fe6b5380da82_26 true true false "其他组织" = some "原文并列范围" := by decide
example : roleFor_fe6b5380da82_26 true true false "未列入的其他类别" = none := by decide
example : roleFor_fe6b5380da82_26 true false false "公民" = none := by decide
example : roleFor_fe6b5380da82_26 true true true "公民" = none := by decide

end LocalLaw.Supplement
