import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《海南省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f7a811ea9
原文节选
第二条（节选）　组织和个人，都应当
地方分句所列主体与事项类别
-/
def participants_a51a2802384c_2 : List String := ["组织", "个人"]
def inClass_a51a2802384c_2 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_a51a2802384c_2)
def roleFor_a51a2802384c_2 (p q e : Bool) (cat : String) : Option String :=
  if inClass_a51a2802384c_2 p q e cat then some "应办事项" else none
theorem rule_a51a2802384c_2 (p q e : Bool) (cat : String) :
    roleFor_a51a2802384c_2 p q e cat = some "应办事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_a51a2802384c_2 := by
  simp [roleFor_a51a2802384c_2, inClass_a51a2802384c_2, and_assoc]
example : roleFor_a51a2802384c_2 true true false "组织" = some "应办事项" := by decide
example : roleFor_a51a2802384c_2 true true false "个人" = some "应办事项" := by decide
example : roleFor_a51a2802384c_2 true true false "未列入的其他类别" = none := by decide
example : roleFor_a51a2802384c_2 true false false "组织" = none := by decide
example : roleFor_a51a2802384c_2 true true true "组织" = none := by decide

end LocalLaw.Supplement
