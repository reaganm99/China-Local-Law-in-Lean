import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《杭州城西科创大走廊条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a8694bf46b3
原文节选
第三十四条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_22c08332ab1d_34 : List String := ["单位", "个人"]
def inClass_22c08332ab1d_34 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_22c08332ab1d_34)
def roleFor_22c08332ab1d_34 (p q e : Bool) (cat : String) : Option String :=
  if inClass_22c08332ab1d_34 p q e cat then some "原文并列范围" else none
theorem rule_22c08332ab1d_34 (p q e : Bool) (cat : String) :
    roleFor_22c08332ab1d_34 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_22c08332ab1d_34 := by
  simp [roleFor_22c08332ab1d_34, inClass_22c08332ab1d_34, and_assoc]
example : roleFor_22c08332ab1d_34 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_22c08332ab1d_34 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_22c08332ab1d_34 true true false "未列入的其他类别" = none := by decide
example : roleFor_22c08332ab1d_34 true false false "单位" = none := by decide
example : roleFor_22c08332ab1d_34 true true true "单位" = none := by decide

/- 《杭州市实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7a2b93829
原文节选
第二十八条（节选）　单位和个人不得
地方分句所列主体与事项类别
-/
def participants_ce621314ae84_28 : List String := ["单位", "个人"]
def inClass_ce621314ae84_28 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_ce621314ae84_28)
def roleFor_ce621314ae84_28 (p q e : Bool) (cat : String) : Option String :=
  if inClass_ce621314ae84_28 p q e cat then some "禁止事项" else none
theorem rule_ce621314ae84_28 (p q e : Bool) (cat : String) :
    roleFor_ce621314ae84_28 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_ce621314ae84_28 := by
  simp [roleFor_ce621314ae84_28, inClass_ce621314ae84_28, and_assoc]
example : roleFor_ce621314ae84_28 true true false "单位" = some "禁止事项" := by decide
example : roleFor_ce621314ae84_28 true true false "个人" = some "禁止事项" := by decide
example : roleFor_ce621314ae84_28 true true false "未列入的其他类别" = none := by decide
example : roleFor_ce621314ae84_28 true false false "单位" = none := by decide
example : roleFor_ce621314ae84_28 true true true "单位" = none := by decide

/- 《杭州市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a7079e03835
原文节选
第二十一条（节选）　组织、个人
按并列称谓核对人员和机关范围
-/
def participants_903ecd00d8eb_21 : List String := ["组织", "个人"]
def inClass_903ecd00d8eb_21 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_903ecd00d8eb_21)
def roleFor_903ecd00d8eb_21 (p q e : Bool) (cat : String) : Option String :=
  if inClass_903ecd00d8eb_21 p q e cat then some "原文并列范围" else none
theorem rule_903ecd00d8eb_21 (p q e : Bool) (cat : String) :
    roleFor_903ecd00d8eb_21 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_903ecd00d8eb_21 := by
  simp [roleFor_903ecd00d8eb_21, inClass_903ecd00d8eb_21, and_assoc]
example : roleFor_903ecd00d8eb_21 true true false "组织" = some "原文并列范围" := by decide
example : roleFor_903ecd00d8eb_21 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_903ecd00d8eb_21 true true false "未列入的其他类别" = none := by decide
example : roleFor_903ecd00d8eb_21 true false false "组织" = none := by decide
example : roleFor_903ecd00d8eb_21 true true true "组织" = none := by decide

end LocalLaw.Supplement
