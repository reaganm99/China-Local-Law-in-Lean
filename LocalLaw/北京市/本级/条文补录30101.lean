import Std

/- 按原文逐项匹配本程序中的办理方、受理或协作对象。仅判断所摘关系中的一个机关位置。
   适用情形、例外、地域、上下级关系以及资格须先依原条核实。未限定层级表示本节选不作限制。
   县级以上按地方层级列出。单个对象匹配不表示已完成联合办理，也不判断程序结果或责任。 -/
namespace LocalLaw.Supplement

/- 《北京市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128747d013265
原文节选
第十一条（节选）　向人民法院起诉
明示程序对象和机关层级范围
-/
def participant_e89f1cef2b5d_11 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "接收方" ∧ body = "人民法院" ∧ True)
theorem rule_e89f1cef2b5d_11 (a s : Bool) (r tier b : String) :
    participant_e89f1cef2b5d_11 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "接收方" ∧ b = "人民法院" ∧ True := by
  simp [participant_e89f1cef2b5d_11]
example : participant_e89f1cef2b5d_11 true true "接收方" "本级" "人民法院" = true := by decide
example : participant_e89f1cef2b5d_11 true true "办理方" "本级" "人民法院" = false := by decide
example : participant_e89f1cef2b5d_11 true true "接收方" "本级" "其他主体" = false := by decide
example : participant_e89f1cef2b5d_11 false true "接收方" "本级" "人民法院" = false := by decide

/- 《北京市禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3ea4191707b6
原文节选
第四十二条（节选）　移送公安机关
明示程序对象和机关层级范围
-/
def participant_ea0d759128f0_42 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "移送对象" ∧ body = "公安机关" ∧ True)
theorem rule_ea0d759128f0_42 (a s : Bool) (r tier b : String) :
    participant_ea0d759128f0_42 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "移送对象" ∧ b = "公安机关" ∧ True := by
  simp [participant_ea0d759128f0_42]
example : participant_ea0d759128f0_42 true true "移送对象" "本级" "公安机关" = true := by decide
example : participant_ea0d759128f0_42 true true "接收方" "本级" "公安机关" = false := by decide
example : participant_ea0d759128f0_42 true true "移送对象" "本级" "其他主体" = false := by decide
example : participant_ea0d759128f0_42 false true "移送对象" "本级" "公安机关" = false := by decide

end LocalLaw.Supplement
