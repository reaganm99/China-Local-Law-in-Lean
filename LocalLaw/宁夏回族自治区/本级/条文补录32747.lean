import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区地名条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d63af51537
原文节选
第二十八条（节选）　单位和个人不得
地方分句所列主体与事项类别
-/
def participants_0397479e945d_28 : List String := ["单位", "个人"]
def inClass_0397479e945d_28 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_0397479e945d_28)
def roleFor_0397479e945d_28 (p q e : Bool) (cat : String) : Option String :=
  if inClass_0397479e945d_28 p q e cat then some "禁止事项" else none
theorem rule_0397479e945d_28 (p q e : Bool) (cat : String) :
    roleFor_0397479e945d_28 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_0397479e945d_28 := by
  simp [roleFor_0397479e945d_28, inClass_0397479e945d_28, and_assoc]
example : roleFor_0397479e945d_28 true true false "单位" = some "禁止事项" := by decide
example : roleFor_0397479e945d_28 true true false "个人" = some "禁止事项" := by decide
example : roleFor_0397479e945d_28 true true false "未列入的其他类别" = none := by decide
example : roleFor_0397479e945d_28 true false false "单位" = none := by decide
example : roleFor_0397479e945d_28 true true true "单位" = none := by decide

end LocalLaw.Supplement
