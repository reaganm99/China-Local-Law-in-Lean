import Std

/- 按原文逐项匹配本程序中的办理方、受理或协作对象。仅判断所摘关系中的一个机关位置。
   适用情形、例外、地域、上下级关系以及资格须先依原条核实。未限定层级表示本节选不作限制。
   县级以上按地方层级列出。单个对象匹配不表示已完成联合办理，也不判断程序结果或责任。 -/
namespace LocalLaw.Supplement

/- 《乌鲁木齐市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daaa9f59931a5
原文节选
第三十四条（节选）　由有关部门依法
明示程序对象和机关层级范围
-/
def participant_50a753d7c8bd_34 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "有关部门" ∧ True)
theorem rule_50a753d7c8bd_34 (a s : Bool) (r tier b : String) :
    participant_50a753d7c8bd_34 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "有关部门" ∧ True := by
  simp [participant_50a753d7c8bd_34]
example : participant_50a753d7c8bd_34 true true "办理方" "本级" "有关部门" = true := by decide
example : participant_50a753d7c8bd_34 true true "接收方" "本级" "有关部门" = false := by decide
example : participant_50a753d7c8bd_34 true true "办理方" "本级" "其他主体" = false := by decide
example : participant_50a753d7c8bd_34 false true "办理方" "本级" "有关部门" = false := by decide

/- 《乌鲁木齐市城市热力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862217e2136
原文节选
第五十四条（节选）　由有关部门依法
明示程序对象和机关层级范围
-/
def participant_b5316fb27c78_54 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "有关部门" ∧ True)
theorem rule_b5316fb27c78_54 (a s : Bool) (r tier b : String) :
    participant_b5316fb27c78_54 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "有关部门" ∧ True := by
  simp [participant_b5316fb27c78_54]
example : participant_b5316fb27c78_54 true true "办理方" "本级" "有关部门" = true := by decide
example : participant_b5316fb27c78_54 true true "接收方" "本级" "有关部门" = false := by decide
example : participant_b5316fb27c78_54 true true "办理方" "本级" "其他主体" = false := by decide
example : participant_b5316fb27c78_54 false true "办理方" "本级" "有关部门" = false := by decide

/- 《乌鲁木齐市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861fc9c2110
原文节选
第二十三条（节选）　由有关部门
明示程序对象和机关层级范围
-/
def participant_5263dfcf94ea_23 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "有关部门" ∧ True)
theorem rule_5263dfcf94ea_23 (a s : Bool) (r tier b : String) :
    participant_5263dfcf94ea_23 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "有关部门" ∧ True := by
  simp [participant_5263dfcf94ea_23]
example : participant_5263dfcf94ea_23 true true "办理方" "本级" "有关部门" = true := by decide
example : participant_5263dfcf94ea_23 true true "接收方" "本级" "有关部门" = false := by decide
example : participant_5263dfcf94ea_23 true true "办理方" "本级" "其他主体" = false := by decide
example : participant_5263dfcf94ea_23 false true "办理方" "本级" "有关部门" = false := by decide

/- 《乌鲁木齐市建筑节能管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f2b031e5f
原文节选
第四十一条（节选）　由有关部门
明示程序对象和机关层级范围
-/
def participant_fcff33f0bec0_41 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "有关部门" ∧ True)
theorem rule_fcff33f0bec0_41 (a s : Bool) (r tier b : String) :
    participant_fcff33f0bec0_41 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "有关部门" ∧ True := by
  simp [participant_fcff33f0bec0_41]
example : participant_fcff33f0bec0_41 true true "办理方" "本级" "有关部门" = true := by decide
example : participant_fcff33f0bec0_41 true true "接收方" "本级" "有关部门" = false := by decide
example : participant_fcff33f0bec0_41 true true "办理方" "本级" "其他主体" = false := by decide
example : participant_fcff33f0bec0_41 false true "办理方" "本级" "有关部门" = false := by decide

/- 《乌鲁木齐市户外广告设施设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864262d231a
原文节选
第二十八条（节选）　由有关部门依法
明示程序对象和机关层级范围
-/
def participant_b8a3b682fcd5_28 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "有关部门" ∧ True)
theorem rule_b8a3b682fcd5_28 (a s : Bool) (r tier b : String) :
    participant_b8a3b682fcd5_28 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "有关部门" ∧ True := by
  simp [participant_b8a3b682fcd5_28]
example : participant_b8a3b682fcd5_28 true true "办理方" "本级" "有关部门" = true := by decide
example : participant_b8a3b682fcd5_28 true true "接收方" "本级" "有关部门" = false := by decide
example : participant_b8a3b682fcd5_28 true true "办理方" "本级" "其他主体" = false := by decide
example : participant_b8a3b682fcd5_28 false true "办理方" "本级" "有关部门" = false := by decide

/- 《乌鲁木齐市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128034bd444f7
原文节选
第三十六条（节选）　由有关行政机关依法
明示程序对象和机关层级范围
-/
def participant_3d742c8d7643_36 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "行政机关" ∧ tier ∈ ["有关"])
theorem rule_3d742c8d7643_36 (a s : Bool) (r tier b : String) :
    participant_3d742c8d7643_36 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "行政机关" ∧ tier ∈ ["有关"] := by
  simp [participant_3d742c8d7643_36]
example : participant_3d742c8d7643_36 true true "办理方" "有关" "行政机关" = true := by decide
example : participant_3d742c8d7643_36 true true "接收方" "有关" "行政机关" = false := by decide
example : participant_3d742c8d7643_36 true true "办理方" "有关" "其他主体" = false := by decide
example : participant_3d742c8d7643_36 false true "办理方" "有关" "行政机关" = false := by decide

/- 《乌鲁木齐市水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5cdb1360d
原文节选
第二十五条（节选）　由有关部门依法
明示程序对象和机关层级范围
-/
def participant_d381e2ed950a_25 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "有关部门" ∧ True)
theorem rule_d381e2ed950a_25 (a s : Bool) (r tier b : String) :
    participant_d381e2ed950a_25 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "有关部门" ∧ True := by
  simp [participant_d381e2ed950a_25]
example : participant_d381e2ed950a_25 true true "办理方" "本级" "有关部门" = true := by decide
example : participant_d381e2ed950a_25 true true "接收方" "本级" "有关部门" = false := by decide
example : participant_d381e2ed950a_25 true true "办理方" "本级" "其他主体" = false := by decide
example : participant_d381e2ed950a_25 false true "办理方" "本级" "有关部门" = false := by decide

/- 《乌鲁木齐市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861e0e020f4
原文节选
第六十五条（节选）　由有关行政机关依法
明示程序对象和机关层级范围
-/
def participant_5a700e25ed78_65 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "行政机关" ∧ tier ∈ ["有关"])
theorem rule_5a700e25ed78_65 (a s : Bool) (r tier b : String) :
    participant_5a700e25ed78_65 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "行政机关" ∧ tier ∈ ["有关"] := by
  simp [participant_5a700e25ed78_65]
example : participant_5a700e25ed78_65 true true "办理方" "有关" "行政机关" = true := by decide
example : participant_5a700e25ed78_65 true true "接收方" "有关" "行政机关" = false := by decide
example : participant_5a700e25ed78_65 true true "办理方" "有关" "其他主体" = false := by decide
example : participant_5a700e25ed78_65 false true "办理方" "有关" "行政机关" = false := by decide

end LocalLaw.Supplement
