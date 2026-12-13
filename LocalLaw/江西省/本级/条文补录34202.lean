import Std

/- 仅核对节选的一个行为分支。对具体事项，先从完整原文另查主体、辖区、前置事实、例外、
   各项并列或选择关系及期限。第一项输入只有在该分支确实单独适用时才取 some true。
   事实表按事项、行为及原文所列对象或要求取值，含限定词的行为需连同限定词核实。
   对义务和禁令，some true 表示该项要求得到遵守，some false 表示已核实相反行为事实。
   不适用或资料缺失返回 none。许可只检查可选行为是否落在本项明示范围，不要求行使。
   所引文字须与上下文合读，不据此认定总体合规或责任。 -/
namespace LocalLaw.Supplement

/- 《江西省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285dea0b1d22
原文节选
第十一条（节选）　应当学习国防历史、国防常识、国防形势、国防法律法规等一般性国防知识
明示义务的对象、行为和履行核对
-/
def requiredAct_6946faa686b2_11 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "学习" "国防历史、国防常识、国防形势、国防法律法规等一般性国防知识").map (· == true) else none
theorem rule_6946faa686b2_11 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "学习" "国防历史、国防常识、国防形势、国防法律法规等一般性国防知识" = some false) :
    requiredAct_6946faa686b2_11 i b r = some false := by simp [requiredAct_6946faa686b2_11, h, v]
example : requiredAct_6946faa686b2_11 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "学习" && o == "国防历史、国防常识、国防形势、国防法律法规等一般性国防知识" then some true else none) = some true := by decide
example : requiredAct_6946faa686b2_11 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_6946faa686b2_11 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_6946faa686b2_11 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《江西省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285dea0b1d22
原文节选
第十四条（节选）　应当开设国防教育节目或者栏目
明示义务的对象、行为和履行核对
-/
def requiredAct_6946faa686b2_14 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "开设" "国防教育节目或者栏目").map (· == true) else none
theorem rule_6946faa686b2_14 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "开设" "国防教育节目或者栏目" = some false) :
    requiredAct_6946faa686b2_14 i b r = some false := by simp [requiredAct_6946faa686b2_14, h, v]
example : requiredAct_6946faa686b2_14 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "开设" && o == "国防教育节目或者栏目" then some true else none) = some true := by decide
example : requiredAct_6946faa686b2_14 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_6946faa686b2_14 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_6946faa686b2_14 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《江西省植物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9aeb89209b4
原文节选
第十四条（节选）　应当依法给予补偿
明示义务的对象、行为和履行核对
-/
def requiredAct_57b3eac4a48f_14 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "依法给予" "补偿").map (· == true) else none
theorem rule_57b3eac4a48f_14 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "依法给予" "补偿" = some false) :
    requiredAct_57b3eac4a48f_14 i b r = some false := by simp [requiredAct_57b3eac4a48f_14, h, v]
example : requiredAct_57b3eac4a48f_14 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "依法给予" && o == "补偿" then some true else none) = some true := by decide
example : requiredAct_57b3eac4a48f_14 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_57b3eac4a48f_14 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_57b3eac4a48f_14 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《江西省水产种苗管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9aad5d40964
原文节选
第十三条（节选）　应当符合种质标准
明示义务的对象、行为和履行核对
-/
def requiredAct_e4d6dc9cb056_13 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "符合" "种质标准").map (· == true) else none
theorem rule_e4d6dc9cb056_13 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "符合" "种质标准" = some false) :
    requiredAct_e4d6dc9cb056_13 i b r = some false := by simp [requiredAct_e4d6dc9cb056_13, h, v]
example : requiredAct_e4d6dc9cb056_13 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "符合" && o == "种质标准" then some true else none) = some true := by decide
example : requiredAct_e4d6dc9cb056_13 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_e4d6dc9cb056_13 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_e4d6dc9cb056_13 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《江西省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a1a8934f455c
原文节选
第二十五条（节选）　应当经过专业培训
明示义务的对象、行为和履行核对
-/
def requiredAct_980be898e706_25 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "经过" "专业培训").map (· == true) else none
theorem rule_980be898e706_25 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "经过" "专业培训" = some false) :
    requiredAct_980be898e706_25 i b r = some false := by simp [requiredAct_980be898e706_25, h, v]
example : requiredAct_980be898e706_25 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "经过" && o == "专业培训" then some true else none) = some true := by decide
example : requiredAct_980be898e706_25 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_980be898e706_25 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_980be898e706_25 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《江西省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0162f104ccfb3b75
原文节选
第二十三条（节选）　应当严格执行国家有关许可、备案等规定
明示义务的对象、行为和履行核对
-/
def requiredAct_e7b1b9dea823_23 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "严格执行" "国家有关许可、备案等规定").map (· == true) else none
theorem rule_e7b1b9dea823_23 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "严格执行" "国家有关许可、备案等规定" = some false) :
    requiredAct_e7b1b9dea823_23 i b r = some false := by simp [requiredAct_e7b1b9dea823_23, h, v]
example : requiredAct_e7b1b9dea823_23 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "严格执行" && o == "国家有关许可、备案等规定" then some true else none) = some true := by decide
example : requiredAct_e7b1b9dea823_23 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_e7b1b9dea823_23 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_e7b1b9dea823_23 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

end LocalLaw.Supplement
