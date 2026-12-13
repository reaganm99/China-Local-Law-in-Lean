import Std

/- 按原文逐项匹配本程序中的办理方、受理或协作对象。仅判断所摘关系中的一个机关位置。
   适用情形、例外、地域、上下级关系以及资格须先依原条核实。未限定层级表示本节选不作限制。
   县级以上按地方层级列出。单个对象匹配不表示已完成联合办理，也不判断程序结果或责任。 -/
namespace LocalLaw.Supplement

/- 《昆明市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dc15587cf668b
原文节选
第十条（节选）　由市、县（市、区）人民政府制定
明示程序对象和机关层级范围
-/
def participant_bc9b53592022_10 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "人民政府" ∧ tier ∈ ["市", "县", "县级市", "区"])
theorem rule_bc9b53592022_10 (a s : Bool) (r tier b : String) :
    participant_bc9b53592022_10 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "人民政府" ∧ tier ∈ ["市", "县", "县级市", "区"] := by
  simp [participant_bc9b53592022_10]
example : participant_bc9b53592022_10 true true "办理方" "市" "人民政府" = true := by decide
example : participant_bc9b53592022_10 true true "接收方" "市" "人民政府" = false := by decide
example : participant_bc9b53592022_10 true true "办理方" "市" "其他主体" = false := by decide
example : participant_bc9b53592022_10 false true "办理方" "市" "人民政府" = false := by decide

end LocalLaw.Supplement
