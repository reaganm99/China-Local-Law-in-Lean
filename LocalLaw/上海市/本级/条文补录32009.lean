import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《上海市民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f72f6337a7
原文节选
第十七条（节选）　单位和个人不得
地方分句所列主体与事项类别
-/
def participants_23c078f79e1b_17 : List String := ["单位", "个人"]
def inClass_23c078f79e1b_17 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_23c078f79e1b_17)
def roleFor_23c078f79e1b_17 (p q e : Bool) (cat : String) : Option String :=
  if inClass_23c078f79e1b_17 p q e cat then some "禁止事项" else none
theorem rule_23c078f79e1b_17 (p q e : Bool) (cat : String) :
    roleFor_23c078f79e1b_17 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_23c078f79e1b_17 := by
  simp [roleFor_23c078f79e1b_17, inClass_23c078f79e1b_17, and_assoc]
example : roleFor_23c078f79e1b_17 true true false "单位" = some "禁止事项" := by decide
example : roleFor_23c078f79e1b_17 true true false "个人" = some "禁止事项" := by decide
example : roleFor_23c078f79e1b_17 true true false "未列入的其他类别" = none := by decide
example : roleFor_23c078f79e1b_17 true false false "单位" = none := by decide
example : roleFor_23c078f79e1b_17 true true true "单位" = none := by decide

end LocalLaw.Supplement
