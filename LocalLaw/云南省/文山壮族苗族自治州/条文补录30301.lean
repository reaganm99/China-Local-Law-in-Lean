import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《文山壮族苗族自治州城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b070280f73d97
原文节选
第二十条（节选）　单位和个人，应当
地方分句所列主体与事项类别
-/
def participants_448475a3e855_20 : List String := ["单位", "个人"]
def inClass_448475a3e855_20 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_448475a3e855_20)
def roleFor_448475a3e855_20 (p q e : Bool) (cat : String) : Option String :=
  if inClass_448475a3e855_20 p q e cat then some "应办事项" else none
theorem rule_448475a3e855_20 (p q e : Bool) (cat : String) :
    roleFor_448475a3e855_20 p q e cat = some "应办事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_448475a3e855_20 := by
  simp [roleFor_448475a3e855_20, inClass_448475a3e855_20, and_assoc]
example : roleFor_448475a3e855_20 true true false "单位" = some "应办事项" := by decide
example : roleFor_448475a3e855_20 true true false "个人" = some "应办事项" := by decide
example : roleFor_448475a3e855_20 true true false "未列入的其他类别" = none := by decide
example : roleFor_448475a3e855_20 true false false "单位" = none := by decide
example : roleFor_448475a3e855_20 true true true "单位" = none := by decide

/- 《文山壮族苗族自治州城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b070280f73d97
原文节选
第二十二条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_448475a3e855_22 : List String := ["单位", "个人"]
def inClass_448475a3e855_22 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_448475a3e855_22)
def roleFor_448475a3e855_22 (p q e : Bool) (cat : String) : Option String :=
  if inClass_448475a3e855_22 p q e cat then some "原文并列范围" else none
theorem rule_448475a3e855_22 (p q e : Bool) (cat : String) :
    roleFor_448475a3e855_22 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_448475a3e855_22 := by
  simp [roleFor_448475a3e855_22, inClass_448475a3e855_22, and_assoc]
example : roleFor_448475a3e855_22 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_448475a3e855_22 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_448475a3e855_22 true true false "未列入的其他类别" = none := by decide
example : roleFor_448475a3e855_22 true false false "单位" = none := by decide
example : roleFor_448475a3e855_22 true true true "单位" = none := by decide

/- 《文山壮族苗族自治州河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ad126be671c
原文节选
第十六条（节选）　单位和个人，应当
地方分句所列主体与事项类别
-/
def participants_9f296c1890c0_16 : List String := ["单位", "个人"]
def inClass_9f296c1890c0_16 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_9f296c1890c0_16)
def roleFor_9f296c1890c0_16 (p q e : Bool) (cat : String) : Option String :=
  if inClass_9f296c1890c0_16 p q e cat then some "应办事项" else none
theorem rule_9f296c1890c0_16 (p q e : Bool) (cat : String) :
    roleFor_9f296c1890c0_16 p q e cat = some "应办事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_9f296c1890c0_16 := by
  simp [roleFor_9f296c1890c0_16, inClass_9f296c1890c0_16, and_assoc]
example : roleFor_9f296c1890c0_16 true true false "单位" = some "应办事项" := by decide
example : roleFor_9f296c1890c0_16 true true false "个人" = some "应办事项" := by decide
example : roleFor_9f296c1890c0_16 true true false "未列入的其他类别" = none := by decide
example : roleFor_9f296c1890c0_16 true false false "单位" = none := by decide
example : roleFor_9f296c1890c0_16 true true true "单位" = none := by decide

end LocalLaw.Supplement
