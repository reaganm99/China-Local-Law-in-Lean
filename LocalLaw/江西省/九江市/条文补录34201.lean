import Std

/- 仅核对节选的一个行为分支。对具体事项，先从完整原文另查主体、辖区、前置事实、例外、
   各项并列或选择关系及期限。第一项输入只有在该分支确实单独适用时才取 some true。
   事实表按事项、行为及原文所列对象或要求取值，含限定词的行为需连同限定词核实。
   对义务和禁令，some true 表示该项要求得到遵守，some false 表示已核实相反行为事实。
   不适用或资料缺失返回 none。许可只检查可选行为是否落在本项明示范围，不要求行使。
   所引文字须与上下文合读，不据此认定总体合规或责任。 -/
namespace LocalLaw.Supplement

/- 《九江市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162f573eb313bd5
原文节选
第十三条（节选）　应当设置内嵌式防盗窗或者隐形防盗网
明示义务的对象、行为和履行核对
-/
def requiredAct_61f000019b6e_13 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "设置" "内嵌式防盗窗或者隐形防盗网").map (· == true) else none
theorem rule_61f000019b6e_13 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "设置" "内嵌式防盗窗或者隐形防盗网" = some false) :
    requiredAct_61f000019b6e_13 i b r = some false := by simp [requiredAct_61f000019b6e_13, h, v]
example : requiredAct_61f000019b6e_13 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "设置" && o == "内嵌式防盗窗或者隐形防盗网" then some true else none) = some true := by decide
example : requiredAct_61f000019b6e_13 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_61f000019b6e_13 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_61f000019b6e_13 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

end LocalLaw.Supplement
