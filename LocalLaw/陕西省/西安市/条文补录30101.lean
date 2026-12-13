import Std

/- 按原文逐项匹配本程序中的办理方、受理或协作对象。仅判断所摘关系中的一个机关位置。
   适用情形、例外、地域、上下级关系以及资格须先依原条核实。未限定层级表示本节选不作限制。
   县级以上按地方层级列出。单个对象匹配不表示已完成联合办理，也不判断程序结果或责任。 -/
namespace LocalLaw.Supplement

/- 《西安市保护消费者合法权益条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017859659a677c5f
原文节选
第三十一条（节选）　向仲裁机构申请仲裁
明示程序对象和机关层级范围
-/
def participant_7193f0a2cdcc_31 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "接收方" ∧ body = "仲裁机构" ∧ True)
theorem rule_7193f0a2cdcc_31 (a s : Bool) (r tier b : String) :
    participant_7193f0a2cdcc_31 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "接收方" ∧ b = "仲裁机构" ∧ True := by
  simp [participant_7193f0a2cdcc_31]
example : participant_7193f0a2cdcc_31 true true "接收方" "本级" "仲裁机构" = true := by decide
example : participant_7193f0a2cdcc_31 true true "办理方" "本级" "仲裁机构" = false := by decide
example : participant_7193f0a2cdcc_31 true true "接收方" "本级" "其他主体" = false := by decide
example : participant_7193f0a2cdcc_31 false true "接收方" "本级" "仲裁机构" = false := by decide

/- 《西安市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019448cc6c407fd7
原文节选
第二十条（节选）　向所在地生态环境主管部门
明示程序对象和机关层级范围
-/
def participant_ae33cec9d551_20 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "接收方" ∧ body = "生态环境主管部门" ∧ tier ∈ ["所在地"])
theorem rule_ae33cec9d551_20 (a s : Bool) (r tier b : String) :
    participant_ae33cec9d551_20 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "接收方" ∧ b = "生态环境主管部门" ∧ tier ∈ ["所在地"] := by
  simp [participant_ae33cec9d551_20]
example : participant_ae33cec9d551_20 true true "接收方" "所在地" "生态环境主管部门" = true := by decide
example : participant_ae33cec9d551_20 true true "办理方" "所在地" "生态环境主管部门" = false := by decide
example : participant_ae33cec9d551_20 true true "接收方" "所在地" "其他主体" = false := by decide
example : participant_ae33cec9d551_20 false true "接收方" "所在地" "生态环境主管部门" = false := by decide

/- 《西安市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019448cc6c407fd7
原文节选
第三十八条（节选）　向生态环境主管部门
明示程序对象和机关层级范围
-/
def participant_ae33cec9d551_38 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "接收方" ∧ body = "生态环境主管部门" ∧ True)
theorem rule_ae33cec9d551_38 (a s : Bool) (r tier b : String) :
    participant_ae33cec9d551_38 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "接收方" ∧ b = "生态环境主管部门" ∧ True := by
  simp [participant_ae33cec9d551_38]
example : participant_ae33cec9d551_38 true true "接收方" "本级" "生态环境主管部门" = true := by decide
example : participant_ae33cec9d551_38 true true "办理方" "本级" "生态环境主管部门" = false := by decide
example : participant_ae33cec9d551_38 true true "接收方" "本级" "其他主体" = false := by decide
example : participant_ae33cec9d551_38 false true "接收方" "本级" "生态环境主管部门" = false := by decide

end LocalLaw.Supplement
