import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《郑州市集会游行示威规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844c35b042d
原文节选
第二十四条（节选）　人民法院、人民检察院
按并列称谓核对人员和机关范围
-/
def participants_7acf1d803c0b_24 : List String := ["人民法院", "人民检察院"]
def inClass_7acf1d803c0b_24 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_7acf1d803c0b_24)
def roleFor_7acf1d803c0b_24 (p q e : Bool) (cat : String) : Option String :=
  if inClass_7acf1d803c0b_24 p q e cat then some "原文并列范围" else none
theorem rule_7acf1d803c0b_24 (p q e : Bool) (cat : String) :
    roleFor_7acf1d803c0b_24 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_7acf1d803c0b_24 := by
  simp [roleFor_7acf1d803c0b_24, inClass_7acf1d803c0b_24, and_assoc]
example : roleFor_7acf1d803c0b_24 true true false "人民法院" = some "原文并列范围" := by decide
example : roleFor_7acf1d803c0b_24 true true false "人民检察院" = some "原文并列范围" := by decide
example : roleFor_7acf1d803c0b_24 true true false "未列入的其他类别" = none := by decide
example : roleFor_7acf1d803c0b_24 true false false "人民法院" = none := by decide
example : roleFor_7acf1d803c0b_24 true true true "人民法院" = none := by decide

end LocalLaw.Supplement
