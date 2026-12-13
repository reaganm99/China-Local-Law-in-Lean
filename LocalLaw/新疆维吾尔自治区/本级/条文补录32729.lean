import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区平原天然林保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511c4f97e2b32
原文节选
第二十九条（节选）　单位和个人给予表彰
地方分句所列主体与事项类别
-/
def participants_4bcab60e3e1d_29 : List String := ["单位", "个人"]
def inClass_4bcab60e3e1d_29 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_4bcab60e3e1d_29)
def roleFor_4bcab60e3e1d_29 (p q e : Bool) (cat : String) : Option String :=
  if inClass_4bcab60e3e1d_29 p q e cat then some "表彰对象" else none
theorem rule_4bcab60e3e1d_29 (p q e : Bool) (cat : String) :
    roleFor_4bcab60e3e1d_29 p q e cat = some "表彰对象" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_4bcab60e3e1d_29 := by
  simp [roleFor_4bcab60e3e1d_29, inClass_4bcab60e3e1d_29, and_assoc]
example : roleFor_4bcab60e3e1d_29 true true false "单位" = some "表彰对象" := by decide
example : roleFor_4bcab60e3e1d_29 true true false "个人" = some "表彰对象" := by decide
example : roleFor_4bcab60e3e1d_29 true true false "未列入的其他类别" = none := by decide
example : roleFor_4bcab60e3e1d_29 true false false "单位" = none := by decide
example : roleFor_4bcab60e3e1d_29 true true true "单位" = none := by decide

/- 《新疆维吾尔自治区维吾尔木卡姆艺术保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7ae9246862d2
原文节选
第十九条（节选）　单位和个人不得
地方分句所列主体与事项类别
-/
def participants_76852e1327f0_19 : List String := ["单位", "个人"]
def inClass_76852e1327f0_19 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_76852e1327f0_19)
def roleFor_76852e1327f0_19 (p q e : Bool) (cat : String) : Option String :=
  if inClass_76852e1327f0_19 p q e cat then some "禁止事项" else none
theorem rule_76852e1327f0_19 (p q e : Bool) (cat : String) :
    roleFor_76852e1327f0_19 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_76852e1327f0_19 := by
  simp [roleFor_76852e1327f0_19, inClass_76852e1327f0_19, and_assoc]
example : roleFor_76852e1327f0_19 true true false "单位" = some "禁止事项" := by decide
example : roleFor_76852e1327f0_19 true true false "个人" = some "禁止事项" := by decide
example : roleFor_76852e1327f0_19 true true false "未列入的其他类别" = none := by decide
example : roleFor_76852e1327f0_19 true false false "单位" = none := by decide
example : roleFor_76852e1327f0_19 true true true "单位" = none := by decide

end LocalLaw.Supplement
