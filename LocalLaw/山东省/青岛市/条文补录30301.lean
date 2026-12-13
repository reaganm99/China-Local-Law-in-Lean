import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《青岛市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e06f401f5a
原文节选
第二十六条（节选）　组织和个人不得
地方分句所列主体与事项类别
-/
def participants_f8e0212388ad_26 : List String := ["组织", "个人"]
def inClass_f8e0212388ad_26 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_f8e0212388ad_26)
def roleFor_f8e0212388ad_26 (p q e : Bool) (cat : String) : Option String :=
  if inClass_f8e0212388ad_26 p q e cat then some "禁止事项" else none
theorem rule_f8e0212388ad_26 (p q e : Bool) (cat : String) :
    roleFor_f8e0212388ad_26 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_f8e0212388ad_26 := by
  simp [roleFor_f8e0212388ad_26, inClass_f8e0212388ad_26, and_assoc]
example : roleFor_f8e0212388ad_26 true true false "组织" = some "禁止事项" := by decide
example : roleFor_f8e0212388ad_26 true true false "个人" = some "禁止事项" := by decide
example : roleFor_f8e0212388ad_26 true true false "未列入的其他类别" = none := by decide
example : roleFor_f8e0212388ad_26 true false false "组织" = none := by decide
example : roleFor_f8e0212388ad_26 true true true "组织" = none := by decide

/- 《青岛市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04c15ddb5469
原文节选
第十四条（节选）　单位或者个人
按并列称谓核对人员和机关范围
-/
def participants_95956739203e_14 : List String := ["单位", "个人"]
def inClass_95956739203e_14 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_95956739203e_14)
def roleFor_95956739203e_14 (p q e : Bool) (cat : String) : Option String :=
  if inClass_95956739203e_14 p q e cat then some "原文并列范围" else none
theorem rule_95956739203e_14 (p q e : Bool) (cat : String) :
    roleFor_95956739203e_14 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_95956739203e_14 := by
  simp [roleFor_95956739203e_14, inClass_95956739203e_14, and_assoc]
example : roleFor_95956739203e_14 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_95956739203e_14 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_95956739203e_14 true true false "未列入的其他类别" = none := by decide
example : roleFor_95956739203e_14 true false false "单位" = none := by decide
example : roleFor_95956739203e_14 true true true "单位" = none := by decide

/- 《青岛市无规定动物疫病区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3e9a633f0
原文节选
第三十条（节选）　单位和个人不得
地方分句所列主体与事项类别
-/
def participants_628777519e11_30 : List String := ["单位", "个人"]
def inClass_628777519e11_30 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_628777519e11_30)
def roleFor_628777519e11_30 (p q e : Bool) (cat : String) : Option String :=
  if inClass_628777519e11_30 p q e cat then some "禁止事项" else none
theorem rule_628777519e11_30 (p q e : Bool) (cat : String) :
    roleFor_628777519e11_30 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_628777519e11_30 := by
  simp [roleFor_628777519e11_30, inClass_628777519e11_30, and_assoc]
example : roleFor_628777519e11_30 true true false "单位" = some "禁止事项" := by decide
example : roleFor_628777519e11_30 true true false "个人" = some "禁止事项" := by decide
example : roleFor_628777519e11_30 true true false "未列入的其他类别" = none := by decide
example : roleFor_628777519e11_30 true false false "单位" = none := by decide
example : roleFor_628777519e11_30 true true true "单位" = none := by decide

/- 《青岛市森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb15e5af7867
原文节选
第二十九条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_2dab0be2905e_29 : List String := ["单位", "个人"]
def inClass_2dab0be2905e_29 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_2dab0be2905e_29)
def roleFor_2dab0be2905e_29 (p q e : Bool) (cat : String) : Option String :=
  if inClass_2dab0be2905e_29 p q e cat then some "原文并列范围" else none
theorem rule_2dab0be2905e_29 (p q e : Bool) (cat : String) :
    roleFor_2dab0be2905e_29 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_2dab0be2905e_29 := by
  simp [roleFor_2dab0be2905e_29, inClass_2dab0be2905e_29, and_assoc]
example : roleFor_2dab0be2905e_29 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_2dab0be2905e_29 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_2dab0be2905e_29 true true false "未列入的其他类别" = none := by decide
example : roleFor_2dab0be2905e_29 true false false "单位" = none := by decide
example : roleFor_2dab0be2905e_29 true true true "单位" = none := by decide

/- 《青岛市胶州湾保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02354862c571c
原文节选
第二十一条（节选）　组织和个人不得
地方分句所列主体与事项类别
-/
def participants_d42550b1628a_21 : List String := ["组织", "个人"]
def inClass_d42550b1628a_21 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_d42550b1628a_21)
def roleFor_d42550b1628a_21 (p q e : Bool) (cat : String) : Option String :=
  if inClass_d42550b1628a_21 p q e cat then some "禁止事项" else none
theorem rule_d42550b1628a_21 (p q e : Bool) (cat : String) :
    roleFor_d42550b1628a_21 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_d42550b1628a_21 := by
  simp [roleFor_d42550b1628a_21, inClass_d42550b1628a_21, and_assoc]
example : roleFor_d42550b1628a_21 true true false "组织" = some "禁止事项" := by decide
example : roleFor_d42550b1628a_21 true true false "个人" = some "禁止事项" := by decide
example : roleFor_d42550b1628a_21 true true false "未列入的其他类别" = none := by decide
example : roleFor_d42550b1628a_21 true false false "组织" = none := by decide
example : roleFor_d42550b1628a_21 true true true "组织" = none := by decide

/- 《青岛市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb26472b517a
原文节选
第十八条（节选）　禁止任何单位或者个人
地方分句所列主体与事项类别
-/
def participants_018cd44129b4_18 : List String := ["单位", "个人"]
def inClass_018cd44129b4_18 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_018cd44129b4_18)
def roleFor_018cd44129b4_18 (p q e : Bool) (cat : String) : Option String :=
  if inClass_018cd44129b4_18 p q e cat then some "禁止事项" else none
theorem rule_018cd44129b4_18 (p q e : Bool) (cat : String) :
    roleFor_018cd44129b4_18 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_018cd44129b4_18 := by
  simp [roleFor_018cd44129b4_18, inClass_018cd44129b4_18, and_assoc]
example : roleFor_018cd44129b4_18 true true false "单位" = some "禁止事项" := by decide
example : roleFor_018cd44129b4_18 true true false "个人" = some "禁止事项" := by decide
example : roleFor_018cd44129b4_18 true true false "未列入的其他类别" = none := by decide
example : roleFor_018cd44129b4_18 true false false "单位" = none := by decide
example : roleFor_018cd44129b4_18 true true true "单位" = none := by decide

end LocalLaw.Supplement
