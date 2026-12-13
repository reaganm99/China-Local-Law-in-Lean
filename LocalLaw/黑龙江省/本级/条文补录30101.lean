import Std

/- 按原文逐项匹配本程序中的办理方、受理或协作对象。仅判断所摘关系中的一个机关位置。
   适用情形、例外、地域、上下级关系以及资格须先依原条核实。未限定层级表示本节选不作限制。
   县级以上按地方层级列出。单个对象匹配不表示已完成联合办理，也不判断程序结果或责任。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894937b9952116
原文节选
第十八条（节选）　会同省人民政府
明示程序对象和机关层级范围
-/
def participant_7e6495edd671_18 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "共同办理方" ∧ body = "人民政府" ∧ tier ∈ ["省"])
theorem rule_7e6495edd671_18 (a s : Bool) (r tier b : String) :
    participant_7e6495edd671_18 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "共同办理方" ∧ b = "人民政府" ∧ tier ∈ ["省"] := by
  simp [participant_7e6495edd671_18]
example : participant_7e6495edd671_18 true true "共同办理方" "省" "人民政府" = true := by decide
example : participant_7e6495edd671_18 true true "接收方" "省" "人民政府" = false := by decide
example : participant_7e6495edd671_18 true true "共同办理方" "省" "其他主体" = false := by decide
example : participant_7e6495edd671_18 false true "共同办理方" "省" "人民政府" = false := by decide

/- 《黑龙江省公共安全技术防范条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284993200888
原文节选
第十一条（节选）　报本级人民政府确定
明示程序对象和机关层级范围
-/
def participant_4291c2ce2b84_11 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "呈报对象" ∧ body = "人民政府" ∧ tier ∈ ["本级"])
theorem rule_4291c2ce2b84_11 (a s : Bool) (r tier b : String) :
    participant_4291c2ce2b84_11 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "呈报对象" ∧ b = "人民政府" ∧ tier ∈ ["本级"] := by
  simp [participant_4291c2ce2b84_11]
example : participant_4291c2ce2b84_11 true true "呈报对象" "本级" "人民政府" = true := by decide
example : participant_4291c2ce2b84_11 true true "接收方" "本级" "人民政府" = false := by decide
example : participant_4291c2ce2b84_11 true true "呈报对象" "本级" "其他主体" = false := by decide
example : participant_4291c2ce2b84_11 false true "呈报对象" "本级" "人民政府" = false := by decide

/- 《黑龙江省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aa7d9b4259c
原文节选
第十八条（节选）　向人民法院起诉
明示程序对象和机关层级范围
-/
def participant_b1f945b5241f_18 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "接收方" ∧ body = "人民法院" ∧ True)
theorem rule_b1f945b5241f_18 (a s : Bool) (r tier b : String) :
    participant_b1f945b5241f_18 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "接收方" ∧ b = "人民法院" ∧ True := by
  simp [participant_b1f945b5241f_18]
example : participant_b1f945b5241f_18 true true "接收方" "本级" "人民法院" = true := by decide
example : participant_b1f945b5241f_18 true true "办理方" "本级" "人民法院" = false := by decide
example : participant_b1f945b5241f_18 true true "接收方" "本级" "其他主体" = false := by decide
example : participant_b1f945b5241f_18 false true "接收方" "本级" "人民法院" = false := by decide

/- 《黑龙江省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e334c83f7058f
原文节选
第二十三条（节选）　由县级以上人民政府
明示程序对象和机关层级范围
-/
def participant_3ad135230c5a_23 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_3ad135230c5a_23 (a s : Bool) (r tier b : String) :
    participant_3ad135230c5a_23 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [participant_3ad135230c5a_23]
example : participant_3ad135230c5a_23 true true "办理方" "县级" "人民政府" = true := by decide
example : participant_3ad135230c5a_23 true true "接收方" "县级" "人民政府" = false := by decide
example : participant_3ad135230c5a_23 true true "办理方" "县级" "其他主体" = false := by decide
example : participant_3ad135230c5a_23 false true "办理方" "县级" "人民政府" = false := by decide

/- 《黑龙江省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e334c83f7058f
原文节选
第四十六条（节选）　由公安机关依法
明示程序对象和机关层级范围
-/
def participant_3ad135230c5a_46 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "公安机关" ∧ True)
theorem rule_3ad135230c5a_46 (a s : Bool) (r tier b : String) :
    participant_3ad135230c5a_46 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "公安机关" ∧ True := by
  simp [participant_3ad135230c5a_46]
example : participant_3ad135230c5a_46 true true "办理方" "本级" "公安机关" = true := by decide
example : participant_3ad135230c5a_46 true true "接收方" "本级" "公安机关" = false := by decide
example : participant_3ad135230c5a_46 true true "办理方" "本级" "其他主体" = false := by decide
example : participant_3ad135230c5a_46 false true "办理方" "本级" "公安机关" = false := by decide

/- 《黑龙江省绿色食品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d263ae08c23b8
原文节选
第三十条（节选）　会同有关部门
明示程序对象和机关层级范围
-/
def participant_b37d833d52df_30 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "共同办理方" ∧ body = "有关部门" ∧ True)
theorem rule_b37d833d52df_30 (a s : Bool) (r tier b : String) :
    participant_b37d833d52df_30 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "共同办理方" ∧ b = "有关部门" ∧ True := by
  simp [participant_b37d833d52df_30]
example : participant_b37d833d52df_30 true true "共同办理方" "本级" "有关部门" = true := by decide
example : participant_b37d833d52df_30 true true "接收方" "本级" "有关部门" = false := by decide
example : participant_b37d833d52df_30 true true "共同办理方" "本级" "其他主体" = false := by decide
example : participant_b37d833d52df_30 false true "共同办理方" "本级" "有关部门" = false := by decide

end LocalLaw.Supplement
