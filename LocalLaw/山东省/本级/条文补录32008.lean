import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《山东省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016854c789480d9c
原文节选
第七条（节选）　禁止任何组织或者个人
地方分句所列主体与事项类别
-/
def participants_09fa367ed826_7 : List String := ["组织", "个人"]
def inClass_09fa367ed826_7 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_09fa367ed826_7)
def roleFor_09fa367ed826_7 (p q e : Bool) (cat : String) : Option String :=
  if inClass_09fa367ed826_7 p q e cat then some "禁止事项" else none
theorem rule_09fa367ed826_7 (p q e : Bool) (cat : String) :
    roleFor_09fa367ed826_7 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_09fa367ed826_7 := by
  simp [roleFor_09fa367ed826_7, inClass_09fa367ed826_7, and_assoc]
example : roleFor_09fa367ed826_7 true true false "组织" = some "禁止事项" := by decide
example : roleFor_09fa367ed826_7 true true false "个人" = some "禁止事项" := by decide
example : roleFor_09fa367ed826_7 true true false "未列入的其他类别" = none := by decide
example : roleFor_09fa367ed826_7 true false false "组织" = none := by decide
example : roleFor_09fa367ed826_7 true true true "组织" = none := by decide

/- 《山东省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016854c789480d9c
原文节选
第十七条（节选）　组织和个人不得
地方分句所列主体与事项类别
-/
def participants_09fa367ed826_17 : List String := ["组织", "个人"]
def inClass_09fa367ed826_17 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_09fa367ed826_17)
def roleFor_09fa367ed826_17 (p q e : Bool) (cat : String) : Option String :=
  if inClass_09fa367ed826_17 p q e cat then some "禁止事项" else none
theorem rule_09fa367ed826_17 (p q e : Bool) (cat : String) :
    roleFor_09fa367ed826_17 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_09fa367ed826_17 := by
  simp [roleFor_09fa367ed826_17, inClass_09fa367ed826_17, and_assoc]
example : roleFor_09fa367ed826_17 true true false "组织" = some "禁止事项" := by decide
example : roleFor_09fa367ed826_17 true true false "个人" = some "禁止事项" := by decide
example : roleFor_09fa367ed826_17 true true false "未列入的其他类别" = none := by decide
example : roleFor_09fa367ed826_17 true false false "组织" = none := by decide
example : roleFor_09fa367ed826_17 true true true "组织" = none := by decide

/- 《山东省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128240f03663d
原文节选
第七条（节选）　组织或者个人不得
地方分句所列主体与事项类别
-/
def participants_ff7f1656ee46_7 : List String := ["组织", "个人"]
def inClass_ff7f1656ee46_7 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_ff7f1656ee46_7)
def roleFor_ff7f1656ee46_7 (p q e : Bool) (cat : String) : Option String :=
  if inClass_ff7f1656ee46_7 p q e cat then some "禁止事项" else none
theorem rule_ff7f1656ee46_7 (p q e : Bool) (cat : String) :
    roleFor_ff7f1656ee46_7 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_ff7f1656ee46_7 := by
  simp [roleFor_ff7f1656ee46_7, inClass_ff7f1656ee46_7, and_assoc]
example : roleFor_ff7f1656ee46_7 true true false "组织" = some "禁止事项" := by decide
example : roleFor_ff7f1656ee46_7 true true false "个人" = some "禁止事项" := by decide
example : roleFor_ff7f1656ee46_7 true true false "未列入的其他类别" = none := by decide
example : roleFor_ff7f1656ee46_7 true false false "组织" = none := by decide
example : roleFor_ff7f1656ee46_7 true true true "组织" = none := by decide

/- 《山东省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128240f03663d
原文节选
第二十四条（节选）　单位或者个人不得
地方分句所列主体与事项类别
-/
def participants_ff7f1656ee46_24 : List String := ["单位", "个人"]
def inClass_ff7f1656ee46_24 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_ff7f1656ee46_24)
def roleFor_ff7f1656ee46_24 (p q e : Bool) (cat : String) : Option String :=
  if inClass_ff7f1656ee46_24 p q e cat then some "禁止事项" else none
theorem rule_ff7f1656ee46_24 (p q e : Bool) (cat : String) :
    roleFor_ff7f1656ee46_24 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_ff7f1656ee46_24 := by
  simp [roleFor_ff7f1656ee46_24, inClass_ff7f1656ee46_24, and_assoc]
example : roleFor_ff7f1656ee46_24 true true false "单位" = some "禁止事项" := by decide
example : roleFor_ff7f1656ee46_24 true true false "个人" = some "禁止事项" := by decide
example : roleFor_ff7f1656ee46_24 true true false "未列入的其他类别" = none := by decide
example : roleFor_ff7f1656ee46_24 true false false "单位" = none := by decide
example : roleFor_ff7f1656ee46_24 true true true "单位" = none := by decide

end LocalLaw.Supplement
