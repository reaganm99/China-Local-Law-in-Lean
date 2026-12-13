import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《安康市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae5a39a1af1
原文节选
第七条（节选）　单位和个人不得
地方分句所列主体与事项类别
-/
def participants_47d8b8d954ee_7 : List String := ["单位", "个人"]
def inClass_47d8b8d954ee_7 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_47d8b8d954ee_7)
def roleFor_47d8b8d954ee_7 (p q e : Bool) (cat : String) : Option String :=
  if inClass_47d8b8d954ee_7 p q e cat then some "禁止事项" else none
theorem rule_47d8b8d954ee_7 (p q e : Bool) (cat : String) :
    roleFor_47d8b8d954ee_7 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_47d8b8d954ee_7 := by
  simp [roleFor_47d8b8d954ee_7, inClass_47d8b8d954ee_7, and_assoc]
example : roleFor_47d8b8d954ee_7 true true false "单位" = some "禁止事项" := by decide
example : roleFor_47d8b8d954ee_7 true true false "个人" = some "禁止事项" := by decide
example : roleFor_47d8b8d954ee_7 true true false "未列入的其他类别" = none := by decide
example : roleFor_47d8b8d954ee_7 true false false "单位" = none := by decide
example : roleFor_47d8b8d954ee_7 true true true "单位" = none := by decide

/- 《安康市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae5a39a1af1
原文节选
第十六条（节选）　居民委员会、村民委员会可以
地方分句所列主体与事项类别
-/
def participants_47d8b8d954ee_16 : List String := ["村民委员会", "居民委员会"]
def inClass_47d8b8d954ee_16 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_47d8b8d954ee_16)
def roleFor_47d8b8d954ee_16 (p q e : Bool) (cat : String) : Option String :=
  if inClass_47d8b8d954ee_16 p q e cat then some "可选事项" else none
theorem rule_47d8b8d954ee_16 (p q e : Bool) (cat : String) :
    roleFor_47d8b8d954ee_16 p q e cat = some "可选事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_47d8b8d954ee_16 := by
  simp [roleFor_47d8b8d954ee_16, inClass_47d8b8d954ee_16, and_assoc]
example : roleFor_47d8b8d954ee_16 true true false "村民委员会" = some "可选事项" := by decide
example : roleFor_47d8b8d954ee_16 true true false "居民委员会" = some "可选事项" := by decide
example : roleFor_47d8b8d954ee_16 true true false "未列入的其他类别" = none := by decide
example : roleFor_47d8b8d954ee_16 true false false "村民委员会" = none := by decide
example : roleFor_47d8b8d954ee_16 true true true "村民委员会" = none := by decide

end LocalLaw.Supplement
