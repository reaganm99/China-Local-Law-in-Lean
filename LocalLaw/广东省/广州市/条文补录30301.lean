import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《广州市烟花爆竹安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176219334634cb6
原文节选
第六条（节选）　禁止任何单位和个人
地方分句所列主体与事项类别
-/
def participants_f869bbc21598_6 : List String := ["单位", "个人"]
def inClass_f869bbc21598_6 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_f869bbc21598_6)
def roleFor_f869bbc21598_6 (p q e : Bool) (cat : String) : Option String :=
  if inClass_f869bbc21598_6 p q e cat then some "禁止事项" else none
theorem rule_f869bbc21598_6 (p q e : Bool) (cat : String) :
    roleFor_f869bbc21598_6 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_f869bbc21598_6 := by
  simp [roleFor_f869bbc21598_6, inClass_f869bbc21598_6, and_assoc]
example : roleFor_f869bbc21598_6 true true false "单位" = some "禁止事项" := by decide
example : roleFor_f869bbc21598_6 true true false "个人" = some "禁止事项" := by decide
example : roleFor_f869bbc21598_6 true true false "未列入的其他类别" = none := by decide
example : roleFor_f869bbc21598_6 true false false "单位" = none := by decide
example : roleFor_f869bbc21598_6 true true true "单位" = none := by decide

/- 《广州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cac2fea377a
原文节选
第十八条（节选）　单位或者个人
按并列称谓核对人员和机关范围
-/
def participants_0297df22a88d_18 : List String := ["单位", "个人"]
def inClass_0297df22a88d_18 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_0297df22a88d_18)
def roleFor_0297df22a88d_18 (p q e : Bool) (cat : String) : Option String :=
  if inClass_0297df22a88d_18 p q e cat then some "原文并列范围" else none
theorem rule_0297df22a88d_18 (p q e : Bool) (cat : String) :
    roleFor_0297df22a88d_18 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_0297df22a88d_18 := by
  simp [roleFor_0297df22a88d_18, inClass_0297df22a88d_18, and_assoc]
example : roleFor_0297df22a88d_18 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_0297df22a88d_18 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_0297df22a88d_18 true true false "未列入的其他类别" = none := by decide
example : roleFor_0297df22a88d_18 true false false "单位" = none := by decide
example : roleFor_0297df22a88d_18 true true true "单位" = none := by decide

end LocalLaw.Supplement
