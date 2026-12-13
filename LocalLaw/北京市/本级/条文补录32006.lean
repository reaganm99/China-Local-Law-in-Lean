import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《北京市人民防空条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dd4aa4e42
原文节选
第二十三条（节选）　组织或者个人不得
地方分句所列主体与事项类别
-/
def participants_233cc09763ac_23 : List String := ["组织", "个人"]
def inClass_233cc09763ac_23 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_233cc09763ac_23)
def roleFor_233cc09763ac_23 (p q e : Bool) (cat : String) : Option String :=
  if inClass_233cc09763ac_23 p q e cat then some "禁止事项" else none
theorem rule_233cc09763ac_23 (p q e : Bool) (cat : String) :
    roleFor_233cc09763ac_23 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_233cc09763ac_23 := by
  simp [roleFor_233cc09763ac_23, inClass_233cc09763ac_23, and_assoc]
example : roleFor_233cc09763ac_23 true true false "组织" = some "禁止事项" := by decide
example : roleFor_233cc09763ac_23 true true false "个人" = some "禁止事项" := by decide
example : roleFor_233cc09763ac_23 true true false "未列入的其他类别" = none := by decide
example : roleFor_233cc09763ac_23 true false false "组织" = none := by decide
example : roleFor_233cc09763ac_23 true true true "组织" = none := by decide

/- 《北京市人民防空条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dd4aa4e42
原文节选
第二十四条（节选）　组织或者个人不得
地方分句所列主体与事项类别
-/
def participants_233cc09763ac_24 : List String := ["组织", "个人"]
def inClass_233cc09763ac_24 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_233cc09763ac_24)
def roleFor_233cc09763ac_24 (p q e : Bool) (cat : String) : Option String :=
  if inClass_233cc09763ac_24 p q e cat then some "禁止事项" else none
theorem rule_233cc09763ac_24 (p q e : Bool) (cat : String) :
    roleFor_233cc09763ac_24 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_233cc09763ac_24 := by
  simp [roleFor_233cc09763ac_24, inClass_233cc09763ac_24, and_assoc]
example : roleFor_233cc09763ac_24 true true false "组织" = some "禁止事项" := by decide
example : roleFor_233cc09763ac_24 true true false "个人" = some "禁止事项" := by decide
example : roleFor_233cc09763ac_24 true true false "未列入的其他类别" = none := by decide
example : roleFor_233cc09763ac_24 true false false "组织" = none := by decide
example : roleFor_233cc09763ac_24 true true true "组织" = none := by decide

/- 《北京市人民防空条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dd4aa4e42
原文节选
第二十七条（节选）　组织或者个人不得
地方分句所列主体与事项类别
-/
def participants_233cc09763ac_27 : List String := ["组织", "个人"]
def inClass_233cc09763ac_27 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_233cc09763ac_27)
def roleFor_233cc09763ac_27 (p q e : Bool) (cat : String) : Option String :=
  if inClass_233cc09763ac_27 p q e cat then some "禁止事项" else none
theorem rule_233cc09763ac_27 (p q e : Bool) (cat : String) :
    roleFor_233cc09763ac_27 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_233cc09763ac_27 := by
  simp [roleFor_233cc09763ac_27, inClass_233cc09763ac_27, and_assoc]
example : roleFor_233cc09763ac_27 true true false "组织" = some "禁止事项" := by decide
example : roleFor_233cc09763ac_27 true true false "个人" = some "禁止事项" := by decide
example : roleFor_233cc09763ac_27 true true false "未列入的其他类别" = none := by decide
example : roleFor_233cc09763ac_27 true false false "组织" = none := by decide
example : roleFor_233cc09763ac_27 true true true "组织" = none := by decide

/- 《北京市实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a15cf42c84b89
原文节选
第二十四条（节选）　单位和个人不得
地方分句所列主体与事项类别
-/
def participants_51829f9577e9_24 : List String := ["单位", "个人"]
def inClass_51829f9577e9_24 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_51829f9577e9_24)
def roleFor_51829f9577e9_24 (p q e : Bool) (cat : String) : Option String :=
  if inClass_51829f9577e9_24 p q e cat then some "禁止事项" else none
theorem rule_51829f9577e9_24 (p q e : Bool) (cat : String) :
    roleFor_51829f9577e9_24 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_51829f9577e9_24 := by
  simp [roleFor_51829f9577e9_24, inClass_51829f9577e9_24, and_assoc]
example : roleFor_51829f9577e9_24 true true false "单位" = some "禁止事项" := by decide
example : roleFor_51829f9577e9_24 true true false "个人" = some "禁止事项" := by decide
example : roleFor_51829f9577e9_24 true true false "未列入的其他类别" = none := by decide
example : roleFor_51829f9577e9_24 true false false "单位" = none := by decide
example : roleFor_51829f9577e9_24 true true true "单位" = none := by decide

end LocalLaw.Supplement
