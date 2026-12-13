import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《黔南布依族苗族自治州水书文化保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf7016730848443161b
原文节选
第七条（节选）　单位或者个人
按并列称谓核对人员和机关范围
-/
def participants_73beec086c2f_7 : List String := ["单位", "个人"]
def inClass_73beec086c2f_7 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_73beec086c2f_7)
def roleFor_73beec086c2f_7 (p q e : Bool) (cat : String) : Option String :=
  if inClass_73beec086c2f_7 p q e cat then some "原文并列范围" else none
theorem rule_73beec086c2f_7 (p q e : Bool) (cat : String) :
    roleFor_73beec086c2f_7 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_73beec086c2f_7 := by
  simp [roleFor_73beec086c2f_7, inClass_73beec086c2f_7, and_assoc]
example : roleFor_73beec086c2f_7 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_73beec086c2f_7 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_73beec086c2f_7 true true false "未列入的其他类别" = none := by decide
example : roleFor_73beec086c2f_7 true false false "单位" = none := by decide
example : roleFor_73beec086c2f_7 true true true "单位" = none := by decide

end LocalLaw.Supplement
