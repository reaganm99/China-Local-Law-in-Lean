import Std

/- 仅核对节选的一个行为分支。对具体事项，先从完整原文另查主体、辖区、前置事实、例外、
   各项并列或选择关系及期限。第一项输入只有在该分支确实单独适用时才取 some true。
   事实表按事项、行为及原文所列对象或要求取值，含限定词的行为需连同限定词核实。
   对义务和禁令，some true 表示该项要求得到遵守，some false 表示已核实相反行为事实。
   不适用或资料缺失返回 none。许可只检查可选行为是否落在本项明示范围，不要求行使。
   所引文字须与上下文合读，不据此认定总体合规或责任。 -/
namespace LocalLaw.Supplement

/- 《西藏自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019752e7ffbe32d9
原文节选
第二十一条（节选）　应当提供相应的保障
明示义务的对象、行为和履行核对
-/
def requiredAct_06ea8b6e57bf_21 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "提供" "相应的保障").map (· == true) else none
theorem rule_06ea8b6e57bf_21 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "提供" "相应的保障" = some false) :
    requiredAct_06ea8b6e57bf_21 i b r = some false := by simp [requiredAct_06ea8b6e57bf_21, h, v]
example : requiredAct_06ea8b6e57bf_21 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "提供" && o == "相应的保障" then some true else none) = some true := by decide
example : requiredAct_06ea8b6e57bf_21 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_06ea8b6e57bf_21 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_06ea8b6e57bf_21 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《西藏自治区实施《中华人民共和国国防教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fb6a55027
原文节选
第十六条（节选）　应当学习国防历史、国防常识、国防法律法规、国防形势、国防安全等方面的基本知识
明示义务的对象、行为和履行核对
-/
def requiredAct_0d8d622ac03a_16 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "学习" "国防历史、国防常识、国防法律法规、国防形势、国防安全等方面的基本知识").map (· == true) else none
theorem rule_0d8d622ac03a_16 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "学习" "国防历史、国防常识、国防法律法规、国防形势、国防安全等方面的基本知识" = some false) :
    requiredAct_0d8d622ac03a_16 i b r = some false := by simp [requiredAct_0d8d622ac03a_16, h, v]
example : requiredAct_0d8d622ac03a_16 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "学习" && o == "国防历史、国防常识、国防法律法规、国防形势、国防安全等方面的基本知识" then some true else none) = some true := by decide
example : requiredAct_0d8d622ac03a_16 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_0d8d622ac03a_16 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_0d8d622ac03a_16 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《西藏自治区实施《中华人民共和国国防教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fb6a55027
原文节选
第十八条（节选）　应当进行考勤登记
明示义务的对象、行为和履行核对
-/
def requiredAct_0d8d622ac03a_18 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "进行" "考勤登记").map (· == true) else none
theorem rule_0d8d622ac03a_18 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "进行" "考勤登记" = some false) :
    requiredAct_0d8d622ac03a_18 i b r = some false := by simp [requiredAct_0d8d622ac03a_18, h, v]
example : requiredAct_0d8d622ac03a_18 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "进行" && o == "考勤登记" then some true else none) = some true := by decide
example : requiredAct_0d8d622ac03a_18 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_0d8d622ac03a_18 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_0d8d622ac03a_18 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《西藏自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601861698725165d0
原文节选
第七十六条（节选）　应当承担赔偿责任
明示义务的对象、行为和履行核对
-/
def requiredAct_cd73cbb174f5_76 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "承担" "赔偿责任").map (· == true) else none
theorem rule_cd73cbb174f5_76 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "承担" "赔偿责任" = some false) :
    requiredAct_cd73cbb174f5_76 i b r = some false := by simp [requiredAct_cd73cbb174f5_76, h, v]
example : requiredAct_cd73cbb174f5_76 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "承担" && o == "赔偿责任" then some true else none) = some true := by decide
example : requiredAct_cd73cbb174f5_76 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_cd73cbb174f5_76 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_cd73cbb174f5_76 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

end LocalLaw.Supplement
