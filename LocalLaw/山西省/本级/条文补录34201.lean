import Std

/- 仅核对节选的一个行为分支。对具体事项，先从完整原文另查主体、辖区、前置事实、例外、
   各项并列或选择关系及期限。第一项输入只有在该分支确实单独适用时才取 some true。
   事实表按事项、行为及原文所列对象或要求取值，含限定词的行为需连同限定词核实。
   对义务和禁令，some true 表示该项要求得到遵守，some false 表示已核实相反行为事实。
   不适用或资料缺失返回 none。许可只检查可选行为是否落在本项明示范围，不要求行使。
   所引文字须与上下文合读，不据此认定总体合规或责任。 -/
namespace LocalLaw.Supplement

/- 《山西省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501830d19fd831732
原文节选
第十一条（节选）　应当设置中医药科室
明示义务的对象、行为和履行核对
-/
def requiredAct_bcead7c4429f_11 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "设置" "中医药科室").map (· == true) else none
theorem rule_bcead7c4429f_11 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "设置" "中医药科室" = some false) :
    requiredAct_bcead7c4429f_11 i b r = some false := by simp [requiredAct_bcead7c4429f_11, h, v]
example : requiredAct_bcead7c4429f_11 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "设置" && o == "中医药科室" then some true else none) = some true := by decide
example : requiredAct_bcead7c4429f_11 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_bcead7c4429f_11 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_bcead7c4429f_11 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文节选
第三十五条（节选）　必须制定该法规
明示义务的对象、行为和履行核对
-/
def requiredAct_5801dd930fe3_35 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "制定" "该法规").map (· == true) else none
theorem rule_5801dd930fe3_35 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "制定" "该法规" = some false) :
    requiredAct_5801dd930fe3_35 i b r = some false := by simp [requiredAct_5801dd930fe3_35, h, v]
example : requiredAct_5801dd930fe3_35 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "制定" && o == "该法规" then some true else none) = some true := by decide
example : requiredAct_5801dd930fe3_35 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_5801dd930fe3_35 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_5801dd930fe3_35 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文节选
第六十三条（节选）　必须制定该法规
明示义务的对象、行为和履行核对
-/
def requiredAct_5801dd930fe3_63 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "制定" "该法规").map (· == true) else none
theorem rule_5801dd930fe3_63 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "制定" "该法规" = some false) :
    requiredAct_5801dd930fe3_63 i b r = some false := by simp [requiredAct_5801dd930fe3_63, h, v]
example : requiredAct_5801dd930fe3_63 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "制定" && o == "该法规" then some true else none) = some true := by decide
example : requiredAct_5801dd930fe3_63 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_5801dd930fe3_63 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_5801dd930fe3_63 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《山西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c99543828
原文节选
第二十二条（节选）　应当具备遵纪守法、廉洁奉公、品行良好、公道正派、热心公益、具有一定文化水平和工作能力等条件
明示义务的对象、行为和履行核对
-/
def requiredAct_f0dd1ae32a6b_22 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "具备" "遵纪守法、廉洁奉公、品行良好、公道正派、热心公益、具有一定文化水平和工作能力等条件").map (· == true) else none
theorem rule_f0dd1ae32a6b_22 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "具备" "遵纪守法、廉洁奉公、品行良好、公道正派、热心公益、具有一定文化水平和工作能力等条件" = some false) :
    requiredAct_f0dd1ae32a6b_22 i b r = some false := by simp [requiredAct_f0dd1ae32a6b_22, h, v]
example : requiredAct_f0dd1ae32a6b_22 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "具备" && o == "遵纪守法、廉洁奉公、品行良好、公道正派、热心公益、具有一定文化水平和工作能力等条件" then some true else none) = some true := by decide
example : requiredAct_f0dd1ae32a6b_22 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_f0dd1ae32a6b_22 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_f0dd1ae32a6b_22 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

end LocalLaw.Supplement
