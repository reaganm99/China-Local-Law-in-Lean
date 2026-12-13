import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《龙岩市长汀水土流失区生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174250103387176
原文节选
第三十条（节选）　乡（镇）人民政府
按并列称谓核对人员和机关范围
-/
def participants_02ca895d971c_30 : List String := ["乡人民政府", "镇人民政府"]
def inClass_02ca895d971c_30 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_02ca895d971c_30)
def roleFor_02ca895d971c_30 (p q e : Bool) (cat : String) : Option String :=
  if inClass_02ca895d971c_30 p q e cat then some "原文并列范围" else none
theorem rule_02ca895d971c_30 (p q e : Bool) (cat : String) :
    roleFor_02ca895d971c_30 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_02ca895d971c_30 := by
  simp [roleFor_02ca895d971c_30, inClass_02ca895d971c_30, and_assoc]
example : roleFor_02ca895d971c_30 true true false "乡人民政府" = some "原文并列范围" := by decide
example : roleFor_02ca895d971c_30 true true false "镇人民政府" = some "原文并列范围" := by decide
example : roleFor_02ca895d971c_30 true true false "未列入的其他类别" = none := by decide
example : roleFor_02ca895d971c_30 true false false "乡人民政府" = none := by decide
example : roleFor_02ca895d971c_30 true true true "乡人民政府" = none := by decide

end LocalLaw.Supplement
