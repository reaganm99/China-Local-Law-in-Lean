import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《西藏自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019752e7ffbe32d9
原文节选
第十条（节选）　组织和个人都享有
地方分句所列主体与事项类别
-/
def participants_06ea8b6e57bf_10 : List String := ["组织", "个人"]
def inClass_06ea8b6e57bf_10 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_06ea8b6e57bf_10)
def roleFor_06ea8b6e57bf_10 (p q e : Bool) (cat : String) : Option String :=
  if inClass_06ea8b6e57bf_10 p q e cat then some "享有事项" else none
theorem rule_06ea8b6e57bf_10 (p q e : Bool) (cat : String) :
    roleFor_06ea8b6e57bf_10 p q e cat = some "享有事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_06ea8b6e57bf_10 := by
  simp [roleFor_06ea8b6e57bf_10, inClass_06ea8b6e57bf_10, and_assoc]
example : roleFor_06ea8b6e57bf_10 true true false "组织" = some "享有事项" := by decide
example : roleFor_06ea8b6e57bf_10 true true false "个人" = some "享有事项" := by decide
example : roleFor_06ea8b6e57bf_10 true true false "未列入的其他类别" = none := by decide
example : roleFor_06ea8b6e57bf_10 true false false "组织" = none := by decide
example : roleFor_06ea8b6e57bf_10 true true true "组织" = none := by decide

/- 《西藏自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019752e7ffbe32d9
原文节选
第十一条（节选）　严禁任何组织及个人
地方分句所列主体与事项类别
-/
def participants_06ea8b6e57bf_11 : List String := ["组织", "个人"]
def inClass_06ea8b6e57bf_11 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_06ea8b6e57bf_11)
def roleFor_06ea8b6e57bf_11 (p q e : Bool) (cat : String) : Option String :=
  if inClass_06ea8b6e57bf_11 p q e cat then some "禁止事项" else none
theorem rule_06ea8b6e57bf_11 (p q e : Bool) (cat : String) :
    roleFor_06ea8b6e57bf_11 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_06ea8b6e57bf_11 := by
  simp [roleFor_06ea8b6e57bf_11, inClass_06ea8b6e57bf_11, and_assoc]
example : roleFor_06ea8b6e57bf_11 true true false "组织" = some "禁止事项" := by decide
example : roleFor_06ea8b6e57bf_11 true true false "个人" = some "禁止事项" := by decide
example : roleFor_06ea8b6e57bf_11 true true false "未列入的其他类别" = none := by decide
example : roleFor_06ea8b6e57bf_11 true false false "组织" = none := by decide
example : roleFor_06ea8b6e57bf_11 true true true "组织" = none := by decide

/- 《西藏自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019752e7ffbe32d9
原文节选
第二十五条（节选）　单位和个人必须
地方分句所列主体与事项类别
-/
def participants_06ea8b6e57bf_25 : List String := ["单位", "个人"]
def inClass_06ea8b6e57bf_25 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_06ea8b6e57bf_25)
def roleFor_06ea8b6e57bf_25 (p q e : Bool) (cat : String) : Option String :=
  if inClass_06ea8b6e57bf_25 p q e cat then some "必办事项" else none
theorem rule_06ea8b6e57bf_25 (p q e : Bool) (cat : String) :
    roleFor_06ea8b6e57bf_25 p q e cat = some "必办事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_06ea8b6e57bf_25 := by
  simp [roleFor_06ea8b6e57bf_25, inClass_06ea8b6e57bf_25, and_assoc]
example : roleFor_06ea8b6e57bf_25 true true false "单位" = some "必办事项" := by decide
example : roleFor_06ea8b6e57bf_25 true true false "个人" = some "必办事项" := by decide
example : roleFor_06ea8b6e57bf_25 true true false "未列入的其他类别" = none := by decide
example : roleFor_06ea8b6e57bf_25 true false false "单位" = none := by decide
example : roleFor_06ea8b6e57bf_25 true true true "单位" = none := by decide

/- 《西藏自治区实施《中华人民共和国国防教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fb6a55027
原文节选
第十条（节选）　单位和个人不得
地方分句所列主体与事项类别
-/
def participants_0d8d622ac03a_10 : List String := ["单位", "个人"]
def inClass_0d8d622ac03a_10 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_0d8d622ac03a_10)
def roleFor_0d8d622ac03a_10 (p q e : Bool) (cat : String) : Option String :=
  if inClass_0d8d622ac03a_10 p q e cat then some "禁止事项" else none
theorem rule_0d8d622ac03a_10 (p q e : Bool) (cat : String) :
    roleFor_0d8d622ac03a_10 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_0d8d622ac03a_10 := by
  simp [roleFor_0d8d622ac03a_10, inClass_0d8d622ac03a_10, and_assoc]
example : roleFor_0d8d622ac03a_10 true true false "单位" = some "禁止事项" := by decide
example : roleFor_0d8d622ac03a_10 true true false "个人" = some "禁止事项" := by decide
example : roleFor_0d8d622ac03a_10 true true false "未列入的其他类别" = none := by decide
example : roleFor_0d8d622ac03a_10 true false false "单位" = none := by decide
example : roleFor_0d8d622ac03a_10 true true true "单位" = none := by decide

end LocalLaw.Supplement
