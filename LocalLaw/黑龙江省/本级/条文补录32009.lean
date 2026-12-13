import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff8080816e7327db016e7d68d4c9108d
原文节选
第三十八条（节选）　单位和个人，应当
地方分句所列主体与事项类别
-/
def participants_1f71c0aa5ab6_38 : List String := ["单位", "个人"]
def inClass_1f71c0aa5ab6_38 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_1f71c0aa5ab6_38)
def roleFor_1f71c0aa5ab6_38 (p q e : Bool) (cat : String) : Option String :=
  if inClass_1f71c0aa5ab6_38 p q e cat then some "应办事项" else none
theorem rule_1f71c0aa5ab6_38 (p q e : Bool) (cat : String) :
    roleFor_1f71c0aa5ab6_38 p q e cat = some "应办事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_1f71c0aa5ab6_38 := by
  simp [roleFor_1f71c0aa5ab6_38, inClass_1f71c0aa5ab6_38, and_assoc]
example : roleFor_1f71c0aa5ab6_38 true true false "单位" = some "应办事项" := by decide
example : roleFor_1f71c0aa5ab6_38 true true false "个人" = some "应办事项" := by decide
example : roleFor_1f71c0aa5ab6_38 true true false "未列入的其他类别" = none := by decide
example : roleFor_1f71c0aa5ab6_38 true false false "单位" = none := by decide
example : roleFor_1f71c0aa5ab6_38 true true true "单位" = none := by decide

/- 《黑龙江省实施《中华人民共和国人民防空法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed001d6472b41
原文节选
第二条（节选）　组织和个人，均应当
地方分句所列主体与事项类别
-/
def participants_93bd5f27463b_2 : List String := ["组织", "个人"]
def inClass_93bd5f27463b_2 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_93bd5f27463b_2)
def roleFor_93bd5f27463b_2 (p q e : Bool) (cat : String) : Option String :=
  if inClass_93bd5f27463b_2 p q e cat then some "应办事项" else none
theorem rule_93bd5f27463b_2 (p q e : Bool) (cat : String) :
    roleFor_93bd5f27463b_2 p q e cat = some "应办事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_93bd5f27463b_2 := by
  simp [roleFor_93bd5f27463b_2, inClass_93bd5f27463b_2, and_assoc]
example : roleFor_93bd5f27463b_2 true true false "组织" = some "应办事项" := by decide
example : roleFor_93bd5f27463b_2 true true false "个人" = some "应办事项" := by decide
example : roleFor_93bd5f27463b_2 true true false "未列入的其他类别" = none := by decide
example : roleFor_93bd5f27463b_2 true false false "组织" = none := by decide
example : roleFor_93bd5f27463b_2 true true true "组织" = none := by decide

/- 《黑龙江省实施《中华人民共和国人民防空法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed001d6472b41
原文节选
第十五条（节选）　单位和个人不得
地方分句所列主体与事项类别
-/
def participants_93bd5f27463b_15 : List String := ["单位", "个人"]
def inClass_93bd5f27463b_15 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_93bd5f27463b_15)
def roleFor_93bd5f27463b_15 (p q e : Bool) (cat : String) : Option String :=
  if inClass_93bd5f27463b_15 p q e cat then some "禁止事项" else none
theorem rule_93bd5f27463b_15 (p q e : Bool) (cat : String) :
    roleFor_93bd5f27463b_15 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_93bd5f27463b_15 := by
  simp [roleFor_93bd5f27463b_15, inClass_93bd5f27463b_15, and_assoc]
example : roleFor_93bd5f27463b_15 true true false "单位" = some "禁止事项" := by decide
example : roleFor_93bd5f27463b_15 true true false "个人" = some "禁止事项" := by decide
example : roleFor_93bd5f27463b_15 true true false "未列入的其他类别" = none := by decide
example : roleFor_93bd5f27463b_15 true false false "单位" = none := by decide
example : roleFor_93bd5f27463b_15 true true true "单位" = none := by decide

end LocalLaw.Supplement
