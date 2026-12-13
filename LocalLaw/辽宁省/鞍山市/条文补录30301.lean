import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《鞍山市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8c64af41285
原文节选
第二十二条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_04c0d6be4552_22 : List String := ["单位", "个人"]
def inClass_04c0d6be4552_22 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_04c0d6be4552_22)
def roleFor_04c0d6be4552_22 (p q e : Bool) (cat : String) : Option String :=
  if inClass_04c0d6be4552_22 p q e cat then some "原文并列范围" else none
theorem rule_04c0d6be4552_22 (p q e : Bool) (cat : String) :
    roleFor_04c0d6be4552_22 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_04c0d6be4552_22 := by
  simp [roleFor_04c0d6be4552_22, inClass_04c0d6be4552_22, and_assoc]
example : roleFor_04c0d6be4552_22 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_04c0d6be4552_22 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_04c0d6be4552_22 true true false "未列入的其他类别" = none := by decide
example : roleFor_04c0d6be4552_22 true false false "单位" = none := by decide
example : roleFor_04c0d6be4552_22 true true true "单位" = none := by decide

end LocalLaw.Supplement
