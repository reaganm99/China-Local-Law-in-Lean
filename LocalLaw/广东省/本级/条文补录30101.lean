import Std

/- 按原文逐项匹配本程序中的办理方、受理或协作对象。仅判断所摘关系中的一个机关位置。
   适用情形、例外、地域、上下级关系以及资格须先依原条核实。未限定层级表示本节选不作限制。
   县级以上按地方层级列出。单个对象匹配不表示已完成联合办理，也不判断程序结果或责任。 -/
namespace LocalLaw.Supplement

/- 《广东省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017409e098d450d8
原文节选
第二十一条（节选）　向人民法院
明示程序对象和机关层级范围
-/
def participant_ba712d508c39_21 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "接收方" ∧ body = "人民法院" ∧ True)
theorem rule_ba712d508c39_21 (a s : Bool) (r tier b : String) :
    participant_ba712d508c39_21 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "接收方" ∧ b = "人民法院" ∧ True := by
  simp [participant_ba712d508c39_21]
example : participant_ba712d508c39_21 true true "接收方" "本级" "人民法院" = true := by decide
example : participant_ba712d508c39_21 true true "办理方" "本级" "人民法院" = false := by decide
example : participant_ba712d508c39_21 true true "接收方" "本级" "其他主体" = false := by decide
example : participant_ba712d508c39_21 false true "接收方" "本级" "人民法院" = false := by decide

/- 《广东省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f224ef41a03fe
原文节选
第二十一条（节选）　由所在地人民政府负责
明示程序对象和机关层级范围
-/
def participant_796684305ebc_21 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "人民政府" ∧ tier ∈ ["所在地"])
theorem rule_796684305ebc_21 (a s : Bool) (r tier b : String) :
    participant_796684305ebc_21 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "人民政府" ∧ tier ∈ ["所在地"] := by
  simp [participant_796684305ebc_21]
example : participant_796684305ebc_21 true true "办理方" "所在地" "人民政府" = true := by decide
example : participant_796684305ebc_21 true true "接收方" "所在地" "人民政府" = false := by decide
example : participant_796684305ebc_21 true true "办理方" "所在地" "其他主体" = false := by decide
example : participant_796684305ebc_21 false true "办理方" "所在地" "人民政府" = false := by decide

/- 《广东省查处生产销售假冒伪劣商品违法行为条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313032d2
原文节选
第六十八条（节选）　由公安机关
明示程序对象和机关层级范围
-/
def participant_cc1bc7fc310f_68 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "公安机关" ∧ True)
theorem rule_cc1bc7fc310f_68 (a s : Bool) (r tier b : String) :
    participant_cc1bc7fc310f_68 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "公安机关" ∧ True := by
  simp [participant_cc1bc7fc310f_68]
example : participant_cc1bc7fc310f_68 true true "办理方" "本级" "公安机关" = true := by decide
example : participant_cc1bc7fc310f_68 true true "接收方" "本级" "公安机关" = false := by decide
example : participant_cc1bc7fc310f_68 true true "办理方" "本级" "其他主体" = false := by decide
example : participant_cc1bc7fc310f_68 false true "办理方" "本级" "公安机关" = false := by decide

/- 《广东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c5d2c34971bef
原文节选
第二十八条（节选）　向公安机关申请
明示程序对象和机关层级范围
-/
def participant_ed8512bba398_28 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "接收方" ∧ body = "公安机关" ∧ True)
theorem rule_ed8512bba398_28 (a s : Bool) (r tier b : String) :
    participant_ed8512bba398_28 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "接收方" ∧ b = "公安机关" ∧ True := by
  simp [participant_ed8512bba398_28]
example : participant_ed8512bba398_28 true true "接收方" "本级" "公安机关" = true := by decide
example : participant_ed8512bba398_28 true true "办理方" "本级" "公安机关" = false := by decide
example : participant_ed8512bba398_28 true true "接收方" "本级" "其他主体" = false := by decide
example : participant_ed8512bba398_28 false true "接收方" "本级" "公安机关" = false := by decide

/- 《广东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166b04e5703089f
原文节选
第二十一条（节选）　报县级以上人民政府有关部门批准
明示程序对象和机关层级范围
-/
def participant_e0da50bc38ba_21 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "呈报对象" ∧ body = "人民政府有关部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_e0da50bc38ba_21 (a s : Bool) (r tier b : String) :
    participant_e0da50bc38ba_21 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "呈报对象" ∧ b = "人民政府有关部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [participant_e0da50bc38ba_21]
example : participant_e0da50bc38ba_21 true true "呈报对象" "县级" "人民政府有关部门" = true := by decide
example : participant_e0da50bc38ba_21 true true "接收方" "县级" "人民政府有关部门" = false := by decide
example : participant_e0da50bc38ba_21 true true "呈报对象" "县级" "其他主体" = false := by decide
example : participant_e0da50bc38ba_21 false true "呈报对象" "县级" "人民政府有关部门" = false := by decide

end LocalLaw.Supplement
