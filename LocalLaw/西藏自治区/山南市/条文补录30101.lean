import Std

/- 按原文逐项匹配本程序中的办理方、受理或协作对象。仅判断所摘关系中的一个机关位置。
   适用情形、例外、地域、上下级关系以及资格须先依原条核实。未限定层级表示本节选不作限制。
   县级以上按地方层级列出。单个对象匹配不表示已完成联合办理，也不判断程序结果或责任。 -/
namespace LocalLaw.Supplement

/- 《山南市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a00214e27713a
原文节选
第七十一条（节选）　报送上一级人民代表大会常务委员会备案
明示程序对象和机关层级范围
-/
def participant_c9885e79679d_71 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "报送对象" ∧ body = "人民代表大会常务委员会" ∧ tier ∈ ["上一级"])
theorem rule_c9885e79679d_71 (a s : Bool) (r tier b : String) :
    participant_c9885e79679d_71 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "报送对象" ∧ b = "人民代表大会常务委员会" ∧ tier ∈ ["上一级"] := by
  simp [participant_c9885e79679d_71]
example : participant_c9885e79679d_71 true true "报送对象" "上一级" "人民代表大会常务委员会" = true := by decide
example : participant_c9885e79679d_71 true true "接收方" "上一级" "人民代表大会常务委员会" = false := by decide
example : participant_c9885e79679d_71 true true "报送对象" "上一级" "其他主体" = false := by decide
example : participant_c9885e79679d_71 false true "报送对象" "上一级" "人民代表大会常务委员会" = false := by decide

end LocalLaw.Supplement
