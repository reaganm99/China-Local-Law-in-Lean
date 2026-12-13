import Std

/- 按原文逐项匹配本程序中的办理方、受理或协作对象。仅判断所摘关系中的一个机关位置。
   适用情形、例外、地域、上下级关系以及资格须先依原条核实。未限定层级表示本节选不作限制。
   县级以上按地方层级列出。单个对象匹配不表示已完成联合办理，也不判断程序结果或责任。 -/
namespace LocalLaw.Supplement

/- 《湖南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287629c63413
原文节选
第四条（节选）　由省人民政府
明示程序对象和机关层级范围
-/
def participant_aee67845f267_4 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "人民政府" ∧ tier ∈ ["省"])
theorem rule_aee67845f267_4 (a s : Bool) (r tier b : String) :
    participant_aee67845f267_4 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "人民政府" ∧ tier ∈ ["省"] := by
  simp [participant_aee67845f267_4]
example : participant_aee67845f267_4 true true "办理方" "省" "人民政府" = true := by decide
example : participant_aee67845f267_4 true true "接收方" "省" "人民政府" = false := by decide
example : participant_aee67845f267_4 true true "办理方" "省" "其他主体" = false := by decide
example : participant_aee67845f267_4 false true "办理方" "省" "人民政府" = false := by decide

/- 《湖南省林业有害生物防治检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05c07de3c5ac8
原文节选
第二十四条（节选）　由省人民政府财政部门
明示程序对象和机关层级范围
-/
def participant_0dada6e1046a_24 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "人民政府财政部门" ∧ tier ∈ ["省"])
theorem rule_0dada6e1046a_24 (a s : Bool) (r tier b : String) :
    participant_0dada6e1046a_24 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "人民政府财政部门" ∧ tier ∈ ["省"] := by
  simp [participant_0dada6e1046a_24]
example : participant_0dada6e1046a_24 true true "办理方" "省" "人民政府财政部门" = true := by decide
example : participant_0dada6e1046a_24 true true "接收方" "省" "人民政府财政部门" = false := by decide
example : participant_0dada6e1046a_24 true true "办理方" "省" "其他主体" = false := by decide
example : participant_0dada6e1046a_24 false true "办理方" "省" "人民政府财政部门" = false := by decide

/- 《湖南省烟花爆竹安全生产管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3f3cda9a5539
原文节选
第六条（节选）　移送公安机关
明示程序对象和机关层级范围
-/
def participant_7e59aedcfc15_6 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "移送对象" ∧ body = "公安机关" ∧ True)
theorem rule_7e59aedcfc15_6 (a s : Bool) (r tier b : String) :
    participant_7e59aedcfc15_6 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "移送对象" ∧ b = "公安机关" ∧ True := by
  simp [participant_7e59aedcfc15_6]
example : participant_7e59aedcfc15_6 true true "移送对象" "本级" "公安机关" = true := by decide
example : participant_7e59aedcfc15_6 true true "接收方" "本级" "公安机关" = false := by decide
example : participant_7e59aedcfc15_6 true true "移送对象" "本级" "其他主体" = false := by decide
example : participant_7e59aedcfc15_6 false true "移送对象" "本级" "公安机关" = false := by decide

end LocalLaw.Supplement
