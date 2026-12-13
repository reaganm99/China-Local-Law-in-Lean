import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《无锡市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc60e47a93b07
原文节选
第三十条（节选）　禁止任何单位或者个人
地方分句所列主体与事项类别
-/
def participants_6c0c2b241c1d_30 : List String := ["单位", "个人"]
def inClass_6c0c2b241c1d_30 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_6c0c2b241c1d_30)
def roleFor_6c0c2b241c1d_30 (p q e : Bool) (cat : String) : Option String :=
  if inClass_6c0c2b241c1d_30 p q e cat then some "禁止事项" else none
theorem rule_6c0c2b241c1d_30 (p q e : Bool) (cat : String) :
    roleFor_6c0c2b241c1d_30 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_6c0c2b241c1d_30 := by
  simp [roleFor_6c0c2b241c1d_30, inClass_6c0c2b241c1d_30, and_assoc]
example : roleFor_6c0c2b241c1d_30 true true false "单位" = some "禁止事项" := by decide
example : roleFor_6c0c2b241c1d_30 true true false "个人" = some "禁止事项" := by decide
example : roleFor_6c0c2b241c1d_30 true true false "未列入的其他类别" = none := by decide
example : roleFor_6c0c2b241c1d_30 true false false "单位" = none := by decide
example : roleFor_6c0c2b241c1d_30 true true true "单位" = none := by decide

/- 《无锡市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc60e47a93b07
原文节选
第四十二条（节选）　禁止任何单位或者个人
地方分句所列主体与事项类别
-/
def participants_6c0c2b241c1d_42 : List String := ["单位", "个人"]
def inClass_6c0c2b241c1d_42 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_6c0c2b241c1d_42)
def roleFor_6c0c2b241c1d_42 (p q e : Bool) (cat : String) : Option String :=
  if inClass_6c0c2b241c1d_42 p q e cat then some "禁止事项" else none
theorem rule_6c0c2b241c1d_42 (p q e : Bool) (cat : String) :
    roleFor_6c0c2b241c1d_42 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_6c0c2b241c1d_42 := by
  simp [roleFor_6c0c2b241c1d_42, inClass_6c0c2b241c1d_42, and_assoc]
example : roleFor_6c0c2b241c1d_42 true true false "单位" = some "禁止事项" := by decide
example : roleFor_6c0c2b241c1d_42 true true false "个人" = some "禁止事项" := by decide
example : roleFor_6c0c2b241c1d_42 true true false "未列入的其他类别" = none := by decide
example : roleFor_6c0c2b241c1d_42 true false false "单位" = none := by decide
example : roleFor_6c0c2b241c1d_42 true true true "单位" = none := by decide

/- 《无锡市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888fea34003
原文节选
第十二条（节选）　单位和个人不得
地方分句所列主体与事项类别
-/
def participants_5109e43796b2_12 : List String := ["单位", "个人"]
def inClass_5109e43796b2_12 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_5109e43796b2_12)
def roleFor_5109e43796b2_12 (p q e : Bool) (cat : String) : Option String :=
  if inClass_5109e43796b2_12 p q e cat then some "禁止事项" else none
theorem rule_5109e43796b2_12 (p q e : Bool) (cat : String) :
    roleFor_5109e43796b2_12 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_5109e43796b2_12 := by
  simp [roleFor_5109e43796b2_12, inClass_5109e43796b2_12, and_assoc]
example : roleFor_5109e43796b2_12 true true false "单位" = some "禁止事项" := by decide
example : roleFor_5109e43796b2_12 true true false "个人" = some "禁止事项" := by decide
example : roleFor_5109e43796b2_12 true true false "未列入的其他类别" = none := by decide
example : roleFor_5109e43796b2_12 true false false "单位" = none := by decide
example : roleFor_5109e43796b2_12 true true true "单位" = none := by decide

end LocalLaw.Supplement
