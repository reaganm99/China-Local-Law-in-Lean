import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《江西省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c4ba9b261739
原文节选
第七条（节选）　禁止任何组织或者个人
地方分句所列主体与事项类别
-/
def participants_1e6ac418b375_7 : List String := ["组织", "个人"]
def inClass_1e6ac418b375_7 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_1e6ac418b375_7)
def roleFor_1e6ac418b375_7 (p q e : Bool) (cat : String) : Option String :=
  if inClass_1e6ac418b375_7 p q e cat then some "禁止事项" else none
theorem rule_1e6ac418b375_7 (p q e : Bool) (cat : String) :
    roleFor_1e6ac418b375_7 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_1e6ac418b375_7 := by
  simp [roleFor_1e6ac418b375_7, inClass_1e6ac418b375_7, and_assoc]
example : roleFor_1e6ac418b375_7 true true false "组织" = some "禁止事项" := by decide
example : roleFor_1e6ac418b375_7 true true false "个人" = some "禁止事项" := by decide
example : roleFor_1e6ac418b375_7 true true false "未列入的其他类别" = none := by decide
example : roleFor_1e6ac418b375_7 true false false "组织" = none := by decide
example : roleFor_1e6ac418b375_7 true true true "组织" = none := by decide

/- 《江西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad8117e3c1b
原文节选
第十二条（节选）　单位或者个人不得
地方分句所列主体与事项类别
-/
def participants_313f0374b5f5_12 : List String := ["单位", "个人"]
def inClass_313f0374b5f5_12 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_313f0374b5f5_12)
def roleFor_313f0374b5f5_12 (p q e : Bool) (cat : String) : Option String :=
  if inClass_313f0374b5f5_12 p q e cat then some "禁止事项" else none
theorem rule_313f0374b5f5_12 (p q e : Bool) (cat : String) :
    roleFor_313f0374b5f5_12 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_313f0374b5f5_12 := by
  simp [roleFor_313f0374b5f5_12, inClass_313f0374b5f5_12, and_assoc]
example : roleFor_313f0374b5f5_12 true true false "单位" = some "禁止事项" := by decide
example : roleFor_313f0374b5f5_12 true true false "个人" = some "禁止事项" := by decide
example : roleFor_313f0374b5f5_12 true true false "未列入的其他类别" = none := by decide
example : roleFor_313f0374b5f5_12 true false false "单位" = none := by decide
example : roleFor_313f0374b5f5_12 true true true "单位" = none := by decide

/- 《江西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad8117e3c1b
原文节选
第二十五条（节选）　单位和个人不得
地方分句所列主体与事项类别
-/
def participants_313f0374b5f5_25 : List String := ["单位", "个人"]
def inClass_313f0374b5f5_25 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_313f0374b5f5_25)
def roleFor_313f0374b5f5_25 (p q e : Bool) (cat : String) : Option String :=
  if inClass_313f0374b5f5_25 p q e cat then some "禁止事项" else none
theorem rule_313f0374b5f5_25 (p q e : Bool) (cat : String) :
    roleFor_313f0374b5f5_25 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_313f0374b5f5_25 := by
  simp [roleFor_313f0374b5f5_25, inClass_313f0374b5f5_25, and_assoc]
example : roleFor_313f0374b5f5_25 true true false "单位" = some "禁止事项" := by decide
example : roleFor_313f0374b5f5_25 true true false "个人" = some "禁止事项" := by decide
example : roleFor_313f0374b5f5_25 true true false "未列入的其他类别" = none := by decide
example : roleFor_313f0374b5f5_25 true false false "单位" = none := by decide
example : roleFor_313f0374b5f5_25 true true true "单位" = none := by decide

/- 《江西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad8117e3c1b
原文节选
第三十五条（节选）　单位和个人不得
地方分句所列主体与事项类别
-/
def participants_313f0374b5f5_35 : List String := ["单位", "个人"]
def inClass_313f0374b5f5_35 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_313f0374b5f5_35)
def roleFor_313f0374b5f5_35 (p q e : Bool) (cat : String) : Option String :=
  if inClass_313f0374b5f5_35 p q e cat then some "禁止事项" else none
theorem rule_313f0374b5f5_35 (p q e : Bool) (cat : String) :
    roleFor_313f0374b5f5_35 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_313f0374b5f5_35 := by
  simp [roleFor_313f0374b5f5_35, inClass_313f0374b5f5_35, and_assoc]
example : roleFor_313f0374b5f5_35 true true false "单位" = some "禁止事项" := by decide
example : roleFor_313f0374b5f5_35 true true false "个人" = some "禁止事项" := by decide
example : roleFor_313f0374b5f5_35 true true false "未列入的其他类别" = none := by decide
example : roleFor_313f0374b5f5_35 true false false "单位" = none := by decide
example : roleFor_313f0374b5f5_35 true true true "单位" = none := by decide

end LocalLaw.Supplement
