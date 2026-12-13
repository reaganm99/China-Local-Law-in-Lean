import Std

/- 按原文逐项匹配本程序中的办理方、受理或协作对象。仅判断所摘关系中的一个机关位置。
   适用情形、例外、地域、上下级关系以及资格须先依原条核实。未限定层级表示本节选不作限制。
   县级以上按地方层级列出。单个对象匹配不表示已完成联合办理，也不判断程序结果或责任。 -/
namespace LocalLaw.Supplement

/- 《吉林市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bf8ee95d2497
原文节选
第十三条（节选）　向有关部门举报
明示程序对象和机关层级范围
-/
def participant_c3481f729050_13 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "接收方" ∧ body = "有关部门" ∧ True)
theorem rule_c3481f729050_13 (a s : Bool) (r tier b : String) :
    participant_c3481f729050_13 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "接收方" ∧ b = "有关部门" ∧ True := by
  simp [participant_c3481f729050_13]
example : participant_c3481f729050_13 true true "接收方" "本级" "有关部门" = true := by decide
example : participant_c3481f729050_13 true true "办理方" "本级" "有关部门" = false := by decide
example : participant_c3481f729050_13 true true "接收方" "本级" "其他主体" = false := by decide
example : participant_c3481f729050_13 false true "接收方" "本级" "有关部门" = false := by decide

end LocalLaw.Supplement
