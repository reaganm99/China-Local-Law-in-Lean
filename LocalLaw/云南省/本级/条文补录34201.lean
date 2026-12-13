import Std

/- 仅核对节选的一个行为分支。对具体事项，先从完整原文另查主体、辖区、前置事实、例外、
   各项并列或选择关系及期限。第一项输入只有在该分支确实单独适用时才取 some true。
   事实表按事项、行为及原文所列对象或要求取值，含限定词的行为需连同限定词核实。
   对义务和禁令，some true 表示该项要求得到遵守，some false 表示已核实相反行为事实。
   不适用或资料缺失返回 none。许可只检查可选行为是否落在本项明示范围，不要求行使。
   所引文字须与上下文合读，不据此认定总体合规或责任。 -/
namespace LocalLaw.Supplement

/- 《云南省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4dd3823e4
原文节选
第二十四条（节选）　应当组织教育等部门编写适用不同地区、不同类别教育对象的国防教育教材
明示义务的对象、行为和履行核对
-/
def requiredAct_d16edf810fe1_24 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "组织" "教育等部门编写适用不同地区、不同类别教育对象的国防教育教材").map (· == true) else none
theorem rule_d16edf810fe1_24 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "组织" "教育等部门编写适用不同地区、不同类别教育对象的国防教育教材" = some false) :
    requiredAct_d16edf810fe1_24 i b r = some false := by simp [requiredAct_d16edf810fe1_24, h, v]
example : requiredAct_d16edf810fe1_24 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "组织" && o == "教育等部门编写适用不同地区、不同类别教育对象的国防教育教材" then some true else none) = some true := by decide
example : requiredAct_d16edf810fe1_24 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_d16edf810fe1_24 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_d16edf810fe1_24 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《云南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12ded273151b4
原文节选
第二十四条（节选）　应当符合国土空间规划、安全生产强制性标准及安全距离要求
明示义务的对象、行为和履行核对
-/
def requiredAct_2f23ad7f1a9c_24 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "符合" "国土空间规划、安全生产强制性标准及安全距离要求").map (· == true) else none
theorem rule_2f23ad7f1a9c_24 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "符合" "国土空间规划、安全生产强制性标准及安全距离要求" = some false) :
    requiredAct_2f23ad7f1a9c_24 i b r = some false := by simp [requiredAct_2f23ad7f1a9c_24, h, v]
example : requiredAct_2f23ad7f1a9c_24 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "符合" && o == "国土空间规划、安全生产强制性标准及安全距离要求" then some true else none) = some true := by decide
example : requiredAct_2f23ad7f1a9c_24 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_2f23ad7f1a9c_24 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_2f23ad7f1a9c_24 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《云南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019897eb1ea00522
原文节选
第三十四条（节选）　应当审查驾驶人员从业资格
明示义务的对象、行为和履行核对
-/
def requiredAct_476f89d34f92_34 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "审查" "驾驶人员从业资格").map (· == true) else none
theorem rule_476f89d34f92_34 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "审查" "驾驶人员从业资格" = some false) :
    requiredAct_476f89d34f92_34 i b r = some false := by simp [requiredAct_476f89d34f92_34, h, v]
example : requiredAct_476f89d34f92_34 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "审查" && o == "驾驶人员从业资格" then some true else none) = some true := by decide
example : requiredAct_476f89d34f92_34 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_476f89d34f92_34 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_476f89d34f92_34 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《云南省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192940b6a7d3a87
原文节选
第七条（节选）　应当经过专业培训
明示义务的对象、行为和履行核对
-/
def requiredAct_401aef5601ea_7 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "经过" "专业培训").map (· == true) else none
theorem rule_401aef5601ea_7 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "经过" "专业培训" = some false) :
    requiredAct_401aef5601ea_7 i b r = some false := by simp [requiredAct_401aef5601ea_7, h, v]
example : requiredAct_401aef5601ea_7 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "经过" && o == "专业培训" then some true else none) = some true := by decide
example : requiredAct_401aef5601ea_7 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_401aef5601ea_7 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_401aef5601ea_7 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《云南省民族团结进步示范区建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501692389cc0318b8
原文节选
第十八条（节选）　应当加强民族体育基地和设施建设
明示义务的对象、行为和履行核对
-/
def requiredAct_2591f34581ed_18 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "加强" "民族体育基地和设施建设").map (· == true) else none
theorem rule_2591f34581ed_18 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "加强" "民族体育基地和设施建设" = some false) :
    requiredAct_2591f34581ed_18 i b r = some false := by simp [requiredAct_2591f34581ed_18, h, v]
example : requiredAct_2591f34581ed_18 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "加强" && o == "民族体育基地和设施建设" then some true else none) = some true := by decide
example : requiredAct_2591f34581ed_18 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_2591f34581ed_18 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_2591f34581ed_18 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《云南省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301764523c3ac67cc
原文节选
第二十六条（节选）　应当符合人类遗传资源管理相关规定
明示义务的对象、行为和履行核对
-/
def requiredAct_e18947a3f914_26 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "符合" "人类遗传资源管理相关规定").map (· == true) else none
theorem rule_e18947a3f914_26 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "符合" "人类遗传资源管理相关规定" = some false) :
    requiredAct_e18947a3f914_26 i b r = some false := by simp [requiredAct_e18947a3f914_26, h, v]
example : requiredAct_e18947a3f914_26 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "符合" && o == "人类遗传资源管理相关规定" then some true else none) = some true := by decide
example : requiredAct_e18947a3f914_26 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_e18947a3f914_26 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_e18947a3f914_26 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

end LocalLaw.Supplement
