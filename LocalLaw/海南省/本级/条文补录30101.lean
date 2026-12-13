import Std

/- 按原文逐项匹配本程序中的办理方、受理或协作对象。仅判断所摘关系中的一个机关位置。
   适用情形、例外、地域、上下级关系以及资格须先依原条核实。未限定层级表示本节选不作限制。
   县级以上按地方层级列出。单个对象匹配不表示已完成联合办理，也不判断程序结果或责任。 -/
namespace LocalLaw.Supplement

/- 《海南省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280081b941d9
原文节选
第三十五条（节选）　会同水行政主管部门批准
明示程序对象和机关层级范围
-/
def participant_d41770e9370c_35 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "共同办理方" ∧ body = "水行政主管部门" ∧ True)
theorem rule_d41770e9370c_35 (a s : Bool) (r tier b : String) :
    participant_d41770e9370c_35 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "共同办理方" ∧ b = "水行政主管部门" ∧ True := by
  simp [participant_d41770e9370c_35]
example : participant_d41770e9370c_35 true true "共同办理方" "本级" "水行政主管部门" = true := by decide
example : participant_d41770e9370c_35 true true "接收方" "本级" "水行政主管部门" = false := by decide
example : participant_d41770e9370c_35 true true "共同办理方" "本级" "其他主体" = false := by decide
example : participant_d41770e9370c_35 false true "共同办理方" "本级" "水行政主管部门" = false := by decide

/- 《海南省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601733305bd130fd9
原文节选
第十七条（节选）　由公安机关
明示程序对象和机关层级范围
-/
def participant_e7f397a13336_17 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "公安机关" ∧ True)
theorem rule_e7f397a13336_17 (a s : Bool) (r tier b : String) :
    participant_e7f397a13336_17 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "公安机关" ∧ True := by
  simp [participant_e7f397a13336_17]
example : participant_e7f397a13336_17 true true "办理方" "本级" "公安机关" = true := by decide
example : participant_e7f397a13336_17 true true "接收方" "本级" "公安机关" = false := by decide
example : participant_e7f397a13336_17 true true "办理方" "本级" "其他主体" = false := by decide
example : participant_e7f397a13336_17 false true "办理方" "本级" "公安机关" = false := by decide

/- 《海南省沿海边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286909d027af
原文节选
第三十七条（节选）　移送有关部门依法
明示程序对象和机关层级范围
-/
def participant_6ac0902661c9_37 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "移送对象" ∧ body = "有关部门" ∧ True)
theorem rule_6ac0902661c9_37 (a s : Bool) (r tier b : String) :
    participant_6ac0902661c9_37 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "移送对象" ∧ b = "有关部门" ∧ True := by
  simp [participant_6ac0902661c9_37]
example : participant_6ac0902661c9_37 true true "移送对象" "本级" "有关部门" = true := by decide
example : participant_6ac0902661c9_37 true true "接收方" "本级" "有关部门" = false := by decide
example : participant_6ac0902661c9_37 true true "移送对象" "本级" "其他主体" = false := by decide
example : participant_6ac0902661c9_37 false true "移送对象" "本级" "有关部门" = false := by decide

/- 《海南省铁路安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e1010497d3b40
原文节选
第十七条（节选）　报有关部门批准
明示程序对象和机关层级范围
-/
def participant_bdadb3aadfc6_17 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "呈报对象" ∧ body = "有关部门" ∧ True)
theorem rule_bdadb3aadfc6_17 (a s : Bool) (r tier b : String) :
    participant_bdadb3aadfc6_17 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "呈报对象" ∧ b = "有关部门" ∧ True := by
  simp [participant_bdadb3aadfc6_17]
example : participant_bdadb3aadfc6_17 true true "呈报对象" "本级" "有关部门" = true := by decide
example : participant_bdadb3aadfc6_17 true true "接收方" "本级" "有关部门" = false := by decide
example : participant_bdadb3aadfc6_17 true true "呈报对象" "本级" "其他主体" = false := by decide
example : participant_bdadb3aadfc6_17 false true "呈报对象" "本级" "有关部门" = false := by decide

end LocalLaw.Supplement
