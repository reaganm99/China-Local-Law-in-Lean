import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《辽宁省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fffe534141
原文节选
第十三条（节选）　严禁一切组织和个人
地方分句所列主体与事项类别
-/
def participants_20e410d2e192_13 : List String := ["组织", "个人"]
def inClass_20e410d2e192_13 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_20e410d2e192_13)
def roleFor_20e410d2e192_13 (p q e : Bool) (cat : String) : Option String :=
  if inClass_20e410d2e192_13 p q e cat then some "禁止事项" else none
theorem rule_20e410d2e192_13 (p q e : Bool) (cat : String) :
    roleFor_20e410d2e192_13 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_20e410d2e192_13 := by
  simp [roleFor_20e410d2e192_13, inClass_20e410d2e192_13, and_assoc]
example : roleFor_20e410d2e192_13 true true false "组织" = some "禁止事项" := by decide
example : roleFor_20e410d2e192_13 true true false "个人" = some "禁止事项" := by decide
example : roleFor_20e410d2e192_13 true true false "未列入的其他类别" = none := by decide
example : roleFor_20e410d2e192_13 true false false "组织" = none := by decide
example : roleFor_20e410d2e192_13 true true true "组织" = none := by decide

/- 《辽宁省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fffe534141
原文节选
第二十条（节选）　单位和个人不得
地方分句所列主体与事项类别
-/
def participants_20e410d2e192_20 : List String := ["单位", "个人"]
def inClass_20e410d2e192_20 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_20e410d2e192_20)
def roleFor_20e410d2e192_20 (p q e : Bool) (cat : String) : Option String :=
  if inClass_20e410d2e192_20 p q e cat then some "禁止事项" else none
theorem rule_20e410d2e192_20 (p q e : Bool) (cat : String) :
    roleFor_20e410d2e192_20 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_20e410d2e192_20 := by
  simp [roleFor_20e410d2e192_20, inClass_20e410d2e192_20, and_assoc]
example : roleFor_20e410d2e192_20 true true false "单位" = some "禁止事项" := by decide
example : roleFor_20e410d2e192_20 true true false "个人" = some "禁止事项" := by decide
example : roleFor_20e410d2e192_20 true true false "未列入的其他类别" = none := by decide
example : roleFor_20e410d2e192_20 true false false "单位" = none := by decide
example : roleFor_20e410d2e192_20 true true true "单位" = none := by decide

end LocalLaw.Supplement
