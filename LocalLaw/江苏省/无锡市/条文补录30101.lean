import Std

/- 按原文逐项匹配本程序中的办理方、受理或协作对象。仅判断所摘关系中的一个机关位置。
   适用情形、例外、地域、上下级关系以及资格须先依原条核实。未限定层级表示本节选不作限制。
   县级以上按地方层级列出。单个对象匹配不表示已完成联合办理，也不判断程序结果或责任。 -/
namespace LocalLaw.Supplement

/- 《无锡市社区戒毒康复条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6abfb077b
原文节选
第三十六条（节选）　由公安机关依法
明示程序对象和机关层级范围
-/
def participant_53e35a4c877b_36 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "公安机关" ∧ True)
theorem rule_53e35a4c877b_36 (a s : Bool) (r tier b : String) :
    participant_53e35a4c877b_36 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "公安机关" ∧ True := by
  simp [participant_53e35a4c877b_36]
example : participant_53e35a4c877b_36 true true "办理方" "本级" "公安机关" = true := by decide
example : participant_53e35a4c877b_36 true true "接收方" "本级" "公安机关" = false := by decide
example : participant_53e35a4c877b_36 true true "办理方" "本级" "其他主体" = false := by decide
example : participant_53e35a4c877b_36 false true "办理方" "本级" "公安机关" = false := by decide

/- 《无锡市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601954124aafd6596
原文节选
第二十三条（节选）　由民政部门
明示程序对象和机关层级范围
-/
def participant_e19c0cc1029a_23 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "民政部门" ∧ True)
theorem rule_e19c0cc1029a_23 (a s : Bool) (r tier b : String) :
    participant_e19c0cc1029a_23 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "民政部门" ∧ True := by
  simp [participant_e19c0cc1029a_23]
example : participant_e19c0cc1029a_23 true true "办理方" "本级" "民政部门" = true := by decide
example : participant_e19c0cc1029a_23 true true "接收方" "本级" "民政部门" = false := by decide
example : participant_e19c0cc1029a_23 true true "办理方" "本级" "其他主体" = false := by decide
example : participant_e19c0cc1029a_23 false true "办理方" "本级" "民政部门" = false := by decide

end LocalLaw.Supplement
