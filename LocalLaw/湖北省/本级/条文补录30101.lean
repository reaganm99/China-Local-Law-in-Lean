import Std

/- 按原文逐项匹配本程序中的办理方、受理或协作对象。仅判断所摘关系中的一个机关位置。
   适用情形、例外、地域、上下级关系以及资格须先依原条核实。未限定层级表示本节选不作限制。
   县级以上按地方层级列出。单个对象匹配不表示已完成联合办理，也不判断程序结果或责任。 -/
namespace LocalLaw.Supplement

/- 《湖北省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86f076b6094d
原文节选
第七条（节选）　委托有关部门
明示程序对象和机关层级范围
-/
def participant_1607f82761db_7 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "受托方" ∧ body = "有关部门" ∧ True)
theorem rule_1607f82761db_7 (a s : Bool) (r tier b : String) :
    participant_1607f82761db_7 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "受托方" ∧ b = "有关部门" ∧ True := by
  simp [participant_1607f82761db_7]
example : participant_1607f82761db_7 true true "受托方" "本级" "有关部门" = true := by decide
example : participant_1607f82761db_7 true true "接收方" "本级" "有关部门" = false := by decide
example : participant_1607f82761db_7 true true "受托方" "本级" "其他主体" = false := by decide
example : participant_1607f82761db_7 false true "受托方" "本级" "有关部门" = false := by decide

/- 《湖北省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017ddc23494f2372
原文节选
第二十八条（节选）　由县级以上人民政府
明示程序对象和机关层级范围
-/
def participant_9375f55d4569_28 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_9375f55d4569_28 (a s : Bool) (r tier b : String) :
    participant_9375f55d4569_28 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [participant_9375f55d4569_28]
example : participant_9375f55d4569_28 true true "办理方" "县级" "人民政府" = true := by decide
example : participant_9375f55d4569_28 true true "接收方" "县级" "人民政府" = false := by decide
example : participant_9375f55d4569_28 true true "办理方" "县级" "其他主体" = false := by decide
example : participant_9375f55d4569_28 false true "办理方" "县级" "人民政府" = false := by decide

/- 《湖北省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c15201816122854802d6
原文节选
第三十七条（节选）　由市场监督管理部门依法
明示程序对象和机关层级范围
-/
def participant_2128ffcf33db_37 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "市场监督管理部门" ∧ True)
theorem rule_2128ffcf33db_37 (a s : Bool) (r tier b : String) :
    participant_2128ffcf33db_37 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "市场监督管理部门" ∧ True := by
  simp [participant_2128ffcf33db_37]
example : participant_2128ffcf33db_37 true true "办理方" "本级" "市场监督管理部门" = true := by decide
example : participant_2128ffcf33db_37 true true "接收方" "本级" "市场监督管理部门" = false := by decide
example : participant_2128ffcf33db_37 true true "办理方" "本级" "其他主体" = false := by decide
example : participant_2128ffcf33db_37 false true "办理方" "本级" "市场监督管理部门" = false := by decide

/- 《湖北省物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb2a4f2360dbd
原文节选
第七十条（节选）　由公安机关
明示程序对象和机关层级范围
-/
def participant_298c3d502484_70 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "公安机关" ∧ True)
theorem rule_298c3d502484_70 (a s : Bool) (r tier b : String) :
    participant_298c3d502484_70 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "公安机关" ∧ True := by
  simp [participant_298c3d502484_70]
example : participant_298c3d502484_70 true true "办理方" "本级" "公安机关" = true := by decide
example : participant_298c3d502484_70 true true "接收方" "本级" "公安机关" = false := by decide
example : participant_298c3d502484_70 true true "办理方" "本级" "其他主体" = false := by decide
example : participant_298c3d502484_70 false true "办理方" "本级" "公安机关" = false := by decide

/- 《湖北省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dbe0b57e91
原文节选
第二十三条（节选）　报县级以上人民政府有关部门批准
明示程序对象和机关层级范围
-/
def participant_de1fa597a792_23 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "呈报对象" ∧ body = "人民政府有关部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_de1fa597a792_23 (a s : Bool) (r tier b : String) :
    participant_de1fa597a792_23 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "呈报对象" ∧ b = "人民政府有关部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [participant_de1fa597a792_23]
example : participant_de1fa597a792_23 true true "呈报对象" "县级" "人民政府有关部门" = true := by decide
example : participant_de1fa597a792_23 true true "接收方" "县级" "人民政府有关部门" = false := by decide
example : participant_de1fa597a792_23 true true "呈报对象" "县级" "其他主体" = false := by decide
example : participant_de1fa597a792_23 false true "呈报对象" "县级" "人民政府有关部门" = false := by decide

end LocalLaw.Supplement
