import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《银川市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166512df75502a1
原文节选
第十一条（节选）　单位和个人不得
地方分句所列主体与事项类别
-/
def participants_5d1210f9f77a_11 : List String := ["单位", "个人"]
def inClass_5d1210f9f77a_11 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_5d1210f9f77a_11)
def roleFor_5d1210f9f77a_11 (p q e : Bool) (cat : String) : Option String :=
  if inClass_5d1210f9f77a_11 p q e cat then some "禁止事项" else none
theorem rule_5d1210f9f77a_11 (p q e : Bool) (cat : String) :
    roleFor_5d1210f9f77a_11 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_5d1210f9f77a_11 := by
  simp [roleFor_5d1210f9f77a_11, inClass_5d1210f9f77a_11, and_assoc]
example : roleFor_5d1210f9f77a_11 true true false "单位" = some "禁止事项" := by decide
example : roleFor_5d1210f9f77a_11 true true false "个人" = some "禁止事项" := by decide
example : roleFor_5d1210f9f77a_11 true true false "未列入的其他类别" = none := by decide
example : roleFor_5d1210f9f77a_11 true false false "单位" = none := by decide
example : roleFor_5d1210f9f77a_11 true true true "单位" = none := by decide

end LocalLaw.Supplement
